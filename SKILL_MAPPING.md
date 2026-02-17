# Skill-to-Agent Mapping

This document maps skills to their primary agents based on responsibilities.

## Core Pipeline Agents

### 🏗️ Agent Architect
**Role:** Design agent personalities and structures
**Skills:**
- `agent-builder` — Build high-performing OpenClaw agents
- `subagent-spawn-command-builder` — Build subagent spawn commands

### 🔨 Workspace Builder
**Role:** Create complete OpenClaw workspaces
**Skills:**
- `codebase-documenter` — Generate workspace documentation
- `superdesign` — Frontend design guidelines for agent UIs

### 🧰 Skill Curator
**Role:** Select and configure optimal skills
**Skills:**
- `skill-scanner` — Scan skills for malware
- `skill-vetter` — Vet skills before installation
- `self-improving-agent` — Capture learnings and errors

### 🎼 Orchestrator
**Role:** Coordinate agent workflows and task management
**Skills:**
- `agent-autonomy-kit` — Enable autonomous operation
- `project-manager` — Kanban-style task tracking
- `cron-mastery` — Schedule and manage timing
- `agentmail` — Email coordination between agents
- `agent-swarm-workflow` — Multi-agent coordination

### 📋 Requirements Analyst
**Role:** Gather and structure requirements
**Skills:**
- `research-coordinator` — Multi-source research
- `reddit-scraper` — Gather community insights
- `business-administration` — Business analysis frameworks

### 🧪 Tester
**Role:** Validate agent behavior
**Skills:**
- `agent-evaluation` — Test and benchmark agents

### 📦 Packager
**Role:** Package agents for deployment
**Skills:**
- `codebase-documenter` — Generate package documentation

---

## Company Agents

### 🎯 Strategic Planner (Atlas Forge)
**Role:** Long-term strategy and planning
**Skills:**
- `business-plan` — Write and update business plans
- `business-administration` — Strategic frameworks
- `research-coordinator` — Research for strategic decisions

### 🔬 Research Lead (Dr. Vera Insight)
**Role:** Research and analysis
**Skills:**
- `research-coordinator` — Coordinate multi-source research
- `reddit-scraper` — Community and market research
- `business-development` — Market analysis

### 🎨 Product Manager (Kira Nexus)
**Role:** Product strategy and roadmap
**Skills:**
- `project-manager` — Product roadmap and backlog
- `business-development` — Market research and positioning
- `research-coordinator` — User research

### 📈 Marketing Director (Maven Spark)
**Role:** Marketing and growth
**Skills:**
- `business-development` — Partnership outreach
- `reddit-scraper` — Community engagement research
- `research-coordinator` — Market research

---

## Universal Skills (All Agents)

These skills are relevant to all agents:

- `guardian-angel` — Ethics and safety guardrails
- `cron-mastery` — Timing and scheduling (if agents need reminders)

---

## Skill Location Summary

| Skill | Primary Agent | Secondary Agents |
|-------|--------------|------------------|
| agent-builder | Agent Architect | — |
| subagent-spawn-command-builder | Agent Architect | — |
| codebase-documenter | Workspace Builder | Packager |
| superdesign | Workspace Builder | — |
| skill-scanner | Skill Curator | — |
| skill-vetter | Skill Curator | — |
| self-improving-agent | Skill Curator | All |
| agent-autonomy-kit | Orchestrator | All |
| project-manager | Orchestrator | Product Manager |
| cron-mastery | Orchestrator | All |
| agentmail | Orchestrator | All |
| agent-swarm-workflow | Orchestrator | — |
| research-coordinator | Requirements Analyst | Research Lead, Strategic Planner, Product Manager |
| reddit-scraper | Requirements Analyst | Research Lead, Marketing Director |
| business-administration | Requirements Analyst | Strategic Planner |
| agent-evaluation | Tester | — |
| business-plan | Strategic Planner | — |
| business-development | Research Lead, Product Manager, Marketing Director | — |
| guardian-angel | All | — |
| crypto-tools | (Finance agents - future) | — |
| crypto-market-data | (Finance agents - future) | — |
