<!-- ppt-master-schema: design-spec/v1 -->
# Group 56 Final Video (Dark Hand-Drawn) - Design Spec

## I. Project Information

| Item | Value |
| --- | --- |
| Project Name | group56_final_video |
| Canvas Format | PPT 16:9, 1280 × 720 |
| Page Count | 51 |
| Primary Language | en |
| Target Audience | COMP 3500SEF lecturer and markers of the recorded presentation |
| Communication Intent | Describe the project and its software engineering process: requirements, design, implementation, testing, process, evolution |
| Desired Audience Outcome | The lecturer can see each SE activity applied with real evidence and a clear plan for what comes next |
| Core Message / Ask / Action | 4RC is a storefront, PC Builder and order management system built through a checked software engineering process |
| Delivery Context | Recorded video, 15 to 25 minutes, seven speakers |
| Artifact Afterlife | Recorded and submitted for the course |
| Reading Mode | presentation |
| Content Strategy | Concise slides carrying one claim plus evidence; real code blocks from the repo where they explain; proposed items labelled Proposed · not yet in repo |
| Design Style | Japanese hand-drawn editorial on a dark warm sumi-ink field: chalk-white light-weight type, uneven hand-drawn lines and frames, muted indigo accent, faint paper grain |
| AI Image Acquisition Path | not applicable |
| Generation Mode | continuous |
| Spec Refinement | disabled |
| Speaker Notes | enabled, one speaker label per slide |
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
| dashboard.png | 1440x780 | 1.85 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| tony_heading_catalogue.png | 1912x994 | 1.92 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| tony_heading_builder.png | 1912x994 | 1.92 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| tony_heading_account.png | 1912x994 | 1.92 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| tony_view_specs.png | 1288x370 | 3.48 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image1.png | 1458x992 | 1.47 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image2.png | 1000x620 | 1.61 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image3.png | 1288x889 | 1.45 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image4.png | 1293x944 | 1.37 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image5.png | 1000x500 | 2.00 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_194d1359dea5a1d4.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_1b564c4e30bc4a65.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| home_cover.png | 1184x944 | 1.25 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_d6b736dbc826a44f.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |

## IX. Content Outline

### Part 1: Deck

#### Slide 01 - pc parts storefront

- **Audience move**: has not seen this page -> knows: pc parts storefront
- **Relationships**: none
- **Title**: pc parts storefront
- **Core message**: pc parts storefront.
- **Content**: see 01_pc_parts_storefront.svg
- **Cover impact**: large title with the storefront snapshot on the right

#### Slide 02 - team

- **Audience move**: has not seen this page -> knows: team
- **Relationships**: none
- **Title**: team
- **Core message**: team.
- **Content**: see 02_team.svg

#### Slide 03 - what we will cover

- **Audience move**: has not seen this page -> knows: what we will cover
- **Relationships**: none
- **Title**: what we will cover
- **Core message**: what we will cover.
- **Content**: see 03_what_we_will_cover.svg

#### Slide 04 - one catalogue snapshot feeds every page

- **Audience move**: has not seen this page -> knows: one catalogue snapshot feeds every page
- **Relationships**: none
- **Title**: one catalogue snapshot feeds every page
- **Core message**: one catalogue snapshot feeds every page.
- **Content**: see 04_one_catalogue_snapshot_feeds_every_page.svg

#### Slide 05 - catalogue page design

- **Audience move**: has not seen this page -> knows: catalogue page design
- **Relationships**: none
- **Title**: catalogue page design
- **Core message**: catalogue page design.
- **Content**: see 05_catalogue_page_design.svg

#### Slide 06 - a shared two-bar heading mark

- **Audience move**: has not seen this page -> knows: a shared two-bar heading mark
- **Relationships**: none
- **Title**: a shared two-bar heading mark
- **Core message**: a shared two-bar heading mark.
- **Content**: see 06_a_shared_two_bar_heading_mark.svg

#### Slide 07 - view specs button feedback

