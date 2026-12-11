# Workflow review corrections

## What
Apply owner-approved static review findings G01–G10 to the procedure-based Gotham workflow.

## Why
Make execution, escalation, verification and persistence more consistent without adding an orchestration layer.

## Where
Default workflow procedures, Wayne findings procedures, onboarding and the MEŽS handoff override.

## Requirements
- G01: Reuse GrillMe for escalation, resolve ambiguous answers, apply decisions before persistence.
- G02: Repeat live testing only with specific justification; escalate unproductive handoff cycles.
- G03: Distinguish task-caused failures from unrelated or environmental failures. Escalate blocked required verification.
- G04: Protect the complete approved design.
- G05: Prepare onboarding changes before approval.
- G06: Preserve mandatory live application testing in the default procedure. Escalate when not applicable; identify project overrides during onboarding.
- G07: Return procedure results and confirmed findings.
- G08: Terminate the entire execution on the end-execution instruction.
- G09: Obtain explicit approval through GrillMe.
- G10: Delegate specification and design persistence to Changes.

## Risks
Natural-language instructions remain subject to agent interpretation. Environment overrides replace default procedures and must preserve relevant safeguards.

## Acceptance criteria
All ten accepted findings are represented in the procedures. References resolve and combined control flow is consistent. Main remains unchanged until owner finalization approval.
