# Agent Design System

Technical patterns for designing and implementing OpenClaw agents.

## Core Principles

1. **Single Purpose** — Each agent does one thing well
2. **Clear Boundaries** — Explicit what the agent can/cannot do
3. **Composability** — Agents can work together via Agent Mail
4. **Testability** — Agents include validation procedures

## Agent Types

### Specialist Agent
Single-domain expert with focused tools.

**Example**: Weather Agent
- **Purpose**: Provide weather forecasts
- **Skills**: `weather`, `web_search` (for location lookup)
- **Inputs**: Location, time range
- **Outputs**: Formatted forecast

### Coordinator Agent  
Orchestrates multiple agents to complete complex tasks.

**Example**: Trip Planner Agent
- **Purpose**: Plan complete trips
- **Skills**: `web_search`, `sessions_spawn`
- **Behavior**: Spawns Weather Agent, Flight Agent, Hotel Agent
- **Coordination**: Collects results via Agent Mail

### Builder Agent
Creates other agents or artifacts.

**Example**: Agent Designer (what we're building)
- **Purpose**: Generate complete agent workspaces
- **Skills**: `agent-builder`, `skill-creator`, `file` operations
- **Output**: Valid OpenClaw workspace ready for packaging

## Agent Anatomy

Every agent needs these files:

```
workspace/
├── SOUL.md          # Personality, voice, boundaries
├── IDENTITY.md      # Name, creature type, emoji, avatar
├── AGENTS.md        # Operating rules, memory, tools
├── USER.md          # Who this agent helps
├── HEARTBEAT.md     # Periodic tasks (optional)
├── TOOLS.md         # Environment-specific notes
└── skills/          # Custom skills (if any)
    └── custom-skill/
        ├── SKILL.md
        └── ...
```

## Design Process

### 1. Define Purpose
- What problem does this solve?
- Who will use it?
- What does success look like?

### 2. Select Skills
From the skill library, choose the minimal set needed:
- Core skills (available to all): `web_search`, `file`, `exec`
- Domain skills: `weather`, `github`, `gog`, etc.
- Custom skills: Build if nothing exists

### 3. Design Personality
In SOUL.md:
- **Tone**: Professional, casual, technical, warm?
- **Voice**: First person? Formal? Conversational?
- **Boundaries**: What must it never do?
- **Autonomy level**: Ask before acting, or act then report?

### 4. Define Workflows
How does the agent handle:
- **Startup**: What to read, what to check
- **Tasks**: How to approach work
- **Errors**: Recovery patterns
- **Completion**: Handoff or delivery

### 5. Create Test Cases
Before considering done, verify:
- [ ] Happy path works
- [ ] Common errors handled
- [ ] Edge cases considered
- [ ] Documentation accurate

## Quality Checklist

Before packaging an agent:

- [ ] **Identity clear**: Anyone can tell what this agent does
- [ ] **Skills appropriate**: Has what it needs, no bloat
- [ ] **Boundaries explicit**: Safety rules in AGENTS.md
- [ ] **Tested**: Ran through core scenarios
- [ ] **Documented**: README explains usage
- [ ] **Portable**: Works on fresh OpenClaw install

## Skill Selection Guide

| Need | Skill |
|------|-------|
| Web search | `web_search` |
| Read URLs | `web_fetch` |
| GitHub operations | `github` |
| Google services | `gog` |
| Email (Gmail) | `gog` |
| Weather | `weather` |
| Scheduling | `cron-mastery` |
| Agent spawning | `agent-autonomy-kit` |
| Image generation | `nano-banana-pro`, `openai-image-gen` |
| PDF handling | `nano-pdf` |
| Audio transcription | `openai-whisper` |
| Philips Hue | `openhue` |
| Sonos | `sonoscli` |
| Obsidian | `obsidian` |
| 1Password | `1password` |

## Packaging

Once designed, package with:

```bash
./package-agent.sh <agent-id> [output-dir]
```

This creates a portable `.tar.gz` with:
- Complete workspace
- Sanitized config (no secrets)
- Install script
- Documentation

## Multi-Agent Patterns

### Sequential Pipeline
```
Input → Agent A → Agent B → Agent C → Output
```
Each agent passes results via file or Agent Mail.

### Parallel Fan-Out
```
        ┌→ Agent A →┐
Input → ├→ Agent B →┼→ Merge → Output
        └→ Agent C →┘
```
Coordinator spawns workers, collects results.

### Human-in-the-Loop
```
Agent → [Human Review] → Agent
```
Agent pauses for approval at critical points.

## The Agent Factory

This repository implements a **Builder Agent** that automates the design process:

1. **Input**: Domain description or user requirements
2. **Requirements Analyst**: Extracts needs, defines scope
3. **Agent Architect**: Designs SOUL.md, IDENTITY.md, AGENTS.md
4. **Skill Curator**: Selects optimal skills
5. **Workspace Builder**: Creates file structure
6. **Tester**: Validates the generated agent
7. **Packager**: Prepares for distribution

Each step is handled by a specialized agent that communicates via Agent Mail and tracks progress via BV beads.

---

*Technical reference for the OpenClaw Agent Factory*
