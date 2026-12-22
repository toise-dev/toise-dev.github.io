---
name: Toise
description: The live, rewindable map of an infrastructure, told as a survey log.
colors:
  paper: "#faf7f2"
  paper-alt: "#f3eee4"
  card-light: "#fffdf9"
  ink: "#1a1a1a"
  muted: "#6b6259"
  line: "#e6ddd0"
  terracotta: "#b8593d"
  terracotta-deep: "#9c4631"
  link: "#a94f35"
  night: "#0a1024"
  night-card: "#12141c"
  night-border: "#2a2d3a"
  light-text: "#f4efe6"
  light-muted: "#b9b3c9"
  night-link: "#d9825f"
  alert-red: "#c93a3f"
typography:
  display:
    fontFamily: "system-ui, -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, sans-serif"
    fontSize: "40px"
    fontWeight: 700
    lineHeight: 1.2
  headline:
    fontFamily: "system-ui, -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, sans-serif"
    fontSize: "2rem"
    fontWeight: 650
    lineHeight: 1.3
    letterSpacing: "-0.01em"
  title:
    fontFamily: "system-ui, -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, sans-serif"
    fontSize: "1.25rem"
    fontWeight: 650
    lineHeight: 1.3
    letterSpacing: "-0.01em"
  lead:
    fontFamily: "system-ui, -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, sans-serif"
    fontSize: "1.2rem"
    fontWeight: 400
    lineHeight: 1.6
  body:
    fontFamily: "system-ui, -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, sans-serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: 1.6
  label:
    fontFamily: "system-ui, -apple-system, BlinkMacSystemFont, Segoe UI, Roboto, sans-serif"
    fontSize: "0.85rem"
    fontWeight: 400
    lineHeight: 1.5
  mono:
    fontFamily: "ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas, monospace"
    fontSize: "0.9rem"
    fontWeight: 400
    lineHeight: 1.6
rounded:
  tag: "4px"
  control: "8px"
  card: "12px"
  terminal: "16px"
  pill: "999px"
spacing:
  gutter: "24px"
  section-mobile: "64px"
  section-desktop: "96px"
  max-width: "1240px"
components:
  button-primary:
    backgroundColor: "{colors.terracotta}"
    textColor: "#ffffff"
    rounded: "{rounded.control}"
    padding: "0 24px"
    height: "44px"
  button-primary-hover:
    backgroundColor: "{colors.terracotta-deep}"
  button-secondary-night:
    backgroundColor: "transparent"
    textColor: "{colors.light-text}"
    rounded: "{rounded.control}"
    padding: "0 24px"
    height: "44px"
  card:
    backgroundColor: "{colors.card-light}"
    textColor: "{colors.ink}"
    rounded: "{rounded.card}"
    padding: "24px"
  terminal:
    backgroundColor: "{colors.night-card}"
    textColor: "{colors.light-text}"
    typography: "{typography.mono}"
    rounded: "{rounded.card}"
    padding: "20px"
  chip-mono:
    backgroundColor: "{colors.card-light}"
    textColor: "{colors.ink}"
    typography: "{typography.mono}"
    rounded: "{rounded.pill}"
    padding: "6px 14px"
  status-pill-now:
    backgroundColor: "{colors.terracotta}"
    textColor: "#ffffff"
    rounded: "{rounded.card}"
    padding: "2px 8px"
---

# Design System: Toise

## Overview

**Creative North Star: "The Survey Log"**

A toise is a surveyor's measure, and the site reads like the register a
surveyor keeps: every thing has a place and a date, every entry is a measured
fact, and any past page can be read again. The page is warm paper with dark
ink and one annotation colour, terracotta, which marks what changed, what is
current, or what to do next. Nothing on the page is decoration: diagrams are
real topologies, the terminal runs real commands, the screenshot is the real
debug UI.

The night belongs to the incident. The hero, the terminal and the closing band
sit on a blue-black night where the alert fires and the replay runs; the rest of
the page is the day after, on paper, where the reader understands what
happened. Moving between the two is the story of the product.

