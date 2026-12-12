# Batman — Architecture review

Evaluate the resulting architecture within the current review scope.

- Does the resulting architecture contain logic, state or abstractions that are unnecessary to satisfy established requirements?
- Does the resulting architecture lack a necessary shared abstraction?
- Does a recurring responsibility require explicit management when it could be autonomous and transparent to the code that benefits from it?
- Is functionality unnecessarily coupled to its specific use case when it could be isolated and made reusable without introducing unnecessary complexity?
- Does an existing mechanism already solve the problem we are attempting to solve?
- Does any component contain logic that belongs to another component?
- Do implementations violate the guarantees of their shared abstraction or require special handling by their consumers?
