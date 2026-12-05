# Gotham

A reusable development workflow for AI coding agents and their owners.

## Use Gotham

Add a reference to [Gotham's agent instructions](https://github.com/DreigoUndead/Gotham/blob/main/AGENTS.md)
in the target project's AGENTS.md.

After initialization, execute `[workflow]/Onboarding.md` to establish project documentation,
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

See [Role order](workflow/Roles/Order.md) for the role order and
[Initialization](workflow/init.md) for execution instructions.

## Repository structure

| Location | Responsibility |
| --- | --- |
| workflow/Standart.md | Authoring and review standard for workflow procedures |
| workflow/Onboarding.md | Project setup |
| workflow/Roles/ | Role entry points and role order |
| workflow/Documents/ | Task document maintenance |
| workflow/Wayne/ | Technical challenge and finding validation |
| workflow/Owner/ | Owner decisions |
| workflow/Execution/ | Role and agent transitions |
| workflow/Repository/ | Repository operations and step persistence |
| workflow/Analysis/ | Investigation and verification |
| environments/ | Environment-specific procedure overrides |
| .gotham/ | Gotham's own project instructions |
| .docs/ | Gotham's own documentation |

Project procedure overrides take precedence over environment overrides,
which take precedence over default Gotham procedures. Resolve `[workflow]`
references against the three workflow roots defined in initialization.
The `[project]` and `[operating]` roots refer to the target project and task directory.

The previous workflow is preserved on the
[backup/workflow-v1](https://github.com/DreigoUndead/Gotham/tree/backup/workflow-v1)
branch. Existing projects must adapt their documentation and project
instructions to the new structure before using the complete workflow.

Gotham is an instruction repository, not an execution runtime.
