# 01_cover

[Speaker A · 0:00] Good morning. We are Group 56. Our group topic is the Logistics Management System, and we present its first part, a PC parts storefront. Here is how we designed, built and tested it.

---

# 02_agenda

[Speaker A] We will go through the five course activities, show the live site, and explain our review and deployment process.

---

# 03_section_requirements

[Speaker B] What users need.

---

# 04_problem_users

[Speaker B · 0:30] The live storefront is for shoppers who need comparable specs. It includes a catalogue, individual product pages and the PC Builder. Ordering, stock, payments and delivery are planned.

---

# 05_functional_requirements

[Speaker B] These six user stories cover browsing, finding parts, checking specs and using the Builder. Search supports model variations and selected brand aliases. The compatibility acceptance case keeps both parts selected and shows a warning. Ordering, stock, payments and delivery are planned.

---

# 06_use_cases

[Speaker B] This diagram shows what a shopper can do on the site: browse the catalogue, filter by category, search for parts, open a product page, and build a PC and check that the parts fit. The dashed box is the system boundary.

---

# 07_nonfunctional_requirements

[Speaker B] The production build emits static HTML. Scripted browser checks exercise specific layout, touch target and keyboard behaviours. The type check verifies the typed catalogue.

---

# 08_requirement_evidence

[Speaker B] Bun tests exercise model variants, supported brand aliases and unique product slugs. The recorded Bun suite passed 38 tests. Separate browser checks exercise layout and touch targets at four widths.

---

# 09_section_design

[Speaker C] How it fits together.

---

# 10_context

[Speaker C] The shopper uses the storefront, which Cloudflare Workers hosts. Today they can browse, search, filter and build a PC. Ordering, stock, payments and delivery are planned.

---

# 11_architecture

[Speaker C · 2:00] Astro generates static HTML, scripts and assets. Cloudflare serves those files. In the browser, shoppers can search and filter, check compatibility, and save or restore builds from local storage. Ordering, stock, payments and delivery are planned.

---

# 12_design_alternatives

[Speaker C] Before writing the real site, we built three prototypes. A was a catalogue that groups parts by role. B was a workbench that shows one build sheet at a time, but it was too narrow for browsing. C was a system map that shows how parts connect, but it was too complex for version one. We chose A because it fits our user stories best. C's idea came back in the PC builder, which checks that parts fit together.

---

# 13_component_structure

[Speaker C] BaseLayout provides the shared header and footer. The home page content slot includes CategoryNav with All components plus eight categories, and two ProductGrid instances for new arrivals and motherboards and cooling.

---

# 14_data_model

[Speaker D · 3:30] BuildState always has at least one build. A build has up to eight selected slots, one per category. A BuildPart stores its quantity and slug. Product lookup uses both the slot and slug, and ProductMatch supplies compatibility facts.

---

# 15_search_sequence

[Speaker D] The live catalogue returns one result for the full-width query ＲＴＸ４０７０. The catalogue normalizes character width, case and punctuation, then requires each search term to match. The screenshot shows the ASUS TUF Gaming GeForce RTX 4070 SUPER.

---

# 16_search_interaction

[Speaker C] The picker calls filterParts and receives the filtered list. Compatible only calls filterOptions with the active slot, build and filtered list. Show all parts keeps that list and marks fitting options. The picker updates the visible rows and Parts count in either mode.

---

# 17_section_implementation

[Speaker D] How we built it.

---

# 18_tech_stack

[Speaker D · 4:30] Astro builds the home, catalogue, product details and builder as static pages. UnoCSS styles the site, Bun runs the tools and Cloudflare serves the output. On the builder page, browser code runs the compatibility rules and saves builds locally.

---

# 19_live_screens

[Speaker D] The live Builder keeps both selected parts when the socket check flags an AM5 CPU and an LGA1700 board. The selected parts total HK$ 4,598 in both the picker and summary. The other screenshots show the live catalogue, product detail and mobile home.

---

# 20_demo

[Speaker D] Open website.ummit.workers.dev/build/. Select parts and review any compatibility feedback. Continue editing to change parts, or open View summary to see the selected parts and total. The warning in our live example leaves both parts selected and the summary available.

---

# 21_section_testing

[Speaker E] How we know it works.

---

# 22_testing_map

[Speaker E · 7:00] The recorded Bun suite passed 38 tests, including catalogue, share-link and simulated two-tab tests. Scripted browser checks run at four widths, and Bombadil explores the UI using properties. These browser runs are separate from the Bun result. Cloudflare builds and deploys after changes reach main.

---

# 23_bombadil_vs

