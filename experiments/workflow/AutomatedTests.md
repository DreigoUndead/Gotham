# AutomatedTests

- Identify automated tests relevant to the changes.
- Add or update tests to cover changed behavior.
- Add regression tests for identified defects where possible.

- Can the project be built in the current environment?
    Yes -> Build the project.

- Execute relevant automated tests supported
  by the current environment.

- While build or test failures remain:
    - Execute Debug.md.
    - Correct the identified problems.
    - Add regression tests for corrected defects where possible.
    - Repeat affected verification.

- Record verification results and limitations in [taskDirectory]/changes.md.
