# 01_cover

[Speaker A · 0:00] Good morning. We’re Group 56. For our Logistics Management System project, we started with the PC parts storefront. We’ll explain the design, show the site and share what we tested.

---

# 02_agenda

[Speaker A] We’ll cover the five course activities, starting with what shoppers need. We’ll also show the live site and explain how we review and deploy changes.

---

# 03_section_requirements

[Speaker B] What users need.

---

# 04_problem_users

[Speaker B · 0:30] PC shoppers need to compare specs across products. We built a catalogue, a page for each product and a PC Builder. Ordering, stock, payments and delivery are still planned.

---

# 05_functional_requirements

[Speaker B] We wrote six user stories for browsing, finding parts, checking specs and using the Builder. To find a part, shoppers can enter a model name or a supported brand alias. In the Builder, the acceptance check uses two parts with different sockets. Both parts stay selected and a warning appears. Ordering, stock, payments and delivery are planned.

---

# 06_use_cases

[Speaker B] The dashed box marks the system boundary. The shopper can browse the catalogue, filter by category, search, open a product page and build a PC to check whether the parts fit.

---

# 07_nonfunctional_requirements

[Speaker B] The build generates static HTML. Scripted browser checks cover layout, touch targets and keyboard use. A type check verifies the catalogue’s types.

---

# 08_requirement_evidence

[Speaker B] Bun tests cover model variants, supported brand aliases and unique product slugs. In the recorded run, 38 tests passed. We checked layout and touch targets separately in a browser at four widths.

---

# 09_section_design

[Speaker C] How it fits together.

---

# 10_context

[Speaker C] Cloudflare Workers hosts the storefront. Shoppers can browse, search, filter and build a PC. We plan to add ordering, stock, payments and delivery.

---

# 11_architecture

[Speaker C · 2:00] Astro builds the HTML, scripts and other assets, and Cloudflare serves them. The browser handles search, filters and compatibility checks. It also saves and restores builds locally. Ordering, stock, payments and delivery are planned.

---

# 12_design_alternatives

[Speaker C] We tried three layouts before building the site. A grouped parts into a catalogue. B focused on a single build, which made browsing harder. C mapped connections between parts and was too complex for the first version. A fit our user stories best. We used C’s idea for compatibility checks in the Builder.

---

# 13_component_structure

[Speaker C] BaseLayout provides the header and footer. The home page fills the content slot with CategoryNav and two ProductGrid sections. The navigation has All components and eight categories. The grids show new arrivals and motherboards and cooling.

---

# 14_data_model

[Speaker D · 3:30] BuildState always has at least one build. Each build can have up to eight selected parts, one per category. BuildPart stores the slug and quantity. We use the slot and slug to find the product, and ProductMatch stores the facts used to check compatibility.

---

# 15_search_sequence

[Speaker D] Here’s what happens when we type ＲＴＸ４０７０ in full-width characters. The catalogue normalizes character width, case and punctuation, then checks that every term matches. The ASUS TUF Gaming GeForce RTX 4070 SUPER is the one result.

---

# 16_search_interaction

[Speaker C] The picker starts with the list from filterParts. With Compatible only, it passes the active slot, build and filtered list to filterOptions. With Show all parts, it keeps the filtered list and marks the parts that fit. The picker refreshes the rows and the Parts count in both modes.

---

# 17_section_implementation

[Speaker D] How we built it.

---

# 18_tech_stack

[Speaker D · 4:30] Astro builds the home page, catalogue, product pages and Builder as static pages. UnoCSS handles styling. Bun runs the tools, and Cloudflare serves the site. The Builder checks compatibility in the browser and saves builds locally.

---

# 19_live_screens

[Speaker D] We picked an AM5 CPU and an LGA1700 board. The Builder warns us that the sockets don’t match, and both parts stay selected. The picker and View summary show the same total, HK$4,598. The smaller screenshots show the catalogue, a product page and the mobile home page.

---

# 20_demo

[Speaker D] Open website.ummit.workers.dev/build/ and pick the two parts from the last slide. The socket warning appears, and both parts stay selected. We can keep editing them or click View summary to see the parts and the HK$4,598 total.

---

# 21_section_testing

[Speaker E] How we know it works.

---

# 22_testing_map

[Speaker E · 7:00] In the recorded Bun run, 38 tests passed. They include catalogue, share-link and simulated two-tab cases. We also ran scripted browser checks at four widths. Bombadil runs separately and checks rules as it explores the site. Cloudflare builds and deploys after changes reach main.

---

# 23_bombadil_vs

