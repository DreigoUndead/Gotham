# Standart

## Structure

- Use one procedure per file.
- Match the procedure title to the filename.
- Write each instruction as a separate Markdown bullet.
- Use four spaces per nesting level.
- Indent conditional and loop instructions under their parent.
- Do not place instructions on the same line as a branch label.
- Align wrapped instruction text with the instruction text.
- Use blank lines to separate logical groups.
- Place output templates in separate sections after instructions.
- Use Simplified Technical English principles (ASD-STE100).

## Syntax

### Actions

- Do: [action]
- Read: [file]

Use Do for obtaining owner decisions.

### Questions

- Ask: [question]
    - Yes:
        - [instructions]
    - No:
        - [instructions]
    - Unknown:
        - [instructions]

The default outcomes are Yes, No and Unknown.

Specify custom outcomes when necessary:

- Ask: [question] ([outcome A], [outcome B], [outcome C])
    - [outcome A]:
        - [instructions]
    - [outcome B]:
        - [instructions]

Specify only branches that require instructions.

### Loops

- While: [condition]
    - [instructions]

- For each [item or description]:
    - [instructions]

### Procedures

- Execute: [procedure]
- Execute: [procedure] with [arguments]

Use logical path roots defined in [workflow]/init.md.

### Paths

- [workflow]/[file]
- [operating]/[file]
- [project]/[file]

Use logical path roots for file references.

### Control flow

- Return
- Return: [result]
- End execution

## Content

- Give each procedure one responsibility.
- Do not create a separate procedure for a single instruction
  unless it provides an override point or is reused.
- Keep instructions concise and unambiguous.
- Use existing procedures instead of duplicating logic.
- Use executable scripts for deterministic operations
  instead of repeating their implementation in instructions.
- Reuse previously collected information.
- Avoid unnecessary research and verification.
- Define questions using meaningful and observable criteria.
- Ensure loops have achievable termination conditions.
- Describe required behavior rather than implementation details.
- Refer to established entities by meaningful names.
- Avoid mutable variables and explicit execution state management.
- Keep project-specific instructions in project overrides.
- Keep environment-specific instructions in environment overrides.
- Keep tool selection in Workspace.md.
- Use [workflow]/Documents/Changes.md to record meaningful changes and decisions.
- Use existing escalation and approval procedures.
- Do not duplicate global execution rules.
- Do not introduce unnecessary abstractions or defensive instructions.
- Before presenting proposed workflow changes to the owner,
  execute [workflow]/Wayne/Alfred.md and correct confirmed
  findings that do not require an owner decision.

## Templates

- Place templates under descriptive headings.
- Use bracketed placeholders for substitution.
- Separate templates from executable instructions.

## Compatibility

- Use syntax that is self-explanatory to AI agents.
- Preserve deterministic interpretation of procedure structure.
- Do not introduce syntax that requires additional explanation
  to be understood by modern AI models.
