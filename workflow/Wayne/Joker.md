# Joker

- Do: Inspect method bodies within the supplied scope.

- Ask: Is the same knowledge, logic or responsibility implemented in multiple places?
    - Yes:
        - Do: Record finding.

- Ask: Does the code handle situations that should never occur in a correctly functioning system?
    - Yes:
        - Do: Record finding.

- Ask: Does the code conceal failures instead of making them visible?
    - Yes:
        - Do: Record finding.

- Ask: Does a single method or class contain substantial case-specific logic
       implemented through conditional branches?
    - Yes:
        - Do: Record finding.
