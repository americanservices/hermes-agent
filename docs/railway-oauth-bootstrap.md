# Railway OAuth Bootstrap

This fork adds a deployment-friendly MCP OAuth callback mode for Hermes.

Set these env vars in Railway:

```bash
API_SERVER_ENABLED=true
API_SERVER_HOST=0.0.0.0
API_SERVER_KEY=<strong-random-secret>
HERMES_HOME=/data/hermes
HERMES_MCP_OAUTH_PUBLIC_BASE_URL=https://<your-railway-domain>
```

`API_SERVER_PORT` is derived from Railway's `PORT` automatically by `scripts/start-railway.sh`.

The deployed Hermes API server now accepts MCP OAuth callbacks at:

```text
/mcp/oauth/callback/<server-name>
```

For a Takeoff remote MCP server named `takeoff`, manual bootstrap is:

```bash
hermes mcp add takeoff --url https://mcp.metaltakeoff.com/mcp --auth oauth
```

Hermes will print the authorization URL. Complete the Takeoff login in your browser.
The OAuth redirect lands back on the deployed Railway service instead of `127.0.0.1`,
and Hermes stores the resulting tokens in `${HERMES_HOME}/mcp-tokens/`.
