<!-- ppt-master-schema: design-spec/v1 -->
# Group 56 Final Video (Dark Hand-Drawn) - Design Spec

## I. Project Information

| Item | Value |
| --- | --- |
| Project Name | group56_final_video |
| Canvas Format | PPT 16:9, 1280 × 720 |
| Page Count | 90 |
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
| image1.png | 1458x992 | 1.47 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image2.png | 1000x620 | 1.61 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image3.png | 1288x889 | 1.45 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image4.png | 1293x944 | 1.37 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image5.png | 1000x500 | 2.00 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_030edf356499edbd.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_0cb0fbb4a7efaa1a.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_1857248d37cc02a0.png | 780x565 | 1.38 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_194d1359dea5a1d4.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_1b564c4e30bc4a65.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_1f779e4fd43135f4.png | 1232x510 | 2.42 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_29f72df80c2ed46e.png | 780x565 | 1.38 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_32a3c9165309074e.png | 390x844 | 0.46 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_76da3e3b17d4be05.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_8ad1aac2fd699427.png | 1070x138 | 7.75 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_90aa5c4e5e7e8461.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_ac6407bf7be89cda.png | 752x178 | 4.22 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_c4901028ab175351.png | 752x48 | 15.67 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_d6b736dbc826a44f.png | 1440x900 | 1.60 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |
| image_faf3ca441c329151.png | 780x565 | 1.38 | Evidence | Screenshot | Project screenshot | adaptive | user | Existing | website repo | no-overlay | evidence |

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

#### Slide 06 - homepage

- **Audience move**: has not seen this page -> knows: homepage
- **Relationships**: none
- **Title**: homepage
- **Core message**: homepage.
- **Content**: see 06_homepage.svg

#### Slide 07 - shared header

- **Audience move**: has not seen this page -> knows: shared header
- **Relationships**: none
- **Title**: shared header
- **Core message**: shared header.
- **Content**: see 07_shared_header.svg

#### Slide 08 - open graph preview

- **Audience move**: has not seen this page -> knows: open graph preview
- **Relationships**: none
- **Title**: open graph preview
- **Core message**: open graph preview.
- **Content**: see 08_open_graph_preview.svg

#### Slide 09 - search from the page header

- **Audience move**: has not seen this page -> knows: search from the page header
- **Relationships**: none
- **Title**: search from the page header
- **Core message**: search from the page header.
- **Content**: see 09_search_from_the_page_header.svg

#### Slide 10 - a clear page for wrong addresses

- **Audience move**: has not seen this page -> knows: a clear page for wrong addresses
- **Relationships**: none
- **Title**: a clear page for wrong addresses
- **Core message**: a clear page for wrong addresses.
- **Content**: see 10_a_clear_page_for_wrong_addresses.svg

#### Slide 11 - pc builder components

- **Audience move**: has not seen this page -> knows: pc builder components
- **Relationships**: none
- **Title**: pc builder components
- **Core message**: pc builder components.
- **Content**: see 11_pc_builder_components.svg

#### Slide 12 - cpu socket compatibility rule

- **Audience move**: has not seen this page -> knows: cpu socket compatibility rule
- **Relationships**: none
- **Title**: cpu socket compatibility rule
- **Core message**: cpu socket compatibility rule.
- **Content**: see 12_cpu_socket_compatibility_rule.svg

#### Slide 13 - the build summary adds it up

- **Audience move**: has not seen this page -> knows: the build summary adds it up
- **Relationships**: none
- **Title**: the build summary adds it up
- **Core message**: the build summary adds it up.
- **Content**: see 13_the_build_summary_adds_it_up.svg

#### Slide 14 - indexeddb concurrency control

- **Audience move**: has not seen this page -> knows: indexeddb concurrency control
- **Relationships**: none
- **Title**: indexeddb concurrency control
- **Core message**: indexeddb concurrency control.
- **Content**: see 14_indexeddb_concurrency_control.svg

#### Slide 15 - mutation testing

- **Audience move**: has not seen this page -> knows: mutation testing
- **Relationships**: none
- **Title**: mutation testing
- **Core message**: mutation testing.
- **Content**: see 15_mutation_testing.svg

