<!-- ppt-master-schema: design-spec/v1 -->
# Group 56 PC Storefront Progress Review (Dark Hand-Drawn) - Design Spec

## I. Project Information

| Item | Value |
| --- | --- |
| Project Name | group56_progress_review_dark |
| Canvas Format | PPT 16:9, 1280 × 720 |
| Page Count | 47 |
| Primary Language | en |
| Target Audience | COMP 3500SEF lecturer and L03 classmates at the in-class progress review |
| Communication Intent | Walk through the software engineering process of the PC storefront in course order: requirements, design, implementation with live demo, testing, process, evolution |
| Desired Audience Outcome | The lecturer can see each SE activity applied with real evidence and a clear plan for what comes next |
| Core Message / Ask / Action | We built a working static PC storefront through a planned SE process, and we know exactly how it grows next |
| Delivery Context | Live in-class talk, 10 minutes, projected, several speakers, live demo at slide 13 |
| Artifact Afterlife | Submitted as .pptx to the SE03 form 24 hours before the lecture; may be reused for the recorded video |
| Reading Mode | presentation |
| Content Strategy | Concise slides carrying one claim plus evidence; real code blocks from the repo where they explain; proposed items labelled Proposed · not yet in repo |
| Design Style | Japanese hand-drawn editorial on a dark warm sumi-ink field: chalk-white light-weight type, uneven hand-drawn lines and frames, muted indigo accent, faint paper grain |
| AI Image Acquisition Path | not applicable |
| Generation Mode | continuous |
| Spec Refinement | disabled |
| Speaker Notes | enabled — explicit user instruction (sectioned notes with speaker cues, timed to 10 minutes) |
| Custom Animations | disabled — workflow default |
| Narration Audio | disabled — workflow default |
| Created Date | 2026-11-16 |

## II. Canvas Specification

| Property | Value |
| --- | --- |
| Format | PPT 16:9 |
| Dimensions | 1280 × 720 |
| viewBox | `0 0 1280 720` |
| Margins | 64 px left/right, 48 px top/bottom |
| Content Area | 64,48 to 1216,672 |

## III. Visual Theme

### Theme Style

- **Mode**: custom
- **Visual style**: custom
- **Theme**: Japanese hand-drawn editorial in a dark theme; warm sumi-ink background with faint grain; delicate uneven chalk lines; light-weight sans-serif headings; muted indigo as the only accent; asymmetric composition with quiet negative space
- **Tone**: calm, human, thoughtful
- **Mode References**: instructional, narrative
- **Mode Behavior**: Teach the SE lifecycle in course order (requirements → design → implementation → testing → process → evolution) with signposting section labels; one learning step per page.
- **Visual Style References**: editorial, swiss-minimal
- **Visual Style Behavior**: Dark warm field with sparse grain specks, slightly uneven hand-drawn rules and frames, demi-weight titles, small monospace kickers with an indigo tick, code in a slightly lighter ink panel with a soft indigo wash on the key line, gentle contrast, no shadows, glow or saturated color.

### Color Scheme

| Role | HEX | Purpose |
| --- | --- | --- |
| Background | #1F1D1B | Warm sumi-ink page field |
| Secondary background | #2B2926 | Code panels and quiet wash fields |
| Primary | #8FA3B8 | Muted indigo accent: ticks, key line, numbers |
| Accent | #8FA3B8 | Same as primary; one accent deck-wide |
| Secondary accent | #B9B2A6 | Warm sand notes and proposed tags |
| Body text | #E8E4DC | Chalk-white titles and body |
| Secondary text | #A39E96 | Captions, annotations, footnotes |
| Divider | #4A4642 | Hand-drawn rules and frames |

## IV. Typography System

### Font Plan

| Role | Character (Reference) | Primary | English if non-English | Fallback tail |
| --- | --- | --- | --- | --- |
| Title | demi geometric sans | Shantell Sans (bold) | Shantell Sans | Segoe UI Semibold, Arial, sans-serif |
| Body | clean geometric sans | Shantell Sans | Shantell Sans | Segoe UI, Arial, sans-serif |
| Code | monospace | Comic Shanns Mono | Comic Shanns Mono | Consolas, Courier New, monospace |

