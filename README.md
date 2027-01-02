# LocaFact Render MCP

[![Listed in Awesome MCP Servers](https://sagargupta.online/awesome-mcp-servers/badge.svg)](https://github.com/Sagargupta16/awesome-mcp-servers)

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-applecore2002-sketch-locafact-render-mcp-341fb002/badge.svg)](https://www.tensorblock.co/mcp/servers/github-applecore2002-sketch-locafact-render-mcp-341fb002)

[![Listed on mcpservers.org](https://mcpservers.org/badge.svg)](https://mcpservers.org/servers/applecore2002-sketch/locafact-render-mcp)

![LocaFact Render Edge API](https://locafact.com/v1/img?template=og-saas&badge=CLOUDFLARE+EDGE+MCP+SERVER&title=Deterministic+PNG+%26+OpenGraph+API+for+AI+Agents&subtitle=14+deterministic+templates+rendered+with+resvg-wasm+on+Cloudflare+Edge&brand=locafact.com&metricLabel=TEMPLATES&metricValue=14+READY)

Connect AI agents (Claude Desktop, Claude Code, Cursor, Windsurf, VS Code, Gemini CLI) to **LocaFact Render** (`https://locafact.com/mcp`) via native **Streamable HTTP** or the zero-dependency local **stdio** bridge in this repository. Agents can discover 14 deterministic SVG-to-PNG templates, render repeatable branded social/marketing cards with zero generative text typos, and audit any public website's OpenGraph & Twitter Card metadata.

- **Streamable HTTP MCP Endpoint:** `https://locafact.com/mcp`
- **Try Free in Browser (3 Custom Headlines, No Signup, No API Key):** https://locafact.com/workflows?utm_source=github_mcp&utm_medium=readme&utm_campaign=repo_topfold#try3
- **No-Code Bulk CSV / Spreadsheet → PNG ZIP (up to 100 rows in browser):** https://locafact.com/tools/csv-to-png-bulk?utm_source=github_mcp&utm_medium=readme&utm_campaign=csv_bulk · **Bulk Certificates (1600×1131 named by recipient):** https://locafact.com/tools/certificate-generator?utm_source=github_mcp&utm_medium=readme&utm_campaign=cert_bulk
- **Live Template Studio & Docs:** https://locafact.com/?utm_source=github_mcp&utm_medium=readme&utm_campaign=repo_topfold · https://locafact.com/docs?utm_source=github_mcp&utm_medium=readme&utm_campaign=repo_topfold
- **Pricing:** Free previews (`50 watermarked renders/month, no API key`) · **$39 one-time for 3,000 watermark-free renders, never expires (no monthly refill)** → https://locafact.com/pricing?utm_source=github_mcp&utm_medium=readme&utm_campaign=repo_topfold

### Zero-Key `curl` Smoke Test (No Account Required)

```bash
curl -sS -X POST https://locafact.com/v1/render \
  -H "Content-Type: application/json" \
  -d '{"template":"og-blog","format":"png","response":"binary","params":{"badge":"MCP PREVIEW","title":"Deterministic PNG Cards for AI Agents","subtitle":"Key-free preview via POST /v1/render","brand":"locafact.com","accent":"#6366f1"}}' \
  --output preview.png
```

> **Zero-Auth Free Preview:** Free previews (up to 50 watermarked renders/month; anonymous IP rate limit 60 renders/hour) require **no API key and no signup** — connect straight to `https://locafact.com/mcp` and start calling tools immediately. `LOCAFACT_API_KEY` (via `Authorization: Bearer ...` or `X-API-Key`) is only needed for watermark-free production renders.

## Option 1: Remote Streamable HTTP (Zero Local Install)

### Claude Desktop, Cursor & Windsurf

Connect directly to the hosted Cloudflare Edge MCP endpoint:

```json
{
  "mcpServers": {
    "locafact-render": {
      "url": "https://locafact.com/mcp"
    }
  }
}
```

### Gemini CLI Extension (Zero-Config Install)

Install directly via [`gemini-extension.json`](./gemini-extension.json):

```bash
gemini extensions install https://github.com/applecore2002-sketch/locafact-render-mcp
```

### Claude Code

```bash
claude mcp add --transport http locafact-render https://locafact.com/mcp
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

*Need watermark-free production renders? Add `"headers": { "Authorization": "Bearer YOUR_LOCAFACT_API_KEY" }` (or `"X-API-Key": "YOUR_LOCAFACT_API_KEY"`) to the server config above.*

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
- `LOCAFACT_API_KEY` — Optional key for watermark-free production renders (not required for free previews)
- `LOCAFACT_MCP_URL` — Override MCP endpoint (defaults to `https://locafact.com/mcp`)

## Available MCP Tools

| Tool | Behavior & Annotations | When to Use |
|---|---|---|
| **`list_templates`** | Read-only · Non-destructive · Idempotent · Closed-world · No auth · No quota | Call first to inspect all 14 built-in template IDs, pixel dimensions, and exact parameter keys before rendering. |
| **`render_image`** | Non-destructive · Closed-world · Records 1 render credit per call · Optional auth | Render a deterministic PNG from a template ID (`og-saas`, `og-blog`, `launch-card`, `testimonial-card`, `changelog-card`, `metric-milestone`, `linkedin-carousel`, `quote-card`, `ecommerce-promo`, `certificate-pro`, `invoice-receipt`, `comparison-vs`, `podcast-episode`, `job-card`). Returns a live PNG URL (HMAC-signed `wid` + `sig` on paid keys with zero raw API key exposure), HTML `og:image` meta tag, and optional inline base64 PNG (`include_base64: true`). |
| **`inspect_site_og`** | Read-only · Non-destructive · Idempotent · Open-world (HTTP GET/HEAD) · No auth · No quota | Audit any public HTTP/HTTPS URL for missing or broken OpenGraph and Twitter Card tags, receive a 0–100 Social Preview Score, and get a replacement `og-saas` preview URL. Enforces SSRF protection against localhost and private IP ranges. |

## Scope & Limits

- **Deterministic templates only:** Renders 14 fixed SVG-to-PNG templates via `@resvg/resvg-wasm` — not for photorealistic or generative AI imagery.
- **Bundled typography:** Inter (Regular, SemiBold, ExtraBold) and JetBrains Mono (Medium) only.
- **Security:** Paid image URLs use per-render HMAC signatures (`wid` + `sig`) and never embed raw API keys in shareable URLs or HTML snippets.

## Directories & Ecosystem

- [Official MCP Registry listing](https://registry.modelcontextprotocol.io/v0.1/servers?search=locafact) (Live)
- [mcpservers.org listing](https://mcpservers.org/servers/applecore2002-sketch/locafact-render-mcp) (Approved & Live)
- [awesome-cloudflare ecosystem](https://github.com/zhuima/awesome-cloudflare) (Merged & Live)

## Quick HTTP / HTML Usage

One-line dynamic OpenGraph image tag:

```html
<meta property="og:image" content="https://locafact.com/v1/img?template=og-saas&title=Your+Product&brand=example.com" />
```

## Pricing

- **Free Preview:** Up to 50 watermarked previews/month (anonymous rate limit 60 renders/hour per IP), no signup, no API key
- **One-Time Render Pack:** **$39 one-time for 3,000 watermark-free renders, never expires (no monthly refill)** — https://locafact.com/pricing?utm_source=github_mcp&utm_medium=readme&utm_campaign=repo_pricing
- **14-Day Refund Policy:** One-time purchase via Creem (no recurring subscription) — https://locafact.com/refund-policy

## License

[MIT](./LICENSE) © 2026 LocaFact
