---
name: codebase-documenter
description: Automated documentation generation for codebases. Analyze project structure, extract inline documentation, generate API docs, and maintain README files with minimal manual effort.
metadata:
  version: 1.0.0
  author: openclaw-agent-team
---

# Codebase Documenter

Automated documentation generation and maintenance for software projects.

## Purpose

- Analyze project structure and generate overview docs
- Extract inline documentation (JSDoc, docstrings, etc.)
- Generate API documentation
- Maintain README files
- Create architecture diagrams (text-based)
- Track documentation coverage

## Supported Languages

- JavaScript/TypeScript (JSDoc, TSDoc)
- Python (docstrings)
- Go (godoc)
- Rust (rustdoc)
- Markdown-based projects

## Data Model

Stored in `docs/[project-name]/`:

```
docs/
  [project-name]/
    README.md              # Auto-generated project overview
    API.md                 # API documentation
    ARCHITECTURE.md        # System architecture
    CHANGELOG.md           # Version history
    coverage.json          # Documentation coverage stats
    diagrams/              # ASCII/text diagrams
      architecture.txt
      data-flow.txt
```

## Documentation Workflow

### 1. Analyze Project
```
Analyze project at [path]:
- Detect project type and structure
- Identify main entry points
- Map dependencies
- Find existing documentation
```

### 2. Generate Structure Overview
```
Generate README for [project]:
- Project description from package.json/pyproject.toml
- Installation instructions
- Usage examples
- Directory structure
```

### 3. Extract Inline Docs
```
Extract documentation from [files]:
- Parse JSDoc/docstrings
- Build API reference
- Link to source files
```

### 4. Generate API Docs
```
Generate API.md for [project]:
- Function signatures
- Parameter descriptions
- Return values
- Usage examples
```

### 5. Create Architecture Doc
```
Generate ARCHITECTURE.md:
- Component diagram
- Data flow
- Key modules and responsibilities
```

### 6. Check Coverage
```
Check documentation coverage for [project]:
- % of functions with docs
- % of modules with README
- Missing documentation list
```

## Documentation Standards

### README Template
```markdown
# Project Name

Brief description.

## Installation

```bash
npm install project-name
```

## Usage

```javascript
import { thing } from 'project-name';
```

## API Reference

See [API.md](./API.md)

## Architecture

See [ARCHITECTURE.md](./ARCHITECTURE.md)

## Contributing

See [CONTRIBUTING.md](./CONTRIBUTING.md)
```

### API Documentation Format
```markdown
## Function Name

Brief description.

### Signature
```typescript
function name(param: Type): ReturnType
```

### Parameters
- `param` (Type): Description

### Returns
- (ReturnType): Description

### Example
```javascript
// Code example
```

### Source
[link to source file]
```

## Commands

```
Document project [path] — Full documentation pass
Update README [project] — Regenerate README
Update API docs [project] — Regenerate API.md
Check coverage [project] — Report doc coverage
Generate architecture [project] — Create ARCHITECTURE.md
Validate docs [project] — Check for broken links/outdated content
```

## Auto-Update Triggers

Documentation should be regenerated when:
- New functions are added (detected via git diff)
- README is older than 7 days
- Package version changes
- Explicit request via command

## Integration

- **Git hooks:** Auto-update on commit (optional)
- **Heartbeat:** Weekly doc coverage checks
- **Cron:** Monthly full documentation pass

## File Reference

- `references/readme-template.md` — README structure
- `references/api-template.md` — API doc format
- `references/architecture-template.md` — Architecture doc format
- `references/coverage-report-template.md` — Coverage report format
