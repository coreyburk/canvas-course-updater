---
template: instructor
title: Instructor Notes - Week 1 | Page 3 - Lab Environment and the Systems Setup Lab
week: Week 1 - Foundations and Setup
---

## Learning Objectives

- Explain why the lab uses a control node and a separate target, and what each VM does in the course.
- Compare NAT Network, NAT, bridged, and host-only networking, and choose the mode that fits a campus network.
- Explain why a snapshot is taken before each lab step that changes a system, and what a snapshot does not protect against.
- Diagnose the common setup failures in the troubleshooting table without giving students the lab answers.
- Walk the Systems Setup lab in order, and identify the step where students are most likely to lock themselves out.

## Key Teaching Points

- Each student runs two VMs on one laptop: Linux Mint Cinnamon as the control and workstation node, and Ubuntu Server 24.04 LTS as the target.
- The control node makes changes to the target. Keeping them separate models the split between the system that changes and the system that receives changes.
- NAT Network is the default lab network. It lets the two VMs reach each other and the internet, and it keeps them off the campus LAN.
- Bridged networking gives a VM an address on the campus network. Campus Wi-Fi often blocks or limits it, so it is the fallback for students who need it, not the default.
- Take a snapshot before every lab step that changes configuration, and name it so the student knows what state it holds.
- A snapshot is a rollback point, not a backup. It stays on the same disk and does not protect against disk failure.
- Snapshots capture everything in the VM, including private keys and any password typed into it. Delete old snapshots when a lab ends.
- The memory budget is an estimate: about 4 GB for Mint, 2 to 4 GB for Ubuntu Server, and headroom on a 32 GB host. Adjust it for the hardware students actually have.
- The Systems Setup lab proves that VM-to-VM reachability works, that SSH key login works, and that the password path is closed on the target. Those three checks are the lab's real deliverable.

## Lecture Content: The Two-VM Design

Start with a question students can answer from their own experience: what happens when the machine you use to change a server is the same machine the server runs on? A mistake in the change then affects the tool you need to fix it. Separating the control node from the target keeps the fix path open.

The Mint VM is the control and workstation node. Over the term it holds Git, the Jenkins and Ansible control tools, the Docker and OpenTofu clients, and the Zabbix web console. Mint uses a light desktop, which keeps its footprint small. Because Mint is Ubuntu-based, most package commands carry over.

The Ubuntu Server VM is the target. It has no desktop. It runs Docker, receives Ansible changes, and later runs the Zabbix agent. The server is managed over SSH from Mint, not used interactively through a desktop. That is the habit the course builds.

> **Teaching note:** Students will ask why they cannot just run everything on the Mint VM. Answer with the split: the course's later labs change a separate machine on purpose, so the habit of managing a remote target starts now.

### Memory budget

| Component | Estimate | Notes |
|---|---|---|
| Linux Mint VM | about 4 GB | Light desktop. Raise only if the Mint build needs it. |
| Ubuntu Server VM | 2 to 4 GB | No desktop. Docker in Week 6 adds some load. |
| Zabbix appliance | 2 GB or more | Not needed until Week 9. |
| Host headroom | the rest of 32 GB | Leaves room for the host OS and the browser. |

These are estimates and can differ between machines. Keep one line for any student with less memory: run one VM at a time and use snapshots to move between states.

## Lecture Content: Network Modes and the Campus Risk

The network mode decides whether the two VMs can reach each other, whether they can reach the internet, and whether the campus can reach them. Those three answers are the security question, so teach the modes in that order.

| Mode | VM to VM | Internet | Campus LAN can reach VM | Use in this course |
|---|---|---|---|---|
| NAT Network | Yes | Yes, through the host | No | Default |
| NAT (single adapter) | No, by default | Yes | No | Not enough for the lab |
| Bridged | Yes | Yes | Yes, it appears on the LAN | Fallback only |
| Host-only | Yes | No | No | Not used |

