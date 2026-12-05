# Testing

- Ask: Are you familiar with [operating]/changes.md?
    - No:
        - Read: [operating]/changes.md

- Ask: Is live application testing applicable to this project?
    - No:
        - Execute: [workflow]/Escalate.md

- Ask: Is live application testing applicable after any escalation?
    - Yes:
        - Do: Identify scenarios covering the acceptance criteria and affected existing functionality.
        - Do: Start the application in the test environment.
        - Do: Execute the scenarios using the running application.

        - Ask: Are there problems?
            - Yes:
                - Execute: [workflow]/Debug.md
                - Do: Correct the identified problems.
                - Execute: [workflow]/AutomatedTests.md

        - Ask: Do the corrections require further live verification?
            - Yes:
                - Execute: [workflow]/Changes.md
                - Execute: [workflow]/Handoff.md with Testing as the assigned role.
    - No:
        - Do: Require explicit owner approval before omitting live application testing.

- Execute: [workflow]/Changes.md
- Execute: [workflow]/RoleSwitch.md
