# Rustavel CMS

Rustavel CMS is a self-hosted content management system written in Rust and built on Laravel for Rust. One compiled program serves the public site, the admin and a REST API, and stores content in MariaDB, MySQL or PostgreSQL.

[Website](https://rustavel.dev) · [Live demo](https://cms.rustavel.dev) · [Documentation](https://kb.rustavel.dev) · [Release notes](https://kb.rustavel.dev/en/release-notes.html)

Read more: [how the CMS is built on Laravel for Rust](https://rustavel.dev/framework.html) · [the admin panel](https://rustavel.dev/admin-panel.html) · [CMSs written in Rust, compared](https://rustavel.dev/rust-cms-comparison.html)

![The overview screen of the Rustavel CMS admin](images/overview.webp)

Current release: **2.1.0**. See the [release notes](https://kb.rustavel.dev/en/release-notes.html).

> **Rustavel CMS is proprietary software.** This repository holds its public notes, deployment files you can use for any Laravel for Rust application, and the issue tracker. It does not hold the source code of the CMS.

## What it does

- **Pages and posts** with a page builder, a rich text editor, revisions, categories and tags
- **Several languages** for the content and for the admin
- **An admin** with tables, forms, roles and permissions, quick search and a media library
- **19 optional modules** you turn on and off without a rebuild, such as Fieldsets, Contact, Redirects, Snapshots and Cookie Consent
- **A REST API** for the same content
- **Backups, upgrades and rollback** from the command line and from the admin

![The page builder of Rustavel CMS](images/visual-builder.webp)

## Try it

Open the [live demo](https://cms.rustavel.dev), or install a 60-day trial on an empty Debian or Ubuntu server (x86_64):

```shell
curl -fsSLO https://rustavel.dev/download/get.sh
sudo bash get.sh
```

The script asks for a license key. A trial key comes by e-mail and needs no payment. To set up the server yourself, or to use MySQL or PostgreSQL, follow [Download and install](https://kb.rustavel.dev/en/download-and-install.html).

## Requirements

| Part | Supported |
|---|---|
| System | 64-bit Linux on Intel or AMD, glibc 2.34 or later, such as Debian 12 or Ubuntu 22.04 |
| Database | MariaDB, MySQL or PostgreSQL |

The full list is in [Requirements](https://kb.rustavel.dev/en/requirements.html).

## Deploy a Laravel for Rust application

[`deploy/`](deploy) holds the systemd units, the nginx site and a release script with rollback. They work for any program made with Laravel for Rust, not only for Rustavel CMS, and are free to use under the MIT license.

## Questions

**Is there a CMS built on Laravel for Rust?**
Yes, more than one. Rustavel CMS is a finished site and admin that you install. If you want a CMS library to build on, or an open-source one, see the [comparison of CMSs written in Rust](https://rustavel.dev/rust-cms-comparison.html).

**Is Rustavel open source?**
No. It runs on your own server with a license key.

**Is Rustavel an official Laravel product?**
No. Rustavel is an independent product and is not affiliated with, endorsed by or sponsored by Laravel. Laravel is a trademark of Laravel Holdings, Inc.

**Is it related to other projects called rustavel?**
No. Rustavel CMS is a separate product from the open-source Rust toolkit of the same name.

**Does it run on PostgreSQL?**
Yes, since version 1.3.0.

## Get help

[Open an issue](../../issues) for a bug or a question about installing. Report a security problem in private: see [SECURITY.md](SECURITY.md). Never put a license key, a password or a `.env` file in an issue.
