# BIT300 Week 7: AI Lab Sandbox (Track A setup)

**Status:** Draft, unpublished. Decision approved by Corey 2026-12-09: Track A runs in a Docker container that mounts only the lab repository. Verify every version tag and package name on a clean Mint build before publishing.
**Used by:** the AI pipeline lab (week 7, outcome 7). See [BIT300.md](../BIT300.md) section 9.

---

## What the sandbox does and does not do

**Does:**
- Gives Claude Code a container whose only file access is the lab repository folder.
- Keeps the student's home directory, SSH keys, and cloud credentials out of the container.
- Keeps the deploy target (Ubuntu Server) out of reach. Deployment runs from the pipeline, not from the AI session.

**Does not:**
- Block network access. Claude Code must reach its service, so the container has internet access. Do not put any credential in the container that could be used for harm if it left the machine.
- Protect against a student who gives the container a credential. The lab rules forbid it, and the review of the AI session log checks for it.

---

## Before you start

You need:
- Docker Engine running on your Linux Mint VM (the course installed it in week 6).
- A Claude account (you already have one for the course).
- The lab repository you created in week 3. Your instructor's copy is not used.

**Do not** add your SSH key, `~/.aws`, `.env` files, or your home directory to the container. The steps below never do.

---

## Step 1: Make a lab folder that holds only your repository

Run these in a terminal on your Mint VM:

```bash
mkdir -p ~/bit300-ai-lab
cd ~/bit300-ai-lab
git clone <YOUR-LAB-REPO-URL> lab-repo
```

Replace `<YOUR-LAB-REPO-URL>` with your repository's HTTPS URL. Your lab folder now contains exactly one repository, `lab-repo`.

---

## Step 2: Create the sandbox image

Create a file named `Dockerfile` in `~/bit300-ai-lab` with this content:

```dockerfile
# Pin the base image to a specific tag. Do not use "latest".
FROM node:22-bookworm-slim

# Install the Claude Code command-line tool.
RUN npm install -g @anthropic-ai/claude-code \
 && npm cache clean --force

# Run as the non-root user that the base image provides.
USER node
WORKDIR /work
```

Build the image:

```bash
cd ~/bit300-ai-lab
docker build -t bit300-sandbox .
```

Check that it built:

```bash
docker image ls bit300-sandbox
```

---

## Step 3: Start the sandbox with only your repository mounted

Run this command from `~/bit300-ai-lab`:

```bash
docker run -it --rm \
  -v "$HOME/bit300-ai-lab/lab-repo:/work" \
  -v bit300-claude-config:/home/node/.claude \
  -w /work \
  bit300-sandbox claude
```

What each part does:
- `-v "$HOME/bit300-ai-lab/lab-repo:/work"` mounts your repository. It is the only host folder the container can see.
- `-v bit300-claude-config:/home/node/.claude` stores your Claude login in a Docker volume, so you sign in once.
- `--rm` deletes the container when you exit. The repository is not deleted, because it lives on the host.

The first run asks you to sign in. Sign in with your own account.

**Do not** add `--privileged`, `-v /var/run/docker.sock`, `-v ~/.ssh`, `-v ~/.aws`, or any `-v` that points outside `lab-repo`.

---

## Step 4: Confirm the sandbox sees only the lab repository

Inside the container, ask Claude Code to list the files it can see, or run these commands in the container's shell (open a second terminal and run `docker exec -it <container-id> sh`):

```bash
ls /work
ls ~/.ssh 2>&1
ls /home
```

Expected result:
- `/work` shows your repository files.
- `~/.ssh` reports that the directory does not exist.
- `/home` shows no other user's home folder with your keys.

If `~/.ssh` lists files, stop, exit, and rebuild the command. Do not continue the lab. Tell your instructor.

---

## Step 5: Record the session

Save these for the lab deliverables:
- The AI's proposed diff, unedited (`git diff` in `/work` after the session).
- The commands Claude Code ran. Copy them from the session output.
- A screenshot of the approval gate blocking a deploy.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `permission denied` when running `docker` | Use `sudo docker` or add yourself to the `docker` group as taught in week 6. The group is root-equivalent, so do not add users who do not need it |
| Claude asks to sign in again each time | Confirm the `bit300-claude-config` volume is in the command. Run `docker volume ls` |
| The container cannot reach the internet | Check the VM's network adapter (NAT Network as set up in week 1). Ask your instructor if it still fails |
| The repository is empty inside the container | Check the path in `-v`. Run `ls ~/bit300-ai-lab/lab-repo` on the host first |

---

## Instructor notes (before publishing)

- Confirm the pinned Node base image tag (`node:22-bookworm-slim`) is current and supported. Replace with the current LTS tag if needed.
- Confirm the Claude Code npm package name and install command on a clean build.
- Confirm that the container's default user can write to `/work`. The host folder ownership may need `chown` to match the container user's UID.
- Confirm that Neumont's data policy approves student use of the tool before publishing. If not approved, use Track B only (see BIT300.md section 9).
- Test the whole sequence on a clean Mint VM and time it. The steps should take under 20 minutes for a student.
