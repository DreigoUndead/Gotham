# MEŽS

## Responsibility

Define execution procedures when the agent operates inside the MEŽS runtime.
Do not apply this profile merely because the target project is MEŽS.

## Tools

Prefer connected Git tools for supported repository operations when
available and applicable.

## Agent creation

If a new agent is required, create it through the local MEŽS Agent API.
Do not ask the owner to start it.

1. Read the running environment's Agent API address from its configuration
   (`agent.yaml`, `server.listen`). Do not assume it is in the target repository.
2. Get the current execution's `policyId` using
   `GET /v1/executions/{executionId}`.
3. Call `POST /v1/executions` with:

   ```json
   {
     "policyId": "<current-policy>",
     "input": "<next-role-prompt>"
   }
   ```

   Omit `chatId` to create a fresh chat.
4. Verify the returned execution ID using
   `GET /v1/executions/{executionId}`.

If creation fails or its outcome is uncertain, inspect
the server state before retrying.

For the handoff format, see [Next Role Prompt](../conventions/next-role-prompt.md).

## Execution history

Separate agent starts have separate execution and correlation IDs.
Use the same task identity in handoffs.
If a task spans agents, record the relevant execution IDs in its task record.
For Reflection, use recorded IDs and available execution and chat history.
Do not assume a correlation ID links separately created agents.

At an owner confirmation gate, finish the assigned execution according to its completion policy.
