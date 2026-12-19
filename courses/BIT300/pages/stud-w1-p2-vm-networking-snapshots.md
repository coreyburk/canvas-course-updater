---
template: page-f2
title: Week 1 | Page 2 - VirtualBox Networking and Snapshots
week: Week 1 - Foundations and Setup
---

## Learning Objectives

- Compare the NAT, NAT Network, bridged, host-only, and internal network adapter modes, and state what each one allows a virtual machine to reach.
- Explain why the lab uses NAT Network for the two lab VMs and what that choice means for connections from outside the laptop.
- Find a VM's IP address and test that one VM can reach another with ping and with an SSH port check.
- Take, name, and restore a snapshot, and explain why a snapshot is taken before any step that changes the system.
- Apply the campus Wi-Fi fallback when a bridged adapter cannot get a working connection.

## Why This Matters

Your lab is a small network that runs on one laptop. The Linux Mint VM is the control and workstation machine, and the Ubuntu Server VM is the target that Mint configures and manages. For that to work, the two VMs must be able to reach each other, and they must be able to reach the internet for software updates. Choosing the wrong network mode is the most common reason a lab fails before any real work begins.

Later labs change the system in ways that are hard to undo by hand. Editing SSH settings, installing services, and changing network configuration can each break a login or a network path. A snapshot taken before the change gives you a known good state to return to in a few clicks. Students who skip snapshots often spend more time repairing a broken VM than the lab step would have taken.

The addresses in this page are sample values. The address 192.0.2.10 comes from a documentation range and stands in for the address your Ubuntu Server VM receives. Your real address will come from the network mode you choose, and you should read it with ip addr.

## VirtualBox Networking Modes

### What each mode does

Each virtual network adapter in VirtualBox is set to one mode. The mode decides which other machines the VM can see and whether it can reach the internet.

| Mode | What it does | When to use it |
|---|---|---|
| NAT | The VM reaches the internet through the host, and it gets a private address that other machines cannot reach directly. Two VMs that each sit on their own NAT adapter cannot reach each other. | Quick single-VM work that needs internet access and no inbound connections |
| NAT Network | Every VM attached to the same named NAT Network can reach the others, and all of them share outbound internet access through the host. Inbound access from the host needs a port forwarding rule. | Multi-VM labs on one laptop where the VMs must talk to each other and stay off the campus network |
| Bridged Adapter | The VM connects to the physical network through the host's adapter and gets an address from the real network's DHCP server, so it looks like a separate computer on that network. | When other devices on the same network must reach the VM directly, and the network allows extra devices |
| Host-only Adapter | The VM and the host share a private network with no route to the internet unless a second adapter provides one. | Testing a service that only the host should reach, with no outside access |
| Internal Network | VMs attached to the same internal network name can reach each other. The host and the internet cannot. | Isolated lab traffic, such as a test network for an attack-and-defend exercise |

### Why the lab uses NAT Network

Lab 1.1: Systems Setup uses NAT Network for both VMs. Three reasons drive that choice:

1. Both VMs sit on the same private network, so Mint can reach Ubuntu Server by its address and run configuration commands against it.
2. Both VMs keep outbound internet access through the host, so updates and package installs work.
3. The network does not depend on how the campus Wi-Fi treats extra devices. Campus networks often limit how many devices a single laptop can register, filter traffic, or refuse new addresses. NAT Network avoids most of those problems because the lab traffic never leaves the laptop.

The trade-off is that the VMs are not visible to other laptops on the campus network. Connections from your Windows host to a VM need a port forwarding rule, which is covered in the fallback section below.

A common mistake is to leave one VM on NAT and move the other to NAT Network. The two VMs end up on different private networks, and each one can reach the internet but not the other. Both adapters must use the same NAT Network name.

### Creating the NAT Network

Create the NAT Network once, in the VirtualBox network manager, and then attach both VMs to it.

