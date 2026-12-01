---
name: anti-slop-web-design
description: Design, build, rebuild, improve, debug, and verify polished websites and web app interfaces with production-grade craft and no generic AI look. Ask the theme concept first, read the project Taste profile, enforce anti-clutter, anti-cheap-gradient, and no-blue-click rules, and apply component-by-component anti-slop rules, GSAP/ScrollTrigger, Motion, Lenis, parallax, skeleton shimmer, visual feedback, Floating Pill, Command Palette, landing page anatomy, and modern web guidance. Use for new web experiences, redesigns, upgrades, substantial visual or functional improvements, and layout, motion, or neatness fixes.
---

# Anti-slop web design

Use this skill to create a new website, web app, or substantial web experience, including rebuilds, redesigns, restyles, and visual upgrades. The goal is a useful, distinctive interface grounded in the product, audience, content, and constraints—not a familiar template with decorative polish. Motion, loading states, and navigation patterns follow the same rule: they must earn their place. Recorded user taste outranks generic defaults, but never outranks legibility or correctness.

## Scope modes and fast path

Classify the request before running any checklist, and say which mode you chose.

| Mode | When | What runs |
|---|---|---|
| **Tweak** | One detail changes and the page organization stays (a label, spacing, button state, or a small bug) | Theme question only when visual identity is affected. Run anti-bug, anti-slop UI, anti-blue-default, and the relevant state checks. Skip intake, wireframes, and the full gate walk. |
| **Screen** | One new or redesigned screen or landing page | Full cycle: theme, brief, Taste profile, tokens, implementation, verification, audit. |
| **Flow** | Several linked screens with steps or branches | Full cycle on every path, plus shared ruler and cross-screen consistency checks. |

A narrow non-visual bug fix skips the theme question and all design gates. If a Tweak starts reorganizing the page or touching another screen, stop and promote it to Screen or Flow. Between two modes, use the larger one.

## Mandatory theme question for every create or rebuild

For any visual interface work—new build, rebuild, redesign, restyle, theme change, or substantial upgrade—ask the user first, in the user's language:

> "What theme concept will you use?"

Do not sketch, scaffold, pick colors, edit CSS, or write markup before the user answers or explicitly delegates the choice. For a narrow bug fix with no visual change, skip the question. If the answer is vague, ask one focused follow-up about mood, references, palette, typography, density, or motion; never substitute a generic default and call it a theme.

Record the answer as **Theme concept** in the brief and carry it into every implementation decision. If the user says "you decide," choose a specific theme concept, state it plainly, and record it instead of asking again.

## Efficient questions and delegation

- Ask one grouped batch of only blocking questions. Cap it at four; anything else becomes a recorded assumption. Do not re-ask what the brief, repository, or Taste profile already answers.
- Use the question tool with concrete options and the recommended option first. Without one, ask a numbered list and wait.
- A visual question is shown on a real piece of the screen, never only described.
- Missing asset, copy, data, or an opinion only the user has: ask. If the user allows a provisional piece, mark it provisional in the output and say what was left out.
- "You decide" is a real answer: make coherent choices, write them into the brief and Taste profile, and continue without repeating the question.
- If an answer opens a new doubt, ask once more; otherwise proceed.
- For new/full builds, use [project intake](references/project-intake.md) deep-dive question bank to cover business, audience, content, flows, branding, UX, accessibility, SEO, technical, and delivery details. Ask only relevant batches; record assumptions for non-blocking unknowns.

## Taste profile (integrated Taste skill)

Taste is the user's recorded preference, not a guess from trends. Read it before any visual decision; after every choice, rejection, or praise, record it. A recorded exception beats this skill's generic checklists, except where legibility or correctness is at stake.

### Where it lives

- Use `<project>/.deslop/taste.md` if it exists. Legacy `<project>/.deslop/gosto.md` is the same file; never rename or move it without asking.
- When a project has no Taste profile, run `scripts/init-taste.sh <project>` to create `.deslop/taste.md`, `.deslop/recipes.md`, and `.deslop/profile.md` from the bundled templates, then tell the user. Never write to the templates inside the skill folder.
- Precedence: `taste.md` → `recipes.md` → `profile.md` → this skill's checklists. An exception applies only inside its recorded scope; contrast, text size, and reading are never excepted.

### What to record

- **Screen roles:** one sentence per key screen: "This screen exists to ___. It is not the screen for ___." Ask; do not infer the role from a list of actions.
- **Choices:** what the user picked and why, with a date.
- **Rejections / vetoes:** what they rejected, e.g. exaggerated shadows, decorative switches, gradient headings, auto-playing motion.
- **Checklist exceptions:** the signal, exactly where it applies, and why. Outside that scope the signal counts again.
- **References the user brought:** what specifically they liked, not the whole reference site.

### How to use it

- Append one dated line per decision immediately: `- Choice — Home: preferred the annotated product view over a feature grid (2026-11-29)`.
- Ask before deciding; never replace a question with an assumption.
- Re-audit the final result as if someone else built it, then filter findings through `taste.md` exceptions. Your own design picks up slop without you noticing.
- Reopen an exception only when the user asks or an outside look finds a real usage problem.

## Theme recognition and layout literacy

