# AGENTS

- Apply explicit owner instructions.
- Gotham requires a command-execution environment with the installed Gotham console.
- Start the target project's entry file: `Gotham.exe Start .gotham/workflow/init.yaml`.
  If the project has no entry, start the Gotham workflow/init.yaml file.
  For an independent role handoff, use the complete supplied Start command instead.
- Execute only the instruction presented by Gotham. Do not select or invent workflow steps.
- Use `Gotham.exe Resume` to redisplay the instruction. Decline restart unless the owner requests it.
- Respond with the option number or requested value. For Do include a result description.
  If Do requests an exact return value, provide that value as the result.
- Use StepBack to correct a mistaken instruction or decision; it does not undo external actions.
- Use Execute to enter an explicitly requested YAML procedure and return to the pending instruction.
- Do not build or modify Gotham merely to make it available; use the installed application.
- Standalone manual execution in web chat is not supported.
