# Standart

## Structure and syntax

- Every YAML file is a list of instructions. Use one responsibility per file.
- Do requests an action and result; defaults to Complete and Fail. Combine adjacent Do instructions unless a meaningful checkpoint or independent verification is required.
- Ask requests a decision or value. With Set it assigns the response using the same assignment function as Set. Options restrict choices; Default supplies a suggested value.
- Set creates or updates a variable. Value is a scalar, sequence or native null. A scalar is a one-element list. A Set without Value declares an unassigned variable.
- Validate names a native validator. Validation errors leave the instruction pending.
- If supports =, !=, Exists(path) and IsSet(variable). IsSet distinguishes missing from assigned null. Integer + and - are supported in Set.
- Execute calls a YAML file. Arguments and Set can transfer inputs and return values.
- Return exits a file, optionally returning a variable. Loop repeats the nearest enclosing instruction. End ends execution.
- Read prints a required file. Print supplies guidance.
- Global is an instruction containing normal Set or Ask definitions and action outcome handlers. Global variables survive frame exit; local variables and handlers remain frame scoped. Local outcome handlers take priority; nearest frame-global handler is the fallback.
- Missing variables request a value. Explicit null and empty are distinct. Failed instructions remain pending until completed. StepBack restores interpreter state, not external side effects.
- Resolve relative file references against the containing YAML. Absolute local paths and HTTP URLs are supported. Arrays are searched from last to first for file paths.

## Project and environment

- Keep project architecture, routines and task records in .gotham/docs/. Preserve existing documentation when migrating from the legacy location.

- Gotham workflow requires command execution and a local projectPath. workflowPath may be local or a GitHub workflow directory URL.
- The workflow variable contains only the default Gotham root and project .gotham/workflow root. The latter has priority. Environment files define tool guidance, not workflow overrides.
- Explicitly execute variable files for required informational prerequisites. Do not implicitly provision task resources when resolving variables.
- The development lifecycle establishes a branch, workspace and operating task directory. The deterministic worktree is .gotham/worktrees/<branch>. Do not switch shared checkouts; preserve uncommitted and unpublished changes.
- Branch operations and workspace operations are separate. Use specified Git commands. Project workspace overrides establish and clean up credentials.
- Local execution is required; do not introduce provider-specific conditions throughout workflows. Use environment guidance for tool selection and delegation.
- Onboarding records the workflow version; migration reads only relevant changelog entries and requires owner approval.
- Project finalization must return the integrated branch without changing the task branch variable before cleanup.

## Content

- Use Simplified Technical English. Give each procedure one responsibility.
- Describe results and constraints. Use exact commands for deterministic or destructive repository operations; never invent force or deletion workarounds.
- Do not require every file to execute outside its intended context. Explicitly establish prerequisites in callers.
- Reuse evidence and current information. Ask only necessary questions. Combine analytical operations supporting one decision.
- Read known required files; use Do for optional or dynamically discovered files. Do not load entire large graphs or changelogs.
- Record meaningful owner decisions and changes in task documentation. Commit at meaningful checkpoints, including escalation. Preserve existing execution records. Do not invent missing evidence.
- Use scoped task escalation after task documentation is established; do not apply task escalation during onboarding or cleanup after task resources are removed.
- Preserve owner approval, independent review and required verification. Before proposing workflow changes, challenge unnecessary complexity and regressions.
- Store output templates in Markdown. Keep control flow in YAML. Do not introduce manual webChat execution, automatic shell scripts or Export.
