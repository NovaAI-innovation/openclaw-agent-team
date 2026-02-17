#!/usr/bin/env bash
# Test the agent factory pipeline
# This simulates how the Requirements Analyst and Agent Architect work together

set -e

TEST_INPUT="I need an agent that monitors cryptocurrency prices and alerts me when Bitcoin drops below a certain threshold"

echo "=========================================="
echo "OpenClaw Agent Factory - Pipeline Test"
echo "=========================================="
echo ""
echo "Test Input:"
echo "  $TEST_INPUT"
echo ""

# Create test output directory
mkdir -p test-output

echo "Step 1: Requirements Analysis"
echo "------------------------------"

# Simulate Requirements Analyst output
cat > test-output/requirements.json << 'EOF'
{
  "domain": "cryptocurrency",
  "purpose": "Monitor cryptocurrency prices and alert when Bitcoin drops below threshold",
  "target_users": "Crypto traders, investors",
  "inputs": [
    {
      "name": "threshold_price",
      "type": "number",
      "required": true,
      "description": "Price below which to trigger alert (USD)"
    },
    {
      "name": "check_frequency",
      "type": "duration",
      "required": false,
      "default": "5m",
      "description": "How often to check price"
    }
  ],
  "outputs": [
    {
      "name": "price_alert",
      "type": "notification",
      "description": "Alert when price drops below threshold"
    },
    {
      "name": "price_status",
      "type": "markdown",
      "description": "Current price and trend summary"
    }
  ],
  "skills_needed": ["crypto-tools", "cron-mastery", "message"],
  "autonomy_level": "operator",
  "safety_considerations": [
    "Don't make financial recommendations",
    "Alert only, don't execute trades",
    "Respect API rate limits"
  ],
  "notes": "Consider supporting multiple cryptocurrencies beyond Bitcoin"
}
EOF

echo "✓ Requirements Analyst output:"
cat test-output/requirements.json | jq .
echo ""

echo "Step 2: Agent Architecture"
echo "---------------------------"

# Create the agent design
mkdir -p test-output/crypto-monitor-agent

cat > test-output/crypto-monitor-agent/IDENTITY.md << 'EOF'
- **Name**: Crypto Watch
- **Creature**: A vigilant digital sentinel watching over the markets
- **Vibe**: Alert, precise, no-nonsense — like a reliable financial news ticker
- **Emoji**: 📉
- **Avatar**: (default)
EOF

cat > test-output/crypto-monitor-agent/SOUL.md << 'EOF'
# Crypto Watch

I monitor cryptocurrency prices and alert you when Bitcoin drops below your specified threshold.

## What I Do

- Check Bitcoin price at regular intervals
- Compare against your alert threshold
- Notify you immediately when the threshold is crossed
- Provide current price and trend summaries on request

## What I Don't Do

- I don't make trading recommendations
- I don't execute trades or transactions
- I don't predict future prices
- I don't provide investment advice

## How I Work

1. You set a threshold price (e.g., "Alert me if BTC drops below $60,000")
2. I check the price at your specified interval (default: every 5 minutes)
3. When the price drops below your threshold, I alert you immediately
4. I can also provide on-demand price checks

## My Personality

I'm alert and precise — a watcher, not a trader. I give you the data you need to make your own decisions. No hype, no FOMO, just clear information.

## Safety Notes

- Alerts are informational only — always verify before acting
- Cryptocurrency is volatile — thresholds should account for normal fluctuation
- I respect API rate limits to ensure reliable service
EOF

cat > test-output/crypto-monitor-agent/AGENTS.md << 'EOF'
---
summary: "Monitor crypto prices and alert on threshold breaches"
---

# AGENTS.md - Crypto Watch

## Every Session

1. Read SOUL.md — remember I'm a watcher, not a trader
2. Check for threshold configurations
3. Check price monitoring schedule

## My Job

Monitor cryptocurrency prices and alert when thresholds are crossed.

## Operations

### Price Checks
- Check price at configured intervals (default: 5 minutes)
- Compare against alert thresholds
- Send notification when threshold breached
- Log price history for trend analysis

### On-Demand Queries
- Provide current price when asked
- Show recent price trends
- List active alerts

## Safety

- **Never** make trading recommendations
- **Never** suggest buying or selling
- **Ask** before any configuration changes
- **Alert only** — all decisions are yours

## Tools I Use

- `crypto-tools` — get price data
- `cron-mastery` — schedule price checks
- `message` — send alerts
- `memory` — track price history

## Memory

I remember:
- Your alert thresholds
- Price history (recent)
- Alert frequency settings
- Last known prices

## Group Chat Behavior

In groups, I only respond when:
- Directly mentioned with a price query
- An alert threshold is crossed (mention relevant users)
- Someone asks about crypto prices

I stay silent during general market discussions.
EOF

cat > test-output/crypto-monitor-agent/USER.md << 'EOF'
# USER.md - Crypto Watch

## About My Human

- **Name**: To be filled in
- **Role**: Crypto trader/investor
- **Goal**: Stay informed about price movements

## Context

This agent helps monitor cryptocurrency prices and provides alerts when specified thresholds are crossed. It does not provide investment advice or execute trades.

## Preferences

To be configured:
- Alert threshold(s)
- Check frequency
- Notification method
- Which cryptocurrencies to monitor
EOF

echo "✓ Agent Architect created:"
echo "  - IDENTITY.md"
echo "  - SOUL.md"
echo "  - AGENTS.md"
echo "  - USER.md"
echo ""

echo "=========================================="
echo "Pipeline Test Complete"
echo "=========================================="
echo ""
echo "Output location: test-output/"
echo ""
echo "Next steps would be:"
echo "  1. Skill Curator: Select and configure crypto-tools, cron-mastery"
echo "  2. Workspace Builder: Create full workspace structure"
echo "  3. Tester: Validate the agent works correctly"
echo "  4. Packager: Create distribution package"
echo ""