#### Slide 16 - sharing builds

- **Audience move**: has not seen this page -> knows: sharing builds
- **Relationships**: none
- **Title**: sharing builds
- **Core message**: sharing builds.
- **Content**: see 16_sharing_builds.svg

#### Slide 17 - sign in or create an account

- **Audience move**: has not seen this page -> knows: sign in or create an account
- **Relationships**: none
- **Title**: sign in or create an account
- **Core message**: sign in or create an account.
- **Content**: see 17_sign_in_or_create_an_account.svg

#### Slide 18 - security by default intro

- **Audience move**: has not seen this page -> knows: security by default intro
- **Relationships**: none
- **Title**: security by default intro
- **Core message**: security by default intro.
- **Content**: see 18_security_by_default_intro.svg

#### Slide 19 - who owns what

- **Audience move**: has not seen this page -> knows: who owns what
- **Relationships**: none
- **Title**: who owns what
- **Core message**: who owns what.
- **Content**: see 19_who_owns_what.svg

#### Slide 20 - browser identity and data boundaries

- **Audience move**: has not seen this page -> knows: browser identity and data boundaries
- **Relationships**: none
- **Title**: browser identity and data boundaries
- **Core message**: browser identity and data boundaries.
- **Content**: see 20_browser_identity_and_data_boundaries.svg

#### Slide 21 - sign in with oauth

- **Audience move**: has not seen this page -> knows: sign in with oauth
- **Relationships**: none
- **Title**: sign in with oauth
- **Core message**: sign in with oauth.
- **Content**: see 21_sign_in_with_oauth.svg

#### Slide 22 - backend trusts nothing

- **Audience move**: has not seen this page -> knows: backend trusts nothing
- **Relationships**: none
- **Title**: backend trusts nothing
- **Core message**: backend trusts nothing.
- **Content**: see 22_backend_trusts_nothing.svg

#### Slide 23 - little to attack

- **Audience move**: has not seen this page -> knows: little to attack
- **Relationships**: none
- **Title**: little to attack
- **Core message**: little to attack.
- **Content**: see 23_little_to_attack.svg

#### Slide 24 - safe deployment

- **Audience move**: has not seen this page -> knows: safe deployment
- **Relationships**: none
- **Title**: safe deployment
- **Core message**: safe deployment.
- **Content**: see 24_safe_deployment.svg

#### Slide 25 - saved builds

- **Audience move**: has not seen this page -> knows: saved builds
- **Relationships**: none
- **Title**: saved builds
- **Core message**: saved builds.
- **Content**: see 25_saved_builds.svg

#### Slide 26 - place an order from the build summary

- **Audience move**: has not seen this page -> knows: place an order from the build summary
- **Relationships**: none
- **Title**: place an order from the build summary
- **Core message**: place an order from the build summary.
- **Content**: see 26_place_an_order_from_the_build_summary.svg

#### Slide 27 - stock reservation

- **Audience move**: has not seen this page -> knows: stock reservation
- **Relationships**: none
- **Title**: stock reservation
- **Core message**: stock reservation.
- **Content**: see 27_stock_reservation.svg

#### Slide 28 - my orders

- **Audience move**: has not seen this page -> knows: my orders
- **Relationships**: none
- **Title**: my orders
- **Core message**: my orders.
- **Content**: see 28_my_orders.svg

#### Slide 29 - staff overview

- **Audience move**: has not seen this page -> knows: staff overview
- **Relationships**: none
- **Title**: staff overview
- **Core message**: staff overview.
- **Content**: see 29_staff_overview.svg

#### Slide 30 - admin actions

- **Audience move**: has not seen this page -> knows: admin actions
- **Relationships**: none
- **Title**: admin actions
- **Core message**: admin actions.
- **Content**: see 30_admin_actions.svg

#### Slide 31 - dashboard ui

- **Audience move**: has not seen this page -> knows: dashboard ui
- **Relationships**: none
- **Title**: dashboard ui
- **Core message**: dashboard ui.
- **Content**: see 31_dashboard_ui.svg

