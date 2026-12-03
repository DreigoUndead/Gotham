# Joker

## Responsibility

Detect suspicious code patterns without requiring broad architectural context.

- Is the same knowledge, logic, or responsibility implemented in multiple places?
- Does the code handle situations that should never occur in a correctly functioning system?
- Does the code conceal failures instead of making them visible?
- Does a single method or class accumulate case-specific logic through an increasing number of conditional branches?
