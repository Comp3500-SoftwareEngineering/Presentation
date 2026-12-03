<!-- ppt-master-schema: design-spec/v1 -->
# Group 56 PC Storefront Progress Review (Dark Hand-Drawn) - Design Spec

## I. Project Information

| Item | Value |
| --- | --- |
| Project Name | group56_progress_review_dark |
| Canvas Format | PPT 16:9, 1280 × 720 |
| Page Count | 57 |
| Primary Language | en |
| Target Audience | COMP 3500SEF lecturer and L03 classmates at the in-class progress review |
| Communication Intent | Walk through the software engineering process of the PC storefront in course order: requirements, design, implementation with live demo, testing, process, evolution |
| Desired Audience Outcome | The lecturer can see each SE activity applied with real evidence and a clear plan for what comes next |
| Core Message / Ask / Action | We built a working static PC storefront through a planned SE process, and we know exactly how it grows next |
| Delivery Context | Live in-class talk, course presentation, projected, several speakers, live demo after the implementation screens |
| Artifact Afterlife | Submitted as .pptx to the SE03 form 24 hours before the lecture; may be reused for the recorded video |
| Reading Mode | presentation |
| Content Strategy | Concise slides carrying one claim plus evidence; real code blocks from the repo where they explain; proposed items labelled Proposed · not yet in repo |
| Design Style | Japanese hand-drawn editorial on a dark warm sumi-ink field: chalk-white light-weight type, uneven hand-drawn lines and frames, muted indigo accent, faint paper grain |
| AI Image Acquisition Path | not applicable |
| Generation Mode | continuous |
| Spec Refinement | disabled |
| Speaker Notes | enabled — explicit user instruction (sectioned notes with speaker cues, timed to course presentation) |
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

| bombadil_run_1.png | 780x565 | 1.38 | Bombadil run evidence | Screenshot | Frame from the recorded run | adaptive | user | Existing | Frame 1 of the 17-second clip | no-overlay | evidence |
| bombadil_run_2.png | 780x565 | 1.38 | Bombadil run evidence | Screenshot | Frame from the recorded run | adaptive | user | Existing | Frame 2 of the 17-second clip | no-overlay | evidence |
| bombadil_run_3.png | 780x565 | 1.38 | Bombadil run evidence | Screenshot | Frame from the recorded run | adaptive | user | Existing | Frame 3 of the 17-second clip | no-overlay | evidence |
| builder-after-reload.png | 1232x510 | 2.42 | Validate saved build | Screenshot | Browser summary after reload | no-crop | user | Existing | Local builder validation | no-overlay | evidence |
| gh_people.png | 1999x1057 | 1.89 | GitHub organization members | Screenshot | Edited with highlight, profile picture hidden | no-crop | user | Existing | Comp3500-SoftwareEngineering people page | no-overlay | evidence |
| gh_repos.png | 2000x1081 | 1.85 | GitHub organization repositories | Screenshot | Edited with highlight, profile picture hidden | no-crop | user | Existing | Comp3500-SoftwareEngineering organization | no-overlay | evidence |
| mismatch-motherboard.png | 752x178 | 4.22 | Selected motherboard evidence | Screenshot | Local browser result | no-crop | user | Existing | Captured during mismatch validation | no-overlay | evidence |
| mismatch-status.png | 752x48 | 15.67 | Builder warning evidence | Screenshot | Local browser result | no-crop | user | Existing | Captured during mismatch validation | no-overlay | evidence |
| proto_A.png | 1440x900 | 1.60 | Prototype A Catalogue | Screenshot | Three offset prototype frames on one baseline | adaptive | user | Existing | Prototype A blue catalogue | no-overlay | evidence |
| proto_B.png | 1440x900 | 1.60 | Prototype B Workbench | Screenshot | Three offset prototype frames on one baseline | adaptive | user | Existing | Prototype B yellow workbench | no-overlay | evidence |
| proto_C.png | 1440x900 | 1.60 | Prototype C System map | Screenshot | Three offset prototype frames on one baseline | adaptive | user | Existing | Prototype C red system map | no-overlay | evidence |
| site_builder_warning.png | 1070x138 | 7.75 | Socket warning evidence | Screenshot | Focused warning strip | no-crop | web | Sourced | Local Chromium capture of builder with AM5 CPU and LGA1700 board | no-overlay | evidence |
| site_catalogue.png | 1440x900 | 1.60 | Catalogue page evidence | Screenshot | Offset second frame in a screenshot set | adaptive | user | Existing | Catalogue with category sidebar | no-overlay | evidence |
| site_filter.png | 1440x900 | 1.60 | Category filter evidence | Screenshot | Small frame beside sequence diagram | adaptive | user | Existing | Graphics cards filtered list | no-overlay | evidence |
| site_home.png | 1440x900 | 1.60 | Home page evidence | Screenshot | Edge-pressed right, copy on left | adaptive | user | Existing | Live home page, new arrivals | no-overlay | evidence |
| site_mobile.png | 390x844 | 0.46 | Mobile layout evidence | Screenshot | Tall phone strip bleeding off the bottom edge | adaptive | user | Existing | Home page at 390 px | no-overlay | evidence |
| site_product.png | 1440x900 | 1.60 | Product detail evidence | Screenshot | Offset frame in a screenshot set | adaptive | user | Existing | RTX 4070 SUPER detail page | no-overlay | evidence |

