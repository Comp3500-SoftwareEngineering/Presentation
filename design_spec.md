<!-- ppt-master-schema: design-spec/v1 -->
# Group 56 PC Storefront Progress Review (Dark Hand-Drawn) - Design Spec

## I. Project Information

| Item | Value |
| --- | --- |
| Project Name | group56_progress_review_dark |
| Canvas Format | PPT 16:9, 1280 × 720 |
| Page Count | 49 |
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
| site_home.png | 1440x900 | 1.60 | Home page evidence | Screenshot | Edge-pressed right, copy on left | adaptive | user | Existing | Live home page, new arrivals | no-overlay | evidence |
| site_catalogue.png | 1440x900 | 1.60 | Catalogue page evidence | Screenshot | Offset second frame in a screenshot set | adaptive | user | Existing | Catalogue with category sidebar | no-overlay | evidence |
| site_product.png | 1440x900 | 1.60 | Product detail evidence | Screenshot | Offset frame in a screenshot set | adaptive | user | Existing | RTX 4070 SUPER detail page | no-overlay | evidence |
| site_filter.png | 1440x900 | 1.60 | Category filter evidence | Screenshot | Small frame beside sequence diagram | adaptive | user | Existing | Graphics cards filtered list | no-overlay | evidence |
| site_mobile.png | 390x844 | 0.46 | Mobile layout evidence | Screenshot | Tall phone strip bleeding off the bottom edge | adaptive | user | Existing | Home page at 390 px | no-overlay | evidence |
| site_builder_warning.png | 1070x138 | 7.75 | Socket warning evidence | Screenshot | Focused warning strip | no-crop | web | Sourced | Local Chromium capture of builder with AM5 CPU and LGA1700 board | no-overlay | evidence |
| bombadil_run_1.png | 780x565 | 1.38 | Bombadil run evidence | Screenshot | Frame from the recorded run | adaptive | user | Existing | Frame 1 of the 17-second clip | no-overlay | evidence |
| bombadil_run_2.png | 780x565 | 1.38 | Bombadil run evidence | Screenshot | Frame from the recorded run | adaptive | user | Existing | Frame 2 of the 17-second clip | no-overlay | evidence |
| bombadil_run_3.png | 780x565 | 1.38 | Bombadil run evidence | Screenshot | Frame from the recorded run | adaptive | user | Existing | Frame 3 of the 17-second clip | no-overlay | evidence |
| ci_run.png | 1041x825 | 1.26 | CI run evidence | Screenshot | Edited run page with navbar and highlights | no-crop | user | Existing | website repo CI run, astro check and bun test | no-overlay | evidence |
| gh_repos.png | 2000x1081 | 1.85 | GitHub organization repositories | Screenshot | Edited with highlight, profile picture hidden | no-crop | user | Existing | Comp3500-SoftwareEngineering organization | no-overlay | evidence |
| gh_people.png | 1999x1057 | 1.89 | GitHub organization members | Screenshot | Edited with highlight, profile picture hidden | no-crop | user | Existing | Comp3500-SoftwareEngineering people page | no-overlay | evidence |
| gh_website.png | 2000x1119 | 1.79 | GitHub website repository | Screenshot | Edited with highlight, names and links hidden | no-crop | user | Existing | website repo main page | no-overlay | evidence |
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
- **Content**: COMP 3500SEF Software Engineering · Group 56 · Project progress review · 23 Nov 2026 · store.hkmu-computer.win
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

#### Slide 05 - Functional requirements

- **Audience move**: vague idea → five concrete user stories
- **Relationships**: membership of five stories in one requirement set
- **Title**: Five user stories drive the build
- **Core message**: Every feature traces back to a user story.
- **Content**: Code block template "As a <user>, I want <goal>, so that <reason>." · US1 browse new arrivals · US2 filter by category · US3 search in English or Chinese, any spelling · US4 open a product detail page · US5 shop on a phone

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
- **Core message**: Each non-functional requirement has a check.
- **Content**: Performance: static pages from a CDN · Usability: 1/2/4 responsive columns, 44 px touch targets · Accessibility: skip link, alt text, keyboard nav · Maintainability: typed data, one source file for products

