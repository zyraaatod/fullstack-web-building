# Component catalog — anti-slop build guide

Use this reference when designing, building, auditing, or upgrading any web UI component. Before building a component, identify its type, confirm its purpose in the brief, then apply its rules below. A component that exists without a clear job, complete states, or responsive/a11y behavior is slop.

## Global rules for every component

- **Purpose first**: every component must answer a real user need or content requirement. Remove it if it would survive being moved to an unrelated product.
- **Complete states**: define and implement relevant states before handoff: default, hover, focus-visible, active/pressed, disabled, loading, empty, error, success, selected, expanded/collapsed, read-only, as applicable.
- **No dead controls**: every interactive element does what its label says. No fake links, no decorative buttons, no `#` placeholders presented as final.
- **Theme tokens**: colors, type, spacing, radius, shadow, motion, and icon style come from the project design tokens/recipes. No ad-hoc values.
- **No blue default flash**: `-webkit-tap-highlight-color: transparent`; replace UA blue hover/active with theme states; keep visible theme `:focus-visible`.
- **No emoji as icon/logo**: use SVG/icon set assets with accessible names; decorative icons get `aria-hidden="true"`.
- **Responsive**: verify at 360/768/1440 px, long content, zoom, and safe areas. No clipping, overlap, overflow, or cramped touch targets (>=44px where applicable).
- **Accessibility**: semantic element first; visible label or accessible name; keyboard operable; focus order logical; contrast meets WCAG AA; status changes announced when needed.
- **Motion**: only purposeful, short, transform/opacity-based; respect `prefers-reduced-motion` with final state immediately visible.
- **Content integrity**: no fabricated metrics, testimonials, logos, or claims. Use real data or clearly labeled placeholders.
- **Visual feedback**: acknowledge user action within ~100 ms; do not move neighboring layout on state change.

## 1. Atomic elements

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Heading (h1-h6)** | Communicate hierarchy | One clear `h1` per page/screen context; logical order; no skipped levels for style | No oversized vague hero headline; size/weight from type scale; keep readable line length; don't use heading for visual styling only. |
| **Paragraph/Text** | Readable content | Max measure ~45-75ch; adequate line height; contrast | No filler lorem as final copy; no full-width long copy; handle long/empty/dynamic text. |
| **Link** | Navigation/action | Real destination or action; distinguishable from text; hover/focus/active/visited as needed | No "click here"; external links indicate behavior; new-tab links use safe `rel`; keyboard/touch accessible. |
| **Button** | Trigger action | Clear label, loading/disabled/success/error where relevant | No generic CTA without context; icon-only needs `aria-label`; no dead button; keep geometry stable on state change. |
| **Icon / Icon Button** | Quick visual meaning | Consistent set/stroke/size; text label or accessible name | No emoji; no decorative icon carrying meaning alone; align to text baseline; 44px target for icon buttons. |
| **Image** | Meaningful visual content | Dimensions/aspect ratio, alt, responsive src, lazy below fold | No stretched/cropped subject; no stock image unrelated to product; decorative image `alt=""`; avoid layout shift. |
| **Avatar** | Represent person/entity | Image or initials fallback; size scale; status optional | No fake AI faces as real users; handle missing image; circle/squircle consistent with theme; accessible name. |
| **Badge/Tag/Chip** | Status, category, compact metadata | Clear label; color+text meaning; removable only if functional | No decorative badges; don't stack pill+glow+dot+uppercase by default; adequate contrast; selected/removable states. |
| **Divider/Spacer** | Separation/rhythm | Use sparingly; tokenized spacing | No divider as layout hack; ensure separation is visible but subtle; don't rely on divider alone for grouping. |
| **Tooltip** | Short contextual hint | Hover/focus trigger; concise text; dismissible | Never for essential info; keyboard/touch accessible; no overlap with content; delay/timing sensible. |

