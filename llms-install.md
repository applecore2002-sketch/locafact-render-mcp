# Installing LocaFact Render MCP in Cline

LocaFact Render provides deterministic SVG-to-PNG image rendering (14 templates) and OpenGraph auditing via Streamable HTTP (`https://locafact.com/mcp`) with zero-auth free previews (no signup or API key required to start).

## Option A — Remote Streamable HTTP (Recommended, Zero Dependencies)

Add to Cline MCP settings (`cline_mcp_settings.json`):

```json
{
  "mcpServers": {
    "locafact-render": {
      "url": "https://locafact.com/mcp",
      "transportType": "streamableHttp"
    }
  }
}
```

## Option B — Local Stdio Bridge (Node.js 18+)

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

Optional: pass `LOCAFACT_API_KEY` only for watermark-free production renders (leave unset for free previews).
