# Webshare MCP AI Agent Starter (`https://mcp.webshare.io/`) — Claude Code, Cursor, Windsurf & Cline

[![10 Free Proxies](https://img.shields.io/badge/Free_Tier-10_Proxies_(No_Card)-10b981?style=for-the-badge)](https://www.webshare.io/?referral_code=dwphcnxprp56)
[![MCP Remote HTTP](https://img.shields.io/badge/Official_MCP-Streamable_HTTP_(io.webshare%2Fmcp)-38bdf8?style=for-the-badge)](https://mcp.webshare.io/)
[![36 Official Tools](https://img.shields.io/badge/Tools-36_Proxy_%26_Account_Tools-8b5cf6?style=for-the-badge)](./PROMPTS.md)
[![Optional Private AI MCP](https://img.shields.io/badge/Dual_MCP-Venice_AI_(%2B%2410_Credits)-e11d48?style=for-the-badge)](https://venice.ai/chat?ref=BP-eH2)

**Zero-install Model Context Protocol (MCP) starter template connecting Claude Code, Cursor, Windsurf, Cline, and Claude Desktop directly to Webshare's official hosted remote MCP server (`https://mcp.webshare.io/`) — powered by 10 FREE permanent proxies (no credit card required).**

No local Node/Python MCP wrapper to compile or maintain. Connect via Streamable HTTP + secure OAuth 2.0 in 30 seconds and let your coding agent inspect proxy health, pull credentials, diagnose bandwidth/error spikes, manage IP authorizations, and refresh failing proxies with natural language.

---

## Step 1 (15 Seconds): Start Free or Switch From $8/GB Enterprise Proxies to ~$6/mo Static US ISP

Before authenticating the remote MCP server, open your Webshare account:

- **Production Scrapers & AI Agents (Paid Tier):** Cut Bright Data / Oxylabs bills with **Static Residential US ISP (`~$6.00/mo`)**, **Datacenter (`$2.99/mo`)**, or **Rotating Residential (`$3.50/GB -> $1.40/GB`)** + up to **30% off annual billing**.
- **Zero-Risk Sandbox:** Test `https://mcp.webshare.io/` first with **10 FREE permanent datacenter proxies + 1 GB/mo (no credit card required)**.

👉 **[Start on Webshare — Static US ISP (~$6/mo) or 10 Free Proxies](https://www.webshare.io/?referral_code=dwphcnxprp56)** · **[Compare Official Pricing](https://www.webshare.io/pricing)**

*(Referral code: `dwphcnxprp56` — **tip:** pause ad-blockers briefly while signing up so account tracking stays intact.)*

> **Upfront Disclosure ($0 Extra Cost to You):** Signing up through **[this link](https://www.webshare.io/?referral_code=dwphcnxprp56)** gives you the exact same pricing and free tier as Webshare's public site while supporting maintenance of these open-source MCP & Python scraping templates at **$0 extra cost to you**.

---

## Official Remote MCP Server Specifications

| Property | Verified Official Value |
| :--- | :--- |
| **Remote Endpoint** | `https://mcp.webshare.io/` |
| **Transport** | Streamable HTTP (hosted remote MCP — zero local server install) |
| **MCP Registry ID** | `io.webshare/mcp` |
| **Authentication** | OAuth 2.0 browser sign-in (no manual API key pasting required) |
| **Default Security Scope** | Read-only by default (`proxy:read`, `account:read`, `billing:read`) |
| **Opt-In Write Scope** | Explicit opt-in for write operations (`proxy:write`, etc. — e.g., `refresh_proxy_list`, proxy replacement, IP allowlists) |
| **Access Revocation** | Revoke anytime in Webshare Dashboard → **Integrations → Connected Apps** |

---

## 36 Official Webshare MCP Tools Overview

Webshare's hosted MCP server exposes **36 official tools** grouped across three operational domains:

1. **Proxy Pool, Diagnostics & Lifecycle (`proxy:read` / opt-in `proxy:write`)**
   - Inspect active proxies, countries, ports, and credentials (`list_proxies`)
   - Audit request volume & data usage across date ranges (`get_bandwidth_stats`)
   - Diagnose HTTP/proxy failures and error spikes (`get_error_stats`)
   - Inspect proxy configuration and refresh/replace failing proxies (`refresh_proxy_list` & replacement tools — requires opt-in write scope)
2. **IP Authorizations & Security**
   - List and update authorized server/client IP addresses safely without opening the dashboard
3. **Account, Plans & Billing (`account:read`, `billing:read`)**
   - Inspect active subscription tiers, renewal utilization, billing history, and catalog pricing ($0 Free Tier, $2.99/mo Datacenter, $6.00/mo Static US ISP, $3.50/GB -> $1.40/GB Rotating Residential)

---

## Quick Setup by AI Coding Client

### 1. Claude Code (1-Line CLI Setup)

Exit any running Claude Code session, then add the remote HTTP MCP server:

```bash
# Project-scoped (current workspace)
claude mcp add --transport http webshare https://mcp.webshare.io/

# OR global across all projects
claude mcp add --scope user --transport http webshare https://mcp.webshare.io/
```

Then start Claude Code, run `/mcp`, select **`webshare`**, and click **Authenticate** to finish OAuth sign-in in your browser.  
*(Ready-to-run shell script: [`configs/claude-code-setup.sh`](./configs/claude-code-setup.sh))*

---

### 2. Cursor, Windsurf & Cline (JSON Config)

Copy [`configs/cursor-mcp.json`](./configs/cursor-mcp.json) into `.cursor/mcp.json` (project), `~/.cursor/mcp.json` (global), or your Windsurf / Cline MCP configuration file:

```json
{
  "mcpServers": {
    "webshare": {
      "url": "https://mcp.webshare.io/"
    }
  }
}
```

Restart your IDE, open MCP settings, and complete the OAuth prompt.

---

### 3. Claude Desktop / Claude.ai (Custom Connector — Zero Config Files)

1. Open **Settings → Customize → Connectors** (or **Add custom connector**).
2. Enter Name: `Webshare`
3. Paste URL: `https://mcp.webshare.io/`
4. Click **Add** and authorize your Webshare account via OAuth (choose read-only or opt-in write scopes).

---

## Optional Dual-MCP Private Stack: Webshare Proxies + Venice AI (`@veniceai/mcp-server`)

Pair Webshare's remote proxy MCP server with **[Venice AI's official `@veniceai/mcp-server`](https://titanguard132.github.io/venice-ai-private-guide/venice-mcp-server-setup.html)** for a 100% privacy-first scraping + zero-data-retention AI agent stack (TEE/E2EE, 200+ uncensored & frontier models, Flux/Kling/Veo Studio):

- **Claim +$10 Free Venice Pro & API Credits (vs. $0 Direct):** **[`https://venice.ai/chat?ref=BP-eH2`](https://venice.ai/chat?ref=BP-eH2)**  
  *(Attribution tip: clicking `?ref=BP-eH2` redirects cleanly to `/chat/agent` — **stay in the same browser tab** and pause ad-blockers briefly while signing up & upgrading to Pro so your **+$10 bonus credits** attach at **$0 extra cost**.)*

Use [`configs/dual-mcp-webshare-venice.json`](./configs/dual-mcp-webshare-venice.json):

```json
{
  "mcpServers": {
    "webshare": {
      "url": "https://mcp.webshare.io/"
    },
    "venice": {
      "command": "npx",
      "args": ["-y", "@veniceai/mcp-server"],
      "env": {
        "VENICE_API_KEY": "YOUR_VENICE_API_KEY"
      }
    }
  }
}
```

---

## Example Prompts for Your AI Coding Agent

Once connected, paste any of these directly into Claude Code, Cursor, Windsurf, or Claude Desktop (see all **10 copy-paste workflows** in **[`PROMPTS.md`](./PROMPTS.md)**):

1. *"Use `list_proxies` to summarize my active Webshare proxies by country and generate a `.env` block + Python `requests` snippet for `p.webshare.io:80`."*
2. *"Call `get_bandwidth_stats` and `get_error_stats` for the past 7 days, highlight any spike in proxy failures, and estimate when I'll hit my monthly bandwidth limit."*
3. *"Check which proxy entries have elevated errors using `get_error_stats`, explain the likely cause, and prepare a safe `refresh_proxy_list` plan before executing any write action."*
4. *"Audit my current Webshare plan utilization and compare what it would cost to add Static US ISP or Rotating Residential proxies."*

---

## Companion Open-Source Resources

- **10 Copy-Paste Agent Workflows:** [`PROMPTS.md`](./PROMPTS.md)
- **Python / Playwright / Scrapy / Crawl4AI / LangChain + 1-Click Google Colab Proxy Rotator:** https://github.com/TitanGuard132/free-proxy-rotator-python-playwright
- **Interactive Proxy Cost Savings Calculator (Webshare vs. Bright Data / Oxylabs / Decodo):** https://titanguard132.github.io/webshare-proxy-guide/
- **Venice AI `@veniceai/mcp-server` Setup Guide (+$10 Pro/API Credits):** https://titanguard132.github.io/venice-ai-private-guide/venice-mcp-server-setup.html
