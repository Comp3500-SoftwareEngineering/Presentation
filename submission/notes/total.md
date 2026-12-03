# 01_cover

[Speaker A] We're Group 56. Our project is called Four R C. It brings together a storefront, a PC builder and a staff demo for a PC parts shop.

---

# 02_agenda

[Speaker A] We'll go from requirements and design through implementation and testing, then explain how we work and what we plan to build next. The PC builder and staff demo are our examples throughout.

---

# 03_section_requirements

[Speaker B] We started by asking what shoppers and staff need to do.

---

# 04_problem_users

[Speaker B] Shoppers need one place to compare parts and see which ones fit together. Staff need to practise handling orders and stock, so we gave them a demo with sample records.

---

# 05_requirements_overview

[Speaker B] The functional requirements say what people can do, from finding parts and planning a PC to practising staff operations. The quality requirements cover things like using the site on a phone or with a keyboard, updating search results in the browser, keeping account data private and protecting saved builds.

---

# 06_functional_requirements

[Speaker B] We turned the browsing problem into user stories and used them to compare three prototypes. For the builder, we added a story about warning shoppers when parts don't fit. Try an AM5 CPU with an LGA1700 board. We expect both parts to stay selected and the builder to flag the mismatch.

---

# 07_use_cases

[Speaker B] Anyone can browse the catalogue or use the builder without signing in. The Staff Portal requires an eligible account and lets staff practise handling orders and inventory.

---

# 08_nonfunctional_requirements

[Speaker B] We build the pages ahead of time, so the frontend has less work to do when someone opens a page. Our browser tests check navigation and spacing at four screen widths. The catalogue snapshot gets a type check.

---

# 09_requirement_evidence

[Speaker B] Our tests cover catalogue search and part compatibility. They also check what happens when two tabs save at once, who can enter the Staff Portal and how stock moves through an order.

---

# 10_section_design

[Speaker C] We used those requirements to decide what the storefront, builder and staff demo each needed.

---

# 11_context

[Speaker C] Shoppers browse parts and plan builds. Staff sign in to practise handling orders and stock. Checkout and live courier integration are planned for later.

---

# 12_architecture

[Speaker C] Cloudflare serves the static frontend. The browser checks part compatibility and keeps builds in IndexedDB. When we configure account sync, Supabase signs the shopper in, and the Go API stores their synced builds in MongoDB. The staff demo has its own temporary sample records.

---

# 13_design_alternatives

[Speaker C] We tried three prototypes before building the site. A grouped parts by role in a catalogue. B showed one build sheet at a time, which made it harder to browse. C mapped out how parts connect, which was too much for the first version. We picked A because it matched the browsing stories. We kept the useful part of C for later, when we added compatibility checks to the builder.

---

# 14_component_structure

[Speaker C] The public pages share a layout and reuse the same catalogue components. The builder adds compatibility checks and IndexedDB for saves. The Staff Portal uses that same layout for its demo.

---

# 15_data_model

[Speaker D] MongoDB holds the catalogue. The static site builds from a JSON snapshot that we commit to the repo. The catalogue types include facts like socket and power ratings, which Custom Build uses to check parts.

---

# 16_search_sequence

[Speaker D] A shopper might type the model name in full-width characters. We normalise character width, switch to lowercase and remove symbols. Each word in the query has to match before a product appears in the grid. That's the highlighted line. The category filter uses the same grid and reads the category from a query parameter.

---

# 17_search_interaction

[Speaker C] The picker gets its first list from filterParts. In Compatible only mode, it passes the active slot, the current build and that list to filterOptions. Show all parts keeps the filtered list and marks the parts that fit. Both modes refresh the rows and the Parts count.

---

# 18_pc_builder_sequence

[Speaker D] In Show all parts mode, a shopper picks an AM5 processor and an LGA1700 motherboard. The builder checks the pair, shows the socket warning and leaves both parts selected. The browser can then save the updated build. Sources include Lecture 5, Sequence diagrams, and the website project documentation and compatibility tests.

---

# 19_section_implementation

[Speaker D] With that design in place, we can look at how the site runs.

---

# 20_tech_stack

