# Reporting a security problem

Please do not open a public issue for a security problem.

Report it in private: open the **Security** tab of this repository and choose **Report a vulnerability**. Only the maintainers can read the report.

## What to include

- the version of Rustavel CMS, shown at the bottom of every admin page
- the steps that show the problem, and what an attacker gains
- the address of the page or the setting involved

Leave out license keys, passwords, `.env` files and personal data of visitors.

## Where to test

Test on your own installation. Do not test sites that belong to others, and do not run scanners or load tests against `rustavel.dev`, `cms.rustavel.dev` or `kb.rustavel.dev`.

## Which versions get fixes

Fixes go into the next release. Upgrade to the latest release before you report, in case the problem is already solved.
