---
template: instructor
title: Instructor Notes - Week 9 | Page 2 - Zabbix: Installation, Hosts, Items, and Triggers
week: Week 9 - Monitoring and SLOs
---

## Learning Objectives

- Describe the four Zabbix parts (server, database, web frontend, and agents) and state what each one stores or does.
- Explain the steps that install the Zabbix server on the Ubuntu Server target and add that target as a monitored host, including the agent setting that lets the server reach it.
- Explain what an item is, what its key identifies, and how the update interval controls the data a team receives.
- Write a trigger expression for a threshold condition, and trace its state from OK to PROBLEM and back.
- Diagnose a host that shows no data by checking the network path, the agent configuration, the host name, and the item key, in that order.

## Key Teaching Points

- Zabbix has four working parts. The server collects data, evaluates triggers, and sends notifications. The database stores configuration and history. The web frontend is where administrators configure hosts and view dashboards. Agents run on monitored hosts and send or answer data requests.
- The lab installs the server, database, and frontend as separate packages on the Ubuntu Server target, so students see each part. The agent runs on each monitored host, and the Ubuntu Server target is both the server host and the monitored host.
- A host is the record for a monitored system. Its interface and host name must match what the agent expects, or the server reports no data even when the agent runs.
- An item is one metric, identified by a key. The update interval sets how often the value is collected, which sets how quickly a change becomes visible.
- A trigger is a condition evaluated against an item's data. The item collects the number. The trigger decides whether the number indicates a problem.
- A trigger changes state from OK to PROBLEM when its expression becomes true, and back to OK when it is false again. The state change is the event a notification should describe.
- A threshold on a single reading can flap. A recovery condition or a required duration prevents a trigger from switching on every small swing.
- Most setup failures come from four causes: the agent cannot be reached, the host name does not match, the item key is not supported, or the item and trigger point at the wrong host.
- Menu names and defaults change between Zabbix releases. Use the version installed in the lab as the reference, and note every step that differs from the course documentation.

## Lecture Content: The Zabbix Architecture

Start with a diagram: agents send data to the server, the server writes to the database, and the frontend reads from the database and sends configuration changes to the server. Ask what breaks if each part stops. The parts fail separately, and each failure looks different on the dashboard.

Explain the two agent modes. In passive mode, the server asks the agent for a value, and the agent listens on a port, which is 10050 by default. In active mode, the agent connects to the server and asks for its item list, which uses the server's trapper port, 10051 by default. Both modes need a network path and a correct server address on the agent.

> **Teaching note:** Students often assume the frontend is the monitoring system. Ask what the dashboard shows when the server is down. The answer is stale data whose timestamps stop moving, which is itself a useful signal.

## Lecture Content: The Package Install in the Lab

The lab installs Zabbix 7.0 LTS from the vendor's package repository on the Ubuntu Server target. The server, the MySQL database, and the Apache frontend are separate packages, so students install each part and see what it does. Students then open the web frontend from the control node's browser.

Teach the sequence at the level of intent, then have students follow the lab's commands. Add the repository, install the packages, create the database, load the schema, set the server password, start the services, open the frontend address, sign in, and change the default administrator password before any other step. The password change is the first security task of the week.

> **Teaching note:** A common failure is that the Zabbix web console cannot be reached from the Mint browser. The cause is usually the VirtualBox network mode or a firewall, not Zabbix. Compare it with the mode used for the Ubuntu Server target in Week 1, and remind students to take a snapshot before changing the network.

## Lecture Content: Adding the Ubuntu Server Host

A host record tells Zabbix what to monitor and how to reach it. In the frontend, the host has a name, a group, and at least one interface. The interface holds the address and the port the server uses to reach the agent.

The host name is the key detail. For active checks, the host name in the server record must match the Hostname value in the agent configuration. Students who set one name in the frontend and another in the agent will see the host with no data and an agent-unreachable error. The fix is to make the names match and restart the agent.

The agent configuration sets three values that matter here. The Server value lists the addresses allowed to request data, and it should name the server's own address and nothing broader. The ServerActive value tells the agent where to send active checks. The Hostname value must match the host record. Restart the agent after any change, and check its status and log before returning to the frontend.

> **Teaching note:** Students often fix the wrong layer, reinstalling the agent when the firewall blocks port 10050, or editing the item when the host name is the mismatch. Teach the order: network path, agent configuration, host name, then item key.

## Lecture Content: Items and Keys

An item is a single metric that Zabbix collects from a host. Each item has a key, the identifier the agent understands, and the key can take parameters in square brackets. Students should read a key from left to right: the thing measured, then its parameters. Key syntax differs between agent types and between releases, so use the documentation for the agent the lab runs.

Other item settings matter as much as the key. The type of information sets how Zabbix stores the value, and a numeric item cannot store text. The update interval controls how often the value is collected: a short interval gives fine-grained graphs and more load, and a long interval gives coarse graphs and less load.

An item can also be unsupported. The agent may not recognize the key, a parameter may be wrong, or the agent may lack permission to read the value. Zabbix shows this on the item, and no trigger fires from it, so students must check item status, not only triggers.

> **Teaching note:** Students often think an item shows a problem. It does not. An item shows a value or an error about collecting the value. Whether that means a problem belongs to the trigger.

## Lecture Content: Triggers, Expressions, and State Changes

