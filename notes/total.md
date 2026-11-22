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

[Speaker B · 0:30] Our users are first-time PC builders, people upgrading a part, and Hong Kong shoppers. Product specs are scattered across shops, and model names vary in spacing and character width. We brought thirty-two parts in eight categories into one catalogue. Search also supports selected Traditional Chinese brand keywords. The storefront is the customer-facing entry point of the logistics flow. A shopper browses and orders, then stock, dispatch and delivery tracking follow.

---

# 05_functional_requirements

[Speaker B] We translated the catalogue problem into user stories, then compared three prototypes against the browsing needs. The builder adds one more story. A builder needs a warning when parts do not fit. Our acceptance check keeps an AM5 CPU and an LGA1700 board selected and shows the socket mismatch.

---

# 06_use_cases

[Speaker B] This diagram shows what a shopper can do on the site: browse the catalogue, filter by category, search for parts, open a product page, and build a PC and check that the parts fit. The dashed box is the system boundary.

---

# 07_nonfunctional_requirements

[Speaker B] We used static pages to reduce work at request time. The responsive tests cover four widths and check that mobile product actions are at least forty-four pixels tall. A browser test also checks that Escape closes the category menu and restores focus. Type checking helps us maintain the shared product data.

---

# 08_requirement_evidence

[Speaker B] Each requirement has a test that checks it. Finding a product is checked by search tests for spelling, word order and Chinese terms. Product URLs are checked by a test for unique slugs. Using a phone is checked in the browser at four widths, for overflow and touch targets. Thirty-eight tests pass.

---

# 09_section_design

[Speaker C] How it fits together.

---

# 10_context

[Speaker C] At the highest level, the shopper deals with one system, the storefront. It offers the catalogue, search, product details and the PC builder.

---

# 11_architecture

[Speaker C · 2:00] We adapted the five-zone layout from Assignment 1. Browsers load the static storefront from Cloudflare. The API, database, payments and delivery integrations are planned. They make up the logistics core of the next phase, covering stock, orders and delivery tracking. Tests are reviewed before merging. Cloudflare automatically builds and deploys from main.

---

# 12_design_alternatives

[Speaker C] Before writing the real site, we built three prototypes. A was a catalogue that groups parts by role. B was a workbench that shows one build sheet at a time, but it was too narrow for browsing. C was a system map that shows how parts connect, but it was too complex for version one. We chose A because it fits our user stories best. C's idea came back in the PC builder, which checks that parts fit together.

---

# 13_component_structure

[Speaker C] The shared layout provides the header and footer. The home page supplies the category navigation and product grid, and the catalogue reuses the grid. The builder uses the same layout, separate compatibility rules and local browser storage.

---

# 14_data_model

[Speaker D · 3:30] Each product belongs to one of eight categories, with thirty-two products overall. The typed list includes optional compatibility facts such as the socket and wattage. The builder uses those facts to compare parts. Each product name also generates the slug for its detail page.

---

# 15_search_sequence

[Speaker D] Here is how a search works. The user types, maybe in full-width characters. We normalize the text: same character width, lowercase, symbols removed. Then every word in the query must match. The highlighted line is that rule. The grid then shows only the matches. The category filter on the right uses the same grid with a query parameter.

---

# 16_search_interaction

[Speaker C] The picker starts with the list from filterParts. With Compatible only, it passes the active slot, build and filtered list to filterOptions. With Show all parts, it keeps the filtered list and marks the parts that fit. The picker refreshes the rows and the Parts count in both modes.

---

# 17_section_implementation

[Speaker D] How we built it.

---

# 18_tech_stack

[Speaker D · 4:30] Astro builds the home, catalogue, product details and builder as static pages. UnoCSS styles the site, Bun runs the tools and Cloudflare serves the output. On the builder page, browser code runs the compatibility rules and saves builds locally.

---

# 19_live_screens

[Speaker D] These screenshots are the offline backup. The builder image shows the socket warning we reproduced in Chromium with the website snapshot.

