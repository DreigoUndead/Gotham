# Gotham

A reusable development workflow for AI coding agents and their owners.

Gotham defines how to plan, design, implement, validate and finalize
repository changes. It separates generic engineering rules from the
project's requirements and the agent's execution environment.

## Use Gotham in a project

Add a reference to [Gotham's agent instructions](https://github.com/DreigoUndead/Gotham/blob/main/AGENTS.md)
in your project's root `AGENTS.md`. Identify the project's own instructions
and documentation. Keep project-specific rules and explicit overrides
under `.agents/`.

For example:

```markdown
# Agent Reference

Follow [Gotham](https://github.com/DreigoUndead/Gotham/blob/main/AGENTS.md).

For project architecture and technical reference, see [.docs](.docs/).
For project-specific instructions, see [.agents](.agents/).
```

Adapt the example to the files your project actually has. Gotham is an
instruction repository, not a package or execution runtime.

## Development workflow

```mermaid
flowchart TD
    P[Plan] --> R[Research & Design]
    R --> V[Plan Review]
    V --> A{Owner confirmation}
    A --> D[Development]
    D --> C[Code Review]
    C --> T[Testing]
    T --> B{Owner confirmation}
    B --> F[Finalize]
    F --> W[Workflow Reflection]
```

The plan selects and justifies the steps, verification and agent boundaries.
Combine or omit separate steps when justified, but satisfy their underlying
responsibilities. Recursive validation can require a fresh agent. Neither
approval gate implies approval of the other.

The workflow applies to repository changes, including documentation and
configuration. General questions do not activate the development workflow.

## Repository guide

| Location | Responsibility |
| --- | --- |
| [AGENTS.md](AGENTS.md) | Entry points, precedence and instruction maintenance |
| [workflow.md](workflow.md) | Step order, approval, validation, recursion and scope |
| [wayne/](wayne/) | Batman: technical judgment; Robin: execution efficiency |
| [roles/](roles/) | Procedures for individual workflow activities |
| [conventions/](conventions/) | Documentation, specifications, repository strategy and handoffs |
| [environments/](environments/) | Execution profiles for WebChat, MEŽS and Codex |
| [skills/](skills/) | Focused engineering procedures |
| [.agents/](.agents/) and [.docs/](.docs/) | Gotham's own project instructions and documentation |

## Project and environment overrides

The project owns its architecture, technical references and task records.
Gotham provides a default [documentation structure](conventions/documentation.md)
and [repository strategy](conventions/repository.md). Projects can explicitly
override rules, paths, branch targets and release procedures.

Select the environment profile based on explicit runtime identification
or available evidence. The target project does not determine the environment.

Instruction precedence: explicit owner instructions, project instructions,
environment instructions, Gotham core. See [AGENTS.md](AGENTS.md) for details.

## Development of Gotham

Gotham follows its own workflow. Changes to the workflow use the currently
accepted rules, not the proposed replacement. See the [architecture](.docs/architecture.md)
and [bootstrap decisions](.docs/specifications/implemented/gotham-bootstrap/plan.md).

Gotham originated from the [MEŽS](https://github.com/DreigoUndead/Mezhs)
development workflow. See [sources and conventions](SOURCES.md).
