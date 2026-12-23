# Rentify Services for Claude

Connect Claude to your [Rentify Services](https://properties.rentifyservices.com) property
workspace. Rentify Services is a property-management app for landlords and property managers in
India. Ask about your properties, units, tenants, dues and tickets in plain language, and get
step-by-step help setting up your account.

> **You need an approved Rentify Services account.** Access through Claude is invite-only for now.
> If your number isn't approved, you'll see "Access denied" after entering a correct code. To ask
> for access, message Rentify Services on [WhatsApp](https://wa.me/919449361150) from the mobile
> number you use in the app.

## What it does

- **Connector:** a remote MCP server run by Rentify Services. You sign in on Rentify's own page
  with your mobile number and a one-time code. There's no API key. Its address is
  `rentify-mcp-ri6i3idrvq-el.a.run.app`, our own service hosted on Google Cloud Run. It's the only
  server this plugin connects to.
- **Skill:** guides Claude through connecting, choosing a workspace, checking your setup and
  answering everyday questions.

Claude sees only what your own Rentify account can see. Every approved account can read data and
raise tickets. Accounts approved for changes can also add properties, units, tenants, bills and
expenses, update tenant details, and record payments you've already received. Claude shows a
summary and waits for your yes before each change. It can't delete records or move money.

## Examples

- "Which tenants haven't paid this month, and how much does each owe?"
- "Check my Rentify setup and tell me what's missing."
- "List the open maintenance tickets for Marigold Residency."
- "Add 12 units to Marigold Residency, A-101 to A-112, rent ₹15,000." (change access only)

## Getting started

1. Install the plugin and connect **rentify** when Claude asks. In Claude Code, run `/mcp`, then
   choose **rentify** and **Authenticate**.
2. Enter your mobile number with the country code, then the code from the SMS.
3. Ask "What Rentify properties can you see?"

## Troubleshooting

| What you see | What to do |
|---|---|
| "Access denied" after a correct code | Your number isn't approved yet. Ask for access as described above. |
| Connected, but no properties | You signed in with a different number from the one you use in the Rentify app. |
| No add or create tools | Your account is read-only, or Claude has an old tool list. Disconnect and reconnect. |
| Asked to sign in again | Sign-ins last 30 days. Reconnect and sign in again. |

## Privacy

To answer a question, the connector sends Claude the Rentify records it needs, which can include
tenants' names, phone numbers and tenancy details. Identity proofs, agreements and file links are
never sent. Rentify logs which tool was used and on which property, not your conversation. See the
[privacy policy](https://properties.rentifyservices.com/privacy).

## Support

WhatsApp or call [+91 94493 61150](https://wa.me/919449361150).
