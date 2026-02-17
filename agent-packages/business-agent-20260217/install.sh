#!/bin/bash
# Agent Installation Script

set -e

AGENT_ID=$(jq -r '.id' agent-definition.json)
TARGET_WORKSPACE="${1:-/data/.openclaw/workspace-$AGENT_ID}"

echo "🎯 Installing agent: $AGENT_ID"
echo "📁 Target workspace: $TARGET_WORKSPACE"

# Create agent
echo "Creating agent configuration..."
openclaw agents add "$AGENT_ID" \
    --workspace "$TARGET_WORKSPACE" \
    --model "$(jq -r '.config.model // "anthropic/claude-sonnet-4-0"' agent-definition.json)" \
    --non-interactive

# Copy workspace files
echo "📋 Installing workspace files..."
cp -r workspace/* "$TARGET_WORKSPACE/"

# Copy agent configuration
echo "⚙️ Installing agent configuration..."
AGENT_DIR="/data/.openclaw/agents/$AGENT_ID/agent"

if [ -f "agent-config/models.json" ]; then
    cp agent-config/models.json "$AGENT_DIR/"
fi

if [ -f "agent-config/auth-profiles.template.json" ]; then
    echo "🔐 Auth template created at: $AGENT_DIR/auth-profiles.template.json"
    echo "   Please configure your API keys manually"
fi

echo "✅ Agent $AGENT_ID installed successfully!"
echo "🔧 Next steps:"
echo "   1. Configure API keys if needed"
echo "   2. Test with: openclaw chat --agent $AGENT_ID"
echo "   3. Review workspace at: $TARGET_WORKSPACE"
