# 01_pc_parts_storefront

[Eli] Hi everyone, we are Group 56.

---

# 02_team

[Eli] Our project is 4RC, a PC‑hardware online storefront built together with an Order Management System.

---

# 03_what_we_will_cover

[Eli] Think about when you want to build your own custom PC. You need to compare different parts, make sure all components work together, and keep track of everything you have picked. On the retailer side, there is another set of challenges: managing products, stock levels, and incoming customer orders. 4RC is designed to solve these two sets of problems. For customers, you can browse hardware parts, save your custom PC configuration, and place demonstration orders. For staff and administrators, there is a separate backend management portal. Throughout this presentation, we will walk through a full order workflow inside our system, and talk about our design choices as well as testing strategies. Just to clarify, payment processing and real‑world delivery tracking are not implemented in this demo version. Right now we will show you our public‑facing product catalogue.

---

# 04_one_catalogue_snapshot_feeds_every_page

[Eli] This is our products catalogue page. All PC hardware components are grouped into clear categories here, such as processors, graphics cards, memory and storage. Instead of scrolling through the whole long list, users can also directly search for a specific component. If we click into one product card, we can view its price, full specifications, and product photo if one is provided. After checking details, we can jump back to the catalogue and compare it against other hardware options. For frontend tech stack, we are using Astro combined with Tailwind CSS and daisyUI. A shared header is reused across the whole storefront. That means customers can navigate between different pages without learning brand‑new layouts every time. One important design point: our public product catalogue comes from a static snapshot. Even if our backend order API goes offline, visitors can still browse products and build PC configurations. Features such as user accounts and cloud‑saved builds, however, do rely fully on our backend server. Now we will pass the floor to our teammates.

---

# 05_catalogue_page_design

[Tony] We worked on the catalogue page UI and the page title style. We took the colours from the store logo and designed two bars beside the page title: a dark green bar and a shorter amber bar. Let's take a look at the Components page. This two-bar mark appears in front of each page title. The selected category link is marked with a single green vertical bar. Below the title, the categories sit in one horizontal row that stays at the top while the page scrolls. Each category shows an icon and a count: Processors, Graphics cards, Motherboards, Memory, Storage, Power supplies, Cases, Cooling. The chosen category turns green and bold, with a short green bar on the left. Each card ends with a View specs button and an arrow. On hover or keyboard focus, the button fills from the left and the arrow turns white. From a UX point of view, this clear feedback helps users track which card they are pointing at, and shows that the button can be clicked to open the product page. The cards have a soft light gradient so they stand out from the page background. This covers the catalogue browsing page, the title mark and the button feedback we worked on. The compatibility check, custom build, sign-in, saved builds, orders and sharing are shown by the next speakers.

---

# 06_homepage

[Jack] We brought the A+C design into the 4RC homepage. From here, shoppers can browse by component, find featured parts, or go straight to the PC Builder. We kept the 4RC mark consistent as those entry points moved into the storefront.

---

# 07_shared_header

[Jack] We reused the same header across storefront pages. On a narrow screen, its links sit under Menu. We can open it with the keyboard, move to a link, then press Escape. The menu closes and focus returns to its button. We added a browser regression for that behaviour.

---

# 08_open_graph_preview

[Jack] A storefront link can carry its own preview when someone shares it. We prepared this 4RC Brand Card and added it to the Open Graph metadata in a branch preview. The preview uses the clean page address even when the shared link has filters.

---

# 09_search_from_the_page_header

[Ryan Chan] Moving back to the homepage, we can look at the search function. This search modal is integrated in the header. Clicking the search box brings up this popup window. We can enter keywords to search PC components. The results show product names and categories, with tidy layout and fade‑in animation. Each result links to the corresponding product detail page. The search modal works consistently across page navigation. After visiting a product page and returning to the homepage, the search window can still open normally. All product links resolve correctly without 404 errors. Currently, the search runs with our mock product dataset.

---

# 10_a_clear_page_for_wrong_addresses

