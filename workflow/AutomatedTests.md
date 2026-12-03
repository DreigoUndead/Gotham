# AutomatedTests

- Identify automated tests relevant to the changes.
- Add or update tests to cover changed behavior.
- Add regression tests for identified defects where possible.

- Can the project be built in the current environment?
    Yes -> Build the project.

- Execute relevant automated tests supported
  by the current environment.

- While unclassified failures or failures that require correction remain:
    - Execute Debug.md.
    - Is the failure caused by the task changes?
        Yes:
            - Correct the identified problem.
            - Add regression tests where possible.
            - Repeat affected verification.
        No:
            - Record the failure and supporting evidence.
            - Does the failure prevent required verification?
                Yes -> Execute Escalate.md.
            - Record the disposition of the failure.
              Do not repeat its investigation without new evidence.

- Does unavailable build or test capability prevent required verification?
    Yes -> Execute Escalate.md.

- Record verification results and limitations in [taskDirectory]/changes.md.
