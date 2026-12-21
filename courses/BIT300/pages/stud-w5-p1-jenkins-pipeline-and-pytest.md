---
template: page-f2
title: Week 5 | Page 1 - Jenkins Pipelines and Automated Tests
week: Week 5 - CI/CD
---

## Learning Objectives

- Explain what a pipeline is, and describe the difference between continuous integration and continuous delivery in terms of what runs on each commit.
- Read a declarative Jenkinsfile and identify its pipeline, agent, stages, steps, and post sections.
- Write build, test, and archive stages that run on a Jenkins agent and fail when a command fails.
- Interpret pytest output, including the summary line, the failure details, and the exit code that pytest returns.
- Explain how a failing test stops a pipeline, and why the test report should still be published when that happens.

## Why This Matters

A pipeline is the automated path that takes a change from a commit in version control to a build you can trust. Each stage runs the same commands in the same order every time, so a developer does not have to remember the steps, and the result is recorded for everyone to see. Jenkins is one of the older and most widely used tools for this job. The Jenkins pipeline lab asks you to build a pipeline that runs automated tests with pytest, so that a broken change is caught by the machine rather than by a person later.

The test stage is what makes a pipeline useful. A pipeline that archives a broken program is only fast.

## What a Pipeline Is

A pipeline is an ordered set of automated steps that run whenever something changes in a source repository. The steps usually include getting the source code, installing dependencies, building the software, running tests, and producing an output that can be stored or deployed. Each run is recorded with its inputs, its logs, and its result.

The two terms that appear most often are continuous integration and continuous delivery. **Continuous integration** means that every change is merged into a shared branch and built and tested automatically, usually several times a day. The goal is to find integration problems while they are small. **Continuous delivery** extends that idea: every change that passes the pipeline produces a release-ready artifact, and a person decides when to release it. The pipeline in the lab stops at a tested, archived artifact, and it does not deploy anywhere.

## The Jenkins Pipeline Model

Jenkins runs pipelines defined as code. The definition lives in a text file named `Jenkinsfile` at the root of the repository, which means the pipeline is version controlled with the software it builds. A change to the pipeline is reviewed like any other change, and the history shows who changed the steps and when.

Jenkins supports a **declarative** syntax, which this course uses, and a **scripted** Groovy syntax. The declarative form has a fixed structure with named sections, which makes it easier to read and check.

### The parts of a declarative Jenkinsfile

A declarative Jenkinsfile has these parts, in this nesting:

- **pipeline** is the outer block. Every declarative file starts with it.
- **agent** says where the pipeline runs. The value `any` means any available Jenkins agent. A more specific value selects an agent with a label, or a container image, depending on the setup.
- **stages** is a list of named stages. Each stage appears in the Jenkins interface as a column in the stage view.
- **stage** is one named step in the workflow, such as Build or Test.
- **steps** is the list of actions inside a stage. The `sh` step runs a command on a Linux agent, and the `bat` step runs a command on a Windows agent.
- **post** holds actions that run after the stages finish, depending on the result. The `always` condition runs whether the build passed or failed.

The skeleton below shows only the structure. The commands are placeholders, and you write the real commands for your own project.

```groovy
pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                sh '<command that prepares the project>'
            }
        }
        stage('Test') {
            steps {
                sh '<command that runs the tests>'
            }
        }
        stage('Archive') {
            steps {
                sh '<command that produces the output>'
            }
        }
    }

    post {
        always {
            echo 'Pipeline finished.'
        }
    }
}
```

Two rules matter when you read this structure. Stages run in the order they appear, and each stage runs only if the stages before it succeeded. A `post` block at the pipeline level runs after all stages, while a `post` block inside a single stage runs after only that stage.

## Build, Test, and Archive Stages

The three stages in a basic CI pipeline have different jobs, and each one should do only its job.

### Build

The build stage prepares the project. For a Python project, this stage creates a virtual environment, installs the dependencies named in the project's requirements file, and confirms that the code at least loads. The build stage should not run the tests, because a build failure and a test failure mean different things to the person reading the report.