- **Title stack**: Shantell Sans, Segoe UI Semibold, Arial, sans-serif
- **Body stack**: Shantell Sans, Segoe UI, Arial, sans-serif
- **Code stack**: Comic Shanns Mono, Consolas, Courier New, monospace

### Font Size Hierarchy

| Purpose | Anchor Size (px) |
| --- | ---: |
| Body | 20 |
| Title | 38 |
| Subtitle | 24 |
| Annotation | 14 |
| Cover title | 68 |
| Section title | 96 |
| Section subtitle | 28 |
| Hero number | 42 |
| Code | 15 |
| Kicker | 13 |
| Footnote | 11 |

## V. Layout Principles

### Deck-wide Direction

- **Hierarchy direction**: kicker → title → evidence (diagram, code or screenshot) → one takeaway line
- **Composition tendency**: asymmetric two-zone pages; screenshots pressed to the right or bottom edge; code panels on a light grey field
- **Cross-page continuity**: section kicker with orange tick top-left, page number bottom-right, hairline grid rules
- **Spacing posture**: open on anchor and breathing pages, dense on design and code pages
- **Spacing anchors**: page margin 64, block gap 32, column gutter 40, corner radius 0, body leading 1.5

## VI. Icon Usage Specification

- **Primary bundled library**: none

| Icon Path | Suitable Scenarios |
| --- | --- |

## VIII. Image Resource List

| Filename | Dimensions | Ratio | Purpose | Type | Image pattern | Crop Policy | Acquire Via | Status | Reference | text_policy | page_role |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| site_home.png | 1440x900 | 1.60 | Home page evidence | Screenshot | Edge-pressed right, copy on left | adaptive | web | Sourced | https://website.ummit.workers.dev/ | no-overlay | evidence |
| site_catalogue.png | 1440x900 | 1.60 | Catalogue page evidence | Screenshot | Offset second frame in a screenshot set | adaptive | web | Sourced | https://website.ummit.workers.dev/products/ | no-overlay | evidence |
| site_product.png | 1440x900 | 1.60 | Product detail evidence | Screenshot | Offset frame in a screenshot set | adaptive | web | Sourced | https://website.ummit.workers.dev/products/asus-tuf-gaming-geforce-rtx-4070-super/ | no-overlay | evidence |
| site_search.png | 1440x900 | 1.60 | Full-width model search evidence | Screenshot | Small frame beside sequence diagram | adaptive | web | Sourced | https://website.ummit.workers.dev/products/?q=ＲＴＸ４０７０ | no-overlay | evidence |
| site_mobile.png | 390x844 | 0.46 | Mobile layout evidence | Screenshot | Tall phone strip bleeding off the bottom edge | adaptive | web | Sourced | https://website.ummit.workers.dev/ | no-overlay | evidence |
| site_builder.png | 1440x900 | 1.60 | Live PC Builder | Screenshot | Main demo frame | no-crop | web | Sourced | https://website.ummit.workers.dev/build/ | no-overlay | evidence |
| bombadil_run_1.png | 780x565 | 1.38 | Bombadil run evidence | Screenshot | Frame from the recorded run | adaptive | user | Existing | Frame 1 of the 17-second clip | no-overlay | evidence |
| bombadil_run_2.png | 780x565 | 1.38 | Bombadil run evidence | Screenshot | Frame from the recorded run | adaptive | user | Existing | Frame 2 of the 17-second clip | no-overlay | evidence |
| bombadil_run_3.png | 780x565 | 1.38 | Bombadil run evidence | Screenshot | Frame from the recorded run | adaptive | user | Existing | Frame 3 of the 17-second clip | no-overlay | evidence |
| ci_run.png | 1041x640 | 1.63 | CI run evidence | Screenshot | Edited log with blur and highlights | no-crop | user | Existing | website repo CI run, astro check and bun test | no-overlay | evidence |
| proto_A.png | 1440x900 | 1.60 | Prototype A Catalogue | Screenshot | Three offset prototype frames on one baseline | adaptive | user | Existing | Prototype A blue catalogue | no-overlay | evidence |
| proto_B.png | 1440x900 | 1.60 | Prototype B Workbench | Screenshot | Three offset prototype frames on one baseline | adaptive | user | Existing | Prototype B yellow workbench | no-overlay | evidence |
| proto_C.png | 1440x900 | 1.60 | Prototype C System map | Screenshot | Three offset prototype frames on one baseline | adaptive | user | Existing | Prototype C red system map | no-overlay | evidence |

