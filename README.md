# wixir

Elixir Phoenix Docker image and Docker Compose project builder.

Image found on Docker Hub at https://hub.docker.com/r/wsams/wixir

GitHub project found at https://github.com/wsams/wixir

## Requirements

- Docker
- Docker Compose (`docker compose` plugin or `docker-compose`)
- Bash

## Read first

Both quick start guides (with and without a database) create an application in your git clone.
For real projects, create a different working directory and copy all shell scripts (`.sh` files) and
`docker-compose.yml` there before running any script.

## Quick Start (no database / no ecto)

```bash
git clone git@github.com:wsams/wixir.git
cd wixir
./create-new-app.sh
docker compose up -d app
```

It can take a couple minutes for assets to compile. Once finished your application is available at:

http://localhost:4000/

## Quick Start (with PostgreSQL / with ecto)

The `create-new-db-app.sh` script starts a PostgreSQL container and configures your app to use it.

```bash
git clone git@github.com:wsams/wixir.git
cd wixir
./create-new-db-app.sh
docker compose up -d app
```

It can take a couple minutes for assets to compile. Once finished your application is available at:

http://localhost:4000/

See https://hexdocs.pm/phoenix/ecto.html for information on creating schemas and working with Ecto.
Also see [this document](https://hexdocs.pm/phoenix/deployment.html#handling-of-your-application-secrets)
for information on environment variables and production secrets.

## Create new schemas and run migrations

Create a schema (example: `Cat`):

```bash
./create-new-schema.sh Cat cats 'name:string age:integer'
```

Run migrations:

```bash
./run-migrations.sh
```

## Unit tests

Run all repository unit tests:

```bash
bash tests/run-tests.sh
```

These tests validate shell-script behavior by mocking `docker`/`docker-compose` calls.

## CI/CD

- **CI workflow** (`.github/workflows/ci.yml`) runs on every push and pull request:
  - shell syntax validation (`bash -n`)
  - unit tests (`bash tests/run-tests.sh`)
- **Nightly Docker workflow** (`.github/workflows/nightly-docker.yml`) runs nightly and on manual dispatch:
  - logs into Docker Hub using repository secrets `REGISTRY_USERNAME` and `REGISTRY_PASSWORD`
  - builds and pushes `wsams/wixir:nightly` and `wsams/wixir:nightly-<run_number>`

## Developing an Application

Once your application is running you may edit files and assets will compile in real time.
For example, edit:

```text
/app/lib/app_web/templates/page/index.html.eex
```

Refresh the index page and you should see your content changed without restarting the server.
