# 10 Copy-Paste AI Agent Workflows for Webshare Official MCP (`https://mcp.webshare.io/`)

Ready-to-paste prompts for **Claude Code**, **Cursor**, **Windsurf**, **Cline**, and **Claude Desktop** once connected to the official Webshare remote MCP server (`io.webshare/mcp`).

> **Need a free proxy account first?** Claim **10 FREE permanent proxies + 1 GB/mo (zero credit card required)** at [https://www.webshare.io/?referral_code=dwphcnxprp56](https://www.webshare.io/?referral_code=dwphcnxprp56) (`dwphcnxprp56`).

---

## 1. Proxy Inventory & Country Breakdown (`list_proxies`)

```text
Use Webshare MCP tool `list_proxies` to list all my active proxies. Group them by country code, show total valid proxies, and tell me whether I have US/EU coverage ready for my scraping job. Mask the passwords in your summary.
```

## 2. 7-Day Bandwidth Burn Rate & Forecast (`get_bandwidth_stats`)

```text
Call `get_bandwidth_stats` for the past 7 days across my Webshare plans. Calculate my daily average MB/GB consumption, request count, and projected end-of-month usage so I know whether my current bandwidth quota will hold.
```

## 3. Error Spike Root-Cause Triage (`get_error_stats`)

```text
Run `get_error_stats` for the last 72 hours and correlate any elevated error counts with `get_bandwidth_stats`. Summarize the top failure patterns and recommend retry backoff or proxy rotation adjustments for my Python scraper.
```

## 4. Safe Proxy Pool Refresh Plan (`refresh_proxy_list` — Opt-In Write Scope)

```text
First check my current proxy pool via `list_proxies` and error trends via `get_error_stats`. Tell me how much refresh quota remains on my plan and ask for my explicit confirmation before calling `refresh_proxy_list`.
```

## 5. Auto-Generate `.env` & Playwright / Crawl4AI Scraper Config (`list_proxies`)

```text
Inspect my active Webshare proxy configuration using `list_proxies` and write a clean `.env.example` (never hardcode real secrets into git) plus a Playwright and Crawl4AI rotating proxy snippet using `http://p.webshare.io:80` and environment variables.
```

## 6. IP Authorization Security Audit (Read / Opt-In Write)

```text
Check my currently authorized IP addresses in Webshare. List every allowlisted IP, flag any unused or stale entries, and wait for my confirmation before adding or removing any authorized IP address.
```

## 7. Pre-Deploy Scraper Readiness Check (`list_proxies` + `get_bandwidth_stats` + `get_error_stats`)

```text
Before I deploy this crawler to production, run a 3-point Webshare pre-flight check using `list_proxies`, `get_bandwidth_stats`, and `get_error_stats`. Report a simple PASS/WARN/FAIL table covering proxy count, remaining monthly bandwidth, and recent error rate.
```

## 8. Plan & Cost-Efficiency Audit (Free vs. $2.99 Datacenter vs. $6 Static ISP vs. Residential)

```text
Inspect my active Webshare subscription plan, billing details, and recent usage via `get_bandwidth_stats`. Compare my real usage against Webshare's catalog pricing (Datacenter from $2.99/mo, Static Residential ISP from $6.00/mo, Rotating Residential $3.50->$1.40/GB) and suggest the lowest-cost tier that avoids throttling.
```

## 9. Multi-Region GEO QA Checklist (`list_proxies`)

```text
Use `list_proxies` to identify which countries are available in my Webshare account right now. Generate a pytest matrix or `curl` verification script that checks our landing page HTTP status and localized currency/language from each available proxy region.
```

## 10. Dual-MCP Private Research Workflow (Webshare MCP + Venice AI `@veniceai/mcp-server`)

*(Requires [`configs/dual-mcp-webshare-venice.json`](./configs/dual-mcp-webshare-venice.json) — claim +$10 free Venice Pro & API credits via [https://venice.ai/chat?ref=BP-eH2](https://venice.ai/chat?ref=BP-eH2), staying in the same tab after `/chat/agent`.)*

```text
1) Use Webshare `list_proxies` and `get_error_stats` to verify healthy rotating proxies for our data ingestion pipeline.
2) Use the Venice AI MCP server (zero-data-retention open-source model) to summarize the scraped technical documentation and draft an error-resilient scraper patch without sending proprietary specs to centralized cloud loggers.
```
