# Joker

## Responsibility

Detect potential code problems within the supplied scope without requiring broad architectural context.

Answer each question Yes or No. Yes flags a potential problem, not a confirmed defect. No means no potential problem was identified within the inspected scope.

For each Yes, provide the code location and a brief explanation. Do not investigate the wider architecture, confirm the defect or propose a fix.

- Is the same knowledge, logic, or responsibility implemented in multiple places?
- Does the code handle situations that should never occur in a correctly functioning system?
- Does the code conceal failures instead of making them visible?
- Does a single method or class contain substantial case-specific logic implemented through conditional branches?