## IX. Content Outline

### Part 1: Opening

#### Slide 01 - Cover

- **Audience move**: unknown group → knows the project and the team
- **Relationships**: none
- **Title**: PC Parts Storefront
- **Core message**: Group 56 presents the progress of a static PC parts storefront.
- **Content**: COMP 3500SEF Software Engineering · Group 56 · Project progress review · 3 Dec 2026 · store.hkmu-computer.win
- **Images**: site_home.png pressed to the right edge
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
- **Core message**: Shoppers waste time comparing parts across messy listings; we give one clean catalogue.
- **Content**: Users: first-time builders, upgraders, Hong Kong shoppers searching in English and Chinese · Pain: specs scattered, inconsistent names (RTX4070 vs RTX 4070) · Answer: one catalogue, consistent specs, fast search

#### Slide 05 - requirements engineering

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Our functional requirements cover finding parts, planning a build and rehearsing staff operations. Our quality requirements cover mobile and keyboard use, client-side search, account privacy and safe saves.

#### Slide 06 - Functional requirements

- **Audience move**: vague idea → five concrete user stories
- **Relationships**: membership of five stories in one requirement set
- **Title**: Five user stories drive the build
- **Core message**: Every feature traces back to a user story.
- **Content**: Code block template "As a <user>, I want <goal>, so that <reason>." · US1 browse new arrivals · US2 filter by category · US3 search in English or Chinese, any spelling · US4 open a product detail page · US5 shop on a phone

#### Slide 07 - what shoppers and staff can do

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Shoppers can use the catalogue and builder without signing in. The staff portal opens for an eligible account and demonstrates a separate workflow for orders and inventory.

#### Slide 08 - Non-functional requirements

- **Audience move**: features only → quality goals with measures
- **Relationships**: membership of four quality goals
- **Title**: Quality goals we can measure
- **Core message**: Each non-functional requirement has a check.
- **Content**: Performance: static pages from a CDN · Usability: 1/2/4 responsive columns, 44 px touch targets · Accessibility: skip link, alt text, keyboard nav · Maintainability: typed data, one source file for products

### Part 3: System design

#### Slide 09 - from requirement to test

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Catalogue, compatibility, concurrent saves, staff permissions and stock movements have test coverage in the current website repository.

#### Slide 10 - Section: Design

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how it fits together
- **Core message**: architecture, prototypes, components, data, search.
- **Content**: kicker, big title, one pink line