---

# 20_demo

[Speaker E · 5:00] Show new arrivals, filter to Graphics cards and search for full-width 4070. In the builder, choose the Ryzen 7 7800X3D. Under Motherboards, choose Show all parts and select MAG B760 TOMAHAWK WIFI to show the warning. Use the backup screenshots if offline. Keep this to ninety seconds.

---

# 21_section_testing

[Speaker E] How we know it works.

---

# 22_testing_map

[Speaker E · 7:00] This map shows where our tests run. Almost everything happens before a merge. astro check catches wrong data types. Thirty-eight unit tests cover search, product URLs and the builder. Two tests are exhaustive: one tries every share link over the whole catalogue, and one tries every order of actions across two browser tabs. Bombadil clicks around the site at random and checks the page after every step, and a browser test checks four screen widths. People review last, and they mostly read the proof. After the merge, Cloudflare builds and deploys, and we tagged our first release, v0.1.0. Monitoring after release is not done yet.

---

# 23_bombadil_vs

[Speaker E] Normal UI tests replay steps that a person wrote, like clicking Build, picking a CPU and expecting a total. That finds only what the author thought of. Bombadil works from a rule instead: whatever the user does, the total equals the sum of the lines. Our site has thirty-two products and 390,625 possible builds, so nobody can write every path.

---

# 24_bombadil_loop

[Speaker E] Bombadil runs one loop. It reads the page state, picks a random action from what is actually on screen, does it and waits for the page to settle, checks every rule against the new state, and saves the state and a screenshot to a trace file. Then it repeats until the time limit or a violation. It acts about twenty-five times a second, far faster than a person.

---

# 25_bombadil_rules

[Speaker E] We write two things in one file of under eighty lines. An extractor reads what a user can see, such as the heading, the tab title, the current menu item, the product count, the build total, image alt text and button sizes. Then eight properties say what must always be true. Bombadil also ships four default rules about exceptions, console errors and failed HTTP requests. It finds breaks of the rules we wrote. It does not judge design or looks, and it is random exploration plus rules, not machine learning.

---

# 26_bombadil_violation

[Speaker E] When a rule breaks, Bombadil prints the name of the property, the rule and the page state at that moment. Every run is saved as a trace file. The inspect command replays it step by step with screenshots, and the reproduce option replays the same actions to confirm a bug. A replay can differ if the page behaves differently. If there is time, open the inspect view.

---

# 27_bombadil_findings

[Speaker E] It found one real bug and one false alarm. The real bug: Chrome's native view transitions froze the page and aborted after four seconds, so we turned them off. The false alarm was our test, not the site: Bombadil clicks so fast that Chrome stops recording history updates after about two hundred in ten seconds, so the address stopped following the page. We fixed that with a Chrome flag in the test setup. A failing property is a lead to investigate, not automatically a site bug.

---

# 28_bombadil_video

[Speaker E] Here is a real run of Bombadil on our site. The clip is seventeen seconds long and has no sound. Bombadil moves between the home page, the catalogue, the builder and product pages without a script. The link to the clip is on the slide.

---

# 29_testing

[Speaker E · 6:30] The website snapshot passed thirty-eight Bun tests. For US3, both model variants matched in the unit test and returned the RTX 4070 SUPER in Chromium. We also keep tests for bugs we have already found.

---

# 30_regression_workflow

[Speaker E] We start by reproducing a bug. Then we write a test for what should happen and check that it fails. After the fix, we rerun it and keep it in the suite.

---

# 31_save_regression_cases

[Speaker E] Our save fix gives us two scenarios in one test. Without Web Locks, a fresh build must save. If another tab has saved a newer build, the test checks that the old draft is refused.

---

# 32_cached_save_finding

[Speaker E] What if Tab B still sees an old copy? We simulated that delay, and Tab B overwrote Tab A’s save. The test passes by reproducing the bug, which is a known finding.

---

# 33_test_search

