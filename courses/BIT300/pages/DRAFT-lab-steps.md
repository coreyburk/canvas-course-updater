# DRAFT lab steps for review (repo only, not for Canvas)

Drafted 2026-12-14 to fill gaps found in the restore pass. Nothing here has been run. Each block must be tested on the lab image (Linux Mint control node, Ubuntu Server 24.04 target) before it goes into a Canvas lab page. Items marked TEST are the parts most likely to need a version or syntax fix.

## 1. Week 5: GitHub Actions publish to GHCR (for [L] GitHub Actions to GHCR)

Create `.github/workflows/publish.yml` in the student repository.

```yaml
name: publish-image

on:
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  build-and-publish:
    runs-on: ubuntu-latest
    permissions:
      contents: read
      packages: write
    steps:
      - name: Check out the code
        uses: actions/checkout@v4   # TEST: pin to a full commit identifier before submission

      - name: Run the tests
        run: |
          python -m pip install -r requirements.txt
          python -m pytest

      - name: Log in to GHCR
        uses: docker/login-action@v3   # TEST: current major version
        with:
          registry: ghcr.io
          username: ${{ github.actor }}
          password: ${{ secrets.GITHUB_TOKEN }}

      - name: Build and push the image
        uses: docker/build-push-action@v6   # TEST: current major version
        with:
          context: .
          push: true
          tags: |
            ghcr.io/${{ github.repository_owner }}/${{ github.event.repository.name }}:${{ github.sha }}
            ghcr.io/${{ github.repository_owner }}/${{ github.event.repository.name }}:latest
```

Steps for the student:
1. Commit the workflow file to `main` and open the Actions tab. Confirm the run starts.
2. Open the run. Confirm the tests step passes before the login step starts.
3. Open the package page for the repository under the owner's Packages list. Confirm an image with the commit identifier as its tag exists.
4. Note the image name. It must be lowercase. If the repository name has capitals, lowercase it in the tags line and rerun.

Common failures: `denied` or `unauthorized` means `packages: write` is missing from the job. An uppercase name fails at the push step.

## 2. Week 3: gitleaks install and scan (for stud-w3-p3 and inst-w3-p3)

Install on the Linux Mint control node. Download the current Linux release archive from the gitleaks project's release page, extract it, and place the `gitleaks` binary on the path. TEST: confirm the release file name and the install path on the lab image.

Verify the install:

```
gitleaks version
```

Scan the working tree and the full history, redacting output. TEST: confirm subcommand names for the installed version (`gitleaks git` scans history; `gitleaks dir` scans files without history).

```
gitleaks git --redact -v .
gitleaks dir --redact -v .
```

Stage a pre-commit check. TEST: the current form is `gitleaks git --staged`; older releases use `gitleaks protect --staged`.

```
gitleaks git --staged --redact
```

Allowlist: a false positive is recorded in `.gitleaksignore` with the finding fingerprint, one per line, with a comment giving the reason. TEST: confirm the file name and fingerprint format for the installed version.

## 3. Week 9: Zabbix labs (approved structure, 10/25/25)

Target: Ubuntu Server 24.04 with Zabbix 7.0 LTS (assumed; confirm). Every block is TEST on the lab image before release.

### Lab A: Install Zabbix and connect the Ubuntu server (10 points)

On the Ubuntu server, install the Zabbix repository package and the server, frontend, and agent packages.

```
wget https://repo.zabbix.com/zabbix/7.0/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_7.0+ubuntu24.04_all.deb
sudo dpkg -i zabbix-release_latest_7.0+ubuntu24.04_all.deb
sudo apt update
sudo apt install zabbix-server-mysql zabbix-frontend-php zabbix-apache-conf zabbix-sql-scripts zabbix-agent2 mysql-server
```

Create the database and user:

