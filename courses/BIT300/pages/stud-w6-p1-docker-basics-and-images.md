---
template: page-f2
title: Week 6 | Page 1 - Docker Basics: Images, Containers, and Registries
week: Week 6 - Containers and Infrastructure as Code
---

## Learning Objectives

- Explain the difference between an image and a container, and describe what a layer is and why Docker reuses layers.
- Pull an image from a registry, start a container from it, and list, stop, and remove containers and images with the `docker` command.
- Build a local image from a Dockerfile and give it a tag that identifies its version.
- Publish a container port with `-p` and reach the service from a second machine on the same network.
- Choose an image tag that makes a build repeatable, and explain why the `latest` tag is a risk.

## Why This Matters

Containers package an application with the libraries and settings it needs, so the same image runs the same way on a laptop, a test server, and a production host. Operations teams rely on that consistency to remove a common failure, where software works on one machine and breaks on another. Lab 6.1: Docker Basics asks you to pull, run, and inspect images on your Ubuntu Server virtual machine, and the commands in this page are the ones you will use there.

A container is also a process with its own view of the file system and its own network, and what it can reach depends on how it was started. Every port you publish, every tag you choose, and every image you trust is a decision that changes what the rest of the system can reach or what it runs. Those decisions are the first part of the security thread that runs through this week.

The examples use a made-up application named `northwind/status-page`. Substitute your own image names and addresses when you work in your lab.

## Images, Containers, and Layers

### Image versus container

An image is a read-only package. It holds the file system contents, a default command, and metadata such as the ports the application expects. A container is an instance created from an image. It can be running or stopped. One image can start many containers, and each container gets its own writable layer on top of the image.

Changing a container does not change the image it came from. If you write a file inside a running container, the image is untouched. When you remove the container, its writable layer goes with it, unless the data was stored in a volume. That is why a container should be treated as disposable and an image as the thing you version and share.

### Layers

An image is built from a stack of layers. Each instruction in a Dockerfile that changes the file system produces a new layer. Docker stores each layer once and reuses it across every image that contains it. If two images start from the same base image, the base layers exist once on disk and both images refer to them.

Layers also affect build speed. Docker caches each layer. When an instruction and its inputs have not changed since the last build, Docker reuses the cached result instead of running the instruction again. Put instructions that change rarely near the top of a Dockerfile and instructions that change often near the bottom, and rebuilds stay fast. You will apply this ordering when you write your own Dockerfile.

### Registries, repositories, and tags

A registry is a server that stores images. Docker Hub is the default public registry. A repository is a named collection of related images, such as `python`. A tag selects one version inside a repository, such as `python:3.12-slim`. When you write an image name without a tag, Docker uses `latest`.

A full image reference has three parts: the registry, the repository path, and the tag. For official images on Docker Hub, Docker fills in the registry and the `library/` namespace, so the short form `python:3.12-slim` means `docker.io/library/python:3.12-slim`. Images published by other people or organizations use a namespace, such as `someuser/someimage:1.0`. Companies often run a private registry for images they build, and the reference names that server.

### Why tags matter

A tag is a label, and the publisher can move it. Tomorrow, a publisher can point `latest`, or any other tag, at different content. A pinned tag names a specific version, such as `python:3.12-slim` with a full patch version in place of the minor version, and it gives you a clear record of what your build used. Even more exact is a digest, a SHA-256 value that identifies one exact image. A reference that includes a digest cannot move, though the digest is long and has to be copied from the registry.

The `latest` tag is a risk for three reasons. It can point to a new major version with breaking changes. It records nothing about which version your build used. And two people who run the same command on different days can get different software. A build that worked last week can fail today with no change to your code. Pin the tag in every Dockerfile and every `docker run` command you write for the labs.

### Core commands

The table below lists the commands you will use most often. Each one works on images, containers, or both.

| Command | What it does | Notes |
|---|---|---|
| `docker pull IMAGE` | Downloads an image from a registry to the local machine | Does not start anything |
| `docker image ls` | Lists images stored locally | Shows repository, tag, image ID, and size |
| `docker run IMAGE` | Creates a container from an image and starts it | Add `-d` to run in the background |
| `docker ps` | Lists running containers | Add `-a` to include stopped containers |
| `docker stop NAME` | Asks a container to stop, then forces it after a timeout | The container still exists after stopping |
| `docker rm NAME` | Removes a stopped container | Add `-f` to stop and remove a running container in one step |
| `docker rmi IMAGE` | Removes a local image | Fails if a container still uses the image |
| `docker build -t NAME:TAG .` | Builds an image from the Dockerfile in the current folder | The final dot sets the build context |

Pulling and running an image with a version tag looks like this:

```bash
docker pull python:3.12-slim
docker run --rm python:3.12-slim python --version
```

