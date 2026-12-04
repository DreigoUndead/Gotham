# Handoff

- Ask: Does the handoff repeat a previous investigation without new evidence or meaningful progress?
    - Yes:
        - Execute: Escalate.md before proceeding with the handoff.

- Do: Read the Agent API address from the running environment's agent.yaml configuration (server.listen).
- Do: Get the current execution's policyId using GET /v1/executions/ followed by its execution ID.
- Do: Create a new execution using POST /v1/executions with the current policyId
      and the prompt below as input. Omit chatId.
- Do: Verify the new execution using GET /v1/executions/ followed by the new execution ID.

- Ask: Did creation fail or is its outcome uncertain?
    - Yes:
        - Do: Inspect the server state before retrying.

- Ask: Was creation successful?
    - Yes:
        - End execution

## Prompt format

Task: [taskName]
Repository: [repository]
Operating branch: [branch]
Role: [assigned role]
