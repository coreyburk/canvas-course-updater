# BIT300 Week 9: Zabbix lab redesign (proposal)

Status: proposal for Corey's review. Nothing here is in Canvas or in the student pages.

## What the 2025 set (course 3528273) shows

- Only three of seven labs were published (Install, Configuration Part 1, Part 2). Parts 3 to 5 and the extra-credit lab stayed unpublished, which suggests the set took too long to finish.
- The labs depend on the Zabbix appliance, which needs a VirtualBox or VMware import and a root/zabbix login. The Ubuntu agent setup is a single line in the install lab.
- The steps point students to the external 6.0 QuickStart guide. Students cannot finish the lab from the lab page alone.
- Several parts are off-scope or unfinished: a Windows laptop agent (Part 5), an Apache extra-credit lab that needs an extra install, two web sites that have nothing to do with the course (one is a tourism page), and a points table that disagrees with the lab descriptions (Part 3 lists 3 points per item but the total is 18).
- Parts 3 and 4 ask students to explain concepts (context switches, system time versus user time) that belong in the lecture or discussion, not the lab.

## Proposed set: three labs in Week 9

Each lab has its full steps on the page. No external QuickStart. Each lab takes about one class period.

**Lab A: Install Zabbix and connect the Ubuntu server (10 points)**
- Install Zabbix 7.0 LTS server, frontend, and agent on the Ubuntu Server 24.04 target using the Zabbix package repository (full commands, TEST on the lab image).
- Create the database, set the server password, start services, complete the setup wizard.
- Install the agent on the Ubuntu target, set `Server` and `ServerActive`, restart, confirm port 10050 with `ss -ntl`.
- Deliverable: dashboard screenshot, and `ss -ntl` output.

**Lab B: Hosts, items, and graphs (25 points)**
- Add the Ubuntu target as a host with the Linux by Zabbix agent template.
- Add the two items the course uses: system uptime (`system.uptime`) and CPU load (`system.cpu.load[all,avg1]`), each with the key written out in the lab.
- Generate load with `apt update` and `apt upgrade`, then graph 15 minutes of data.
- Deliverable: a graph screenshot for each item.

**Lab C: Triggers and web monitoring (25 points)**
- Add a trigger on system uptime (greater than 300 seconds). Reboot the target and confirm the trigger moves from OK to PROBLEM after 5 minutes.
- Add a web scenario for one site the instructor chooses, with a step that checks a 200 response, and let it run 15 minutes.
- Deliverable: the tripped-trigger screenshot and the response-time graph.

Points: Lab A 10, Lab B 25, Lab C 25, a total of 60. The plan in `courses/BIT300.md` allocates 40 and 30 (70 total). Decide which: keep 60 and adjust the plan, or add a point to Lab B and Lab C to reach 70.

## Optional, not graded

- Workstation monitoring (Windows or Linux laptop agent). Keep as the optional item in Week 9. Same steps as Lab B with a different host.

## Dropped from the 2025 set

- The Apache lab (extra-credit, unrelated tooling).
- Context-switch and CPU-time Q&A (move to the Week 9 lecture page as discussion prompts).
- The two unrelated web sites.
- The appliance path (replace with the package install).

## Decisions for Corey

1. Points: 60 total (10/25/25), or 70 total (10/30/30) to match the plan. Or another split.
2. Keep the optional workstation lab as ungraded, or drop it.
3. Which site to use for the web scenario. The instructor should choose one that will stay up and that is not a student-identifiable page.
4. Zabbix version: 7.0 LTS (the current LTS) as the default. Confirm before the lab goes out.
5. Confirm the Lab A through C structure above before I draft the full steps.
