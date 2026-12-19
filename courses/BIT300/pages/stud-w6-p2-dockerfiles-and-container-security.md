---
template: page-f2
title: Week 6 | Page 2 - Dockerfiles, Non-Root Containers, and Secrets in Images
week: Week 6 - Containers and Infrastructure as Code
---

## Learning Objectives

- Write a Dockerfile that uses FROM, WORKDIR, COPY, RUN, EXPOSE, USER, and CMD, and explain what each instruction adds to the image.
- Order Dockerfile instructions so that the build cache reuses layers that have not changed.
- Use a `.dockerignore` file to keep files such as version control data and local settings out of the build context.
- Explain why `ARG` and `ENV` must not carry secrets, and name at least two safer ways to supply a secret.
- Run a container as a non-root user, check the user a container runs as, and explain why a root process inside a container still matters.
- Explain why membership in the `docker` group gives root-level control of the host.

## Why This Matters

A Dockerfile is the record of how an image was built. When the file is clear and pinned, anyone can rebuild the same image and inspect what it contains. When it is careless, the image carries extra files, weak defaults, and sometimes credentials that remain readable long after someone thought they were removed. Most of the security problems in container work start in the Dockerfile, which is why Lab 6.2: Docker Web Server asks you to change its base image and its user settings.

Containers also share the host's kernel, and the Docker daemon runs with root privileges on the host. Those two facts shape the rules in this page. A process running as root inside a container has more power than it needs, and anyone who can control the Docker daemon can control the host. Both points matter for PLO3, and the habits you build here carry into every later pipeline you write.

The examples use a made-up Python web application named `northwind/status-page`, with placeholder names for any values that would be secrets in a real project. Replace the placeholders with your own lab values, and never place a real credential in a Dockerfile or in any file that you commit.

## Dockerfile Instructions

### The instructions you will use

A Dockerfile is read from top to bottom. Each instruction either sets up the build or changes the file system, and most of the instructions that change the file system create a new layer. The table below lists the instructions this course uses.

| Instruction | Purpose | Notes |
|---|---|---|
| `FROM` | Names the base image that the build starts from | Always pin a specific tag. Every Dockerfile starts with this instruction |
| `WORKDIR` | Sets the working directory for later instructions and for the running process | Creates the directory if it does not exist |
| `COPY` | Copies files from the build context into the image | Preferred over `ADD` for plain files, because it does only the copy |
| `RUN` | Runs a command during the build and saves the result in a new layer | Use it to install packages and create users, not to start services |
| `ENV` | Sets an environment variable that stays in the image and in every container from it | Visible to anyone who inspects the image. Never use it for secrets |
| `ARG` | Sets a variable that exists only during the build | Build arguments are still recorded in the image history. Never use it for secrets |
| `EXPOSE` | Documents the port the application listens on | Does not publish the port. The `-p` option on `docker run` still does that |
| `USER` | Sets the user name or numeric ID that later instructions and the container process run as | Set it after installing software that needs root |
| `CMD` | Sets the default command the container runs when it starts | A command given on `docker run` replaces it |

A complete example for the made-up application follows. Read it line by line before you build it:

```dockerfile
# Pinned base image. The tag names one version of the Python runtime.
FROM python:3.12-slim

# Working directory for the application files.
WORKDIR /app

# Copy the dependency list first so the install step below is cached.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application after the install step.
COPY . .

# Create a system group and user for the application, then switch to it.
RUN groupadd --system app && useradd --system --gid app app
RUN chown -R app:app /app
USER app

# The port the application listens on. This documents it; it does not publish it.
EXPOSE 8000

# The default command. It replaces the image's default when a command is given to docker run.
CMD ["python", "-m", "http.server", "8000"]
```

The `RUN` instruction that creates the user runs as root, because the user does not exist yet. The `USER` instruction then switches the running process to that user. Instructions after `USER` run as that user too, so file permissions must allow it to do its work. The `chown` line gives the application user ownership of the application folder.

### Ordering for the build cache