1. Open VirtualBox and find the network manager. In recent VirtualBox versions it is under the Tools menu of the main window, and in older versions it is under the File menu.
2. Create a NAT Network with a name your instructor specifies, and keep the default address range unless the lab tells you to change it. Enable DHCP so each VM receives an address automatically.
3. Shut down both VMs. Open each VM's settings, go to Network, and set Adapter 1 to NAT Network. Select the network name you created.
4. Start both VMs and run the address check on each one.

```bash
ip -4 addr show
```

Sample output, trimmed to the lines you need:

```
2: enp0s3: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc fq_codel state UP
    inet 192.0.2.10/24 metric 100 brd 192.0.2.255 scope global dynamic enp0s3
```

The interface name may differ on your VM, and the address will be the one your NAT Network assigns. Write the address down. You will use it in every connection test and in later SSH steps. The word dynamic means DHCP assigned the address, so the value can change if you rebuild the VM.

## Testing That the VMs Can Reach Each Other

After both VMs boot, run the tests below from Mint. Start with the simplest test and move to the more specific one only after the simpler one passes.

### Step 1: ping the other VM

```bash
ping -c 4 192.0.2.10
```

Sample output:

```
PING 192.0.2.10 (192.0.2.10) 56(84) bytes of data.
64 bytes from 192.0.2.10: icmp_seq=1 ttl=64 time=0.412 ms
64 bytes from 192.0.2.10: icmp_seq=2 ttl=64 time=0.388 ms
64 bytes from 192.0.2.10: icmp_seq=3 ttl=64 time=0.401 ms
64 bytes from 192.0.2.10: icmp_seq=4 ttl=64 time=0.397 ms

--- 192.0.2.10 ping statistics ---
4 packets transmitted, 4 received, 0% packet loss, time 3050ms
```

Four replies with 0% loss means the network path works. The -c 4 option stops ping after four packets. Without it, ping runs until you press Ctrl+C.

### Step 2: check that the SSH port is open

Ping only proves that the machine answers network probes. It does not prove that SSH is listening. Test the SSH port directly. The nc command comes from the netcat package. If it is missing, install it with sudo apt install netcat-openbsd.

```bash
nc -zv 192.0.2.10 22
```

Expected output:

```
Connection to 192.0.2.10 22 port [tcp/ssh] succeeded!
```

If the port test fails, SSH is not running, or a firewall on the Ubuntu VM is blocking the port. On Ubuntu Server, check the firewall with sudo ufw status. If the firewall is active, allow SSH before you test again with sudo ufw allow OpenSSH.

### Step 3: test the internet path

Test in two parts so you can tell a routing problem from a name lookup problem. Run these on the Ubuntu VM:

```bash
ping -c 2 8.8.8.8
ping -c 2 ubuntu.com
```

If the first command works and the second fails, the VM can reach the internet but cannot resolve names. The problem is DNS, not the network mode. Check the resolver with resolvectl status. If both fail, the adapter or the NAT Network setup is the likely cause.

### Reading the failure messages

| Message | Likely meaning |
|---|---|
| Destination Host Unreachable | The two machines are not on the same network, or one VM's adapter is on a different mode |
| Request timed out | The target is off, or a firewall is dropping the probe |
| Name or service not known | The name cannot be looked up, so DNS is the problem |
| Connection refused on port 22 | The host answered, but nothing is listening on SSH |

## Snapshots

### What a snapshot is

A snapshot records the state of a virtual machine's disk at a point in time. When you take a snapshot of a running VM, VirtualBox can also save the memory state. Every change after that point is written to a separate file, and you can later restore the VM to the saved state. Restoring a snapshot removes everything that happened after it was taken, including files you created, packages you installed, and SSH keys you generated.

A snapshot is not a backup. It is stored in the same VM folder on the same laptop disk. If that disk fails, the snapshot and the VM are lost together. A long chain of snapshots also slows disk access and uses more space. Delete snapshots you no longer need, and keep a copy of the VM folder somewhere safe if the work matters.

