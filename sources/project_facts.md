# Group 56 PC storefront — project facts (collected 2026-11-16, updated 2026-11-22)

Sources: GitHub repo Comp3500-SoftwareEngineering/website (private), live site https://website.ummit.workers.dev/, course docs (presentation_order_Software Engineering_L03.pdf, Course_Introduction_Software_Engineering.pdf), Assignment 1 architecture-full.svg (MBC banking, adapted).

## Course context
- COMP 3500SEF L03, Group 56, progress review 2026-11-23, 10 minutes, all members on stage.
- Must cover: requirement engineering, system modelling/design, implementation, validation/testing, evolution.
- Rubric: structure (intro, sequence, summary) 5%, presentation (simple and clear) 5%.

## Product
- Static PC hardware storefront: browse new arrivals, catalogue of 32 products in 8 categories (Processors, Graphics cards, Motherboards, Memory, Storage, Power supplies, Cases, Cooling), prices in HK$.
- Search across name/spec/brand with Traditional Chinese brand keywords (技嘉, 芝奇, 金士頓, 海韻).
- Category filter via ?category= query; product detail page per product (/products/<slug>/).
- Responsive: 1 column <640px, 2 columns <1024px, 4 columns desktop; 44px minimum mobile action height.
- The live Build menu opens /build/. Shoppers can select parts and quantities, see compatibility warnings, review prices and totals, save builds in the browser and share a build by link.
- No cart, checkout, accounts or backend yet.

## Stack
- Astro 7 (static site generation), UnoCSS, Bun, TypeScript; Geist fonts.
- Hosted on Cloudflare Workers (workers.dev); Cloudflare Workers Builds deploys automatically on every push to main.
- Scripts: dev = astro dev, build = astro build, check = astro check, test = bun test, test:navigation = bun tests/navigation.browser.mjs.

## Design history
- 3 prototypes (2026-10-30): A Catalogue (blue grid), B Workbench (yellow), C System map (red). Final storefront kept the catalogue-first structure of A.
- Dark theme added 10-30, removed 11-03; daisyUI dropped for plain utilities 11-08.
- 21 commits between 2026-10-30 and 2026-11-08.

## Code
- Components: BaseLayout, SiteHeader, CategoryNav, ProductGrid, PartIcon, SiteFooter; pages index.astro, products/index.astro, products/[slug].astro.
- Data: src/data/products.ts (Product interface, categories, products, latestProducts, productSlug).
- Logic: src/lib/catalogue.ts normalizeSearch (NFKC, lowercase, strip non letters/digits) and matchesSearch (every term must match).

## Testing
- tests/catalogue.test.mjs (bun test / node:test): search matches spelling, word order, full-width and Traditional Chinese; rejects <script>; unique slug routes; known categories; English display text.
- tests/navigation.browser.mjs (agent-browser): search, no full-page reload, viewports 320/390/768/1440, no overflow, responsive columns, 44px mobile actions.

## Process
- GitHub org repo, branch → pull request → review → merge into main; rule: git pull --rebase before push.
- PR #3 "Add PC build compatibility checker and suggested builds" (feature/build-compatibility-check → main, 20 files, +1453/−106) was closed. The Custom PC Builder shipped through PR #4, merged on 20 Nov 2026.
- GitHub Actions checks pull requests and pushes to main. Docker and an issues roadmap are proposed.

## Architecture (adapted from Assignment 1 five-zone layout)
- 01 Browser (desktop + mobile) → 02 Cloudflare (DNS, CDN, WAF, Workers static assets) → 03 planned API + database (product, cart, order) → 04 external services (payment gateway, courier) → 05 delivery & ops (GitHub, Workers Builds, tests).
- Built today: 01, 02, 05. Planned: 03, 04.
