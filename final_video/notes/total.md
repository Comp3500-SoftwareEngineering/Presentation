# slide_01

[Speaker A] We're Group 56. Our project is called Four R C. It brings together a storefront, a PC builder and a staff demo for a PC parts shop.

---

# slide_02

[Speaker A] Here are the members of Group 56.

---

# slide_03

[Speaker A] We'll go from requirements and design through implementation and testing, then explain how we work and what we plan to build next. The PC builder and staff demo are our examples throughout.

---

# slide_04

[Speaker B] We started by asking what shoppers and staff need to do.

---

# slide_05

[Speaker B] Shoppers need one place to compare parts and see which ones fit together. Staff need to practise handling orders and stock, so we gave them a demo with sample records.

---

# slide_06

[Speaker B] The functional requirements say what people can do, from finding parts and planning a PC to practising staff operations. The quality requirements cover things like using the site on a phone or with a keyboard, updating search results in the browser, keeping account data private and protecting saved builds.

---

# slide_07

[Speaker B] We turned the browsing problem into user stories and used them to compare three prototypes. For the builder, we added a story about warning shoppers when parts don't fit. Try an AM5 CPU with an LGA1700 board. We expect both parts to stay selected and the builder to flag the mismatch.

---

# slide_08

[Speaker B] Anyone can browse the catalogue or use the builder without signing in. The Staff Portal requires an eligible account and lets staff practise handling orders and inventory.

---

# slide_09

[Speaker B] We build the pages ahead of time, so the frontend has less work to do when someone opens a page. Our browser tests check navigation and spacing at four screen widths. The catalogue snapshot gets a type check.

---

# slide_10

[Speaker B] Our tests cover catalogue search and part compatibility. They also check what happens when two tabs save at once, who can enter the Staff Portal and how stock moves through an order.

---

# slide_11

[Speaker C] We used those requirements to decide what the storefront, builder and staff demo each needed.

---

# slide_12

[Speaker C] Shoppers browse parts and plan builds. Staff sign in to practise handling orders and stock. Checkout and live courier integration are planned for later.

---

# slide_13

[Speaker C] Shoppers, staff and admins use the same system. Supabase signs people in, and MongoDB stores the account data.

---

# slide_14

[Speaker C] Cloudflare serves the Astro storefront. Browsing and the guest Builder can run without the account API, with guest builds in IndexedDB. Supabase handles sign-in and issues access tokens. The Go API verifies them using Supabase signing keys and applies role and ownership checks. MongoDB persists synced builds, customer orders, the catalogue and images, and a separate set of sample staff records. Reservation applies to products with stock records. Payments and courier tracking are still future work.
Source: Group Report architecture.dot and report.md at 7598b8e; Website e069782.

---

# slide_15

[Speaker C] We tried three prototypes before building the site. A grouped parts by role in a catalogue. B showed one build sheet at a time, which made it harder to browse. C mapped out how parts connect, which was too much for the first version. We picked A because it matched the browsing stories. We kept the useful part of C for later, when we added compatibility checks to the builder.

---

# slide_16

[Speaker C] The public pages share a layout and reuse the same catalogue components. The builder adds compatibility checks and IndexedDB for saves. The Staff Portal uses that same layout for its demo.

---

# slide_17

[Speaker D] MongoDB holds the catalogue. The static site builds from a JSON snapshot that we commit to the repo. The catalogue types include facts like socket and power ratings, which Custom Build uses to check parts.

---

# slide_18

[Speaker D] A shopper might type the model name in full-width characters. We normalise character width, switch to lowercase and remove symbols. Each word in the query has to match before a product appears in the grid. That's the highlighted line. The category filter uses the same grid and reads the category from a query parameter.

---

# slide_19

[Speaker C] The picker gets its first list from filterParts. In Compatible only mode, it passes the active slot, the current build and that list to filterOptions. Show all parts keeps the filtered list and marks the parts that fit. Both modes refresh the rows and the Parts count.

---

# slide_20

[Speaker D] In Show all parts mode, a shopper picks an AM5 processor and an LGA1700 motherboard. The builder checks the pair, shows the socket warning and leaves both parts selected. The browser can then save the updated build. Sources include Lecture 5, Sequence diagrams, and the website project documentation and compatibility tests.

---

# slide_21

[Speaker D] This sequence shows three flows. Email sign-in uses a link and then an authenticator code. Guest builds stay in the browser, while signed-in builds sync through the API with a version check. Staff work reads and updates separate sample records.

---

# slide_22