### When to take a snapshot

Take a snapshot before any lab step that changes the system. Common examples in this course include:

- Running a full package upgrade with apt
- Editing SSH settings or adding a drop-in configuration file
- Changing network configuration or firewall rules
- Creating, deleting, or changing user accounts
- Installing a service, such as a web server, a build server, or a monitoring agent

Name each snapshot so you know what it protects. A name such as clean install with NAT Network is useful. A name such as before change is not, because you will not know which change it means three weeks later. Write a short description too, with the date and the step.

### Taking and restoring a snapshot

Each VM has a snapshot list in its VirtualBox window. The steps below describe the typical layout.

1. Select the VM in the VirtualBox Manager and open its Snapshots pane.
2. Choose the option to take a snapshot, then give it a name and description.
3. To restore, select the snapshot in the list and choose Restore. A running VM must be powered off before the restore option is available.

The example below shows the idea on a sample change. It is not a lab step.

```bash
sudo adduser samplechange
id samplechange
```

Take the snapshot before you run these commands. After you finish, restore the snapshot, power the VM back on, and run the check again:

```bash
id samplechange
```

Expected output after the restore:

```
id: 'samplechange': no such user
```

The user is gone because the restore returned the disk to the state before the account existed. That is exactly what a snapshot is for.

## Applied: Hands-On Walkthrough

This walkthrough uses sample VM names, sample-mint and sample-ubuntu. It follows the same steps as the lab, with different names, so you can check your understanding without touching the graded setup.

**Step 1. Create the network.** Open the network manager, create a NAT Network, and enable DHCP. Note the network name.

**Step 2. Attach both VMs.** Shut down both VMs. Set Adapter 1 on each to NAT Network, and select the same network name for both.

**Step 3. Boot and read the address.** Start both VMs. On each one, run ip -4 addr show and write down the address. Your two addresses must be different.

**Step 4. Test from the first VM.** From sample-mint, run ping -c 4 with the address of sample-ubuntu. Four replies with no loss means the path works.

**Step 5. Test the SSH port.** From sample-mint, run nc -zv with the address and port 22. Expect the success message.

**Step 6. Take a snapshot.** On sample-ubuntu, power the VM off, or leave it running if your instructor allows. Take a snapshot named sample base, NAT Network, both VMs reachable. Write the date in the description.

**Step 7. Make a change.** On sample-ubuntu, run sudo adduser samplechange and set a temporary password. Confirm the account exists with id samplechange.

**Step 8. Restore and confirm.** Power off the VM, restore sample base, and start it again. Run id samplechange. The output should say no such user. Then run the ping and nc checks again to confirm the network state came back with the snapshot.

## Campus Wi-Fi Fallback

Campus Wi-Fi is the most common cause of a bridged adapter that gets no address, gets an address that changes, or can reach the internet but not the other VM. The fallback below keeps the lab running without changing campus network settings.

1. Shut down both VMs.
2. Set Adapter 1 on each VM to NAT Network, using the same network name, as in the main steps. Do not use bridged mode on campus unless your instructor has confirmed it works there.
3. Start the VMs and confirm the addresses with ip -4 addr show. Repeat the ping and nc checks from the main section.
4. If you must connect from the Windows host to a VM, for example to open a browser or run an SSH client from the host, add a port forwarding rule. Use a high host port, such as 2222, that forwards to port 22 on the VM. The rule lives in the NAT Network settings in the network manager, or in the adapter's advanced settings, depending on the VirtualBox version.
5. Connect through the forwarded port. For a forwarded host port of 2222, the command is ssh -p 2222 alice@127.0.0.1. The address 127.0.0.1 means the host itself, so this command reaches the forwarded port on the VM.
6. If apt update fails on campus, the campus network may be filtering package traffic. Use a different network you are allowed to use, such as a home network or a phone hotspot, for updates. Do not try to get around campus network policy in any other way, and ask your instructor if the policy is blocking the lab.

