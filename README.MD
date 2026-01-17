````md
# Simple Node.js CLI with Docker (Learning Basics)

This repo is a **minimal Node.js CLI app** that reads text from the terminal and prints it back.
The goal is to learn the **core Docker commands** (build/run/interactive/shell).

---

## Project files

### `index.js`
Reads input from the terminal, prints.

### `Dockerfile`
Builds a Node image and runs the CLI app inside a container.

---

## Requirements
- Docker installed
- (Optional) Node.js on your machine is NOT required to run the app, only Docker.

---

## Dockerfile (example)
```dockerfile
FROM node:20
WORKDIR /app
COPY index.js .
CMD ["node", "index.js"]
````

---

## Build the image

```bash
docker build -t myapp .
```

**What it does:**

* Builds a Docker **image** from the `Dockerfile`
* `-t myapp` names the image `myapp`
* `.` means “use current folder as build context”

---

## Run the container (console output only)

```bash
docker run --rm myapp
```

**What it does:**

* Runs a **container** from image `myapp`
* `--rm` deletes the container automatically after it stops

> If your app needs keyboard input, use `-it` (next section).

---

## Run interactive (keyboard input)

```bash
docker run --rm -it myapp
```

**What it does:**

* `-i` keeps STDIN open (allows typing)
* `-t` allocates a terminal (TTY) for better terminal experience

---

## Open a shell inside the container

```bash
docker run --rm -it myapp sh
```

Inside the container you can run:

```sh
ls
pwd
node index.js
```

### Exit the container shell

* Type:

```sh
exit
```

* Or press: **Ctrl + D**

---

## Useful Docker commands

List images:

```bash
docker images
```

List running containers:

```bash
docker ps
```

List all containers (including stopped):

```bash
docker ps -a
```

---

## Notes

* Because this is a **CLI app** (not a web server), we **do not** use `-p` (port mapping).
* If you later build a web server (Express), then you will use `-p HOST:CONTAINER`.

```
::contentReference[oaicite:0]{index=0}
```
