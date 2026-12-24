# TackQuote for Squarespace

> Add B2B quote requests to a Squarespace Commerce store, and sync its catalogue
> and orders with TackQuote.

TackQuote connects to Squarespace in two places. The **Commerce APIs** sync your
products, stock and orders. A **Code Injection** snippet adds a Request a Quote
button to your storefront. There is nothing to install from this repository:
the connector runs in TackQuote, and this README is the setup guide (released
as `tack-squarespace.zip`).

## Quick start

1. Open <https://tackquote.com/install/squarespace> and press **Connect with
   Squarespace**.
2. Approve TackQuote on Squarespace.
3. You land signed in to a new TackQuote workspace with your site connected,
   and TackQuote imports your catalogue.

No TackQuote account, password or email is needed first.

## 1. Connect your Squarespace site

### New to TackQuote: the install link

Open <https://tackquote.com/install/squarespace> and approve TackQuote on
Squarespace. It asks for read access to products and inventory, and access to
orders. You come back signed in to a new workspace with the site connected.
Later, in **Settings → Security**, you can add a login email or move the site
into a TackQuote workspace you already have.

While Squarespace's review of the TackQuote app is pending, the Squarespace
consent screen may say the app "has not been approved for public use".

### Already use TackQuote: connect from the app

Sign in and open **Connections → Squarespace → Connect**. You can choose either
method and switch later without losing settings:

| | Connect with Squarespace (OAuth), recommended | Developer API key (under Advanced) |
|---|---|---|
| What you do | Approve TackQuote on Squarespace | Generate a key in Squarespace and paste it in TackQuote |
| New and updated orders | Arrive by webhook when Squarespace sends them | Arrive on the scheduled sync |
| Products and stock | Scheduled sync every two hours, plus **Sync now** | Same |
| Squarespace plan | Any plan with products to sync | Core, Plus, Advanced or legacy Commerce Advanced (Commerce Basic cannot generate the key) |

Squarespace allows webhook subscriptions for OAuth connections only, so an API
key connection never receives webhooks.

To create an API key in Squarespace, go to **Settings → Advanced → Developer API
Keys → Generate Key** and tick **Products**, **Orders** and **Inventory**. The
key is shown once. Do not paste your own Squarespace OAuth app's client id or
secret into the API key field: the Commerce APIs reject both.

## 2. Add the Request a Quote button

The button needs Code Injection, which Squarespace offers on the Core, Plus and
Advanced plans and on some legacy plans.

**On every page (recommended):**

1. In TackQuote, open **Connections → Squarespace** and copy the script tag. It
   looks like this, with your own key:

   ```html
   <script src="https://cdn.tackquote.com/widget/v1/squarespace.js" data-widget-key="wk_…" defer></script>
   ```

2. In Squarespace, open your site's **Code Injection** panel, paste the tag into
   the **Footer** field, and save.
3. Open a product page. The Request a Quote button appears with the product
   details.

Shoppers can add products to a quote list that follows them between pages,
attach up to three files, and send the request. The widget is available in
eight languages. Requests arrive in TackQuote as quote requests.

The button reads the product, the chosen variant and its SKU from the page,
and TackQuote prices the request from your synced catalogue. Give each
Squarespace variant a SKU so every request matches the right product.

**On one page only:** add a **Code Block** to that page and paste the same tag
into it.

**As an embedded form:** to use an iframe instead, copy the iframe snippet from
TackQuote **Connections → Storefront widget** and paste it into a Code Block.
List your Squarespace domain under **Embed security → Allowed origins** on the
same page first, or the browser may refuse to show the frame.

## 3. Wholesale applications and the buyer portal

Squarespace has no wholesale sign-up or customer groups, so these pages are
hosted by TackQuote. Link them from a Squarespace button or menu item.

- **Wholesale application form:** create it in TackQuote (open **Forms** in the left
  menu) and copy its public link
  (`https://tackquote.com/wholesale/<your-workspace>/<form>`). You review
  applicants in TackQuote, and approved applicants become TackQuote buyers.
- **Buyer portal:** <https://portal.tackquote.com/login>. Buyers see their
  quotes and negotiated prices, accept quotes and pay there.

## What syncs

| Data | Direction | How |
|---|---|---|
| Physical products, variants, prices, stock | Squarespace → TackQuote | Scheduled pull every two hours, plus **Sync now** (Squarespace has no product or stock webhook) |
| Orders | Squarespace → TackQuote | Webhooks on OAuth connections, and the scheduled pull |
| Accepted quotes | TackQuote → Squarespace | Recorded as a Squarespace order when an Order Sync Rule targets the connection |

Digital, service and gift card products are not imported.

## What Squarespace cannot do, and where it happens instead

Squarespace does not let third parties change its cart or checkout: custom code
cannot run on checkout pages, and its APIs have no per-customer pricing,
customer groups or wholesale flag. So on the Squarespace storefront, TackQuote
**cannot**:

- show wholesale or tiered prices per buyer, or hide prices until sign-in;
- hide products from some buyers;
- enforce minimum or maximum order quantities;
- offer net terms, collect a PO number, or apply a tax exemption at checkout;
- limit shipping or payment methods per buyer;
- send a buyer to Squarespace checkout at a quoted price (Squarespace offers
  third parties no cart API and no hosted checkout).

These steps happen in TackQuote instead. Buyers apply through the hosted
wholesale form, see their prices and accept quotes in the buyer portal, and pay
there. TackQuote then records the order in Squarespace through the Create Order
API, which "creates an order using information from a third-party sales
channel".

## Good to know

- Create Order is limited to 100 requests per hour per website when you connect
  with an API key.
- Squarespace refresh tokens expire after 7 days without use. The scheduled sync
  keeps an OAuth connection active; if you set syncing to manual, you may need
  to reconnect.
- Uninstalling TackQuote in Squarespace disconnects the site. Your TackQuote
  data is kept.

## Support

- Integration overview: <https://tackquote.com/integrations/squarespace>
- Setup guide: <https://tackquote.com/docs/integrations/squarespace>
- Email: <support@tackquote.com>
- Security reports: see [SECURITY.md](SECURITY.md)

## License

See [LICENSE](LICENSE).
