# Guidelines

## General

- Write project documentation for AI agents, except README.md.
- Use Simplified Technical English principles (ASD-STE100).
- Preserve knowledge that reduces repeated investigation.
- Use descriptive headings and PascalCase filenames.
- Keep one authoritative location for each subject.

## README.md

Location: [projectPath]/README.md

Purpose:
Present the project to human readers.

Content:
- General project description.
- Main capabilities.
- Installation and usage.

Format:
Readable and visually appealing Markdown.

Update when the general project description,
capabilities or usage change.

## Overall.md

Location: [projectPath]/.gotham/docs/architecture/Overall.md

Purpose:
Provide a short technical map of the project.
Help agents identify areas relevant to their tasks.

Content:
- Project purpose.
- Main architectural components.
- Main functional areas.

Format:
Use one-line descriptions of each component and functional area.

Do not include detailed behavior or implementation.
Update when the general project structure changes.

## Architecture documents

Location: [projectPath]/.gotham/docs/architecture/

Purpose:
Help agents understand specific technical subjects
and evaluate the impact of changes.

Content:
- Responsibilities and relationships.
- Logical behavior and dependencies.
- Architectural decisions and their reasons.
- Guarantees, constraints and limitations.

Format:
Use descriptive headings.
Use code fragments, tables and diagrams when they
explain behavior more efficiently than text.

Update when documented behavior, decisions,
relationships or guarantees change.

## Routine documents

Location: [projectPath]/.gotham/docs/routine/

Purpose:
Preserve established methods for recurring operations.

Content:
- Purpose and applicability.
- Prerequisites.
- Established methods and commands.
- Verification of results.
- Known risks and recovery methods.

Format:
Use ordinary technical documentation.
Include commands and examples where useful.

Routines supplement the workflow.
They are not executable workflow procedures.

## Organization

- Extend existing documents before creating new ones.
- Split documents when their size or scope makes selective
  reading inefficient.
- Consolidate overlapping documents.
- Remove obsolete documents.
- Update affected references.
- Use descriptive filenames for document discovery.
- Do not maintain a separate documentation index.
