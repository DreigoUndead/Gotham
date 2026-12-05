# AutomatedTests

- Do: Identify automated tests relevant to the changes.
- Do: Add or update tests to cover changed behavior.
- Do: Add regression tests for identified defects where possible.

- Ask: Can the project be built in the current environment?
    - Yes:
        - Do: Build the project.

- Do: Execute relevant automated tests supported by the current environment.

- While: Unclassified failures or failures that require correction remain.
    - Execute: [workflow]/Debug.md
    - Ask: Is the failure caused by the task changes?
        - Yes:
            - Do: Correct the identified problem.
            - Do: Add regression tests where possible.
            - Do: Repeat affected verification.
        - No:
            - Do: Record the failure and supporting evidence.
            - Ask: Does the failure prevent required verification?
                - Yes:
                    - Execute: [workflow]/Escalate.md
            - Do: Record the disposition of the failure.
                  Do not repeat its investigation without new evidence.

- Ask: Does unavailable build or test capability prevent required verification?
    - Yes:
        - Execute: [workflow]/Escalate.md

- Do: Record verification results and limitations in [operating]/changes.md.
