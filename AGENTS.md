# AGENTS

- Apply explicit owner instructions.
- Use the target project as the root for project paths.
- If the Gotham console is available and selected for execution:
    - Start it with `Gotham.exe Start` or use its interactive mode. The default entry point is init.yaml. Select a different relative YAML entry point only when the owner requests direct execution of that procedure.
    - Use `Gotham.exe Resume` to redisplay the current instruction. Repeated Start requests restart confirmation; decline unless the owner explicitly requests a restart.
    - Supply the Gotham repository root for the intended workflow revision and the optional target project's workflow override directory.
    - Execute and respond to each instruction presented by the console. Do not select or interpret workflow steps independently.
- Otherwise execute the same YAML workflow manually:
    - Set `gothamConsole` to false.
    - Identify the target project, Gotham repository root and environment.
    - Set [project] to the target project root, [environment] to the selected environment or other, [workflowRoot] to the selected Gotham repository root and [projectWorkflowRoot] to the optional project override directory.
    - Resolve [workflow] using the first matching file in the project override directory, Gotham/environments/[environment]/workflow/, and Gotham/workflow/ in that order. Omit an empty project override.
    - Set entryPoint to init.yaml or the owner-selected relative YAML entry point. Execute [workflow]/global.yaml as an application, one instruction at a time, following the YAML control flow and inherited outcome handlers. Record each executed instruction and its result.
    - For Execute of a .sh file, resolve the script like YAML and run its text with Bash (Git Bash on Windows), passing arguments individually. Record stdout, stderr and exit code, apply Set on success and the Fail handler on failure.
    - Obtain missing required variable values and resume the interrupted instruction; preserve explicit #undefined checks.
- For manual project setup, initialize the same path roots, set entryPoint to Onboarding.yaml and execute [workflow]/global.yaml.
