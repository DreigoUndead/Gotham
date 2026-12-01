# Documentation

## Responsibility

Define project documentation structure, discovery and maintenance.
Use these paths relative to the consuming project. Projects can
explicitly override them.

## Structure

| Location | Responsibility |
| --- | --- |
| `AGENTS.md` | Project instruction entry point and Gotham reference. |
| `.agents/` | Project-specific agent rules, overrides and procedures. |
| `.docs/index.md` | Documentation index. Explain when to read each document. |
| `.docs/architecture.md` | System architecture, boundaries, ownership and design constraints. |
| `.docs/reference/` | Technical reference for implemented functionality, mechanisms, usage and troubleshooting. |
| `.docs/specifications/planned/` | Active task records and proposed changes. |
| `.docs/specifications/implemented/` | Historical task records and decisions. |

Create files and directories when they provide value. Do not create empty
documentation merely to satisfy the structure.
See [Specification](specification.md) for task records.
README and changelog conventions are project-specific or defined by
the applicable repository strategy.

## Maintenance

Identify documentation affected by the assigned change.
Maintain that documentation with the implementation and approved
requirements. Check consistency during applicable verification.
Update the index when you add, remove or move documentation.

Create technical references when they save meaningful future work.
Describe component responsibilities, behavior, constraints, relevant
source locations and troubleshooting when useful.
Do not document every method or duplicate information readily available
in code. Keep one authoritative location for each fact or rule.

Source code describes actual implemented behavior. Architecture and
approved specifications describe intended design and requirements.
Technical references explain implemented behavior.
Do not assume that a disagreement proves either source correct.

For unrelated discrepancies, obsolete documents or defects, follow
the [Workflow scope rules](../workflow.md#escalation-and-judgment).
Do not silently expand the assigned task.
