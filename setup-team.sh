#!/bin/bash
# Team setup script

echo "Creating specialized agent team..."

# Create agents
openclaw agents add research-agent --workspace /data/.openclaw/workspace-research --model "google/gemini-3-pro-preview" --non-interactive
openclaw agents add creative-agent --workspace /data/.openclaw/workspace-creative --model "google/gemini-3-pro-preview" --non-interactive  
openclaw agents add security-agent --workspace /data/.openclaw/workspace-security --model "anthropic/claude-sonnet-4-0" --non-interactive

echo "Agents created! Now customize their workspaces..."

# Set up skills directories
mkdir -p /data/.openclaw/workspace-research/skills
mkdir -p /data/.openclaw/workspace-creative/skills  
mkdir -p /data/.openclaw/workspace-security/skills

# Copy relevant skills
cp -r /data/.openclaw/workspace/skills/reddit-scraper /data/.openclaw/workspace-research/skills/
cp -r /data/.openclaw/workspace/skills/crypto-tools /data/.openclaw/workspace-research/skills/

cp -r /data/.openclaw/workspace/skills/superdesign /data/.openclaw/workspace-creative/skills/

cp -r /data/.openclaw/workspace/skills/skill-scanner /data/.openclaw/workspace-security/skills/
cp -r /data/.openclaw/workspace/skills/guardian-angel /data/.openclaw/workspace-security/skills/

echo "Team setup complete!"
openclaw agents list