A virtual environment keeps the project's packages separate from the agent's packages. Call the tools inside it by path, such as `.venv/bin/pip`, so the result does not depend on which environment the shell has active.

### Test

The test stage runs the automated tests and fails the stage when any test fails. It is the most important stage in a CI pipeline, because it is the check that the change did not break existing behavior. Make sure the command runs the tests you expect. A command that finds no tests can pass for the wrong reason, which is why the exit codes below matter.

The test stage should also write its results to a file in a format that Jenkins can read. That is the reason for the JUnit XML output described in the next section.

### Archive

The archive stage saves an output from the run so that it can be downloaded later. The output might be a packaged file, a report, or a compiled program. The `archiveArtifacts` step copies files that match a pattern from the workspace into the Jenkins build record. The `fingerprint` option records a checksum for each archived file, which lets Jenkins track where a file came from and where else it was used.

Archive only after the test stage passes. An artifact produced from a failed test run is a file you should not trust, and archiving it makes it look like a valid build.

## How pytest Reports Results

pytest is the test runner this course uses for Python. You write test functions in files whose names start with `test_`, and pytest finds and runs them. A test passes when its assertions hold, and it fails when an assertion is false or the code raises an unexpected exception.

### The output you read

Read the summary line first, then the failure section for the test it names.

### The exit code

Every pytest run ends with an exit code. The exit code is a number the operating system receives when the program ends, and it is what Jenkins checks to decide whether a `sh` step succeeded. The values that matter most for a pipeline are these:

| Exit code | Meaning | What the pipeline sees |
|---|---|---|
| 0 | All collected tests passed | Stage succeeds |
| 1 | One or more tests failed | Stage fails |
| 2 | The test run was interrupted | Stage fails |
| 3 | pytest hit an internal error | Stage fails |
| 4 | The pytest command line was invalid | Stage fails |
| 5 | No tests were collected | Stage fails |

Exit code 5 deserves attention. A pipeline that runs pytest in the wrong folder, or against files with the wrong names, can collect no tests and report nothing wrong. Treating exit code 5 as a failure is the correct behavior, because a green stage that tested nothing is misleading.

### The JUnit XML report

pytest can write its results to a file in JUnit XML format. The option is `--junitxml` followed by a file path. Jenkins reads that file with the `junit` step and builds a table of test results, with the number of tests, the failures, and the duration of each test. The step is placed in a `post` block so that the report is published even when the stage fails, because the failure report is the most useful output the run produces.

The exact text of the option and the plugin that reads the file are covered in the Applied walkthrough below.

## How a Failing Test Stops the Pipeline

The mechanism is simple. A `sh` step runs a command, and if the command returns a nonzero exit code, Jenkins marks the step as failed. The stage fails, and the stages after it do not run. The run as a whole is marked as failed. Jenkins prints a line such as `script returned exit code 1` in the console output, which tells you the command ended with a failure and does not tell you which test failed. The test name is in the pytest output above that line.

There are three things to understand about this behavior.

First, the stop depends on the exit code, not on the printed text. Run pytest directly in the `sh` step. A pipe returns the exit code of its last command unless a shell option changes that rule, so a test command piped into a formatter can hide its failure.

Second, the `post` block still runs. A stage failure does not skip `post` blocks with the `always` condition. This is why the JUnit publication belongs there. If the report were published only on success, the failing run would leave no test report, and the person fixing the failure would have less information.

Third, a stopped pipeline is the correct result. A failing test means the change does not meet the project's own rules. The fix is to correct the code or the test, not to change the pipeline to ignore the failure. Developers who add `|| true` to a test command or set a stage to continue on failure have removed the protection the pipeline exists to provide.

## Jenkins Setup Requirements

Before a pipeline can run, the Jenkins installation needs three things in order. Each one causes its own type of error, which is why they are listed here.

**Plugins.** The pipeline steps on this page, including `sh`, `archiveArtifacts`, and `junit`, come from plugins. A missing plugin makes its step unknown, and the console names the step in the error. Install the missing plugin from the plugin manager.

