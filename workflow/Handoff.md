# Handoff

- Ask: Does the handoff repeat a previous investigation without new evidence or meaningful progress?
    - Yes:
        - Execute: Escalate.md before proceeding with the handoff.

- Do: Create a new independent agent using available capabilities and the prompt format below.

- Ask: Was the new agent created?
    - No:
        - Do: Present the handoff prompt to the owner.

- End execution

## Prompt format

Task: [taskName]
Repository: [repository]
Operating branch: [branch]
Role: [assigned role]
