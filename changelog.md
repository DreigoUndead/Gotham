# Gotham workflow changes

## 2.1.0

### Workflow changes

- Onboarding finds existing documentation and asks the owner to supply missing sources.
- The owner explicitly approves each document move or copy.
- Onboarding and migration record the workflow version after required checks pass.
- Documentation updates load the shared template only when a project document needs an update.

### Added or modified files

- .gotham/version.md
- changelog.md
- version.md
- workflow/Documents/Update.yaml
- workflow/Onboarding.yaml
- workflow/Templates/Document.md

### Migration requirements

- Review project overrides of onboarding and documentation updates.
- Keep project-specific checks and use the shared document template.
- Obtain owner approval before moving or copying project documentation.

## 2.0.0

### Interpreter requirements

- Execution-wide global outcome handlers, local outcome precedence and recursion protection.
- Startup variables, variadic quoted arguments, `Do` with `Set`, `Set From: Globals` and unchanged-document suppression.
- Restart active executions when migrating; old frames retain their original instructions.

### Workflow changes

- Direct role entry, shared role setup, task name as task branch and independently resolved operating location.
- Direct handoff arguments, explicit commit destinations, role-owned transitions and finalization.
- Batched Wayne review criteria, explicit verification results and owner escalation safeguards.
- Agents manage task-owned runtime resources; standalone research needs no remote branch.

### Added or modified files

- .gotham/finalize.yaml
- .gotham/version.md
- .gotham/workflow/Roles/Testing.yaml
- version.md
- workflow/Analysis/AutomatedTests.yaml
- workflow/Analysis/CorrectImplementation.yaml
- workflow/Analysis/Debug.yaml
- workflow/Analysis/Sanity.yaml
- workflow/Analysis/Scope.yaml
- workflow/Documents/Changes.yaml
- workflow/Documents/Update.yaml
- workflow/Execution/Handoff.yaml
- workflow/Execution/RoleSwitch.yaml
- workflow/Execution/WorkspaceCreate.yaml
- workflow/Execution/WorkspaceRemove.yaml
- workflow/Owner/Approval.yaml
- workflow/Owner/Escalate.yaml
- workflow/Owner/GrillMe.yaml
- workflow/Repository/BranchCreate.yaml
- workflow/Repository/BranchRemove.yaml
- workflow/Repository/Commit.yaml
- workflow/Roles/CodeReview.yaml
- workflow/Roles/Design.yaml
- workflow/Roles/Development.yaml
- workflow/Roles/Finalize.yaml
- workflow/Roles/Plan.yaml
- workflow/Roles/PlanReview.yaml
- workflow/Roles/Reflection.yaml
- workflow/Roles/Research.yaml
- workflow/Roles/SetupRole.yaml
- workflow/Roles/Testing.yaml
- workflow/Standart.md
- workflow/Wayne/Alfred.md
- workflow/Wayne/Batman.md
- workflow/Wayne/Catwoman.yaml
- workflow/Wayne/Joker.md
- workflow/Wayne/Robin.md
- workflow/environments/codex.md
- workflow/environments/mezhs.md
- workflow/environments/mezhs/CreateGroup.yaml
- workflow/init.yaml
- workflow/main.yaml
- workflow/variables/environment.yaml
- workflow/variables/operating.yaml
- workflow/variables/projectPath.yaml
- workflow/variables/role.yaml
- workflow/variables/step.yaml
- workflow/variables/taskName.yaml
- workflow/variables/workflow.yaml
- workflow/variables/workflowPath.yaml
- README.md
- AGENTS.md
- .gotham/docs/architecture/Overall.md
- changelog.md

### Removed files

- workflow/Execution/Run.yaml
- workflow/Execution/Cleanup.yaml
- workflow/Roles/Assigned.yaml
- workflow/Roles/Run.yaml
- workflow/Wayne/Joker.yaml
- workflow/Wayne/Batman.yaml
- workflow/Wayne/Robin.yaml
- workflow/Wayne/Alfred.yaml
- workflow/environments/mezhs.yaml
- workflow/environments/codex.yaml

### Migration requirements

- Upgrade Gotham Console before using this workflow version. Restart existing workflow sessions to load the new procedures.
- Update project overrides, including direct-role setup, branch references, commit arguments and finalization.
- Preserve project-specific runtime isolation instructions and scripts when removing Run/Cleanup overrides.
- Remove or locally handle remaining Unknown outcomes. Do not transfer sensitive globals in handoffs.
- Check Windows symbolic-link removal before removing the MEŽS workspace cleanup override.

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
