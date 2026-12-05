# Gotham Architecture

Gotham is a repository of reusable AI development procedures.

- AGENTS.md is the entry point.
- workflow/Standart.md defines the authoring standard, not runtime instructions.
- workflow/init.md defines execution and procedure resolution.
- workflow/Roles/Order.md defines role order.
- workflow/Roles/ contains role entry points.
- workflow/Documents/ contains task document procedures.
- workflow/Wayne/ contains technical challenge and finding validation.
- workflow/Owner/ contains owner decision procedures.
- workflow/Execution/ contains role and agent transitions.
- workflow/Repository/ contains repository operations and step persistence.
- workflow/Analysis/ contains investigation and verification procedures.
- environments/ contains environment-specific procedure overrides.
- workflow/Onboarding.md establishes project-specific documentation and instructions.

Projects own their .gotham/ instructions and .docs/ task artifacts.
Logical `[workflow]` references resolve against the project, environment and
Gotham workflow roots, in that order. `[project]` and `[operating]` refer to
the target project and task directory.
