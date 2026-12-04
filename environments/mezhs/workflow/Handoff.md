# Handoff

- Does the handoff repeat a previous investigation
  without new evidence or meaningful progress?
    Yes -> Execute Escalate.md before proceeding with the handoff.

- Increment [step].

- Read the Agent API address from the running environment's
  agent.yaml configuration (server.listen).
- Get the current execution's policyId using
  GET /v1/executions/[executionId].
- Create a new execution using POST /v1/executions
  with the current policyId and the prompt below as input.
  Omit chatId.
- Verify the new execution using
  GET /v1/executions/[newExecutionId].
- If creation fails or its outcome is uncertain:
    Inspect the server state before retrying.
- End the current execution after successful creation.

## Prompt format

[taskName] - [assigned role] - #[step]
Repository: [repository]
Operating branch: [branch]
