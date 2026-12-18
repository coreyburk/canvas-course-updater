---
template: instructor
title: Instructor Notes - Week 6 | Page 1 - Containers, Images, and Docker Basics
week: Week 6 - Containers and Infrastructure as Code
---

## Learning Objectives

- Explain how a container differs from a virtual machine, naming what each one virtualizes and what it shares with the host.
- Distinguish an image, a layer, a container, and a registry, and state which of them a `docker run` command starts.
- Explain why a pinned tag or digest is a control, and why `latest` is not a version number.
- Run the Docker Basics lab flow on the Ubuntu Server target and diagnose the common installation failures without being handed the fix.

## Key Teaching Points

- Open with "it works on my machine." The problem is that the runtime environment, including library versions and paths, is not part of what gets shipped. A container ships the application together with the things it needs to run.
- A container shares the host kernel. A virtual machine carries its own guest operating system. That single difference explains the startup time, the size, and where the isolation boundary sits.
- An image is a read-only template built from layers. A container is a running instance of an image with a thin writable layer on top. One image can start many containers.
- Each Dockerfile instruction that changes the filesystem adds a layer. Layers are cached and shared, so the choice of base image affects every image built on top of it.
- A registry stores and serves images. Docker Hub is the default registry for the first lab. GitHub Container Registry comes in the Week 5 pipeline work and returns in the Week 7 scanning work.
- A tag is a label that the publisher can move. A digest identifies the exact content of an image. `latest` means whatever was pushed last.
- An unpinned base image means a build can change with no change in the student's repository. That is the reproducibility and supply chain problem this week addresses.
- `docker run` creates a container from an image and starts it. It does not install the application on the host. It pulls the image into a local cache if the image is not already there.
- Installing Docker on Ubuntu Server involves three things: the daemon, the socket the client talks to, and group membership. Most first-session failures come from one of the three.
- The daemon runs as root. Control of the daemon is control of the host. The hardening work later this week builds on this point.

## Lecture Content: Containers Versus Virtual Machines

Start with the opener, "it works on my machine," and ask for one example from the room. Typical answers are a different library version, a path that exists on one laptop only, or a tool installed once and forgotten. Each example is an environment difference. A container does not remove the need to write correct code. It removes one large class of environment difference by packaging the runtime with the application.

Then draw the whiteboard comparison. In the first column, draw hardware at the bottom, then a hypervisor, then one guest operating system per virtual machine, then the application on top of each guest. In the second column, draw hardware, then the host operating system, then the container runtime, then each application as its own box. Ask students to count the operating systems in each column. The virtual machine column has one per machine. The container column has one, shared.

A container is a process on the host that the kernel isolates using namespaces and resource limits. It has its own view of the filesystem, network, and process list, but it is still a host process. Students on Windows or macOS may have Docker Desktop, which runs a Linux virtual machine underneath. The Ubuntu Server lab target has no such layer, which is one reason the lab runs there.

> **Teaching note:** Students often hear "containers are lightweight VMs" and conclude that containers are as strong a boundary as a virtual machine. They are a useful boundary, but the kernel is shared. A flaw in the kernel can cross it. Ask the class what would happen if a process inside a container exploited a kernel bug. The answer leads directly into the hardening work later this week.

## Lecture Content: Images, Layers, Registries, and Tags

Define the four terms in order. An image is the template. A layer is one filesystem change inside the image. A container is a running instance. A registry is the server that stores images and serves them by name and tag. Show that one image can start three containers at once, each with its own writable layer, and that deleting a container does not delete the image.

Run the demonstration live. The instructor sequence is short: run the hello-world image to show the pull and run cycle, pull the nginx base image at its pinned tag, start an nginx container with a port mapping, check it with `docker ps`, and stop and remove it. The port mapping is the key point for the next page.

```bash
docker run --rm hello-world
docker pull nginx:<pinned-tag>
docker run -d -p 5555:80 --name demo-web nginx:<pinned-tag>
docker ps
docker rm -f demo-web
```

Replace `<pinned-tag>` with the exact tag chosen for the lab.

Then address tags. The line `FROM nginx` names no tag, so Docker uses `latest`. The publisher can push a new image under that name at any time. Two builds on different days can produce different images from the same Dockerfile, and nothing in the student's repository changed. A pinned tag such as a version number narrows that drift. A digest pins the exact content and is the strictest form. Students should learn both, and should learn that a pinned tag still needs an update policy, because an old version can carry known vulnerabilities.

## Lecture Content: The Docker Basics Lab Flow

Docker Basics is the graded first lab of the week. Its three parts build on each other.

Part 1 installs Docker Engine on the Ubuntu Server VM and confirms the daemon runs. Students then run the hello-world image. Part 2 pulls the pinned base image and runs it, and students check the image list and the container list. Part 3 has students write a small Dockerfile, build it with a tag, and run the result. The graded output is the build and run record, not a particular file layout.

Part 3 can be run as an in-class item or as homework. This page uses the homework approach: parts 1 and 2 run in the first session, part 3 is started there and finished as homework, and the next session opens with a check of the build. Students should take a VM snapshot before installing so a broken install can be rolled back.

## Lecture Content: Common Installation Failures on Ubuntu Server

Most Docker Basics trouble falls into a short list. Teach the list before the lab so students can match symptoms to causes.

