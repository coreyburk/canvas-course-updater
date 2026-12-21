---
template: instructor
title: Instructor Notes - Week 5 | Page 2 - The Jenkins Pipeline and the pytest Stage
week: Week 5 - CI/CD Pipelines
---

## Learning Objectives

- Install Jenkins on the Linux Mint control node, complete the initial setup, and create a named administrator account without reusing the initial password.
- Read a Jenkinsfile and identify its build, test, and artifact stages, and the stage that runs the pytest suite.
- Explain how a failing pytest run stops the pipeline and prevents later stages from running.
- Demonstrate a deliberately failing test that proves the gate works, and read the console output that shows the failure.
- Diagnose the common Jenkins install and agent failures and apply the fix that matches the cause.

## Key Teaching Points

- Jenkins is an automation server. It runs jobs, records their results, and shows the history. The pipeline logic lives in the repository, not in the Jenkins web forms.
- A Jenkinsfile is a pipeline defined as code. It is versioned with the application, reviewed like application code, and recreated the same way on every run.
- Each stage has one job. In the sample pipeline, the build stage prepares the environment and the application, the test stage runs pytest, and the artifact stage packages the output.
- pytest exits with a nonzero status when any test fails. Jenkins treats a nonzero status as a failed stage, and later stages do not run.
- A gate that cannot fail is not a gate. Any wrapper that hides the exit status, such as a trailing "or true" in a shell step, removes the control.
- The proof that a gate works is a failing run, not a passing one. Students must see a red test stage and a skipped artifact stage.
- The Jenkins administrator account controls the server and the credentials it stores. It is separate from any account a pipeline uses.
- Jenkins runs whatever code the pipeline contains. Anyone who can change the Jenkinsfile can run commands as the Jenkins service user, so repository permissions are part of the security design.
- Most Jenkins failures are environment failures: a missing Java runtime, a missing Python venv package, a wrong agent label, or a workspace the service user cannot write to.

## Lecture Content: Installing Jenkins on Linux Mint

Jenkins is a Java application, so the first install step is the Java runtime the current Jenkins release requires. The current LTS release, Jenkins 2.580.3, requires Java 21 or Java 25. Students install Java, add the Jenkins package repository and its signing key from the project's official instructions, update the package index, and install the jenkins package. The service then runs under the jenkins system account and listens on port 8080 by default.

Walk the class through the service commands in order: enable and start the service, then check its status. A status line that shows active (running) is the milestone. If the status shows failed, read the last lines of the journal for the jenkins unit before changing anything. Students who reinstall without reading the log usually repeat the same failure.

First login uses a one-time initial administrator password that Jenkins writes to a file under its own data directory. Students read the file with elevated rights and paste the value into the unlock page once. Then they choose the suggested plugins, which install the core pipeline, Git, and build support. The lab also needs the JUnit reporting plugin to display test results.

The final setup step creates a named administrator account. Tell students to choose a strong, unique password, store it in a password manager, and never write it into the Jenkinsfile, the repository, or a lab report. The initial password file should not be left in use after the account exists.

> **Teaching note:** Ask students what the initial password protects. The answer is the first account on a new server, before any other account exists. The question leads naturally to the point that a server with default or shared credentials is open to anyone on the network that can reach port 8080.

## Lecture Content: The Jenkinsfile and Its Stages

A declarative Jenkinsfile starts with a pipeline block, names an agent, and lists stages. Each stage contains steps. A shell step runs a command on the agent. Teach the file as a short, readable list: what machine runs it, what each stage does, and what it passes to the next stage.

For the sample app, the three stages have distinct jobs. The build stage creates an isolated Python environment inside the workspace and installs the sample application's requirements. The test stage activates that environment and runs pytest, writing a results file in JUnit XML format so Jenkins can display it. The artifact stage packages the tested application into an archive and stores it with the build record. Students should be able to point to the line that produces each output.

Keep the class example generic. The graded lab specifies the exact repository and file names. Do not hand out a finished Jenkinsfile for the graded repository; have students write their own and check each stage against the list above.

The test stage can publish results even when tests fail, using a post block that runs always. This is useful because the failure report is what students need to read. It does not change the gate. The stage still fails, and the later artifact stage does not run.

> **Teaching note:** Show two versions of the test step on the board. In the first, the shell command runs pytest and nothing else. In the second, the command ends with a construct that forces a zero exit status. Ask which version lets a broken build reach the artifact stage. Then ask what would appear in the Jenkins history for each version. The second version shows green, which is the reason it is dangerous.

## Lecture Content: The pytest Stage as a Gate

pytest runs the tests it discovers, prints a summary, and returns a status code. A passing run returns zero. A run with any failed test returns a nonzero code. Jenkins reads that code. The stage is marked failed, the pipeline stops, and the remaining stages are skipped or marked not run. This is the mechanism the whole CI model depends on.

Explain the difference between a failed test and a broken test run. A failed test is an assertion that did not hold. A broken test run is an error during collection, such as a missing module or a syntax error in a test file. Both should fail the gate, and both produce a nonzero status. Students should learn to read the summary line and the first error in the console output, not just the stage color.

The lab's proof is a deliberate failure. Students change one expected value in a test on a branch, push the change, and watch the pipeline run. The expected result is a red test stage, a console line that names the failing test, and an artifact stage that does not run. Then they restore the test and confirm a green run. A student who skips the failing run has not shown the gate works.

**Screenshot required:** the Jenkins stage view with the Test stage failed and the Artifact stage not run. Students should include the console line that names the failing test, not a screenshot of an unrelated passing build.