The `--rm` option removes the container automatically when its command finishes. Expected output from the second command:

```text
Python 3.12.x
```

The `x` stands for the patch number in the image you pulled, which may differ from the example.

Running a container in the background and checking on it:

```bash
docker run -d --name status-demo -p 8000:8000 northwind/status-page:1.0
docker ps
docker ps -a
docker stop status-demo
docker rm status-demo
```

Expected output from `docker ps` while the container runs:

```text
CONTAINER ID   IMAGE                       COMMAND                  CREATED         STATUS         PORTS                    NAMES
3f1c2a9b7d60   northwind/status-page:1.0   "python -m http.server"  10 seconds ago  Up 9 seconds   0.0.0.0:8000->8000/tcp   status-demo
```

The `--name` option gives the container a name you can use in later commands. The `docker ps -a` command shows the same container with a status such as `Exited` after you stop it. A stopped container still exists on disk until you remove it, which is why the list of stopped containers grows over time. Remove containers you no longer need with `docker rm`, and remove images you no longer need with `docker rmi`.

### Building an image

A Dockerfile is a text file of instructions. The `docker build` command reads that file and produces an image. The `-t` option sets the name and tag of the result, and the final dot tells Docker to send the current folder to the build as its build context. Files in the build context are the only files a `COPY` instruction can use.

```bash
docker build -t northwind/status-page:1.0 .
```

A successful build ends with a line that names the image. Build output shows each step and whether Docker used a cached layer for it. Each step in that output matches one instruction in the Dockerfile, so read the file alongside the output.

### Port publishing with -p

A container has its own network namespace. A service that listens on port 8000 inside the container is reachable from inside the container, but not from the host or from other machines, until you publish that port. The `-p` option creates the link. Its form is `HOST_PORT:CONTAINER_PORT`, and the choice of host address decides who can reach the service.

| Option | Meaning | Reachable from another machine? |
|---|---|---|
| `-p 8000:8000` | Host port 8000 forwards to container port 8000 on all host addresses | Yes, if the network path and host firewall allow it |
| `-p 127.0.0.1:8000:8000` | Forwards only from the host's own loopback address | No |
| `-p 8080:8000` | Host port 8080 forwards to container port 8000 | Yes, use port 8080 in the address |
| `-p 8000` | Publishes container port 8000 on a random host port | Yes, but you must look up the assigned port with `docker ps` |

To reach the service from another machine, find the host's address on the lab network and browse to it with the published port:

```bash
hostname -I
```

On the other machine, open `http://HOST_ADDRESS:8000/`. Replace `HOST_ADDRESS` with the first address that `hostname -I` printed. You can test from the command line with `curl http://HOST_ADDRESS:8000/`. Use the host's address, not the container's address. Container addresses on the default bridge network are private to the host, so another machine cannot reach them directly.

Docker manages its own firewall rules for published ports. On Linux, those rules can allow traffic that a general host firewall rule seems to block. If a port must not be reachable from the network, do not rely on a host firewall rule alone. Bind the port to `127.0.0.1` instead, and test the result from another machine.

### Keeping data outside the container

Because a container's writable layer is removed with the container, data that must survive should go in a volume or a bind mount. A named volume is created and managed by Docker:

```bash
docker volume create status-data
docker run -d --name status-demo -v status-data:/data -p 8000:8000 northwind/status-page:1.0
```

The volume keeps its contents after `docker rm`. Removing the volume is a separate, deliberate command. The status page example does not write any data, so the volume here only shows the pattern.

## Applied: Hands-On Walkthrough

This walkthrough builds a small made-up image, runs it, reaches it from another machine, and cleans up. Do it on a scratch folder, not inside your lab repository.

**Step 1: create the sample site.** Make a folder named `status-page` and a file named `index.html` inside it. Put one line of text in the file, such as `Northwind status page, version 1.0`.

**Step 2: write the Dockerfile.** In the same folder, create a file named `Dockerfile` with these three lines. The base image is a pinned tag, not `latest`:

```dockerfile
FROM python:3.12-slim
WORKDIR /site
COPY index.html .
CMD ["python", "-m", "http.server", "8000"]
```

**Step 3: build and tag the image.**

```bash
docker build -t northwind/status-page:1.0 .
docker image ls northwind/status-page
```

The `docker image ls` output lists one row with the tag `1.0`. The first build pulls the base image if it is not already local, so the first build takes longer than later builds.

**Step 4: run it in the background with a published port.**

```bash
docker run -d --name status-demo -p 8000:8000 northwind/status-page:1.0
docker ps
```

Confirm that the PORTS column shows `0.0.0.0:8000->8000/tcp`. That output means the port is published on all host addresses.

**Step 5: test on the host and from another machine.**

```bash
curl -s http://localhost:8000/
```