[Speaker D] With that design in place, we can look at how the site runs.

---

# slide_23

[Speaker D] Astro builds the static storefront. Tailwind CSS and daisyUI style it, and Bun runs the tools. Cloudflare serves the frontend. Docker Compose can run the Go API and MongoDB for account saves, customer orders, and staff operations. Supabase handles sign-in, which the next slide explains.

---

# slide_24

The storefront offers Google sign-in and a passwordless email link. The email path also asks for a six-digit code from an authenticator app. The browser sends a Supabase access token, and the Go API verifies it before checking the role for the action. A Google-only admin session can manage customer orders. Changing products or images requires an admin session with stronger assurance, so the app asks for an authenticator code if needed. Now we can show what a signed-in shopper or staff member sees.
Sources: Website e069782. src/pages/login.astro 154–242; backend/internal/auth/auth.go 75–158; backend/internal/httpapi/server.go 97–122 and 178–229.

---

# slide_25

[Speaker D] A small Go service sits behind the signed-in features, with MongoDB for the catalogue, saved builds, staff data and orders. The catalogue, product images and health checks are public. Other routes need a bearer token, which the service checks against the project's signing keys. Saved builds use a version check, and customers can only read their own orders.

---

# slide_26

[Speaker D] The Astro page checks the parts in the browser and saves local builds in IndexedDB. If account services are set up, Supabase handles sign-in and the Go API syncs builds with MongoDB. The website README, architecture notes and backend API documentation describe those services.

---

# slide_27

[Speaker D] This TypeScript condition is rule R1. It compares the CPU and board sockets when it has both values. If they're different, it marks the processor and motherboard slots with an error and names both sockets. The rule is in website/src/lib/build-match.ts, lines 52 to 59.

---

# slide_28

[Speaker D] We took these screenshots for the progress review. Alongside the public storefront, the current site has the builder, sign-in, the Staff Portal and a setup guide.

---

# slide_29

[Speaker D] People sign in with a one-time email link or a Google account. The API checks the access token before it allows an action, and the Staff Portal asks guests to sign in.

---

# slide_30

[Speaker D] Clicking the search box in the header opens a search window. Each result shows the part name and category, and links to the product page.

---

# slide_31

[Speaker D] The builder lists the selected parts, and the summary shows quantity, unit price, line total and the build total. This example also shows a warning, because a build can use only one of that processor.

---

# slide_32

[Speaker D] A wrong address shows our own 404 page. It says the page does not exist and offers a button back to the home page.

---

# slide_33

[Speaker D] This example uses sample staff records. Eligible staff can find a sample order, reserve stock, pick the items and mark it shipped. When the API uses MongoDB, sample staff changes survive a reload. Customer orders are stored separately and have their own administrator view. Customer-order reservation applies only to items with a stock record.

---

# slide_34

[Speaker D] From the build summary, a signed-in customer places an order. It holds one to thirty-two different parts, each with a quantity from one to nine. A new order starts as pending and keeps the names and prices from the time of purchase. A retry with the same key returns the same order.

---

# slide_35

[Speaker E] Open store dot four real computer dot com. Start with catalogue search and Custom Build. For the sign-in handoff, show the available choices without exposing an account or authenticator code. Use an eligible account for Staff Portal, or show the existing staff evidence. Keep the sample staff workflow and the customer-order walkthrough separate.

---

# slide_36

[Speaker E] We tested the site at several levels, from individual rules to browser behaviour.

---

# slide_37

[Speaker E] We ran the Bun suite locally at commit four c f three e c nine. All one hundred and sixty-eight tests passed. We also use browser journeys and Bombadil. Cloudflare deployment runs separately.

---

# slide_38

[Speaker E] A scripted test runs through a scenario we write. Bombadil tries a wider range of actions and checks a rule after each step. One of our rules is that the build total must equal the sum of the line prices.

---

# slide_39

[Speaker E] Bombadil reads the page and picks a random action from what's on screen. It waits for the page to settle after the action, checks each rule, then saves the page state and a screenshot in a trace. It repeats until time runs out or a rule breaks. It can take about twenty-five actions a second, much faster than a person.

---

# slide_40

[Speaker E] The extractor reads what a shopper can see. The rules then check things like the headings, result count, build total and whether the controls are accessible. We've shortened the code on the slide.

---

# slide_41

[Speaker E] When a rule fails, Bombadil prints its name and the page state. It saves a trace for each run. The inspect command walks through the trace with screenshots, and the reproduce option tries the same actions again to confirm the bug. The result can change if the page behaves differently. If there's time, open the inspect view.

