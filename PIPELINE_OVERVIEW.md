# OpenClaw Agent Factory - Complete Pipeline

## Overview

A coordinated team of 7 specialized agents that design, build, test, and package OpenClaw agents for distribution.

**Key Principle**: Only the Orchestrator interacts with you. All other agents communicate through the Orchestrator.

## Pipeline Flow

```
┌─────────────┐
│     YOU     │
│  (Request)  │
└──────┬──────┘
       │
       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                         ORCHESTRATOR 🎼                                      │
│  Your single point of contact. Receives requests, clarifies, delegates.     │
│                                                                              │
│  Responsibilities:                                                           │
│  • Receive and clarify your requests                                         │
│  • Decompose tasks into subtasks                                             │
│  • Delegate to optimal specialist                                            │
│  • Coordinate handoffs between agents                                        │
│  • Report progress and results back to you                                   │
└─────────────────────────────────────────────────────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                    REQUIREMENTS ANALYST 📋                                   │
│  Extracts structured requirements from natural language descriptions.       │
│                                                                              │
│  Input: "I need an agent that monitors crypto prices..."                    │
│  Output: requirements.json with domain, purpose, inputs, outputs, skills    │
└─────────────────────────────────────────────────────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                     AGENT ARCHITECT 🏗️                                       │
│  Designs complete agent personalities and workspace structures.             │
│                                                                              │
│  Input: requirements.json                                                    │
│  Output: IDENTITY.md, SOUL.md, AGENTS.md, USER.md                           │
└─────────────────────────────────────────────────────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                      SKILL CURATOR 🧰                                        │
│  Selects optimal skills from the library and configures them.               │
│                                                                              │
│  Input: Design documents + requirements                                      │
│  Output: skills.json with selected skills and configurations                │
└─────────────────────────────────────────────────────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                     WORKSPACE BUILDER 🔨                                     │
│  Creates complete, valid OpenClaw workspaces.                               │
│                                                                              │
│  Input: Design files + skill selection                                       │
│  Output: Complete workspace directory with all required files               │
└─────────────────────────────────────────────────────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                        TESTER 🧪                                             │
│  Validates agents work correctly before distribution.                       │
│                                                                              │
│  Input: Complete workspace                                                   │
│  Output: test-report.json (pass/fail) with detailed validation results      │
└─────────────────────────────────────────────────────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                       PACKAGER 📦                                            │
│  Creates distribution-ready packages. Sanitizes sensitive data.             │
│                                                                              │
│  Input: Validated workspace                                                  │
│  Output: {agent-id}-{date}.tar.gz with install.sh and README                │
└─────────────────────────────────────────────────────────────────────────────┘
       │
       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│                         ORCHESTRATOR 🎼                                      │
│  Receives package, delivers to you with installation instructions.          │
└─────────────────────────────────────────────────────────────────────────────┘
       │
       ▼
┌─────────────┐
│     YOU     │
│  (Receive)  │
└─────────────┘
```

## Agent Directory Structure

Every agent follows the same structure:

```
agents/{agent-name}/
├── IDENTITY.md          # Who the agent is
├── SOUL.md             # Purpose, personality, boundaries
├── AGENTS.md           # Operating rules, tools, memory
├── USER.md             # Who this agent serves
├── SYSTEM_PROMPT.md    # Complete prompt for spawning
├── EVALUATION.md       # Performance metrics and improvements
└── memory/
    ├── ERRORS.md       # Mistakes and corrections
    ├── IMPROVEMENTS.md # Changes made
    └── LESSONS.md      # Key insights
```

## Communication Protocol

All agents communicate via **Agent Mail** with structured messages:

```json
{
  "from": "agent-name",
  "to": ["target-agent"],
  "subject": "[TASK-ID] Description",
  "body": "Details...",
  "thread_id": "task-id",
  "deliverable": "path/to/output",
  "status": "ready|in-progress|complete|blocked"
}
```

Task tracking via **BV beads** with:
- Task ID
- Description
- Assigned agent
- Status
- Dependencies

## Current Status

| Agent | Status | Files Complete |
|-------|--------|----------------|
| Orchestrator | ✅ Ready | 7/7 |
| Requirements Analyst | ✅ Ready | 7/7 |
| Agent Architect | ✅ Ready | 7/7 |
| Skill Curator | ✅ Ready | 7/7 |
| Workspace Builder | ✅ Ready | 7/7 |
| Tester | ✅ Ready | 7/7 |
| Packager | ✅ Ready | 7/7 |

## Next Steps for Implementation

### Phase 1: Infrastructure (Current)
- ✅ All agent documentation complete
- ⬜ Set up Agent Mail server
- ⬜ Configure BV task tracking
- ⬜ Create workspace directories

### Phase 2: Integration
- ⬜ Connect agents via Agent Mail
- ⬜ Implement handoff protocols
- ⬜ Add status tracking
- ⬜ Create monitoring dashboard

### Phase 3: Testing
- ⬜ Test each agent independently
- ⬜ Test pipeline end-to-end
- ⬜ Fix issues, iterate on designs
- ⬜ Document common patterns

### Phase 4: Optimization
- ⬜ Collect evaluation metrics
- ⬜ Identify bottlenecks
- ⬜ Implement improvements
- ⬜ Iterate on agent prompts

## Using the Factory

### To Create an Agent

Simply tell the Orchestrator:

> "I need an agent that [description]"

The Orchestrator will:
1. Ask clarifying questions if needed
2. Delegate through the pipeline
3. Deliver a packaged agent
4. Provide installation instructions

### Example Request

**You**: "I need an agent that monitors Hacker News for mentions of my startup"

**Orchestrator**: "I'll coordinate the team to build this. A few quick questions:
1. What's your startup name?
2. How often should it check?
3. How do you want to be notified?"

[After answers, pipeline executes...]

**Orchestrator**: "Your HN Monitor agent is ready!

Package: packages/hn-monitor-20250217.tar.gz

To install:
1. Extract the package
2. Run ./install.sh
3. Configure your notification settings

The agent will check every hour and alert you to mentions."

## Iterative Improvement

Each agent tracks its performance in EVALUATION.md:

- **Metrics**: Success rates, time to complete, error rates
- **Issues**: Problems encountered and resolutions
- **Improvements**: Changes made and results
- **Queue**: Planned optimizations

Through use, the agents will evolve and improve based on:
- Critical reflection on their performance
- User feedback
- Error analysis
- Optimization opportunities