Docker reuses a cached layer only when the instruction and everything it depends on are unchanged. A `COPY . .` instruction depends on every file in the project, so any edit to any file invalidates it and every later layer. In the example, copying `requirements.txt` first means the slow `pip install` step is cached until the dependency list changes. Editing the application code only rebuilds the layers from the `COPY . .` step down.

The usual pattern is this: base image and system packages first, dependency files next, dependency install after that, application code last. Reversing that order is one of the most common reasons a build takes minutes when it should take seconds.

## The .dockerignore File

The build context is everything in the folder you pass to `docker build`. A `COPY . .` instruction copies whatever is in that context, including hidden folders. A `.dockerignore` file lists paths that are excluded from the context before the build starts. It uses the same kind of patterns as `.gitignore`.

```text
.git/
.gitignore
.env
*.pem
*.key
secrets/
__pycache__/
*.pyc
```

Without this file, a project folder that contains a `.git` directory copies the full version control history into the image. A `.env` file or a private key copied into the context ends up in a layer. Excluding files from the context keeps them out of the image, but it does not remove them from your project folder, so keep the real secrets out of the project folder whenever you can.

Note that `.dockerignore` controls what the build can see. It does not hide files from a later `COPY` that names a path explicitly, and it does not protect files from people who can read the image. Treat it as one control among several.

## ARG, ENV, and Secrets

### Why build arguments and environment variables are not secret storage

`ARG` and `ENV` look like reasonable places for a password, because they are how Dockerfiles take configuration. Both are recorded in the image. A build argument appears in the image history, which `docker history` shows. An environment variable is stored in the image configuration, which `docker inspect` shows. Anyone who can pull the image can read both.

Deleting a value later does not help. Each layer is a separate snapshot. If a `RUN` instruction writes a secret to a file and a later `RUN` instruction deletes that file, the secret still exists in the earlier layer. The deletion only hides the file from the final file system view. Anyone who looks at the layers can recover it.

### Safer ways to supply secrets

| Method | Visible in the image? | Appropriate use |
|---|---|---|
| `ARG` holding a password or token | Yes, in the image history | Never for secrets |
| `ENV` holding a password or token | Yes, in the image configuration | Never for secrets |
| `ENV` holding a non-secret setting, such as a log level or port number | Yes, and that is acceptable | Non-sensitive configuration |
| Environment variable supplied when the container starts, with `-e` or `--env-file` | No, because nothing is stored in the image | Runtime configuration. The file or shell history that holds the value still needs protection |
| BuildKit secret mount at build time | No, because the secret is not written to a layer | Credentials needed during the build, such as a package registry token |

A BuildKit secret mount makes the secret available to one `RUN` instruction and does not save it in a layer. The syntax below uses placeholder names.

```dockerfile
RUN --mount=type=secret,id=registry_token \
    sh -c 'pip install --index-url "https://$(cat /run/secrets/registry_token)@pypi.example.com/simple" -r requirements.txt'
```

```bash
docker build --secret id=registry_token,src=./registry_token.txt -t northwind/status-page:1.2 .
```

The file `registry_token.txt` holds a placeholder value in this example. It belongs in your local folder, is listed in `.gitignore` and `.dockerignore`, and is never committed. Runtime secrets for a running service belong in a secrets store or in a value supplied at start time.

## The USER Directive and Root in a Container

### What the default user is

Most base images start processes as root, which is user ID 0, unless the Dockerfile says otherwise. Many official web server images start their master process as root and then run worker processes as a service account. Check the documentation for the image you use. You can see the user that a container runs as with the `id` command:

```bash
docker run --rm northwind/status-page:1.1 id
```

If the image has no `USER` instruction, the output shows `uid=0(root)`. After the `USER app` instruction in the example, the output shows the application's numeric ID and name, similar to this:

```text
uid=999(app) gid=999(app) groups=999(app)
```

The numbers depend on the image. What matters is that the process is no longer root.

### Why root in a container still matters

