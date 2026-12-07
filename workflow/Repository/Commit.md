# Commit

- Do: Append unrecorded workflow execution results to
      [operating]/steps.md using the format below.
- Do: Commit and push pending task changes to the operating branch.

## Format

Use Simplified Technical English.

Preserve execution order.
Record every executed instruction, including unsuccessful attempts.
Do not include tool output or reasoning.
Use Unknown for unavailable execution metadata.

### #[step] — [role]

Execution: [executionIdentifier]
Environment: [environment]
Model: [model and reasoning effort]

#### [procedure path]

- [Original instruction text]
    - Result: [Actual result in one sentence]

#### Outside workflow

- [Action performed]
    - Result: [Actual result in one sentence]
