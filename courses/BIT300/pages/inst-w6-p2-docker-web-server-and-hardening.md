---
template: instructor
title: Instructor Notes - Week 6 | Page 2 - Docker Web Server: Pinning, Non-Root Containers, and the Docker Group
week: Week 6 - Containers and Infrastructure as Code
---

## Learning Objectives

- Explain what a published port does, which side of the mapping is the host, and what the bind address controls.
- Write a Dockerfile that pins its base image, copies a custom page into the web root, and sets a non-root user.
- Explain why root inside a container still matters, and why the docker group is root-equivalent on the host.
- Check a built image for a pinned tag, a non-root user, and build-time leaks, using commands rather than trust.

## Key Teaching Points

- A port mapping such as `-p 5555:80` has two sides. The left side is the host port that the VM listens on. The right side is the port the process inside the container listens on.
- The bind address decides who can reach the published port. Binding to loopback limits access to the VM itself. Binding to all addresses lets other machines on the network connect, which is what the lab needs.
- Published ports can bypass host firewall rules written with UFW, because Docker writes its own firewall rules. Firewall checks therefore have to include the container path.
- The official nginx image starts its master process as root so it can bind port 80. Workers run as an unprivileged user. A student who sets a non-root user on that image without other changes will see it fail.
- The `USER` directive sets the default user for the container's process. Root inside a container is still root for the purposes of file writes to mounted paths and for kernel attack surface.
- `.dockerignore` controls what enters the build context. It keeps the `.git` folder, local environment files, and key files out of the image.
- Build arguments and environment variables are not secret stores. Build arguments appear in the image history. Environment variables appear in the image configuration.
- A member of the docker group can start a container that mounts the host filesystem, which gives root-level control of the host.
- Part 2 of the Docker Web Server lab is homework because it is the first time students author a complete image and debug a build alone.

## Lecture Content: Port Publishing and the Default Bridge Network

Start with the part 1 container from the first session, now running nginx on port 5555. Ask students to name each side of `-p 5555:80`. Expected answer: 5555 is the VM's port, and 80 is the port nginx listens on inside the container. Then ask what happens if a second container also asks for 5555. Expected answer: the port is already in use, and the daemon refuses the second container.

Mention the default bridge network briefly: the container has its own address, and the published port is the door in. Students do not need the internals this week.

Then bring up the bind address. `-p 127.0.0.1:5555:80` would make the page reachable only from the VM itself. That is safer, and it breaks the lab, because the student's browser on the Linux Mint control node needs to reach the VM's address. Make the trade-off explicit: the lab needs the wider bind, and in production the choice depends on what sits in front of the port. A reverse proxy or a load balancer is one common answer.

> **Teaching note:** Students who get "connection refused" from Mint often have a firewall rule or a bind address problem, not a container problem. Check `docker ps` for the port mapping first, then the bind address, then the firewall. Walking the chain in that order teaches the layers.

## Lecture Content: The Dockerfile for a Custom Page

The custom page image has four lines that matter. The `FROM` line names the pinned nginx base image. A `COPY` line places the student's `index.html` in the web root, which for the official nginx image is `/usr/share/nginx/html`. A `USER` line sets the default user. An `EXPOSE` line documents the port, though it does not publish it. Publishing still happens at run time with `-p`.

```dockerfile
FROM nginx:<pinned-tag>
COPY index.html /usr/share/nginx/html/index.html
USER <non-root-user>
```

Replace the placeholders with the lab's chosen values. The user value must exist in the image or be a numeric user ID the image can run.

The non-root step is the trap in this lab. The official nginx image expects to run its master process as root. A `USER` line on that image can break nginx at start because it cannot bind port 80 or write its pid and cache files. Two fixes are common. One is to use an image designed to run unprivileged, which listens on a high port such as 8080 and has its paths already set up. The other is to change the configuration to a port above 1024 and make the writable paths available to the chosen user.

The reason to bother is blast radius. A non-root process that is compromised has fewer rights to change files. It is a reduction, not a fix.

## Lecture Content: Why Root in a Container Still Matters

Teach the difference between isolation and privilege. A container isolates a process from the host's view of its filesystem and processes, but it does not remove the process's rights inside that view. Root in a container can write to any mounted host directory it can reach. Because the kernel is shared, as the first part of this week covered, an escape from the container lands the attacker in the host kernel with whatever privileges the process held. The `USER` line matters even on a lab image for that reason.

> **Teaching note:** Expect the question, "if the container is isolated, why does it matter who runs it?" Answer with the escape scenario. Students remember the reason better when they have seen the shared kernel on the whiteboard.

## Lecture Content: .dockerignore, ARG, and ENV

`.dockerignore` lists files that the build should not send to the daemon. The usual entries are the `.git` folder, local environment files, private keys, and editor folders. Without it, a `COPY . .` line can put a repository's history or a local secret into a layer. Students should create the file before the first build, not after a leak.

Build arguments and environment variables look like places for secrets, and they are not. A value passed with `ARG` can be read in the image history. A value set with `ENV` is stored in the image configuration and is visible to anyone who can inspect the image. For a build-time secret, such as a token needed to fetch a private package, use a build secret mount rather than an argument, so the secret is available to one build step and is not written to a layer. Keep this to a sentence in the lab; the full mechanism is a later topic.

> **Teaching note:** A common student mistake is to pass a password with `--build-arg` and then delete it in a later line. The value stays in the history of the earlier layer. Show the history output in class so the point lands without a lecture on layers.

## Lecture Content: The Docker Group Is Root