Recognize any design theme by its observable qualities, not by memorizing a fixed list. Whether the user says editorial, minimal, Swiss/grid, brutalist, retro, luxury, playful, high-tech, rustic, cyberpunk, or a name you have never seen, translate it into: palette and contrast, type pairing, grid and alignment, density and whitespace, imagery and icon style, surface and elevation, motion, and the mood it should create. Map those qualities to concrete tokens in the brief. If the label is unclear or unfamiliar, ask for one reference and what the user likes about it; never infer everything from the name alone.

Read the existing interface before changing it. Inventory its layout system (columns, grid, gutters, alignment, max widths, breakpoints), information hierarchy, spacing scale, type scale, color roles, component vocabulary, and motion. For a rebuild or upgrade, keep what already works and replace only what conflicts with the brief or the chosen theme.

Judge layout and neatness with observable checks:

- **Hierarchy:** the primary action and reading order are obvious at a glance; headings, body, and supporting text have distinct, consistent roles.
- **Alignment and rhythm:** elements snap to a consistent grid, shared edges and baselines line up, and spacing follows a small repeatable scale instead of arbitrary gaps.
- **Grouping and density:** related items sit close, unrelated sections are separated, line lengths stay readable, and whitespace is deliberate rather than leftover space.
- **Consistency:** one icon style, one radius/elevation language, predictable buttons and states, and no orphaned, duplicated, or misaligned elements.
- **Fit:** no clipping, overlap, horizontal overflow, cramped controls, or awkward wrapping at narrow, medium, and wide viewports; respect safe areas and touch targets.
- **Coherence:** the result reads as one theme, not a collage of unrelated styles, unless the brief deliberately asks for that tension.

End with a short theme/layout audit: name the recognized theme, list the tokens and layout rules used, and flag any remaining mismatch.

## Anti-clutter: grid, text, imagery, and object layout

Clutter means the interface looks assembled from unrelated scraps: arbitrary gaps, competing alignments, mismatched object styles, or text and images fighting their containers. Treat it as a layout defect, not a matter of taste. Define the layout system as tokens before writing markup, then verify the rendered result at narrow, medium, and wide widths.

### Grid and containers

- Choose one layout grammar per page: column count, gutter, max width, container padding, and breakpoints. Define them as tokens or variables; every section uses them.
- Use grid for two-dimensional placement and flex for one-dimensional rows. Do not nest competing grids or use absolute positioning to patch a gap.
- Snap shared edges and baselines to the same grid lines. Equal-width siblings stay equal-width; deliberate asymmetry must be obvious and repeatable, not accidental.
- Take spacing from one small scale (for example 4/8/16/24/40/64). No magic margins, per-element offsets, or "looks about right" values.
- Check 320/360, 768, and 1440 px plus long-content cases. No overlap, clipping, orphaned row, horizontal scroll, or awkward empty column.

### Text

- Use one type scale with named roles (display, heading, body, caption). The same role means the same size, weight, line height, and tracking everywhere.
- Keep measure readable (roughly 45–75 characters); avoid full-width paragraphs, centered long copy, and lines that leave a single orphan word.
- Align text to the grid and left-align body copy by default. Use `<br>` only for an intentional break in short display text, never to fake columns or spacing.
- Reserve room for dynamic text: long labels, translations, missing data, and error messages must not push controls off-grid or overlap neighbors.
- Keep contrast adequate over every surface or image; no text trapped in a crop or hidden by an overlay.

### Imagery

- Declare aspect ratio or explicit dimensions for every image so the layout does not shift while loading.
- Use `object-fit` and a deliberate `object-position` focal point. No stretched faces, cut-off subjects, or random crops.
- Align image edges with the grid; keep radius, border, and image-to-caption spacing consistent. Do not mix square, circular, and free-size thumbnails unless the theme calls for it.
- Use real, purpose-bearing imagery with alt text; decorative images get empty alt. Serve responsive sources and lazy-load below the fold.
- Never make an image the only source of meaning for an adjacent control or label.

### Other objects (icons, buttons, cards, badges, media)

- Use one icon set, one stroke weight, one radius/elevation language, and one button height per size. The same object must look identical in every context.
- Take icon-to-label and label-to-edge gaps from the spacing scale; align icon and text baselines, not bounding-box tops.
- Group related objects tightly and separate unrelated groups with deliberate space. No floating badge, stray divider, or single-item card row without a reason.
- Define a small z-index scale and stacking context. No random z-index values or decorations that cover content or controls.
- Give every interactive object visible hover, focus, active, and disabled states with unchanged geometry; state changes must not move neighbors.

### Logo and brand mark: no emoji

- Never use an emoji, emoji sequence, or emoji glyph as a logo, brand mark, favicon, app icon, or section icon. Emoji render differently across platforms, break brand consistency, and cannot be tuned to the palette or stroke language.
- Use a real icon instead: an inline SVG/XML mark, an icon from the project's icon set, or a proper vector/raster asset. If no logo exists, draw a simple original SVG mark that fits the icon set; label it provisional when it is a stand-in awaiting the real asset.
- Treat the mark as part of the object system: one stroke weight, one grid, one radius language, aligned with adjacent wordmark text, with defined clear space and a minimum size.
- Make it accessible: `<svg role="img" aria-label="Brand name">` or `<img alt="Brand name">`; a decorative icon beside a visible wordmark gets `aria-hidden="true"`. Never rely on the emoji name to carry meaning.
- Check the mark in both themes, at favicon size, on light/dark surfaces, and at 360 px; it must stay legible and on-brand without color alone.

### No blue tap or hover flash

