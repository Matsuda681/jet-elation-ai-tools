# Jet Elation AI Tools — Launch Kit

Ready-to-use copy for launching the eleven-Actor MCP server to AI-agent users.

The repo is prepared for GitHub account `Matsuda681`. Update the name if you publish under a different account.

---

## X / Twitter post

```text
I gave Claude and Cursor eleven new tools with one MCP connection:

• 3D asset search (Poly Haven, ambientCG, Sketchfab)
• Token safety (EVM + Solana)
• Public EVM RPC benchmarking
• SVG icons and brand logos
• WCAG color palettes and Tailwind design tokens
• Supply-chain hazard alerts
• Startup name availability
• CC0 museum art (The Met, Cleveland, AIC)
• Business-day, T+N settlement, and ECB FX
• Steam Deck deals, players, and ProtonDB
• Drone preflight weather and space-weather safety

One URL, Apify OAuth, plain JSON.

https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator

#MCP #AIAgents #Apify #BuildInPublic
```

---

## LinkedIn post

```text
Most AI agents can reason. Few can retrieve a licensed 3D model, check a token for a honeypot,
find a brand-safe SVG, or tell you which flood is near your supplier.

I packaged eleven Apify Actors into one MCP server:

1. 3D Asset Search — Poly Haven, ambientCG, Sketchfab, with CC0/commercial flags and direct download URLs
2. Token Safety Checker — EVM and Solana honeypot, rug-pull, mint authority, LP lock, holder concentration
3. Public RPC Benchmark — latency, ChainID, block lag, gas price, archive support, per-chain rank
4. SVG Icon Search — Iconify, SVGL, Simple Icons, with React TSX and license signals
5. Supply Chain Risk Monitor — USGS, NASA EONET, GDACS hazards near your sites
6. Startup Name Checker — domains, npm, PyPI, GitHub, GitLab, Bluesky
7. Public Domain Art Search — verified CC0 art from The Met, Cleveland Museum of Art, and the Art Institute of Chicago, with high-res and archival TIFF URLs
8. Business Day & FX — joint T+N settlement dates, UTC overlap, ECB rates
9. Steam Deck Deals — CheapShark prices, live Steam players, ProtonDB tiers, Deck Value Score
10. Drone Flight Safety — winds at 10/80/120 m, gusts, rain, visibility, daylight, NOAA Kp
11. WCAG Design System — Tailwind 50-950 scales, accessible text/link colors, font pairings, CSS variables

One MCP URL. Apify OAuth. Structured JSON.

If you are building agents for 3D, crypto, design systems, or operations, I would love your feedback.

#AIAgents #MCP #Automation #Apify #DeveloperTools
```

---

## Reddit post

Use only in communities where self-promotion is allowed, and participate in the discussion first.

**Title**

```text
I built one MCP server that gives agents 3D asset search, token safety, SVG icons, supply-chain hazard alerts, startup name checks, and CC0 museum art search
```

**Body**

```text
I kept running into the same pattern: an agent needs one specific data source, and I end up wiring another API, another schema, another auth flow.

So I packaged eleven Apify Actors behind one MCP endpoint:

- 3D asset search across Poly Haven, ambientCG, and Sketchfab
- EVM/Solana token safety checks
- Public EVM RPC benchmarking
- SVG icon and brand-logo search
- WCAG color palettes, Tailwind scales, and design-system tokens
- Natural-hazard proximity for supply chains
- Startup name/domain/registry availability
- CC0 public-domain art from The Met, Cleveland Museum of Art, and the Art Institute of Chicago
- Joint business days, T+N settlement, UTC overlap, and ECB FX
- Steam Deck deals with live players, reviews, and ProtonDB tiers
- Drone preflight weather, wind, daylight, and NOAA space weather

The combined MCP URL is:

https://mcp.apify.com?tools=jet_elation/unified-3d-pbr-asset-search,jet_elation/multichain-token-safety-auditor,jet_elation/multichain-public-rpc-benchmarker,jet_elation/unified-svg-icons-and-brand-logos,jet_elation/global-hazard-supply-chain-radar,jet_elation/startup-brand-domain-registry-auditor,jet_elation/cc0-public-domain-museum-art-hub,jet_elation/global-business-day-fx-settlement,jet_elation/steam-deck-deals-and-players-hub,jet_elation/uav-drone-preflight-weather-gps-safety,jet_elation/wcag-design-system-token-generator

It uses Apify OAuth, returns structured JSON, and every Actor uses limited permissions. Pricing is pay-per-event.

I would appreciate feedback on the tool boundaries and prompts. What would you want an agent to do with these?
```

---

## dev.to / Medium tutorial outline

**Title**

```text
Give Claude and Cursor Eleven Apify Tools with One MCP Connection
```

**Sections**

1. **The problem** — agents need tools, but every tool adds auth, schema, and context overhead.
2. **The eleven tools** — 3D assets, token safety, RPC benchmarks, SVG icons, WCAG design tokens, supply-chain hazards, startup names, CC0 museum art, business-day/FX, Steam Deck deals, drone safety.
3. **Setup** — add the combined MCP URL, complete Apify OAuth, list the tools.
4. **Example 1: 3D asset retrieval** — find a CC0 chair, open the glTF URL in Blender.
5. **Example 2: token safety** — check an EVM token before a swap.
6. **Example 3: React icon** — get the Stripe logo as a TSX component.
7. **Example 4: supply-chain risk** — find hazards near Tokyo Port and Rotterdam.
8. **Example 5: startup name** — check a name across domains, npm, PyPI, and GitHub.
9. **Example 6: museum art** — find a CC0 ukiyo-e print with a print-ready high-res URL.
10. **Cost control** — state pricing, use `maxTotalChargeUsd`, limit input fields.
11. **Links** — the MCP URL, the Actor pages, and the GitHub repo.

---

## 30-second demo script

```text
[0:00] "I need a CC0 wooden chair 3D model with a commercial license and a direct glTF download."
[0:05] Show the agent calling jet_elation--unified-3d-pbr-asset-search.
[0:12] Show the JSON: license CC0, commercialUseAllowed true, downloads[0].url.
[0:18] Open the glTF URL in Blender.
[0:24] "Same connection also checks tokens, finds SVG logos, monitors supply-chain hazards, checks startup names, and finds CC0 museum art."
[0:30] Show the combined MCP URL on screen.
```

---

## Launch checklist

- [ ] Create the public GitHub repository and push `README.md`, `server.json`, and the MCP config.
- [ ] Confirm `server.json` uses the `Matsuda681` namespace.
- [ ] Publish to the Official MCP Registry.
- [x] mcp.so skipped: paid-only ($39).
- [x] Glama auto-imports from the Official Registry; claim the listing when it appears.
- [ ] Post the X/LinkedIn copy.
- [ ] Write the dev.to tutorial.
- [ ] Share in relevant Reddit/Discord communities where self-promotion is allowed.
- [ ] Ask eleven agent developers for feedback.
- [ ] Check MCP tool usage and Actor quality after one week.
