# 01_cover

[Speaker A · 0:00] Good morning. We are Group 56, and our project is a PC parts storefront. It is already live at website dot ummit dot workers dot dev. In the next ten minutes we will go through how we built it, one software engineering activity at a time.

---

# 02_agenda

[Speaker A] Our talk follows the lifecycle from the course. We start with requirements, then design, then implementation with a short live demo. After that we cover testing and our team process, and we finish with how the system will evolve.

---

# 03_section_requirements

[Speaker B] What users need.

---

# 04_problem_users

[Speaker B · 0:30] First, the problem. Our users are first-time PC builders, people upgrading one part, and Hong Kong shoppers who search in English or Chinese. Today the specs are scattered across shops, and the same part is spelled in many ways, like RTX4070 with or without a space. Our answer is one catalogue with thirty-two parts in eight categories, one spec format, and a search that ignores spelling and spacing.

---

# 05_functional_requirements

[Speaker B] We wrote our functional requirements as user stories, using the template you see at the top. There are five. Shoppers see new arrivals first. Builders can filter by category. Search accepts any spelling or Chinese. Every product has its own detail page. And the store fits a phone screen. Every feature we built comes from one of these stories.

---

# 06_use_cases

[Speaker B] This diagram shows what a shopper can do on the site: browse the catalogue, filter by category, search for parts, open a product page, and build a PC and check that the parts fit. The dashed box is the system boundary.

---

# 07_nonfunctional_requirements

[Speaker B] We also set four quality goals, and each one has a check. Performance: pages are pre-built static HTML on a CDN. Usability: the grid changes between one, two and four columns, and touch targets are at least forty-four pixels, which our browser test checks. Accessibility: skip link, alt text and keyboard navigation. Maintainability: all products live in one typed file, and the TypeScript check must pass.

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

[Speaker C · 2:00] Now the design. We reused the five-zone layout from our Assignment 1 architecture, but cut it down to what a store really needs. The browser talks to Cloudflare, which gives us DNS, CDN, a firewall and Workers to serve the site. Those parts are built. The API with a database, and external services like a payment gateway and a courier, are dashed because they are still planned. At the bottom, GitHub, automatic deploys and tests are already running.

---

# 12_design_alternatives

[Speaker C] Before writing the real site, we built three prototypes. A was a catalogue that groups parts by role. B was a workbench that shows one build sheet at a time, but it was too narrow for browsing. C was a system map that shows how parts connect, but it was too complex for version one. We chose A because it fits our user stories best. C's idea came back in the PC builder, which checks that parts fit together.

---

# 13_component_structure

[Speaker C] The site is built from six components. BaseLayout wraps every page and holds the header, the category navigation, the product grid and the footer. PartIcon sits inside the grid and shows an icon when a product has no photo. On the right is our home page code: the same ProductGrid component, given the latest products. The catalogue page reuses it with different data.

---

# 14_data_model

[Speaker D · 3:30] All the data comes from one typed list. This is the Product interface. Each product belongs to one of eight categories, and there are thirty-two products. Optional fields like image and latest let us mark new arrivals. Because it is TypeScript, a missing field fails before the build. The product name also becomes the URL, so every product gets its own page automatically.

---

# 15_search_sequence

[Speaker D] Here is how a search works. The user types, maybe in full-width characters. We normalize the text: same character width, lowercase, symbols removed. Then every word in the query must match. The highlighted line is that rule. The grid then shows only the matches. The category filter on the right uses the same grid with a query parameter.

---

# 16_search_interaction

[Speaker C] From the shopper's side, a search is two messages. The shopper enters search terms, and the storefront shows matching products. What happens inside was on the previous slide.

---

# 17_section_implementation

[Speaker D] How we built it.

---

# 18_tech_stack

[Speaker D · 4:30] Our stack has four tools. Astro builds every page to static HTML. UnoCSS gives us utility classes and ships only the CSS we use. Bun installs, tests and builds quickly. Cloudflare serves the site worldwide. One command, bun run build, produces the whole static site.

---

# 19_live_screens

[Speaker D] These four screens are live today: the home page, the catalogue with filter and search, the product detail page, and the mobile layout. Each one maps to a user story. If the Wi-Fi fails, we will present from these screenshots.

---

# 20_demo

[Speaker E · 5:00] Let us show it live. Open website dot ummit dot workers dot dev. One, the home page shows new arrivals. Two, click Graphics cards to filter. Three, type 4070 in full-width characters and show it still finds the RTX 4070 SUPER. Four, open the product page. Five, open the PC builder, pick a CPU and a board, and show the compatibility warning. Six, narrow the window to phone width. If the network fails, go back one slide and use the screenshots. Keep this to two minutes.