## IX. Content Outline

### Part 1: Opening

#### Slide 01 - Cover

- **Audience move**: unknown group → knows the project and the team
- **Relationships**: none
- **Title**: PC Parts Storefront
- **Core message**: Group 56 presents the progress of a static PC parts storefront.
- **Content**: COMP 3500SEF Software Engineering · Group 56 · Project progress review · 23 Nov 2026 · website.ummit.workers.dev
- **Images**: site_home.png with the full navigation visible
- **Cover impact**: one large title on white with the live home page bleeding off the right edge

#### Slide 02 - Agenda

- **Audience move**: no map → knows the six stops of the talk
- **Relationships**: order of six sections
- **Title**: Six stops through our process
- **Core message**: The talk follows the software engineering lifecycle.
- **Content**: 01 Requirements · 02 Design · 03 Implementation + demo · 04 Testing · 05 Process (Git, CI/CD) · 06 Evolution

### Part 2: Requirement engineering

#### Slide 03 - Section: Requirements

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: what users need
- **Core message**: who we build for, and what they need to do.
- **Content**: kicker, big title, one pink line

#### Slide 04 - Problem and users

- **Audience move**: why a storefront → sees the user problem
- **Relationships**: contrast between today's pain and our answer
- **Title**: PC builders need specs they can compare fast
- **Core message**: The live storefront is for shoppers who need comparable specs. It includes a catalogue, individual product pages and the PC Builder. Ordering, stock, payments and delivery are planned.
- **Content**: The live storefront is for shoppers who need comparable specs. It includes a catalogue, individual product pages and the PC Builder. Ordering, stock, payments and delivery are planned.

#### Slide 05 - Functional requirements

- **Audience move**: vague idea → five concrete user stories
- **Relationships**: membership of five stories in one requirement set
- **Title**: Five user stories drive the build
- **Core message**: These six user stories cover browsing, finding parts, checking specs and using the Builder. Search supports model variations and selected brand aliases. The compatibility acceptance case keeps both parts selected and shows a warning. Ordering, stock, payments and delivery are planned.
- **Content**: These six user stories cover browsing, finding parts, checking specs and using the Builder. Search supports model variations and selected brand aliases. The compatibility acceptance case keeps both parts selected and shows a warning. Ordering, stock, payments and delivery are planned.

#### Slide 06 - Use cases

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: what a shopper can do
- **Core message**: This diagram shows what a shopper can do on the site: browse the catalogue, filter by category, search for parts, open a product page, and build a PC and check that the parts fit.
- **Content**: see slide text

#### Slide 07 - Non-functional requirements

- **Audience move**: features only → quality goals with measures
- **Relationships**: membership of four quality goals
- **Title**: Quality goals we can measure
- **Core message**: The production build emits static HTML. Scripted browser checks exercise specific layout, touch target and keyboard behaviours. The type check verifies the typed catalogue.
- **Content**: The production build emits static HTML. Scripted browser checks exercise specific layout, touch target and keyboard behaviours. The type check verifies the typed catalogue.

### Part 3: System design

