# Project intake and brief checklist

Use these prompts selectively. Ask a single grouped batch in the user's language, capped at four blocking questions. Do not turn the checklist into a long form when a shorter set will resolve the decisions. Merge related prompts, omit answered items, and use concrete options where possible. Check `<project>/.deslop/` first; do not re-ask what `taste.md`, `recipes.md`, or `profile.md` already answers.

## Mode triage

Ask or state which mode fits before running intake:

- **Tweak:** one detail or small bug, page organization unchanged. Skip theme question unless visual identity changes; run only relevant gates.
- **Screen:** one new or redesigned screen or landing page. Full cycle.
- **Flow:** several linked screens with steps or branches. Full cycle on every path.

Promote upward if the change starts reorganizing the page or touching another screen.

## Questions for a new website or web app

0. **Theme concept (mandatory for create, rebuild, redesign, restyle, or upgrade):** Ask exactly: "What theme concept will you use?" Wait for the answer before any visual work. If vague, ask one focused follow-up about mood, references, palette, typography, density, or motion. If delegated, state and record a specific theme concept.

1. **Goal:** What is being made, and what should a visitor be able to accomplish? What outcome would make the project successful?
2. **Audience:** Who will use it, what do they already know, and what devices or access needs should shape the experience?
3. **Structure:** Which pages or screens are required? Which is the main entry point, and what should the primary navigation contain? For a landing page, which sections does the visitor actually need to decide?
4. **Features and flows:** What must users be able to do? For each important task, what starts it, what information is needed, and what does success look like? Are there roles, permissions, or account states?
5. **Content:** Is final copy, product data, imagery, and contact/business information available? If not, should the assistant draft it or use clearly labeled temporary content? Is there real proof, or should the proof section be omitted?
6. **Brand and direction:** Is there a logo asset, palette, typeface, existing site, or reference? What qualities should the design express, and what should it avoid? Ask what specifically they like in a reference instead of copying it. Confirm the gradient stance. No logo asset means an original SVG/icon mark; emoji are never accepted as a logo, favicon, or app icon.
7. **Motion budget:** How much motion fits—none, subtle, moderate, expressive? Are scroll reveals, pinned steps, parallax, or smooth scrolling actually needed? Would a Command Palette, a Floating Pill, or skeleton screens with shimmer add value? Default to CSS transitions; name a library only with a reason. Is reduced motion required?
8. **Interaction defaults:** Confirm no default blue tap/hover flash and theme-colored focus states are wanted. Ask whether high-contrast/forced-colors support matters.
9. **Technology and integration:** Is there an existing repository, framework, CMS, API, analytics, payment, authentication, or deployment target? Is GSAP/ScrollTrigger, Motion, or Lenis already installed and owned by existing code?
10. **Constraints:** Which languages, locations, accessibility needs, SEO requirements, privacy or legal requirements, performance targets, and deadlines matter?
11. **Deliverable:** Design direction, clickable prototype, frontend implementation, or end-to-end product? What belongs in handoff?
12. **Taste profile:** Does `<project>/.deslop/taste.md` (or legacy `gosto.md`) exist? If not, may the assistant run `scripts/init-taste.sh <project>` to create the Taste, recipes, and profile files? Note immediate vetoes.

## Minimum useful brief

Before designing or building, know at least:

- the Theme concept, or an explicitly stated and recorded delegated choice;
- the product purpose and primary user action;
- the intended audience;
- the necessary pages or screens and their essential content;
- the required functionality and any key user flow;
- a visual direction or permission for the assistant to choose one;
- the motion budget and whether reduced motion must be supported;
- the technology and delivery constraints, if an existing project or integration is involved.

For a single landing page, this may be only a few answers. For a marketplace, dashboard, booking flow, or multi-role application, ask about entities, states, roles, and edge cases. Skip questions that do not affect scope.

## Compact brief to carry into the work