- **Audience move**: has not seen this page -> knows: view specs button feedback
- **Relationships**: none
- **Title**: view specs button feedback
- **Core message**: view specs button feedback.
- **Content**: see 07_view_specs_button_feedback.svg

#### Slide 08 - homepage

- **Audience move**: has not seen this page -> knows: homepage
- **Relationships**: none
- **Title**: homepage
- **Core message**: homepage.
- **Content**: see 08_homepage.svg

#### Slide 09 - shared header

- **Audience move**: has not seen this page -> knows: shared header
- **Relationships**: none
- **Title**: shared header
- **Core message**: shared header.
- **Content**: see 09_shared_header.svg

#### Slide 10 - open graph preview

- **Audience move**: has not seen this page -> knows: open graph preview
- **Relationships**: none
- **Title**: open graph preview
- **Core message**: open graph preview.
- **Content**: see 10_open_graph_preview.svg

#### Slide 11 - search from the page header

- **Audience move**: has not seen this page -> knows: search from the page header
- **Relationships**: none
- **Title**: search from the page header
- **Core message**: search from the page header.
- **Content**: see 11_search_from_the_page_header.svg

#### Slide 12 - a clear page for wrong addresses

- **Audience move**: has not seen this page -> knows: a clear page for wrong addresses
- **Relationships**: none
- **Title**: a clear page for wrong addresses
- **Core message**: a clear page for wrong addresses.
- **Content**: see 12_a_clear_page_for_wrong_addresses.svg

#### Slide 13 - pc builder components

- **Audience move**: has not seen this page -> knows: pc builder components
- **Relationships**: none
- **Title**: pc builder components
- **Core message**: pc builder components.
- **Content**: see 13_pc_builder_components.svg

#### Slide 14 - cpu socket compatibility rule

- **Audience move**: has not seen this page -> knows: cpu socket compatibility rule
- **Relationships**: none
- **Title**: cpu socket compatibility rule
- **Core message**: cpu socket compatibility rule.
- **Content**: see 14_cpu_socket_compatibility_rule.svg

#### Slide 15 - the build summary adds it up

- **Audience move**: has not seen this page -> knows: the build summary adds it up
- **Relationships**: none
- **Title**: the build summary adds it up
- **Core message**: the build summary adds it up.
- **Content**: see 15_the_build_summary_adds_it_up.svg

#### Slide 16 - indexeddb concurrency control

- **Audience move**: has not seen this page -> knows: indexeddb concurrency control
- **Relationships**: none
- **Title**: indexeddb concurrency control
- **Core message**: indexeddb concurrency control.
- **Content**: see 16_indexeddb_concurrency_control.svg

#### Slide 17 - mutation testing

- **Audience move**: has not seen this page -> knows: mutation testing
- **Relationships**: none
- **Title**: mutation testing
- **Core message**: mutation testing.
- **Content**: see 17_mutation_testing.svg

#### Slide 18 - sharing builds

- **Audience move**: has not seen this page -> knows: sharing builds
- **Relationships**: none
- **Title**: sharing builds
- **Core message**: sharing builds.
- **Content**: see 18_sharing_builds.svg

#### Slide 19 - sign in or create an account

- **Audience move**: has not seen this page -> knows: sign in or create an account
- **Relationships**: none
- **Title**: sign in or create an account
- **Core message**: sign in or create an account.
- **Content**: see 19_sign_in_or_create_an_account.svg

#### Slide 20 - security by default intro

- **Audience move**: has not seen this page -> knows: security by default intro
- **Relationships**: none
- **Title**: security by default intro
- **Core message**: security by default intro.
- **Content**: see 20_security_by_default_intro.svg

#### Slide 21 - who owns what

- **Audience move**: has not seen this page -> knows: who owns what
- **Relationships**: none
- **Title**: who owns what
- **Core message**: who owns what.
- **Content**: see 21_who_owns_what.svg

#### Slide 22 - browser identity and data boundaries