- Remove the browser default blue tap highlight and any blue click/hover flash: set `-webkit-tap-highlight-color: transparent` and avoid UA-default blue backgrounds, borders, or outlines on `:hover` and `:active`.
- Replace it with theme-colored states: a surface tint, accent border, opacity change, or transform from the design tokens. State changes must not move neighbors.
- Keep keyboard accessibility: `:focus-visible` must remain clearly visible, use the theme's accent or neutral at sufficient contrast, and keep constant geometry. Never delete focus styles just to remove the blue ring.
- Blue may appear only when the approved palette includes it and it has a deliberate role. It is never the default interaction color.
- Verify hover, active, focus, and touch states at 360/768/1440 px, in dark mode, and under `forced-colors` where a system ring replaces the theme ring.

### Neatness audit (before handoff)

Inspect the actual render, not only the code. Walk each check: (1) one grid token set, (2) shared edges aligned, (3) spacing from the scale, (4) text roles and measure consistent, (5) images undistorted with stable boxes, (6) object styles and states consistent, (7) no default blue interaction flash and visible theme focus, (8) no overflow, overlap, or clipping at 360/768/1440 and with long content. Fix every failure and name any check that could not be run.

## Anti-cheap gradients

A default purple→blue or rainbow mesh behind a heading is a slop signal, not identity. Gradients are allowed only when they carry meaning.

- Allowed: depth/shading on a real surface, state or progress encoding, a subtle directional light consistent with the theme, or a data scale. One gradient recipe for the whole product.
- Banned by default: gradient text on headings, glowing blobs behind the hero, multi-stop rainbow, gradient buttons on every CTA, glow-on-hover, "aurora" backgrounds, and gradients used to hide a weak palette.
- Constraints: at most two stops from the approved palette (plus a neutral), low chroma difference, no saturated mid-stop. Check contrast at every stop and on the final rendered text.
- If the theme genuinely calls for a gradient, record it in `taste.md` with its scope and reason before using it; outside that scope it stays banned.
- Flat color + one accent + deliberate whitespace beats a gradient that decorates nothing. Fix palette, type, and layout first.

## Modern web guidance

Use native platform features before adding libraries. Every dependency needs a concrete job and an owner.

- Semantic HTML first: landmarks, heading order, real buttons and links, associated labels, `aria-*` only when native semantics are insufficient. Visible `:focus-visible`, comfortable touch targets, and a keyboard order that follows reading order.
- Fluid layout with tokens: `clamp()` for type, container queries for component breakpoints, `:has()` for parent-state styling, CSS nesting for locality, `oklch()`/`color-mix()` for tonal variants from one palette. Media queries for page layout; containers for components.
- Adaptive preferences: `prefers-reduced-motion`, `prefers-color-scheme`, `prefers-contrast`, and `forced-colors` are designed for from the start, not patched later.
- Performance: `content-visibility: auto` on long below-fold sections, `loading="lazy"` and `decoding="async"` on images, AVIF/WebP with fallback, `font-display: swap` with a preload for the one critical font, passive wheel/touch listeners, transform/opacity-only animation, no layout reads inside scroll handlers. Watch LCP, INP, and CLS.
- Progressive enhancement: the page reads and works without JS; motion and smooth scrolling enhance, never gate content or the primary action.
- View Transitions API for genuine navigational changes when supported, with a static fallback. CSS transitions are enough for simple state changes.
- Verify in the browser at 360/768/1440, with long content, empty/loading/error states, keyboard only, and reduced motion on.

## Component system (all components, anti-slop by default)

Consult [component catalog](references/components.md) before building, upgrading, or auditing any component. Every component must be understood in four dimensions: **purpose**, **structure/content**, **states/behavior**, and **responsive/a11y**. Do not ship a component because it is common; ship it because the brief needs it.

### Global component rules

- **Inventory first:** identify all components present/needed (atoms, layout, navigation, content, forms, data, overlays, commerce, auth/system, specialized). Mark each as required, optional, or remove.
- **Complete states:** default, hover, focus-visible, active, disabled, loading, empty, error, success, selected, expanded/collapsed, read-only—as applicable. Missing states are defects.
- **Token-driven:** spacing, type, color, radius, shadow, z-index, motion come from recipes/tokens. No magic values or per-component visual dialects.
- **No dead/fake UI:** controls do real work; no placeholder links/buttons presented as final; no fake metrics/testimonials/logos.
- **Responsive and accessible:** 360/768/1440, long content, zoom, keyboard, screen reader name/role/state, WCAG AA contrast, 44px touch targets where applicable.
- **No slop signals:** no emoji logo/icon, no blue tap flash, no decorative gradients, no generic card grids/filler, no layout-shifting motion.

### Component families (build/audit expectations)

