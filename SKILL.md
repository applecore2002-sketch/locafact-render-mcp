---
name: locafact-render
description: Render deterministic SVG-to-PNG images and audit a site's Open Graph tags through the hosted LocaFact Render MCP server at https://locafact.com/mcp. Use when a user wants a template-based image (14 templates, no generative photography) or an OG tag check.
---

# LocaFact Render MCP

Remote, streamable-HTTP MCP server. Nothing to install locally.

- Endpoint: `https://locafact.com/mcp`
- Website: https://locafact.com/
- Source: https://github.com/applecore2002-sketch/locafact-render-mcp
- Version: 1.0.0 · License: MIT

## When to use this skill

- The user wants an image produced from a fixed template (social card, quote card, data card, etc.).
- The user wants to check what a URL declares in its Open Graph / social meta tags.
- The user asks which templates exist before choosing one.

Do not use this skill for photorealistic or generative imagery — the server renders
deterministic SVG templates only.

## Connect

Claude Code:

```bash
claude mcp add --transport http locafact-render https://locafact.com/mcp
```

Cursor (`.cursor/mcp.json`):

```json
{
  "mcpServers": {
    "locafact-render": { "url": "https://locafact.com/mcp" }
  }
}
```

Gemini CLI (`gemini-extension.json`):

```json
{
  "name": "locafact-render",
  "version": "1.0.0",
  "mcpServers": {
    "locafact-render": { "httpUrl": "https://locafact.com/mcp" }
  }
}
```

## Tools

Read the tool schemas the server exposes for exact parameter names and types; do not
guess field names.

### `list_templates`

Lists the 14 available templates and the inputs each one expects. Call this first
whenever the user has not named a specific template.

### `render_image`

Renders a template to an image.

1. Call `list_templates` and pick a template that matches the request.
2. Collect the template's required inputs from the user; ask instead of inventing values.
3. Call `render_image` with the template and inputs.
4. Return the resulting image (PNG or SVG) or its URL, exactly as the server returns it (paid image URLs use per-render HMAC signatures with `wid` + `sig` and contain no raw API keys).

### `inspect_site_og`

Fetches a page URL and reports the Open Graph / social meta tags it declares. Use it to
verify what a link preview will show before or after rendering a card. Only report what
the tool returns — do not infer missing tags.

## Limits (state these honestly when relevant)

- Deterministic SVG templates only — no generative photography, no AI image synthesis.
- Output formats: PNG and SVG only.
- Fonts: Inter and JetBrains Mono only. Other typefaces are not available.
- 14 templates total.

## Pricing

Confirm current terms at https://locafact.com/ before quoting them as final.

- Free: up to 50 watermarked renders per month, no API key required.
- $39 once: 3,000 watermark-free renders total. Credits never expire. No monthly refill.
- Starter: $29/mo for 3,000 renders per month.
- Pro: $79/mo for 15,000 renders per month.
- Scale: $199/mo for 60,000 renders per month.

## Credentials

- Never write, invent, embed, or echo an API key in code, config, or chat output.
- If a paid tier is needed, ask the user to supply their own key through their own MCP
  client configuration.
- Do not claim usage statistics, latency numbers, or customer counts; none are verified here.