---

# slide_42

[Speaker E] Bombadil found a site bug and a test false alarm. Chrome's native view transition froze the page and gave up after four seconds. We fixed that by turning off native transitions. In the other case, Bombadil clicked fast enough to hit Chrome's limit of about two hundred history updates in ten seconds. The address bar stopped keeping up. A Chrome flag fixed that in the test setup. When a rule fails, we investigate which part actually went wrong.

---

# slide_43

[Speaker E] This clip is from an earlier run on the storefront. You can see how Bombadil explores the site at random.

---

# slide_44

[Speaker E] For the next two builder cases, we'll show what we entered, what we expected and what actually happened in the browser.

---

# slide_45

[Speaker E] I opened a fresh browser session and picked the Ryzen seven processor and the AM5 ASUS motherboard. There was no socket warning. The subtotal was four thousand four hundred and ninety-eight Hong Kong dollars. I reloaded the summary page, and both parts and the subtotal were still there. We left the rest of the build incomplete. The screenshot comes from that local browser check after the reload.

---

# slide_46

[Speaker E] We kept the same Ryzen seven processor. In Show all parts mode, we switched to an LGA seventeen hundred motherboard. The local browser test showed 'Needs attention' and named both sockets. Both parts stayed selected. The evidence is two screenshots from the local browser check and the compatibility test for a selected socket mismatch.

---

# slide_47

[Speaker E] An earlier Bombadil run caught a page freeze during Chrome's native transition. We disabled the animation and kept client-side navigation. Browser navigation checks and a Bombadil rule for title and route updates help catch related regressions. See commit 493d7cb, website docs/invariants.md and the recorded Bombadil findings.

---

# slide_48

[Speaker E] When we can reproduce a bug, we write a test for what should happen and run it while the bug is still there. Once the fix passes, we keep that test in the suite.

---

# slide_49

PC Builder segment · 0:00–1:45 · Guest-mode demo from 0:45 to 1:45.
[0:00–0:15] Show slide 49, IndexedDB concurrency control. Point to the two tabs.
Two browser tabs can open the same saved build. In the old Builder, one tab could finish saving, then the other could overwrite that newer save using its old copy.
[0:15–0:45] Switch once to the prepared source view. Point to build-storage.ts lines 24–38 and 51–52. Keep build-session.ts lines 35–50 beside it if it fits at a readable size.
I moved guest saves to IndexedDB. One read/write transaction reads the saved record, compares it with the tab’s last known copy, and writes only when they match. We report success when the transaction completes. If the records differ, the newer save stays put and the unsaved draft stays in the open tab.
[0:45–1:10] Start the demo. In the Builder, click Rename, type Recording build, press Enter and wait for the save status to clear. Reload with Ctrl+R. Once the name and Ryzen 5 7600 reappear, point to both and finish the cue.
Here’s a normal save. I’ll rename this build, then reload. The new name and the selected processor are still there.
[1:10–1:45] Switch once to the prepared evidence view. Point to the warning and draft and then to staleSaveRejected: true on the storage evidence card. Leave the evidence visible until 1:45.
In the Chrome test, a newer save arrives while the rename field is open. The Builder shows a warning and keeps ‘My unsaved draft’ visible. The test reads IndexedDB separately. It confirms that the newer save is still there and the stale write was refused.
Fallback: play recording-assets/pc-builder-fallback.mp4 at 0:45. Start the conflict narration on its screenshot at 1:05 and return to slide 50 at 1:45.
Versions 1 and 2 are illustrative. The storage layer compares serialized records.
Demo and source views: Website v2.1.0, 1c036c0ab61dd0b98dd938e9fb139dd1b18c5ffa.
Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/src/lib/build-storage.ts#L24-L64
Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/src/lib/build-session.ts#L19-L58
Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/tests/rename.browser.mjs#L63-L69
Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/tests/fixtures/storage-browser.mjs#L42-L53

---

# slide_50