## 2. Layout & structure

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Header/Topbar** | Global identity & primary actions | Logo, nav/primary actions, responsive collapse | Sticky only if useful; no overcrowding; safe-area aware; logo is real SVG/asset, not emoji. |
| **Navigation Bar** | Primary route discovery | Active state, current page, keyboard/focus, mobile pattern | No links to nonexistent pages; clear labels; no mystery icons only on desktop; collapse cleanly at 360px. |
| **Mega Menu** | Large IA navigation | Grouped links, headings, keyboard nav, close behavior | No overwhelming wall of links; align columns to grid; close on Escape/outside click; mobile alternative required. |
| **Sidebar / Drawer** | Secondary nav or tools | Open/close, active item, scroll, overlay behavior | No trapping focus outside modal drawer; preserve content width; don't hide critical actions only in sidebar. |
| **Footer** | Closure, legal, secondary nav | Useful links, contact/legal, readable layout | No 4-column template filler; no fake social links; responsive stacking; adequate contrast. |
| **Section/Container** | Content grouping | Clear heading/purpose, consistent spacing, grid alignment | No section without job; vary rhythm intentionally; avoid identical repeated section templates. |
| **Grid/Card Grid** | Collection layout | Responsive columns, equal gaps, alignment | No arbitrary card heights causing ragged mess; handle 1/2/3/n items; avoid identical filler cards. |
| **Split Pane / Resizable Panel** | Compare/workspace | Resize handle, min/max, keyboard resize if possible | No broken collapse; persist size when useful; handle narrow viewport fallback. |
| **Sticky Bar/Floating Element** | Persistent action | Clear purpose, dismiss/hide rules, safe spacing | No covering CTA/content; z-index tokenized; keyboard reachable; avoid scroll jitter. |

## 3. Navigation & wayfinding

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Breadcrumb** | Location context | Current page, separators, links to ancestors | No breadcrumb on flat single pages; truncate gracefully; `nav aria-label="Breadcrumb"`. |
| **Tabs / Segmented Control** | Switch related views | Active indicator, keyboard arrows, panel association | No tabs for unrelated pages; `tablist/tab/tabpanel` semantics; avoid hidden content with no lazy/load strategy. |
| **Pagination / Load More / Infinite Scroll** | Navigate large sets | Current position, next/prev or load trigger, end state, URL/state sync when useful | Pick pattern by context; no infinite scroll without footer/access fallback; preserve scroll/filters; announce loading/new items. |
| **Stepper / Progress Steps** | Multi-stage process | Current/completed/upcoming, labels, optional navigation rules | No fake progress; don't allow skipping required steps silently; mobile labels readable; announce step changes. |
| **Table of Contents / Anchor Nav** | Long content navigation | Anchor links, active section, collapse on mobile | No broken anchors; smooth scroll respects reduced motion; don't obscure headings under sticky header. |
| **Command Palette** | Fast power navigation/actions | Search, groups, keyboard, empty state, shortcut hints | No fake commands; restore focus on close; trap focus while open; no conflicting shortcuts. |
| **Search Bar / Autocomplete** | Find content/data | Input, submit/instant behavior, clear, suggestions, loading/no results | No dead search; visible label; keyboard navigate suggestions; announce result count; handle empty/slow/error. |
| **Back to Top / FAB / Speed Dial** | Quick return/action | Appears after threshold; clear icon/label; unobtrusive | No blocking content; avoid on short pages; focus management after jump; reduced-motion scroll; FAB actions keyboard accessible. |
| **Bottom Nav / Context Menu / Skip Link** | Mobile/shortcut/access nav | Active state, labels/icons, keyboard/context trigger, skip target | Bottom nav max 3-5 key destinations; context menu not sole action path; skip link visible on focus and lands on main content. |

## 4. Content & presentation

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Hero / Banner** | First impression & primary action | One clear value prop, CTA, supporting visual/copy | No vague headline; no decorative gradient/blob default; CTA works; responsive stacking; image/copy not competing. |
| **Card / Feature Block** | Group related content/action | Clear hierarchy, padding, optional media/action | No identical card spam; entire card clickable only if clear; consistent radius/elevation; equal-height logic intentional. |
| **Testimonial / Review / Logo Cloud** | Social proof | Real quote/person/context or omit | No fabricated testimonials/logos; clear attribution; handle long quotes; carousel optional, not forced. |
| **Pricing Table / Comparison** | Compare plans | Plan names, price, features, CTA, highlighted plan reason | No fake "most popular" without reason; clear billing period; accessible table/cards; mobile comparison usable. |
| **FAQ / Accordion** | Answer objections | Real questions, expand/collapse, keyboard | No generic filler FAQ; `button` for trigger, `aria-expanded`; allow multiple/single open intentionally. |
| **Carousel / Slider** | Sequential content | Controls, indicators, pause, swipe, keyboard | No autoplay without pause; no essential content only in carousel; visible controls; reduced-motion fallback. |
| **Gallery / Lightbox / Media Viewer** | Browse media | Thumbnails/grid, open view, next/prev, close, captions | Focus trap in lightbox; Escape closes; alt text; no tiny targets; preserve scroll/focus on close. |
| **Timeline / Steps** | Sequence/history | Ordered events, dates, clear current/past state | No ambiguous ordering; responsive vertical/horizontal; readable on mobile; semantic list/time elements. |
| **Stats / KPI / Counter** | Highlight metrics | Real value, label, context/source if needed | No fake numbers; don't over-animate counters; color not sole meaning; handle missing data. |
| **Code Block / Embed / Map / PDF** | Technical/embedded content | Labels/titles, fallback, responsive container, copy/download as needed | Iframe/embed has title; code block readable and copyable; map has address fallback; PDF has download/fallback. |
| **Empty / Error / Maintenance State** | No data or system state | Explanation, next action, optional illustration | No blank void or generic "something went wrong"; be specific and helpful; recovery action works. |

