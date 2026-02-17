---
name: research-coordinator
description: Coordinate multi-source research for AI agent teams. Aggregate findings from web search, APIs, documents, and agent outputs into synthesized reports with citations and confidence scores.
metadata:
  version: 1.0.0
  author: openclaw-agent-team
---

# Research Coordinator

Multi-source research coordination and synthesis for AI agent teams.

## Purpose

- Coordinate parallel research tasks across agents
- Aggregate findings from multiple sources
- Synthesize reports with citations
- Track confidence scores and source quality
- Avoid duplicate research

## Data Model

Stored in `research/[query-id]/`:

```
research/
  [query-id]/
    query.md         # Original research question
    plan.md          # Research plan with assigned sources
    sources/         # Raw findings per source
      web-search.md
      api-data.md
      document-analysis.md
      agent-[name].md
    synthesis.md     # Combined findings
    report.md        # Final report with citations
    confidence.json  # Source reliability scores
```

## Research Workflow

### 1. Define Query
```
Research question: "[question]"
Context: [background information]
Required depth: [quick/comprehensive/deep-dive]
Deadline: [date]
```

### 2. Create Research Plan
```
Plan research for query [ID]:
- Web search: [sub-queries]
- Document analysis: [files to read]
- API queries: [endpoints to hit]
- Agent assignments: [which agents do what]
```

### 3. Parallel Execution
Spawn subagents for each source:
```
Agent [name]: Search "[sub-query]" and save to sources/agent-[name].md
Agent [name]: Analyze [file] and extract findings
Agent [name]: Query [API] for [data]
```

### 4. Aggregate Findings
Collect all source files into `sources/` directory.

### 5. Synthesize
```
Synthesize research [query-id]:
- Combine findings from all sources
- Identify agreements and contradictions
- Assign confidence scores
- Note gaps in research
```

### 6. Generate Report
```
Generate report for [query-id]:
- Executive summary
- Key findings with citations
- Confidence assessment
- Recommended actions
```

## Citation Format

```markdown
> Finding statement here [Source: web-search#section-3, Confidence: 85%]

Sources:
1. Web Search - "Query terms" - snippet (Confidence: 80%)
2. Document Analysis - filename.md - excerpt (Confidence: 95%)
3. Agent Research - AgentName - summary (Confidence: 70%)
```

## Confidence Scoring

| Score | Meaning | Usage |
|-------|---------|-------|
| 90-100% | Verified from multiple authoritative sources | Use as fact |
| 70-89% | Single authoritative source or multiple weaker sources | Use with minor caveats |
| 50-69% | Limited sources, possible bias | Use with explicit caveats |
| <50% | Speculative or single weak source | Flag as uncertain |

## Commands

```
Research: "[question]" — Start new research project
Plan research [ID] — Create execution plan
Assign [agent] to [task] — Delegate research task
Collect findings [ID] — Gather all source outputs
Synthesize [ID] — Combine and analyze findings
Report [ID] — Generate final report
Archive [ID] — Move to completed research archive
```

## Integration

- **Subagents:** Each research task is a subagent spawn
- **Web search:** Use built-in web_search tool
- **File reading:** Read documents from workspace
- **Cron:** Check for overdue research tasks

## Avoiding Duplication

Before starting new research:
1. Check `research/` directory for similar queries
2. Review archived research for related topics
3. Reuse findings if query is similar enough (>80% overlap)

## File Reference

- `references/query-template.md` — Research question format
- `references/source-template.md` — Individual source format
- `references/synthesis-template.md` — Synthesis structure
- `references/report-template.md` — Final report format