PC Builder segment · 1:45–2:30 · Historical mutation experiment.
[1:45–2:04] End the demo. Return to PowerPoint, advance to slide 50, Mutation testing and regression validation, and point to the mutant and the new assertion. Stay on this slide.
Mutant forty-six made a rejected save update the localStorage copy anyway. IndexedDB still refused the write. I added a check that the copy kept the previous save. That check caught the mutation in Chrome.
[2:04–2:30] Point to 22/50, 41/50, 49/50 and the timeout line. Hold slide 50 through the handoff to the existing search validation material on slide 51.
On that November snapshot, the original Bun suite caught twenty-two out of fifty deliberate changes, or forty-four percent. The expanded suite caught forty-one, or eighty-two percent. With targeted Chrome checks, we caught forty-nine, or ninety-eight percent. One process timed out. It stayed in the total but did not count as a detection.
Historical baseline: 895718551a868d2bc486b531e2c8963e7aed5865. Results apply to the fixed 50-mutant manifest. The timed-out process stays in the denominator, not the detection count.
Evidence: Website PR #10, archived mutation-report.txt and mutants.json. Mutant #46 failed with “rejected draft was mirrored”.
Source: https://github.com/Comp3500-SoftwareEngineering/website/pull/10
Source: https://github.com/Comp3500-SoftwareEngineering/website/blob/1c036c0/tests/fixtures/storage-browser.mjs#L47-L50
Hand off after this slide. The shared deck resumes search validation on slide 51.

---

# slide_51

[Speaker E] We test what people actually type, including words in a different order, English and Chinese brand names, full-width characters and spelling or spacing variants. We also check that the search rejects script-like input.

---

# slide_52

[Speaker E] We run the browser test at 320, 390, 768 and 1440 pixels. At each width, we check the column count and look for sideways scrolling. We also check that the mobile buttons are at least forty-four pixels tall.

---

# slide_53

[Speaker E] Each check matches a requirement. Shoppers need to find parts and build a PC. Staff need the right access and a way to follow stock movements.

---

# slide_54

[Speaker F · 7:45] A change goes through review before it can reach the deployed site.

---

# slide_55

[Speaker F] These screenshots are from the progress review. We keep the website and the slides in separate repositories in the group organisation.

---

# slide_56

[Speaker F] We delivered the work in stages so we could check each workflow on its own. Shoppers could build and save a PC in the browser, and staff could practise with sample orders. That let us defer persistent orders and stock. We merged the PC Builder in pull request four after checking compatibility and local saves. The PR records the passing tests, type check and production build. Pull request seventeen added the Staff Portal and includes a browser check from reservation to shipping. Next, we'll persist staff changes and check that orders move through valid states and stock stays consistent. The website documents the local checks. We're proposing to run them on pull requests too.

---

# slide_57

[Speaker F] We make changes on a branch, rebase and resolve any conflicts there, then open the pull request. Test results let reviewers see what behaviour the change protects.

---

# slide_58

[Speaker F] Agent changes follow the same review process. We give the agent a small task and say what needs to pass. It works on a branch, runs the type check, tests and build, then puts the results in a pull request. A person reviews the evidence and decides whether to merge. For the PC Builder, pull request four records thirty-three passing tests, the type check and the build.

---

# slide_59

[Speaker F] Cloudflare Workers Builds takes the site from main and deploys the static frontend. The optional Go and MongoDB backend runs separately. The repo explains how to set it up.

---

# slide_60

[Speaker F] We plan to keep staff orders and stock across sessions and run the same checks on every pull request.

---

# slide_61

[Speaker F] We shipped the catalogue and builder first. The site now has named builds, optional account sync, Four R C branding and the staff demo.

---

# slide_62

[Speaker F] GitHub Actions runs the repository checks on pull requests and pushes to main. The workflow installs frontend dependencies from the lockfile, then calls unit-checking.sh for the frontend, Go and Docker checks. A passing check records the result for that revision.

---

# slide_63

[Speaker F] We ran the website test suite locally. We also opened the public routes and every product page on localhost and checked that the Staff Portal asks guests to sign in.

---

# slide_64

[Speaker F] Docker Compose already runs the saved-build backend. The website README explains how the account services are configured separately from the static frontend on Cloudflare.

---

# slide_65

[Speaker F] Customer orders and the separate sample staff workflow already persist with MongoDB. Reservation applies to products that have stock records. The roadmap includes broader stock coverage, payment integration and courier tracking.

---

# slide_66

[Speaker F] Here is what is done and what we propose next. The proposed items are not in the repository yet.

---

# slide_67

[Speaker F] If we extend stock coverage, we need to check customer-order reservation and release alongside stock updates, permissions and the order history. Current reservation applies only to products with stock records. Payment and courier work are separate future changes.

---

# slide_68

[Speaker A] Four R C brings together the storefront, the PC Builder and an order management system. Customer orders and separate sample staff operations persist with MongoDB. Reservation applies to items with stock records. The report records verification by revision. Payment integration and courier tracking remain future work.
