# Development workflow

## Execution

- Execute steps in order.
- Evaluate conditions and execute the matching actions.
- Execute referenced procedures and return their results
  to the caller.
- End the current execution -> Terminate execution
  without returning to the caller.
- Record finding -> Add a finding to the current
  procedure's findings collection.
- Present action results in their specified output format.
- If an action requires a change to approved requirements,
  design, guarantees or verification:
    Execute Escalate.md before applying the change.
- Does an obstacle prevent further meaningful progress?
    Yes -> Execute Escalate.md.

## Initialization

- Identify the target project and execution environment.
- Resolve procedure references using the first matching
  file in the following locations, preserving the procedure's
  path relative to the Gotham repository root. Resolve a relative
  reference against the calling procedure's logical path:

    1. [projectDirectory]/.gotham/
    2. [gothamDirectory]/environments/[environment]/
    3. [gothamDirectory]/

- Prefer connected Git tools for supported repository
  operations when available.
- Does the project contain .docs/?
    No -> Execute ../Onboarding.md.
- Read [projectDirectory]/.gotham/project.md if it exists.
- Apply other project instructions referenced by the target project's AGENTS.md.

## Task classification

- What type of task is this?
    1. New change:
        - Set [step] to 1.
        - Set [role] to Plan.
        - Execute Plan.md.
    2. Assigned role
        - Identify [taskName], [branch], [role] and [step]
          from the handoff prompt.
        - Identify [taskDirectory] in .docs/changes/current/
          or .docs/changes/implemented/.
        - Read [taskDirectory]/specification.md.
        - Does [taskDirectory]/design.md exist?
            Yes -> Read [taskDirectory]/design.md.
        - Execute the assigned role.
    3. Bug fix:
        - Set [step] to 1.
        - Set [role] to Plan.
        - Execute Plan.md.
    4. Research -> Research.md
    5. Other -> Respond directly.