## 5. Forms & input

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Text Field / Textarea** | Capture text | Visible label, input, helper/error, required state | No placeholder-only label; error text specific; support autofill; long input doesn't overflow. |
| **Select / Combobox** | Choose from options | Label, options, selected state, keyboard nav | No tiny hit areas; searchable only when needed; clear empty/default; announce selection changes. |
| **Checkbox / Radio / Switch** | Boolean/choice | Label, checked/unchecked, group semantics | No switch for instant-dangerous action without confirmation; group radios in fieldset/legend; 44px target. |
| **Date/Time Picker** | Temporal input | Input format, picker UI, keyboard/manual entry | No picker-only if manual typing is easier; validate ranges; locale-aware; clear selected value. |
| **File Upload / Dropzone** | Receive files | Accept types, size limits, progress, remove/retry | No silent failure; show filename/size/preview; drag-drop not sole method; accessible button. |
| **OTP / PIN Input** | Verification code | Auto focus/advance, paste support, error/reset | No blocking paste; clear on error when appropriate; announce errors; mobile numeric keyboard. |
| **Form Wizard / Multi-step** | Long task completion | Steps, validation per step, back/next, save state | No data loss on back; show progress; final review before submit; handle partial completion. |
| **Inline Validation** | Immediate feedback | Timing, message, icon/text, aria-describedby | No aggressive error on first keystroke; success optional; error near field; don't shift layout unexpectedly. |
| **Search + Filter + Sort** | Refine data | Visible controls, applied state, clear/reset | No hidden active filters; show result count; combine states clearly; URL/state sync when useful. |

## 6. Data display & management

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Table / Data Grid** | Structured data | Headers, rows, empty/loading/error, responsive strategy | No unreadable squished table on mobile; use cards/stack/scroll intentionally; sortable headers accessible. |
| **List / List Item** | Sequential items | Consistent structure, spacing, actions | No dense unscannable lists; handle long text; selection/focus states clear. |
| **Kanban / Board** | Workflow by status | Columns, cards, drag/drop + keyboard alternative | No drag-only critical action; drop targets visible; persist order; empty column state. |
| **Calendar / Scheduler** | Time-based planning | Views, event create/edit, today/selected states | No inaccessible drag-only scheduling; timezone clarity; mobile agenda fallback. |
| **Chart / Graph** | Data visualization | Labels, legend, accessible summary/table fallback | No misleading axes; color+pattern/labels not color alone; responsive resizing; empty/loading state. |
| **Dashboard Widget / KPI Card** | At-a-glance metric | Value, label, trend/context, timeframe | No fake realtime; clarify compared period; loading skeleton matches layout; avoid chartjunk. |
| **Notification Center / Activity Feed** | Event history | Read/unread, timestamp, grouping, action | No infinite noisy feed without filters; mark read accessible; relative time has full date fallback. |

## 7. Overlays & feedback

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Modal / Dialog** | Focused task/decision | Title, close, focus trap, Escape, overlay | No modal for trivial info; return focus on close; prevent background scroll appropriately; mobile safe. |
| **Drawer / Sheet** | Contextual panel | Open/close, focus management, size | No hidden critical flow; close affordance clear; support keyboard and swipe carefully. |
| **Dropdown / Popover** | Contextual options/content | Trigger, positioning, dismiss, keyboard | No hover-only on touch; avoid overflow clipping; close on outside/Escape; `aria-expanded`. |
| **Toast / Snackbar** | Brief status feedback | Message, severity, auto-dismiss rules, action optional | No toast for critical errors needing action; don't stack excessively; announce politely; pause on hover/focus. |
| **Alert / Banner** | Important persistent message | Clear severity, message, action/dismiss | No color-only severity; icon+text; dismissible only when appropriate; place near relevant context. |
| **Progress / Spinner / Skeleton** | Waiting state | Real progress or honest loading | No infinite spinner; skeleton mirrors final layout; reduced-motion static fallback; timeout to error/empty. |