A trigger is an expression that Zabbix evaluates against item data. The expression names an item and a function, then compares the result to a threshold. Show the form in a code block and have students read it aloud. Expression syntax has changed across releases, so the expression editor in the lab's release is the reference.

The central idea is the state change. A trigger starts in OK. When its expression becomes true, it changes to PROBLEM, and that event starts a notification. When the expression becomes false, the trigger returns to OK and records a recovery. The team cares about the change, not the value on the dashboard. Students should describe a state change as "the condition became true at this time and stayed true for this long."

A trigger can flap between states when a reading sits near the threshold, and each switch sends a notice. The fix is a recovery expression or a condition that must hold for a period.

Name each trigger for the condition it describes, including the host, metric, and threshold. A name such as "problem" tells the responder nothing.

> **Teaching note:** Ask students to explain the difference between an item and a trigger in one sentence. The attendance question for this week expects that an item collects a value and a trigger decides whether the value means a problem. Students who answer by listing menus have not yet grasped the split.

## Classroom Exercises

**Exercise 1: Item versus trigger on the board.** Write one made-up metric, such as disk used percent on a file server. Ask students to name the item that collects it, a plausible key, the trigger condition, and the action a person takes at PROBLEM. Expected answer: the item collects a number at a set interval, the trigger compares a stored value to a threshold, and the action is a person checking the disk. Draw out that a number on a graph is not yet a problem.

**Exercise 2: Read a trigger expression aloud.** Write a trigger expression for a made-up service with a function, an item reference, and a threshold. Ask students to translate it into plain English, say when it becomes PROBLEM, and say what returns it to OK. Expected answer: the translation names the item, the period, and the threshold, and the return to OK depends on a recovery condition. Draw out that an expression with no recovery condition can flap.

**Exercise 3: Diagnose a host with no data.** Give the symptoms: the host appears in the frontend, its item shows no data, and the agent status says unreachable. Ask students to put the checks in order. Expected answer: network path first, then agent configuration, then the host record, then the item key.

## Lab Setup and Scaffolding

The lab items for this part of the week are [L] Lab 9.1: Install Zabbix, the hosts and items part of [L] Lab 9.2: Zabbix Hosts, Items, and Graphs, and the trigger part of [L] Lab 9.3: Zabbix Triggers and Web Monitoring. Together they are the graded Zabbix core work.

Prerequisites from earlier weeks: working SSH key login to the Ubuntu Server target, a clear picture of the VirtualBox network modes, and snapshot discipline. The Mint control node is where the frontend is opened.

Expected trouble spots, with fixes:

- The Zabbix web console does not respond in the browser. Check the server service, the address, and the network mode before any Zabbix step.
- The agent is unreachable. Check the port, the target's firewall, and the Server value. Restart the agent after each change.
- The host shows no data. Make the host name match the agent Hostname value. Fix the name, not the item.
- An item is unsupported. Check the key against the installed agent version and its parameters.
- A trigger never fires. Confirm the item has data, that the trigger references the right host and item, and that the threshold is reachable with the data the item returns.
- A trigger flaps. Add a recovery condition or a period, and explain why.

Students should log each change with the snapshot taken before it.

## Dependencies and Interactions

Zabbix depends on the lab network from Week 1. The control node, the Zabbix server, and the target must reach each other on the agent and server ports, and each VirtualBox network mode changes that path. A monitoring lab that works on one network mode and fails on another is usually a networking problem, and students should test the path before blaming the software.

Zabbix affects the later delivery work. A pipeline that deploys a service is only half-complete when nothing watches it, and the SLO ideas taught earlier this week need trigger-level data to mean anything.

## Security Considerations

A new Zabbix install ships with a default administrator account. The first security task in the lab is to change that password. A monitoring frontend that anyone on the network can sign in to exposes every host, item, and alert.

The agent should accept requests only from the server. The Server setting is the control. A passive agent that accepts requests from any address is an exposed service. Students should set the server address and nothing broader, and confirm which address the agent listens on.

Do not place secrets in item keys or host names. Keys appear in the frontend for every user who can read the host, so a password in a key is a password in a dashboard. The same applies to trigger names and notification text.

Keep the frontend on HTTPS where the install allows, and do not open it to a wider network.

Mistakes that weaken security in this topic: leaving the default password, letting the agent accept any server address, placing credentials in keys or names, sharing one administrator account among students, and muting a security-relevant trigger because it is noisy. PLO3 applies to each of these.

## Modern Context

Zabbix has been widely used for many years, especially for traditional servers, network devices, and virtual machines. Its architecture of server, database, frontend, and agents has been stable across releases, which makes it a good tool for teaching the core ideas. Newer releases have changed the agent, the expression syntax, and the frontend, so names in older guides may not match what students see.

Menus and key names are the parts that change, so the lab's own release is the reference for each.

## What's Current

- **Zabbix agent models:** The classic agent and the newer agent both remain in use. Their configuration and key support differ, so the lab must name the one it uses.
- **Zabbix long-term support releases:** Vendor support runs on a long-term release line alongside shorter releases. The lab's server and agent should be checked against the line they belong to.
- **Trigger expression syntax:** The function-based syntax has changed in several releases. The expression editor in the installed version is the reference.

## Reference Links

- https://www.zabbix.com/documentation/ (installation, agent configuration, items, and triggers for the installed version)
- https://www.virtualbox.org/manual/ (network modes for the lab virtual machines)
- https://www.nist.gov/cyberframework (the security outcomes this lab supports)
