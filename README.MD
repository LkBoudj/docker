````md
# Docker Basics Course (Node CLI + Postgres + Compose)

This repo is a **beginner Docker learning project**:
- Run a **Node.js CLI** inside Docker (interactive terminal).
- Use **bind mount** for live editing.
- Use **nodemon polling** for Windows file-change detection.
- Use **Docker Compose** to run multiple services: `app` + `postgres`.
- Persist DB data with a **named volume**.
- Add **healthcheck** and start `app` only when `db` is healthy.

---

## 1) Dockerfile (Node CLI)

Example Dockerfile (dev-friendly with nodemon + polling):
```dockerfile
FROM node:20

WORKDIR /app

RUN npm i -g nodemon
ENV CHOKIDAR_USEPOLLING=true

CMD ["nodemon", "--legacy-watch", "index.js"]
````

### Build image

```bash
docker build -t myapp:01 .
```

* `-t myapp:01` tags the image.
* `.` is the build context (current folder).

### Run container (interactive)

```bash
docker run --rm -it myapp:01
```

* `--rm` removes container after stop
* `-it` enables interactive terminal (stdin + tty)

---

## 2) Bind Mount (live code without rebuild)

Run using your local folder mounted into `/app`:

```powershell
docker run --rm -it -v "$((Get-Location).Path):/app" myapp:01
```

Why polling?

* On Windows, file events from bind mounts may not be detected.
* `CHOKIDAR_USEPOLLING=true` + `--legacy-watch` fixes that for nodemon.

---

## 3) Docker Compose (app + postgres)

Example `docker-compose.yml`:

```yaml
services:
  db:
    image: postgres:16
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
      POSTGRES_DB: appdb
    volumes:
      - pgdata:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U postgres -d appdb"]
      interval: 5s
      timeout: 3s
      retries: 10

  app:
    build: .
    image: myapp:compose
    volumes:
      - .:/app
    environment:
      - CHOKIDAR_USEPOLLING=true
    command: ["nodemon", "--legacy-watch", "index.js"]
    tty: true
    stdin_open: true
    depends_on:
      db:
        condition: service_healthy

volumes:
  pgdata:
```

### Run compose (detached)

```bash
docker compose up -d
```

### Check status (healthy/unhealthy)

```bash
docker compose ps
```

### Logs

```bash
docker compose logs -f
docker compose logs -f db
```

### Stop and remove containers (keep volumes)

```bash
docker compose down
```

### Stop and remove containers + volumes (DELETE DB data)

```bash
docker compose down -v
```

---

## 4) Test Postgres inside the container

Open psql:

```bash
docker compose exec db psql -U postgres -d appdb
```

Inside psql:

```sql
SELECT 1;
\q
```

Persistence test:

```bash
docker compose exec db psql -U postgres -d appdb
```

```sql
CREATE TABLE test (id int);
INSERT INTO test VALUES (1);
SELECT * FROM test;
\q
```

Restart services:

```bash
docker compose down
docker compose up -d
```

Verify data still exists:

```bash
docker compose exec db psql -U postgres -d appdb -c "SELECT * FROM test;"
```

---

## Key Concepts Learned

* Image vs Container
* `docker build` / `docker run`
* `-it` interactive containers
* Bind mounts: `-v host_path:/container_path`
* Named volumes for DB persistence
* Docker Compose multi-service setup
* Healthchecks + `depends_on` with `service_healthy`

```

إذا تحب، الخطوة الجاية في الدورة (04) تكون: **Networks + Ports + Inspect** (مثل `docker network ls`, `inspect`, وربط app بقاعدة البيانات عبر `db:5432`).
::contentReference[oaicite:0]{index=0}
```