- **Audience move**: has not seen this page -> knows: browser identity and data boundaries
- **Relationships**: none
- **Title**: browser identity and data boundaries
- **Core message**: browser identity and data boundaries.
- **Content**: see 22_browser_identity_and_data_boundaries.svg

#### Slide 23 - sign in with oauth

- **Audience move**: has not seen this page -> knows: sign in with oauth
- **Relationships**: none
- **Title**: sign in with oauth
- **Core message**: sign in with oauth.
- **Content**: see 23_sign_in_with_oauth.svg

#### Slide 24 - backend trusts nothing

- **Audience move**: has not seen this page -> knows: backend trusts nothing
- **Relationships**: none
- **Title**: backend trusts nothing
- **Core message**: backend trusts nothing.
- **Content**: see 24_backend_trusts_nothing.svg

#### Slide 25 - little to attack

- **Audience move**: has not seen this page -> knows: little to attack
- **Relationships**: none
- **Title**: little to attack
- **Core message**: little to attack.
- **Content**: see 25_little_to_attack.svg

#### Slide 26 - safe deployment

- **Audience move**: has not seen this page -> knows: safe deployment
- **Relationships**: none
- **Title**: safe deployment
- **Core message**: safe deployment.
- **Content**: see 26_safe_deployment.svg

#### Slide 27 - saved builds

- **Audience move**: has not seen this page -> knows: saved builds
- **Relationships**: none
- **Title**: saved builds
- **Core message**: saved builds.
- **Content**: see 27_saved_builds.svg

#### Slide 28 - place an order from the build summary

- **Audience move**: has not seen this page -> knows: place an order from the build summary
- **Relationships**: none
- **Title**: place an order from the build summary
- **Core message**: place an order from the build summary.
- **Content**: see 28_place_an_order_from_the_build_summary.svg

#### Slide 29 - stock reservation

- **Audience move**: has not seen this page -> knows: stock reservation
- **Relationships**: none
- **Title**: stock reservation
- **Core message**: stock reservation.
- **Content**: see 29_stock_reservation.svg

#### Slide 30 - my orders

- **Audience move**: has not seen this page -> knows: my orders
- **Relationships**: none
- **Title**: my orders
- **Core message**: my orders.
- **Content**: see 30_my_orders.svg

#### Slide 31 - staff overview

- **Audience move**: has not seen this page -> knows: staff overview
- **Relationships**: none
- **Title**: staff overview
- **Core message**: staff overview.
- **Content**: see 31_staff_overview.svg

#### Slide 32 - admin actions

- **Audience move**: has not seen this page -> knows: admin actions
- **Relationships**: none
- **Title**: admin actions
- **Core message**: admin actions.
- **Content**: see 32_admin_actions.svg

#### Slide 33 - dashboard ui

- **Audience move**: has not seen this page -> knows: dashboard ui
- **Relationships**: none
- **Title**: dashboard ui
- **Core message**: dashboard ui.
- **Content**: see 33_dashboard_ui.svg

#### Slide 34 - admin order management

- **Audience move**: has not seen this page -> knows: admin order management
- **Relationships**: none
- **Title**: admin order management
- **Core message**: admin order management.
- **Content**: see 34_admin_order_management.svg

#### Slide 35 - cancel release delete

- **Audience move**: has not seen this page -> knows: cancel release delete
- **Relationships**: none
- **Title**: cancel release delete
- **Core message**: cancel release delete.
- **Content**: see 35_cancel_release_delete.svg

#### Slide 36 - manual qa 47

- **Audience move**: has not seen this page -> knows: manual qa 47
- **Relationships**: none
- **Title**: manual qa 47
- **Core message**: manual qa 47.
- **Content**: see 36_manual_qa_47.svg

#### Slide 37 - product management

- **Audience move**: has not seen this page -> knows: product management
- **Relationships**: none
- **Title**: product management
- **Core message**: product management.
- **Content**: see 37_product_management.svg

#### Slide 38 - secure image upload

