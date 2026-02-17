# Skill Organization

This document describes how skills are organized within the OpenClaw Agent Team repository.

## Organization Principle

Skills are **distributed by agent responsibility** rather than centralized. Each agent has its own `skills/` subdirectory containing only the skills relevant to its role.

## Directory Structure

```
openclaw-agent-team/
├── agents/
│   ├── agent-architect/skills/       # Agent design skills
│   ├── workspace-builder/skills/     # Workspace building skills
│   ├── skill-curator/skills/         # Skill vetting and selection
│   ├── orchestrator/skills/          # Coordination and management
│   ├── requirements-analyst/skills/  # Research and analysis
│   ├── tester/skills/                # Testing and validation
│   └── packager/skills/              # Packaging and deployment
├── company-agents/
│   ├── strategic-planner/skills/     # Business strategy
│   ├── research-lead/skills/         # Research coordination
│   ├── product-manager/skills/       # Product management
│   └── marketing-director/skills/    # Marketing and growth
└── skills/                           # Legacy: shared skill library (deprecated)
```

## Skill-to-Agent Mapping

### Core Pipeline Agents

| Agent | Skills | Purpose |
|-------|--------|---------|
| **Agent Architect** | agent-builder, subagent-spawn-command-builder, guardian-angel | Design agent personalities and structures |
| **Workspace Builder** | codebase-documenter, superdesign, guardian-angel | Create complete OpenClaw workspaces |
| **Skill Curator** | skill-scanner, skill-vetter, self-improving-agent, guardian-angel | Select and configure optimal skills |
| **Orchestrator** | agent-autonomy-kit, project-manager, cron-mastery, agentmail, agent-swarm-workflow, guardian-angel | Coordinate agent workflows and tasks |
| **Requirements Analyst** | research-coordinator, reddit-scraper, business-administration | Gather and structure requirements |
| **Tester** | agent-evaluation | Validate agent behavior |
| **Packager** | codebase-documenter | Package agents for deployment |

### Company Agents

| Agent | Skills | Purpose |
|-------|--------|---------|
| **Strategic Planner** | business-plan, business-administration, research-coordinator | Long-term strategy and planning |
| **Research Lead** | research-coordinator, reddit-scraper, business-development | Research and market analysis |
| **Product Manager** | project-manager, business-development, research-coordinator | Product strategy and roadmap |
| **Marketing Director** | business-development, reddit-scraper, research-coordinator | Marketing and growth |

## Shared Skills

Some skills are shared across multiple agents:

- **guardian-angel** — Present in all pipeline agents for ethics/safety
- **research-coordinator** — Used by analysts, researchers, and strategists
- **business-development** — Used by market-facing agents
- **codebase-documenter** — Used by builders and packagers

## Adding New Skills

When adding a new skill:

1. **Create** the skill in the main workspace: `/data/.openclaw/workspace/skills/[skill-name]/`
2. **Map** it to relevant agents in `SKILL_MAPPING.md`
3. **Copy** it to each agent's `skills/` subdirectory
4. **Update** this document

## Security Note

All skills are vetted before installation:
- VirusTotal Code Insight scan
- Manual code review
- Red flag pattern detection

See `skill-vetter/SKILL.md` for vetting protocols.

## See Also

- `SKILL_MAPPING.md` — Detailed skill-to-agent assignments
- `agents/[agent-name]/SOUL.md` — Agent-specific responsibilities
- `agents/[agent-name]/skills/[skill-name]/SKILL.md` — Individual skill documentation