- **Theme concept (user's words, or delegated choice):**
- **Mode (Tweak / Screen / Flow):**
- **Purpose / success:**
- **Audience / context:**
- **Primary action:**
- **Pages / content:**
- **Features / key flows:**
- **Brand / visual direction (including gradient and logo/emoji stance):**
- **Motion budget (GSAP, Motion, Lenis, parallax, skeleton, feedback, pill, palette):**
- **Assets / copy availability:**
- **Technology / integrations:**
- **Accessibility / responsive / language needs:**
- **Taste profile path / known vetoes:**
- **Constraints / deliverable:**
- **Assumptions chosen by the assistant:**

## Defect and experience gates (must pass)

- **Anti-bug:** do controls work as labeled? Are empty/loading/success/error/disabled states and edge cases covered? Was the changed flow actually run? If not, state what was not verified.
- **Anti-slop UI:** is any generic AI-template element, filler copy, fabricated claim, or decoration without a job still present? No emoji as logo/icon; no default blue tap/hover flash; focus still visible.
- **Anti-slop components:** was every component inventoried and checked for purpose, complete states, token consistency, responsive behavior, keyboard/focus, and real behavior? Are complex components (table, modal, carousel, command palette, upload, date picker, chart, checkout, editor, drag-drop) fully accessible?
- **Anti-slop layout:** one grid and spacing scale, aligned edges and baselines, no clipping, overlap, overflow, orphaned elements, or cramped controls at any viewport.
- **Anti-clutter (neatness):** are grid, text roles, image boxes, and object states consistent at 360/768/1440 and with long content?
- **Anti-cheap gradients:** are gradients absent as decoration? Any allowed gradient is meaning-bearing, uses at most two palette stops, passes contrast, and is recorded in `taste.md` with scope.
- **Anti-bad UX:** is the next action obvious, feedback honest, navigation predictable, and essential content reachable by keyboard and touch without dark patterns or dead ends?
- **Anti-bad UI:** is contrast readable, type legible, focus visible, labeling clear, iconography and states consistent, and every touch target comfortable?
- **Anti-bad web features:** is every shipped feature required, complete, and working, with real data or clearly labeled placeholders? Are stubs, duplicates, and misleading controls gone?
- **Motion and interaction:** does each animation have a job, a named owner, and a reduced-motion fallback? Are GSAP/Motion/Lenis cleaned up and layout-safe? Do skeletons match the final layout and end in a real state? Does every action give feedback within 100 ms? Are the Floating Pill and Command Palette collision-free and keyboard usable with no dead commands?
- **Taste alignment:** were `taste.md`/`recipes.md`/`profile.md` read first, were visual choices shown rather than described, and were new choices/rejections/exceptions recorded? Are exceptions applied only in their recorded scope?
- **Anti-hack:** are secrets out of client code, input validated and output encoded, authorization enforced, errors handled, and no unsafe sinks or bypassed checks left?
- **Auto test and verification:** which lint, typecheck, build, and test commands were actually run? Was `scripts/verify.sh` run? Was the [verification protocol](verification.md) log filled with evidence?
- **Performance:** are images and assets optimized, heavy work deferred, and load, layout stability, interaction latency, and long-page behavior checked?
- **Professional craft:** is the code readable, semantic, consistent, dependency-light, and free of dead code, TODOs, debug logs, and fake final copy? Is the handoff honest about risks and limits?
- **Professional visual refinement:** is there a clear focal point, intentional rhythm, crafted typography, restrained color, polished details, and real copy at every viewport?

## Theme and layout recognition checklist

- Recognize any named style by observable qualities: palette and contrast, typography, grid and alignment, density and whitespace, imagery and icon style, surfaces, motion, and mood. If the label is unfamiliar, ask for one reference and what the user likes about it.
- Before a rebuild, inventory the current layout: columns/grid, gutters, alignment, max widths, breakpoints, hierarchy, spacing scale, type scale, component vocabulary, and motion.
- Check neatness: consistent grid and spacing scale, aligned edges and baselines, deliberate grouping, readable line lengths, one icon/radius/state language, and no orphaned or duplicated elements.
- Check fit at narrow, medium, and wide widths: no clipping, overlap, overflow, cramped controls, or awkward wrapping; touch targets and safe areas respected.
- Confirm coherence: the result reads as one theme, not a collage of unrelated styles.

## Design review prompts

- Does the rendered interface match the recorded Theme concept, and can each major style choice be traced to it or to the brief?
- Would any visual element still look right on an unrelated product? Remove generic cards, decorative gradients or glass, filler copy, fabricated claims, and motion without a job.
- Does any gradient carry meaning, or is it a default purple/blue/rainbow decoration? Could flat color plus one accent do the same job better?
- Is there any blue tap/hover flash or emoji icon? Are hover, active, and focus states on-theme and visible?
- Does the landing page follow the visitor's decision path, with one primary action per viewport and no section that answers no real objection?
- Does motion clarify hierarchy or confirm action, does the reduced-motion version show the final state immediately, and is every library named in the brief with a reason?
- Do skeleton states mirror the final layout, and does every action produce visible feedback that does not move neighbors?
- Are the Floating Pill and Command Palette necessary, reachable by keyboard, free of collisions, and backed by real commands?
- For a rebuild or upgrade, is the result measurably better than before in hierarchy, readability, responsiveness, and working behavior?
- Can the intended audience identify the product and next action quickly?
- Does each page have a clear information hierarchy and enough real content to support its purpose?
- Do the typography, color, layout, and imagery feel specific to this product and work together?
- Are repeated patterns used because they help comprehension, rather than because they are easy defaults?
- Do controls have clear labels, real behavior, and relevant interaction states?
- Is the composition still usable on small screens, with keyboard navigation and readable contrast?
- Are claims, metrics, testimonials, and imagery accurate and approved rather than fabricated?
- Do recorded taste choices and vetoes explain the decisions, with no re-asked question and no exception applied outside its scope?