[Speaker E] These are the search cases our tests cover: terms in a different order, English or Chinese brand terms, full-width characters, spacing and spelling variants, and script-like input, which must be rejected.

---

# 34_test_browser

[Speaker E] The browser test runs at four widths: 320, 390, 768 and 1440 pixels. At each width it checks the number of columns, that nothing scrolls sideways, and that mobile buttons are at least forty-four pixels tall.

---

# 35_test_traceability

[Speaker E] Each requirement maps to a test. Search maps to the variant and Chinese brand tests. Product URLs map to unique slugs. Mobile browsing maps to the viewport, overflow and touch checks.

---

# 36_section_process

[Speaker F · 7:45] Here is how we review changes and deploy them.

---

# 37_github_org

[Speaker F] We use GitHub to maintain the software together. Our organization has four private repositories, and one keeps the slides while another keeps the storefront. Seven members work in it.

---

# 38_github_website

[Speaker F] In the website repository, changes reach the main branch through pull requests. There are four pull requests so far, and one is merged. The CI workflow runs on pull requests and on pushes to main, and release version zero point one point zero is published on GitHub.

---

# 39_git_workflow

[Speaker F] We branch, rebase and resolve conflicts on the branch, then open a pull request. We can attach the test result during review so reviewers can see what behaviour the change protects.

---

# 40_agent_workflow

[Speaker F] Agents help us inside the same pull-request workflow rather than bypassing it. We give the agent a small task and clear acceptance criteria. It changes the code on a branch, runs the type check, tests and build, then opens a pull request with the results. A person reviews that evidence and decides whether to merge. Pull request four is a real example: the custom PC builder passed thirty-three tests, the type check and the build before it was merged.

---

# 41_cicd_today

[Speaker F] Cloudflare builds the static site when changes land on main. The first release documented in the repository is version zero point one point zero. Tests are still separate from deployment.

---

# 42_section_evolution

[Speaker F · 8:40] Our first release also fixed a page navigation stall. Here is what we want to improve next.

---

# 43_recorded_evolution

[Speaker F] Our git history shows how the site changed. On the thirtieth of October we added the static storefront and a dark theme. On the third of November we removed the dark theme. On the eighth we replaced daisyUI with plain utility classes. On the twentieth the custom PC builder was merged as pull request four, and the same day we released version zero point one point zero.

---

# 44_ci_workflow

[Speaker F · 8:30] Lauren Tan's main lesson is that each correction should become a deterministic check instead of another instruction that may be ignored. We now do that in the website repository. GitHub Actions runs the type check, the tests and the build on every pull request and every push to main, for people and for agents. A failing check shows on the pull request. Deploys through Workers Builds are not gated on CI yet.

---

# 45_ci_run

[Speaker F] This is the CI run on the website repository. GitHub Actions runs on every pull request and on every push to main. It installs with a frozen lockfile, then runs the type check, the tests and the build. In this run the type check had zero errors and zero warnings, and thirty-eight tests passed in about eighteen seconds.

---

# 46_proposed_docker

[Speaker F] The proposed Dockerfile builds with Bun and serves the static output with nginx. It gives the team a reproducible way to preview the site and could run alongside a future API container.

---

# 47_issues_roadmap

[Speaker F] We propose tracking work as GitHub issues. CI already runs on every pull request. The two-tab save finding gives us a concrete issue to investigate, alongside the Docker build and future store features.

---

# 48_change_impact

[Speaker F] A change like the shopping cart touches more than one area. We would assess product selection, cart state and the mobile layout, and add tests for adding and removing items, quantities and totals, and controls at phone width. This is an example; we have not assessed it yet.

---

# 49_summary_qa

[Speaker A · 9:30] We defined the requirements, compared designs and shipped a working storefront and builder. We verified the search and builder paths and documented a save limitation. CI now runs on every pull request. Next we want a Docker image and a roadmap to track follow-up work. After that comes the logistics core, covering stock, orders and delivery tracking. Thank you.
