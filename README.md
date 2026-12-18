# LocaFact Render MCP

![LocaFact Render Edge API](https://locafact.com/v1/img?template=og-saas&badge=EDGE+WASM+MCP+SERVER&title=Deterministic+PNG+%26+OpenGraph+API+for+AI+Agents&subtitle=14+commercial+templates+rendered+in+~100ms+on+Cloudflare+Edge&brand=locafact.com&metricLabel=LATENCY&metricValue=~100ms)

Deterministic **PNG & OpenGraph image rendering API** and **Streamable HTTP MCP Server** running on Cloudflare Edge (`@resvg/resvg-wasm` + static typography — zero Puppeteer, ~100ms cold/warm edge latency).

- **Live Studio (No Signup Required):** https://locafact.com/
- **Streamable HTTP MCP Endpoint:** `https://locafact.com/mcp`
- **API & MCP Docs:** https://locafact.com/docs
- **Companion Edge Tools:**
  - [LocaFact Forms API](https://locafact.com/2) — Static Form Backend
  - [WPExport](https://locafact.com/3) — WordPress Theme Exporter

## MCP Client Configuration (Claude Desktop / Cursor / Windsurf)

Connect directly via Streamable HTTP without running any local Node/Docker process:

```json
{
  "mcpServers": {
    "locafact-render": {
      "url": "https://locafact.com/mcp"
    }
  }
}
```

## Available MCP Tools

1. **`list_templates`** — Discover all 14 commercial templates (OpenGraph SaaS cards, LinkedIn carousels, testimonials, changelogs, certificates, promo banners, comparison graphics) and their schema parameters.
2. **`render_image`** — Deterministically render any template to crisp PNG or SVG via edge WASM (`~100ms`).
3. **`inspect_site_og`** — Audit any live website's OpenGraph, Twitter Card, and social preview metadata.

## Quick HTTP / HTML Usage

One-line dynamic OpenGraph image tag:

```html
<meta property="og:image" content="https://locafact.com/v1/img?template=og-saas&title=Your+Product&brand=example.com" />
```

## Pricing

- **Free Tier:** 50 renders / month
- **Founding Lifetime Pass:** $39 one-time at https://locafact.com/pricing
- **Monthly Plans:** $29 / $79 / $199 per month
