# init

## Execution

Execute the workflow as an application.
Execute instructions in order, one at a time.
Execute only matching branches.

Reuse previously read file contents from the current context.
Read the file again only if its contents are unavailable
in the current context or the file may have changed.

The workflow requires a log of each executed instruction
and its result at the end of each role.

Do not perform actions outside the workflow unless
the owner explicitly requests additional actions.
Return to the caller when a procedure completes.
End execution terminates the entire execution.

Resolve unsuccessful actions and unknown decisions
unless explicitly handled.
Wait for required owner decisions.

Execute [workflow]/Owner/Escalate.md before changing approved
requirements, design, guarantees or verification,
or when the workflow or another obstacle prevents meaningful progress.

## Paths

[project] - Target project root.

[operating] - Task directory in [project]/.docs/changes/current/.
After archival, use the directory in [project]/.docs/changes/implemented/.

[workflow] - First matching file in:
    1. [project]/.gotham/workflow/
    2. Gotham/environments/[environment]/workflow/
    3. Gotham/workflow/

Identify available overrides during initialization.
Reuse this information throughout execution.

## Initialization

- Do: Identify the target project and execution environment.
- Do: Identify available workflow overrides.
- Read: [workflow]/Workspace.md

- Ask: Does [project]/.docs/ exist?
    - No:
        - Execute: [workflow]/Onboarding.md

- Read: [project]/.gotham/project.md
- Do: Apply other project instructions referenced by [project]/AGENTS.md.

## Task classification

- Ask: What type of task is this? (New change, Assigned role, Bug fix, Research, Other)
    - New change:
        - Do: Begin step 1 with Plan as the current role.
        - Execute: [workflow]/Roles/Plan.md
    - Assigned role:
        - Do: Identify the task, operating branch, assigned role and step number from the handoff prompt.
        - Read: [operating]/specification.md
        - Read: [operating]/design.md if present.
        - Execute: Assigned role in [workflow]/Roles/.
    - Bug fix:
        - Do: Begin step 1 with Plan as the current role.
        - Execute: [workflow]/Roles/Plan.md
    - Research:
        - Execute: [workflow]/Roles/Research.md
    - Other:
        - Do: Respond directly.