[Ryan Chan] We also implemented a custom 404 page. When users visit an invalid route or a non-existent product page, they will land on this friendly 404 screen instead of the default browser error page. It clearly informs the user that the page cannot be found, and provides a link to return to the homepage, so users can easily get back to the main site.

---

# 11_pc_builder_components

[Leon] This is the PC builder. As we fill the component slots, the total updates to reflect our selection. One thing customers often need to check is whether their CPU fits the motherboard. We use structured product specifications to check compatibility and warn users about problematic combinations. Watch what happens when we choose a processor and a motherboard with different sockets. We get a warning. We’ll replace the motherboard with a compatible one and check the feedback again.

---

# 12_cpu_socket_compatibility_rule

[Leon] In the code, we keep the catalogue and compatibility rules separate from the editor and storage. We can test a compatibility rule directly without opening the website. PR #7 also changed how we find products. We index them by slug and skip text matching when the search box is empty. In the original benchmark, 320,000 lookups went from a median of 198.84 milliseconds to 6.91. For 50,000 blank searches, the median dropped from 182.22 to 5.42 milliseconds. Those figures measure the functions themselves, not page load times. We’ll save this build so we can use it again after signing in.

---

# 13_the_build_summary_adds_it_up

[Ryan Chan] This is the PC builder summary page. The table layout has been refined for stable alignment. Columns are sized consistently, so the interface does not shift when selecting different parts with long names. Selected components are listed here, with quantity, unit price and line total calculated automatically. The overall layout, spacing and visual details of the whole site have been adjusted for cleaner UI and smoother user experience

---

# 14_indexeddb_concurrency_control

[Jack] Two browser tabs can open the same saved build. In the old Builder, one tab could finish saving, then the other could overwrite that newer save using its old copy. We moved guest saves to IndexedDB. One read/write transaction reads the saved record, compares it with the tab’s last known copy, and writes only when they match. We report success when the transaction completes. If the records differ, the newer save stays put and the unsaved draft stays in the open tab. Here’s a normal save. We’ll rename this build, then reload. The new name and the selected processor are still there. In the Chrome test, a newer save arrives while the rename field is open. The Builder shows a warning and keeps ‘My unsaved draft’ visible. The test reads IndexedDB separately. It confirms that the newer save is still there and the stale write was refused.

---

# 15_mutation_testing

[Jack] Mutant forty-six made a rejected save update the localStorage copy anyway. IndexedDB still refused the write. We added a check that the copy kept the previous save. That check caught the mutation in Chrome. On that November snapshot, the original Bun suite caught twenty-two out of fifty deliberate changes, or forty-four percent. The expanded suite caught forty-one, or eighty-two percent. With targeted Chrome checks, we caught forty-nine, or ninety-eight percent. One process timed out. It stayed in the total but did not count as a detection.

---

# 16_sharing_builds

[Leon] If we want a friend's opinion on this build, we can send a share link. We don't have to give them our login details or order history. We’ll open the link in another tab. It reconstructs the selected parts and quantities, which makes it useful for comparing builds or discussing upgrades. Our earlier share-link test covered all 390,625 quantity-one configurations of the 32-product catalogue. That is exhaustive for those combinations, not for every possible quantity or browser action.

---

# 17_sign_in_or_create_an_account

[Ryan Chan] This is our sign‑in page. Users can sign in via a one-time email magic link, or log in with Google OAuth. Supabase Auth handles sign-in, and our backend validates user identity using JWT access tokens. Once logged in, the authentication state is preserved across page refreshes and navigation. The access token from Supabase also carries the user role. This role information controls access permissions: normal users can only see their own content, while admin users gain access to order management functions. Unauthenticated visitors will be blocked from protected routes.

---

# 18_security_by_default_intro

[Leon] Our part is the thinking underneath 4RC: security by default. A request gets nothing until the server has a reason to allow it.

---

# 19_who_owns_what

