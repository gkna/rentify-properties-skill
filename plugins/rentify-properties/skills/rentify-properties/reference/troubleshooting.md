# Connecting Rentify to Claude — when it doesn't work

The connector is `https://rentify-mcp-ri6i3idrvq-el.a.run.app/mcp`. It uses standard OAuth with
Rentify's own phone-OTP page; no key is ever copied by hand. Sign-in lasts 30 days, then the user
reconnects the same way.

| What the user sees | What it means | What to tell them |
|---|---|---|
| No Rentify tools at all | Connector not added or not switched on for this chat | Claude Code: install the plugin, then `/mcp` → rentify → Authenticate. Claude.ai: Settings → Connectors → add the URL above, Connect, then enable it in the chat's tools menu. |
| "Access denied" after a correct OTP | Signed in fine, but the account is not on the pilot's approved list | Access is invite-only for now. Ask the Rentify team to approve the phone number used. Retrying won't help until then. |
| reCAPTCHA doesn't appear or keeps failing | Browser blocking Google's check (ad/privacy blockers, strict mode) | Allow the page, or use another browser, then try again. |
| OTP never arrives | SMS delay or wrong number format | Include the country code (+91…), wait a minute, resend. |
| Tools worked, now say unauthorized | Sign-in expired (30 days) or was revoked | Reconnect (Claude Code: `/mcp` → rentify → re-authenticate; claude.ai: Disconnect, Connect). |
| Connected, but `get_my_contexts` is empty | Different phone number from their Rentify account, or no workspace yet | Check the number. If it's the right one, they need to create a workspace (setup guide, stage A) or get invited. |
| `403` / forbidden on one tool | Their role lacks that permission (e.g. finances) | Normal. Ask the workspace admin if they need it. |
| No add/create tools, or `write_not_permitted` | Account approved to read only | Make changes in the app, or ask the Rentify team for change access. |
| `not_found_in_property` | An id doesn't belong to that property for this account | Re-list units/tenants/bills, check the workspace. Never guess another id. |
| `"repeated": true` | Same change already made in the last 10 minutes; not made again | Tell the user. Only repeat it after they confirm they want it twice. |
| `write_rate_limited` | More than 30 changes in 10 minutes | Wait a few minutes. |
| `amount_exceeds_due` | Payment larger than the bill's balance | Check `list_bills`; split it across bills or record the right amount. |
| Something they added doesn't show | Different workspace selected, or a property outside their assigned scope | Re-run `get_my_contexts`, confirm the workspace, try again. |

To disconnect: Claude Code `/mcp` → rentify → clear authentication (or uninstall the plugin);
claude.ai Settings → Connectors → Rentify → Disconnect.
