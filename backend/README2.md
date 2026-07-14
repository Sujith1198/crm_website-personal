# Social Media CRM Backend

This backend provides the Laravel API foundation for the Social Media CRM application.

## Highlights
- Laravel 12 + PHP 8.2
- Sanctum authentication
- User, role, post, and analytics models
- REST endpoints for authentication, posts, users, reports, and social integrations
- Database migrations for CRM entities

## Run locally
1. `composer install`
2. `php artisan migrate --seed`
3. `php artisan serve`

## API examples
- `POST /api/login`
- `GET /api/posts`
- `GET /api/reports/dashboard`