### Part 3: System design

#### Slide 08 - Requirement evidence

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: from requirement to test
- **Core message**: Each requirement has a test that checks it.
- **Content**: see slide text

#### Slide 09 - Section: Design

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how it fits together
- **Core message**: architecture, prototypes, components, data, search.
- **Content**: kicker, big title, one pink line

#### Slide 10 - Context

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: the storefront boundary
- **Core message**: At the highest level, the shopper deals with one system, the storefront.
- **Content**: see slide text

#### Slide 11 - Architecture

- **Audience move**: no system picture → sees five zones and what is built vs planned
- **Relationships**: order from browser to Cloudflare to API to external services; membership of parts in zones; contrast built vs planned
- **Title**: Five zones, two already live
- **Core message**: Today the store is static on Cloudflare; the API, database and external services are planned.
- **Content**: 01 Browser desktop + mobile · 02 Cloudflare DNS, CDN, WAF, Workers static assets (built) · 03 API + database: products, cart, orders (planned) · 04 Payment gateway, courier (planned) · 05 GitHub → Workers Builds → tests (built) · note adapted from our Assignment 1 five-zone architecture

#### Slide 12 - Design alternatives

- **Audience move**: one design → sees three prototypes and why A won
- **Relationships**: contrast of three prototypes; order prototypes to final choice
- **Title**: Three prototypes, one choice
- **Core message**: We compared three layouts and kept the catalogue-first one.
- **Content**: A Catalogue: parts by role, fastest to scan → chosen · B Workbench: one build sheet, too narrow for browsing · C System map: shows compatibility, too complex for v1
- **Images**: proto_A.png, proto_B.png, proto_C.png as three offset frames

#### Slide 13 - Component structure

- **Audience move**: pages as a blur → sees reusable components
- **Relationships**: parent: BaseLayout contains header, nav, grid, footer; pages compose components
- **Title**: Pages are built from six components
- **Core message**: One layout plus small components keeps every page consistent.
- **Content**: Tree BaseLayout → SiteHeader, CategoryNav, ProductGrid (PartIcon), SiteFooter · Pages: index, products, products/[slug] · Code block from index.astro: BaseLayout, CategoryNav horizontal, ProductGrid products={latestProducts}

#### Slide 14 - Data model

- **Audience move**: data unknown → understands the Product type
- **Relationships**: membership: Product belongs to one of 8 categories
- **Title**: One typed list feeds every page
- **Core message**: A single typed Product list is the source of truth.
- **Content**: Code block interface Product { category, code, kind, name, price, spec, image?, latest? } · categories 8 · products 32 · productSlug(name) → URL

#### Slide 15 - Search sequence

- **Audience move**: search is magic → sees the four-step flow
- **Relationships**: order user → search box → normalizeSearch → matchesSearch → filtered grid; link query ?q= and ?category=
- **Title**: How a search becomes results
- **Core message**: Normalizing text first makes any spelling match.
- **Content**: Steps: user types "ＲＴＸ４０７０" → normalizeSearch (NFKC, lowercase, strip symbols) → every term must match → grid shows 1 result · Code block catalogue.ts normalizeSearch + matchesSearch (key line .every(...))
- **Images**: site_filter.png small evidence frame

### Part 4: Implementation

#### Slide 16 - Search interaction

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: filtering parts in the builder
- **Core message**: The picker filters parts, then keeps compatible ones or marks those that fit.
- **Content**: see slide text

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

#### Slide 19 - What we built

- **Audience move**: claims → visual proof of four screens
- **Relationships**: membership of four screens in one product
- **Title**: Four screens already live
- **Core message**: Home, catalogue, product detail and mobile all work today.
- **Content**: Home · Catalogue · Product detail · Mobile 390 px · caption demo backup
- **Images**: site_home.png, site_catalogue.png, site_product.png, site_mobile.png

#### Slide 20 - Demo

