# Development workflow

## Execution

- Execute steps in order.
- Evaluate conditions and execute the matching actions.
- Execute referenced procedures and return to the caller.
- If an action requires a change to approved requirements,
  logical design, guarantees or verification:
    Execute Escalate.md before applying the change.
- Does an obstacle prevent further meaningful progress?
    Yes -> Execute Escalate.md.

## Initialization

- Identify the execution environment.
- Execute environments/[environment].md.
- Does the project contain .docs/?
    No -> Execute ../Onboarding.md.

## Task classification

- What type of task is this?
    1. New change -> Plan.md
    2. Assigned role
        - Identify the task and operating branch.
        - Read the contents of .docs/changes/current/[taskName]/.
        - Execute the assigned role.
    3. Bug fix -> Plan.md
    4. Research -> Research.md
    5. Other -> Respond directly.
