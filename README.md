# Agentikas WebMCP — Google Tag Manager Template

Make any website visible to AI agents in 2 minutes. No code required.

This repository contains the [GTM Community Template](https://support.google.com/tagmanager/answer/9454109) for the [Agentikas WebMCP SDK](https://github.com/agentikas/agentikas-webmcp-sdk).

## How it works

1. The merchant adds the Agentikas template in GTM
2. Fills in 2 fields: **Business ID** and **Business Type** (restaurant, retail)
3. Publishes the container
4. The template loads `webmcp.js` from CDN, which registers AI-accessible tools via `navigator.modelContext`

AI agents (ChatGPT, Claude, Gemini) can then search menus, check availability, make reservations, browse products, and more.

## Installation

### Option A: Community Template Gallery (recommended)

1. Open your GTM container
2. Go to **Templates** → **Search Gallery**
3. Search for **"Agentikas WebMCP"**
4. Add the template
5. Create a new tag using the template
6. Fill in your Business ID and Business Type
7. Set trigger: **DOM Ready** → **All Pages**
8. Publish

### Option B: Custom HTML Tag (quick start)

1. Open your GTM container → **Tags** → **New** → **Custom HTML**
2. Paste the contents of [`custom-html-tag.html`](custom-html-tag.html)
3. Replace `TU-BUSINESS-ID` with your Agentikas business ID
4. Set trigger: **DOM Ready** → **All Pages**
5. Preview → verify console shows `[Agentikas] ✓ X tools registered`
6. Publish

## Configuration

| Field | Description |
|-------|-------------|
| **Business ID** | Your Agentikas business ID (e.g. `los-granainos`) |
| **Business Type** | `restaurant`, `retail`, or `services` |
| **Debug mode** | Enable console logs for troubleshooting |

## Supported platforms

The SDK auto-detects the platform and uses its client-side APIs:

| Platform | Detection | Data source |
|----------|-----------|-------------|
| Shopify | `window.Shopify` | `/products/*.json`, `/search/suggest.json` |
| WooCommerce | `.woocommerce` in DOM | `/wp-json/wc/store/v1/*` |
| Adobe Commerce | Magento `requirejs` paths | `/rest/V1/*` |
| Generic | Fallback | `schema.org` JSON-LD from DOM |

## Related

- [Agentikas WebMCP SDK](https://github.com/agentikas/agentikas-webmcp-sdk) — Core SDK + loader
- [Agentikas](https://agentikas.ai) — AI-powered solutions for hospitality and commerce

## License

MIT — (c) 2026 Agentikas