**Java.** Jenkins runs on Java, and each Jenkins release supports only certain Java versions. The Java version on the server must be one of the versions that the current Jenkins release accepts. A version that is too old or too new prevents Jenkins from starting, or causes the log to report an unsupported runtime. Install Java 21 or Java 25, the versions the current Jenkins LTS release supports, before you start the service.

**Workspace permissions.** Jenkins runs jobs as its own service account, and that account must be able to create and write files in the workspace directory where each build runs. A permission problem appears as a "Permission denied" message when a build tries to create a file, often inside the virtual environment step. Fix the problem by giving the service account ownership of the workspace folder, not by running Jenkins as root, which is covered in the security section below.

## Applied: Hands-On Walkthrough

This walkthrough uses a made-up project called `unit-converter`. It is a teaching example and is not the lab project. The project has one module and one test file, and the test file contains a deliberate mistake so that you can see how a failure appears.

The project folder looks like this:

```
unit-converter/
    Jenkinsfile
    requirements.txt
    converter.py
    tests/
        test_converter.py
```

The module converts Celsius to Fahrenheit:

```python
# converter.py
def celsius_to_fahrenheit(celsius):
    return celsius * 9 / 5 + 32
```

The test file below is a teaching example. It contains a deliberate mistake, and the correct value for freezing water is 32, not 33:

```python
# tests/test_converter.py  (teaching example: this test fails on purpose)
from converter import celsius_to_fahrenheit

def test_freezing_point():
    assert celsius_to_fahrenheit(0) == 33
```

### Step 1: Run the test on your own machine

Before you put anything in Jenkins, run the test on your workstation to confirm the failure and read the output. From the project folder, create a virtual environment, install pytest, and run it:

```bash
python3 -m venv .venv
.venv/bin/pip install pytest
.venv/bin/pytest
```

The output shows the failure:

```
tests/test_converter.py F                                                [100%]

=================================== FAILURES ===================================
_____________________________ test_freezing_point ______________________________

    def test_freezing_point():
>       assert celsius_to_fahrenheit(0) == 33
E       assert 32.0 == 33
E        +  where 32.0 = celsius_to_fahrenheit(0)

tests/test_converter.py:4: AssertionError
=========================== short test summary info ============================
FAILED tests/test_converter.py::test_freezing_point - assert 32.0 == 33
============================== 1 failed in 0.05s ===============================
```

Read the output in this order. The summary line at the bottom says one test failed. The FAILED line names the file, the test function, and the assertion. The failure section shows the line that failed, marked with a greater-than sign, and the values on each side of the comparison. Here the function returned 32.0 and the test expected 33.

Check the exit code next:

```bash
echo $?
```

The command prints `1`, which is the exit code for a failed test run.

### Step 2: Write the pipeline skeleton with the test stage

Create a `Jenkinsfile` at the root of the project with the three stages from the skeleton earlier on this page. In the Build stage, create the virtual environment and install the requirements. In the Test stage, run pytest with the `--junitxml` option followed by a report file path, so that Jenkins has a file to read. Put the JUnit publication step in a `post` block inside the Test stage with the `always` condition. Commit the file to the repository, and make sure the repository is connected to a Jenkins job that reads the Jenkinsfile from it.

Write the Test stage yourself. The skeleton gives you the structure, and the pytest command is one you already ran in Step 1, with the added option for the report file.

### Step 3: Run the pipeline and read the failure

Start a build from the Jenkins job. Build completes. Test shows the pytest output from Step 1, followed by a line that says the script returned exit code 1. Archive does not run, and the stage view shows it as not executed.

### Step 4: Fix the test and rerun

Change the expected value from 33 to 32 in `tests/test_converter.py` and commit the change. The pipeline runs again, the test passes, pytest returns exit code 0, and the Archive stage runs. The build record now has the archived output and a passing test report.

The first run produced no artifact, and the report explained why. The second produced one only after the test passed.

