# Gotham Architecture

Gotham is a repository of reusable AI development procedures.

- AGENTS.md is the entry point.
- Standart.md defines the authoring standard, not runtime instructions.
- workflow/init.md defines execution and procedure resolution.
- workflow/Workflow.md defines role order.
- workflow/ contains individual roles and shared procedures.
- wayne/ contains technical challenge and finding validation.
- environments/ contains environment-specific procedure overrides.
- Onboarding.md establishes project-specific documentation and instructions.

Projects own their .gotham/ instructions and .docs/ task artifacts.
Logical `[workflow]` references resolve against the project, environment and
Gotham workflow roots, in that order. `[project]` and `[operating]` refer to
the target project and task directory.
