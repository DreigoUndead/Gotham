# init

## Execution

Execute instructions in order.
Execute only matching branches.
Return to the caller when a procedure completes.
End execution terminates the entire execution.

Resolve unsuccessful actions and unknown decisions
unless explicitly handled.
Wait for required owner decisions.

Record findings in the current procedure.
Present results in the specified output format.

Execute [workflow]/Owner/Escalate.md before changing approved
requirements, design, guarantees or verification,
or when an obstacle prevents meaningful progress.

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
- Do: Use connected Git tools for supported operations when available.
- Do: Identify available workflow overrides.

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
