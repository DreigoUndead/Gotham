# Gotham Architecture

Gotham provides reusable instructions for AI-assisted development.
It is an instruction repository, not an execution runtime.

- [AGENTS.md](../AGENTS.md) is the entry point and owns instruction precedence.
- [Workflow](../workflow.md) owns activity order, gates, recursion and scope.
- `wayne/` contains technical and execution judgment principles.
- `roles/` contains activity-specific procedures.
- `conventions/` contains cross-cutting procedures and record formats.
- `environments/` adapts execution to the actual agent runtime.
- `skills/` contains focused technical procedures.
- Consuming projects own their documentation and project-specific rules.

A consuming project's AGENTS.md references Gotham and identifies local
instructions. Gotham has no dependency on consuming project repositories.
