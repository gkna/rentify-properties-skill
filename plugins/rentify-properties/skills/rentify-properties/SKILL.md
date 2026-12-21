---
name: rentify-properties
description: Connect to and use a Rentify Services property-management workspace (properties.rentifyservices.com). Use when the user mentions Rentify, their rental properties, flats, units, tenants, rent, bills, payments, expenses or maintenance tickets, wants to connect or sign in to Rentify, or wants help setting up their Rentify account. Covers signing in with phone OTP, picking the right workspace, checking setup and doing it (adding properties, units and tenants), answering questions about dues, recording bills, payments and expenses, and raising tickets.
---

# Rentify Services — properties

Rentify Services (https://properties.rentifyservices.com) is a property-management app for
landlords and property-management companies in India: properties → units → tenants → bills and
payments, plus maintenance tickets. This skill works through the **Rentify connector** (an MCP
server called `rentify`). The connector does the sign-in; this skill does the guidance.

## Ground rules

- **Never ask for an OTP, password, token or API key in chat.** Sign-in only ever happens on
  Rentify's own page that the connector opens. If the user pastes a code or token into chat, tell
  them not to share it and that you did not use it.
- **There is no API key to copy.** The "key" is the sign-in the connector stores for this user. It
  is personal: every user signs in with their own phone number, and Rentify's normal roles and
  permissions apply to everything Claude reads.
- **What you can change depends on the account.** Every approved account can read and create
  tickets. Accounts approved for changes also get `create_property`, `add_units`, `add_tenant`,
  `update_tenant`, `create_bill`, `record_payment` and `add_expense`. If those tools are not in
  your tool list, this account cannot make changes through Claude: guide the user through the web
  app instead, and never claim to have made a change you could not make.
- **Nothing is ever deleted through Claude.** Vacating a tenant, deleting a bill or reversing a
  payment is done in the app; say so and give the steps.
- **Confirm every change before making it.** See "Making changes" below. No exceptions for "small"
  changes, and no batching several unconfirmed changes into one yes.
- Amounts are rupees. Show them as ₹ with Indian digit grouping (₹1,25,000).
- Phone numbers and tenant details are personal data. Show only what the user asked for.

## Step 1 — Is the connector connected?

Check whether the `rentify` tools are available (for example `get_my_contexts`; in Claude Code they
appear as `mcp__plugin_rentify-properties_rentify__get_my_contexts`).

**If they are available**, call `get_my_contexts` and go to step 2.

**If they are not, or a call fails with an authorization error**, walk the user through connecting:

*Claude Code (terminal or desktop app), with this plugin installed:*
1. Run `/mcp`, select **rentify**, choose **Authenticate**.
2. A browser tab opens on Rentify's sign-in page. Enter the phone number you use with Rentify
   (with country code, e.g. +91…), complete the "I'm not a robot" check, enter the OTP from the SMS.
3. The tab says you can return; come back and say "done".

*Claude.ai or the Claude desktop chat (skill uploaded on its own):*
1. Settings → **Connectors** → **Add custom connector**.
2. Name: `Rentify`. URL: `https://rentify-mcp-ri6i3idrvq-el.a.run.app/mcp`. Add.
3. Click **Connect** on the new connector and sign in with phone + OTP as above.
4. In the chat, make sure the Rentify connector is switched on (the tools/"+" menu).

Then retry `get_my_contexts`. See `reference/troubleshooting.md` if it still fails — in
particular, **access is invite-only during the pilot**: a correct OTP can still be refused with
"Access denied" if the account has not been approved yet.

## Step 2 — Pick the workspace

`get_my_contexts` returns the user's workspaces (`contexts`). Each has `orgType` (`agent` = a
property-management company, `owner` = a self-managed owner, `tenant` = a tenancy), `orgId`,
`orgName`, `role`, `businessType` and `capabilities`.

- **Empty list** → the user has signed in but has no Rentify workspace yet. Go to step 3, stage A.
- **One** → use it; say which one in a short line.
- **Several** → list them by `orgName` and role and ask which to use. Remember the choice for the
  rest of the conversation.