[Leon] The system is split by responsibility. The Astro frontend is a static site that shows pages and collects input. Supabase Auth owns identity. The Go API makes every decision about data, and MongoDB stores it.

---

# 20_browser_identity_and_data_boundaries

[Leon] The browser is never the authority. It can ask for anything, and the API decides what happens.

---

# 21_sign_in_with_oauth

[Leon] For sign-in we use Google OAuth through Supabase with the PKCE flow, so an intercepted authorization code cannot be exchanged on its own. We did not write our own OAuth server. Email users get a magic link and then a six-digit TOTP code. A Google sign-in does not need our code for ordinary use. Our API never receives a password.

---

# 22_backend_trusts_nothing

[Leon] Every protected request carries an access token, and the Go API verifies it with Supabase's public keys. It checks the signature, issuer, audience and expiry, and accepts only two signing algorithms. Being signed in is not enough to be an administrator. The role must be exactly admin, in data the user cannot edit. Changing products also requires multi-factor authentication. Order prices are calculated on the server.

---

# 23_little_to_attack

[Leon] The frontend holds no server secret. It uses Supabase's publishable key. The API takes a bearer token instead of a cookie, so another site cannot make the browser send our credentials for it. CORS lists the allowed origins, and the site refuses to be framed.

---

# 24_safe_deployment

[Leon] The same idea applies to deployment. The API runs from a minimal image as a non-root user, in a read-only container with its Linux capabilities removed. It never holds the Supabase service key.

---

# 25_saved_builds

[Leon] We've saved a build. If we refresh the page, we expect it to still be there. IndexedDB stores builds in the browser, and MongoDB stores builds linked to an account. After reloading, we can see the saved configuration again. The same account can also recover its builds in another browser. The server keeps different accounts' data separate using their verified identities.

---

# 26_place_an_order_from_the_build_summary

[Eric] Now that we have a PC build, let's turn it into an order. We worked on the customer order management feature. When we place an order, the frontend sends the selected products and quantities to our Go API. The backend calculates the total using its own catalogue, rather than trusting the price shown in the browser. We also use an idempotency key. If a request is retried because of a network problem, the same order is returned instead of creating a duplicate. The order is now stored in MongoDB. Customers can check their own orders, but they cannot access another customer's order details.

---

# 27_stock_reservation

[Leon] If a product has a stock record, placing an order reserves the required quantity. The server refuses the request if there isn't enough stock. We still allow orders for products without a stock record. Our sample inventory covers four of the 32 catalogue products, so it isn't a full warehouse system. This customer can only see their own orders. The next speaker will open the same order from an administrator account.

---

# 28_my_orders

[Ryan Chau] We added My Orders so customers can find their orders again after checkout. When they sign in, they can see when they placed an order, what it cost, and where it stands. We’ll open this pending order. Here are the items, quantities, and prices from checkout. Keep an eye on the order ID. We’ll look up the same order in the Staff Portal in a moment. Customers only see their own orders. We added a browser test that places an order and opens it from the confirmation page. The test also checks that the order doesn't appear in another customer's history.

---

# 29_staff_overview

[Ryan Chau] The Overview used to show only sample orders. We added Recent customer orders so administrators can open them right from this page. The sample orders are in their own section below. Here's the order we just saw in My Orders. We’ll hand over to Ryan Chan to show what an administrator does with a pending order.

---

# 30_admin_actions

[Ryan Chan] we move on to the admin order functions. Authorised admin users can view submitted customer orders. Admin has the ability to accept or cancel pending orders, and to delete cancelled orders when required. The backend validates the admin’s permission before performing these actions, so regular users cannot access these operations. This supports order management workflows, letting administrators handle and clean up order records properly.

---

# 31_dashboard_ui

[Jack] We contributed the dashboard UI on top of Ryan Chau’s Staff Portal. We brought order totals and customer names into the overview so staff can scan it before opening a record. This comparison shows the same demo data before and after the UI integration.

---

# 32_admin_order_management

