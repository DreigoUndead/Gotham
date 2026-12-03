# CodeReview

- Are you familiar with the contents of [taskDirectory]/changes.md?
    No -> Read [taskDirectory]/changes.md.
- Take previous decisions, corrections and accepted
  risks into account when evaluating findings.

- Review implemented changes against the specification
  and approved design.

- Execute ../wayne/batman.md.
- Execute ../wayne/joker.md.
- Address confirmed findings.

- Were code changes made?
    Yes -> Execute AutomatedTests.md.

- Do the corrections change observable behavior
  for which previous verification is no longer sufficient
  and automated tests cannot establish correctness?
    Yes:
        - Identify the specific scenarios requiring live verification.
        - Execute Changes.md.
        - Execute Handoff.md with Testing as the assigned role.

- Do the corrections require further independent review?
    Yes:
        - Execute Changes.md.
        - Execute Handoff.md with CodeReview as the assigned role.

- Execute Approval.md.
- Execute Changes.md.
- Execute RoleSwitch.md.