NAT Network is the default because it is private and still lets the VMs talk. Ordinary NAT on one adapter does not let the two VMs reach each other, so the lab needs the NAT Network mode. Port forwarding gives the host a route to a VM service when needed. Set it up as a rule, not as an open port.

Bridged networking puts the VM directly on the campus network. Many campus networks block the extra address, limit how many devices a port can see, or require authentication that a VM cannot pass. That failure looks like a broken lab. The bigger issue is exposure: a target VM with a weak SSH configuration on a shared network is reachable by everyone on that network. For this reason the course defaults to NAT Network and treats bridged as a fallback with a clear warning.

> **Teaching note:** When a student says "bridged is working for me," ask whether the VM's SSH port can be reached from other laptops on the same network. If yes, the student has a campus exposure, and the course should not encourage that setup.

## Lecture Content: Snapshots

A snapshot records the state of a VM so the student can return to it. In the lab, the snapshot comes before any step that changes the system. If a configuration change breaks SSH, the snapshot is the way back.

Teach three points. First, take the snapshot while the state is known good, not after the break. Second, name it for the step, so the student knows what it holds. Third, a snapshot is not a backup. It stays on the same disk, depends on the VM's files, and does not protect against a damaged disk or a deleted VM.

> **Teaching note:** Students often take one snapshot at the start and never again. Ask them what they would lose if their Ubuntu VM broke after the SSH step. The answer should lead them to take a snapshot before every change that can lock them out.

## Lecture Content: The Systems Setup Lab, High Level

Walk the lab in this order. Do not give the answers to the graded steps. Describe what each stage proves, then let students find the steps.

1. **Confirm the host.** Virtualization is on in firmware and VirtualBox starts a test VM. Students should not build the real VMs until this works.
2. **Build the Ubuntu Server VM.** Install the server with OpenSSH server included, on the NAT Network. Name the account and keep the password. The installer defaults are safe for this stage.
3. **Build the Mint VM.** Install Mint on the same NAT Network. Confirm the two VMs can reach each other before any SSH step. This check is the lab's first gate.
4. **Create the key pair on Mint.** Generate an SSH key pair on the control node. Recent OpenSSH releases default to Ed25519 keys. The private key stays on Mint. Do not copy it anywhere else.
5. **Install the public key on Ubuntu.** Place the public key in the target account's authorized keys, with correct file permissions. Test a login from Mint with the key.
6. **Disable password logins on the target.** Only after the key login works, change the SSH server to refuse passwords and reload the service. Keep the first session open while you test.
7. **Test from a second session.** Open a new SSH connection from Mint while the first one stays open. If the second connection succeeds, the change is safe to keep.
8. **Snapshot at each stage.** Name each snapshot for the step it captures.

> **Teaching note:** Step 6 is where students lock themselves out. The safe order is always: key works, then password is disabled, then a second session confirms it. Do not allow the reverse order, even if a student is confident.

## Classroom Exercises

**Exercise 1: Choose the network mode.** Present a scenario: a student's campus Wi-Fi blocks bridged mode. Ask which mode they should use and why. Expected answer: NAT Network, because it keeps the VMs reachable to each other without putting them on the campus LAN. Ask what they would need if a browser on the host had to reach a web service running on the Ubuntu VM. Expected answer: a port-forwarding rule on the VM's network setup, not an open campus port.

**Exercise 2: What a snapshot protects.** Ask: "What does the snapshot protect against, and what does it not?" Expected answer: it protects against a bad configuration change inside the VM. It does not protect against disk failure, a deleted VM, or damage to the host. Ask the follow-up: why does a snapshot also hold any private key that was on the disk when it was taken? Expected answer: the snapshot captures the whole disk, so the security of the snapshot matches the security of the VM.

**Exercise 3: Reachability before SSH.** Ask students what a successful ping or connection between the two VMs proves, and what it does not. Expected answer: it proves the network path works. It does not prove the account exists, the key is installed, or SSH is listening on the right port. Teach students to check one layer at a time.

## Lab Setup and Scaffolding

