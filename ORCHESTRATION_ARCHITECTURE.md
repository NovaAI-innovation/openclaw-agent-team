# Multi-Agent Coordination Architecture

How the agent factory's specialized agents coordinate to design, build, and package other agents.

## Agent Teams

### Design Team
| Agent | Role |
|-------|------|
| **Requirements Analyst** | Extracts needs from input, defines scope and constraints |
| **Agent Architect** | Designs SOUL.md, IDENTITY.md, personality, boundaries |
| **Skill Curator** | Selects optimal skills from available library |

### Implementation Team
| Agent | Role |
|-------|------|
| **Workspace Builder** | Creates file structure (SOUL.md, AGENTS.md, USER.md, etc.) |
| **Code Generator** | Writes custom scripts and tools as needed |
| **Package Assembler** | Combines components into distribution package |

### Quality Team
| Agent | Role |
|-------|------|
| **Agent Tester** | Validates agent behavior against requirements |
| **Performance Optimizer** | Refines for efficiency and correctness |

### Deployment Team
| Agent | Role |
|-------|------|
| **Documentation Writer** | Creates README, usage guides, examples |
| **GitHub Publisher** | Pushes to repo, creates releases |

## Workflow

```
┌─────────────────────────────────────────────────────────────────┐
│                         INPUT                                   │
│         (Domain need, user request, or market gap)              │
└────────────────────────────┬────────────────────────────────────┘
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                     REQUIREMENTS ANALYST                        │
│              Defines what needs to be built                     │
└────────────────────────────┬────────────────────────────────────┘
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  AGENT ARCHITECT ←→ SKILL CURATOR                               │
│  Design personality    Select tools                             │
└────────────────────────────┬────────────────────────────────────┘
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  WORKSPACE BUILDER ←→ CODE GENERATOR                            │
│  Create structure      Custom implementations                   │
└────────────────────────────┬────────────────────────────────────┘
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  PACKAGE ASSEMBLER                                              │
│  Bundle into distribution format                                │
└────────────────────────────┬────────────────────────────────────┘
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  AGENT TESTER ←→ PERFORMANCE OPTIMIZER                          │
│  Validate behavior     Refine and improve                       │
└────────────────────────────┬────────────────────────────────────┘
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│  DOCUMENTATION WRITER ←→ GITHUB PUBLISHER                       │
│  Create guides         Release package                          │
└────────────────────────────┬────────────────────────────────────┘
                             ▼
┌─────────────────────────────────────────────────────────────────┐
│                        OUTPUT                                   │
│              Packaged agent ready for distribution              │
└─────────────────────────────────────────────────────────────────┘
```

## Coordination Mechanisms

### Agent Mail
- Agents register on startup
- File reservations prevent conflicts
- Progress updates via messages
- Thread-based conversations per task

### BV Task Management
```bash
# Check next task
bv --robot-next

# Get parallel execution plan
bv --robot-plan

# View bottlenecks
bv --robot-insights
```

### State Tracking
- Beads represent tasks with dependencies
- Status: `pending` → `in-progress` → `complete` → `verified`
- Agents claim beads via file reservations

## Human Intervention Points

| Stage | Human Role |
|-------|------------|
| Input | Define requirements or approve automated detection |
| Design Review | Approve agent personality and capabilities |
| Final QA | Spot-check before release |
| Release | Approve GitHub publication |

## Scaling

**Current**: Semi-automated with human checkpoints
**Target**: Fully automated pipeline with human override

## Error Handling

- **Transient failures**: Retry with backoff
- **Quality failures**: Return to design phase
- **Conflicts**: Agent Mail mediation

---

*Part of the OpenClaw Agent Factory*
