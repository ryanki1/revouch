# Revouch

A Rails application for managing gift card purchases for merchants.

## Tech Stack

- **Ruby** 3.3.6
- **Rails** 8.1
- **Database** SQLite3 (via solid_cache, solid_queue, solid_cable)
- **Frontend** Hotwire (Turbo + Stimulus), Propshaft, Import Maps
- **Deployment** Docker / Kamal

## Requirements

- Ruby 3.3.6
- Bundler
- SQLite3

## Local Setup

```bash
# Install dependencies
bundle install

# Create and seed the database
bin/rails db:create db:migrate db:seed

# Start the development server
bin/rails server
```

The app will be available at `http://localhost:3000`.

## Running Tests

```bash
bin/rails test
```

## Docker / Production

```bash
# Build the image
docker build -t revouch .

# Run the container
docker run -d -p 80:80 -e RAILS_MASTER_KEY=<value from config/master.key> --name revouch revouch
```

## Deploying with Kamal

```bash
kamal deploy
```
