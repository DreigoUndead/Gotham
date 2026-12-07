# Reflection

- Read: [operating]/steps.md
- Read: [operating]/changes.md if present.
- Do: Analyze recorded workflow execution results.

- Ask: Did the workflow cause unnecessary work, context consumption or repeated investigations?
    - Yes:
        - Do: Record finding.

- Ask: Did any instruction cause incorrect or unexpected behavior?
    - Yes:
        - Do: Record finding.

- Ask: Did any missing instruction or project information cause difficulties?
    - Yes:
        - Do: Record finding.

- Ask: Did repeated reviews or handoffs fail to provide meaningful value?
    - Yes:
        - Do: Record finding.

- Do: Identify the cause of each finding.

- Ask: Are any findings caused by the workflow?
    - Yes:
        - Do: Identify the affected instructions.
        - Read: [workflow]/Standart.md

- For each finding:
    - Do: Recommend an improvement.

- Do: Write findings and recommendations to [operating]/reflection.md.
- Do: Present the recommendations to the owner.
      Do not apply recommendations without owner approval.
- Execute: [workflow]/Repository/Commit.md
