# Setting up Rentify Services — the steps, screen by screen

These are the app steps at **https://properties.rentifyservices.com** (or the Rentify mobile
app). For accounts approved for changes, Claude can do stages B–E with the write tools instead:
same fields, confirmed with the user first. Stage A (creating the account) and stage F always
happen in the app. Take one stage at a time, then check it.

## A. Create the account and workspace

1. Open https://properties.rentifyservices.com and sign in with the mobile number (OTP) — the same
   number they used to connect Claude. A different number is a different account.
2. A first-time user sees **Welcome to Rentify Services**:
   - Choose **Property Management** (rent, tenants & bills for homes/shops).
     *Hotel Booking Management* is the separate hotel product.
   - **And who are you?**
     - **Property owner** — "I own & rent out units". For landlords managing their own property.
     - **Company** — "I manage others' properties". For agencies and property managers; it adds
       owners and a team.
   - Enter **Your name** (or the company name) → **Create account**.
3. **Joining someone else's team?** Do *not* create an account. Ask the manager to invite this
   phone number; the workspace appears on next sign-in. Creating a separate account first makes
   the invite harder to find, and a number can only create one workspace.

Check: `get_my_contexts` returns an `owner` or `agent` context.

## B. Add the first property

The add-property wizard starts after account creation, or from **Add property** later.

- **Name \*** (e.g. "Marigold Residency"), **Address / house no.**, **City**.
- Company workspaces also ask **Who owns this property?** — pick an existing owner or enter the
  **Owner name \*** and mobile number. The owner can later be given view-only access.

Check: `list_properties` shows it.

## C. Add units (flats, rooms, shops)

In the same wizard, or **Add unit** / **Add units in bulk** on the property:

- Bulk pattern: **How many**, **Start number**, **Prefix** (e.g. `A-` gives A-101, A-102…), or
  **One unit name per line**.
- **Defaults for every unit**: **Type**, **Rent ₹**, **Area sq.ft**, **Furnishing**,
  **Beds / room**, **Shared** (for PG/co-living, so several tenants can share one unit). Edit
  exceptions per unit below the defaults.
- **Create units**.

Tip for a building: set the default rent once and fix only the units that differ.

Check: `list_units` for the property; compare with how many units the user expects.

## D. Add tenants

Wizard step **Add tenants (optional)**, or **Add tenant** on the property:

- Per row: **Unit**, **Tenant name**, **Phone**, rent, **Deposit ₹** (blank = skip).
- Use the tenant's real mobile number: it is how the tenant signs in to see their own dues and
  raise complaints.
- Only vacant units are offered. For a second person in the same room, mark the unit **Shared**.
- **Add tenants & continue** → **All set 🎉** → **+ Add another property** or **Finish**.

Check: `list_tenants`; flag units with no tenant and tenants with rent ₹0.

## E. Rent billing

New tenants with a rent above ₹0 get **automatic monthly rent** by default, billed on their rent
due day. Other charges (maintenance, electricity, water, one-offs) are added as bills on the
property (**Add bill** / **New bill**), and payments are recorded against bills.

Check: `list_bills` per property. No bills a few days after the due day usually means rent was
left at ₹0 or auto-rent was switched off for that tenant — tell the user to open the tenant and
check the rent amount and auto-rent setting.

## F. Owners and team (Company workspaces, optional)

Add property owners (so their properties and rent split are tracked, optionally with view-only
access) and team members (managers, accountants, caretakers) with roles. Members are invited by
phone number and sign in with their own OTP. The connector cannot read this list — ask the user.

## After setup

Suggest a quick check-in: "Ask me what's outstanding this month" (`list_bills`, `status:
"outstanding"`), "who hasn't paid", or "any open complaints" (`list_tickets`).
