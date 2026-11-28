---
inclusion: fileMatch
fileMatchPattern: "**/*.php"
---

# PHP & Yii2 Engineering Standards

First verify framework & PHP version in `composer.json` (Yii2 vs Laravel/Symfony/plain PHP). Never mix framework conventions.

## Yii2 Conventions
- Respect existing structure: `controllers/`, `models/`, `modules/`, `components/`, `behaviors/`, `services/`, `helpers/`, `validators/`, `commands/`.
- Keep controllers thin (HTTP coordination, auth filters, response formatting); place reusable business logic in services or domain components.
- **Database**: Use ActiveRecord for standard CRUD and Query Builder for complex/reporting queries. Always use parameter binding, eager loading (`with()`) to prevent N+1 queries, and transactions (`Yii::$app->db->beginTransaction()`) for multi-write operations.
- **Security**: Validate all inputs with Yii `rules()` / dedicated Form models (never trust client validation). Enforce RBAC (`Yii::$app->user->can(...)` / `AccessControl`) server-side. Guard against mass assignment (`safe` attributes / scenarios), CSRF bypasses, and unsafe file uploads.
- **Migrations**: Follow project naming conventions, keep migrations reversible (`safeUp`/`safeDown`), preserve existing data, and never run destructive migrations on production without approval.
- **Verification**: Run the project's configured PHPUnit / Codeception / PHPStan / Pint checks from `composer.json`.
