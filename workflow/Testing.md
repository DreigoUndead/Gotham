# Testing

- Ask: Are you familiar with the task's changes.md?
    - No:
        - Read: changes.md in the task directory.

- Ask: Is live application testing applicable to this project?
    - No:
        - Execute: Escalate.md

- Ask: Is live application testing applicable after any escalation?
    - Yes:
        - Do: Identify scenarios covering the acceptance criteria and affected existing functionality.
        - Do: Start the application in the test environment.
        - Do: Execute the scenarios using the running application.

        - Ask: Are there problems?
            - Yes:
                - Execute: Debug.md
                - Do: Correct the identified problems.
                - Execute: AutomatedTests.md

        - Ask: Do the corrections require further live verification?
            - Yes:
                - Execute: Changes.md
                - Execute: Handoff.md with Testing as the assigned role.
    - No:
        - Do: Do not proceed without explicit owner approval to omit live application testing.

- Execute: Changes.md
- Execute: RoleSwitch.md
