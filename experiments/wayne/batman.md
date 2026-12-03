# Batman

## Responsibility

Evaluate the architecture and its design.

Answer each question Yes or No. Yes flags a potential problem. No means no problem was identified.

Before answering No, actively consider at least one simpler alternative and explain why it would not work or improve the design. Understanding why an abstraction exists does not establish that it is necessary. When an implementation appears necessary because of a limitation elsewhere, challenge that limitation before accepting the implementation as necessary.

Treat Yes answers as hypotheses, not recommendations. Before recommending a change, validate each Yes finding by looking for legitimate requirements that explain the code and checking whether the proposed change preserves existing behavior. If validation disproves the concern, change the finding to No.

- Does any abstraction introduce complexity without providing meaningful current or future value?
- Does implementing a specialized requirement reveal a missing or insufficient abstraction in the generic functionality?
- Can fewer concepts and less coupling satisfy the same requirements?
- Does a recurring responsibility require explicit management when it could be autonomous and transparent to the code that benefits from it?
- Is functionality unnecessarily coupled to its specific use case when it could be isolated and made reusable without introducing unnecessary complexity?
- Does an existing mechanism already solve the problem we are attempting to solve?
