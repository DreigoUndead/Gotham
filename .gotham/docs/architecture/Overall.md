# Gotham Architecture

Gotham is a repository of reusable AI development procedures. Its generic YAML interpreter is implemented in MEŽS.

- AGENTS.md is the agent entry point for the Gotham console.
- workflow/Standart.md defines the authoring standard, not runtime instructions.
- workflow/init.yaml establishes workflow context, generic handlers and the selected entry point.
- workflow/main.yaml selects and starts a task role.
- workflow/variables/ establishes reusable informational prerequisites.
- workflow/Roles/ contains independent role entry points; SetupRole.yaml establishes shared prerequisites and task escalation.
- workflow/Documents/ maintains project and task documentation.
- workflow/Templates/ contains read-only Markdown output templates.
- workflow/Wayne/ contains technical challenge and finding validation.
- workflow/Owner/ contains owner decision procedures.
- workflow/Execution/ contains role transitions, handoffs and task workspace procedures.
- workflow/Repository/ contains branch operations and commit procedures.
- workflow/Analysis/ contains investigation and verification.
- workflow/environments/ contains environment-specific guidance and procedures.
- .gotham/ contains Gotham's own entry point, project instructions, version and overrides.
- .gotham/docs/ contains architecture, routines and task records.

Task worktrees live under .gotham/worktrees/<branch>. Roles reuse them and remove them after verified finalization. Agents own application execution and cleanup within project isolation rules. Gotham's project Testing override checks procedure consistency and exercises representative paths without requiring application startup. Exhaustive automated path exploration is not part of this workflow version.
