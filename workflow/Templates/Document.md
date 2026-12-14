# Project documentation template

Update the existing document when it covers the subject. Use Markdown and a
descriptive PascalCase filename.

Use short sentences, active voice and consistent technical terms. Keep one
subject per file and one action per step. Link to existing details when they
help the reader act or verify a claim.

## Architecture notes

Use `architecture/` for facts that affect design or debugging.

```markdown
# [Component or behavior]

[Explain how it works. Include the responsibilities, dependencies and constraints
that matter when changing it.]
```

## Routines

Use `routine/` for repeatable work. Include prerequisites that affect execution.
State how to check the result when success needs verification. A single action
can be one sentence.

```markdown
# [Action]

[State any prerequisite the reader needs.]

1. [Perform the action.]
2. [Check the result if needed.]
```

Add a heading when it helps the reader find information. Use the existing
task templates for records under `changes/`.