> **Teaching note:** Students often fix the failing test by changing the code under test to match the test's expectation without understanding why the test failed. Ask them to write one sentence that says what the test checks and why the expected value is correct. If they cannot, the test is the wrong thing to change.

## Lecture Content: Common Install and Agent Failures

Jenkins failures cluster in a few places. Teach the causes so students can diagnose rather than guess.

- **Jenkins service does not start.** Usual cause: the Java runtime is missing or not the version Jenkins requires, or port 8080 is already in use by another program. Fix: check the service status and the journal for the jenkins unit, install the required Java package, and identify the process using the port before changing the Jenkins configuration.
- **The unlock page rejects the initial password.** Usual cause: the student copied the value from a stale session, or read the file without the rights to see it. Fix: read the file again with elevated rights and paste the current value without extra spaces. If the Jenkins home was reset, the password file is new.
- **The build shows waiting for an executor, or no agent is available.** Usual cause: the built-in node has zero executors, the node is offline, or the Jenkinsfile names an agent label that no node has. Fix: check the nodes page and the agent line in the Jenkinsfile. For the lab, the simplest correct setting uses the built-in node with an available executor.
- **The build fails creating the virtual environment.** Usual cause: the venv module is not installed for the Python version on Mint. Fix: install the matching python3-venv package, then rerun the build.
- **pytest is not found or a test cannot import the sample module.** Usual cause: the requirements were installed into a different environment, or the test stage runs in a new workspace where the build stage's environment is absent. Fix: install the requirements inside the test stage's own workspace, or confirm the workspace is shared as the Jenkinsfile intends.
- **Permission denied in the workspace.** Usual cause: the workspace directory belongs to another user, often from a manual command run as root. Fix: restore ownership to the jenkins user for the workspace. Do not solve it by giving the jenkins user root rights.
- **Checkout fails.** Usual cause: a wrong repository URL, or a private repository with no credential. Fix: correct the URL, and store any credential in the Jenkins credentials store. Never paste a token into the Jenkinsfile.
- **The test stage is green but tests are failing.** Usual cause: a construct that hides the exit status, or a reporting step that marks the build unstable instead of failed. Fix: remove the hiding construct and confirm with the deliberate failure test.

## Classroom Exercises

**Exercise 1: What does a green test stage prove?** Show the class a green run and ask what it proves. Expected answer: the tests that exist ran and passed on that commit, in that environment. It does not prove that the untested behavior is correct, that the artifact works on the target, or that the code is secure. Push students to name one thing the suite does not cover in the sample app.

**Exercise 2: Read a failing console log.** Put a failing console output on the screen with the failing test name removed from the summary. Ask students to find the failing test, the assertion, and the stage that stopped. Expected answer: the test stage, the assertion line, and the artifact stage that never ran.

## Lab Setup and Scaffolding

Prerequisites are the Linux Mint control node from an earlier lab with sudo rights, a working Git repository with the sample application from earlier weeks, and the GitHub repository access used for branch protection. Students complete the Jenkins pipeline with pytest stage as a graded lab.

Tell students to take a snapshot of the control node before they install Jenkins, as they did for earlier system changes. Students who add Docker or deployment steps early are working ahead of the lab; deployment to the Ubuntu VM is handled in the follow-on course.

## Dependencies and Interactions

The pipeline depends on Git from earlier weeks, specifically the repository and the branch the Jenkins job watches. Branch protection and required checks from earlier weeks turn the Jenkins result into a merge control. The idempotent thinking from earlier weeks applies to the build stage: rerunning the pipeline should produce the same result from the same commit.

The artifact stage prepares the ground for the container image in a later topic. The GitHub Actions pipeline is a second implementation of the same CI idea on a hosted runner, so students should compare the two. A later security topic adds secret scanning and approval gates to the same flow.

The Linux Mint machine is also the Ansible control node from an earlier topic. A compromised Jenkins job could therefore reach the managed hosts. Say so plainly.

## Security Considerations

Jenkins is a privileged automation server. It holds credentials, runs code from the repository, and can change the host it runs on. Treat it as a high-value target. This is a PLO3 concern: the controls must be designed and their results recorded.

Four controls matter most. First, the administrator account is named, uses a unique strong password, and is not shared. Second, Jenkins is reachable only from the lab network, not the internet, and its port is not forwarded through the router. Third, the jenkins service user has no sudo rights and owns only its own workspace. Fourth, credentials live in the Jenkins credentials store, never in the Jenkinsfile or the repository.

The most serious risk is that the Jenkinsfile is code. A person who can push a change to the pipeline can run commands as the Jenkins user. Protect the branch that the job builds from, and require review of Jenkinsfile changes. This is the same branch protection from earlier weeks applied to a new file.

Do not let students disable security features to fix a setup problem. Turning off authentication to get past the unlock page or the login screen is a common shortcut and a serious weakness. Ask them to fix the cause instead.

## Modern Context

Jenkins remains widely used, especially where teams run their own build infrastructure or must keep builds inside a network. Many new projects use hosted services instead, and the GitHub Actions work in this topic covers that model. The Jenkinsfile is the current standard. Older freestyle jobs, configured through web forms, are harder to review and version and are not used in this course.

## What's Current

- **Jenkins declarative pipelines:** The Jenkinsfile is the standard way to define a pipeline. Freestyle jobs remain for legacy systems.
- **Jenkins packaging:** Packages are installed from the project's own repository, with a signing key.
- **Java runtime requirements:** Each Jenkins release supports a specific range of Java versions.
- **Pipeline as code in hosted CI:** The same file-based model appears in hosted services, so the concepts transfer.
## Reference Links

- https://www.jenkins.io/doc/
- https://www.jenkins.io/
- https://docs.pytest.org/
- https://git-scm.com/doc