[Speaker D] Astro builds the static storefront and Bun runs the tools. Cloudflare serves the frontend. If we enable account sync, Docker Compose runs the backend services, including the Go API that syncs shoppers' builds.

---

# 21_pc_builder_components

[Speaker D] The Astro page checks the parts in the browser and saves local builds in IndexedDB. If account services are set up, Supabase handles sign-in and the Go API syncs builds with MongoDB. The website README, architecture notes and backend API documentation describe those services.

---

# 22_socket_rule_code

[Speaker D] This TypeScript condition is rule R1. It compares the CPU and board sockets when it has both values. If they're different, it marks the processor and motherboard slots with an error and names both sockets. The rule is in website/src/lib/build-match.ts, lines 52 to 59.

---

# 23_live_screens

[Speaker D] We took these screenshots for the progress review. Alongside the public storefront, the current site has the builder, sign-in, the Staff Portal and a setup guide.

---

# 24_staff_portal_demo

[Speaker D] Staff with access can open a sample order, reserve stock, pick it and mark the order as shipped. They can then see the stock movement. We use sample orders and stock so the demo doesn't expose customer data or change live stock. The trade-off is that your changes reset when you leave or reload.

---

# 25_demo

[Speaker E] Open website dot ummit dot workers dot dev. Start with a catalogue search, then switch to Custom Build. Use an eligible account for the Staff Portal demo. If you don't have access, talk through the sample order on the previous slide.

---

# 26_section_testing

[Speaker E] We tested the site at several levels, from individual rules to browser behaviour.

---

# 27_testing_map

[Speaker E] We ran the Bun suite locally at commit four c f three e c nine. All one hundred and sixty-eight tests passed. We also use browser journeys and Bombadil. Cloudflare deployment runs separately.

---

# 28_bombadil_vs

[Speaker E] A scripted test runs through a scenario we write. Bombadil tries a wider range of actions and checks a rule after each step. One of our rules is that the build total must equal the sum of the line prices.

---

# 29_bombadil_loop

[Speaker E] Bombadil reads the page and picks a random action from what's on screen. It waits for the page to settle after the action, checks each rule, then saves the page state and a screenshot in a trace. It repeats until time runs out or a rule breaks. It can take about twenty-five actions a second, much faster than a person.

---

# 30_bombadil_rules

[Speaker E] The extractor reads what a shopper can see. The rules then check things like the headings, result count, build total and whether the controls are accessible. We've shortened the code on the slide.

---

# 31_bombadil_violation

[Speaker E] When a rule fails, Bombadil prints its name and the page state. It saves a trace for each run. The inspect command walks through the trace with screenshots, and the reproduce option tries the same actions again to confirm the bug. The result can change if the page behaves differently. If there's time, open the inspect view.

---

# 32_bombadil_findings

[Speaker E] Bombadil found a site bug and a test false alarm. Chrome's native view transition froze the page and gave up after four seconds. We fixed that by turning off native transitions. In the other case, Bombadil clicked fast enough to hit Chrome's limit of about two hundred history updates in ten seconds. The address bar stopped keeping up. A Chrome flag fixed that in the test setup. When a rule fails, we investigate which part actually went wrong.

---

# 33_bombadil_video

[Speaker E] This clip is from an earlier run on the storefront. You can see how Bombadil explores the site at random.

---

# 34_testing

[Speaker E] For the next two builder cases, we'll show what we entered, what we expected and what actually happened in the browser.

---

# 35_valid_builder_use_case

[Speaker E] I opened a fresh browser session and picked the Ryzen seven processor and the AM5 ASUS motherboard. There was no socket warning. The subtotal was four thousand four hundred and ninety-eight Hong Kong dollars. I reloaded the summary page, and both parts and the subtotal were still there. We left the rest of the build incomplete. The screenshot comes from that local browser check after the reload.

---

# 36_invalid_builder_use_case

[Speaker E] We kept the same Ryzen seven processor. In Show all parts mode, we switched to an LGA seventeen hundred motherboard. The local browser test showed 'Needs attention' and named both sockets. Both parts stayed selected. The evidence is two screenshots from the local browser check and the compatibility test for a selected socket mismatch.

---

# 37_navigation_validation_finding

