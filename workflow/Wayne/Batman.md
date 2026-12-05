# Batman

- Ask: Does any existing or proposed logic, state or abstraction introduce complexity
       that is unnecessary to satisfy established requirements?
    - Yes:
        - Do: Record finding.

- Ask: Does implementing a specialized requirement or adding another implementation
       reveal a missing or insufficient abstraction in shared functionality?
    - Yes:
        - Do: Record finding.

- Ask: Does a recurring responsibility require explicit management when it could
       be autonomous and transparent to the code that benefits from it?
    - Yes:
        - Do: Record finding.

- Ask: Is functionality unnecessarily coupled to its specific use case when it could
       be isolated and made reusable without introducing unnecessary complexity?
    - Yes:
        - Do: Record finding.

- Ask: Does an existing mechanism already solve the problem we are attempting to solve?
    - Yes:
        - Do: Record finding.

- Ask: Does any component contain logic that belongs to another component?
    - Yes:
        - Do: Record finding.

- Ask: Do implementations violate the guarantees of their shared abstraction
       or require special handling by their consumers?
    - Yes:
        - Do: Record finding.

- Ask: Are there findings?
    - Yes:
        - Execute: [workflow]/Wayne/Catwoman.md with the findings.

- Return: Confirmed findings.
