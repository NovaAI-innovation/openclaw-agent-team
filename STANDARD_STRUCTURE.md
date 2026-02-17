# Standard Agent Structure

All agents in the factory follow this file structure:

```
agents/{agent-name}/
├── IDENTITY.md          # Who the agent is
├── SOUL.md             # Purpose, personality, boundaries
├── AGENTS.md           # Operating rules, tools, memory
├── USER.md             # Who this agent serves
├── SYSTEM_PROMPT.md    # Complete prompt for the agent
├── EVALUATION.md       # Performance metrics and improvement tracking
└── memory/             # Agent-specific learnings
    ├── ERRORS.md       # Mistakes made and corrections
    ├── IMPROVEMENTS.md # Iterative enhancements made
    └── LESSONS.md      # Key insights and patterns
```

## File Purposes

### IDENTITY.md
Minimal identity card:
```markdown
- **Name**: {name}
- **Creature**: {what kind of being}
- **Vibe**: {personality summary}
- **Emoji**: {single emoji}
- **Avatar**: {path or URL}
```

### SOUL.md
Core purpose document covering:
- **Purpose**: What this agent does (1-2 sentences)
- **Responsibilities**: Specific tasks I own
- **Inputs**: What I receive from other agents
- **Outputs**: What I produce for other agents
- **Boundaries**: What I don't do
- **Handoffs**: Who I receive from, who I send to

### AGENTS.md
Operating manual covering:
- **Every Session**: Startup checklist
- **My Job**: Core responsibilities
- **Process**: Step-by-step workflow
- **Tools**: What tools I use and when
- **Safety**: Guardrails and prohibitions
- **Memory**: What I should remember
- **Evaluation**: How I'm measured

### SYSTEM_PROMPT.md
The complete prompt used when spawning this agent. Includes:
- Role definition
- Process steps
- Output formats
- Examples
- Error handling

### EVALUATION.md
Continuous improvement tracking:
- **Metrics**: How success is measured
- **Current Performance**: Latest scores
- **Issues Found**: Problems discovered
- **Improvements Made**: Changes implemented
- **Next Optimization**: What to improve next

## Agent Communication Protocol

All agents communicate via Agent Mail:

### Message Format
```json
{
  "from": "agent-name",
  "to": ["target-agent"],
  "subject": "[TASK-ID] Brief description",
  "body": "Details...",
  "thread_id": "task-id",
  "deliverable": "path/to/output",
  "status": "ready|in-progress|complete|blocked",
  "priority": "low|normal|high|urgent"
}
```

### Handoff Protocol
1. Agent completes work
2. Updates status in BV bead
3. Sends Agent Mail notification
4. Includes deliverable location
5. Marks any dependencies for downstream agents

## Agent Specializations

| Agent | Role | Receives From | Sends To |
|-------|------|---------------|----------|
| **Orchestrator** | User interface, task decomposition | User | All agents |
| **Requirements Analyst** | Extract structured requirements | Orchestrator | Agent Architect |
| **Agent Architect** | Design personalities | Requirements Analyst | Skill Curator |
| **Skill Curator** | Select optimal skills | Agent Architect | Workspace Builder |
| **Workspace Builder** | Create file structure | Skill Curator | Tester |
| **Tester** | Validate agents | Workspace Builder | Packager |
| **Packager** | Create distribution | Tester | Orchestrator |