## Security Considerations

- **Use the smallest network that does the job.** NAT Network keeps lab traffic on the laptop. Bridged mode puts the VM on the campus network as a separate device, which exposes it to other devices on that network.
- **Forward only what you need.** A port forwarding rule opens a path into the VM. Forward port 22 to a high host port for the lab, and delete the rule when the lab is done.
- **Turn on the firewall with SSH allowed.** Ubuntu Server ships with the firewall off by default. If you enable it, allow OpenSSH first, or you will lock yourself out of the remote session.
- **Treat VM folders as sensitive.** A snapshot contains a copy of the disk. That copy includes password hashes, private keys, and any tokens the VM stored. Never upload a VM folder, a disk image, or a snapshot file to the course repository or to any public location.
- **A snapshot is not a security control.** A snapshot taken after a compromise restores the compromise. If you suspect a VM is compromised, restore a snapshot taken before the suspicious activity, or rebuild the VM.
- **Keep lab VMs free of real credentials.** Lab systems may be rebuilt, copied, and shared with classmates. Use only the sample accounts and keys the lab specifies.

These points support PLO3, because network exposure and recovery planning are part of securing any server.

## Real-World Context

Production networks use the same ideas at larger scale. Administrators separate traffic into segments, restrict which systems can reach which, and forward only the ports a service requires. Virtual networks in cloud platforms work the same way, with private addresses, controlled outbound access, and explicit inbound rules.

Snapshots exist in production too, but teams usually rely on backups, tested restore procedures, and rebuilds from a known image. A snapshot is a fast rollback tool for a change you are about to make. It is not a replacement for backups.

What changes: the tools, the scale, and the way networks are defined in code. What stays the same: isolate test traffic, know which machines can reach which, take a known-good state before a risky change, and confirm the state after the change. Those habits carry directly into the later labs.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Putting one VM on NAT and the other on NAT Network | The VMs end up on different private networks and cannot reach each other | Attach both adapters to the same NAT Network name |
| Taking a snapshot after making the change | The snapshot saves the broken state, so restoring it does not help | Take the snapshot first, then make the change |
| Treating a snapshot as a backup | The snapshot lives on the same disk as the VM, so a disk failure loses both | Keep a copy of the VM folder somewhere safe when the work matters |
| Using bridged mode on campus Wi-Fi without testing | Campus networks may refuse extra devices, and the address can change | Test bridged mode first. If it fails, use the NAT Network fallback. |
| Restoring a snapshot and expecting recent work to remain | Everything after the snapshot point is removed | Save work to Git or a copy outside the VM before restoring |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| Ping returns Destination Host Unreachable | The two VMs are on different networks, often because one adapter is still on NAT | Set both adapters to the same NAT Network name, restart both VMs, and check ip -4 addr show |
| Ping returns Request timed out | The target VM is off, or a firewall is dropping the probe | Confirm the target is running and check its firewall with sudo ufw status |
| The VM has no IP address | The adapter is disabled, the cable is set to disconnected, or DHCP is not enabled on the NAT Network | Check the adapter's Enable and Cable Connected settings in VM settings, then confirm DHCP on the NAT Network |
| apt update fails, but ping to 8.8.8.8 works | Name resolution is failing | Run resolvectl status on the VM and confirm a DNS server is listed |
| The restore option is greyed out | The VM is still running | Power the VM off, then restore the snapshot |
| Snapshot fails with not enough space | The host disk is nearly full | Free space on the laptop, then delete snapshots you no longer need |
| nc reports Connection refused on port 22 | The VM answered, but the SSH service is not running | On the VM, run sudo systemctl status ssh and start the service if it is stopped |

## Resources

- https://www.virtualbox.org/
- https://ubuntu.com/
- https://www.openssh.com/
