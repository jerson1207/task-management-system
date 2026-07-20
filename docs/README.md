# Task Management System

A modern task management application built with Ruby on Rails that helps teams organize projects, manage tasks, and collaborate efficiently.

---

## Features

- User Authentication
- Project Management
- Task Management
- Kanban Board
- Comments
- File Attachments
- Notifications
- Dashboard
- User Settings

---

## Tech Stack

### Backend
- Ruby
- Ruby on Rails 8

### Database
- PostgreSQL

### Frontend
- Hotwire (Turbo + Stimulus)
- Tailwind CSS
- ESBuild

### Testing
- RSpec
- FactoryBot
- Faker
- Shoulda Matchers
- SimpleCov

### Code Quality
- RuboCop
- Brakeman
- Bullet

---

## Getting Started

### Clone the repository

```bash
git clone https://github.com/jerson1207/task-management-system.git
cd task-management-system
```

### Install dependencies

```bash
bundle install
```

### Create the database

```bash
bin/rails db:create
bin/rails db:migrate
```

### Start the application

```bash
bin/dev
```

---

## Running Tests

```bash
bundle exec rspec
```

---

## Code Quality

```bash
bundle exec rubocop
bundle exec brakeman
```

---

## Documentation

Additional documentation is available in the `docs/` directory.

- Architecture
- Database Design
- Development Guide
- Roadmap
- Feature Specifications

---

## License

MIT