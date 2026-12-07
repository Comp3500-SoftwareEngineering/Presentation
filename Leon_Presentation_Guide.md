# Leon Presentation Guide & `ppt-master` Analysis (Slides 19–34)

> Source script: `../report/script_Leon.md`
> Reference deck: [Presentation](./)
> Generated deck: [Leon_Presentation.pptx](Leon_Presentation.pptx) (16 slides, `19 / 34` to `34 / 34`, with embedded fonts and speaker notes)

---

## 1. Master Presentation Flow (`10:35–18:35`)

```mermaid
flowchart LR
    S19["19–21: PC Builder<br/>10:35–12:45"] --> S22["22–23: Architecture<br/>12:45–13:45"]
    S22 --> S24["24–28: Security<br/>13:45–15:50"]
    S24 --> S29["29–30: Builds & Stock<br/>15:50–16:50"]
    S29 --> S31["31–33: Staff Portal<br/>16:50–18:10"]
    S31 --> S34["34: CI & Handoff<br/>18:10–18:35"]
    S34 --> RC["Handoff -> Ryan Chau"]
```

---

## 2. Per-Slide How-to-Present Diagrams (Slides 19–34)

### Slide 19 · Builder editor and compatibility (`10:35–11:30`) — *Interactive Demo Loop*

```mermaid
sequenceDiagram
    actor Leon
    participant Builder as Prepared Builder Tab (25s)
    participant Rule as Pure TS Rule
    Note over Leon,Builder: Do NOT touch Jack's guest build
    Leon->>Builder: 1. Open prepared Builder
    Leon->>Builder: 2. Pick CPU + different socket board
    Builder->>Rule: Check socket
    Rule-->>Builder: Mismatch -> Show warning
    Leon->>Builder: 3. Switch to matching board
    Builder->>Rule: Re-check socket
    Rule-->>Builder: Match -> Warning disappears
    Note over Leon,Rule: 4. Explain: rules & editor are separate and testable
```

### Slide 20 · Compatibility rule and lookup evidence (`11:30–12:10`) — *Code Walkthrough Sequence*

```mermaid
flowchart TD
    A["Point to TS code: cpu.socket & board.socket"] --> B["Rule: compare two socket fields"]
    B --> C["Pause briefly so audience can read the code"]
    C --> D["Point to PR 7 (Jack): slug index, skip empty search"]
    D --> E["State scope: benchmark measures these functions only"]
```

### Slide 21 · Share a build (`12:10–12:45`) — *Decision & Scope Diagram*

```mermaid
flowchart TD
    A["Show prepared Share Link side-by-side"] --> B["Explain: restores same parts & quantities"]
    B --> C{"What stays private?"}
    C -->|Server-side| D["Accounts & order history stay private"]
    C -->|Test scope| E["390,625 combos tested (32 items x 1)"]
    E --> F["Note: other quantities & browser ops not tested"]
    G["Guardrail: do NOT edit Jack's tab"] -.-> A
```

### Slide 22 · Architecture responsibilities (`12:45–13:10`) — *Layered Stack*

```mermaid
flowchart TD
    L1["1. Point to Astro: displays pages (Browser)"] --> L2["2. Point to Supabase Auth: who signed in (Identity)"]
    L2 --> L3["3. Point to Go API: what can be read/written (API)"]
    L3 --> L4["4. Point to MongoDB: stores records (Storage)"]
```

### Slide 23 · Browser, identity and data boundaries (`13:10–13:45`) — *Sequence + Isolation*

```mermaid
sequenceDiagram
    actor User as Browser (Public / Account)
    participant Auth as Supabase Auth
    participant API as Go API
    participant DB as MongoDB
    Note over User: 1. Public catalogue & local build need NO account
    User->>Auth: Sign in (account features only)
    Auth-->>User: Access token
    User->>API: 2. Send bearer token
    API->>API: 3. Verify token & check rules
    API->>DB: Read / write records
    Note over User,DB: 4. Public browsing & account storage stay isolated
```

### Slide 24 · Security default (`13:45–14:00`) — *Decision Gate*

```mermaid
flowchart TD
    Start["Briefly show Section Opener"] --> Req["Incoming Request"]
    Req --> Check{"Valid session +<br/>operation permission?"}
    Check -->|No - Default| Deny["Deny (401 / 403)"]
    Check -->|Yes| Allow["Allow Operation"]
```

### Slide 25 · Passwordless sign-in (`14:00–14:35`) — *Auth Sequence (Diagram Only)*

```mermaid
sequenceDiagram
    actor User
    participant Supa as Supabase Auth
    participant API as Go API
    Note over User,API: Guardrail: NEVER show email links, QR codes, TOTP secrets, or tokens
    alt Google Sign-In
        User->>Supa: 1. OAuth + PKCE
    else Email Sign-In
        User->>Supa: 2. Magic link + 6-digit code
    end
    Supa-->>User: Issue JWT
    Note over API: 3. Go API never sees passwords
    User->>API: Product Management
    API->>API: 4. Enforce MFA
```

