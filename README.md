# PostgreSQL and Laravel Equipment Checkout

An equipment checkout system in two parts: a PostgreSQL schema with reporting queries, and a Laravel web app on top of it.

Built for CSC 561B NoSQL Databases at the University of Illinois Springfield, Fall 2026.

## Database: [`sql/schema-and-queries.sql`](sql/schema-and-queries.sql)
- Four related tables: `users`, `status`, `inventory`, `transactions`, with foreign keys.
- Sample data: users, devices and 20+ checkout transactions, including late returns.
- Queries with joins and filters: checked-out devices by due date, checkouts after a date, counts per user.
- A `late_checkins` view that totals late returns by user and device.
- A schema change that adds `signed_agreement` to `users`.

## Web app: [`app/`](app/)
Laravel 5, Eloquent ORM, Blade, Redis

- Eloquent models for `Inventory`, `Status` and `Transaction`, with relationships.
- `TransactionController` loads transactions with their device, status and user in one query (`Transaction::with(['inventory.status', 'user'])`) and caches the result in Redis.
- A queued background job (`TestComputeJob`) run on a Redis queue.
- A Blade page that lists every transaction with its user, device and status.

## What was provided
Laravel's own framework files (auth controllers, config, middleware) are standard scaffolding. Dr. Tulio Llosa provided the lab instructions and the hosting setup. The models, controller, job, view and SQL are my work.

## Run it
1. Load `sql/schema-and-queries.sql` into PostgreSQL.
2. In `app/`: `composer install`, copy `.env.example` to `.env`, and set the database and Redis settings.
3. `php artisan key:generate` then `php artisan serve`