[Eric] Administrators can find the order in the staff portal. In our original implementation, they could view and cancel pending customer orders. To verify persistence, we placed an order worth HK$14,592 using a real customer session, cancelled it through an administrator account, and checked that the cancellation remained after restarting the API. The team later extended this workflow to support acceptance and stock reservation. We’ll leave those inventory details to the next part of our demonstration.

---

# 33_cancel_release_delete

[Leon] Accepting the order keeps its stock reservation. To show the other path, we’ll cancel a different pending order. The system releases the stock that order reserved. If the cancellation request is repeated, it won't release the same stock twice. An administrator can permanently delete a cancelled order, but the API refuses deletion of pending or accepted orders. We'll only use a disposable test order for this part. The backend handles the order record and stock reservation. When the customer returns to Order History, they can see the updated status. Customer orders originally had no connection to sample inventory. PR #66 added acceptance, deletion and stock reservation. We then fixed the stale stock display in PR #68. PR #70 blocked administrators from placing customer orders.

---

# 34_manual_qa_47

[Jack] We checked the Google administrator path in regular Chrome. On an isolated local setup, a separate customer placed a disposable order. The Google admin reached Customer orders without the storefront’s six-digit code, cancelled that pending order, and refreshed the page. The same order still showed Cancelled.

---

# 35_product_management

[Leon] An administrator can add, edit or delete products here. They can manage product photos in the same interface instead of editing image files manually. After saving, the API refreshes its catalogue. The public storefront is static, so we still need to synchronize the catalogue and rebuild the site before the new photo appears there.

---

# 36_secure_image_upload

[Eric] Another feature we worked on was secure product image upload. Previously, adding a product photo involved managing image files separately. Administrators can now upload, replace or remove a photo through the staff portal. The main challenge was making the upload safe. The backend checks the actual file content, not just its extension. We accept JPEG, PNG and WebP, with a five MiB size limit and restrictions on image dimensions. Instead of storing the original upload, we decode the image and encode its pixels into a new file. This removes the original metadata and other non-pixel data. During review, we also improved JPEG orientation and image encoding. The image is stored in MongoDB together with the product. Replacement requests also check the previous image path, so one administrator cannot silently overwrite another administrator's image change. During development, we tested image replacement, removal and unauthorized access. We also verified that two independent API containers could serve the same stored image bytes. At the original PR #64 development revision, all 231 Bun tests passed, along with the Go checks and Docker builds. We followed relevant OWASP file-upload guidance, although we do not claim full OWASP compliance or provide a separate malware scanner.

---

# 37_how_we_ship

[Leon] We built the system in increments with feature branches and pull requests. Each branch gets its own preview site, and checks run before a commit and again on GitHub. Bun tests cover the domain logic, Go tests cover API rules and permissions, and browser tests walk through real user journeys. At revision ca881ba, the recorded checks show 232 Bun tests passing, along with the Go checks, Docker builds and 11 browser suites. Security by default does not mean finished security. We do not claim a security audit.

---

# 38_what_4rc_delivers_today

[Eli] To wrap up our demonstration. We have shown the full user journey for customers: browsing hardware, creating and saving custom PC builds, placing orders and checking order history. On the administrator side, staff can process incoming orders, manage inventory stock, maintain the product catalogue and upload product images. Our system keeps clear separation of responsibilities between frontend and backend services. Throughout development, pull‑request workflows together with regression tests helped us keep quality under control as our project kept growing. We would also like to mention our current limitations. Stock reservation logic only applies to products that have explicit stock records. Features including multi‑warehouse stock allocation, order split‑and‑merge, real payment system and delivery tracking remain out‑of‑scope for this project. Thank you for watching our presentation.

---

# 39_appendix

[Appendix] Appendix. These pages are not part of the recording.

---

# 40_what_users_need

[Appendix] We started by asking what shoppers and staff need to do.

---

# 41_pc_builders_need_specs_they_can_compare_

[Appendix] Shoppers need one place to compare parts and see which ones fit together. Staff need to practise handling orders and stock, so we gave them a demo with sample records.