**Prerequisites:** a 32 GB laptop with hardware virtualization enabled, VirtualBox installed, both ISOs verified against the publisher checksums, and a free GitHub account. No earlier-week lab is required. Students who did not check the checksum should recheck it before they report a broken install.

**Troubleshooting table.** These are the failures this instructor should expect. Each has a likely cause and a fix that does not give the lab answer.

| Problem | Likely cause | Fix |
|---|---|---|
| VM will not start, mentions virtualization | Hardware virtualization is off in firmware | Turn on Intel VT-x or AMD-V in firmware, then restart |
| Installer fails or hangs partway through | Corrupt ISO download | Recheck the SHA256 checksum, then re-download from the publisher |
| VM is very slow or refuses to start | Too little free host memory | Close other programs, reduce the VM's memory within the budget, run one VM at a time |
| Two VMs cannot reach each other | Adapters on different network modes, or NAT instead of NAT Network | Put both adapters on the same NAT Network, then retest reachability |
| Bridged mode gives no address or drops off | Campus Wi-Fi blocks extra addresses or requires authentication | Switch to NAT Network. Do not force bridged mode on campus |
| Installer cannot find enough disk space | Virtual disk size set too small | Recreate the disk with a larger size before installing |
| No window resizing or shared clipboard in a VM | Guest additions not installed | Install the guest additions for the guest OS. This is cosmetic and does not block the lab |
| Snapshot restored, but the VM has a new address | DHCP handed out a different address | Check the current address on the VM before testing SSH |

**Scaffolding in class.** Give class time for steps 1 to 3. Watch for students who move to the SSH step while the VM-to-VM check is still failing. Tell them to fix the network first. Keep a list of the failures in the table above and check them off as students report them.

## Dependencies and Interactions

- The two-VM design carries forward. Ansible (Week 4) uses the Mint control node and the Ubuntu target, and Docker over SSH (Week 6) depends on the same key access.
- The snapshot habit supports the later labs, which change systems more aggressively.
- The Mint VM's Zabbix web console (Week 9) and the Ubuntu VM's Zabbix agent depend on the NAT Network reachability built here.
- The memory budget sets how many services can run at once in Week 9. A Zabbix appliance on a tight budget is the first failure most students will see.

## Security Considerations

- **Network exposure.** A target VM with password logins and a weak configuration on a shared network is reachable by anyone on that network. NAT Network keeps the lab private. Bridged mode exposes it. Say so.
- **Keys on disk.** The private key lives on the control node. Snapshots and VM files copy it. Teach students to keep VM files on the laptop and out of shared folders and cloud sync.
- **Snapshot hygiene.** Old snapshots keep secret material around after the lab ends. Delete them with the lab.
- **Default accounts.** The installer account is the first credential on the target. Treat it as a secret, and turn off password logins as soon as the key works.
- **Campus rules.** Some campuses forbid running servers on the network. Check the campus acceptable-use policy before a lab that exposes a service.
- This page ties to PLO2 for the systems and networking skills and PLO3 for the exposure and credential points. Cite the program outcomes by number only.

## Modern Context

Hypervisors are now commonly used on developer laptops, and the Windows security features that share hardware virtualization with VirtualBox are on by default on many machines. VirtualBox runs in that mode but can be slower. Ubuntu Server 24.04 LTS is the current long-term support release. Linux Mint 22 builds on the same Ubuntu base. The course keeps the VM model because addressing, SSH, and snapshots transfer directly to later tools.

## What's Current

- **VirtualBox:** the hypervisor for both lab VMs. Point releases change host compatibility, so use a current release.
- **Ubuntu Server 24.04 LTS:** the target release used in the course.
- **Linux Mint 22:** the control and workstation release, built on the same Ubuntu base.
- **Windows hypervisor sharing:** Windows security and container features use hardware virtualization by default on many laptops. VirtualBox can run alongside them, with a performance cost.
- **Campus Wi-Fi controls:** many networks restrict extra addresses per device. Bridged mode is unreliable on them.

## Reference Links

- https://www.virtualbox.org/
- https://ubuntu.com/
- https://www.linuxmint.com/
- https://www.openssh.com/
