# Standart

## Structure

- Use one YAML procedure per file.
- Match the procedure filename to its responsibility.
- Write each instruction as a separate sequence item.
- Indent result branches under their instruction.
- Use blank lines to separate logical groups.
- Place output templates in separate Markdown files.
- Use Simplified Technical English principles (ASD-STE100).

## Syntax

Use the same YAML procedure format in the Gotham console and in manual execution.

### Actions

- Do requests an action and a result description.
- Ask requests a decision. Specify meaningful Options and use outcome names as branch keys.
- Set assigns a Value or requests a value with Question and optional Options. A scalar Value can use integer + or - with spaces around the operator (for example, "[step] + 1").
- If compares a variable with a literal using = or !=, or checks a local file or directory using Exists(path). Exists does not inspect remote repository or Git branch state.
- Loop repeats the nearest enclosing instruction.
- Read loads a document.
- Print supplies context without requiring a response. Use Print for tool-selection guidance and other instructions that do not require a separate execution result.
- Execute calls a YAML procedure or runs a Bash (.sh) script, with optional scalar or sequence Arguments and a Set return target. Scripts are resolved like YAML, run from their text through standard input with separate arguments, and report stdout, stderr and exit code. Set captures stdout on success. A script failure produces Fail.
- Return leaves the current procedure and can return a named variable.
- End terminates the entire execution.
- Export writes the application's unexported execution results to a local Markdown file. Heading and Details supply optional metadata. Use it only when gothamConsole is true.

Example:

```yaml
- Ask: "Are there findings?"
  Options: ["Yes", "No", "Unknown"]
  Yes:
    - Do: "Correct confirmed findings."
    - Loop
- Execute: "[workflow]/Analysis/AutomatedTests.yaml"
- Return
```

Use Do for obtaining owner decisions. Use Read for known required files.
Use Do for optional or dynamically discovered files.
Use Ask and Loop for repeated work.

The global.yaml procedure defines inherited Global outcome handlers and executes the selected entryPoint.
Local result branches override inherited handlers.

### Paths and variables

- [workflow] resolves the project, environment and default workflow roots in order.
- [project] is the target project repository root.
- [workspace] is the operating branch checkout root when local execution is available; otherwise it is the project root.
- [gothamConsole] is true when the application executes the workflow and false during manual execution. Use If to skip work already performed by the application; do not ask for this value.
- [operating] is the current or archived task documentation directory under [workspace]; it is undefined when there is no task directory.
- Global.Variables declares shared variables. Assignments update the outermost declaring procedure's frame and remain visible to callers and descendants. Undeclared variables retain local scope.
- executionAvailable indicates whether local execution is available. Workspace.yaml establishes it once.
- A task branch owns its worktree at .gotham/worktrees/<branch>. The branch lifecycle creates and removes it. Pull and push the operating branch explicitly; do not switch a shared checkout.

Use bracketed references for substitution. An explicit comparison with #undefined checks whether a value is missing. For other required references, obtain the missing value, retain it for the execution, and resume the interrupted instruction. Variables are local to the procedure and visible to descendant procedures. Arguments belong to the called procedure.
Use Arguments and Return with Set to transfer values between procedures.

Record each executed instruction and its result in change tasks. The shared
Commit procedure exports unrecorded application results to [operating]/steps.md
or requests manual recording using the Commit template. Commit the file with
pending changes. Preserve existing records across roles and handoffs.

## Content

- Give each procedure one responsibility.
- Do not create a separate procedure for a single instruction
  unless it provides an override point or is reused.
- Keep instructions concise and unambiguous.
- Use existing procedures instead of duplicating logic.
- Use executable scripts for deterministic operations
  instead of repeating their implementation in instructions.
- Reuse previously collected information, including current contents of documents already read. Read again if the contents changed or are unavailable.
- Separate independent decisions. Combine analytical operations that contribute to one decision. Request intermediate results only when they control execution or are independently required.
- Avoid unnecessary research and verification.
- Define questions using meaningful and observable criteria.
- Specify an Unknown outcome only when uncertainty is a valid result and requires different processing.
- Do not request separate recording of information already contained in workflow execution results.
- When a separate record is required, specify its destination and purpose.
- Ensure loops have achievable termination conditions.
- Describe required behavior rather than implementation details.
- Refer to established entities by meaningful names.
- Use variables only for information required by later instructions or procedure calls.
- Keep project-specific instructions in project overrides.
- Keep environment-specific instructions in environment overrides.
- Keep tool selection in Workspace.yaml.
- Use [workflow]/Documents/Changes.yaml to record meaningful changes and decisions.
- Use existing escalation and approval procedures.
- Do not duplicate global execution rules.
- Do not introduce unnecessary abstractions or defensive instructions.
- Before presenting proposed workflow changes to the owner,
  execute [workflow]/Wayne/Alfred.yaml and correct confirmed
  findings that do not require an owner decision.

## Templates

- Store templates as Markdown in workflow/Templates/.
- Use bracketed placeholders for substitution by the agent.
- Read templates before the instruction that requires them.
- Do not interpret templates as executable procedures.

## Compatibility

- Use only actions supported by the Gotham console. Keep manual alternatives for application-only operations.
- Keep procedure control flow in YAML, not in agent instructions.
- Preserve deterministic interpretation of procedure structure.
- Keep project and environment overrides compatible with the procedure paths and argument contracts.
