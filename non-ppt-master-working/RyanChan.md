#### Slide 01 - Authentication / Login Page

- **Audience move**: no access control → sees how sign-in and roles are enforced
- **Relationships**: sign-in methods → JWT identity → role-based access
- **Title**: Secure sign-in with role-based access
- **Core message**: Users sign in via magic link or Google OAuth; JWT validates identity and controls access by role.
- **Content**:
  - Sign in by email magic link or Google OAuth; identity validated with JWT
  - Session preserved across refresh and navigation; normal users see only their own content, admins get order management
  - Unauthenticated visitors are blocked from protected routes
- **Images**: `auth_login.png` — sign-in page screenshot

#### Slide 02 - Search Function

- **Audience move**: search feels like a black box → sees where it lives and how it behaves
- **Relationships**: header modal → keyword query → result links → stable across navigation
- **Title**: Header search modal with consistent results
- **Core message**: A header modal finds parts by keyword; each result links to a product page, and the modal keeps working after navigation.
- **Content**:
  - Click the header search box to open the modal; results show name and category with fade-in animation
  - Each result links to its product page; links resolve without 404 errors
  - Modal still opens after visiting a product page and returning; search runs on the mock dataset
- **Images**: `search_modal.png` — open search modal with results


#### Slide 03 - PC Builder Summary Page

- **Audience move**: unstable layout and manual totals → sees a fixed table with automatic calculations
- **Relationships**: fixed column widths → stable alignment; selected parts → quantity, unit price, line total
- **Title**: Stable builder summary with automatic totals
- **Core message**: The summary table stays aligned and calculates quantity, unit price and line total automatically.
- **Content**:
  - Fixed column widths; the layout does not shift with long part names
  - Selected parts listed with quantity, unit price and line total calculated automatically
- **Images** (two screenshots stacked vertically):
  - `builder_summary_top.png` — selected parts and unit prices
  - `builder_summary_bottom.png` — quantity and updated line totals

#### Slide 04 - Custom 404 Page

- **Audience move**: default browser error → sees a friendly 404 with a way back
- **Relationships**: invalid route → custom 404 → link back to homepage
- **Title**: Friendly custom 404 with a clear way home
- **Core message**: Invalid routes land on a custom 404 screen that explains the problem and links home.
- **Content**:
  - Invalid or missing product routes show a friendly 404 instead of the browser default
  - The page states the page was not found and links back to the homepage
- **Images**: `custom_404.png` — 404 screen with homepage link

#### Slide 05 - Admin Order Management

- **Audience move**: orders visible to anyone → sees admin-only order handling with permission checks
- **Relationships**: admin role → view orders → accept / delete → backend validation blocks regular users
- **Title**: Admin-only order management
- **Core message**: Admins can view, accept and delete orders; the backend checks admin permission, so regular users cannot act.
- **Content**:
  - Admins view submitted customer orders, accept incoming orders and delete existing ones
  - Backend validates admin permission before each action; regular users cannot access them
- **Images**: `admin_orders.png` — admin order list with accept / delete actions
