# LocaFact Render MCP

[![Listed on mcpservers.org](https://mcpservers.org/badge.svg)](https://mcpservers.org/servers/applecore2002-sketch/locafact-render-mcp)

![LocaFact Render Edge API](https://locafact.com/v1/img?template=og-saas&badge=EDGE+WASM+MCP+SERVER&title=Deterministic+PNG+%26+OpenGraph+API+for+AI+Agents&subtitle=14+commercial+templates+rendered+in+~100ms+on+Cloudflare+Edge&brand=locafact.com&metricLabel=LATENCY&metricValue=~100ms)

Deterministic **PNG & OpenGraph image rendering API** and **MCP Server** (native **Streamable HTTP** + local **stdio** bridge) powered by `@resvg/resvg-wasm` + static typography on Cloudflare Edge (~100ms edge latency, zero Puppeteer, zero AI text typos).

- **Try Free in Browser (Render 3 of Your Own Headlines, No Signup, No API Key):** https://locafact.com/workflows?utm_source=github_mcp#try3
- **Unlock Watermark-Free Pack ($39 once · 3,000 watermark-free renders total · Credits never expire · No monthly refill):** https://locafact.com/pricing?utm_source=github_mcp
- **Live Template Studio:** https://locafact.com/?utm_source=github_mcp
- **Streamable HTTP MCP Endpoint:** `https://locafact.com/mcp`
- **API & MCP Docs:** https://locafact.com/docs?utm_source=github_mcp

> **Zero-Auth Free Preview:** Free previews (up to 50 watermarked renders/month) require **no API key and no signup** — connect straight to `https://locafact.com/mcp` and start calling tools immediately. `LOCAFACT_API_KEY` (or an `Authorization: Bearer ...` header) is only needed for watermark-free production renders.

## Option 1: Remote Streamable HTTP (Zero Local Install)

### Claude Desktop, Cursor & Windsurf

Connect directly to the Cloudflare Edge MCP endpoint:

```json
{
  "mcpServers": {
    "locafact-render": {
      "url": "https://locafact.com/mcp"
    }
  }
}
```

### VS Code (`.vscode/mcp.json`)

```json
{
  "servers": {
    "locafact-render": {
      "type": "http",
      "url": "https://locafact.com/mcp"
    }
  }
}
```

*Need watermark-free production renders? Add `"headers": { "Authorization": "Bearer YOUR_LOCAFACT_API_KEY" }` to the server config above.*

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

Optional environment variables (leave unset for zero-auth free previews):
- `LOCAFACT_API_KEY` — Only needed for watermark-free production renders (not required for free preview)
- `LOCAFACT_MCP_URL` — Override MCP endpoint (defaults to `https://locafact.com/mcp`)

## Available MCP Tools

1. **`list_templates`** — List all 14 commercial templates (OpenGraph cards, LinkedIn/IG 4:5 carousels, testimonials, changelogs, MRR milestone sparklines, certificates, promo banners, receipts, comparison cards) and their JSON parameters.
2. **`render_image`** — Render any template to crisp deterministic PNG or SVG on Cloudflare Edge WASM (`~100ms`). Paid renders return per-render HMAC-signed URLs (`wid` + `sig`) with zero raw API key exposure.
3. **`inspect_site_og`** — Audit any live website's OpenGraph, Twitter Card, and social preview metadata.

## Try on Directories

- [Official MCP Registry listing](https://registry.modelcontextprotocol.io/v0.1/servers?search=locafact) (Live)
- [mcpservers.org listing](https://mcpservers.org/servers/applecore2002-sketch/locafact-render-mcp) (Approved & Live)
- [awesome-cloudflare ecosystem](https://github.com/zhuima/awesome-cloudflare) (Merged & Live)

## Quick HTTP / HTML Usage

One-line dynamic OpenGraph image tag:

```html
<meta property="og:image" content="https://locafact.com/v1/img?template=og-saas&title=Your+Product&brand=example.com" />
```

## Pricing

- **Free Preview:** 50 watermarked previews/month, no signup, no API key
- **One-Time Render Pack:** **$39 once · 3,000 watermark-free renders total · Credits never expire · No monthly refill** — https://locafact.com/pricing?utm_source=github_mcp
- **Monthly Subscriptions:** Starter $29/mo (3,000/mo, Batch API included) · Pro $79/mo (15,000/mo) · Scale $199/mo (60,000/mo)
