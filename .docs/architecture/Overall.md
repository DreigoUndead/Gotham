# Gotham Architecture

Gotham is a repository of reusable AI development procedures.

- AGENTS.md is the agent entry point for the Gotham console.
- workflow/Standart.md defines the authoring standard, not runtime instructions.
- workflow/global.yaml establishes shared outcome handlers and execution availability before the selected entry point.
- workflow/init.yaml defines initialization and task classification.
- workflow/Roles/Order.md describes role order.
- workflow/Roles/ contains executable role entry points.
- workflow/Documents/ contains task and project documentation procedures.
- workflow/Templates/ contains read-only Markdown output templates.
- workflow/Wayne/ contains technical challenge and finding validation.
- workflow/Owner/ contains owner decision procedures.
- workflow/Execution/ contains role and agent transitions and application lifecycle override points.
- workflow/Repository/ contains repository operations, branch-owned worktree lifecycle scripts and step persistence.
- workflow/Analysis/ contains investigation and verification.
- environments/ contains environment-specific procedure overrides.
- workflow/Onboarding.yaml establishes project-specific documentation and instructions.
- .gotham/ contains Gotham's project-specific instructions.
- .docs/ contains Gotham's project documentation and task records.

Task worktrees are local to the repository, under `.gotham/worktrees/<branch>`. They are reused across roles and removed after verified finalization. Local execution uses Bash or Git Bash; remote-only execution uses repository tools. Scripts use the same override precedence as YAML. Application instances have a separate lifecycle.