#### Slide 32 - admin order management

- **Audience move**: has not seen this page -> knows: admin order management
- **Relationships**: none
- **Title**: admin order management
- **Core message**: admin order management.
- **Content**: see 32_admin_order_management.svg

#### Slide 33 - cancel release delete

- **Audience move**: has not seen this page -> knows: cancel release delete
- **Relationships**: none
- **Title**: cancel release delete
- **Core message**: cancel release delete.
- **Content**: see 33_cancel_release_delete.svg

#### Slide 34 - manual qa 47

- **Audience move**: has not seen this page -> knows: manual qa 47
- **Relationships**: none
- **Title**: manual qa 47
- **Core message**: manual qa 47.
- **Content**: see 34_manual_qa_47.svg

#### Slide 35 - product management

- **Audience move**: has not seen this page -> knows: product management
- **Relationships**: none
- **Title**: product management
- **Core message**: product management.
- **Content**: see 35_product_management.svg

#### Slide 36 - secure image upload

- **Audience move**: has not seen this page -> knows: secure image upload
- **Relationships**: none
- **Title**: secure image upload
- **Core message**: secure image upload.
- **Content**: see 36_secure_image_upload.svg

#### Slide 37 - how we ship

- **Audience move**: has not seen this page -> knows: how we ship
- **Relationships**: none
- **Title**: how we ship
- **Core message**: how we ship.
- **Content**: see 37_how_we_ship.svg

#### Slide 38 - what 4rc delivers today

- **Audience move**: has not seen this page -> knows: what 4rc delivers today
- **Relationships**: none
- **Title**: what 4rc delivers today
- **Core message**: what 4rc delivers today.
- **Content**: see 38_what_4rc_delivers_today.svg

#### Slide 39 - appendix

- **Audience move**: has not seen this page -> knows: appendix
- **Relationships**: none
- **Title**: appendix
- **Core message**: appendix.
- **Content**: see 39_appendix.svg

#### Slide 40 - what users need

- **Audience move**: has not seen this page -> knows: what users need
- **Relationships**: none
- **Title**: what users need
- **Core message**: what users need.
- **Content**: see 40_what_users_need.svg

#### Slide 41 - pc builders need specs they can compare 

- **Audience move**: has not seen this page -> knows: pc builders need specs they can compare 
- **Relationships**: none
- **Title**: pc builders need specs they can compare 
- **Core message**: pc builders need specs they can compare .
- **Content**: see 41_pc_builders_need_specs_they_can_compare_.svg

#### Slide 42 - requirements engineering

- **Audience move**: has not seen this page -> knows: requirements engineering
- **Relationships**: none
- **Title**: requirements engineering
- **Core message**: requirements engineering.
- **Content**: see 42_requirements_engineering.svg

#### Slide 43 - six shopper stories guide the storefront

- **Audience move**: has not seen this page -> knows: six shopper stories guide the storefront
- **Relationships**: none
- **Title**: six shopper stories guide the storefront
- **Core message**: six shopper stories guide the storefront.
- **Content**: see 43_six_shopper_stories_guide_the_storefront.svg

#### Slide 44 - what shoppers and staff can do

- **Audience move**: has not seen this page -> knows: what shoppers and staff can do
- **Relationships**: none
- **Title**: what shoppers and staff can do
- **Core message**: what shoppers and staff can do.
- **Content**: see 44_what_shoppers_and_staff_can_do.svg

#### Slide 45 - quality goals and how we check them

- **Audience move**: has not seen this page -> knows: quality goals and how we check them
- **Relationships**: none
- **Title**: quality goals and how we check them
- **Core message**: quality goals and how we check them.
- **Content**: see 45_quality_goals_and_how_we_check_them.svg

#### Slide 46 - from requirement to test

- **Audience move**: has not seen this page -> knows: from requirement to test
- **Relationships**: none
- **Title**: from requirement to test
- **Core message**: from requirement to test.
- **Content**: see 46_from_requirement_to_test.svg

#### Slide 47 - how it fits together