#### Slide 08 - Requirement evidence

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: from requirement to test
- **Core message**: Bun tests exercise model variants, supported brand aliases and unique product slugs. The recorded Bun suite passed 38 tests. Separate browser checks exercise layout and touch targets at four widths.
- **Content**: Bun tests exercise model variants, supported brand aliases and unique product slugs. The recorded Bun suite passed 38 tests. Separate browser checks exercise layout and touch targets at four widths.

#### Slide 09 - Section: Design

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how it fits together
- **Core message**: architecture, prototypes, components, data, search.
- **Content**: kicker, big title, one pink line

#### Slide 10 - Context

- **Audience move**: sees one more angle of the same topic
- **Relationships**: Shopper uses storefront; Cloudflare Workers hosts storefront; payment and delivery connections are planned
- **Title**: the storefront boundary
- **Core message**: The shopper uses the storefront, which Cloudflare Workers hosts. Today they can browse, search, filter and build a PC. Ordering, stock, payments and delivery are planned.
- **Content**: The shopper uses the storefront, which Cloudflare Workers hosts. Today they can browse, search, filter and build a PC. Ordering, stock, payments and delivery are planned.

#### Slide 11 - Architecture

- **Audience move**: no system picture → sees five zones and what is built vs planned
- **Relationships**: Astro generates static files → Cloudflare serves them → browser runs the UI, search, compatibility and local storage
- **Title**: how the static storefront runs
- **Core message**: Astro generates static HTML, scripts and assets. Cloudflare serves those files. In the browser, shoppers can search and filter, check compatibility, and save or restore builds from local storage. Ordering, stock, payments and delivery are planned.
- **Content**: Astro generates static HTML, scripts and assets. Cloudflare serves those files. In the browser, shoppers can search and filter, check compatibility, and save or restore builds from local storage. Ordering, stock, payments and delivery are planned.

#### Slide 12 - Design alternatives

- **Audience move**: one design → sees three prototypes and why A won
- **Relationships**: contrast of three prototypes; order prototypes to final choice
- **Title**: Three prototypes, one choice
- **Core message**: We compared three layouts and kept the catalogue-first one.
- **Content**: A Catalogue: parts by role, fastest to scan → chosen · B Workbench: one build sheet, too narrow for browsing · C System map: shows compatibility, too complex for v1
- **Images**: proto_A.png, proto_B.png, proto_C.png as three offset frames

#### Slide 13 - Component structure

- **Audience move**: pages as a blur → sees reusable components
- **Relationships**: BaseLayout contains SiteHeader, the home page content slot and SiteFooter; the slot holds CategoryNav and two ProductGrid instances
- **Title**: Pages are built from six components
- **Core message**: BaseLayout provides the shared header and footer. The home page content slot includes CategoryNav with All components plus eight categories, and two ProductGrid instances for new arrivals and motherboards and cooling.
- **Content**: BaseLayout provides the shared header and footer. The home page content slot includes CategoryNav with All components plus eight categories, and two ProductGrid instances for new arrivals and motherboards and cooling.

#### Slide 14 - Class diagram

- **Audience move**: data unknown → understands the Product type
- **Relationships**: BuildState contains 1..* builds, each with 0..8 selected parts; each selection looks up a product by slot and slug
- **Title**: the PC Builder data model
- **Core message**: BuildState always has at least one build. A build has up to eight selected slots, one per category. A BuildPart stores its quantity and slug. Product lookup uses both the slot and slug, and ProductMatch supplies compatibility facts.
- **Content**: BuildState always has at least one build. A build has up to eight selected slots, one per category. A BuildPart stores its quantity and slug. Product lookup uses both the slot and slug, and ProductMatch supplies compatibility facts.

#### Slide 15 - Catalogue search flow

- **Audience move**: search is magic → sees the four-step flow
- **Relationships**: Full-width query → normalize → match catalogue text → one result
- **Title**: catalogue search flow
- **Core message**: The live catalogue returns one result for the full-width query ＲＴＸ４０７０. The catalogue normalizes character width, case and punctuation, then requires each search term to match. The screenshot shows the ASUS TUF Gaming GeForce RTX 4070 SUPER.
- **Content**: The live catalogue returns one result for the full-width query ＲＴＸ４０７０. The catalogue normalizes character width, case and punctuation, then requires each search term to match. The screenshot shows the ASUS TUF Gaming GeForce RTX 4070 SUPER.
- **Images**: site_search.png small evidence frame

