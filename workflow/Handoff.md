# Handoff

- Does the handoff repeat a previous investigation
  without new evidence or meaningful progress?
    Yes -> Execute Escalate.md before proceeding with the handoff.

- Create a new independent agent using available capabilities
  and the prompt format below.

- Was the new agent created?
    No -> Present the handoff prompt to the owner.

- End the current execution.

## Prompt format

Task: [taskName]
Repository: [repository]
Operating branch: [branch]
Role: [assigned role]
