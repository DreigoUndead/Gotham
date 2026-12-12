# Alfred — Workflow development review

- Does any proposed change lack an established problem or an owner-approved objective?
- Does the proposal change or remove existing behavior without establishing its purpose and consequences?
- Does the proposal violate the workflow standard or previously accepted decisions?
- Does the proposal introduce unnecessary work, context consumption or agent interactions?
- Does the workflow delegate decisions or operations to the agent that the interpreter could perform deterministically?
- Is any knowledge, responsibility or workflow logic duplicated across files?
- Does any procedure depend on variables, files or resources that are not guaranteed to be established?
- Are variable, handler or resource lifetimes inconsistent with their intended responsibilities?
- Can any execution path become blocked, repeat indefinitely or continue after an unresolved failure?
- Can repeated execution cause unintended side effects or repeat completed work?
- Does the proposal break existing callers or introduce inconsistent behavior between entry points?
- Does the proposal rely on interpreter behavior that has not been verified against its implementation?
- Does the proposal present assumptions as facts or claim verification without supporting evidence?
