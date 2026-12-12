# Standart

## Structure and syntax

- Every YAML file is a list of instructions.
- Do requests an action and result; defaults to Complete and Fail. With Set it assigns the exact result only on Complete.
- Ask requests a decision or value. With Set it assigns the response using the same assignment function as Set. Options restrict choices; Default supplies a suggested value.
- Set creates or updates a variable. Value is a scalar, sequence or native null. A scalar is a one-element list. A Set without Value declares an unassigned variable. Set with From: Globals, Format: Arguments and optional Exclude serializes assigned globals as quoted startup arguments. Exclude derived and sensitive values.
- Validate names a native validator. Validation errors leave the instruction pending.
- If supports =, !=, Exists(path) and IsSet(variable). IsSet distinguishes missing from assigned null. Integer + and - are supported in Set.
- Execute calls a YAML file. Arguments and Set can transfer inputs and return values.
- Return exits a file, optionally returning a variable.
- Loop repeats the nearest enclosing instruction.
- End ends execution.
- Read prints a required file. With Set it assigns the file content to a variable instead of printing it. Surrounding whitespace is trimmed. Ordinary Read suppresses unchanged file contents in the same execution; Read with Set always assigns.
- Print supplies guidance.
- Global is an instruction containing normal Set or Ask definitions and action outcome handlers. Global variables and outcome handlers survive frame exit. Redeclaring a global handler replaces the same action/outcome key. Inline outcome handlers take priority. Relative paths in a global handler resolve against its declaring file. Local variables remain frame scoped.
- Start accepts quoted name=value arguments; repeated names form lists, a bare name represents null, and name[] represents an empty list. Validate imported values when global definitions are registered.
- Keep sensitive values out of global workflow variables; use authorized project credential sources.
- Missing variables request a value. Explicit null and empty are distinct.
- Failed instructions remain pending until completed.
- StepBack restores interpreter state, not external side effects.
- Resolve relative file references against the containing YAML. Absolute local paths and HTTP URLs are supported. Arrays are searched from last to first for file paths.

## Workflow design

- Use Simplified Technical English.
- Give each procedure one responsibility.
- Keep control flow in YAML and document templates in Markdown.
- Use only supported instructions and syntax.
- Use conditions for decisions that affect workflow routing.
- Delegate decisions within an assigned responsibility to the agent.
- Combine adjacent Do instructions unless a meaningful checkpoint or independent verification is required.
- Provide exact commands as text for deterministic operations.
- Ask only necessary questions.
- Reuse established variables and available evidence.
- Explicitly establish prerequisites in callers.
- Do not require every file to execute outside its intended context.
- Read known required files. Use Do for optional or dynamically discovered files.
- Keep supplied context relevant to the current responsibility.
- Handle failures explicitly.
- Do not repeat completed external side effects.
- Do not introduce unnecessary complexity.

- Use project-specific execution and isolation routines; agents manage their task-owned runtime resources.
- Commit explicitly to the intended branch before a role transition. RoleSwitch does not commit.
- Treat taskName as the task branch name; integratedBranch is the separate integration destination.
- A returned incomplete investigation or verification result requires explicit handling by the caller.
