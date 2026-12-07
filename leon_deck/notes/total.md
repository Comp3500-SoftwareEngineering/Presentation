# 19_builder_editor_and_compatibility

10:35 to 11:30. Show: Use another prepared Builder screen (reserve 25s, do NOT touch Jack's guest build). 1. Open Builder. 2. Pick CPU plus different socket board: warning appears. 3. Switch to matching board: warning clears. 4. Rules and editor are separate and unit-tested independently.

---

# 20_compatibility_rule_and_lookup_evidence

11:30 to 12:10. Show: Point to TypeScript rule and warning condition; leave time to read code. 1. CPU and motherboard each have a socket field. 2. Rule compares the two sockets. 3. PR 7 (Jack): slug index, empty search skips text match. 4. Benchmarks measure only these functions.

---

# 21_share_a_build

12:10 to 12:45. Show: Prepared share link side-by-side with target page (avoid modifying Jack's tab). 1. Share link restores same parts and quantities. 2. Account and order history stay private. 3. Tested 390,625 combinations (32 products, 1 each). 4. Other quantities and browser actions not tested.

---

# 22_architecture_responsibilities

12:45 to 13:10. Show: Point in order to browser, identity, API, and storage. 1. Astro displays pages. 2. Supabase Auth handles who signed in. 3. Go API controls what can be read or written. 4. MongoDB stores records.

---

# 23_browser_identity_and_data_boundaries

13:10 to 13:45. Show: Trace arrows from public browsing down to protected account operations. 1. Public catalogue and local builds need no account. 2. Account features send token to API. 3. Server verifies token, checks rules, reads/writes MongoDB. 4. Public browsing and account storage do not affect each other.

---

# 24_security_default

13:45 to 14:00. Show: Briefly display this section opener. 1. Default deny. 2. Allow only with a valid session plus permission for that specific operation.

---

# 25_passwordless_sign_in

14:00 to 14:35. Show: Use this sign-in flow diagram ONLY (never show email links, QR codes, TOTP secrets, or tokens). 1. Google: Supabase OAuth + PKCE. 2. Email: magic link + 6-digit code. 3. Go API never sees passwords. 4. Product management requires MFA.

---

# 26_api_authentication_and_authorization

14:35 to 15:10. Show: Point first to the 4 token checks, then to the admin and product MFA gates. 1. Verify signature, issuer, audience, expiry with Supabase public key. 2. Allowed signing algorithms only. 3. Admin role from protected metadata. 4. Product edits require AAL2 or AAL3. 5. Customers see own data only.

---

# 27_frontend_safeguards

15:10 to 15:30. Show: Point to bearer token and allowed origins, then continue. 1. Publishable key only. 2. API calls carry bearer token, no automatic cookies. 3. Allowed origins listed explicitly. 4. Headers block framing and MIME sniffing.

---

# 28_deployment_safeguards

15:30 to 15:50. Show: Present deployment config slide as repository evidence. 1. Container runs non-root. 2. Drop capabilities, read-only where usable. 3. Port bound to localhost. 4. API has no service key. 5. Frame explicitly as repo configuration.

---

# 29_account_builds_across_devices

15:50 to 16:20. Show: Flow diagram or prepared evidence (do NOT repeat Jack's guest rename and reload). 1. Jack showed same-browser guest save. 2. Signed in: local copy plus MongoDB account save. 3. Switch browser: retrieved via API. 4. Others' records stay private.

---

# 30_stock_reservation

16:20 to 16:50. Show: Explain both paths on this slide (do NOT modify live stock). 1. Incoming order reserves parts that have stock records. 2. Insufficient quantity is rejected. 3. No stock record: order proceeds normally. 4. Demo stock covers part of the catalogue.

---

# 31_admin_order_transitions

16:50 to 17:15. Show: Point out accept, cancel, delete on permission diagram (leave live demo to Eric). 1. Check admin role first. 2. Admin can accept, cancel pending, delete cancelled. 3. Customers cannot do any of the three.

---

# 32_cancellation_and_stock_release

17:15 to 17:50. Show: Use stock lifecycle diagram (do NOT cancel or delete live). 1. Accept keeps reservation. 2. Cancel pending releases stock. 3. Retry cancel will not release twice. 4. Delete is a separate operation. 5. PR 66 added accept/delete/reserve; PR 68 fixed stock display.

---

# 33_product_editor

17:50 to 18:10. Show: Slide only (Eric handles the secure upload demo). 1. Admin edits products and photos in Staff Portal. 2. Public catalogue is static. 3. Appears only after syncing catalogue plus rebuilding.

---

# 34_shipping_checks_and_handoff

18:10 to 18:35. Show: Verified check evidence on slide (do NOT open live PR). 1. Feature branch, local checks, GitHub Actions. 2. 236 Bun tests pass. 3. Go checks and Docker build pass; browser tests run separately. 4. Handoff: Ryan Chau, can you show where that order ends up?