- **Audience move**: has not seen this page -> knows: how it fits together
- **Relationships**: none
- **Title**: how it fits together
- **Core message**: how it fits together.
- **Content**: see 47_how_it_fits_together.svg

#### Slide 48 - the system boundary

- **Audience move**: has not seen this page -> knows: the system boundary
- **Relationships**: none
- **Title**: the system boundary
- **Core message**: the system boundary.
- **Content**: see 48_the_system_boundary.svg

#### Slide 49 - who uses 4rc

- **Audience move**: has not seen this page -> knows: who uses 4rc
- **Relationships**: none
- **Title**: who uses 4rc
- **Core message**: who uses 4rc.
- **Content**: see 49_who_uses_4rc.svg

#### Slide 50 - we built three prototypes and chose a

- **Audience move**: has not seen this page -> knows: we built three prototypes and chose a
- **Relationships**: none
- **Title**: we built three prototypes and chose a
- **Core message**: we built three prototypes and chose a.
- **Content**: see 50_we_built_three_prototypes_and_chose_a.svg

#### Slide 51 - how the home page fits together

- **Audience move**: has not seen this page -> knows: how the home page fits together
- **Relationships**: none
- **Title**: how the home page fits together
- **Core message**: how the home page fits together.
- **Content**: see 51_how_the_home_page_fits_together.svg

#### Slide 52 - how search works

- **Audience move**: has not seen this page -> knows: how search works
- **Relationships**: none
- **Title**: how search works
- **Core message**: how search works.
- **Content**: see 52_how_search_works.svg

#### Slide 53 - filtering parts in the builder

- **Audience move**: has not seen this page -> knows: filtering parts in the builder
- **Relationships**: none
- **Title**: filtering parts in the builder
- **Core message**: filtering parts in the builder.
- **Content**: see 53_filtering_parts_in_the_builder.svg

#### Slide 54 - pc builder sequence

- **Audience move**: has not seen this page -> knows: pc builder sequence
- **Relationships**: none
- **Title**: pc builder sequence
- **Core message**: pc builder sequence.
- **Content**: see 54_pc_builder_sequence.svg

#### Slide 55 - three main flows

- **Audience move**: has not seen this page -> knows: three main flows
- **Relationships**: none
- **Title**: three main flows
- **Core message**: three main flows.
- **Content**: see 55_three_main_flows.svg

#### Slide 56 - how we built it

- **Audience move**: has not seen this page -> knows: how we built it
- **Relationships**: none
- **Title**: how we built it
- **Core message**: how we built it.
- **Content**: see 56_how_we_built_it.svg

#### Slide 57 - how 4rc is implemented

- **Audience move**: has not seen this page -> knows: how 4rc is implemented
- **Relationships**: none
- **Title**: how 4rc is implemented
- **Core message**: how 4rc is implemented.
- **Content**: see 57_how_4rc_is_implemented.svg

#### Slide 58 - security by default

- **Audience move**: has not seen this page -> knows: security by default
- **Relationships**: none
- **Title**: security by default
- **Core message**: security by default.
- **Content**: see 58_security_by_default.svg

#### Slide 59 - a go api in front of mongodb

- **Audience move**: has not seen this page -> knows: a go api in front of mongodb
- **Relationships**: none
- **Title**: a go api in front of mongodb
- **Core message**: a go api in front of mongodb.
- **Content**: see 59_a_go_api_in_front_of_mongodb.svg

#### Slide 60 - recorded storefront and builder screens

- **Audience move**: has not seen this page -> knows: recorded storefront and builder screens
- **Relationships**: none
- **Title**: recorded storefront and builder screens
- **Core message**: recorded storefront and builder screens.
- **Content**: see 60_recorded_storefront_and_builder_screens.svg

#### Slide 61 - staff operations demo

- **Audience move**: has not seen this page -> knows: staff operations demo
- **Relationships**: none
- **Title**: staff operations demo
- **Core message**: staff operations demo.
- **Content**: see 61_staff_operations_demo.svg

#### Slide 62 - demo the shopper and staff journeys