- **Permission denied on the Docker socket.** The user is not in the `docker` group, or the shell session started before the group change. The fix is to add the user to the group and start a new login session. The wrong fix is to loosen the socket's permissions or to run every command under sudo as a habit. Both weaken the host, and the hardening work later this week explains why.
- **Cannot connect to the Docker daemon.** The service is not running. Students check the service status with systemctl and start it. This is a fix for the service, not a reason to change any permissions.
- **Mixed packages.** A student who followed two install guides may have both the Ubuntu-packaged Docker and Docker's own repository packages on the same machine. The result can be a daemon that will not start or a client and daemon with different versions. The fix is to remove the stray packages cleanly and install once from one source.
- **Port already allocated.** The error names the host port. A container from an earlier step still holds it. `docker ps` shows the container, and the fix is to remove that container, not to pick a random port and move on.
- **Image pull fails.** Usually the VM has no working route to the registry. The network mode chosen in Week 1 decides this. Check DNS and outbound access from the VM before blaming Docker.
- **Disk fills.** The default VM disk from the Week 1 template can be small. Image layers accumulate under the Docker data directory. Students check free space with a disk usage command before a large pull.
- **Package manager lock.** Background updates can hold the apt lock during an install. Students wait for the lock to clear rather than deleting lock files.

> **Teaching note:** The fix for permission errors is the first place a shortcut becomes a habit. If students learn to chmod the socket, they have learned to weaken the host to get past an error. Make the group fix the only accepted fix and say why in the first session.

## Classroom Exercises

**Exercise 1: The opener.** Ask each student to name one "works on my machine" failure they have had. Expected answers include different library versions, a missing tool, a path that only exists on one machine, and a setting that was changed by hand. Point out that a container fixes the runtime portion of these failures. It does not fix a bug in the code.

**Exercise 2: Two columns on the whiteboard.** Ask the class to count operating systems in the virtual machine column and the container column. Expected answer: one per virtual machine versus one shared. Follow with the question, "what does sharing the kernel make faster, and what does it make riskier?" Expected answer: startup and density are better, and the isolation boundary is weaker than a separate guest.

**Exercise 3: Which build can change?** Show two Dockerfile first lines, one with a bare image name and one with a pinned tag. Ask which one can produce a different image next month with no change to the repository. Expected answer: the bare name. Then ask how a student would prove which version they built. Expected answer: record the tag and, for stronger proof, the digest, in the build record.

## Lab Setup and Scaffolding

Prerequisites come from earlier weeks. Students need the Ubuntu Server VM from Week 1, SSH key login from Week 1, and the Linux Mint control node from Week 1 with its key pair. The Week 4 hardening, which turns off password logins, is already in place, so Docker installation is done over the key session. Students should take a VM snapshot before installing Docker.

The graded item this week is Docker Basics. The Docker Web Server lab depends on it and cannot start until the daemon works and a basic image runs.

The graded discussion, Discussion 3, covers Phoenix Chapters 17 to 29. Initial posts are due midweek and two peer replies are due at the end of the week. This discussion uses the same grading idea as earlier Phoenix discussions: an insight from the reading, then specific replies. Students should not paraphrase the book's dialogue. Ask them to tie one chapter's event to a stage of the pipeline or a step in the container workflow.

Expected trouble spots are the install failures above. The most common is the socket permission error, which appears after the group change and clears only with a new session. Plan time for it. The second most common is a port clash from a container left running from an earlier step.

## Dependencies and Interactions

This topic depends on the Week 1 VM, snapshots, and key logins, and on the Week 4 habit of configuration that survives re-running. An install that breaks the host on a second run is the same failure the configuration work warned about.

The Dockerfile lives in the student's repository and is reviewed like any other file, which builds on Git from earlier weeks. The Week 5 pipeline builds and tests the image, and Week 7 adds image scanning. The OpenTofu lab later this week declares containers as code. The daemon's root-level control is the link to the security thread and to the follow-on course.

## Security Considerations

The main risk this week is the unpinned base image. A build that pulls `latest` can absorb a vulnerable or altered image without any review. Pinning is the first control, and students should be able to point to the line in their Dockerfile that makes the choice. This is a PLO3 point about controls that produce evidence.

Image source matters too. Students should pull from official or verified publishers and check the name carefully, since look-alike image names exist. The docker group and the socket are the largest host risk in the week, and the hardening work later this week covers them in depth. The Docker Basics lab needs no secret. If a student asks how to pass a password to a container, answer with the rule from the hardening work later this week.

## Modern Context

Containers are standard across the industry, and the image format is a published open standard that several runtimes can read. Docker Engine on Linux remains a common default, and rootless modes and alternative runtimes such as Podman are common choices in some teams. The concepts in this page, including layers, registries, tags, and the difference from a virtual machine, have been stable for years. The changes are in the tooling and in the supply chain controls around it.

Pinned digests and image signing are now common. Use the current installation steps from Docker's own documentation, not an older blog post, when preparing the lab VM.

## What's Current

- **Container images and runtimes:** The image format is a standard that several engines share. Docker is one implementation, not the only one.
- **Rootless containers:** Runtimes can run without a root daemon. The course uses the root daemon in the lab and teaches the risk.
- **Pinned tags and digests:** Teams pin base images and record digests so builds are reproducible and reviewable.
- **Hardened base images:** Vendors publish minimal base images, and the available options change over time.

## Reference Links

- https://docs.docker.com/
- https://opencontainers.org/
- https://git-scm.com/doc
- https://owasp.org/