Rejected: the generic dark SaaS landing (gradient glows, starfields, glass
cards), stock illustration, fake dashboards, invented metrics, testimonials or
logos, and anything that suggests Toise names the cause by itself.

**Key Characteristics:**
- Two grounds: warm paper for understanding, blue-black night for the incident.
- One accent, terracotta, used as an annotation, never as a fill for large areas.
- Flat surfaces separated by hairlines and tone, not shadows.
- System fonts, monospace for anything a machine reads or prints.
- Motion that replays a timeline, always paused off screen and off for reduced motion.

## Colors

A paper-and-ink palette with a single terracotta annotation, mirrored by a
night palette for incident scenes.

### Primary
- **Surveyor's Terracotta** (#b8593d): primary buttons, the current roadmap
  step, lit timeline ticks, graph hosts, the FAQ toggle sign, focus rings.
  **Surveyor's Terracotta Deep** (#9c4631) is its hover.
- **Ledger Link** (#a94f35): link text on paper. Terracotta itself is 4.33:1 on
  paper, below AA for text, so links use this darker tone (5.1:1).

### Neutral
- **Paper** (#faf7f2) is the page ground; **Paper Alt** (#f3eee4) alternates
  sections; **Card** (#fffdf9) lifts cards and figures by tone alone.
- **Ink** (#1a1a1a) for text; **Muted Umber** (#6b6259, 5.59:1 on paper) for
  secondary text and captions; **Hairline** (#e6ddd0) for every border on paper.
- **Night** (#0a1024) is the incident ground; **Night Card** (#12141c) and
  **Night Border** (#2a2d3a) build terminals and dark cards; **Night Text**
  (#f4efe6), **Night Muted** (#b9b3c9) and **Night Link** (#d9825f, 6.57:1) are
  their text tones.

### Tertiary
- **Alert Red** (#c93a3f): only for the alert itself (the failing node, the
  refused writes, the alert glow). Never for UI chrome or emphasis.

### Named Rules
**The One Annotation Rule.** Terracotta is the only saturated colour on paper. If
a second colour is needed to explain something, it is a tone of umber or ink,
not a new hue.

**The Red Means Alert Rule.** Red appears only where something is failing in the
story. A red button, badge or heading is a bug.

## Typography

**Display, Body and Label Fonts:** the system stack (system-ui, -apple-system,
BlinkMacSystemFont, Segoe UI, Roboto, sans-serif). No web font is loaded; the
page reads like the reader's own tools.
**Mono Font:** ui-monospace, SFMono-Regular, Menlo, Monaco, Consolas,
monospace, for commands, entity types, keys, identities and table data.

### Hierarchy
- **Display** (700, 40px desktop, 30px phone, 1.2, balanced wrap): the hero
  headline only, on night.
- **Headline** (650, 2rem, 1.3, -0.01em): one per section.
- **Title** (650, 1.25rem, 1.3, -0.01em): card and step titles; 1.1rem in feed
  cards.
- **Lead** (400, 1.2rem, 1.6, max 60ch): the single intro paragraph after a
  headline.
- **Body** (400, 1rem, 1.6): running text.
- **Label** (400, 0.85rem): captions, step labels (uppercase), table headers
  (0.8rem, uppercase, 0.04em).
- **Mono** (400, 0.9rem, 1.6): terminals and code; 13px in the hero terminal.

**The Machine Speaks Mono Rule.** Anything a reader would type or a machine would
print (a command, `host.software`, a key, an id) is set in mono. Prose never is.

## Layout

A single centred column of 1240px maximum with 24px gutters. Sections breathe
on a fixed rhythm: 96px of vertical padding on desktop, 64px at 768px and below.
Two-column grids (inventory, FAQ, feed cards) use 24 to 56px gaps and collapse
to one column under 700 to 900px. The hero runs 104px from the top with the
terminal beside the schema on wide screens and stacked on phones, where the
schema uses its own vertical SVG. Reading measure is capped at 60ch for lead
and notes.

Breakpoints in use: 480px, 699/700px, 768px, 900px, 1000px.

## Elevation & Depth

Flat. Surfaces separate by tone (paper, paper alt, card) and by 1px hairlines,
not by shadows. Two exceptions carry a shadow because they are objects laid on
the page: the debug UI screenshot in its browser frame and the conclusion card in
the hero.

**Shadow Vocabulary**
- `0 12px 34px rgba(26, 26, 26, 0.16)`: the browser-framed screenshot.
- `0 8px 24px rgba(26, 26, 26, 0.14), 0 2px 6px rgba(26, 26, 26, 0.08)`: the
  conclusion card.
- `0 1px 3px rgba(26, 26, 26, 0.05)` and `0 4px 12px rgba(0,0,0,0.02)`:
  near-invisible lift on the graph frame and cards.

**The Hairline Rule.** A new container gets a 1px Hairline border and a tonal
ground before it gets a shadow. A shadow means "this is a physical object on
the page".

## Shapes

Gently rounded and consistent: 12px for cards, figures, terminals on paper and
dark cards; 16px for the hero terminal; 8px for buttons and prompt chips; 4px
for inline code and small tags; fully rounded pills for mono chips and graph
toggles; circles for roadmap and timeline markers. Borders are 1px; the
roadmap track and diagram links are 2px. Dashed borders mean "beyond the
roadmap" and nothing else.

## Components

**Buttons.** Confident and plain. Primary: Terracotta ground, white text
(4.63:1), 8px radius, 44px tall, 24px horizontal padding, weight 600; hover
moves to Terracotta Deep. Secondary on night: transparent with a 50% Night Text
border, hover adds a 10% white wash. Small replay and icon buttons are 36px
with a Muted border. Focus is a 2px Terracotta outline offset 2px.

**Cards.** Tonal, not lifted: Card ground, Hairline border, 12px radius, 24px
padding; title in Title, text in Muted at 0.95rem.

**Terminal.** The signature surface: Night Card ground, Night Border, 12px
radius (16px in the hero), 20px padding, mono text in Night Text, a copy button
top right. Install commands wrap on phones but keep `--data-dir ./toise-data &`
unbroken.

**Chips and pills.** Mono chips: Card ground, Hairline border, pill radius, 6px
14px. Status pills: 0.75rem uppercase, 0.05em tracking; filled Terracotta for
now, Terracotta outline for next, Muted outline for done, dashed Muted for
beyond.

**FAQ.** Native `details` rows separated by Hairlines, summary at 650 and
1.1rem, a Terracotta plus that turns into a minus.

**Roadmap track.** A 2px Hairline track filled in Terracotta up to the current
step, circular markers per step state.

**Signature: the incident hero.** Night ground, a terminal where the agent asks
`change_digest`, a timeline with ticks lit in #6e2a17 as the replay passes
them, the topology schema, and the conclusion card that appears only after the
replay. The card says the agent drew the conclusion.

## Do's and Don'ts

### Do:
- **Do** use Ledger Link (#a94f35) for links on paper and Night Link (#d9825f)
  on night.
- **Do** keep one accent: Surveyor's Terracotta (#b8593d) for the thing that
  changed, the current step, or the next action.
- **Do** separate surfaces with a 1px Hairline (#e6ddd0) and a tonal ground.
- **Do** set commands, types, keys and ids in the mono stack.
- **Do** pause every animation off screen and disable it under
  `prefers-reduced-motion`; content stays visible without JavaScript.
- **Do** show real artefacts: working commands, the real debug UI, measured
  figures with their condition.

### Don't:
- **Don't** set body text in Terracotta on paper (4.33:1 fails AA).
- **Don't** use Alert Red (#c93a3f) outside the failing part of a story.
- **Don't** add drop shadows to cards; only objects laid on the page get one.
- **Don't** bring back gradient glows, starfields, VHS effects or glass cards.
- **Don't** load web fonts or icon packages.
- **Don't** use em dashes in copy. Release post titles
  are the one exception: "Announcing Toise X.Y.Z — title".