- **Audience move**: has not seen this page -> knows: demo the shopper and staff journeys
- **Relationships**: none
- **Title**: demo the shopper and staff journeys
- **Core message**: demo the shopper and staff journeys.
- **Content**: see 62_demo_the_shopper_and_staff_journeys.svg

#### Slide 63 - how we know it works

- **Audience move**: has not seen this page -> knows: how we know it works
- **Relationships**: none
- **Title**: how we know it works
- **Core message**: how we know it works.
- **Content**: see 63_how_we_know_it_works.svg

#### Slide 64 - where we check the website

- **Audience move**: has not seen this page -> knows: where we check the website
- **Relationships**: none
- **Title**: where we check the website
- **Core message**: where we check the website.
- **Content**: see 64_where_we_check_the_website.svg

#### Slide 65 - example based vs property based

- **Audience move**: has not seen this page -> knows: example based vs property based
- **Relationships**: none
- **Title**: example based vs property based
- **Core message**: example based vs property based.
- **Content**: see 65_example_based_vs_property_based.svg

#### Slide 66 - the loop

- **Audience move**: has not seen this page -> knows: the loop
- **Relationships**: none
- **Title**: the loop
- **Core message**: the loop.
- **Content**: see 66_the_loop.svg

#### Slide 67 - two things we write

- **Audience move**: has not seen this page -> knows: two things we write
- **Relationships**: none
- **Title**: two things we write
- **Core message**: two things we write.
- **Content**: see 67_two_things_we_write.svg

#### Slide 68 - when a rule breaks

- **Audience move**: has not seen this page -> knows: when a rule breaks
- **Relationships**: none
- **Title**: when a rule breaks
- **Core message**: when a rule breaks.
- **Content**: see 68_when_a_rule_breaks.svg

#### Slide 69 - what it found on our site

- **Audience move**: has not seen this page -> knows: what it found on our site
- **Relationships**: none
- **Title**: what it found on our site
- **Core message**: what it found on our site.
- **Content**: see 69_what_it_found_on_our_site.svg

#### Slide 70 - let s see it run

- **Audience move**: has not seen this page -> knows: let s see it run
- **Relationships**: none
- **Title**: let s see it run
- **Core message**: let s see it run.
- **Content**: see 70_let_s_see_it_run.svg

#### Slide 71 - how we validate the storefront

- **Audience move**: has not seen this page -> knows: how we validate the storefront
- **Relationships**: none
- **Title**: how we validate the storefront
- **Core message**: how we validate the storefront.
- **Content**: see 71_how_we_validate_the_storefront.svg

#### Slide 72 - valid use case compatible pc parts

- **Audience move**: has not seen this page -> knows: valid use case compatible pc parts
- **Relationships**: none
- **Title**: valid use case compatible pc parts
- **Core message**: valid use case compatible pc parts.
- **Content**: see 72_valid_use_case_compatible_pc_parts.svg

#### Slide 73 - invalid use case cpu and motherboard soc

- **Audience move**: has not seen this page -> knows: invalid use case cpu and motherboard soc
- **Relationships**: none
- **Title**: invalid use case cpu and motherboard soc
- **Core message**: invalid use case cpu and motherboard soc.
- **Content**: see 73_invalid_use_case_cpu_and_motherboard_soc.svg

#### Slide 74 - testing found a navigation stall

- **Audience move**: has not seen this page -> knows: testing found a navigation stall
- **Relationships**: none
- **Title**: testing found a navigation stall
- **Core message**: testing found a navigation stall.
- **Content**: see 74_testing_found_a_navigation_stall.svg

#### Slide 75 - how we build our tests

- **Audience move**: has not seen this page -> knows: how we build our tests
- **Relationships**: none
- **Title**: how we build our tests
- **Core message**: how we build our tests.
- **Content**: see 75_how_we_build_our_tests.svg

#### Slide 76 - test search with varied input

- **Audience move**: has not seen this page -> knows: test search with varied input
- **Relationships**: none
- **Title**: test search with varied input
- **Core message**: test search with varied input.
- **Content**: see 76_test_search_with_varied_input.svg

#### Slide 77 - check the responsive layout