### Part 4: Implementation

#### Slide 16 - Builder filter sequence

- **Audience move**: follows the verified builder interaction
- **Relationships**: Filter parts → compatible-only or show-all branch → update visible rows and Parts count
- **Title**: filtering parts in the builder
- **Core message**: The picker calls filterParts and receives the filtered list. Compatible only calls filterOptions with the active slot, build and filtered list. Show all parts keeps that list and marks fitting options. The picker updates the visible rows and Parts count in either mode.
- **Content**: The picker calls filterParts and receives the filtered list. Compatible only calls filterOptions with the active slot, build and filtered list. Show all parts keeps that list and marks fitting options. The picker updates the visible rows and Parts count in either mode.

#### Slide 17 - Section: Implementation

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how we built it
- **Core message**: the stack, the live site, and a demo.
- **Content**: kicker, big title, one pink line

#### Slide 18 - Tech stack

- **Audience move**: tools unknown → knows each tool's job
- **Relationships**: membership of four tools in the stack
- **Title**: Four tools, each with one job
- **Core message**: A light static stack keeps the site fast and cheap.
- **Content**: Astro 7 builds static pages · UnoCSS utility styling · Bun runs install, tests, build · Cloudflare Workers serves it worldwide · Code block package.json scripts dev, check, test, build

#### Slide 19 - Live PC Builder

- **Hyperlinks**: https://website.ummit.workers.dev/build/
- **Audience move**: sees the deployed Builder and its feedback for a real pair of parts
- **Relationships**: selected CPU and motherboard show a socket warning and contribute to the total
- **Title**: the live PC Builder
- **Core message**: The live Builder keeps both selected parts when the socket check flags an AM5 CPU and an LGA1700 board. The selected parts total HK$ 4,598 in both the picker and summary. The other screenshots show the live catalogue, product detail and mobile home.
- **Content**: The live Builder keeps both selected parts when the socket check flags an AM5 CPU and an LGA1700 board. The selected parts total HK$ 4,598 in both the picker and summary. The other screenshots show the live catalogue, product detail and mobile home.
- **Images**: site_builder.png, site_catalogue.png, site_product.png, site_mobile.png

#### Slide 20 - Builder activity and demo

- **Hyperlinks**: https://website.ummit.workers.dev/build/
- **Audience move**: follows the verified builder interaction
- **Relationships**: Select parts → review compatibility feedback → continue editing or open summary
- **Title**: build a PC, step by step
- **Core message**: Open website.ummit.workers.dev/build/. Select parts and review any compatibility feedback. Continue editing to change parts, or open View summary to see the selected parts and total. The warning in our live example leaves both parts selected and the summary available.
- **Content**: Open website.ummit.workers.dev/build/. Select parts and review any compatibility feedback. Continue editing to change parts, or open View summary to see the selected parts and total. The warning in our live example leaves both parts selected and the summary available.

### Part 5: Validation and process

#### Slide 21 - Section: Testing

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how we know it works
- **Core message**: where our tests run, before and after a merge.
- **Content**: kicker, big title, one pink line

#### Slide 22 - Testing map

- **Audience move**: sees where each kind of check runs, before and after a merge
- **Relationships**: order from before merge to deploy, release and after release
- **Title**: where our tests run
- **Core message**: The recorded Bun suite passed 38 tests, including catalogue, share-link and simulated two-tab tests. Scripted browser checks run at four widths, and Bombadil explores the UI using properties. These browser runs are separate from the Bun result. Cloudflare builds and deploys after changes reach main.
- **Content**: The recorded Bun suite passed 38 tests, including catalogue, share-link and simulated two-tab tests. Scripted browser checks run at four widths, and Bombadil explores the UI using properties. These browser runs are separate from the Bun result. Cloudflare builds and deploys after changes reach main.

