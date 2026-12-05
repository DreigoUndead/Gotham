# Approval

- Do: Present the results of the current role to the owner.
- Execute: [workflow]/Owner/GrillMe.md with approval as the required owner decision.

- Ask: Does the owner approve the results?
    - No:
        - Execute: [workflow]/Owner/GrillMe.md with any unresolved feedback.
        - Do: Apply the owner's feedback.
        - Execute: [workflow]/Documents/Changes.md
        - Execute: [workflow]/Repository/Commit.md
        - Execute: [workflow]/Execution/Handoff.md with the current role as the assigned role.

- Do: Print "I'm Batman!"
