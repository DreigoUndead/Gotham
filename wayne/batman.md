# Batman

- Does any existing or proposed logic, state or abstraction
  introduce complexity that is unnecessary to satisfy
  established requirements?
    Yes -> Record finding.

- Does implementing a specialized requirement or adding
  another implementation reveal a missing or insufficient
  abstraction in shared functionality?
    Yes -> Record finding.

- Does a recurring responsibility require explicit
  management when it could be autonomous and transparent
  to the code that benefits from it?
    Yes -> Record finding.

- Is functionality unnecessarily coupled to its specific
  use case when it could be isolated and made reusable
  without introducing unnecessary complexity?
    Yes -> Record finding.

- Does an existing mechanism already solve the problem
  we are attempting to solve?
    Yes -> Record finding.

- Does any component contain logic that belongs to
  another component?
    Yes -> Record finding.

- Do implementations violate the guarantees of their
  shared abstraction or require special handling
  by their consumers?
    Yes -> Record finding.

- Are there findings?
    Yes -> Execute catwoman.md with the findings.

- Return confirmed findings.
