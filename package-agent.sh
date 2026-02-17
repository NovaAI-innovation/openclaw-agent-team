#!/bin/bash
# OpenClaw Agent Packaging System
# Creates portable agent packages for transfer between instances

set -e

AGENT_ID="$1"
OUTPUT_DIR="${2:-./agent-packages}"

if [ -z "$AGENT_ID" ]; then
    echo "Usage: $0 <agent-id> [output-dir]"
    echo "Example: $0 business-agent ./packages"
    exit 1
fi

echo "🎯 Packaging agent: $AGENT_ID"

# Get agent configuration
AGENT_CONFIG=$(openclaw config get agents.list --json 2>/dev/null | jq -r ".[] | select(.id == \"$AGENT_ID\")")

if [ -z "$AGENT_CONFIG" ] || [ "$AGENT_CONFIG" = "null" ]; then
    echo "❌ Agent $AGENT_ID not found"
    exit 1
fi

# Extract workspace and agent directory
WORKSPACE=$(echo "$AGENT_CONFIG" | jq -r '.workspace // "/data/.openclaw/workspace"')
AGENT_DIR="/data/.openclaw/agents/$AGENT_ID"

echo "📁 Workspace: $WORKSPACE"
echo "⚙️  Agent config: $AGENT_DIR"

# Create package directory
PACKAGE_DIR="$OUTPUT_DIR/$AGENT_ID-$(date +%Y%m%d)"
mkdir -p "$PACKAGE_DIR"

echo "📦 Creating package in: $PACKAGE_DIR"

# Package workspace (excluding sensitive files)
echo "📋 Packaging workspace files..."
cp -r "$WORKSPACE" "$PACKAGE_DIR/workspace-temp"
cd "$PACKAGE_DIR/workspace-temp"
# Remove sensitive files
rm -rf .git *.jsonl *transcript* MEMORY.md memory/ .env *.key *.secret credentials/ 2>/dev/null || true
cd - > /dev/null
mv "$PACKAGE_DIR/workspace-temp" "$PACKAGE_DIR/workspace"

# Package agent configuration (sanitize auth)
echo "⚙️  Packaging agent configuration..."
mkdir -p "$PACKAGE_DIR/agent-config"

# Copy models.json if it exists
if [ -f "$AGENT_DIR/agent/models.json" ]; then
    cp "$AGENT_DIR/agent/models.json" "$PACKAGE_DIR/agent-config/"
fi

# Create sanitized auth-profiles template
if [ -f "$AGENT_DIR/agent/auth-profiles.json" ]; then
    echo "🔐 Creating auth template (remove actual keys)..."
    jq 'with_entries(.value = .value | del(.auth) | del(.apiKey) | del(.token))' \
       "$AGENT_DIR/agent/auth-profiles.json" > "$PACKAGE_DIR/agent-config/auth-profiles.template.json"
fi

# Create agent definition
echo "📝 Creating agent definition..."
cat > "$PACKAGE_DIR/agent-definition.json" << EOF
{
  "id": "$AGENT_ID",
  "config": $AGENT_CONFIG,
  "created": "$(date -Iseconds)",
  "version": "1.0.0",
  "requires": {
    "openclaw": ">=2026.2.0"
  }
}
EOF

# Create installation script
echo "🚀 Creating installation script..."
cat > "$PACKAGE_DIR/install.sh" << 'EOF'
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
EOF

chmod +x "$PACKAGE_DIR/install.sh"

# Create package manifest
echo "📋 Creating package manifest..."
find "$PACKAGE_DIR" -type f > "$PACKAGE_DIR/MANIFEST.txt"

# Create README
cat > "$PACKAGE_DIR/README.md" << EOF
# $AGENT_ID Agent Package

## Overview

This package contains a complete OpenClaw agent configuration that can be installed on any OpenClaw instance.

**Agent ID**: $AGENT_ID  
**Created**: $(date)  
**Version**: 1.0.0

## Installation

1. Extract this package to your target system
2. Run the installation script:
   \`\`\`bash
   ./install.sh [target-workspace-path]
   \`\`\`
3. Configure API keys if needed
4. Test the agent:
   \`\`\`bash
   openclaw chat --agent $AGENT_ID
   \`\`\`

## Package Contents

- \`workspace/\` - Complete agent workspace with personality, skills, and configurations
- \`agent-config/\` - Agent-specific settings and templates
- \`agent-definition.json\` - Agent metadata and requirements
- \`install.sh\` - Automated installation script
- \`MANIFEST.txt\` - Complete file listing

## Requirements

- OpenClaw >= 2026.2.0
- Compatible system architecture
- Required API keys (see auth template)

## Support

This agent package was created using the OpenClaw Agent Transfer System.
For issues, contact the package creator.
EOF

# Create archive
echo "🗜️  Creating archive..."
tar -czf "$PACKAGE_DIR.tar.gz" -C "$OUTPUT_DIR" "$(basename "$PACKAGE_DIR")"

echo ""
echo "✅ Agent package created successfully!"
echo "📦 Package: $PACKAGE_DIR.tar.gz"
echo "📁 Contents: $(find "$PACKAGE_DIR" -type f | wc -l) files"
echo "💾 Size: $(du -sh "$PACKAGE_DIR.tar.gz" | cut -f1)"
echo ""
echo "🚀 To install on another instance:"
echo "   1. Transfer $PACKAGE_DIR.tar.gz to target system"
echo "   2. Extract: tar -xzf $PACKAGE_DIR.tar.gz"  
echo "   3. Run: cd $(basename "$PACKAGE_DIR") && ./install.sh"
echo ""
echo "💼 Business opportunity: This agent is now completely portable!"
EOF