This is the point the follow-on course builds on, so state it clearly and early. The Docker daemon runs as root. Any user who can talk to its socket can ask it to start a container. A container can mount the host's root directory. Therefore a user in the docker group can read and change anything on the host, the same as root.

Do not demonstrate this on a shared or production machine. In the course VM, the instructor can show the effect by starting a container that mounts a host directory and writing a file into it, on the lab VM only. The lesson is that membership in the group is a privilege grant, not a convenience. Add a student to the group only on a machine where that student is trusted with root.

The permission fix from the Docker Basics lab follows from this. Adding a user to the group is a real grant of root-equivalent control. Changing the socket's permissions to fix a permission error grants that control to everyone. Students should understand that the group fix is accepted in the lab because the lab VM belongs to the student, and that the same step on a shared host is a policy decision.

## Lecture Content: Why Part 2 Is Homework and How to Check It

Part 2 is the custom webpage image. Students write the Dockerfile, pin the tag, set the user, add `.dockerignore`, build, run, and verify. The work is more than part 1 and requires debugging a build alone. It is also the first step where a student's choices show in the image, which makes it the right place to check the security settings.

Students submit command output for the checks below. Do not grade by reading the file alone, because a file can look right and produce the wrong image.

- The `FROM` line has a tag that is not `latest`. Students show the line from the file.
- The image's configured user is not root. The check command prints the user value, and an empty value means root.
- The running container's user is not root. The exec command prints the numeric user ID and the name.
- The build history shows no secret values. The history command prints each layer's instruction.
- The `.dockerignore` file excludes `.git` and any local environment file.
- The page loads from the Linux Mint browser at the VM's address on the published port.

## Classroom Exercises

**Exercise 1: Why non-root if the container is isolated?** Ask the class to describe the escape scenario in their own words. Expected answer: a kernel flaw or a mounted host path lets a process reach the host, and a non-root process starts with fewer rights to use. A strong answer names the mounted path as the usual risk in this lab.

**Exercise 2: Which secret mechanism is safer?** Show two short Dockerfile fragments, one that passes a token as a build argument and one that uses a build secret mount. Ask which leaves the token in the image history. Expected answer: the build argument. Then ask why the second is still not a full secret system. Expected answer: it solves build-time use, but runtime secrets need their own handling.

**Exercise 3: Who is root on this host?** Ask: "a developer is in the docker group on a shared server. What can that developer do to the other users?" Expected answer: anything, including reading their files and changing the system, because the developer can start a container that mounts the host filesystem. Connect this to the Jenkins work in the follow-on course by asking what a CI service account in the docker group could do.

## Lab Setup and Scaffolding

Prerequisites are Docker Basics from the first session, a working daemon, and the port-publishing run from the class demonstration. Students should have the Ubuntu Server VM and the Linux Mint control node's browser path working. Students need the pinned nginx tag from the Docker Basics lab and a clean machine with no container holding port 5555.

Docker Web Server is a graded lab. Part 1 runs nginx on port 5555 in class. Part 2 is homework. The pinned tag and the non-root change are both graded in Docker Web Server, so the homework check is part of the grade.

Expected trouble spots: the port is still held by the part 1 container, so the fix is to remove that container rather than change the port silently. nginx fails under a non-root user, which is the trap described above. The page loads on the VM but not from Mint, which points at the bind address or the firewall. A student copies a secret into a build argument to make a build work, which is a teaching moment, and the student rebuilds without it.

## Dependencies and Interactions

Docker Web Server depends on Docker Basics and on the Week 1 network setup, because Mint has to reach the VM. The hardened SSH settings from Week 4 do not change the container work, but the same key pairs are used to reach the VM.

The non-root and pinning settings feed the Week 5 pipeline, which builds and publishes images to a registry. A pipeline that builds an unpinned image publishes an unpinned image. The group fact matters again in the follow-on course, where a CI system needs control of the Docker daemon on a host and so inherits root-level risk.

The OpenTofu lab later this week uses the Docker provider, which talks to the same daemon.

## Security Considerations

The security points in this page are the core of PLO3 for the week. Pinned tags make a build reviewable. Non-root users reduce what a compromised process can do. `.dockerignore` and the rule against secrets in arguments and environment values keep credentials out of the image. Each leaves evidence in the image's configuration and history.

The docker group is the largest weakness in the week. Students should never be told to put a service account in the docker group as a shortcut, and the course should name that as the wrong fix.

Publishing on all addresses is a lab choice. The firewall and the bind address are the controls that decide who reaches the page. The image is also not hardened just because it runs as non-root. Its base packages still need scanning, which Week 7 covers.

## Modern Context

Running containers as non-root is now standard guidance, and orchestrators have settings for it that the follow-on course covers. Rootless modes reduce the daemon risk described here, but the docker group model is still widely used. The `.dockerignore` file, build secret mounts, and the advice against secrets in arguments and environment values have been stable for years.

## What's Current

- **Non-root containers:** Running the application process as a non-root user is standard practice, with the base image's own user setup as the main hurdle.
- **Rootless runtimes:** Runtimes can run without a root daemon, which reduces the host-level risk of the daemon model taught here.
- **Build secret mounts:** Build tools can pass a secret to one build step without writing it to a layer.
- **Published ports and host firewalls:** Container networking can bypass host firewall rules written with UFW, so firewall checks must include the container path.

## Reference Links

- https://docs.docker.com/
- https://owasp.org/
- https://www.nist.gov/cyberframework
- https://git-scm.com/doc
