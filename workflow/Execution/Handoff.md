# Handoff

- Do: Use the next step number in the handoff prompt.
- Do: Create a new independent agent using available capabilities and the prompt format below.

- Ask: Was the new agent created?
    - No:
        - Do: Present the handoff prompt to the owner.

- End execution

## Prompt format

[taskName] - [assigned role] - #[nextStep]
Repository: [repository]
Operating branch: [branch]
