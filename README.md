# DataForge 

High-throughput CSV import/export system built with Rails, Sidekiq, and Redis.

## Features

- Process millions of records asynchronously
- Chunk-based processing (5000 rows/job)
- Background jobs using Sidekiq
- Error tracking per row
- Bulk insert optimization

## Architecture

Client → Rails API → Redis → Sidekiq Workers → PostgreSQL

## Setup

```bash
git clone https://github.com/yourusername/dataforge.git
cd dataforge
bundle install
rails db:create db:migrate
redis-server
bundle exec sidekiq
rails s
