#!/usr/bin/env bash
# Puts a new program in place, checks that it answers, and goes back to the old one when it does not.
#
#   sudo ./release.sh <new program>
#
# Set these when your names differ:
#   APP=myapp  DIR=/srv/$APP  SERVICES="$APP $APP-worker"  CHECK=http://127.0.0.1:8000/up  KEEP=/root/releases  WAIT=60
#
# The database is saved first, with the client programs of MariaDB, MySQL or PostgreSQL. DATABASE_URL is read from .env.
# When the check fails, the old program comes back. The database is not put back on its own, because that would lose what
# visitors wrote since: the script prints the file, and you decide.
set -euo pipefail

new="${1:?usage: release.sh <new program>}"
app="${APP:-myapp}"
dir="${DIR:-/srv/$app}"
read -ra services <<< "${SERVICES:-$app $app-worker}"
check="${CHECK:-http://127.0.0.1:8000/up}"
wait="${WAIT:-60}"

[ "$(id -u)" -eq 0 ] || { echo "run this as root" >&2; exit 1; }
[ -f "$new" ] || { echo "$new does not exist" >&2; exit 1; }
[ -x "$dir/$app" ] || { echo "$dir/$app is not there: this script replaces an installed program" >&2; exit 1; }

keep="${KEEP:-/root/releases}/$app-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$(dirname "$keep")"
mkdir -m 700 "$keep"

setting() { sed -n "s/^$1=//p" "$dir/.env" | tail -1 | sed -e 's/^"\(.*\)"$/\1/' -e "s/^'\(.*\)'$/\1/"; }
decode() { local text="${1//+/ }"; printf '%b' "${text//%/\\x}"; }

save_database() {
    local url address user password host port name
    url="$(setting DATABASE_URL)"
    case "$url" in
        postgres://* | postgresql://*)
            PGCONNECT_TIMEOUT=10 pg_dump --no-owner --dbname="$url" | gzip > "$keep/database.sql.gz" ;;
        mysql://* | mariadb://*)
            address="${url#*://}"; address="${address%%\?*}"
            name="${address##*/}"; address="${address%/*}"
            user="${address%%:*}"; password="${address#*:}"; password="${password%@*}"
            host="${address##*@}"; port=3306
            case "$host" in *:*) port="${host##*:}"; host="${host%:*}" ;; esac
            # The password goes in a file only root can read, never on the command line.
            (umask 077; printf '[client]\nuser="%s"\npassword="%s"\nhost=%s\nport=%s\n' \
                "$(decode "$user")" "$(decode "$password")" "$host" "$port" > "$keep/client.cnf")
            "$(command -v mariadb-dump || command -v mysqldump)" --defaults-extra-file="$keep/client.cnf" \
                --single-transaction --routines "$name" | gzip > "$keep/database.sql.gz"
            rm "$keep/client.cnf" ;;
        *) echo "DATABASE_URL in $dir/.env is not a MariaDB, MySQL or PostgreSQL address: save the database yourself" >&2; return 1 ;;
    esac
    gzip -t "$keep/database.sql.gz"
}

# A rename on the same disk is one step, so there is never half a program in place.
place() {
    install -o "$(stat -c %U "$dir")" -g "$(stat -c %G "$dir")" -m 755 "$1" "$dir/$app.next"
    mv "$dir/$app.next" "$dir/$app"
}

answers() {
    for _ in $(seq "$wait"); do
        curl -fs -m 5 -o /dev/null "$check" && return
        sleep 1
    done
    return 1
}

echo "Saving the database and the old program in $keep"
save_database
cp -p "$dir/$app" "$keep/$app"

echo "Placing the new program"
place "$new"
if (cd "$dir" && runuser -u "$(stat -c %U "$dir")" -- "./$app" migrate --force) \
    && systemctl restart "${services[@]}" && answers; then
    echo "Done: $check answers"
    exit
fi

echo "The new program does not answer: going back" >&2
place "$keep/$app"
systemctl restart "${services[@]}" || true
if answers; then
    echo "The old program is back. If the migration changed tables it needs, load $keep/database.sql.gz" >&2
else
    echo "The old program does not answer either. Read: journalctl -u ${services[0]} -n 50" >&2
fi
exit 1
