# Development Workflow

## Responsibility

Define activity order, transitions, execution authority, approval,
recursion and escalation. Role instructions define activity procedures.

## Starting work

Apply the development entry instructions in [AGENTS.md](AGENTS.md).
For a new development request, start with [Plan](roles/plan.md).
For a handoff, read the assigned role instructions, task plan or
description, design and relevant decisions.

## Steps

Follow the steps in the task plan in the order below.
Combine or omit separate steps when justified.
Satisfy their underlying responsibilities.
Honor previously agreed task-specific validation requirements.

| Step | Type | Purpose |
| --- | --- | --- |
| [Plan](roles/plan.md) | Initial | Establish scope and select the workflow. |
| [Research & Design](roles/research-design.md) | Initial | Resolve unknowns and propose a justified code-level design. |
| [Plan Review](roles/plan-review.md) | Recursive | Validate and correct the plan and design. |
| **Owner confirmation** | Gate | Authorize Development. |
| [Development](roles/development.md) | Initial | Implement the approved design. |
| [Code Review](roles/code-review.md) | Recursive | Validate and correct the implementation. |
| [Testing](roles/testing.md) | Recursive | Verify behavior and correct failures. |
| **Owner confirmation** | Gate | Authorize Finalization. |
| [Finalize](roles/finalize.md) | Final | Complete the approved task according to the repository strategy. |
| [Workflow Reflection](roles/reflection.md) | Final | Evaluate execution efficiency after successful Finalization. |

Initial steps produce a deliverable. Recursive steps validate and
correct a deliverable. Repeat recursive steps according to the rules
below. Final steps complete the task.

## Execution

Only one agent or chat may actively work on a task at a time.
Follow planned agent boundaries. A role name alone does not require
a fresh agent.

Before advancing:

- Complete the current step's deliverable.
- Record the relevant revision, actions, results, limitations and decisions.
- Preserve the candidate and make relevant artifacts available before a
  fresh handoff or owner confirmation. Follow the repository strategy.

Use [Next Role Prompt](conventions/next-role-prompt.md) for fresh handoffs.
If an obstacle or unresolved decision prevents progress, report it.
Follow [Specification](conventions/specification.md) for task records.
Follow [Documentation](conventions/documentation.md) for documentation maintenance.

## Confirmation gates

The agent completing the last selected activity before each gate
presents the candidate to the owner. Stop for explicit confirmation.
Neither gate requires a separate agent.

- Before Development: present the plan and justified code-level design.
  Follow [Research & Design](roles/research-design.md) for the design deliverable.
  You may prepare planning artifacts and run research experiments before
  approval. Do not start production implementation before approval.
- Before Finalization: present the completed implementation for approval.
  Identify the candidate revision or equivalent artifact, delivered behavior,
  code changes and consequential design deviations. Include actual validation
  outcomes, evidence, limitations, remaining risks and disposition of every
  acceptance criterion. Include proposed release notes and version changes
  when applicable.

Approval of one gate does not authorize the other.
If a consequential change affects an approved candidate, obtain renewed
confirmation. If owner feedback materially invalidates a completed
validation, reassess which validation needs repeating. Follow the
escalation rules.

## Recursive steps

Validate, correct and verify. Form your own judgment before comparing
it with accepted decisions and trade-offs. Identify the problem,
impact and supporting evidence for each finding.

Investigate causes and related occurrences. Correct related defects
together. Do not expand the task into speculative work.

On repetition, independently verify the previous iteration's
corrections and check for regressions. Then complete the normal scope.

Record findings, corrections and verification. Report two separate
judgments and explain each:

- Validation: PASS / FAIL / BLOCKED.
- Recursion required: YES / NO.

PASS: Validation is complete and no blocking findings remain.
FAIL: Unresolved validation failures remain.
BLOCKED: An obstacle or owner decision prevents completion.

Evaluate acceptance criteria relevant to the current step.
Record unmet and unverified criteria.
Never report PASS for required verification that you did not perform.

Require recursion only when a fresh agent can meaningfully validate a
corrected candidate. Apply these conditions:

- **Plan Review:** Substantial changes to the proposed logical design,
  or substantial changes to requirements, verification or workflow that
  invalidate the prior assessment.
- **Code Review:** Require recursion when a correction meets one or
  more of these conditions:
  - Substantially changes the implemented logical design.
  - Substantially changes behavior or guarantees.
  - Introduces meaningful security or regression risks.
  - Invalidates significant previous verification.
  - Requires independent judgment that the current verification cannot provide.
- **Testing:** Meaningful remaining risk of incorrect behavior or
  regressions from the corrections. Consider verification evidence.
  Do not require recursion when the risk is negligible.

See [Research & Design](roles/research-design.md#design) for logical design.
Ordinary helpers, parameters and clarifications do not themselves trigger
recursion. Do not use line count or number of findings to determine whether a change is substantial.

If recursion is required, hand off the corrected candidate to a fresh
agent for the same step. Do this even if validation passed.
Advance only with PASS and no further recursion.
Do not use recursion to transfer unresolved blockers.
If progress stalls, reassess the approach. Consult the owner when necessary.

## Escalation and judgment

If new evidence changes task complexity, risk or uncertainty, reconsider
the design and revise the remaining steps as needed. Follow
[Planning](roles/plan.md#update-steps) to reassess agent boundaries and verification.
If repeated fixes originate from the same design, reassess it before another fix.
Reassess the design before introducing disproportionate complexity.

Obtain owner approval for consequential deviations from the approved
logical design, requirements or guarantees. Obtain approval before
changing agreed workflow obligations. This includes changes
during review and testing. Choose ordinary implementation details
at your discretion. Do not return to an earlier step without owner approval.

Respect informed owner decisions, including accepted technical debt.
Do not reopen decisions without materially new evidence.
Stay within the assigned task scope. Record unrelated findings as warnings
according to [Specification](conventions/specification.md).
Do not investigate or correct them beyond what the assigned task requires.
Do not create unsolicited follow-up tasks.

Exercise judgment about instructions and guidelines that add no value.
Record omissions or deviations and their reasons for Reflection.
Do not use this discretion to bypass owner approval, agreed requirements
or authority restrictions. Explicit owner instructions take precedence.

## Repository authority

Before repository changes, follow the applicable repository strategy.
Use [Repository](conventions/repository.md) by default. Apply explicit
project overrides according to [AGENTS.md](AGENTS.md).
The strategy defines workspace, branch, integration, release and
publication procedures.
