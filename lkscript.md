# Script · slides 17 to 28

Two speakers: **D** for Implementation (17 to 20), **E** for the demo and Testing (20 to 28).
Times are from the speaker notes: about 4:30 at slide 18, 5:00 at the demo, 7:00 at the testing map.
Lines in *italics* are actions, not words.

---

## 17 · Implementation (D, 10 s)

> So that's what we planned. Now let me show you how we actually built it: the stack, the live site, and then a quick demo.

## 18 · Our tech stack (D, 40 s)

> Our whole site is static. There is no server for us to run.
>
> Astro builds every page ahead of time into plain HTML: the home page, the catalogue, each product page, and the builder. UnoCSS gives us utility classes and our design tokens, so the styling stays consistent. Bun installs, tests and builds, and it's fast. Cloudflare then serves the output around the world.
>
> The only code that runs in your browser is on the builder page. It checks if your parts are compatible and saves your build locally.

*Point at the terminal box.*

> One command, `bun run build`, creates the whole site.

## 19 · Storefront and builder (D, 30 s)

> Here's what that gives you. New arrivals come first on the home page. The catalogue has filters and search. Each product page shows its specs and price, and the whole site works on a phone.
>
> On the right is the builder warning. We reproduced this socket warning ourselves in Chromium. These screenshots are also our backup if the network fails during the demo.

*Hand over to E.*

## 20 · Demo (E, 90 s max)

> Now let's see it live. You can follow along at store.hkmu-computer.win.

*Do these steps in order:*

1. *Home: point out the new arrivals.*
2. *Catalogue: filter to Graphics cards, then search for the full-width `ＲＴＸ４０７０`.*
   > Even full-width characters still find the card.
3. *Builder: choose Ryzen 7 7800X3D.*
4. *Motherboards: click Show all parts, pick MAG B760 TOMAHAWK WIFI.*
   > That's an Intel board with an AMD chip, so the builder warns us right away.

*If offline: go back to slide 19 and talk through the screenshots. Stop at ninety seconds.*

## 21 · Testing (E, 10 s)

> So it works in the demo. But how do we know it keeps working? Let's talk about testing.

## 22 · Where our tests run (E, 60 s)

> This map shows where our tests run. Almost everything happens before a merge.
>
> `astro check` catches wrong data types. Thirty-eight unit tests cover search, product URLs and the builder, and right now all of them pass.
>
> Two of our tests are exhaustive. One tries every share link across the whole catalogue. The other tries every order of actions across two browser tabs.
>
> Bombadil clicks around the site at random and checks the page after every step. A browser test checks four screen widths, from 320 to 1440 pixels. People review last, and mostly they read the proof.
>
> After a merge, Cloudflare builds and deploys the site. We tagged our first release, v0.1.0, on 20 November. Monitoring and user feedback are not done yet.

## 23 · Example-based vs property-based (E, 40 s)

> Bombadil works differently from normal UI tests, so let me explain how.
>
> A normal test, like Playwright, replays steps that a person wrote: click Build, pick a CPU, and expect a total of 1,399 Hong Kong dollars. It only finds what the author thought of.
>
> Bombadil starts from a rule instead: whatever the user does, the total equals the sum of the lines. Then it explores by itself.
>
> We have 32 products and 390,625 possible builds. Nobody can write a test for every one of those paths.

## 24 · The loop (E, 30 s)

> Bombadil repeats one loop. It looks at the page. It picks a random action from what's really on screen, like a click, a scroll, typing, Back or reload. It does the action and waits for the page to settle. Then it checks every rule and saves the state and a screenshot.
>
> Then it starts again, until the time runs out or a rule breaks. It does about twenty-five actions a second, much faster than any person.

## 25 · Two things we write (E, 40 s)

> We only write two things, in one file of under eighty lines.
>
> First, an extractor. It reads what a user can see: the heading, the tab title, the current menu item, the product count, the build total, image alt text and button sizes.
>
> Second, eight rules that must always be true, like no sideways scrolling, one heading per page, and that build total.
>
> Bombadil also comes with four rules of its own: no uncaught exceptions, no rejected promises, no console errors and no failed HTTP requests.
>
> To be clear about the limits: it finds breaks of the rules we wrote. It doesn't judge design. And it's random exploration plus rules, not machine learning.

## 26 · When a rule breaks (E, 30 s)

> When a rule breaks, Bombadil prints the rule's name and what the page looked like at that moment.
>
> Every run is saved as a trace. `inspect` replays it step by step with screenshots, and `--reproduce` runs the same actions again to confirm a bug. A replay can come out differently if the page itself behaves differently.

*If there's time, open the inspect view.*

## 27 · What it found (E, 45 s)

> So what did it find? One real bug, and one false alarm.
>
> The real bug: Chrome's native view transitions froze the page while it captured it, then gave up after four seconds. We fixed it by turning native transitions off.
>
> The false alarm was in our test, not the site. Bombadil clicked so fast that Chrome stopped recording history updates after about two hundred in ten seconds, so the address bar stopped following the page. A Chrome flag in the test setup fixed it.
>
> What we learned: a failing rule is a lead to investigate. It isn't automatically a bug in the site.

## 28 · Let's see it run (E, 25 s)

*Play the clip.*

> This is a real Bombadil run on our site. It's seventeen seconds long, with no sound. Watch it move between the home page, the catalogue, the builder and product pages, with no script at all.
>
> The link is on the slide if you'd like to watch it again.
