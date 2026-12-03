# Testing

- Are you familiar with the contents of [taskDirectory]/changes.md?
    No -> Read [taskDirectory]/changes.md.

- Is live application testing applicable to this project?
    No -> Execute Escalate.md.

- Is live application testing applicable after any escalation?
    Yes:
        - Identify scenarios covering the acceptance criteria
          and affected existing functionality.
        - Start the application in the test environment.
        - Execute the scenarios using the running application.

        - Are there problems?
            Yes:
                - Execute Debug.md.
                - Correct the identified problems.
                - Execute AutomatedTests.md.

        - Do the corrections require further live verification?
            Yes:
                - Execute Changes.md.
                - Execute Handoff.md with Testing as the assigned role.
    No:
        - Do not proceed without explicit owner approval
          to omit live application testing.

- Execute Changes.md.
- Execute RoleSwitch.md.