[Speaker E] A scripted browser check follows steps we choose. Bombadil tries actions and checks rules along the way. For share and save testing, each of the eight slots has four products or an empty choice. That makes 390,625 configurations when every selected part has quantity one.

---

# 24_bombadil_loop

[Speaker E] In its browser run, Bombadil reads the page, picks an action and waits for the page to settle. Then it checks the properties and saves a trace.

---

# 25_bombadil_rules

[Speaker E] The extractor reads what’s on the page. Bombadil uses that information to check properties such as product counts, totals and image descriptions.

---

# 26_bombadil_violation

[Speaker E] When a property fails, Bombadil records the rule and the page state. We can inspect the trace or replay it. The result can differ if the page behaves differently.

---

# 27_bombadil_findings

[Speaker E] Bombadil led us to two issues. A view transition stalled navigation on the site. In a separate case, the test ran into Chrome’s history-rate limit. We investigated each using the trace.

---

# 28_bombadil_video

[Speaker E] This seventeen-second Bombadil clip visits the home page, catalogue, Builder and product pages in a separate browser run.

---

# 29_testing

[Speaker E · 6:30] The recorded CI run passed 38 Bun tests. For US3, we also tried the full-width model query on the live site and got one RTX 4070 SUPER result. The save issue came from a simulated two-tab test.

---

# 30_regression_workflow

[Speaker E] We reproduce the bug and write down what we expect to happen. Once we fix it, we rerun the test and keep it in the suite.

---

# 31_save_regression_cases

[Speaker E] The save test exercises two cases without Web Locks. A fresh build saves. If the test can see a newer stored build, it checks that the older draft can’t overwrite it.

---

# 32_cached_save_finding

[Speaker E] In our two-tab simulation, Tab B reads an old copy and overwrites Tab A’s newer save. The test reproduces that lost update under the simulated conditions.

---

# 33_test_search

[Speaker E] We test model formatting, word order and the English and Chinese brand aliases we support. A query that looks like markup returns no results.

---

# 34_test_browser

[Speaker E] We run a separate browser check at 320, 390, 768 and 1440 pixels. It checks the number of columns, sideways scrolling and the height of mobile controls.

---

# 35_test_traceability

[Speaker E] For US6, the compatibility test checks whether the sockets match. In the live demo, we also check what the shopper sees. The warning appears, both parts stay selected and View summary opens with the total.

---

# 36_section_process

[Speaker F · 7:45] We’ll use the Builder pull request to show how we review changes. Then we’ll trace the checks and the deployment.

---

# 37_git_workflow

[Speaker F] We shipped the Builder through website PR #4. It shows the path from a feature branch and commit through rebase, push, review and merge into main.

---

# 38_agent_workflow

[Speaker F] PR #4 shows the evidence available to reviewers. The team reported 33 Bun tests, a type check and a successful build.

---

# 39_cicd_today

[Speaker F] GitHub Actions installs dependencies, checks types, runs tests and builds on pull requests and pushes to main. A push to main also starts Cloudflare Workers Builds. When Cloudflare’s build succeeds, it deploys the static site to website.ummit.workers.dev.

---

# 40_section_evolution

[Speaker F · 8:40] Our first release also fixed a navigation stall. Next up are Docker and the roadmap.

---

# 41_recorded_evolution

[Speaker F] We started with the catalogue, updated the interface and added the PC Builder. We released v0.1.0 and added GitHub Actions. Cloudflare Workers Builds handles deployment.

---

# 42_ci_workflow

[Speaker F · 8:30] For a pull request or a push to main, GitHub Actions installs dependencies from the frozen lockfile. Then it checks types, runs Bun tests and builds the site. Cloudflare Workers Builds handles deployment, as shown on slide 39.

---

# 43_ci_run

[Speaker F] In this GitHub Actions run, the type check reported zero errors and zero warnings. All 38 Bun tests passed.

---

# 44_proposed_docker

[Speaker F] With the proposed Dockerfile, Bun would build the site and nginx would serve the static output. That would give the team the same setup for local previews.

---

# 45_issues_roadmap

[Speaker F] We propose using GitHub issues for follow-up work. The shopping cart issue would use the existing enhancement label. Docker and the simulated two-tab save issue are also on the list.

---

# 46_change_impact

[Speaker F] A shopping cart would affect how we select products, store cart state and lay out controls on phones. Those are the areas we’d assess first, with the tests shown here as candidates.

---

# 47_summary_qa

[Speaker A · 9:30] The catalogue and PC Builder are live. In the recorded Bun run, 38 tests passed. We checked the UI separately with scripted browser tests and Bombadil. GitHub Actions checks website changes, and Cloudflare builds and deploys main. Ordering, stock, payments and delivery are planned.