#### Slide 11 - the system boundary

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: At the system boundary, shoppers use the catalogue and PC builder. Staff use a role-gated simulation for orders and stock. Checkout and live courier integration are future scope.

#### Slide 12 - browser, account and data boundaries

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Cloudflare serves the static frontend. The PC builder checks parts and persists builds in IndexedDB. When configured, Supabase authenticates and the Go API persists synchronized builds in MongoDB. The staff demo uses temporary sample records.

#### Slide 13 - Design alternatives

- **Audience move**: one design → sees three prototypes and why A won
- **Relationships**: contrast of three prototypes; order prototypes to final choice
- **Title**: Three prototypes, one choice
- **Core message**: We compared three layouts and kept the catalogue-first one.
- **Content**: A Catalogue: parts by role, fastest to scan → chosen · B Workbench: one build sheet, too narrow for browsing · C System map: shows compatibility, too complex for v1
- **Images**: proto_A.png, proto_B.png, proto_C.png as three offset frames

#### Slide 14 - Component structure

- **Audience move**: pages as a blur → sees reusable components
- **Relationships**: parent: BaseLayout contains header, nav, grid, footer; pages compose components
- **Title**: Pages are built from six components
- **Core message**: One layout plus small components keeps every page consistent.
- **Content**: Tree BaseLayout → SiteHeader, CategoryNav, ProductGrid (PartIcon), SiteFooter · Pages: index, products, products/[slug] · Code block from index.astro: BaseLayout, CategoryNav horizontal, ProductGrid products={latestProducts}

#### Slide 15 - Data model

- **Audience move**: data unknown → understands the Product type
- **Relationships**: membership: Product belongs to one of 8 categories
- **Title**: One typed list feeds every page
- **Core message**: A single typed Product list is the source of truth.
- **Content**: Code block interface Product { category, code, kind, name, price, spec, image?, latest? } · categories 8 · products 32 · productSlug(name) → URL

#### Slide 16 - Search sequence

- **Audience move**: search is magic → sees the four-step flow
- **Relationships**: order user → search box → normalizeSearch → matchesSearch → filtered grid; link query ?q= and ?category=
- **Title**: How a search becomes results
- **Core message**: Normalizing text first makes any spelling match.
- **Content**: Steps: user types "ＲＴＸ４０７０" → normalizeSearch (NFKC, lowercase, strip symbols) → every term must match → grid shows 1 result · Code block catalogue.ts normalizeSearch + matchesSearch (key line .every(...))
- **Images**: site_filter.png small evidence frame

### Part 4: Implementation

#### Slide 17 - Search interaction

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: filtering parts in the builder
- **Core message**: The picker filters parts, then keeps compatible ones or marks those that fit.
- **Content**: see slide text

#### Slide 18 - PC builder sequence

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Follow part selection, socket checks, warning and local saving.

#### Slide 19 - Section: Implementation

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how we built it
- **Core message**: the stack, the live site, and a demo.
- **Content**: kicker, big title, one pink line

#### Slide 20 - how 4RC is implemented

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Astro builds the static storefront. Bun runs the tools. The Go API is optional for customers who want synchronized builds. Docker Compose runs the backend services and Cloudflare serves the frontend.

#### Slide 21 - PC builder components

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Explain compatibility, local persistence, authentication and optional account sync.

#### Slide 22 - CPU socket compatibility rule

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Trace the socket warning to the TypeScript condition and rule R1.

#### Slide 23 - What we built

- **Audience move**: claims → visual proof of four screens
- **Relationships**: membership of four screens in one product
- **Title**: Four screens already live
- **Core message**: Home, catalogue, product detail and mobile all work today.
- **Content**: Home · Catalogue · Product detail · Mobile 390 px · caption demo backup
- **Images**: site_home.png, site_catalogue.png, site_product.png, site_mobile.png