[Speaker E] An earlier Bombadil run caught a page freeze during Chrome's native transition. We disabled the animation and kept client-side navigation. Browser navigation checks and a Bombadil rule for title and route updates help catch related regressions. See commit 493d7cb, website docs/invariants.md and the recorded Bombadil findings.

---

# 38_regression_workflow

[Speaker E] When we can reproduce a bug, we write a test for what should happen and run it while the bug is still there. Once the fix passes, we keep that test in the suite.

---

# 39_save_regression_cases

[Speaker E] One regression test checks both save cases without Web Locks. A fresh build should save. If another tab has already saved a newer version, the older draft should be refused.

---

# 40_cached_save_finding

[Speaker E] The tests replay the old overwrite so we can see what the fix protects against. In the current local and synced storage, a stale save is refused and the draft stays available.

---

# 41_test_search

[Speaker E] We test what people actually type, including words in a different order, English and Chinese brand names, full-width characters and spelling or spacing variants. We also check that the search rejects script-like input.

---

# 42_test_browser

[Speaker E] We run the browser test at 320, 390, 768 and 1440 pixels. At each width, we check the column count and look for sideways scrolling. We also check that the mobile buttons are at least forty-four pixels tall.

---

# 43_test_traceability

[Speaker E] Each check matches a requirement. Shoppers need to find parts and build a PC. Staff need the right access and a way to follow stock movements.

---

# 44_section_process

[Speaker F · 7:45] A change goes through review before it can reach the deployed site.

---

# 45_github_org

[Speaker F] These screenshots are from the progress review. We keep the website and the slides in separate repositories in the group organisation.

---

# 46_github_website

[Speaker F] We delivered the work in stages so we could check each workflow on its own. Shoppers could build and save a PC in the browser, and staff could practise with sample orders. That let us defer persistent orders and stock. We merged the PC Builder in pull request four after checking compatibility and local saves. The PR records the passing tests, type check and production build. Pull request seventeen added the Staff Portal and includes a browser check from reservation to shipping. Next, we'll persist staff changes and check that orders move through valid states and stock stays consistent. The website documents the local checks. We're proposing to run them on pull requests too.

---

# 47_git_workflow

[Speaker F] We make changes on a branch, rebase and resolve any conflicts there, then open the pull request. Test results let reviewers see what behaviour the change protects.

---

# 48_agent_workflow

[Speaker F] Agent changes follow the same review process. We give the agent a small task and say what needs to pass. It works on a branch, runs the type check, tests and build, then puts the results in a pull request. A person reviews the evidence and decides whether to merge. For the PC Builder, pull request four records thirty-three passing tests, the type check and the build.

---

# 49_cicd_today

[Speaker F] Cloudflare Workers Builds takes the site from main and deploys the static frontend. The optional Go and MongoDB backend runs separately. The repo explains how to set it up.

---

# 50_section_evolution

[Speaker F] We plan to keep staff orders and stock across sessions and run the same checks on every pull request.

---

# 51_recorded_evolution

[Speaker F] We shipped the catalogue and builder first. The site now has named builds, optional account sync, Four R C branding and the staff demo.

---

# 52_ci_workflow

[Speaker F] Contributors currently run check, test and build locally. We'd like GitHub Actions to run those same checks on pull requests.

---

# 53_ci_run

[Speaker F] We ran the website test suite locally. We also opened the public routes and every product page on localhost and checked that the Staff Portal asks guests to sign in.

---

# 54_proposed_docker

[Speaker F] Docker Compose already runs the saved-build backend. The website README explains how the account services are configured separately from the static frontend on Cloudflare.

---

# 55_issues_roadmap

[Speaker F] We plan to save staff orders and stock between sessions. After that, we can connect those records to checkout, payments and delivery.

---

# 56_change_impact

[Speaker F] To keep staff changes between sessions, we'll need persistent order and stock records and permission checks on every write. We'll test that stock stays consistent. Checkout can use the same workflow in a later increment.

---

# 57_summary_qa

[Speaker A] Four R C brings together the PC parts storefront, the build planner and the staff demo. We ran the test suite, checked the routes and verified the builder examples in the browser. Next, we plan to persist staff operations and connect them to checkout.
