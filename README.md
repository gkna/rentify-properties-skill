# Rentify Services for Claude

Connect Claude to your [Rentify Services](https://properties.rentifyservices.com) property
workspace. Ask about your properties, units, tenants, dues and tickets in plain language, and get
step-by-step help setting up your account.

- **Sign in with your own phone number.** There's no API key: you sign in with your mobile number
  and the one-time code sent by SMS, on Rentify's own page.
- **You see only your own data.** Claude can see exactly what your Rentify account can see in the
  app, and nothing more.
- **Every change is confirmed first.** For accounts with change access, Claude shows a summary and
  waits for your yes before adding a property, unit, tenant, bill, payment or expense. Nothing can
  be deleted through Claude.

> **Access is invite-only for now.** Your number needs to be approved before the connector will
> let you in. Without approval you'll see "Access denied" after entering a correct code. Ask the
> Rentify Services team to approve the mobile number you use in the Rentify app.

## What's in this repo

| | |
|---|---|
| **Rentify connector** | A remote MCP server at `https://rentify-mcp-ri6i3idrvq-el.a.run.app/mcp`. It handles sign-in and reads (or, for approved accounts, writes) your Rentify data. |
| **Rentify skill** | Teaches Claude how to connect, pick the right workspace, walk you through setup and confirm before every change. |

## Install

### claude.ai or the Claude desktop app

1. **Add the connector.** Go to **Settings → Connectors → Add custom connector**, name it
   `Rentify`, paste `https://rentify-mcp-ri6i3idrvq-el.a.run.app/mcp`, then choose **Add**.
   On a Team or Enterprise plan, an owner adds it once under organization settings.
2. **Add the skill.** Download `rentify-properties-skill.zip` from the
   [latest release](../../releases/latest), then go to **Settings → Capabilities → Skills** and
   upload it.
3. **Sign in.** Choose **Connect** on the Rentify connector, enter your mobile number with the
   country code (e.g. +91…) and the code from the SMS.

### Claude Code

```
/plugin marketplace add gkna/rentify-properties-skill
/plugin install rentify-properties@rentify-services
```

Then run `/mcp`, choose **rentify → Authenticate**, and sign in with your phone number and code.

## Try it

- "What Rentify properties can you see?"
- "Which tenants haven't paid this month?"
- "Check my setup and tell me what's missing."
- "Add 12 units to Marigold Residency, A-101 to A-112, rent ₹15,000." *(change access only)*

## Troubleshooting

| What you see | What to do |
|---|---|
| "Access denied" after a correct code | Your number isn't approved yet. Ask the Rentify Services team. |
| Connected, but no properties | You signed in with a different number from the one you use in the Rentify app. |
| No add or create tools | Your account is read-only, or Claude has an old tool list. Disconnect and reconnect the connector. |
| Asked to sign in again | Sign-ins last 30 days. Reconnect and sign in again. |

## Building the skill zip

```
./scripts/build-zip.sh
```

This writes `rentify-properties-skill.zip`, the file to upload on claude.ai. Releases attach it
automatically.
