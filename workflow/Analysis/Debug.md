# Debug

- Ask: Has a previous investigation of this problem failed to establish its cause?
    - Yes:
        - Ask: Is there new evidence or an untested hypothesis that can materially advance the investigation?
            - No:
                - Execute: [workflow]/Owner/Escalate.md

- Do: Identify expected and observed behavior.
- Do: Reproduce the problem using available tests or runtime execution.
- Do: Trace the affected data and control flow.
- Do: Identify and verify the root cause.

- Ask: Is the cause established?
    - No:
        - Execute: [workflow]/Owner/Escalate.md

- Do: Identify other occurrences of the same root cause.