---

# 42_requirements_engineering

[Appendix] The functional requirements say what people can do, from finding parts and planning a PC to practising staff operations. The quality requirements cover things like using the site on a phone or with a keyboard, updating search results in the browser, keeping account data private and protecting saved builds.

---

# 43_six_shopper_stories_guide_the_storefront

[Appendix] We turned the browsing problem into user stories and used them to compare three prototypes. For the builder, we added a story about warning shoppers when parts don't fit. Try an AM5 CPU with an LGA1700 board. We expect both parts to stay selected and the builder to flag the mismatch.

---

# 44_what_shoppers_and_staff_can_do

[Appendix] Anyone can browse the catalogue or use the builder without signing in. The Staff Portal requires an eligible account and lets staff practise handling orders and inventory.

---

# 45_quality_goals_and_how_we_check_them

[Appendix] We build the pages ahead of time, so the frontend has less work to do when someone opens a page. Our browser tests check navigation and spacing at four screen widths. The catalogue snapshot gets a type check.

---

# 46_from_requirement_to_test

[Appendix] Our tests cover catalogue search and part compatibility. They also check what happens when two tabs save at once, who can enter the Staff Portal and how stock moves through an order.

---

# 47_how_it_fits_together

[Appendix] We used those requirements to decide what the storefront, builder and staff demo each needed.

---

# 48_the_system_boundary

[Appendix] Shoppers browse parts and plan builds. Staff sign in to practise handling orders and stock. Checkout and live courier integration are planned for later.

---

# 49_who_uses_4rc

[Appendix] Shoppers, staff and admins use the same system. Supabase signs people in, and MongoDB stores the account data.

---

# 50_we_built_three_prototypes_and_chose_a

[Appendix] We tried three prototypes before building the site. A grouped parts by role in a catalogue. B showed one build sheet at a time, which made it harder to browse. C mapped out how parts connect, which was too much for the first version. We picked A because it matched the browsing stories. We kept the useful part of C for later, when we added compatibility checks to the builder.

---

# 51_how_the_home_page_fits_together

[Appendix] The public pages share a layout and reuse the same catalogue components. The builder adds compatibility checks and IndexedDB for saves. The Staff Portal uses that same layout for its demo.

---

# 52_how_search_works

[Appendix] A shopper might type the model name in full-width characters. We normalise character width, switch to lowercase and remove symbols. Each word in the query has to match before a product appears in the grid. That's the highlighted line. The category filter uses the same grid and reads the category from a query parameter.

---

# 53_filtering_parts_in_the_builder

[Appendix] The picker gets its first list from filterParts. In Compatible only mode, it passes the active slot, the current build and that list to filterOptions. Show all parts keeps the filtered list and marks the parts that fit. Both modes refresh the rows and the Parts count.

---

# 54_pc_builder_sequence

[Appendix] In Show all parts mode, a shopper picks an AM5 processor and an LGA1700 motherboard. The builder checks the pair, shows the socket warning and leaves both parts selected. The browser can then save the updated build.

---

# 55_three_main_flows

[Appendix] This sequence shows three flows. Email sign-in uses a link and then an authenticator code. Guest builds stay in the browser, while signed-in builds sync through the API with a version check. Staff work reads and updates separate sample records.

---

# 56_how_we_built_it

[Appendix] With that design in place, we can look at how the site runs.

---

# 57_how_4rc_is_implemented

[Appendix] Astro builds the static storefront. Tailwind CSS and daisyUI style it, and Bun runs the tools. Cloudflare serves the frontend. Docker Compose can run the Go API and MongoDB for account saves, customer orders, and staff operations. Supabase handles sign-in, which the next slide explains.

---

# 58_security_by_default

[Appendix] The storefront offers Google sign-in and a passwordless email link. The email path also asks for a six-digit code from an authenticator app. The browser sends a Supabase access token, and the Go API verifies it before checking the role for the action. A Google-only admin session can manage customer orders. Changing products or images requires an admin session with stronger assurance, so the app asks for an authenticator code if needed. Now we can show what a signed-in shopper or staff member sees.