A container uses kernel features to separate its processes, files, and network from the host. That separation is strong, but it is not a guarantee. Kernel and runtime flaws have allowed container processes to escape their isolation in the past. A root process gives an attacker more options in that situation than a service account with no special rights.

Root inside a container also has more power over anything mounted from the host. If a container mounts a host folder and runs as root, files it creates in that folder are owned by root on the host. A non-root user with write access only to the folder it needs limits what a compromised application can change.

Running as a non-root user is one layer among several, alongside pinned images, limited ports, and secrets kept out of images.

### Numeric IDs

A `USER` line can name a user or give a numeric ID. Named users depend on the image's account database. A numeric ID is clearer, and some platforms check that a container runs as a non-zero numeric ID before they start it. A Dockerfile can use `USER 10001:10001` with a group, provided the ID is valid in the image. Use the name form in the course examples and be ready to switch to a numeric form when a platform requires it.

## The docker Group and Host Control

### Why group membership is root-level access

The Docker daemon is a service that runs with root privileges on the host. The `docker` command talks to the daemon through a local socket. On Linux, a user in the `docker` group can use that socket without `sudo`. The daemon will then start containers on request, and a container can be started with options that map host folders and devices into it.

That means a user who can start containers can usually read and change any file on the host. The user does not need to log in as root to get that result. Membership in the `docker` group is therefore equivalent to root access on the host, and it should be granted only to accounts that already have that level of trust.

You can check group membership with the `groups` command. If a Docker command reports a permission error, running that one command with `sudo` avoids giving any account more power. If you add an account to the group on a lab machine, log out and back in before the change takes effect, and record the change so that it can be reversed later.

```bash
groups
sudo usermod -aG docker ACCOUNT_NAME
```

Replace `ACCOUNT_NAME` with the account you are changing. The second command grants the account root-level control of the host, so do not run it on a shared machine without the instructor's approval.

Docker also offers a rootless mode, in which the daemon runs without root on the host. It has its own limits and setup steps. Check the Docker documentation before you depend on it.

The same risk applies to any automation account that drives Docker. A build job, a service account, or a script that can run `docker` has the same power as a root shell on the host, and that account needs the same protection.

## Applied: Hands-On Walkthrough

This walkthrough hardens the made-up status page from earlier this week and then checks each change. Work in a scratch folder.

**Step 1: exclude files from the build context.** Create a `.dockerignore` file with these lines. Also create a placeholder file named `local.env` containing `EXAMPLE_SETTING=placeholder`, to confirm that the exclusion works:

```text
.git/
local.env
*.pem
```

**Step 2: rewrite the Dockerfile with a pinned base and a non-root user.** Use the file shown earlier in this page, and replace `requirements.txt` with an empty file for this exercise. Build the image as version 1.1:

```bash
touch requirements.txt
docker build -t northwind/status-page:1.1 .
```

**Step 3: confirm the excluded file did not reach the image.** Run a container that lists the application folder:

```bash
docker run --rm northwind/status-page:1.1 ls -la /app
```

The output should not include `local.env`. If it does, check that `.dockerignore` is in the same folder as the Dockerfile.

**Step 4: confirm the process user.**

```bash
docker run --rm northwind/status-page:1.1 id
```

The output shows the application user, not root. Then confirm the process cannot write to a folder it does not own, which is a useful test of the permissions. Run `docker run --rm northwind/status-page:1.1 touch /usr/local/testfile`. The command should fail with a permission error.

**Step 5: see what a build argument records.** Build a second image with a placeholder value passed as a build argument. Add the line `ARG DEMO_VALUE` above the `CMD` line in a copy of the Dockerfile, then build:

```bash
docker build --build-arg DEMO_VALUE=placeholder-value-123 -t northwind/status-page:arg-demo .
docker history --no-trunc northwind/status-page:arg-demo
```

Look for the placeholder value in the history output. This is the reason a password passed through `ARG` is not private. Delete the demo image when you finish:

```bash
docker rmi northwind/status-page:arg-demo
```