- **Audience move**: slides → live product
- **Relationships**: none
- **Title**: Now, the demo.
- **Core message**: Live demo of the storefront.
- **Content**: Now, the demo. · store.hkmu-computer.win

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
- **Core message**: Most checks run before a merge; release exists, monitoring does not yet.
- **Content**: four columns with our real checks, v0.1.0 tag, and "not yet" for monitoring

#### Slide 23 - Bombadil: Example-based and property-based

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: example-based vs property-based
- **Core message**: Normal UI tests replay steps that a person wrote, like clicking Build, picking a CPU and expecting a total.
- **Content**: see slide text

#### Slide 24 - Bombadil: The loop

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: the loop
- **Core message**: Bombadil runs one loop.
- **Content**: see slide text

#### Slide 25 - Bombadil: Extractor and properties

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: two things we write
- **Core message**: We write two things in one file of under eighty lines.
- **Content**: see slide text

#### Slide 26 - Bombadil: When a rule breaks

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: when a rule breaks
- **Core message**: When a rule breaks, Bombadil prints the name of the property, the rule and the page state at that moment.
- **Content**: see slide text

#### Slide 27 - Bombadil: What it found

- **Audience move**: understands how the random UI test works
- **Relationships**: none
- **Title**: what it found on our site
- **Core message**: It found one real bug and one false alarm.
- **Content**: see slide text

#### Slide 28 - See it run

- **Audience move**: sees the real thing running
- **Relationships**: none
- **Title**: let's see it run
- **Core message**: Here is a real run of Bombadil on our site.
- **Content**: see slide text

#### Slide 29 - Testing

- **Audience move**: trust us → sees automated checks
- **Relationships**: membership of unit tests and browser tests under testing
- **Title**: Tests check search, routes and layout
- **Core message**: Automated tests protect the riskiest logic.
- **Content**: Unit tests (bun test): search spelling, word order, full-width, Chinese, rejects <script>; unique routes; known categories · Browser test (agent-browser): no reload, 4 viewports 320/390/768/1440, no overflow, 44 px actions · Code block test search matches ... with 3 asserts

#### Slide 30 - Regression workflow

- **Audience move**: Trace a bug report through a repeatable test.
- **Relationships**: order of reproduction, failing test, fix and repeat runs
- **Title**: how we build our tests
- **Content**: One bug can produce multiple cases. Each case states a setup, action and expected result.

#### Slide 31 - Save regression cases

- **Audience move**: See how one save problem leads to checks for two conditions.
- **Relationships**: two scenarios in one automated test with Web Locks unavailable
- **Title**: one save fix, two scenarios
- **Content**: v0.1.0 fix, with one test covering a successful save and rejection of an outdated save.

#### Slide 32 - Cached save finding

- **Audience move**: Read a passing reproduction test as evidence of a known finding.
- **Relationships**: action sequence, expected protection and observed simulation result
- **Title**: what if Tab B reads an older copy?
- **Content**: The test deliberately records a known two-tab overwrite in the cached-storage model.

#### Slide 33 - Search tests

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: test search with varied input
- **Core message**: These are the search cases our tests cover: terms in a different order, English or Chinese brand terms, full-width characters, spacing and spelling variants, and script-like input, which must be rejected..
- **Content**: see slide text

#### Slide 34 - Browser checks

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: check the responsive layout
- **Core message**: The browser test runs at four widths: 320, 390, 768 and 1440 pixels.
- **Content**: see slide text

#### Slide 35 - Traceability

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: link requirements to tests
- **Core message**: Each requirement maps to a test.
- **Content**: see slide text

#### Slide 36 - Section: Process

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: how we work together
- **Core message**: pull requests and automatic deploys.
- **Content**: kicker, big title, one pink line

#### Slide 37 - Our GitHub organization

- **Audience move**: sees where the team keeps its work
- **Relationships**: none
- **Title**: our GitHub organization
- **Core message**: One organization holds four private repositories and seven members.
- **Content**: see slide text

#### Slide 38 - The website repository