---

# 59_a_go_api_in_front_of_mongodb

[Appendix] A small Go service sits behind the signed-in features, with MongoDB for the catalogue, saved builds, staff data and orders. The catalogue, product images and health checks are public. Other routes need a bearer token, which the service checks against the project's signing keys. Saved builds use a version check, and customers can only read their own orders.

---

# 60_recorded_storefront_and_builder_screens

[Appendix] These screenshots were taken earlier in the project, so some details differ from the live site. Alongside the public storefront, the current site has the builder, sign-in, the Staff Portal and a setup guide.

---

# 61_staff_operations_demo

[Appendix] This example uses sample staff records. Eligible staff can find a sample order, reserve stock, pick the items and mark it shipped. When the API uses MongoDB, sample staff changes survive a reload. Customer orders are stored separately and have their own administrator view. Customer-order reservation applies only to items with a stock record.

---

# 62_demo_the_shopper_and_staff_journeys

[Appendix] Open store dot four real computer dot com. Start with catalogue search and Custom Build. For the sign-in handoff, show the available choices without exposing an account or authenticator code. Use an eligible account for Staff Portal, or show the existing staff evidence. Keep the sample staff workflow and the customer-order walkthrough separate.

---

# 63_how_we_know_it_works

[Appendix] We tested the site at several levels, from individual rules to browser behaviour.

---

# 64_where_we_check_the_website

[Appendix] We ran the Bun suite locally at commit four c f three e c nine. All one hundred and sixty-eight tests passed. We also use browser journeys and Bombadil. Cloudflare deployment runs separately.

---

# 65_example_based_vs_property_based

[Appendix] A scripted test runs through a scenario we write. Bombadil tries a wider range of actions and checks a rule after each step. One of our rules is that the build total must equal the sum of the line prices.

---

# 66_the_loop

[Appendix] Bombadil reads the page and picks a random action from what's on screen. It waits for the page to settle after the action, checks each rule, then saves the page state and a screenshot in a trace. It repeats until time runs out or a rule breaks. It can take about twenty-five actions a second, much faster than a person.

---

# 67_two_things_we_write

[Appendix] The extractor reads what a shopper can see. The rules then check things like the headings, result count, build total and whether the controls are accessible. We've shortened the code on the slide.

---

# 68_when_a_rule_breaks

[Appendix] When a rule fails, Bombadil prints its name and the page state. It saves a trace for each run. The inspect command walks through the trace with screenshots, and the reproduce option tries the same actions again to confirm the bug. The result can change if the page behaves differently. If there's time, open the inspect view.

---

# 69_what_it_found_on_our_site

[Appendix] Bombadil found a site bug and a test false alarm. Chrome's native view transition froze the page and gave up after four seconds. We fixed that by turning off native transitions. In the other case, Bombadil clicked fast enough to hit Chrome's limit of about two hundred history updates in ten seconds. The address bar stopped keeping up. A Chrome flag fixed that in the test setup. When a rule fails, we investigate which part actually went wrong.

---

# 70_let_s_see_it_run

[Appendix] This clip is from an earlier run on the storefront. You can see how Bombadil explores the site at random.

---

# 71_how_we_validate_the_storefront

[Appendix] For the next two builder cases, we'll show what we entered, what we expected and what actually happened in the browser.

---

# 72_valid_use_case_compatible_pc_parts

[Appendix] We opened a fresh browser session and picked the Ryzen seven processor and the AM5 ASUS motherboard. There was no socket warning. The subtotal was four thousand four hundred and ninety-eight Hong Kong dollars. We reloaded the summary page, and both parts and the subtotal were still there. We left the rest of the build incomplete.

---

# 73_invalid_use_case_cpu_and_motherboard_soc

