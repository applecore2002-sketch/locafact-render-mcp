# LocaFact Render MCP Playbook

Use `locafact-render` (`https://locafact.com/mcp`) for deterministic SVG-to-PNG card rendering and OpenGraph URL audits:
1. Always call `list_templates` first to inspect all 14 template IDs and exact parameter keys.
2. Call `render_image` for repeatable branded PNG cards (zero auth needed for free watermarked previews; set `LOCAFACT_API_KEY` for watermark-free renders).
3. Call `inspect_site_og` to score any public URL's OpenGraph/Twitter Card tags.
