# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Primary: the AI assistant an engineer asks during an incident, which queries
Toise through MCP; behind it, the on-call engineer or SRE who needs to know
what changed in the infrastructure just before the alert. GraphQL and the debug
UI serve humans and demos at the edge.

Secondary: people who write or connect an OpenTelemetry producer to Toise, and
open-source contributors.

## Product Purpose

toise.dev presents Toise, an open-source (Apache 2.0) server that keeps a live,
rewindable graph of an infrastructure (what exists, how it connects, how that
changed) and serves it over GraphQL and MCP. The site carries the homepage, the
release blog and the user documentation (MkDocs, published under `/docs/`).

The site succeeds when a visitor:
- understands what Toise does, even without installing it;
- installs it (`curl -fsSL https://toise.dev/install.sh | sh`) or downloads a
  release.

## Positioning

Populated from telemetry rather than curated by hand like a CMDB, and readable
at any past instant as well as the present. Toise supplies the change evidence
(`change_digest`, grouped and unranked); the assistant or the engineer names
the cause. Toise never claims to find the cause itself.

## Operating Context

Read during or after an incident, and while evaluating a brick for an
open-source observability stack (OpenTelemetry, VictoriaMetrics, Grafana, Loki,
Tempo). The framing is global, not European. Producers are any OpenTelemetry
source that emits entity events; the Sensor Factory agent is one example. Visitors arrive from GitHub, search and the release blog.

## Capabilities and Constraints

- Static site on GitHub Pages, no build step: `index.html` with inline CSS and
  JS, blog under `blog/`, docs deployed from the toise repository by its
  workflow. `scripts/check-site.py` and `scripts/build-blog-index.py` guard and
  build the site.
- English only.
- GoatCounter (site `toise`) on every page, with `/assets/track.js` counting
  links, buttons and FAQ openings; new pages keep both tags.
- Status is exploratory and pre-1.0, with a release most weeks; the data model
  and APIs can still change, each change stated in the changelog.

## Brand Commitments

- Name: Toise. Initiated and primarily maintained by Sensor Factory; the
  Sensor Factory mention is an invitation, not a pitch.
- Voice: factual and calm. Nothing false, nothing self-deprecating; limits are
  stated positively ("your agent draws the conclusion"). Marketing copy, not a
  spec: no excess hedging.
- No mention of AI authorship anywhere on the site or in its commits.
- No customer names.
- Existing assets: `logo-full.svg`, `logo-mark.svg`, `logo-mark-dark.svg`,
  `favicon.svg`, `assets/og-image.png`.

## Evidence on Hand

- Release history and figures from the CHANGELOG and the whats-new pages. A
  figure keeps its condition: at 10,000 hosts, 0.16.0 answers "what changed
  in the last hour" in 21 ms for a window holding only heartbeats, against
  7.5 s before; it is not a general query time.
- Real screenshot of the debug UI: `assets/debug-ui-changes.webp`.
- Runs in production at Sensor Factory, for several tenants: host model
  everywhere, network topology (switches, MAC tables) on one of them.
- Production volumes (about 25,000 live entities and 86,000 events a day
  across three tenants, measured 2026-12-14): available, pending Matthieu's
  approval to publish. Not approved.
- No testimonials, user counts, logos or benchmarks against other products:
  do not invent any.

## Product Principles

1. LLM-first: the assistant reading Toise through MCP is the primary reader,
   answering the on-call engineer's question, what changed before the alert.
2. Show the real thing (commands that run, real screenshots, measured figures).
3. Toise gives evidence, the reader concludes; never claim more.
4. Open source and moving fast is the proof; say it plainly.

## Accessibility & Inclusion

Target WCAG 2.2 AA: text contrast of at least 4.5:1, full keyboard navigation
with a visible focus, text alternatives for images and diagrams, structured
headings and labels, and animations that respect `prefers-reduced-motion`.