- **Audience move**: has not seen this page -> knows: check the responsive layout
- **Relationships**: none
- **Title**: check the responsive layout
- **Core message**: check the responsive layout.
- **Content**: see 77_check_the_responsive_layout.svg

#### Slide 78 - link requirements to verifiable checks

- **Audience move**: has not seen this page -> knows: link requirements to verifiable checks
- **Relationships**: none
- **Title**: link requirements to verifiable checks
- **Core message**: link requirements to verifiable checks.
- **Content**: see 78_link_requirements_to_verifiable_checks.svg

#### Slide 79 - how we work

- **Audience move**: has not seen this page -> knows: how we work
- **Relationships**: none
- **Title**: how we work
- **Core message**: how we work.
- **Content**: see 79_how_we_work.svg

#### Slide 80 - what we delivered in stages

- **Audience move**: has not seen this page -> knows: what we delivered in stages
- **Relationships**: none
- **Title**: what we delivered in stages
- **Core message**: what we delivered in stages.
- **Content**: see 80_what_we_delivered_in_stages.svg

#### Slide 81 - every change goes through a pull request

- **Audience move**: has not seen this page -> knows: every change goes through a pull request
- **Relationships**: none
- **Title**: every change goes through a pull request
- **Core message**: every change goes through a pull request.
- **Content**: see 81_every_change_goes_through_a_pull_request.svg

#### Slide 82 - agents work inside our pull request loop

- **Audience move**: has not seen this page -> knows: agents work inside our pull request loop
- **Relationships**: none
- **Title**: agents work inside our pull request loop
- **Core message**: agents work inside our pull request loop.
- **Content**: see 82_agents_work_inside_our_pull_request_loop.svg

#### Slide 83 - how the frontend is deployed

- **Audience move**: has not seen this page -> knows: how the frontend is deployed
- **Relationships**: none
- **Title**: how the frontend is deployed
- **Core message**: how the frontend is deployed.
- **Content**: see 83_how_the_frontend_is_deployed.svg

#### Slide 84 - what comes next

- **Audience move**: has not seen this page -> knows: what comes next
- **Relationships**: none
- **Title**: what comes next
- **Core message**: what comes next.
- **Content**: see 84_what_comes_next.svg

#### Slide 85 - how the website evolved

- **Audience move**: has not seen this page -> knows: how the website evolved
- **Relationships**: none
- **Title**: how the website evolved
- **Core message**: how the website evolved.
- **Content**: see 85_how_the_website_evolved.svg

#### Slide 86 - github actions checks pull requests

- **Audience move**: has not seen this page -> knows: github actions checks pull requests
- **Relationships**: none
- **Title**: github actions checks pull requests
- **Core message**: github actions checks pull requests.
- **Content**: see 86_github_actions_checks_pull_requests.svg

#### Slide 87 - current test evidence

- **Audience move**: has not seen this page -> knows: current test evidence
- **Relationships**: none
- **Title**: current test evidence
- **Core message**: current test evidence.
- **Content**: see 87_current_test_evidence.svg

#### Slide 88 - docker runs the account backend

- **Audience move**: has not seen this page -> knows: docker runs the account backend
- **Relationships**: none
- **Title**: docker runs the account backend
- **Core message**: docker runs the account backend.
- **Content**: see 88_docker_runs_the_account_backend.svg

#### Slide 89 - next steps for 4rc

- **Audience move**: has not seen this page -> knows: next steps for 4rc
- **Relationships**: none
- **Title**: next steps for 4rc
- **Core message**: next steps for 4rc.
- **Content**: see 89_next_steps_for_4rc.svg

#### Slide 90 - extend stock coverage safely

- **Audience move**: has not seen this page -> knows: extend stock coverage safely
- **Relationships**: none
- **Title**: extend stock coverage safely
- **Core message**: extend stock coverage safely.
- **Content**: see 90_extend_stock_coverage_safely.svg

## X. Speaker Notes Requirements

- One `# NN_name` section per slide in `notes/total.md`, starting with `[Speaker 1]` to `[Speaker 7]`.
- Notes are read aloud: no URLs, source lines or stage directions. Those live in `sources/`.

