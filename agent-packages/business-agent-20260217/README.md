# business-agent Agent Package

## Overview

This package contains a complete OpenClaw agent configuration that can be installed on any OpenClaw instance.

**Agent ID**: business-agent  
**Created**: Tue Feb 17 01:44:38 EST 2026  
**Version**: 1.0.0

## Installation

1. Extract this package to your target system
2. Run the installation script:
   ```bash
   ./install.sh [target-workspace-path]
   ```
3. Configure API keys if needed
4. Test the agent:
   ```bash
   openclaw chat --agent business-agent
   ```

## Package Contents

- `workspace/` - Complete agent workspace with personality, skills, and configurations
- `agent-config/` - Agent-specific settings and templates
- `agent-definition.json` - Agent metadata and requirements
- `install.sh` - Automated installation script
- `MANIFEST.txt` - Complete file listing

## Requirements

- OpenClaw >= 2026.2.0
- Compatible system architecture
- Required API keys (see auth template)

## Support

This agent package was created using the OpenClaw Agent Transfer System.
For issues, contact the package creator.
