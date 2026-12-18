# LocaFact Render MCP

![LocaFact Render Edge API](https://locafact.com/v1/img?template=og-saas&badge=EDGE+WASM+MCP+SERVER&title=Deterministic+PNG+%26+OpenGraph+API+for+AI+Agents&subtitle=14+commercial+templates+rendered+in+~100ms+on+Cloudflare+Edge&brand=locafact.com&metricLabel=LATENCY&metricValue=~100ms)

Deterministic **PNG & OpenGraph image rendering API** and **MCP Server** (native **Streamable HTTP** + local **stdio** bridge) powered by `@resvg/resvg-wasm` + static typography on Cloudflare Edge (~100ms cold/warm edge latency, zero Puppeteer).

- **Live Studio (No Signup Required):** https://locafact.com/
- **Streamable HTTP MCP Endpoint:** `https://locafact.com/mcp`
- **API & MCP Docs:** https://locafact.com/docs
- **Companion Edge Tools:**
  - [LocaFact Forms API](https://locafact.com/2) — Static Form Backend
  - [WPExport](https://locafact.com/3) — WordPress Theme Exporter

## Option 1: Remote Streamable HTTP (Zero Local Install)

Connect Claude Desktop, Cursor, or Windsurf directly to the Cloudflare Edge MCP endpoint:

```json
{
  "mcpServers": {
    "locafact-render": {
      "url": "https://locafact.com/mcp"
    }
  }
}
```

## Option 2: Local Stdio MCP Bridge (Node.js 18+)

Run the lightweight zero-dependency stdio-to-Streamable-HTTP bridge included in this repository (`index.mjs`):

```json
{
  "mcpServers": {
    "locafact-render": {
      "command": "npx",
      "args": ["-y", "github:applecore2002-sketch/locafact-render-mcp"]
    }
  }
}
```

Optional environment variables:
- `LOCAFACT_API_KEY` — Pass your LocaFact API key for watermark-free / higher-quota renders
- `LOCAFACT_MCP_URL` — Override MCP endpoint (defaults to `https://locafact.com/mcp`)

## Available MCP Tools

1. **`list_templates`** — List all 14 commercial templates (OpenGraph cards, LinkedIn/IG 4:5 carousels, testimonials, changelogs, MRR milestone sparklines, certificates, promo banners, receipts, comparison cards) and their JSON parameters.
2. **`render_image`** — Render any template to crisp deterministic PNG or SVG on Cloudflare Edge WASM (`~100ms`).
3. **`inspect_site_og`** — Audit any live website's OpenGraph, Twitter Card, and social preview metadata.

## Try on Glama MCP Directory

Explore this server on the [Glama MCP Servers Directory](https://glama.ai/mcp/servers) ([locafact-render-mcp listing](https://glama.ai/mcp/servers/@applecore2002-sketch/locafact-render-mcp)), where you can:
- Browse the server's tools and check its quality score
- Test the server online using MCP Inspector before installing

## Quick HTTP / HTML Usage

One-line dynamic OpenGraph image tag:

```html
<meta property="og:image" content="https://locafact.com/v1/img?template=og-saas&title=Your+Product&brand=example.com" />
```

## Pricing

- **Free Tier:** 50 renders / month
- **Founding Lifetime Pass:** $39 one-time at https://locafact.com/pricing
- **Monthly Plans:** $29 / $79 / $199 per month
