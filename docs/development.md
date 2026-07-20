# Development Guide

## Requirements

- Ruby 3.3+
- Rails 8
- PostgreSQL
- Node.js
- Git

---

## Initial Setup

Clone the repository.

```bash
git clone https://github.com/jerson1207/task-management-system.git
cd task-management-system
```

Install dependencies.

```bash
bundle install
```

Create the database.

```bash
bin/rails db:create
bin/rails db:migrate
```

Start the development server.

```bash
bin/dev
```

---

## Running Tests

Run all tests.

```bash
bundle exec rspec
```

---

## Code Quality

Run RuboCop.

```bash
bundle exec rubocop
```

Run Brakeman.

```bash
bundle exec brakeman
```

---

## Git Workflow

1. Create a feature branch.
2. Implement the feature.
3. Write or update tests.
4. Run RSpec.
5. Run RuboCop.
6. Run Brakeman.
7. Commit your changes.
8. Open a Pull Request.

---

## Project Structure

- `app/` - Application code
- `config/` - Rails configuration
- `db/` - Database schema and migrations
- `docs/` - Project documentation
- `spec/` - Automated tests

---

## Development Principles

- Keep controllers thin.
- Keep models focused.
- Write tests for new features.
- Follow RESTful conventions.
- Use meaningful commit messages.
- Keep documentation up to date.