# TackQuote for Squarespace

Squarespace doesn't support installable third-party admin plugins or apps —
there is no App Store/Marketplace model like Shopify or BigCommerce, and no
theme file access like WooCommerce/Magento/PrestaShop. Extensibility is
limited to two supported mechanisms: the official **Commerce APIs** (REST) and
**Code Injection** (paste custom HTML/JS site-wide or per page). TackQuote uses
both, matching what Squarespace's own docs recommend for this kind of
integration — there is no first-party "app" to build here.

## 1. Connect TackQuote to your Squarespace site

**No TackQuote account is needed first.** Open
<https://tackquote.com/install/squarespace>, press **Connect with Squarespace**,
and approve TackQuote on Squarespace (read access to products and inventory,
access to orders). You come back signed in to a new TackQuote workspace with
your site already connected — no password, no email. You can add a login email,
or move the site into a TackQuote workspace you already have, later in
**Settings → Security**.

Already use TackQuote? Sign in and connect from **Connections → Squarespace**
instead. Two methods are offered there and you can switch between them without
losing settings:

- **Connect with Squarespace (OAuth)** — recommended. The connection renews
  itself and new and updated orders arrive by live webhook.
- **A per-site Developer API key** — syncs on the schedule only (Squarespace
  sends webhooks to OAuth connections, never to API keys). Requires a
  Squarespace plan that can generate Commerce API keys: **Core, Plus, Advanced,
  or legacy Commerce Advanced** (Commerce Basic cannot). In Squarespace:
  **Settings → Advanced → Developer API Keys → Generate Key**, with the
  **Products**, **Orders** and **Inventory** permissions, then paste it in
  TackQuote. Do not paste your own Squarespace OAuth app's client id or secret
  into the API-key field: neither is a bearer credential, and the Commerce APIs
  reject both.

Use **Sync Now** to pull your catalog, or wait for the scheduled sync.

The connector runs in TackQuote's backend (there is no plugin to install).
Squarespace versions each Commerce API independently
(`https://api.squarespace.com/{api-version}/{resource-path}`), so the
connector holds a **per-API version map**, not one shared prefix: Products
`1.0` (deliberately not the current `v2`, which does not embed variants),
Orders `1.0`, Inventory `1.0`, Websites `1.0`. The full contract, vendor
citations and live probe results behind each claim are kept in TackQuote's
internal integration reference.

## 2. Add the "Request a Quote" button to your storefront

**Site-wide (all product pages):**

1. Squarespace dashboard → **Settings → Advanced → Code Injection**.
2. Paste the embed snippet from TackQuote's **Settings → Integrations →
   Squarespace** page into the **Footer** box.
3. Save. The widget script detects product pages automatically and renders
   the button near the Add to Cart control.

**Single page only:**

1. Edit the page → add a **Code Block** where you want the button to appear.
2. Paste the same snippet directly into that block instead of Code Injection.

## Limitations vs. a native admin plugin

- No "Apps" install flow — merchants connect via a per-site API key. OAuth
  exists but is reserved for published Squarespace Extensions (see the warning
  above).
- No dashboard panel inside Squarespace itself — sync settings live in the
  TackQuote dashboard (Settings → Integrations → Squarespace) instead.
- No webhook subscriptions. Squarespace's Webhook Subscriptions API is
  **OAuth-only** and cannot be used with an API key at all, so sync is
  pull-based (manual "Sync Now" or the scheduled sync job) — the same
  limitation as Wix/PrestaShop/nopCommerce/OpenCart.
- No hosted checkout handoff. Squarespace's Create Order endpoint "creates an
  order using information from a third-party sales channel" and returns no
  payment page, so buyers pay in the TackQuote portal and the order is recorded
  in Squarespace afterwards.
- Catalog sync covers **physical products only**. Service, gift-card and
  download product types are served by the v2 Products API, which this sync
  does not use yet.
- Create Order is rate-limited to **100 requests per hour per website** when an
  API key is used for authentication.
- Code Injection requires a paid plan; check your tier before relying on the
  storefront button.

This is the correct end-state for Squarespace, not a stopgap — Squarespace
does not offer a richer extensibility model for third parties to build
against today.