- **Audience move**: has not seen this page -> knows: secure image upload
- **Relationships**: none
- **Title**: secure image upload
- **Core message**: secure image upload.
- **Content**: see 38_secure_image_upload.svg

#### Slide 39 - how we ship

- **Audience move**: has not seen this page -> knows: how we ship
- **Relationships**: none
- **Title**: how we ship
- **Core message**: how we ship.
- **Content**: see 39_how_we_ship.svg

#### Slide 40 - what 4rc delivers today

- **Audience move**: has not seen this page -> knows: what 4rc delivers today
- **Relationships**: none
- **Title**: what 4rc delivers today
- **Core message**: what 4rc delivers today.
- **Content**: see 40_what_4rc_delivers_today.svg

#### Slide 41 - appendix

- **Audience move**: has not seen this page -> knows: appendix
- **Relationships**: none
- **Title**: appendix
- **Core message**: appendix.
- **Content**: see 41_appendix.svg

#### Slide 42 - requirements engineering

- **Audience move**: has not seen this page -> knows: requirements engineering
- **Relationships**: none
- **Title**: requirements engineering
- **Core message**: requirements engineering.
- **Content**: see 42_requirements_engineering.svg

#### Slide 43 - quality goals and how we check them

- **Audience move**: has not seen this page -> knows: quality goals and how we check them
- **Relationships**: none
- **Title**: quality goals and how we check them
- **Core message**: quality goals and how we check them.
- **Content**: see 43_quality_goals_and_how_we_check_them.svg

#### Slide 44 - who uses 4rc

- **Audience move**: has not seen this page -> knows: who uses 4rc
- **Relationships**: none
- **Title**: who uses 4rc
- **Core message**: who uses 4rc.
- **Content**: see 44_who_uses_4rc.svg

#### Slide 45 - we built three prototypes and chose a

- **Audience move**: has not seen this page -> knows: we built three prototypes and chose a
- **Relationships**: none
- **Title**: we built three prototypes and chose a
- **Core message**: we built three prototypes and chose a.
- **Content**: see 45_we_built_three_prototypes_and_chose_a.svg

#### Slide 46 - three main flows

- **Audience move**: has not seen this page -> knows: three main flows
- **Relationships**: none
- **Title**: three main flows
- **Core message**: three main flows.
- **Content**: see 46_three_main_flows.svg

#### Slide 47 - where we check the website

- **Audience move**: has not seen this page -> knows: where we check the website
- **Relationships**: none
- **Title**: where we check the website
- **Core message**: where we check the website.
- **Content**: see 47_where_we_check_the_website.svg

#### Slide 48 - how we build our tests

- **Audience move**: has not seen this page -> knows: how we build our tests
- **Relationships**: none
- **Title**: how we build our tests
- **Core message**: how we build our tests.
- **Content**: see 48_how_we_build_our_tests.svg

#### Slide 49 - every change goes through a pull request

- **Audience move**: has not seen this page -> knows: every change goes through a pull request
- **Relationships**: none
- **Title**: every change goes through a pull request
- **Core message**: every change goes through a pull request.
- **Content**: see 49_every_change_goes_through_a_pull_request.svg

#### Slide 50 - current test evidence

- **Audience move**: has not seen this page -> knows: current test evidence
- **Relationships**: none
- **Title**: current test evidence
- **Core message**: current test evidence.
- **Content**: see 50_current_test_evidence.svg

#### Slide 51 - next steps for 4rc

- **Audience move**: has not seen this page -> knows: next steps for 4rc
- **Relationships**: none
- **Title**: next steps for 4rc
- **Core message**: next steps for 4rc.
- **Content**: see 51_next_steps_for_4rc.svg

## X. Speaker Notes Requirements

- One `# NN_name` section per slide in `notes/total.md`, starting with `[Speaker 1]` to `[Speaker 7]`.
- Notes are read aloud: no URLs, source lines or stage directions. Those live in `sources/`.

