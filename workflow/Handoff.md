# Handoff

- Increment [step].

- Create a new independent agent using available capabilities
  and the prompt format below.

- Was the new agent created?
    No -> Present the handoff prompt to the owner.

- End the current execution.

## Prompt format

[taskName] - [assigned role] - #[step]
Repository: [repository]
Operating branch: [branch]