| Family | Common components | Anti-slop focus |
|---|---|---|
| **Atomic** | heading, text, link, button, icon, image, avatar, badge/tag/chip, divider, tooltip | Clear hierarchy, real labels/actions, accessible names, no decorative icons/badges, stable geometry. |
| **Layout/structure** | header/topbar, footer, section, container, grid, sidebar/drawer, split pane, sticky/floating bar | One grid/spacing scale, aligned edges, no overflow/collision, safe-area/z-index discipline. |
| **Navigation** | navbar, mega menu, breadcrumb, tabs, pagination, stepper, TOC, command palette, search, back-to-top/FAB | Current location obvious, keyboard reachable, no dead links, mobile fallback, no hidden critical nav. |
| **Content/presentation** | hero, card, feature block, testimonial, pricing, FAQ/accordion, carousel, gallery/lightbox, timeline, stats, empty state | Real content/proof, no filler sections, no fake social proof, purposeful motion, clear CTA path. |
| **Forms/input** | text/textarea, select/combobox, checkbox/radio/switch, date/time, upload, OTP, wizard, inline validation, search/filter/sort | Visible labels, specific errors, keyboard/manual entry, no data loss, accessible grouping and announcements. |
| **Data/management** | table/data grid, list, kanban, calendar, chart, KPI widget, notification/activity feed | Responsive data strategy, no color-only meaning, loading/empty/error states, bulk/action clarity. |
| **Overlays/feedback** | modal/dialog, drawer/sheet, dropdown/popover, toast/snackbar, alert/banner, progress/spinner/skeleton | Focus trap/restore, Escape/close behavior, honest feedback, no blocking critical flow, reduced-motion fallback. |
| **Commerce/transaction** | product card/listing, product detail, cart/mini cart, checkout/payment, order tracking/invoice | Clear price/stock/totals, no dark patterns, secure/trust cues honest, failure recovery, accessible controls. |
| **Auth/account/system** | login/register/reset/OTP, profile/user menu, settings, cookie consent/privacy, theme/language switcher | Clear auth states/errors, no hidden logout, privacy choices without dark patterns, preference persistence. |
| **Specialized** | rich text editor, chat, map, media player, drag-and-drop, file manager, permissions/roles UI | Keyboard alternatives, semantic output, fallbacks, privacy/perf care, no drag-only or media-only critical paths. |

## Landing page anatomy (only what the brief needs)

A landing page is a decision path, not a fixed stack of sections. Choose sections by the visitor's next question; cut anything that cannot answer a real objection.

1. **Hero, above the fold:** one concrete promise, one primary CTA, and one supporting line with specificity or evidence. Real product visual or a purposeful composition—no vague headline, no decorative gradient.
2. **Problem / stakes:** the situation the visitor recognizes, in their words, one idea per block.
3. **Solution / how it works:** 3–5 concrete steps or one annotated product view. Explain the mechanism, not features as adjectives.
4. **Benefits / capabilities:** benefit-led, grouped by user goal. If cards are used, they carry distinct content, not equal-sized filler.
5. **Proof:** real numbers, named customers with permission, or a demonstrable case. Never fabricated statistics, logos, or testimonials. If no proof exists, omit the section or use a live product detail.
6. **Objections:** pricing clarity, FAQ, comparison, security/privacy where relevant. No dark patterns or hidden cancel path.
7. **Final CTA and footer:** one repeated next step; footer holds navigation and legal essentials, not another pitch.

Rules: one primary action per viewport; order follows the visitor's doubts, not a template. Motion guides the reading path (hero reveal, step sequence, pinned proof) and never delays the CTA. Reject the interchangeable "hero + three cards + logo strip + testimonial grid + FAQ" default unless the brief demands each part with real content.

## Motion stack (GSAP + ScrollTrigger, Motion, Lenis, parallax)

Motion shows hierarchy, explains a relationship, or confirms an action. If removing it loses nothing, remove it. Under `prefers-reduced-motion`, show the final state immediately; keep content readable and usable without JS.

### Motion budget (default: none)

- Default to CSS `transition`/`animation` for hover, focus, disclosure, and simple entrance states. No library for a one-off fade.
- Add Motion (motion.dev / Framer Motion) only for component-level state such as `AnimatePresence`, layout changes, drag, or gesture feedback.
- Add GSAP + ScrollTrigger only when motion is tied to scroll progress or several elements must be coordinated on a timeline.
- Add Lenis only for long narrative pages with controlled scroll or pinned sequences; never on ordinary forms, dashboards, or short pages.
- Add parallax only for one or two layers that carry a real narrative. No decorative depth behind text.
- Every added library must be named in the brief with its reason. If the reason disappears, remove the library. One library owns one element—never animate the same node with two engines.

### GSAP + ScrollTrigger

- Use for scroll-driven reveals, pinned sequences, step walkthroughs, and timeline coordination. Animate `transform`/`opacity`; never animate layout properties inside a scroll callback.
- One timeline per section, wrapped in `gsap.context()` (or React `useGSAP`) with explicit revert on unmount and route change. No orphaned triggers after navigation.
- `once: true` for one-shot reveals; `scrub` only for continuous, bounded motion; `invalidateOnRefresh: true` for resizes. Refresh after images/fonts load or DOM changes.
- `gsap.matchMedia()` for desktop-only pinning. Never pin on small screens or where it traps the reader.
- Staggers follow reading order and stay short (≈0.06–0.12 s between items); reveals run ≈0.4–0.7 s with a decelerating ease. No bounce, elastic, or glow.
- Verify triggers at 360/768/1440, with long content, and with reduced motion. Nothing stays invisible if JS fails or a trigger never fires.

### Motion (motion.dev / Framer Motion)

- Use for component-level state: enter/exit, `AnimatePresence`, layout shifts, drag, and gesture feedback. Spring for physical interaction, tween for UI transition; keep durations short (150–350 ms).
- Drive animation from state, not imperative DOM writes. Variants with `initial`/`animate`/`exit` keep states inspectable.
- `whileInView` with `once: true` for simple reveals; use GSAP when a reveal depends on another section's scroll progress. Do not run two libraries on the same element.
- `layout`/`LayoutGroup` only where order truly changes, with stable keys. Check no layout animation causes horizontal overflow or focus loss.