The command prints the one line of text from `index.html`. Then, from a second machine on the same network, browse to `http://HOST_ADDRESS:8000/`. If the page loads on the host but not on the second machine, use the troubleshooting table below.

**Step 6: read the logs.** Each request the server receives appears in the container log:

```bash
docker logs status-demo
```

Expected output includes a line for each request, similar to this, with the time and the client address:

```text
127.0.0.1 - - [timestamp] "GET / HTTP/1.1" 200 -
```

**Step 7: change the content and tag a new version.** Edit `index.html` so the text says version 1.1. Build with a new tag:

```bash
docker build -t northwind/status-page:1.1 .
docker image ls northwind/status-page
```

Both versions now exist locally. The `1.0` image still contains the old text, which shows that a tag names a fixed build and that the new tag did not change the old image. Pinning and tagging each build is how a team can roll back to a known version.

**Step 8: stop, inspect, and remove.**

```bash
docker stop status-demo
docker ps
docker ps -a
docker rm status-demo
docker rmi northwind/status-page:1.1 northwind/status-page:1.0
```

After `docker stop`, `docker ps` no longer lists the container, but `docker ps -a` still does, with a status of `Exited`. After `docker rm`, the container is gone. The `docker rmi` command fails if a container still uses the image, so remove containers first.

## Security Considerations

Start with the image. Pull images only from sources you can name, such as official images, images from your own organization, or images your course has listed. An image is software that will run on your machine with whatever access the container has, so an unknown image is an unknown program. Check the publisher and the tag before you run anything.

Pin the tag, and when the build must be exact, use a digest. An unpinned image can change between two runs of the same command, which means a change in behavior or a change in the packages with known vulnerabilities. Image scanners such as Trivy report known vulnerabilities in image layers, and a pinned version gives a scanner a fixed target to report on.

Published ports bind to all host addresses by default. A service that should only be used from the host itself should be published with `127.0.0.1`. Do not publish database or administration ports to the network unless the lab requires it, and when you do, record the port in your notes so it can be closed later.

Never place passwords, tokens, or keys in an image. Anyone who can pull the image can read the layers, and a value that was deleted in a later layer is still in an earlier one. This is covered in more detail later this week.

This page supports PLO3, because the choices here about tags, ports, and image sources decide what runs and who can reach it.

## Real-World Context

Production teams build images in an automated pipeline, push them to a registry, and deploy by tag or digest. They keep the build history so that a rollback is a change of tag, not a rebuild. Public registries, cloud-provider registries, and private registries all follow the same reference format, so the commands in this page apply in each of them.

Some things have changed. Container runtimes below the `docker` command, such as containerd, now do much of the work, and orchestration platforms can run images that were built with other tools. Some things have not changed. Images, layers, tags, registries, and the meaning of a published port work the same way they did when Docker first became common, and the operational habits of pinning, scanning, and not trusting `latest` are still the standard advice.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Using `latest` in a Dockerfile or a `docker run` command | The tag moves, so the same command can produce different software on different days | Pin a specific version tag, and use a digest when the build must be exact |
| Publishing a port with `-p 8000:8000` when only the host needs it | The service becomes reachable from the network | Publish with `-p 127.0.0.1:8000:8000` for host-only access |
| Using the container's address to reach the service from another machine | Container addresses are private to the host's bridge network | Use the host's address and the published host port |
| Running `docker rm` on a container that is still running | Docker refuses, or the running process is lost without a clean stop | Run `docker stop` first, or use `docker rm -f` only on purpose |
| Leaving off the final dot in `docker build` | Docker has no build context, so `COPY` cannot find any files | Run the build from the folder that holds the Dockerfile, with `.` at the end |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| Docker reports a permission error when it connects to the daemon | Your user is not allowed to use the Docker socket | Run the command with `sudo` in the lab. Membership in the `docker` group and its risks are covered later this week |
| The page loads on the host but not on another machine | The port is bound to `127.0.0.1`, the wrong host address was used, or a host firewall rule blocks the port | Check the PORTS column in `docker ps`, confirm the address from `hostname -I`, and test with `curl` from the other machine |
| The name is already in use when you run a container | A stopped container with the same name still exists | Run `docker ps -a`, then `docker rm` the old container, or choose a new name |
| The host port is already allocated | Another process or container already uses that host port | Find the user of the port with `docker ps`, stop it, or publish on a different host port |
| A pull fails because the image cannot be found | The image name or tag is misspelled, or the tag does not exist | Check the repository name and tag on the registry's web page |
| A build fails with a message that a file was not found | The file is outside the build context, or the Dockerfile is in a different folder | Run the build from the folder that contains the Dockerfile and check the file name |

## Resources

- Docker documentation: https://docs.docker.com/
- Docker Hub, for public images and tags: https://hub.docker.com/
- OWASP, for general application and container security guidance: https://owasp.org/
