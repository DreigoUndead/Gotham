# Gotham

A reusable development workflow for AI coding agents and their owners.

## Use Gotham

Add a reference to [Gotham's agent instructions](https://github.com/DreigoUndead/Gotham/blob/main/AGENTS.md)
in the target project's AGENTS.md.

Execute [Onboarding.md](Onboarding.md) to establish project documentation,
project instructions and finalization. Onboarding requires owner approval.

## Workflow

1. Plan
2. Design
3. PlanReview — owner approval
4. Development
5. Testing
6. CodeReview — owner approval
7. Finalize
8. Reflection

See [Workflow](workflow/Workflow.md) for the role order and
[Initialization](workflow/init.md) for execution instructions.

## Repository structure

| Location | Responsibility |
| --- | --- |
| Standart.md | Authoring and review standard for workflow procedures |
| workflow/ | Workflow roles and procedures |
| wayne/ | Technical challenge and finding validation |
| environments/ | Environment-specific procedure overrides |
| Onboarding.md | Project setup |
| .gotham/ | Gotham's own project instructions |
| .docs/ | Gotham's own documentation |

Project procedure overrides take precedence over environment overrides,
which take precedence over default Gotham procedures. Preserve the path
relative to the Gotham repository root.

The previous workflow is preserved on the
[backup/workflow-v1](https://github.com/DreigoUndead/Gotham/tree/backup/workflow-v1)
branch. Existing projects must adapt their documentation and project
instructions to the new structure before using the complete workflow.

Gotham is an instruction repository, not an execution runtime.