### Lenis (smooth scroll)

- Install only when controlled scroll pays off: long landing pages, pinned sections, narrative walkthroughs. Disable under `prefers-reduced-motion` and where native scroll feel matters.
- Wire once to ScrollTrigger: `lenis.on('scroll', ScrollTrigger.update)`, `gsap.ticker.add(t => lenis.raf(t * 1000))`, `gsap.ticker.lagSmoothing(0)`. Call `lenis.destroy()` on unmount; no duplicate RAF loops.
- Anchors use `lenis.scrollTo(target, { offset: headerHeight })`; update the hash without breaking back/forward. Keep native keyboard scrolling, skip links, and focus management intact.
- Lock scroll only for a real modal or palette; restore previous scroll and focus on close. No scroll hijack on ordinary pages.

### Parallax scrolling

- Use sparingly: one or two depth layers tied to a real narrative (product screenshots, landscape, layered diagram), never decoration behind text.
- Small depth ratios (background ≈0.1–0.3× scroll, foreground ≤1×) with a bounded range so no gaps appear at section edges. Keep text crisp and inside its container.
- `transform: translate3d()` only; limit `will-change` to active layers and remove it offscreen. ScrollTrigger with `scrub: true` and `invalidateOnRefresh`, or CSS `animation-timeline: view()` with a fallback.
- Check for jank on mid-tier devices, narrow widths, and reduced motion; fall back to a static composed image when disabled.

## Skeleton screens and visual feedback

### Skeleton screen with shimmer

- Skeleton boxes mirror the final layout: same grid, aspect ratio, line lengths, and control sizes. Reserve dimensions so real content causes no layout shift.
- Shimmer is one subtle left→right sweep (≈1.2–1.8 s linear, low-contrast highlight) over the skeleton surface. No rainbow, fast flash, or whole-page pulse. Under `prefers-reduced-motion`, use a static neutral surface.
- `aria-busy="true"` on the container, `aria-hidden` on the decorative shimmer, and a polite announcement when content arrives. Never trap assistive tech in a fake skeleton.
- Show only when loading exceeds ~200–300 ms, or skip it on fast paths to avoid flicker. Cap it with a timeout that switches to a real empty or error state. No infinite skeleton.
- Cross-fade to content in ~150 ms, preserving scroll position and focus. A skeleton is not a substitute for empty, error, disabled, or partial-data states.

### Visual feedback

- Every action answers within 100 ms: pressed/hover/focus style, inline spinner, or progress, followed by a real success or error result. No dead click and no silent failure.
- State changes must not move neighbors: reserve space for badges, labels, and errors; animate transform/opacity, not margin or height.
- Match feedback to duration: instant → pressed style; 0.3–3 s → inline spinner plus disabled control; longer → determinate progress or a background task with notification.
- Optimistic updates need rollback and an honest error message. Never show success that did not happen.
- Feedback is text plus shape/color, never color alone. Meet contrast, keep focus visible, and support keyboard and touch.
- One feedback language across the product: the same spinner, toast, inline error, and success treatment everywhere.

## Floating Pill and Command Palette

### Floating Pill

- A floating pill is a compact persistent control surface (bottom/top center: navigation, playback, back-to-top, small action cluster). Use it when the action is needed across screens and a full bar would cost space; otherwise use normal navigation.
- Fixed with `env(safe-area-inset-*)`, clear of content and the on-screen keyboard; targets ≥44 px, one z-index level from the scale, no overlap with the primary CTA or cookie banner.
- Solid theme surface first; blur only as an enhancement with an opaque `@supports` fallback. One radius/border/elevation recipe shared with other elevated elements.
- Hide or shrink on scroll down only if it truly reduces clutter; reveal on scroll up or focus. Never let its motion block pointer events or trap focus.
- Keyboard reachable, visible focus, labelled icon buttons, tooltip for non-obvious icons, `aria-expanded` on popovers, Escape closes and returns focus.
- Test at 360 px with long labels, RTL, and keyboard-open viewports; degrade to a normal bar if it collides.

### Command Palette (⌘/Ctrl+K)

- Use for power navigation and frequent actions when the product has enough commands to justify search; never as a replacement for visible primary navigation.
- Open with ⌘K/Ctrl+K, close with Escape, arrows move, Enter runs, Tab stays trapped, and focus plus scroll are restored on close. Do not hijack browser/OS shortcuts or text inputs.
- Structure: labelled input (`role="combobox"`, `aria-expanded`, `aria-controls`) plus a grouped listbox with `aria-activedescendant`. Highlight the active row, show shortcut hints, keep contrast in both themes.
- Ranking: exact → prefix → fuzzy; recents and context-aware actions first. Real empty state ("No results — try…") and loading state if async. A short hint of available commands on open.
- Every listed command must exist and work: no decorative shortcuts and no fake search. Run it, close the palette, announce the result or move focus to the destination.
- Test with keyboard only, screen reader, long labels, many results, empty input, and reduced motion. Keep it usable at 360 px.

## Non-negotiable quality gates

Treat these as hard gates, not aspirations. Do not hand off while any gate fails. Fix the cause, not the symptom, and never mark a gate as passed without evidence. If the environment cannot verify something, state exactly what was not checked. In Tweak mode, walk only the gates relevant to the change.

### Anti-bug

