# Specification

## Responsibility

Define the format, storage and decision history of task records.

## Task plan format

Keep the record proportional to the task. If preserving the plan adds value, write a plan.
Otherwise, use a brief task description with the proposed change,
affected locations, steps and verification.

```markdown
# [Task title]

ID: [task-id]
Workspace or branch: [task location]

## What

[Scope, constraints and exclusions.]

## Why

[Problem being solved and intended outcome.]

## Acceptance criteria

- [ ] [Observable result]

## How

[Code-level design and rationale, or link to design.md.
Link research.md when substantial research is worth preserving.]

## Steps

1. **[Role]** — [Objective, expected deliverable and value]
   - Dependencies: [If any]
   - Agent: [Current or fresh; reason for boundary]
   - Done when: [Observable completion condition]

[Justification for meaningful omissions. Identify both owner
confirmation points, before Development and before Finalization.]

## Verification

[Selected checks, including live testing where applicable, and why.]

## Changes

[Changes and new decisions made after the initial plan.]
```

Use [Research & Design](../roles/research-design.md) for the code-level proposal.
Before finalization, keep task artifacts in `.docs/specifications/planned/<id>/`.
Keep the design in the plan or a linked `design.md`. Preserve substantial
research in a linked `research.md` when useful.
At archival, move the task folder to `.docs/specifications/implemented/<id>/`.
Preserve the plan and linked artifacts. Keep the active design consistent
with accepted decisions. Document consequential deviations.
Record owner confirmations and the approved plan, design or implementation
revision.

Store a preserved Reflection report as `reflection.md` in the archived task
folder. If no task folder exists, create `.docs/specifications/implemented/<id>/`.
Follow the applicable repository strategy for publication authority.

## Updating the specification

Keep the main sections consistent with the current accepted
requirements, approach and implementation.

Record each meaningful addition or change in the `Changes` section,
including changes to scope, approach, role steps, verification,
accepted limitations or decisions.

Ordinary wording and formatting corrections do not need entries.

Use a concise entry:

```markdown
### [Date] — [Change title]

**Change:** [What changed]
**Reason:** [Why it changed]
**Authority:** [Who decided or approved it, with reference]
**Trade-off:** [Accepted consequence, if any]
**Supersedes:** [Earlier decision, if any]
```

Omit fields that do not apply.

## Warnings

Record unrelated findings discovered during the assigned task in Changes.
Use this format:

```markdown
### [Date] — Warning: [Title]

**Observation:** [What you found and where]
**Impact:** [Known impact or uncertainty]
```

Record facts and uncertainties. A warning does not authorize further work.
See [Workflow](../workflow.md#escalation-and-judgment) for task scope and
[Reflection](../roles/reflection.md) for reporting.

## Decision continuity

- Keep the active requirements in the main sections of the plan.
- Preserve the rationale for superseded decisions in `Changes`.
- Distinguish proposed changes from accepted decisions.
- Follow [Workflow](../workflow.md#escalation-and-judgment) when you reconsider
  an accepted decision. Record what changed.

The plan is the source of truth for its task.
Do not duplicate its decisions in multiple documents.
Do not record ordinary implementation work in the Changes section.