### Slide 26 · API authentication and authorization (`14:35–15:10`) — *Verification Decision Tree*

```mermaid
flowchart TD
    T["1. Point to 4 JWT Checks<br/>(signature, iss, aud, exp)"] --> Alg{"2. Allowed signing<br/>algorithm?"}
    Alg -->|No| Reject["Reject"]
    Alg -->|Yes| Role{"3. Admin role in<br/>protected metadata?"}
    Role -->|Customer| Cust["5. See own data only"]
    Role -->|Admin| Prod{"4. Editing<br/>products?"}
    Prod -->|Yes| MFA["Require AAL2 or AAL3 MFA"]
    Prod -->|No| Staff["Other admin actions"]
```

### Slide 27 · Frontend safeguards (`15:10–15:30`) — *Request Checklist Flow*

```mermaid
flowchart LR
    K["1. Publishable key only"] --> B["2. Point to bearer token<br/>(no auto cookie)"]
    B --> O["3. Point to allowed origins<br/>(CORS)"]
    O --> H["4. Block framing &<br/>MIME sniffing"]
```

### Slide 28 · Deployment safeguards (`15:30–15:50`) — *Repo Evidence Stack*

```mermaid
flowchart TD
    Intro["Show Deployment Config Slide<br/>(Frame as verified repo evidence)"] --> C1["1. Container: non-root"]
    C1 --> C2["2. Drop capabilities + read-only where usable"]
    C2 --> C3["3. Port bound to localhost"]
    C3 --> C4["4. API has no service key"]
```

### Slide 29 · Account builds across devices (`15:50–16:20`) — *Cross-Browser Sync Sequence*

```mermaid
sequenceDiagram
    participant B1 as Browser A
    participant DB as MongoDB
    participant B2 as Browser B
    Note over B1,B2: Guardrail: Do NOT repeat Jack's guest rename & reload
    Note over B1: 1. Jack: same browser saves guest build
    B1->>DB: 2. Sign in: local copy + save to account
    B2->>DB: 3. Switch browser: fetch via Go API
    DB-->>B2: Return user's builds only
    Note over DB: 4. Others' records stay private
```

### Slide 30 · Stock reservation (`16:20–16:50`) — *Decision Branch*

```mermaid
flowchart TD
    Order["Order Arrives<br/>(Explain on slide — do NOT modify live stock)"] --> Has{"Has stock<br/>record?"}
    Has -->|No| Normal["3. Place order normally<br/>(4. Demo stock covers part of catalogue)"]
    Has -->|Yes| Enough{"1. Enough<br/>stock?"}
    Enough -->|Yes| Reserve["Reserve stock for order"]
    Enough -->|No| Reject["2. Reject order"]
```

### Slide 31 · Admin order transitions (`16:50–17:15`) — *Permission Decision*

```mermaid
flowchart TD
    Req["Order Transition Request"] --> Admin{"1. Admin<br/>role?"}
    Admin -->|Yes| Allow["2. Point on diagram:<br/>Accept · Cancel pending · Delete cancelled"]
    Admin -->|No - Customer| Block["3. Blocked from all three"]
    Allow --> Next["Note: Leave live demo to Eric"]
```

### Slide 32 · Cancellation and stock release (`17:15–17:50`) — *State & Retry Loop*

```mermaid
stateDiagram-v2
    [*] --> Pending: Stock reserved
    Pending --> Accepted: 1. Accept (keep reservation)
    Pending --> Cancelled: 2. Cancel (release stock)
    Cancelled --> Cancelled: 3. Retry cancel (idempotent - no double release)
    Cancelled --> Deleted: 4. Delete (separate operation)
    note right of Deleted: 5. PR 66 (accept/delete/reserve) & PR 68 (display)<br/>Guardrail: Do NOT cancel or delete live
```

### Slide 33 · Product editor (`17:50–18:10`) — *Publish Loop*

```mermaid
sequenceDiagram
    actor Admin
    participant Portal as Staff Portal
    participant Build as Sync + Rebuild
    participant Site as Public Static Catalogue
    Note over Admin,Site: Show slide only (Eric handles secure upload demo)
    Admin->>Portal: 1. Edit products & photos
    Note over Site: 2. Public catalogue is static (not live yet)
    Portal->>Build: 3. Sync catalogue + rebuild
    Build-->>Site: Updated products appear
```

### Slide 34 · Shipping checks and handoff (`18:10–18:35`) — *CI Gate & Handoff Sequence*

```mermaid
sequenceDiagram
    actor Leon
    participant CI as Local + GitHub Actions
    actor Ryan as Ryan Chau
    Note over Leon,CI: Guardrail: Show evidence on slide — do NOT open live PR
    Leon->>CI: 1. Feature branch + checks
    CI-->>Leon: 2. 236 Bun tests pass
    CI-->>Leon: 3. Go checks & Docker build pass (E2E separate)
    Leon->>Ryan: 4. "Ryan Chau, can you show where that order ends up?"
    Note over Ryan: Opens prepared pending order
```