- Every control must do what its label says: no dead buttons, broken links, invalid forms, silent failures, or newly introduced console errors.
- Cover empty, loading, success, error, and disabled states for each important flow, plus realistic edge cases: long text, missing data, slow network, repeated clicks, back/forward navigation, and small screens.
- Run the app and exercise the changed flow when possible. When a preview or test run is unavailable, describe the limitation plainly instead of claiming success.

### Anti-slop UI

- Reject the default AI look: interchangeable hero plus three cards, decorative gradient or glass blobs, random badges, oversized vague headlines, filler copy, fabricated statistics or testimonials, and unrelated stock imagery.
- No emoji as a logo, brand mark, favicon, app icon, or icon. Use SVG/XML or a proper icon asset with an accessible name and the same stroke/grid as the icon set.
- No default blue tap/hover flash. Theme-colored hover, active, and focus states remain visible with unchanged geometry.
- Every visual element must earn its place through the brief or the recognized theme. Remove decoration that would survive being moved to an unrelated product.

### Anti-slop components

- Audit every component against [component catalog](references/components.md): purpose, structure/content, states/behavior, responsive/a11y.
- No component ships without relevant states: default, hover, focus-visible, active, disabled, loading, empty, error, success, selected/expanded as applicable.
- No dead or misleading components: links navigate, buttons act, forms submit/validate, search/filters affect results, menus/overlays open-close correctly.
- No fake component content: fabricated testimonials, metrics, logos, pricing claims, chat messages, notifications, or data presented as real.
- Component visuals are token-driven and consistent: same radius/elevation/icon style/state language across the product; no one-off component dialects.
- Complex components (table, carousel, modal, command palette, date picker, upload, chart, checkout, editor, drag-drop) must include keyboard behavior, focus management, and reduced-motion/fallback handling.

### Anti-slop layout

- Use one grid and one spacing scale; align shared edges and baselines; keep related items grouped and whitespace intentional.
- No clipping, overlap, horizontal overflow, orphaned elements, cramped controls, awkward wrapping, or arbitrary gaps at narrow, medium, and wide viewports.

### Anti-clutter (neatness)

- Enforce the grid, text, imagery, and object rules above. A layout that merely "looks fine" at one viewport is not a pass.
- Verify rendered alignment, stable image boxes, consistent text roles, and identical object styling at narrow, medium, and wide widths; state any viewport or state that was not checked.

### Anti-cheap gradients

- No decorative gradient behind hero or headings, no gradient text by default, no glow blobs or rainbow mesh. A gradient is allowed only for depth, state, or data, with at most two palette stops and verified contrast. Exceptions must be recorded in `taste.md` with scope.

### Anti-bad UX

- Make the primary action and the next step obvious. Keep navigation predictable and give immediate, honest feedback for every action.
- Never hide essential content behind decoration or motion, never block keyboard or touch access, and avoid dark patterns, misleading labels, and dead ends.

### Anti-bad UI

- Ensure readable contrast, legible type sizes and line lengths, visible focus, clear labels, consistent iconography and component states, and comfortable touch targets.
- Fix misalignment, uneven spacing, low-contrast text, truncated content, and inconsistent styling before calling the interface finished.

### Anti-bad web features

- Ship only features the brief actually needs, fully working. No stub controls, fake data presented as real, duplicate functionality, or features that add friction without user value.
- Every feature needs a clear entry point, expected input, success and failure path, and visible state. Remove half-implemented or misleading features instead of dressing them up.

### Motion and interaction gate

- Every animation has a job, a named owner, and a reduced-motion fallback that shows the final state immediately. GSAP, Motion, and Lenis have explicit cleanup, no orphaned triggers or RAF loops, no layout-shifting animation, and no scroll hijack.
- Skeletons mirror the final layout and always end in a real state; every action has visible feedback within 100 ms. Floating Pill and Command Palette are collision-free, keyboard reachable, and contain no dead commands.

### Taste alignment

- Read `taste.md`/`recipes.md`/`profile.md` before deciding; ask instead of inventing, show visual choices instead of describing them, and record new choices, rejections, and exceptions immediately. Re-audit with exceptions applied only inside their recorded scope.

### Anti-hack

- No shortcuts that sacrifice security, correctness, or maintainability: no hardcoded secrets in client code, unsafe HTML or script sinks, skipped input validation or authorization, ignored errors, disabled checks, or copy-pasted workarounds.
- Follow the existing stack's conventions and least-privilege integrations. Treat third-party code as untrusted, keep dependencies minimal and justified, and never bypass types, lint, or tests to make something pass.

### Auto test and verification

- Run `scripts/verify.sh` for the skill's own integrity: frontmatter, reference links, language consistency, rule presence, and installer syntax.
- Run the repo's lint, typecheck, build, and tests using commands discovered in manifests or docs. Do not guess a framework or skip verification.
- Follow [verification protocol](references/verification.md) for the rendered browser checks and record evidence in its log. If a check cannot run, name the limitation instead of claiming a pass.
- Add or update focused tests for changed behavior when a test setup exists. Never silence tests, types, or lint to force a pass.

### Performance

- Keep payloads and runtime work intentional: optimize images, avoid unnecessary fonts and libraries, lazy-load heavy assets, and eliminate render-blocking or repeatedly expensive work.
- Check what the environment allows: load responsiveness, layout stability, interaction latency, and growth on long pages or lists. Fix regressions instead of labeling them acceptable.

### Professional craft (no junior design or programming)

