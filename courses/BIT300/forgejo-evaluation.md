# Forgejo evaluation for BIT300 (2026-12-09)

**Decision:** Not adopted for BIT300. GitHub stays as the hosted platform for Group Git, pull requests, the hosted pipeline, and GHCR.

## What Forgejo is

- Self-hosted Git forge: repositories, issues, pull requests, protected branches, webhooks, package registries, and CI through Forgejo Actions with self-hosted runners.
- Licence: GPL v3.0 or later (moved from MIT in August 2024).
- Forked from Gitea in late 2022. Governed by the non-profit Codeberg e.V.
- Forgejo Actions is modelled on GitHub Actions. The official docs say it is designed to be familiar, not fully compatible. Expect adaptation work when moving GitHub workflows over.

## What the course uses today

| Need | Current tool | Where |
|---|---|---|
| Shared repos, PR review, branch protection, CODEOWNERS | GitHub | Week 3 Group Git |
| Hosted CI and image publish | GitHub Actions and GHCR | Week 5 |
| Secret scan | gitleaks in the pipeline | Week 3 onward |
| Student access | GitHub Student Developer Pack (Actions minutes) | Weeks 3, 5 |

## Where Forgejo would help

- **Local-only work.** A Forgejo instance on the Mint or Ubuntu VM would keep Group Git and CI inside the lab network. That removes the account dependency for the core labs and the internet dependency for CI.
- **Operating a forge.** Installing, backing up, upgrading, and securing a Git server is a real DevOps task, and Forgejo is a small, realistic target.
- **Licensing clarity.** Students would see a copyleft, community-governed platform, which is a useful contrast with the vendor platforms.

## Why not for BIT300

- **Industry signal.** Students will be asked about GitHub or GitLab in job postings. Forgejo experience is a bonus, not a substitute.
- **The labs would change.** Forgejo Actions is not fully compatible with GitHub Actions. The week 5 hosted-pipeline lab, the GHCR publish step, and the branch-protection steps in Group Git would all need rewriting and retesting.
- **Setup time.** A forge adds an install, TLS or a local hostname, users and tokens, and a runner. Within 25 contact hours, that adds failure points in a 50-minute class. Students would spend class time on the forge, not on the DevOps topic.
- **Duplicate CI.** A Forgejo runner is a self-hosted runner. The plan removed the self-hosted runner from BIT300 because a fork pull request can run code on the host. Bringing one back contradicts the week 5 safety decision unless the runner is isolated, which is more setup.
- **Resources.** It is a small load (the 32 GB RAM budget covers it), but it is one more service in the Mint and Ubuntu roles to build and test.

## Does it simplify the course?

No. It replaces one dependency (GitHub accounts) with another (the lab's own forge), and it adds an install step and a second CI syntax. The current GitHub design is simpler for students and closer to what they will be asked about.

## Where it could fit

A bounded, optional extension: a short "run your own forge" lab in week 9 or 10, or as an extra-credit lab in PRO300 after the cluster work. Students install Forgejo in a container, push the lab repo, and compare its protected-branch settings with GitHub's. It does not replace the graded labs, and no grade depends on it.

## What would change this decision

- Neumont decides that GitHub accounts or the Student Pack are not available to students.
- The course needs to run without internet access for a class or exam setting.
- The GitHub Actions lab proves too unreliable in class.

Sources: one web search on 2026-12-09 (licence and Actions details came from search snippets, not full page reads). Check forgejo.org and its Actions docs before the course cites any of these claims.
