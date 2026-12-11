# Gotham workflow changes

## 1.2.0

### Modified workflow files

- workflow/Execution/WorkspaceCreate.yaml
  Create a MEŽS group for a new task during Plan and move the current
  agent chat into it. Derive the project name from projectPath.
- workflow/Execution/Handoff.yaml
  Create independent MEŽS agent chats in the current agent's group.
  Supply the Agent API endpoints at handoff.
- workflow/environments/mezhs.yaml
  Limit environment guidance to internal Git reads and writes.

### Modified documentation

- .gotham/version.md, version.md
  Record the migrated workflow version.

### Migration requirements

- Review project overrides of WorkspaceCreate.yaml and Handoff.yaml.
  Preserve the shared workspace creation and handoff behavior.
- For existing MEŽS tasks without a group, assign the current chat to
  the task group before an independent handoff.
- No interpreter or MEŽS API changes are required.

## 1.1.0

### Interpreter

- Support Read with Set, trimming surrounding whitespace.
- Reuse established variables; no new startup arguments.

### Modified workflow files

- workflow/Repository/Commit.yaml
  Remove steps.md recording.
- workflow/Documents/Changes.yaml
  Replace specification and design when agreed changes require it.
- workflow/Roles/Testing.yaml
  Simplify live testing and verification routing.
- workflow/variables/environment.yaml
  Load environment guidance even when environment is already set.
- workflow/Onboarding.yaml
  Compare workflow versions automatically and use the changelog file list.
- workflow/Roles/Assigned.yaml
  Reuse established task name, branch and step.
- workflow/main.yaml
  Reuse an established role.
- workflow/Execution/Handoff.yaml
  Include the physical project directory. Remove Git remote discovery.
- workflow/environments/mezhs.yaml
  Provide explicit agent creation and verification commands.
- workflow/Analysis/AutomatedTests.yaml
  Simplify verification routing. Execute only tests related to the current
  task or previous change.
- workflow/Roles/Reflection.yaml
  Remove dependency on steps.md.
- workflow/Repository/BranchCreate.yaml
  Include checkout protection in the Do instruction.

### Modified documentation

- workflow/Standart.md
  Separate workflow authoring rules from development-specific rules.
  Document Read with Set.
- .gotham/project.md
  Require a complete workflow file list in each changelog version entry.
- .gotham/version.md, version.md
  Record the migrated workflow version.

### Removed files

- workflow/Templates/Commit.md

### Migration requirements

- Use a Gotham interpreter supporting Read with Set.
- Review project overrides of modified and removed workflow files.
- Remove steps.md recording requirements from project instructions
  and overrides.
- Preserve historical task records.
- Preserve step numbering and agent naming.
- Verify affected overrides against the current interpreter.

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
