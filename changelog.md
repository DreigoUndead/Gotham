# Gotham workflow changes

## 1.0.0

First explicitly versioned workflow format. Requires the refactored Gotham console.
Migrate project overrides to instruction-list YAML and use Ask with Set rather than Set with Question.
Use native null values and IsSet. Declare execution-wide variables with Global; outcome handlers remain frame scoped.
Use projectPath and workflowPath; projectPath must be a local directory.
Use only Gotham and project override roots. Environment files supply tool guidance.
Remove manual webChat execution, script execution and Export. Keep Git and runtime commands in Do.
Separate branch creation/removal from workspace creation/removal. Move credential handling into workspace overrides.
Use a project entry YAML, version marker and the existing finalization override.
Preserve approved task documents, review and verification requirements, handoff and reflection.
Move project documentation from .docs/ to .gotham/docs/, preserving task records and updating references. Gotham's own Testing role verifies workflow procedures rather than starting an application.