## 8. Commerce & transaction

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Product Card / Listing** | Browse offerings | Image, title, price, key meta, action | No missing price/availability; consistent image ratios; quick actions accessible; handle out-of-stock. |
| **Product Detail** | Evaluate purchase | Gallery, variants, price, stock, CTA, details | No hidden critical info; variant selection clear; disabled unavailable combos; sticky buy CTA careful on mobile. |
| **Cart / Mini Cart** | Review selected items | Items, qty, price, remove, subtotal, checkout CTA | No stale totals; confirm destructive remove when needed; keyboard accessible qty controls; empty cart state. |
| **Checkout / Payment Form** | Complete purchase | Steps/summary, validation, secure payment, errors | No dark patterns; clear total/taxes/shipping; trust/security cues honest; autofill support; failure recovery. |
| **Order Tracking / Invoice** | Post-purchase clarity | Status timeline, items, totals, actions | No ambiguous status; printable/downloadable where needed; real timestamps; accessible status labels. |
| **Wishlist / Compare / Recently Viewed** | Shopping support | Save/compare state, remove, empty state | No fake scarcity; persist state clearly; accessible toggles; compare table readable on mobile. |
| **Coupon / Gift Card / Promo** | Discounts | Apply/remove, validation, clear effect on totals | No hidden conditions; error/success feedback specific; totals update immediately and accurately. |
| **Subscription / Billing Portal** | Recurring payment | Plan, renewal, payment method, invoices, cancel flow | No dark-pattern cancel; clear next charge/date; destructive actions confirmed; secure handling. |

## 9. Auth, account & system

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Auth Form (Login/Register/Reset)** | Access account | Labels, validation, password rules, error/success | No vague "invalid"; support password manager; show/hide password accessible; rate-limit feedback honest. |
| **OTP / 2FA / MFA / Verification** | Verify identity | Code/second-factor input, resend, expiry, recovery path | No paste-blocking; clear timeout/resend; recovery options visible; accessible error announcements. |
| **User Menu / Profile / Account Settings** | Account actions | Avatar/name trigger, menu items, settings, logout | No hidden logout; keyboard navigable; clear signed-in state; destructive actions separated. |
| **Permissions / Roles / Session State** | Access control | Role-aware UI, protected/denied states, session timeout | No relying on hidden UI only for security; clear access denied; session timeout warns and preserves work when possible. |
| **Cookie Consent / Privacy / Legal** | Legal/privacy choice | Clear choices, accept/reject/manage, policy link | No dark pattern defaults; accessible dialog/banner; keyboard operable; store choice properly. |
| **Theme/Language/Currency Switcher** | User preference | Current value, options, immediate/clear effect | No hidden switcher if promised; persist preference; labels understandable; avoid layout jump; locale/currency formatting correct. |
| **PWA / Offline / Update Banner** | App/system state | Install/update/offline indicators, retry actions | No intrusive prompt; clear offline limitations; update action safe; state visible but non-blocking. |

## 10. Specialized/complex patterns

| Component | Purpose | Must have | Anti-slop / states / a11y |
|---|---|---|---|
| **Rich Text Editor** | Formatted content authoring | Toolbar, keyboard shortcuts, semantic output, paste handling | No inaccessible custom editor; label/placeholder; sanitize output; undo/redo; fallback/plain mode if needed. |
| **Chat / Messaging / Support Widget** | Real-time communication | Message list, composer, send state, timestamps, errors | No lost messages; announce new messages appropriately; keyboard send behavior clear; attachment/error states. |
| **Map / Location Picker** | Spatial context | Map, marker, address fallback, zoom controls | No map-only critical address; keyboard alternative; loading/error; privacy for location. |
| **Video/Audio Player** | Media playback | Controls, captions/transcript, progress, volume | No autoplay with sound; keyboard controls; captions; responsive; poster/fallback. |
| **Drag and Drop / Sortable** | Reorder/move items | Drag handle, drop feedback, keyboard alternative | No drag-only; visible placeholder; announce reorder; touch support; cancel/undo. |
| **File Manager / Media Library** | Manage assets/files | List/grid, preview, upload, rename/delete, bulk actions | No destructive action without confirmation/undo where possible; clear selection; keyboard and screen reader support. |
| **Comment/Thread/Review System** | User discussion/feedback | Compose, reply, moderation states, pagination/load | No hidden moderation failures; clear authorship/timestamps; rate/abuse protections; accessible reply/thread structure. |

## Component audit checklist

Before handoff, for every component used:
- Purpose is clear and matches brief.
- All relevant states exist (default/hover/focus/active/disabled/loading/empty/error/success).
- No dead controls, fake data presented as real, or placeholder content disguised as final.
- Tokens used for spacing/type/color/radius/motion; no magic numbers.
- Responsive at 360/768/1440; no overflow/clipping/cramped targets.
- Keyboard, screen reader name/role/state, and contrast verified.
- Reduced motion gives immediate final state; no layout-shifting animation.
- No emoji icon/logo, no default blue tap flash, no decorative gradient.
