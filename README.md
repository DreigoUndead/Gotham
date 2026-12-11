# Gotham

Reusable development workflow for AI coding agents and owners. Requires the Gotham console,
local command execution and a local project directory. Standalone web chat is not supported.

Start the project's entry file:

    Gotham.exe Start .gotham/workflow/init.yaml

Or run Gotham without arguments and enter a YAML file. For a project without an entry,
start Gotham's workflow/init.yaml. Use Resume, Response, StepBack and Execute as needed.

The two workflow roots are Gotham's workflow directory and the project's .gotham/workflow directory.
Project files override matching Gotham files. Environment YAML files provide tool guidance, not override trees.
See [version](version.md), [changelog](changelog.md), [standard](workflow/Standart.md) and [role order](workflow/Roles/Order.md).

Plan creates a branch and deterministic isolated worktree. Assigned roles establish the existing task
and reuse or create its worktree. Finalize integrates and removes task resources; Reflection uses an
isolated checkout of the integrated branch. Never switch or overwrite a shared checkout.
Project overrides own credential setup, runtime isolation and release requirements.
Project documentation and task records live under `.gotham/docs/`.

Gotham defines the workflow. The console interprets YAML.
