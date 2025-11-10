# Golang To-do App

![](./static/app.png)

This project is simple CRUD To-Do List application built in golang and using Postgresql.

## Running the app.

### Docker

1. Start the stack: `docker-compose -f compose.yaml up`
2. Do stuff with todos: `http://localhost:9090`

### Locally

1. Install golang v1.11 or above.
2. Install PostgreSQL v10 or above.
3. Set up the `todos` table as described in [this section](#postgresql-table)

## PostgreSQL Table
```sql
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
```

```sql
CREATE TABLE IF NOT EXISTS todos (
  id UUID NOT NULL DEFAULT uuid_generate_v4(),
  text TEXT,
  checked BOOLEAN
);
```
4. Run the program: `go run main.go`
5. Do stuff with todos: `http://localhost:3000`
