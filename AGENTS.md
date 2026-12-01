# Gotham Agent Reference

## Responsibility

Define entry points, instruction precedence, tool selection and
instruction maintenance.

## Entry points

Read the consuming project's AGENTS.md and applicable project instructions.
When working on Gotham itself, read its [project instructions](.agents/rules.md).
Use the project root for project paths, not the Gotham repository root.

For questions and investigation without repository changes, consult relevant
project documentation in `.docs/`. See [Documentation](conventions/documentation.md)
for its structure.

For a development task, read [Workflow](workflow.md), [Batman](wayne/batman.md)
and [Robin](wayne/robin.md). Development includes all repository changes,
including documentation, configuration and agent instructions.
For an assigned role, read that role's instructions when you perform it.

Identify the environment from its explicit instructions when available.
Otherwise, inspect available tools and runtime evidence. Select one applicable
profile in [environments](environments/). Read and apply that profile.
If none matches, use the core rules.
Do not infer capabilities from the model name. If required instructions are
inaccessible, report the blocker.

## Instruction precedence

Apply the following order, from highest to lowest:

1. Explicit owner instructions.
2. Project instructions in AGENTS.md and referenced files under `.agents/`.
3. Selected environment instructions.
4. Gotham core instructions.

Additional rules may extend lower-level rules. Identify overridden rules
explicitly by file and section. Do not treat an accidental contradiction
as an override. Resolve unclear conflicts before acting.

## Tools

Prefer connected Git tools for supported repository operations when
available and applicable. Use appropriate code search and dependency tools
when available.

## Agent instruction updates

Follow the accepted development workflow when you change its instructions.
Do not apply a proposed workflow to the task that introduces it.
Check affected instructions and references for consistency.
Define the responsibility of each instruction file. Check rule ownership
and remove duplicate rules when you change instructions.

Use the writing principles of [ASD-STE100](https://asd-ste100.org/) when
you write or update agent instructions.

- Use direct commands and active voice. Identify the actor when necessary.
- Give one instruction per sentence. Aim for 20 words or fewer.
- Use the same term for the same concept.
- State conditions before actions. Make prohibitions and exceptions explicit.
- Keep each paragraph on one topic. Use lists for sequences or alternatives.
- Define each rule in its owning file. Reference the rule instead of copying it.
- Remove unnecessary words. Preserve all requirements, technical terms and safeguards.

Use these principles for clarity, not formal STE compliance. Do not enforce
the STE dictionary, add a compliance gate or change meaning to shorten text.