#### Slide 24 - staff operations demo

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Show how eligible staff reserve, pick and ship sample orders. Explain the privacy decision to use sample orders and stock, and the trade-off that demo changes reset when you leave or reload.

#### Slide 25 - demo the shopper and staff journeys

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Open website dot ummit dot workers dot dev. The shopper demo opens with search, then uses Custom Build. Show the staff side only with an eligible account. Otherwise, use the workflow slide to explain the sample operations.

### Part 5: Validation and process

#### Slide 26 - Section: Testing

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how we know it works
- **Core message**: where our tests run, before and after a merge.
- **Content**: kicker, big title, one pink line

#### Slide 27 - where we check the website

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: The repository at commit four c f three e c nine passed one hundred and sixty-eight Bun tests when run locally. Browser journeys and Bombadil are additional checks. Cloudflare delivery is separate from these test results.

#### Slide 28 - Bombadil: Example-based and property-based

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: example-based vs property-based
- **Core message**: Normal UI tests replay steps that a person wrote, like clicking Build, picking a CPU and expecting a total.
- **Content**: see slide text

#### Slide 29 - Bombadil: The loop

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: the loop
- **Core message**: Bombadil runs one loop.
- **Content**: see slide text

#### Slide 30 - Bombadil: Extractor and properties

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: two things we write
- **Core message**: We write two things in one file of under eighty lines.
- **Content**: see slide text

#### Slide 31 - Bombadil: When a rule breaks

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: when a rule breaks
- **Core message**: When a rule breaks, Bombadil prints the name of the property, the rule and the page state at that moment.
- **Content**: see slide text

#### Slide 32 - Bombadil: What it found

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: what it found on our site
- **Core message**: It found one real bug and one false alarm.
- **Content**: see slide text

#### Slide 33 - See it run

- **Audience move**: sees the real thing running
- **Relationships**: none
- **Title**: let's see it run
- **Core message**: Here is a real run of Bombadil on our site.
- **Content**: see slide text

#### Slide 34 - how we validate the storefront

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Use inputs, expected behavior and evidence. The next slides show the builder positive and negative cases with captured browser results.

#### Slide 35 - Valid Use Case — Compatible PC Parts

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Connect inputs, system actions and browser evidence for the compatible build.

#### Slide 36 - Invalid Use Case — CPU and Motherboard Socket Mismatch

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Compare expected and observed behavior for a deliberately incompatible pair.

#### Slide 37 - Navigation validation finding

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Follow the native navigation stall from detection through its fix and regression coverage.

#### Slide 38 - Regression workflow

- **Audience move**: Trace a bug report through a repeatable test.
- **Relationships**: order of reproduction, failing test, fix and repeat runs
- **Title**: how we build our tests
- **Content**: One bug can produce multiple cases. Each case states a setup, action and expected result.

#### Slide 39 - Save regression cases

- **Audience move**: See how one save problem leads to checks for two conditions.
- **Relationships**: two scenarios in one automated test with Web Locks unavailable
- **Title**: one save fix, two scenarios
- **Content**: v0.1.0 fix, with one test covering a successful save and rejection of an outdated save.

#### Slide 40 - stale saves are rejected

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: The interleaving tests keep a legacy control that reproduces the old overwrite. The current local and synced storage implementations reject a stale save and keep the draft available.

#### Slide 41 - Search tests

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: test search with varied input
- **Core message**: These are the search cases our tests cover: terms in a different order, English or Chinese brand terms, full-width characters, spacing and spelling variants, and script-like input, which must be rejected..
- **Content**: see slide text

#### Slide 42 - Browser checks

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: check the responsive layout
- **Core message**: The browser test runs at four widths: 320, 390, 768 and 1440 pixels.
- **Content**: see slide text

#### Slide 43 - link requirements to verifiable checks

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: These checks trace directly to the requirements for search, PC building, staff access and stock tracking.

#### Slide 44 - Section: Process

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how we work together
- **Core message**: pull requests and automatic deploys.
- **Content**: kicker, big title, one pink line