- Deliver production-grade work: semantic structure, clear naming, small reusable pieces, consistent style, and no dead code, leftover TODOs, debug logs, or placeholder copy presented as final.
- Make design decisions deliberate and traceable to the brief; keep code readable, reviewable, and changeable without breaking unrelated parts.
- Hand off honestly: state what was verified, what remains, and any risks. Do not claim polish, security, or completeness that was not demonstrated.

### Professional visual refinement (not slop, not stiff)

Refine the rendered result, not just the code. Professional polish looks intentional, confident, and comfortable—never mechanical, over-matched, or decoration for its own sake.

- Establish a clear focal point and reading path. Vary scale, weight, and contrast on purpose instead of giving every section the same size, same box, and same importance.
- Use rhythm rather than rigid repetition: tight spacing inside a group, generous space between groups, and deliberate asymmetry when it serves the content. Do not default to equal-width card grids or center everything.
- Treat typography as craft: a deliberate type scale, comfortable line height and measure, sensible pairing, controlled tracking, consistent baselines, and no awkward widows or orphans.
- Build a restrained palette with clear roles and one purposeful accent. Avoid rainbow accents, random gradients, and identical shadows or radii on every surface.
- Polish details: intentional image crops, consistent icon weight, aligned edges, clean states for hover/focus/active/disabled, and short, purposeful motion. No bounce, glow, or reveal that delays understanding.
- Keep real, specific copy and meaningful imagery. Remove placeholder phrasing and generic headings immediately; they are the fastest route to a slop-looking page.
- Inspect the actual render and iterate on optical problems—misalignment, cramped lines, uneven gaps, poor crops, weak hierarchy—until the page feels composed at narrow, medium, and wide widths.

## Before starting a new project

Do not begin visual design, scaffolding, or implementation until you have collected enough information to make the project specific. First inspect any existing brief, repository, assets, and `.deslop/` files the user has supplied. Then ask one concise, tailored batch of blocking questions for the missing decisions. Do not ask again for information already given.

Use [project intake](references/project-intake.md) to select questions. Cover, as relevant: purpose and success, intended users, pages and content, features and key flows, brand and visual direction, platform and integrations, and practical constraints such as accessibility, responsive behavior, language, SEO, privacy, and delivery. Ask about real copy, images, logos, and data; if unavailable, ask whether the user wants help creating them. Use clear options where they reduce effort, and allow the user to delegate choices. Use [component catalog](references/components.md) to identify every component the brief needs and to confirm each has a purpose, states, responsive behavior, and accessibility before implementation.

## Inspiration research (Pinterest/web, no copy)

When the user wants inspiration or the visual direction is unclear, offer to research references. This is optional but recommended before visual design.

- Ask for: keyword/industry, platform (landing/dashboard/mobile/app), style/mood, color/density preferences, and what to avoid.
- Use `websearch` and `webfetch` to find Pinterest/web references (e.g., `site:pinterest.com ... UI UX design`). If Pinterest results are limited, use other reputable design galleries. Never claim official Pinterest API access.
- Curate 3-5 strong references. For each: URL, why relevant, what to adopt (layout, type, color, hierarchy, motion, component pattern), and what to avoid (slop, clutter, poor contrast, fake content).
- Ask the user to pick one direction or combine specific elements. Do not copy layouts/assets; extract principles and translate into original tokens/components.
- Record selected references and adoption/avoid notes in the brief and `.deslop/taste.md` when appropriate.

Wait for answers to the blocking questions before starting dependent design or build work. If details are missing but not blocking, state a small set of assumptions and continue only when they cannot materially change the product, structure, or visual direction. If the user says "you decide," make coherent choices and record them in the brief rather than asking the same questions again. For an existing project or a narrow edit, inspect the current product and ask only about genuinely unresolved decisions; do not run the full intake by rote.

Once the brief is sufficient, summarize the product, audience, primary task, required pages/features, content/assets, visual direction, motion budget, and constraints in a compact design brief. Ask for correction only when a material ambiguity remains; otherwise proceed.

## Design and implementation rules

- Derive layout, typography, color, imagery, and interaction from the product's audience and task. Every major visual decision should have a clear reason.
- Avoid generic AI-template patterns: interchangeable hero-and-three-cards compositions, gradients/glows used as decoration, repetitive rounded cards, arbitrary badges, oversized vague headlines, meaningless metrics, filler copy, and stock imagery unrelated to the product. Use these only when they serve a specific brief.
- Write or request realistic interface copy. Give every section a job. Keep labels concrete, headings informative, and calls to action tied to user goals. Do not invent testimonials, customer logos, results, statistics, or product claims.
- Create a consistent visual system with deliberate type scale, spacing, color roles, component states, and responsive behavior. Use distinctive details sparingly and consistently; novelty alone is not a goal.
- Make all requested features concrete in the interface: specify what each control does, what happens after actions, and the relevant loading, empty, error, success, and disabled states. Do not present nonfunctional controls as finished UI.
- Prioritize readable contrast, semantic structure, keyboard use, visible focus, accessible labels, and touch-friendly controls. Respect reduced-motion preferences when motion is used.
- Use supplied brand assets and existing stack conventions. Do not introduce a new framework, external service, font, image source, or dependency without a concrete need. Do not copy a reference site; extract the user's requested qualities and create an original result.
- Translate the approved Theme concept into concrete tokens before coding: color roles (background, surface, text, accent, states), type pairing and scale, spacing rhythm, layout grammar, imagery treatment, elevation, and motion. Every major style decision must be traceable to the brief or the chosen theme; otherwise revise it first.
- Treat motion as part of the design system: choose one primary engine (GSAP for scroll timelines, Motion for component state), add Lenis only when scroll control is needed, and define the reduced-motion fallback before writing animation code.
- Design every state, not only the happy path: skeleton, empty, loading, error, success, disabled, and focus are laid out before implementation.
- Use the project's Taste profile as the source of truth for preferences; this skill's checklists are defaults, not overrides of recorded user choices.