- **Audience move**: sees how changes reach main
- **Relationships**: none
- **Title**: the website repository
- **Core message**: Changes reach main through pull requests and CI.
- **Content**: see slide text

#### Slide 39 - Git workflow

- **Audience move**: unknown teamwork → sees branch-PR-review-merge
- **Relationships**: order branch → commit → pull --rebase → push → PR → review → merge
- **Title**: Every change goes through a pull request
- **Core message**: Branches and reviewed pull requests keep main working.
- **Content**: Code block git switch -c feature/build-compatibility-check; git commit; git pull --rebase origin main; git push; PR · Rule pull --rebase before push · Example PR #3 compatibility checker, 20 files +1453/−106, in review

#### Slide 40 - Agent-assisted pull-request workflow

- **Audience move**: vague agent use → sees agents working inside the team's controls
- **Relationships**: order define task → agent edit → type check → tests → PR with proof → human review and merge
- **Title**: Agents work inside our pull request loop
- **Core message**: Agents implement and verify changes; a person reviews the evidence and decides whether to merge.
- **Content**: Commands git pull --rebase origin main; astro check; bun test; bun run build; gh pr create · Rule agents use branches and rebase before push · Example PR #4 custom PC builder, merged after 33 tests, type check and build passed

#### Slide 41 - CI/CD today

- **Audience move**: deploy unknown → sees push-to-live
- **Relationships**: order push main → Workers Builds → bun run build → live
- **Title**: Push to main, live in minutes
- **Core message**: Cloudflare Workers Builds deploys every commit on main automatically.
- **Content**: push to main → Cloudflare Workers Builds → install + astro build → store.hkmu-computer.win · 21 commits so far

### Part 6: Evolution

#### Slide 42 - Section: Evolution

- **Audience move**: lost in a long talk → knows which section starts now
- **Relationships**: none
- **Title**: what comes next
- **Core message**: CI, Docker and a roadmap.
- **Content**: kicker, big title, one pink line

#### Slide 43 - Recorded evolution

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: what changed, and when
- **Core message**: Our git history shows how the site changed.
- **Content**: see slide text

#### Slide 44 - Proposed CI

- **Audience move**: deploy without checks → sees the planned quality gate
- **Relationships**: order install → check → test → build
- **Title**: Next: a CI gate before every merge
- **Core message**: GitHub Actions will run check, tests and build on every pull request.
- **Content**: Tag Proposed · not yet in repo · Code block .github/workflows/ci.yml (on pull_request and push main; oven-sh/setup-bun; bun install --frozen-lockfile; bun run check; bun test; bun run build)

#### Slide 45 - CI runs on the website

- **Audience move**: sees the real thing running
- **Relationships**: none
- **Title**: CI now runs on the website
- **Core message**: This is the CI run on the website repository.
- **Content**: see slide text

#### Slide 46 - Proposed Docker

- **Audience move**: works on my machine → same build everywhere
- **Relationships**: order build stage → serve stage
- **Title**: Next: one Docker image, same build everywhere
- **Core message**: A two-stage Dockerfile gives every member the same environment and prepares for the API.
- **Content**: Tag Proposed · not yet in repo · Code block Dockerfile: FROM oven/bun AS build; bun install; bun run build; FROM nginx:alpine; COPY dist · Why: no local Node/Bun setup, ready for the planned API container

#### Slide 47 - Issues and roadmap

