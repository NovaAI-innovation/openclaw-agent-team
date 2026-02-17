# OpenClaw Agent Factory

A multi-agent system for designing, implementing, and packaging OpenClaw agents for distribution.

## Overview

This repository contains a coordinated team of AI agents that work together to:
- **Design** agent personas and capabilities
- **Implement** complete OpenClaw workspaces (SOUL.md, AGENTS.md, skills, etc.)
- **Package** agents for distribution via GitHub and ClawHub
- **Test and validate** agent quality before release

The system is built on OpenClaw's workspace architecture and follows the agent-swarm workflow patterns.

## Architecture

### Agent Teams

| Team | Agents | Purpose |
|------|--------|---------|
| **Design** | Requirements Analyst, Agent Architect, Skill Curator | Define what to build |
| **Implementation** | Workspace Builder, Code Generator, Package Assembler | Build the agent |
| **Quality** | Agent Tester, Performance Optimizer | Validate and refine |
| **Deployment** | Documentation Writer, GitHub Publisher | Prepare for distribution |

### Workflow

```
Input (domain/need) → Design → Implementation → Testing → Packaging → Output (ready agent)
```

Agents communicate via Agent Mail and coordinate through the BV task system.

## Key Components

- **[AGENT_DESIGN_SYSTEM.md](./AGENT_DESIGN_SYSTEM.md)** — Technical patterns for agent creation
- **[ORCHESTRATION_ARCHITECTURE.md](./ORCHESTRATION_ARCHITECTURE.md)** — How agents coordinate
- **[agent-transfer-system.md](./agent-transfer-system.md)** — Packaging and portability
- **[package-agent.sh](./package-agent.sh)** — Automated packaging script

## Skills Included

The `skills/` directory contains reusable components:

| Skill | Purpose |
|-------|---------|
| `agent-builder` | Generate complete agent workspaces |
| `agent-autonomy-kit` | Enable proactive agent behavior |
| `skill-creator` | Create new skills for agents |
| `cron-mastery` | Schedule agent tasks |
| `self-improving-agent` | Capture and learn from errors |
| `guardian-angel` | Ethical decision-making framework |
| `cron-mastery` | Scheduling and timing systems |

## Usage

### Manual Agent Creation

```bash
# Use the agent-builder skill to create a new agent
cd /path/to/workspace
# Follow agent-builder SKILL.md instructions
```

### Automated Packaging

```bash
# Package an agent for distribution
./package-agent.sh /path/to/agent-workspace
```

### Running the Full System

See [IMPLEMENTATION_ROADMAP.md](./IMPLEMENTATION_ROADMAP.md) for setup instructions.

## Status

- [x] Core agent design patterns
- [x] Packaging system
- [x] Initial skill library
- [ ] Full autonomous orchestration (in progress)
- [ ] Quality assurance automation

## Dependencies

- OpenClaw workspace architecture
- Agent Mail for coordination
- BV for task management
- NTM for session management (optional)

---

*Built on OpenClaw* — Portable AI agent workspaces