## Visual quality and responsive design

- Treat visual polish as a core product requirement. Give the page a clear hierarchy and deliberate typography, spacing, alignment, color, imagery, and surface treatments. Make the interface feel composed and comfortable to read, not merely functional.
- Design for phone, tablet, and desktop layouts from the start. Consider narrow phones, larger phones, tablet widths and orientations, and wide screens; do not assume a desktop layout will work when squeezed down.
- Check real rendered layouts at representative narrow, medium, and wide viewports when a preview is available. Fix clipped content, horizontal overflow, awkward line breaks, cramped controls, image crops, and uneven spacing.
- Use fluid sizing and intentional layout changes at breakpoints. Keep touch targets comfortable, maintain readable type, and account for browser safe areas where relevant.
- Use animation and depth to clarify hierarchy or interaction. Scroll reveals, 3D effects, and glass surfaces should feel restrained, work with touch and keyboard use, and never hide essential content. Prefer short, GPU-friendly motion; avoid continuous effects and expensive blur or filters when they add little value. Respect reduced-motion settings.
- Translate the approved Theme concept into concrete tokens before coding: color roles, type pairing and scale, spacing rhythm, layout grammar, imagery treatment, elevation, and motion. Every major style decision must be traceable to the brief or the chosen theme.
- Apply a slop rejection gate. Remove anything that would still look right on an unrelated product: generic hero plus three cards, decorative gradients or glass, random blobs, oversized vague headlines, unrelated stock imagery, repeated rounded containers, arbitrary badges, decorative icons, filler copy, fabricated metrics or testimonials, and motion without a job.

## Bug fixing and web security

- When improving an existing site, inspect its current structure and behavior first. Fix identified bugs at their source, keep controls functional, and correct obvious regressions within the requested scope. If a problem cannot be reproduced or verified, describe that limit plainly.
- Use secure defaults in every web implementation. Treat user-controlled data as untrusted; validate it at the appropriate boundary and encode it for its output context. Use parameterized database operations and avoid unsafe HTML or script execution sinks.
- Never expose credentials, private keys, or server-only configuration in client code. Apply authentication, authorization, session, CSRF, upload, and dependency protections when those features exist. Give integrations and third-party code only the access they need.
- Use safe link attributes for new tabs, avoid leaking sensitive details in errors, and preserve the existing stack's security controls. Do not claim a site is secure or audited without evidence; call out material security risks that remain.

## Cross-agent use

The skill is a standard Agent Skills folder: one `SKILL.md` with `name`/`description` frontmatter plus `references/`. Install it with `install.sh` from the repository, or copy the folder manually into any agent that supports skills. See [agent compatibility](references/agent-compat.md) for exact paths, project-local options, and reload steps. Agents that only read `AGENTS.md`-style context files are covered by the repository's `AGENTS.md`, `CLAUDE.md`, and `GEMINI.md` pointers.

## Review before handoff

Review the work against the collected brief, not against a generic notion of "modern." Check that the primary task is obvious, page hierarchy fits the content, every requested feature has a defined interaction, the visual language is coherent, and the layout works at relevant screen sizes. When a preview is available, inspect the actual rendered interface and correct visible mismatches. Report any unresolved content, behavior, or rendering limitations plainly.

- Theme fidelity: compare the rendered interface to the recorded Theme concept and name where each palette, typography, layout, imagery, and motion choice came from. Fix drift before handoff.
- Upgrade proof: for rebuild, redesign, or upgrade work, compare before and after against the brief. Confirm a real improvement in hierarchy, readability, responsiveness, and working behavior—not just a new coat of paint.
- Slop sweep: remove any surviving default-template element from the rejection gate above, then recheck contrast, focus states, touch targets, narrow and wide layouts, and reduced-motion behavior.
- Interaction sweep: confirm there is no blue tap/hover flash, that focus is visible and on-theme, and that no emoji is used as a logo or icon.
- Motion and taste sweep: does each animation clarify hierarchy or confirm action, does the reduced-motion version show the final state immediately, do skeletons match the final layout, and do recorded taste choices and vetoes explain the decisions without any exception applied outside its scope?
- Component sweep: inventory every component on the page/screen and check it against [component catalog](references/components.md). Confirm purpose, complete states, token consistency, responsive fit, keyboard/focus behavior, and no dead/fake behavior.
- Gate check: walk every gate relevant to the mode—anti-bug, anti-slop UI, anti-slop components, anti-slop layout, anti-clutter, anti-cheap gradients, anti-bad UX, anti-bad UI, anti-bad web features, motion and interaction, taste alignment, anti-hack, auto test and verification, performance, professional craft, and professional visual refinement. Do not hand off with an open failure; report what was run and what remains unverified.

For substantial or multi-page work, consult [project intake](references/project-intake.md) for the brief checklist and review prompts, and [verification protocol](references/verification.md) for the evidence log.