[Speaker E] Scripted browser checks replay chosen examples, while Bombadil explores the UI and checks properties. The share and save sweep covers five possibilities per slot: four products and an empty slot. With eight slots and quantity one for selected parts, that is 390,625 configurations.

---

# 24_bombadil_loop

[Speaker E] Bombadil observes the page, chooses an on-screen action, executes it, checks properties and saves a trace. This is a separate browser exploration run.

---

# 25_bombadil_rules

[Speaker E] The extractor reads the current UI state, and the properties check behaviours such as product counts, totals and image descriptions. These are Bombadil browser checks.

---

# 26_bombadil_violation

[Speaker E] A Bombadil violation records the property and observed page state. The saved trace supports inspection and replay. Replay can differ if the page behaves differently.

---

# 27_bombadil_findings

[Speaker E] The recorded Bombadil work exposed a view-transition stall and a separate Chrome history-rate issue in the test environment. The trace prompted investigation in both cases.

---

# 28_bombadil_video

[Speaker E] This seventeen-second Bombadil clip shows a separate browser exploration run. It visits the home page, the catalogue, the Builder and product pages.

---

# 29_testing

[Speaker E · 6:30] The historical CI snapshot passed 38 Bun tests. For the US3 example, the live catalogue returned one RTX 4070 SUPER result for the full-width model query. The stale-save finding comes from a simulated two-tab case.

---

# 30_regression_workflow

[Speaker E] The regression workflow starts with reproduction and an expected outcome. After a fix, rerun the test and keep the case in the suite.

---

# 31_save_regression_cases

[Speaker E] The automated save test exercises two cases without Web Locks. A fresh build saves, while an old draft is refused when the test can observe a newer stored build.

---

# 32_cached_save_finding

[Speaker E] In the simulated two-tab test, Tab B reads an older copy and then overwrites Tab A’s newer save. The reproduction assertion documents a possible lost update in that model.

---

# 33_test_search

[Speaker E] The test covers model formatting, word order and supported English and Chinese brand aliases. The markup-shaped query returns no match.

---

# 34_test_browser

[Speaker E] The separate scripted browser check runs at 320, 390, 768 and 1440 pixels. It checks columns, overflow and mobile control height.

---

# 35_test_traceability

[Speaker E] Each row pairs a user story with evidence. The compatibility test checks the socket mismatch rule. The live example separately shows that both parts stay selected, the warning appears and View summary opens with the total.

---

# 36_section_process

[Speaker F · 7:45] We will show the Builder feature pull request and the two automated paths for checks and deployment.

---

# 37_git_workflow

[Speaker F] Website PR #4 is our example of a feature workflow. It shows the Builder branch, commit, rebase, push, review and merge into main.

---

# 38_agent_workflow

[Speaker F] Website PR #4 illustrates how we review feature work. The PR reported 33 Bun tests, type checking and a successful build as evidence for that change.

---

# 39_cicd_today

[Speaker F] GitHub Actions installs dependencies, checks types, runs tests and builds on pull requests and pushes to main. Separately, Cloudflare Workers Builds starts on pushes to main. When its build succeeds, Cloudflare deploys the static site to website.ummit.workers.dev.

---

# 40_section_evolution

[Speaker F · 8:40] Our first release also fixed a page navigation stall. Here is what we want to improve next.

---

# 41_recorded_evolution

[Speaker F] The Git history records the catalogue, interface changes, PC Builder, v0.1.0 and the introduction of the GitHub Actions workflow. Deployment runs through Cloudflare Workers Builds.

---

# 42_ci_workflow

[Speaker F · 8:30] The website’s GitHub Actions workflow installs with a frozen lockfile, checks types, runs Bun tests and builds on pull requests and pushes to main. Cloudflare Workers Builds handles the deployment path shown on slide 39.

---

# 43_ci_run

[Speaker F] This recorded run shows the website’s GitHub Actions results. The type check had zero errors and warnings, and 38 Bun tests passed. This is CI evidence.

---

# 44_proposed_docker

[Speaker F] The proposed Dockerfile would build with Bun and serve the static output with nginx. It is a possible way to standardize local previews.

---

# 45_issues_roadmap

[Speaker F] The proposed roadmap uses GitHub issues. For the shopping cart example, use the existing enhancement label. The simulated two-tab finding and Docker are other follow-up items.

---

# 46_change_impact

[Speaker F] The proposed shopping cart would touch product selection, cart state and mobile controls. These are areas to assess and candidate tests.

---

# 47_summary_qa

[Speaker A · 9:30] The live storefront includes the catalogue and the PC Builder. The recorded Bun suite passed 38 tests, with separate scripted browser checks and Bombadil exploration. GitHub Actions checks website changes, Cloudflare builds and deploys main, and ordering, stock, payments and delivery remain planned.