```
sudo mysql -e "CREATE DATABASE zabbix CHARACTER SET utf8mb4 COLLATE utf8mb4_bin;"
sudo mysql -e "CREATE USER 'zabbix'@'localhost' IDENTIFIED BY 'CHANGE_THIS_PASSWORD';"
sudo mysql -e "GRANT ALL PRIVILEGES ON zabbix.* TO 'zabbix'@'localhost';"
sudo mysql -e "SET GLOBAL log_bin_trust_function_creators = 1;"
```

Load the schema, then turn the setting off again:

```
zcat /usr/share/zabbix-sql-scripts/mysql/server.sql.gz | mysql --default-character-set=utf8mb4 -uzabbix -p zabbix
sudo mysql -e "SET GLOBAL log_bin_trust_function_creators = 0;"
```

Set the database password in the server configuration file:

```
sudo nano /etc/zabbix/zabbix_server.conf
```

Find the line `# DBPassword=` and replace it with `DBPassword=CHANGE_THIS_PASSWORD`. Remove the leading `#`.

Set the agent to report to the server. In `/etc/zabbix/zabbix_agent2.conf`, set `Server=127.0.0.1` and `ServerActive=127.0.0.1`.

Start the services and enable them at boot:

```
sudo systemctl restart zabbix-server zabbix-agent2 apache2
sudo systemctl enable zabbix-server zabbix-agent2 apache2
```

Open a browser to `http://<server-ip>/zabbix` and complete the setup wizard. Log in as `Admin` with password `zabbix`, then change the password.

Verify the agent is listening:

```
ss -ntl | grep 10050
```

Deliverables: a screenshot of the dashboard and the output of the `ss` command.

### Lab B: Hosts, items, and graphs (25 points)

In the web console, add the Ubuntu server as a host: Data collection, Hosts, Create host. Set the host name to `ubuntu-target`, the interface to the server IP on port 10050, and link the template named Linux by Zabbix agent.

Add the first item on the host: Items, Create item.
- Name: System uptime
- Type: Zabbix agent
- Key: `system.uptime`
- Type of information: Numeric (unsigned)
- Update interval: 1m

Add the second item:
- Name: CPU load (1 minute)
- Key: `system.cpu.load[all,avg1]`
- Type of information: Numeric (float)
- Update interval: 1m

Confirm both items show Latest data within two minutes. Open Monitoring, Latest data, and check the host.

Generate load on the server to make the graphs meaningful:

```
sudo apt update && sudo apt upgrade -y
```

Let the items collect for 15 minutes. Open Monitoring, Hosts, graphs for the host and capture a graph for each item.

Deliverables: one graph screenshot for each item, covering at least 15 minutes.

### Lab C: Triggers and web monitoring (25 points)

Add a trigger for uptime. On the host, open Triggers, Create trigger.
- Name: Server rebooted recently
- Severity: Warning
- Expression: `last(/ubuntu-target/system.uptime)<300`

Confirm the trigger is OK. Reboot the server with `sudo reboot`, then log back in and check Monitoring, Problems. The trigger should move to PROBLEM while the uptime is below 300 seconds. Note the time it fires.

Add a web scenario for one site your instructor names. Data collection, Hosts, Web, Create web scenario.
- Host: `ubuntu-target`
- Name: Site check
- Update interval: 1m
- Step name: Load page
- URL: the site URL
- Required status codes: 200

Let the scenario run for 15 minutes. Open Monitoring, Hosts, Web and capture the response-time graph.

Deliverables: the screenshot of the problem fired after reboot, and the response-time graph for the web scenario.

### Optional, not graded: workstation monitoring

Repeat Lab B on a laptop with the Zabbix agent installed. Use the Windows by Zabbix agent template if the laptop runs Windows. Keep this optional.

## Not drafted: needs the lab design from Corey first

- Week 8 deployment lab (inst-w8-p3, stud-w8-p2): the container, proxy, health-check, switch, and rollback commands depend on the lab's design (which proxy, which containers, which port). Tell me the design and I will draft the steps.
- Week 9 Zabbix hosts, items, and triggers (inst-w9-p2): the item keys and trigger expressions depend on which metrics the course uses. Tell me the metric list and I will draft them.
