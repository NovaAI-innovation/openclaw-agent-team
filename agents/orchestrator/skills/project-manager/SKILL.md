---
name: project-manager
description: Kanban-style project management for AI agent teams. Track tasks across To Do, In Progress, and Done columns. Manage sprints, assign work to agents, and monitor progress without external dependencies.
metadata:
  version: 1.0.0
  author: openclaw-agent-team
---

# Project Manager

Lightweight Kanban-style project management for AI agent teams.

## Purpose

- Track tasks across To Do → In Progress → Done
- Manage agent workloads and assignments
- Monitor sprint progress
- Generate status reports

## Data Model

Stored in `projects/[project-name]/`:

```
projects/
  [project-name]/
    backlog.md       # Unprioritized ideas
    todo.md          # To Do column
    in-progress.md   # In Progress column
    done.md          # Done column
    agents.json      # Agent assignments
    sprints.json     # Sprint definitions
```

### Task Format

```markdown
- [ ] **[TASK-ID]** Task description
  - **Assignee:** agent-name
  - **Created:** 2026-02-17
  - **Due:** 2026-02-20
  - **Priority:** High/Medium/Low
  - **Tags:** #feature #bug #docs
  - **Notes:** Any additional context
```

## Commands

### Create Project
```
Initialize project "[name]" with description: [description]
```

### Add Task
```
Add task to [project]: "[description]"
Priority: [High/Medium/Low]
Assign to: [agent-name]
Due: [date]
```

### Move Task
```
Move task [TASK-ID] to [todo/in-progress/done]
```

### Assign Task
```
Assign task [TASK-ID] to [agent-name]
```

### Sprint Management
```
Create sprint "[name]" from [start-date] to [end-date]
Add tasks [TASK-ID1, TASK-ID2] to sprint "[name]"
Close sprint "[name]"
```

### Status Reports
```
Show project "[name]" status
Show agent [agent-name] workload
Show sprint "[name]" progress
Show overdue tasks
```

## Usage Patterns

### Daily Standup
1. Review `in-progress.md` for each agent
2. Move completed tasks to `done.md`
3. Pull new tasks from `todo.md` based on priority
4. Generate brief status update

### Sprint Planning
1. Review `backlog.md` for candidate tasks
2. Create sprint with start/end dates
3. Assign tasks to agents based on capacity
4. Move tasks to `in-progress.md` as work begins

### Weekly Review
1. Check `done.md` for completed work
2. Archive old completed tasks (move to `archive/YYYY-MM.md`)
3. Review overdue tasks and re-prioritize
4. Update agent capacity in `agents.json`

## Integration

- **Heartbeat:** Check for overdue tasks, send reminders
- **Agent tasks:** Agents update their own task status
- **Cron:** Daily standup reminders, sprint end notifications

## File Reference

- `references/task-template.md` — Task format template
- `references/sprint-template.md` — Sprint planning template
- `references/status-report-template.md` — Status report format
