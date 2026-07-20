# Architecture

## Overview

The Task Management System follows the Model-View-Controller (MVC) architecture provided by Ruby on Rails.

The application is designed with maintainability, scalability, and clean code principles in mind.

---

# Tech Stack

## Backend

- Ruby 3.3
- Ruby on Rails 8

## Frontend

- Hotwire (Turbo + Stimulus)
- Tailwind CSS
- ESBuild

## Database

- PostgreSQL

---

# Architecture Pattern

The application follows the MVC architecture.

```
Browser
    │
    ▼
Controller
    │
    ▼
Service Object (when needed)
    │
    ▼
Model
    │
    ▼
PostgreSQL
```

Business logic should remain in models or service objects instead of controllers.

---

# Project Structure

```
app/
├── controllers/
├── models/
├── views/
├── services/
├── helpers/
├── jobs/
├── mailers/
└── assets/
```

Additional folders may be introduced as the application grows.

---

# Design Principles

- Keep controllers thin.
- Keep models focused.
- Extract complex business logic into service objects.
- Follow RESTful conventions.
- Prefer convention over configuration.
- Write tests for new features.
- Keep code readable and maintainable.

---

# Development Workflow

For every feature:

1. Plan the feature.
2. Design the database.
3. Create the model.
4. Implement business logic.
5. Build the controller.
6. Build the UI.
7. Write tests.
8. Review and refactor.

---

# Testing

The application uses:

- RSpec
- FactoryBot
- Faker
- Shoulda Matchers
- SimpleCov

---

# Code Quality

The project uses:

- RuboCop
- Brakeman
- Bullet

---

# Future Architecture

As the application grows, the following may be added:

- Background Jobs
- Action Mailer
- API endpoints
- Authorization Policies
- Query Objects
- Form Objects