---

# 21_section_testing

[Speaker E] How we know it works.

---

# 22_testing

[Speaker E · 7:00] This map shows where our tests run. Almost everything happens before a merge. astro check catches wrong data types. Thirty-eight unit tests cover search, product URLs and the builder. Two tests are exhaustive: one tries every share link over the whole catalogue, and one tries every order of actions across two browser tabs. Bombadil clicks around the site at random and checks the page after every step, and a browser test checks four screen widths. People review last, and they mostly read the proof. After the merge, Cloudflare builds and deploys, and we tagged our first release, v0.1.0. Monitoring after release is not done yet.

---

# 23_regression_workflow

[Speaker E] We start by reproducing a bug. Then we write a test for what should happen and check that it fails. After the fix, we rerun it and keep it in the suite.

---

# 24_save_regression_cases

[Speaker E] Our save fix gives us two scenarios in one test. Without Web Locks, a fresh build must save. If another tab has saved a newer build, the test checks that the old draft is refused.

---

# 25_cached_save_finding

[Speaker E] What if Tab B still sees an old copy? We simulated that delay, and Tab B overwrote Tab A’s save. The test passes by reproducing the bug, which is a known finding.

---

# 26_test_search

[Speaker E] These are the search cases our tests cover: terms in a different order, English or Chinese brand terms, full-width characters, spacing and spelling variants, and script-like input, which must be rejected.

---

# 27_test_browser

[Speaker E] The browser test runs at four widths: 320, 390, 768 and 1440 pixels. At each width it checks the number of columns, that nothing scrolls sideways, and that mobile buttons are at least forty-four pixels tall.

---

# 28_test_traceability

[Speaker E] Each requirement maps to a test. Search maps to the variant and Chinese brand tests. Product URLs map to unique slugs. Mobile browsing maps to the viewport, overflow and touch checks.

---

# 29_section_process

[Speaker F] How we work together.

---

# 30_git_workflow

[Speaker F · 7:30] Every change goes through a pull request. We branch, commit, then pull with rebase before we push. That rule stops unexpected merge conflicts on main. When we fix a bug, we add a test for it rather than a comment, so the same bug cannot come back quietly. A real example is pull request four, the custom PC builder: sixteen files and about sixteen hundred new lines, now merged. Its description lists the proof that it works: thirty-three tests, the type check and the build all passed.

---

# 31_cicd_today

[Speaker F] Deployment is already automatic. When a commit lands on main, Cloudflare Workers Builds picks it up, runs the build and puts the new version live. We have forty-eight commits on main, and we tagged our first release, v0.1.0, on the twentieth of November. Tests still do not block a deploy, and our next steps fix that.

---

# 32_section_evolution

[Speaker F] What comes next.

---

# 33_recorded_evolution

[Speaker F] Our git history shows how the site changed. On the thirtieth of October we added the static storefront and a dark theme. On the third of November we removed the dark theme. On the eighth we replaced daisyUI with plain utility classes. On the nineteenth the custom PC builder was merged, and on the twentieth we released version zero point one point zero.

---

# 34_proposed_ci

[Speaker F · 8:30] These next three slides are proposals that are not in the repository yet. First, a GitHub Actions workflow. On every pull request it installs, type-checks, runs the tests and builds. If a test fails, the merge is blocked, so Workers Builds only deploys code that passed. We are fixing our checks first and automating them second, because automating a weak process only repeats its mistakes faster.

---

# 35_proposed_docker

[Speaker F] Second, a Dockerfile with two stages. Stage one uses Bun to build the site. Stage two copies only the built files into a small nginx image. Every member gets the same environment without installing anything, and it can run next to the planned API container.

---

# 36_issues_roadmap

[Speaker F] Third, we will track the roadmap as GitHub issues, one per feature, on one board. To do: shopping cart, API and database, payment gateway, and the Dockerfile. Up next: the CI workflow. Done: catalogue and search, category filter, responsive layout, the custom PC builder, and thirty-eight tests.

---

# 37_change_impact

[Speaker F] A change like the shopping cart touches more than one area. We would assess product selection, cart state and the mobile layout, and add tests for adding and removing items, quantities and totals, and controls at phone width. This is an example; we have not assessed it yet.

---

# 38_summary_qa

[Speaker A · 9:30] To sum up, we have built the requirements, the design, a working store with thirty-two parts, a custom PC builder, and our first release. Thirty-eight tests, random UI testing and exhaustive checks back it up. Next come the CI gate, Docker, an issues board, and then the cart, API and payments. Thank you. We are happy to take your questions.