#### Slide 23 - Bombadil: Example-based and property-based

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: example-based vs property-based
- **Core message**: Scripted browser checks replay chosen examples, while Bombadil explores the UI and checks properties. The share and save sweep covers five possibilities per slot: four products and an empty slot. With eight slots and quantity one for selected parts, that is 390,625 configurations.
- **Content**: Scripted browser checks replay chosen examples, while Bombadil explores the UI and checks properties. The share and save sweep covers five possibilities per slot: four products and an empty slot. With eight slots and quantity one for selected parts, that is 390,625 configurations.

#### Slide 24 - Bombadil: The loop

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: the loop
- **Core message**: Bombadil observes the page, chooses an on-screen action, executes it, checks properties and saves a trace. This is a separate browser exploration run.
- **Content**: Bombadil observes the page, chooses an on-screen action, executes it, checks properties and saves a trace. This is a separate browser exploration run.

#### Slide 25 - Bombadil: Extractor and properties

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: two things we write
- **Core message**: The extractor reads the current UI state, and the properties check behaviours such as product counts, totals and image descriptions. These are Bombadil browser checks.
- **Content**: The extractor reads the current UI state, and the properties check behaviours such as product counts, totals and image descriptions. These are Bombadil browser checks.

#### Slide 26 - Bombadil: When a rule breaks

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: when a rule breaks
- **Core message**: A Bombadil violation records the property and observed page state. The saved trace supports inspection and replay. Replay can differ if the page behaves differently.
- **Content**: A Bombadil violation records the property and observed page state. The saved trace supports inspection and replay. Replay can differ if the page behaves differently.

#### Slide 27 - Bombadil: What it found

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: what it found on our site
- **Core message**: The recorded Bombadil work exposed a view-transition stall and a separate Chrome history-rate issue in the test environment. The trace prompted investigation in both cases.
- **Content**: The recorded Bombadil work exposed a view-transition stall and a separate Chrome history-rate issue in the test environment. The trace prompted investigation in both cases.

#### Slide 28 - See it run

- **Audience move**: sees the real thing running
- **Relationships**: none
- **Title**: let's see it run
- **Core message**: This seventeen-second Bombadil clip shows a separate browser exploration run. It visits the home page, the catalogue, the Builder and product pages.
- **Content**: This seventeen-second Bombadil clip shows a separate browser exploration run. It visits the home page, the catalogue, the Builder and product pages.

#### Slide 29 - Testing

- **Audience move**: trust us → sees automated checks
- **Relationships**: membership of unit tests and browser tests under testing
- **Title**: Tests check search, routes and layout
- **Core message**: The historical CI snapshot passed 38 Bun tests. For the US3 example, the live catalogue returned one RTX 4070 SUPER result for the full-width model query. The stale-save finding comes from a simulated two-tab case.
- **Content**: The historical CI snapshot passed 38 Bun tests. For the US3 example, the live catalogue returned one RTX 4070 SUPER result for the full-width model query. The stale-save finding comes from a simulated two-tab case.

#### Slide 30 - Regression workflow

- **Audience move**: Trace a bug report through a repeatable test.
- **Relationships**: order of reproduction, failing test, fix and repeat runs
- **Title**: how we build our tests
- **Content**: The regression workflow starts with reproduction and an expected outcome. After a fix, rerun the test and keep the case in the suite.

#### Slide 31 - Save regression cases

- **Audience move**: See how one save problem leads to checks for two conditions.
- **Relationships**: two scenarios in one automated test with Web Locks unavailable
- **Title**: one save fix, two scenarios
- **Content**: The automated save test exercises two cases without Web Locks. A fresh build saves, while an old draft is refused when the test can observe a newer stored build.

#### Slide 32 - Cached save finding