- **Audience move**: vague future → tracked roadmap
- **Relationships**: order roadmap items; membership of issues in board columns
- **Title**: Next: track the roadmap as GitHub issues
- **Core message**: Each next feature becomes a labelled issue on one board.
- **Content**: Tag Proposed · not yet in repo · Code block gh issue create --title "Shopping cart" --label feature --milestone v2 · Board To do: cart, API + database, payment · In progress: compatibility checker (PR #3) · Done: catalogue, search, responsive

### Part 7: Closing

#### Slide 48 - Change impact

- **Audience move**: sees one more angle of the same topic
- **Relationships**: none
- **Title**: change impact and validation
- **Core message**: A change like the shopping cart touches more than one area.
- **Content**: see slide text

#### Slide 49 - Summary and Q&A

- **Audience move**: details → one memorable summary and open floor
- **Relationships**: order of done, doing, next
- **Title**: Built, in review, next
- **Core message**: Static storefront live, compatibility checker in review, CI, Docker and cart next.
- **Content**: Built: requirements, design, static store, tests, auto deploy · In review: compatibility checker · Next: CI gate, Docker, issues, cart and API · Thank you · Questions?
- **Closing impact**: three-column done/doing/next with a large Questions? line

#### Slide 50 - Authentication / Login Page

- **Audience move**: no access control → sees how sign-in and roles are enforced
- **Relationships**: sign-in methods → JWT identity → role-based access
- **Title**: Secure sign-in with role-based access
- **Core message**: Users sign in via magic link or Google OAuth; JWT validates identity and controls access by role.
- **Content**:
  - Sign in by email magic link or Google OAuth; identity validated with JWT
  - Session preserved across refresh and navigation; normal users see only their own content, admins get order management
  - Unauthenticated visitors are blocked from protected routes
- **Images**: `auth_login.png` — sign-in page screenshot

#### Slide 51 - Search Function

- **Audience move**: search feels like a black box → sees where it lives and how it behaves
- **Relationships**: header modal → keyword query → result links → stable across navigation
- **Title**: Header search modal with consistent results
- **Core message**: A header modal finds parts by keyword; each result links to a product page, and the modal keeps working after navigation.
- **Content**:
  - Click the header search box to open the modal; results show name and category with fade-in animation
  - Each result links to its product page; links resolve without 404 errors
  - Modal still opens after visiting a product page and returning; search runs on the mock dataset
- **Images**: `search_modal.png` — open search modal with results


#### Slide 52 - PC Builder Summary Page

- **Audience move**: unstable layout and manual totals → sees a fixed table with automatic calculations
- **Relationships**: fixed column widths → stable alignment; selected parts → quantity, unit price, line total
- **Title**: Stable builder summary with automatic totals
- **Core message**: The summary table stays aligned and calculates quantity, unit price and line total automatically.
- **Content**:
  - Fixed column widths; the layout does not shift with long part names
  - Selected parts listed with quantity, unit price and line total calculated automatically
- **Images** (two screenshots stacked vertically):
  - `builder_summary_top.png` — selected parts and unit prices
  - `builder_summary_bottom.png` — quantity and updated line totals

#### Slide 53 - Custom 404 Page

- **Audience move**: default browser error → sees a friendly 404 with a way back
- **Relationships**: invalid route → custom 404 → link back to homepage
- **Title**: Friendly custom 404 with a clear way home
- **Core message**: Invalid routes land on a custom 404 screen that explains the problem and links home.
- **Content**:
  - Invalid or missing product routes show a friendly 404 instead of the browser default
  - The page states the page was not found and links back to the homepage
- **Images**: `custom_404.png` — 404 screen with homepage link

#### Slide 54 - Admin Order Management

- **Audience move**: orders visible to anyone → sees admin-only order handling with permission checks
- **Relationships**: admin role → view orders → accept / delete → backend validation blocks regular users
- **Title**: Admin-only order management
- **Core message**: Admins can view, accept and delete orders; the backend checks admin permission, so regular users cannot act.
- **Content**:
  - Admins view submitted customer orders, accept incoming orders and delete existing ones
  - Backend validates admin permission before each action; regular users cannot access them
- **Images**: `admin_orders.png` — admin order list with accept / delete actions


## X. Speaker Notes Requirements

- **Generation**: enabled
- **Filename**: match each SVG filename under `notes/`
- **Content**: Conversational English notes grounded in each final slide, opened with a [Speaker A–F] section cue; slide 13 notes list the live demo steps and the fallback to slide 12
- **Total duration**: 10 minutes (intro 0:30, requirements 1:30, design 2:30, implementation and demo 2:30, testing and process 1:30, evolution and close 1:30)
- **Notes style**: conversational
- **Presentation purpose**: Walk through the software engineering process of the PC storefront in course order
