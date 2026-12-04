# CodeReview

- Review implemented changes against the specification
  and approved design.

- Execute ../wayne/batman.md.
- Execute ../wayne/joker.md.

- For each confirmed finding:
    - Does the finding invalidate a previous correction?
        Yes -> Execute Escalate.md.
        No -> Correct the identified problem.

- Were code changes made?
    Yes -> Execute AutomatedTests.md.

- Were any corrections made or decisions accepted?
    Yes -> Execute Changes.md.

- Do the corrections change observable behavior
  for which previous verification is no longer sufficient
  and automated tests cannot establish correctness?
    Yes:
        - Identify the specific scenarios requiring live verification.
        - Execute Commit.md.
        - Execute Handoff.md with Testing as the assigned role.

- Do the corrections require further independent review?
    Yes:
        - Execute Commit.md.
        - Execute Handoff.md with CodeReview as the assigned role.

- Execute Approval.md.
- Execute RoleSwitch.md.