- **Audience move**: Read a passing reproduction test as evidence of a known finding.
- **Relationships**: action sequence, expected protection and observed simulation result
- **Title**: what if Tab B reads an older copy?
- **Content**: In the simulated two-tab test, Tab B reads an older copy and then overwrites Tab A’s newer save. The reproduction assertion documents a possible lost update in that model.

#### Slide 33 - Search tests

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: test search with varied input
- **Core message**: The test covers model formatting, word order and supported English and Chinese brand aliases. The markup-shaped query returns no match.
- **Content**: The test covers model formatting, word order and supported English and Chinese brand aliases. The markup-shaped query returns no match.

#### Slide 34 - Browser checks

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: check the responsive layout
- **Core message**: The separate scripted browser check runs at 320, 390, 768 and 1440 pixels. It checks columns, overflow and mobile control height.
- **Content**: The separate scripted browser check runs at 320, 390, 768 and 1440 pixels. It checks columns, overflow and mobile control height.

#### Slide 35 - Requirements-to-test traceability

- **Audience move**: sees one more angle of the same topic
- **Relationships**: User story → test evidence → expected behaviour
- **Title**: requirements-to-test traceability
- **Core message**: Each row pairs a user story with evidence. The compatibility test checks the socket mismatch rule. The live example separately shows that both parts stay selected, the warning appears and View summary opens with the total.
- **Content**: Each row pairs a user story with evidence. The compatibility test checks the socket mismatch rule. The live example separately shows that both parts stay selected, the warning appears and View summary opens with the total.

#### Slide 36 - Section: Process

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how we work together
- **Core message**: We will show the Builder feature pull request and the two automated paths for checks and deployment.
- **Content**: We will show the Builder feature pull request and the two automated paths for checks and deployment.

#### Slide 37 - Git workflow

- **Audience move**: unknown teamwork → sees branch-PR-review-merge
- **Relationships**: order branch → commit → pull --rebase → push → PR → review → merge
- **Title**: Every change goes through a pull request
- **Core message**: Website PR #4 is our example of a feature workflow. It shows the Builder branch, commit, rebase, push, review and merge into main.
- **Content**: Website PR #4 is our example of a feature workflow. It shows the Builder branch, commit, rebase, push, review and merge into main.

#### Slide 38 - Agent-assisted pull-request workflow

- **Audience move**: vague agent use → sees agents working inside the team's controls
- **Relationships**: order define task → agent edit → type check → tests → PR with proof → human review and merge
- **Title**: Agents work inside our pull request loop
- **Core message**: Website PR #4 illustrates how we review feature work. The PR reported 33 Bun tests, type checking and a successful build as evidence for that change.
- **Content**: Website PR #4 illustrates how we review feature work. The PR reported 33 Bun tests, type checking and a successful build as evidence for that change.

#### Slide 39 - CI and deployment

- **Audience move**: deploy unknown → sees push-to-live
- **Relationships**: GitHub Actions checks PRs and main pushes; Cloudflare separately builds and deploys on main pushes
- **Title**: how CI and deployment run
- **Core message**: GitHub Actions installs dependencies, checks types, runs tests and builds on pull requests and pushes to main. Separately, Cloudflare Workers Builds starts on pushes to main. When its build succeeds, Cloudflare deploys the static site to website.ummit.workers.dev.
- **Content**: GitHub Actions installs dependencies, checks types, runs tests and builds on pull requests and pushes to main. Separately, Cloudflare Workers Builds starts on pushes to main. When its build succeeds, Cloudflare deploys the static site to website.ummit.workers.dev.

### Part 6: Evolution

#### Slide 40 - Section: Evolution

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: what comes next
- **Core message**: CI, Docker and a roadmap.
- **Content**: kicker, big title, one pink line

#### Slide 41 - Incremental development

- **Audience move**: sees one more angle of the same topic
- **Relationships**: Ordered Git milestones from catalogue to continuous integration
- **Title**: how the storefront grew
- **Core message**: The Git history records the catalogue, interface changes, PC Builder, v0.1.0 and the introduction of the GitHub Actions workflow. Deployment runs through Cloudflare Workers Builds.
- **Content**: The Git history records the catalogue, interface changes, PC Builder, v0.1.0 and the introduction of the GitHub Actions workflow. Deployment runs through Cloudflare Workers Builds.