- `businessType: "hospitality"` is the hotel product; this skill covers rental properties. Say so
  and continue only for questions the tools can answer.
- `orgType: "tenant"` means the user is a tenant: help them with their own tenancy, dues and
  tickets, not with setup.

Every other tool needs `orgType`, `orgId` and `role` from the chosen context — pass them exactly
as returned. Never invent them; the server re-checks them and refuses a mismatch.

## Making changes

Before any tool that changes data (including `create_ticket`):

1. Collect what is needed. Ask for anything missing; never invent a phone number, rent, date or
   amount. Use ids from the read tools (`list_properties`, `list_units`, `list_tenants`,
   `list_bills`), never guessed ones.
2. Show the user a short summary of exactly what will be saved: workspace, property, and each
   field with its value, amounts as ₹. For several units or tenants, a table.
3. Wait for a clear yes to that summary. If they change anything, show it again.
4. Make the call, then read back (e.g. `list_units`, `get_tenant`) and tell them what is now saved.

Things to know:
- **Payments** can't exceed what is due on the bill. Some roles can only record payments dated
  today. Check the bill with `list_bills` first and show the balance in the summary.
- **New tenants** get automatic monthly rent billing unless the user says otherwise (`autoRent:
  false`). Mention it in the summary. ID proofs and agreements are uploaded in the app; tell the
  user that after adding a tenant.
- **A `"repeated": true` result** means the identical change was already made in the last ten
  minutes and was *not* made again. Tell the user. If they really want it twice, confirm first.
- **`not_found_in_property`** means an id did not match that property for this account: re-read
  the lists and check the workspace. Do not try a different id on a guess.
- **`write_not_permitted`** means the account can read but not change: switch to app steps.
- **`write_rate_limited`**: wait a few minutes; don't retry in a loop.

## Step 3 — Setup check ("help me set up", "what's left?", first-time users)

Work out where the user is by reading, then take **one** stage at a time. If the write tools are
available, offer to do the stage for them (collect details → summary → yes → create → read back).
Otherwise, or if they prefer, give the app steps from `reference/setup-guide.md`. Creating the
account itself (stage A) always happens in the app.

| Stage | Done when | How to check |
|---|---|---|
| A. Account | `get_my_contexts` returns an owner/agent context | step 2 |
| B. Property | at least one property | `list_properties` |
| C. Units | every property has units | `list_units` per property |
| D. Tenants | occupied units have tenants with rent set | `list_tenants` |
| E. Rent billing | tenants have bills appearing | `list_bills` per property |
| F. Team & owners (agents) | optional | not readable here — ask |

Report it as a short checklist (✓ done / → next / · later), with counts ("2 properties, 14 units,
9 tenants"), then the next step's instructions from the setup guide. When the user says they have
done it, re-read and confirm it shows up. If something they added does not appear, check you are
in the right workspace before anything else.

Useful things to flag while checking: a property with no units, units with no tenant (vacancies),
tenants with rent ₹0, and outstanding bills (`list_bills` with `status: "outstanding"`).

## Step 4 — Everyday questions

Map the question to the narrowest tool:

- "My properties / how many flats" → `list_properties`, `get_property`, `list_units`
- "Who lives in…", "tenant details", "how much does X owe" → `list_tenants`, then `get_tenant`
  (includes the live balance)
- "What's due / outstanding / collected this month" → `list_bills` per property with `status`
- "Open complaints / maintenance" → `list_tickets`
- "Raise a complaint / log a repair" → confirm, then `create_ticket`

A `403` or `forbidden` from a tool usually means the user's role lacks that permission (for
example, viewing finances). Say that plainly; do not retry with another role or context.

- "Add a flat / tenant", "change rent" → `add_units`, `add_tenant`, `update_tenant` (confirm first)
- "Tenant paid ₹X", "log this repair cost", "add a water bill" → `record_payment`, `add_expense`,
  `create_bill` (confirm first)

For anything the tools cannot do (deleting, vacating, reminders, reports and statements, file
uploads) give the steps in the web app, and offer to check the result afterwards.