#### Slide 45 - Our GitHub organization

- **Audience move**: sees where the team keeps its work
- **Relationships**: none
- **Title**: our GitHub organization
- **Core message**: One organization holds four private repositories and seven members.
- **Content**: see slide text

#### Slide 46 - what we delivered in stages

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Explain why incremental delivery fit the project. The browser-based PC Builder and sample-data Staff Portal could be verified separately before adding persistent logistics. Cite the verification recorded in PRs #4 and #17. The next increment would persist staff operations and check order transitions and stock consistency.

#### Slide 47 - Git workflow

- **Audience move**: unknown teamwork → sees branch-PR-review-merge
- **Relationships**: order branch → commit → pull --rebase → push → PR → review → merge
- **Title**: Every change goes through a pull request
- **Core message**: Branches and reviewed pull requests keep main working.
- **Content**: Code block git switch -c feature/build-compatibility-check; git commit; git pull --rebase origin main; git push; PR · Rule pull --rebase before push · Example PR #3 compatibility checker, 20 files +1453/−106, in review

#### Slide 48 - Agent-assisted pull-request workflow

- **Audience move**: vague agent use → sees agents working inside the team's controls
- **Relationships**: order define task → agent edit → type check → tests → PR with proof → human review and merge
- **Title**: Agents work inside our pull request loop
- **Core message**: Agents implement and verify changes; a person reviews the evidence and decides whether to merge.
- **Content**: Commands git pull --rebase origin main; astro check; bun test; bun run build; gh pr create · Rule agents use branches and rebase before push · Example PR #4 custom PC builder, merged after 33 tests, type check and build passed

#### Slide 49 - how the frontend is deployed

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Cloudflare Workers Builds serves the static frontend from main. The optional Go and MongoDB backend runs separately, as documented in the repository.

### Part 6: Evolution

#### Slide 50 - Section: Evolution

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: what comes next
- **Core message**: CI, Docker and a roadmap.
- **Content**: kicker, big title, one pink line

#### Slide 51 - how the website evolved

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: The catalogue and builder shipped first. The code now adds named builds, optional account sync, 4RC branding and the staff workflow demo.

#### Slide 52 - proposed pull request checks

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: The project currently asks contributors to run the check, test and build commands locally. We propose putting the same checks on pull requests in GitHub Actions.

#### Slide 53 - current test evidence

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: This is a local run of the website repository test suite, not a GitHub Actions result. The localhost route audit checked the public routes, all product pages and the staff sign-in gate.

#### Slide 54 - Docker runs the account backend

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Docker Compose already runs the backend for saved builds. The website README describes the static Cloudflare frontend and separately configured account services.

#### Slide 55 - next steps for 4RC

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Future work turns the temporary staff demo into persistent operations and connects it to checkout, payments and delivery.

### Part 7: Closing

#### Slide 56 - make staff operations persistent

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Persisting staff operations would add durable order and stock records, authorization for each write and tests for consistent inventory. Checkout could connect to that workflow in a later increment.

#### Slide 57 - what 4RC delivers today

- **Audience move**: Follow the project example through this point.
- **Relationships**: Link the actors, components or observed results shown on the slide.
- **Content**: Four R C combines a PC parts storefront, a build planner and a staff workflow demo. We verified the test suite, routes and builder examples. The next increment is persistent staff operations and checkout integration.

## X. Speaker Notes Requirements

- **Generation**: enabled
- **Filename**: match each SVG filename under `notes/`
- **Content**: Conversational English notes grounded in each final slide, opened with a [Speaker A–F] section cue; slide 13 notes list the live demo steps and the fallback to slide 12
- **Total duration**: course presentation (intro 0:30, requirements 1:30, design 2:30, implementation and demo 2:30, testing and process 1:30, evolution and close 1:30)
- **Notes style**: conversational
- **Presentation purpose**: Walk through the software engineering process of the PC storefront in course order