#### Slide 42 - Proposed CI

- **Audience move**: deploy without checks → sees the planned quality gate
- **Relationships**: order install → check → test → build
- **Title**: Next: a CI gate before every merge
- **Core message**: The website’s GitHub Actions workflow installs with a frozen lockfile, checks types, runs Bun tests and builds on pull requests and pushes to main. Cloudflare Workers Builds handles the deployment path shown on slide 39.
- **Content**: The website’s GitHub Actions workflow installs with a frozen lockfile, checks types, runs Bun tests and builds on pull requests and pushes to main. Cloudflare Workers Builds handles the deployment path shown on slide 39.

#### Slide 43 - CI runs on the website

- **Audience move**: sees the real thing running
- **Relationships**: none
- **Title**: CI now runs on the website
- **Core message**: This recorded run shows the website’s GitHub Actions results. The type check had zero errors and warnings, and 38 Bun tests passed. This is CI evidence.
- **Content**: This recorded run shows the website’s GitHub Actions results. The type check had zero errors and warnings, and 38 Bun tests passed. This is CI evidence.

#### Slide 44 - Proposed Docker

- **Audience move**: works on my machine → same build everywhere
- **Relationships**: order build stage → serve stage
- **Title**: Next: one Docker image, same build everywhere
- **Core message**: The proposed Dockerfile would build with Bun and serve the static output with nginx. It is a possible way to standardize local previews.
- **Content**: The proposed Dockerfile would build with Bun and serve the static output with nginx. It is a possible way to standardize local previews.

#### Slide 45 - Issues and roadmap

- **Audience move**: vague future → tracked roadmap
- **Relationships**: order roadmap items; membership of issues in board columns
- **Title**: Next: track the roadmap as GitHub issues
- **Core message**: The proposed roadmap uses GitHub issues. For the shopping cart example, use the existing enhancement label. The simulated two-tab finding and Docker are other follow-up items.
- **Content**: The proposed roadmap uses GitHub issues. For the shopping cart example, use the existing enhancement label. The simulated two-tab finding and Docker are other follow-up items.

### Part 7: Closing

#### Slide 46 - Change impact

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: change impact and validation
- **Core message**: The proposed shopping cart would touch product selection, cart state and mobile controls. These are areas to assess and candidate tests.
- **Content**: The proposed shopping cart would touch product selection, cart state and mobile controls. These are areas to assess and candidate tests.

#### Slide 47 - Summary and Q&A

- **Audience move**: details → one memorable summary and open floor
- **Relationships**: order of done, doing, next
- **Title**: Built, in review, next
- **Core message**: The live storefront includes the catalogue and the PC Builder. The recorded Bun suite passed 38 tests, with separate scripted browser checks and Bombadil exploration. GitHub Actions checks website changes, Cloudflare builds and deploys main, and ordering, stock, payments and delivery remain planned.
- **Content**: The live storefront includes the catalogue and the PC Builder. The recorded Bun suite passed 38 tests, with separate scripted browser checks and Bombadil exploration. GitHub Actions checks website changes, Cloudflare builds and deploys main, and ordering, stock, payments and delivery remain planned.
- **Closing impact**: three-column done/doing/next with a large Questions? line

## X. Speaker Notes Requirements

- **Generation**: enabled
- **Filename**: match each SVG filename under `notes/`
- **Content**: Conversational English notes grounded in each final slide, opened with a [Speaker A–F] section cue; slide 13 notes list the live demo steps and the fallback to slide 12
- **Total duration**: 10 minutes (intro 0:30, requirements 1:30, design 2:30, implementation and demo 2:30, testing and process 1:30, evolution and close 1:30)
- **Notes style**: conversational
- **Presentation purpose**: Walk through the software engineering process of the PC storefront in course order
