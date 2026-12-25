# Deploy a Laravel for Rust application

Files for running a Laravel for Rust program on your own Linux server with nginx and systemd. The examples use a program called `myapp` in `/srv/myapp`; replace both names with yours. The [guide](https://rustavel.dev/deploy-rust-web-app.html) explains each step, including which C library the server needs.

| File | Goes to | What it does |
|---|---|---|
| `app.service` | `/etc/systemd/system/myapp.service` | Runs the web server and starts it again when it stops |
| `worker.service` | `/etc/systemd/system/myapp-worker.service` | Runs the queue worker |
| `scheduler.cron` | `/etc/cron.d/myapp` | Runs the scheduled tasks every minute |
| `nginx.conf` | `/etc/nginx/sites-available/myapp` | Passes visitors on to the program |
| `release.sh` | your home folder on the server | Replaces the program and goes back when the new one does not answer |

`release.sh` saves the database (MariaDB, MySQL or PostgreSQL) and the old program, swaps the program in one step, migrates, restarts and waits for `/up` to answer. When that fails, the old program comes back. It never restores the database by itself: it prints the file, and you decide.

```shell
sudo APP=myapp ./release.sh ./myapp-new
```

Keep `.env` and `storage/` on the server, outside of what you replace. Keep `APP_KEY` when you move to another server, or everyone is signed out.