**Step 6: see what an environment variable records.** Add `ENV DEMO_SETTING=non-secret-value` to the Dockerfile, rebuild, then run:

```bash
docker inspect --format '{{range .Config.Env}}{{println .}}{{end}}' northwind/status-page:1.1
```

The output lists the environment variables stored in the image. A value like this is fine for a setting such as a log level, and the same command would show a password just as clearly. Remove the `ENV` line when you finish.

**Step 7: decide what to do with a leaked value.** If a real credential ever appears in an image history, deleting the image is not enough. Anyone who has pulled the image has a copy, so the credential must be revoked and replaced at its source. Write this rule in your notes now, because the habit matters more than any one command.

## Security Considerations

Keep secrets out of the Dockerfile, out of build arguments, out of environment variables in the image, and out of the project folder that you commit. Use placeholders in every example you write, and check your files before each commit. When a secret is needed at build time, use a BuildKit secret mount. When it is needed at run time, supply it when the container starts from a store the host controls.

Run processes as a non-root user, and check the result with `id`. Give that user write access only to the paths it needs. Treat a base image that starts as root as a setting to change, not a default to accept.

Use `.dockerignore` to keep the build context small and clean. Exclude version control data, local environment files, and private keys, and review the context before a build that will be shared.

Keep the Docker group and the Docker socket limited to accounts that already have root-level trust. A user who can run `docker` can change the host, so grant the group the same care you would give to a root login.

This page supports PLO3. The rules here determine what is inside an image, who controls the process that runs it, and who can control the host that runs the containers.

## Real-World Context

Teams keep the Dockerfile in version control and review changes to it like application code. They pin base images, often by digest, rebuild on a schedule so security fixes reach the image, and inject secrets through the platform's secret store rather than the Dockerfile. Multi-stage builds are now common, so compilers stay out of the final image. Rootless runtimes and platforms that refuse root containers by default are more available. Some things have not changed: secrets in layers are still recoverable, root in a container still has more power than a service account, and the Docker daemon still runs with root privileges.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Passing a password with `ARG` or setting it with `ENV` | Both are recorded in the image, and anyone who pulls the image can read them | Supply secrets at run time or with a BuildKit secret mount, and keep configuration values non-secret |
| Deleting a secret in a later `RUN` instruction | The earlier layer still contains the secret | Never write the secret into a layer in the first place |
| Copying the whole project folder without a `.dockerignore` file | Version control history, local settings, and private keys end up in the image | Add a `.dockerignore` file and check what the image contains with `ls` |
| Leaving the default root user in place | A compromised process has more power than it needs | Add a `USER` instruction after the install steps, and confirm with `id` |
| Placing `COPY . .` before the dependency install | Every code edit invalidates the cache for the install step | Copy the dependency file first, install, then copy the rest of the code |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| The container cannot write to its application folder after the `USER` line | The folder is owned by root and the process runs as the application user | Add a `chown` step before `USER`, or use `COPY --chown` for the files that need it |
| The build fails at the `useradd` step | The base image is not Debian-based, or the group or user name already exists | Check the base image's documentation for its user commands, and confirm the names are unused |
| A file you excluded still appears in the image | The `.dockerignore` file is missing, misnamed, or in the wrong folder | Put the file beside the Dockerfile, check the name exactly, and rebuild without the cache |
| The `docker` command reports a permission error | The account is not in the `docker` group, or the group change has not been applied | Use `sudo` in the lab. If group membership was changed, log out and back in first |
| The secret mount step fails with an unknown option | The Docker or BuildKit version on the machine is too old for the option | Check the Docker version with `docker version` and update, or use the instructor's approved method |
| The build cache never seems to help | The `COPY . .` line runs before the install step, or a file the build copies changes on every run | Reorder the instructions and check what changes between builds |

## Resources

- Docker documentation, including Dockerfile reference and build secrets: https://docs.docker.com/
- OWASP, for general container and application security guidance: https://owasp.org/
- NIST, for general cybersecurity framework guidance: https://www.nist.gov/
