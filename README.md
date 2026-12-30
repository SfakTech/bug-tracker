# Bug Tracker

Bug tracking app I built with PHP and MySQL. Started as a flat PHP project, refactored to MVC.

![Kanban board with tickets in three columns](docs/board.png)

## Features

- Kanban board with drag and drop, written in plain JavaScript. A card moves immediately and goes back if the server refuses the change. The status menu on each card works with keyboard and touch.
- Tickets with priority, assignment and comments
- Search, filters and sorting in the ticket list
- Admin and user roles, with access checked on the server
- CSRF tokens on every form, prepared statements and hashed passwords

## Stack
- PHP 8.2
- MySQL
- HTML / CSS / JavaScript

## Running locally

### With ddev

```bash
git clone https://github.com/SfakTech/bug-tracker.git
cd bug-tracker
ddev config --project-name=bug-tracker --project-type=php --docroot=public --php-version=8.2 --database=mysql:8.0
ddev start
ddev mysql < sql/users.sql
ddev mysql < sql/tickets.sql
ddev mysql < sql/demo.sql   # optional sample tickets
ddev launch
```

### With MAMP

1. Clone the project and set the MAMP document root to its `public` folder
2. Create a database named `users_db` in phpMyAdmin and import `sql/users.sql`, then `sql/tickets.sql` and, for sample tickets, `sql/demo.sql`
3. Copy `config/database.php` over `app/Core/DB.php` (it has the MAMP defaults: port `8889`, user/pass `root`)
4. Open `http://localhost:8888/`

## Test accounts

| Role  | Email              | Password |
|-------|--------------------|----------|
| Admin | admin@sfaktech.com | admin123 |
| User  | user@sfaktech.com  | user123  |

For local use only.

## Permissions

Admins can access every ticket. Users can view, comment on and update the status of tickets they created or were assigned, and edit or delete only the ones they created.

## Smoke test

With the app running on a fresh database:

```bash
tests/smoke.sh http://bug-tracker.ddev.site
```

## Structure

```
bug-tracker/
├── app/
│   ├── Controllers/
│   ├── Core/
│   ├── Middleware/
│   ├── Models/
│   └── Views/
├── config/
├── public/
│   ├── assets/
│   └── index.php
├── sql/
└── tests/
```

## License
MIT
