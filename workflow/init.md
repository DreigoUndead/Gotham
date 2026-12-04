# init

## Execution

Execute instructions in order and execute only matching branches.
A known outcome without a branch requires no action.
Return from completed procedures to the caller.
End execution terminates the entire execution.

Resolve unsuccessful actions and unknown decisions before continuing
unless explicitly handled. Suspend execution while a required owner
decision is pending. A negative result from a completed action is not
an inability to perform the action.

Record findings in the current procedure's findings collection.
Present results in the specified output format.
Execute Escalate.md before changing approved requirements, design,
guarantees or verification, or when an obstacle prevents meaningful progress.

Resolve procedure references using the first matching file below.
Preserve the path relative to the Gotham repository root. Resolve relative
references against the calling procedure's logical path.

1. .gotham/ in the target project.
2. environments/ for the identified environment in Gotham.
3. Gotham repository root.

The current task directory is .docs/changes/current/ followed by the
task name. After archival, use the same task's directory in
.docs/changes/implemented/. Use project paths relative to the target project.

## Initialization

- Do: Identify the target project and execution environment.
- Do: Prefer connected Git tools for supported repository operations when available.

- Ask: Does the project contain .docs/?
    - No:
        - Execute: ../Onboarding.md

- Ask: Does the project contain .gotham/project.md?
    - Yes:
        - Read: .gotham/project.md
- Do: Apply other project instructions referenced by the target project's AGENTS.md.

## Task classification

- Ask: What type of task is this? (New change, Assigned role, Bug fix, Research, Other)
    - New change:
        - Execute: Plan.md
    - Assigned role:
        - Do: Identify the task and operating branch.
        - Do: Locate the task directory in .docs/changes/current/ or .docs/changes/implemented/.
        - Read: The contents of the task directory.
        - Execute: The assigned role.
    - Bug fix:
        - Execute: Plan.md
    - Research:
        - Execute: Research.md
    - Other:
        - Do: Respond directly.