## Security Considerations

A Jenkins server holds credentials that can reach your source repository, your container registry, and other systems. Treat the server as a sensitive system, and apply the same controls you would apply to any administrative host.

**Run jobs as a service account, not as root or an administrator.** A command with administrator rights can change the server or read other users' files. Fix workspace errors by changing folder ownership, not by raising privileges.

**Keep credentials in the credential store.** A token or password placed directly in a Jenkinsfile is stored in the repository history, where anyone with read access can find it, even after you delete it. Store credentials in the Jenkins credential store and reference them by identifier. The pipeline then receives the value at run time without the value appearing in the file.

**Do not print secrets to the console.** The console log is stored with the build record and may be readable by many users. Commands such as `echo` and `set -x` can print a value into that log. Pass secrets to commands through environment variables or the credential binding, and keep them out of commands that print.

**Treat the Jenkinsfile as code that runs on the server.** Anyone who can change the Jenkinsfile can run commands on the agent. Protect the main branch with review requirements, so that a pipeline change receives the same review as a code change.

## Real-World Context

Jenkins is used widely in enterprises, and its flexibility is both its strength and its risk: it can run almost any build tool, but a long-lived server with many plugins drifts over time. Many teams now run Jenkins in containers or move work to hosted CI services that start a clean machine for every run.

What changes is the platform: syntax, agent types, plugin sets, and credential handling all shift across releases. What stays the same is the logic of the pipeline: a fixed order of stages, a failure that stops the run, a test report that explains the failure, and an artifact produced only from a passing run. That logic carries over to any CI system.

## Common Mistakes to Avoid

| Mistake | Why It's Wrong | How to Fix |
|---|---|---|
| Piping the test command through another command | The pipe returns the exit code of the last command, so a failed test can report success | Run pytest directly in the `sh` step, and check the stage result after the run |
| Putting the test and the build in one stage | A failure has no clear cause in the report, and the stage name tells you nothing | Give Build, Test, and Archive their own stages, each with one job |
| Archiving before the tests run | The archive holds output from an untested change, and it looks like a valid build | Place the archive stage after the test stage, so it runs only when the tests pass |
| Publishing the test report only on success | A failed run leaves no report, which removes the information you need to fix the failure | Put the JUnit step in a `post` block with the `always` condition |
| Treating exit code 5 as a pass | No tests were collected, so nothing was checked, and the stage looks green | Check the test path and file names, and treat exit code 5 as a failure |

## Troubleshooting

| Problem | Cause | Solution |
|---|---|---|
| Console reports `No such DSL method` for a step such as `junit` | The plugin that provides the step is not installed | Open the plugin manager, install the missing plugin, and restart Jenkins if asked |
| Jenkins fails to start, or the log names an unsupported Java version | The Java runtime is outside the range the Jenkins release accepts | Install a Java version that the current Jenkins release supports, and point the service at it |
| `Permission denied` when the build creates a virtual environment or writes a file | The Jenkins service account does not own or cannot write to the workspace folder | Change ownership of the workspace folder to the service account. Do not run Jenkins as root to clear the error |
| Stage shows `script returned exit code 1` with no test named | The failing command wrote its output above the line, and the test name is in the output | Scroll up in the console to the pytest summary, and read the FAILED line |
| pytest reports `no tests ran` and exit code 5 | The test command ran in the wrong folder, or the file names do not start with `test_` | Run the command from the project root, and check the file and function names |

## Resources

- [Jenkins Documentation](https://www.jenkins.io/doc/): the official reference for pipeline syntax, plugins, and installation.
- [pytest Documentation](https://docs.pytest.org/): the official guide to writing tests, running them, and reading their output and exit codes.
- [Python Documentation](https://docs.python.org/3/): the reference for the language, the venv module, and the standard library.
- [Git Documentation](https://git-scm.com/doc): the reference for the version control system that stores the Jenkinsfile with the project.
- [OWASP](https://owasp.org/): guidance on securing build systems and managing secrets in software delivery.
