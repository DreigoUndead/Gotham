# Gotham

A reusable development workflow for AI coding agents and their owners.

## Use Gotham

Add a reference to [Gotham's agent instructions](AGENTS.md)
in the target project's AGENTS.md.

Start the [Gotham console](https://github.com/DreigoUndead/Mezhs/blob/gotham-console/src/Mezhs.Console.Gotham/README.md) with:

    Gotham.exe Start

Provide the physical Gotham repository root or the raw HTTP(S) content root for the intended workflow branch, the project workflow override directory and the environment. The console loads `[workflow]/init.yaml`.

Execute the instruction presented by the console. Use `Gotham.exe Response "1"` for numbered options, `Gotham.exe Response "value"` for free-text values and `Gotham.exe Response "1" "Result description."` for Do outcomes.

Onboarding establishes project documentation, project instructions and finalization. Onboarding requires owner approval.

## Workflow

1. Plan
2. Design
3. PlanReview — owner approval
4. Development
5. Testing
6. CodeReview — owner approval
7. Finalize
8. Reflection

See [Role order](workflow/Roles/Order.md) for role order and
[Initialization](workflow/init.yaml) for execution instructions.

## Repository structure

| Location | Responsibility |
| --- | --- |
| workflow/Standart.md | Authoring and review standard for workflow procedures |
| workflow/Onboarding.yaml | Project setup |
| workflow/Roles/ | Role entry points and role order |
| workflow/Documents/ | Task document maintenance |
| workflow/Templates/ | Markdown output templates |
| workflow/Wayne/ | Technical challenge and finding validation |
| workflow/Owner/ | Owner decisions |
| workflow/Execution/ | Role and agent transitions |
| workflow/Repository/ | Repository operations and step persistence |
| workflow/Analysis/ | Investigation and verification |
| environments/ | Environment-specific procedure overrides |
| .gotham/ | Gotham's own project instructions |
| .docs/ | Gotham's own documentation |

Project procedure overrides take precedence over environment overrides,
which take precedence over default Gotham procedures. The console resolves
`[workflow]` references against these three roots.

`[project]` and `[operating]` refer to the target project and task directory.
Project-specific executable overrides must use YAML paths corresponding to the
default procedure paths. Project-specific finalization is
`[project]/.gotham/finalize.yaml`; it returns the operating branch for Reflection.

Markdown documents are read-only guidance or templates. They are not executable procedures.
The Markdown workflow remains available on main until this migration is approved.

Gotham defines the workflow. The Gotham console executes it.