[Appendix] We kept the same Ryzen seven processor. In Show all parts mode, we switched to an LGA seventeen hundred motherboard. The local browser test showed 'Needs attention' and named both sockets. Both parts stayed selected.

---

# 74_testing_found_a_navigation_stall

[Appendix] An earlier Bombadil run caught a page freeze during Chrome's native transition. We disabled the animation and kept client-side navigation. Browser navigation checks and a Bombadil rule for title and route updates help catch related regressions.

---

# 75_how_we_build_our_tests

[Appendix] When we can reproduce a bug, we write a test for what should happen and run it while the bug is still there. Once the fix passes, we keep that test in the suite.

---

# 76_test_search_with_varied_input

[Appendix] We test what people actually type, including words in a different order, English and Chinese brand names, full-width characters and spelling or spacing variants. We also check that the search rejects script-like input.

---

# 77_check_the_responsive_layout

[Appendix] We run the browser test at 320, 390, 768 and 1440 pixels. At each width, we check the column count and look for sideways scrolling. We also check that the mobile buttons are at least forty-four pixels tall.

---

# 78_link_requirements_to_verifiable_checks

[Appendix] Each check matches a requirement. Shoppers need to find parts and build a PC. Staff need the right access and a way to follow stock movements.

---

# 79_how_we_work

[Appendix] A change goes through review before it can reach the deployed site.

---

# 80_what_we_delivered_in_stages

[Appendix] We delivered the work in stages so we could check each workflow on its own. The PC Builder came first, in pull request four, with its tests, type check and build recorded. Pull request seventeen added the Staff Portal. Account sync followed with Go and MongoDB. Customer orders can now be accepted, cancelled or deleted by an administrator, and stock is reserved for items with a stock record. GitHub Actions checks each pull request.

---

# 81_every_change_goes_through_a_pull_request

[Appendix] We make changes on a branch, rebase and resolve any conflicts there, then open the pull request. Test results let reviewers see what behaviour the change protects.

---

# 82_agents_work_inside_our_pull_request_loop

[Appendix] Agent changes follow the same review process. We give the agent a small task and say what needs to pass. It works on a branch, runs the type check, tests and build, then puts the results in a pull request. A person reviews the evidence and decides whether to merge. For the PC Builder, pull request four records thirty-three passing tests, the type check and the build.

---

# 83_how_the_frontend_is_deployed

[Appendix] Cloudflare Workers Builds takes the site from main and deploys the static frontend. The optional Go and MongoDB backend runs separately. The repo explains how to set it up.

---

# 84_what_comes_next

[Appendix] Next we look at how the site got here, how we check it and what is still left to build.

---

# 85_how_the_website_evolved

[Appendix] We shipped the catalogue and builder first. The site now has named builds, optional account sync, Four R C branding and the staff demo.

---

# 86_github_actions_checks_pull_requests

[Appendix] GitHub Actions runs the repository checks on pull requests and pushes to main. The workflow installs frontend dependencies from the lockfile, then calls unit-checking.sh for the frontend, Go and Docker checks. A passing check records the result for that revision.

---

# 87_current_test_evidence

[Appendix] We ran the Bun suite on the latest main commit and two hundred and thirty-six tests passed. The production build succeeded and generated all thirty-two product pages. GitHub Actions runs the repository check script on every pull request. We did not re-run the browser, Go or Docker checks for this slide.

---

# 88_docker_runs_the_account_backend

[Appendix] Docker Compose already runs the Go API and MongoDB behind builds and orders. The website documentation explains how the account services are configured separately from the static frontend on Cloudflare.

---

# 89_next_steps_for_4rc

[Appendix] Customer orders and the separate sample staff workflow already persist with MongoDB. Reservation applies to products that have stock records. The roadmap includes broader stock coverage, payment integration and courier tracking.

---

# 90_extend_stock_coverage_safely

[Appendix] If we extend stock coverage, we need to check customer-order reservation and release alongside stock updates, permissions and the order history. Current reservation applies only to products with stock records. Payment and courier work are separate future changes.
