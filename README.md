# UI shelf

85 ready-made ideas for better websites, apps and shops, sorted by where you use them. Each one says when to use it and when not to, and comes with a prompt for an AI tool. Most have tested code, and all of them can be tried in a demo.

## See it in action

**With Docker,** nothing to download or install first:

```bash
docker run --rm -p 8080:8080 ghcr.io/pernemark/ui-shelf
```

Then open <http://localhost:8080>. Stop it with Ctrl+C. If port 8080 is taken, use `-p 3000:8080` and open port 3000 instead. To get a newer version later, run `docker pull ghcr.io/pernemark/ui-shelf` first.

**Without Docker,** clone the repo and open a file. There is nothing to build:

```bash
git clone https://github.com/pernemark/ui-shelf.git
```

- `index.html` is the whole catalogue, with a search box and a demo of every entry.
- `example/index.html` is one small product page that uses six of them together. Copy it as a start for your own page.

**To change something and see it in Docker,** build it yourself from the cloned folder:

```bash
docker build -t ui-shelf . && docker run --rm -p 8080:8080 ui-shelf
```

## Categories

| | Category | For | Entries | Try it |
| --- | --- | --- | --- | --- |
| R | [Basics](basics/README.md) | Rules that hold on every page, whatever you build. Start here. | 11 | [demo](basics/demo.html) |
| B | [Buttons and actions](buttons/README.md) | Anything people press to make something happen: save, send, delete, like. | 11 | [demo](buttons/demo.html) |
| F | [Forms and settings](forms/README.md) | Everything people fill in, choose or switch: sign-in, checkout, settings. | 11 | [demo](forms/demo.html) |
| N | [Navigation](navigation/README.md) | Finding the way: headers, tabs, search, sections that open, and getting back. | 7 | [demo](navigation/demo.html) |
| M | [Menus and dialogs](menus/README.md) | Things that open on top of the page and go away again. | 6 | [demo](menus/demo.html) |
| L | [Lists, cards and tables](lists/README.md) | Rows, cards and tables: comparing, sorting, filtering, removing. | 10 | [demo](lists/demo.html) |
| S | [Status and feedback](status/README.md) | Telling people what is going on: loading, saved, empty, removed, done. | 8 | [demo](status/demo.html) |
| P | [Promo pages](promo/README.md) | Home pages and campaigns that may show off a little. Use one per screen. | 6 | [demo](promo/demo.html) |
| W | [Webshop](webshop/README.md) | The product list, a closer look, the wishlist and the cart: features that make choosing and buying easier. | 15 | [demo](webshop/demo.html) |

## How to use it

1. Find your page or part below, and pick two or three entries.
2. Paste the entry’s prompt into your AI tool, or copy its code. Every entry has a short code, so you can also write “use B5 and F3 from the catalogue”.
3. For a new project, paste the [brief](BRIEF.md) into its `AGENTS.md` or `CLAUDE.md` first.

**Short on time?** Start with these seven: F1 [Labels above inputs](forms/README.md#f1-labels-above-inputs), F4 [Errors explain the fix](forms/README.md#f4-errors-explain-the-fix), B4 [Explain disabled buttons](buttons/README.md#b4-explain-disabled-buttons), F2 [Mark optional fields](forms/README.md#f2-mark-optional-fields), B3 [Separate destructive actions](buttons/README.md#b3-separate-destructive-actions), R5 [Visible keyboard focus](basics/README.md#r5-visible-keyboard-focus), R6 [Contrast in every state](basics/README.md#r6-contrast-in-every-state). They help on almost every site.

The type tells you how freely to use it. **Rule:** follow it everywhere. **Everyday:** fine in normal use. **Accent:** a showpiece, at most one per screen. **Feature:** a part of a shop.

## Pick by page

| You are building | Look at |
| --- | --- |
| Home or landing page | N2 [Sticky header shrink](navigation/README.md#n2-sticky-header-shrink), B1 [Main button in one spot](buttons/README.md#b1-main-button-in-one-spot), B2 [Buttons say what happens](buttons/README.md#b2-buttons-say-what-happens), S1 [Text before pictures](status/README.md#s1-text-before-pictures), R1 [Readable line length](basics/README.md#r1-readable-line-length), P1 [Magnetic button](promo/README.md#p1-magnetic-button), P4 [Spotlight border](promo/README.md#p4-spotlight-border), P2 [Text decode](promo/README.md#p2-text-decode), P3 [Carousel depth](promo/README.md#p3-carousel-depth), P5 [Scroll reveal stagger](promo/README.md#p5-scroll-reveal-stagger), P6 [Reveal with a mask](promo/README.md#p6-reveal-with-a-mask) |
| Product list or search results | W1 [Quick add](webshop/README.md#w1-quick-add), W2 [Star ratings](webshop/README.md#w2-star-ratings), W3 [Sale and bestseller badges](webshop/README.md#w3-sale-and-bestseller-badges), W4 [Colour swatches](webshop/README.md#w4-colour-swatches), W5 [Second image](webshop/README.md#w5-second-image), W6 [Sticky filter and sort](webshop/README.md#w6-sticky-filter-and-sort), W7 [Best sellers first](webshop/README.md#w7-best-sellers-first), W8 [Product count and Clear all](webshop/README.md#w8-product-count-and-clear-all), W9 [Obvious sale price](webshop/README.md#w9-obvious-sale-price), W10 [Filter chips that stay](webshop/README.md#w10-filter-chips-that-stay), W11 [Quick view](webshop/README.md#w11-quick-view), W14 [Wishlist heart](webshop/README.md#w14-wishlist-heart), W15 [Fly to cart](webshop/README.md#w15-fly-to-cart), L3 [Filter reflow](lists/README.md#l3-filter-reflow), S1 [Text before pictures](status/README.md#s1-text-before-pictures), S4 [Skeleton handoff](status/README.md#s4-skeleton-handoff), S2 [Empty states teach](status/README.md#s2-empty-states-teach), N1 [Keep the scroll position](navigation/README.md#n1-keep-the-scroll-position) |
| Product page | B1 [Main button in one spot](buttons/README.md#b1-main-button-in-one-spot), F6 [Obvious selected state](forms/README.md#f6-obvious-selected-state), B11 [Button morph](buttons/README.md#b11-button-morph), W12 [Colour sweep](webshop/README.md#w12-colour-sweep), W13 [Hover zoom](webshop/README.md#w13-hover-zoom), W14 [Wishlist heart](webshop/README.md#w14-wishlist-heart), W15 [Fly to cart](webshop/README.md#w15-fly-to-cart), N4 [Underline sweep](navigation/README.md#n4-underline-sweep), N6 [Accordion glide](navigation/README.md#n6-accordion-glide), M6 [Bottom sheet spring](menus/README.md#m6-bottom-sheet-spring), S6 [Badge pop](status/README.md#s6-badge-pop), L5 [Expand the same element](lists/README.md#l5-expand-the-same-element), L1 [Show only the differences](lists/README.md#l1-show-only-the-differences) |
| Cart and checkout | S3 [Undo, don’t confirm](status/README.md#s3-undo-dont-confirm), L8 [Delete collapse](lists/README.md#l8-delete-collapse), S7 [Number odometer](status/README.md#s7-number-odometer), F1 [Labels above inputs](forms/README.md#f1-labels-above-inputs), F2 [Mark optional fields](forms/README.md#f2-mark-optional-fields), F3 [Show the format first](forms/README.md#f3-show-the-format-first), F4 [Errors explain the fix](forms/README.md#f4-errors-explain-the-fix), F7 [Show progress](forms/README.md#f7-show-progress), B4 [Explain disabled buttons](buttons/README.md#b4-explain-disabled-buttons), B2 [Buttons say what happens](buttons/README.md#b2-buttons-say-what-happens), B11 [Button morph](buttons/README.md#b11-button-morph), B6 [Button to progress](buttons/README.md#b6-button-to-progress), S8 [Checkmark draw](status/README.md#s8-checkmark-draw) |
| Sign-in and account | F1 [Labels above inputs](forms/README.md#f1-labels-above-inputs), F9 [Floating label](forms/README.md#f9-floating-label), F5 [Password rules up front](forms/README.md#f5-password-rules-up-front), F10 [One-time code](forms/README.md#f10-one-time-code), F4 [Errors explain the fix](forms/README.md#f4-errors-explain-the-fix), F8 [Toggle squash](forms/README.md#f8-toggle-squash), N7 [Dark mode wipe](navigation/README.md#n7-dark-mode-wipe), B3 [Separate destructive actions](buttons/README.md#b3-separate-destructive-actions), B5 [Hold to confirm](buttons/README.md#b5-hold-to-confirm) |
| Admin or app screens | R7 [Used most, animates least](basics/README.md#r7-used-most-animates-least), N5 [Search expand](navigation/README.md#n5-search-expand), N3 [Tab pill glide](navigation/README.md#n3-tab-pill-glide), M1 [Origin-aware menu](menus/README.md#m1-origin-aware-menu), M2 [Quick dropdowns](menus/README.md#m2-quick-dropdowns), M4 [Stage the focus](menus/README.md#m4-stage-the-focus), M5 [No bounce on everyday UI](menus/README.md#m5-no-bounce-on-everyday-ui), L6 [Drag lift](lists/README.md#l6-drag-lift), L7 [Swipe actions](lists/README.md#l7-swipe-actions), S5 [Toast stack](status/README.md#s5-toast-stack), L2 [Tables that work on phones](lists/README.md#l2-tables-that-work-on-phones), L4 [Stagger list rows](lists/README.md#l4-stagger-list-rows), L9 [Avatar fan-out](lists/README.md#l9-avatar-fan-out), B7 [Pulse to confirm](buttons/README.md#b7-pulse-to-confirm), B8 [Crossfade icons with blur](buttons/README.md#b8-crossfade-icons-with-blur), R3 [Fewer choices (Hick’s law)](basics/README.md#r3-fewer-choices-hicks-law) |
| Articles and help pages | R1 [Readable line length](basics/README.md#r1-readable-line-length), N6 [Accordion glide](navigation/README.md#n6-accordion-glide), L2 [Tables that work on phones](lists/README.md#l2-tables-that-work-on-phones), R5 [Visible keyboard focus](basics/README.md#r5-visible-keyboard-focus), R6 [Contrast in every state](basics/README.md#r6-contrast-in-every-state), N2 [Sticky header shrink](navigation/README.md#n2-sticky-header-shrink) |

## Everything

### Basics

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| R1 | [Readable line length](basics/README.md#r1-readable-line-length) | 45 to 75 characters | Text across the whole screen | Rule |
| R2 | [Big, close targets (Fitts’s law)](basics/README.md#r2-big-close-targets-fittss-law) | Big targets, close by | Tiny targets, far away | Rule |
| R3 | [Fewer choices (Hick’s law)](basics/README.md#r3-fewer-choices-hicks-law) | Three good choices | Eight equal ones | Rule |
| R4 | [Answer within 400 ms (Doherty threshold)](basics/README.md#r4-answer-within-400-ms-doherty-threshold) | Respond within 400 ms | Wait for the server in silence | Rule |
| R5 | [Visible keyboard focus](basics/README.md#r5-visible-keyboard-focus) | A thick frame around the active control | Removing the outline | Rule |
| R6 | [Contrast in every state](basics/README.md#r6-contrast-in-every-state) | Check hover, disabled and placeholder too | Checking only normal text | Rule |
| R7 | [Used most, animates least](basics/README.md#r7-used-most-animates-least) | A command menu’s highlight moves instantly | Animating it on every key press | Rule |
| R8 | [Ease in and out](basics/README.md#r8-ease-in-and-out) | Speed up, then slow down | Linear | Rule |
| R9 | [Shorter exits](basics/README.md#r9-shorter-exits) | Leave about 30% faster than you arrived | Exit as slow as the entrance | Rule |
| R10 | [Move in arcs](basics/README.md#r10-move-in-arcs) | Objects that travel follow a curve | A straight line | Rule |
| R11 | [Follow-through](basics/README.md#r11-follow-through) | The container lands first and its contents catch up | Everything moves as one block | Rule |

### Buttons and actions

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| B1 | [Main button in one spot](buttons/README.md#b1-main-button-in-one-spot) | Same place on every step | It moves with the content | Rule |
| B2 | [Buttons say what happens](buttons/README.md#b2-buttons-say-what-happens) | “Cancel subscription”, “Download size guide” | “OK”, “Click here” | Rule |
| B3 | [Separate destructive actions](buttons/README.md#b3-separate-destructive-actions) | Delete far from Save, and quieter | Delete next to Save | Rule |
| B4 | [Explain disabled buttons](buttons/README.md#b4-explain-disabled-buttons) | “Accept the terms to continue” | A grey button and silence | Rule |
| B5 | [Hold to confirm](buttons/README.md#b5-hold-to-confirm) | A delete is hard to undo | Undo is possible: offer Undo instead | Everyday |
| B6 | [Button to progress](buttons/README.md#b6-button-to-progress) | One button starts a task with real progress | Progress can’t be measured | Everyday |
| B7 | [Pulse to confirm](buttons/README.md#b7-pulse-to-confirm) | The tick draws and one ring goes out | “Saved” just appears | Rule |
| B8 | [Crossfade icons with blur](buttons/README.md#b8-crossfade-icons-with-blur) | Old icon shrinks and blurs out as the new one sharpens | A hard swap | Rule |
| B9 | [Anticipation](buttons/README.md#b9-anticipation) | A tiny wind-up before a big move | It just leaves | Rule |
| B10 | [Liquid heart](buttons/README.md#b10-liquid-heart) | Saving or liking is a moment to reward | The icon repeats down a long list | Accent |
| B11 | [Button morph](buttons/README.md#b11-button-morph) | One press starts something that takes a moment: add to cart, save, send | You know how far along it is: use [Button to progress](buttons/README.md#b6-button-to-progress). It takes over ten seconds: say what is happening | Everyday |

### Forms and settings

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| F1 | [Labels above inputs](forms/README.md#f1-labels-above-inputs) | A visible label that stays | A placeholder as the label | Rule |
| F2 | [Mark optional fields](forms/README.md#f2-mark-optional-fields) | “Company (optional)” | Leaving people to guess | Rule |
| F3 | [Show the format first](forms/README.md#f3-show-the-format-first) | “Day/month/year, like 25/12/2026” | “Invalid date” afterwards | Rule |
| F4 | [Errors explain the fix](forms/README.md#f4-errors-explain-the-fix) | “Enter a valid email, like name@example.com” | “Invalid input” | Rule |
| F5 | [Password rules up front](forms/README.md#f5-password-rules-up-front) | Rules that tick off as you type | “Doesn’t meet requirements” afterwards | Rule |
| F6 | [Obvious selected state](forms/README.md#f6-obvious-selected-state) | Check mark and border | Colour alone | Rule |
| F7 | [Show progress](forms/README.md#f7-show-progress) | “Step 2 of 3” and a bar | A form with no end in sight | Rule |
| F8 | [Toggle squash](forms/README.md#f8-toggle-squash) | A setting switches on or off at once | The change needs a Save button | Everyday |
| F9 | [Floating label](forms/README.md#f9-floating-label) | A short form with short labels, such as sign-in | Long forms or long labels: put the label above | Everyday |
| F10 | [One-time code](forms/README.md#f10-one-time-code) | People type a short code from a text message or an app | The code has letters or no fixed length | Everyday |
| F11 | [Velocity tilt](forms/README.md#f11-velocity-tilt) | A slider shows its value in a bubble | Precise numeric entry | Accent |

### Navigation

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| N1 | [Keep the scroll position](navigation/README.md#n1-keep-the-scroll-position) | Back returns to the same row | Back jumps to the top | Rule |
| N2 | [Sticky header shrink](navigation/README.md#n2-sticky-header-shrink) | A shop or article has a tall header, and people need the cart or menu while they scroll | The header is already slim | Everyday |
| N3 | [Tab pill glide](navigation/README.md#n3-tab-pill-glide) | Two to five options share one row | Tabs wrap or scroll | Everyday |
| N4 | [Underline sweep](navigation/README.md#n4-underline-sweep) | Text tabs above a page or product: details, sizes, reviews | Two to five short options in a box: use [Tab pill glide](navigation/README.md#n3-tab-pill-glide) | Everyday |
| N5 | [Search expand](navigation/README.md#n5-search-expand) | Space is tight and search is secondary | Search is the main way in: show the field | Everyday |
| N6 | [Accordion glide](navigation/README.md#n6-accordion-glide) | Questions and answers, delivery terms, product details | Most people need most of the text: just show it | Everyday |
| N7 | [Dark mode wipe](navigation/README.md#n7-dark-mode-wipe) | People switch theme with a visible control | The theme only follows the system setting | Accent |

### Menus and dialogs

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| M1 | [Origin-aware menu](menus/README.md#m1-origin-aware-menu) | Any menu or popover opens from a trigger | Full-screen sheets on phones | Everyday |
| M2 | [Quick dropdowns](menus/README.md#m2-quick-dropdowns) | Open in 150 to 250 ms; 200 is a good default | 700 ms | Rule |
| M3 | [Popovers start at 95%](menus/README.md#m3-popovers-start-at-95) | `scale(.95)` plus a fade | Growing from `scale(0)` | Rule |
| M4 | [Stage the focus](menus/README.md#m4-stage-the-focus) | Dim and blur everything behind the dialog | Dialog and page compete | Rule |
| M5 | [No bounce on everyday UI](menus/README.md#m5-no-bounce-on-everyday-ui) | Dialogs and menus arrive and stop | A delete dialog that jiggles | Rule |
| M6 | [Bottom sheet spring](menus/README.md#m6-bottom-sheet-spring) | A phone needs room for a few choices: share, sort, pick a size | Desktop: use a menu or a dialog. Long forms: use a page | Everyday |

### Lists, cards and tables

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| L1 | [Show only the differences](lists/README.md#l1-show-only-the-differences) | Hide the rows that are the same | A long table where most rows match | Rule |
| L2 | [Tables that work on phones](lists/README.md#l2-tables-that-work-on-phones) | First column stays, or rows become cards | Swiping until the labels are gone | Rule |
| L3 | [Filter reflow](lists/README.md#l3-filter-reflow) | People filter or sort a grid of cards | The grid is reloaded from the server and nearly everything changes | Everyday |
| L4 | [Stagger list rows](lists/README.md#l4-stagger-list-rows) | Rows arrive about 50 ms apart | All rows at once | Rule |
| L5 | [Expand the same element](lists/README.md#l5-expand-the-same-element) | The card itself grows into the detail | A new panel replaces it | Rule |
| L6 | [Drag lift](lists/README.md#l6-drag-lift) | People set their own order in a list | The order is automatic, or the list is very long | Everyday |
| L7 | [Swipe actions](lists/README.md#l7-swipe-actions) | Touch-first lists with one or two quick actions | Desktop tools: show the buttons | Everyday |
| L8 | [Delete collapse](lists/README.md#l8-delete-collapse) | One row leaves a list | Many rows leave at once: fade the list | Everyday |
| L9 | [Avatar fan-out](lists/README.md#l9-avatar-fan-out) | A small group of two to seven people | Bigger groups: show a count that opens a list | Everyday |
| L10 | [Rubber-band past the edge](lists/README.md#l10-rubber-band-past-the-edge) | Resistance, then it springs back | A dead stop | Rule |

### Status and feedback

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| S1 | [Text before pictures](status/README.md#s1-text-before-pictures) | Names and prices at once, pictures after | A spinner until everything is in | Rule |
| S2 | [Empty states teach](status/README.md#s2-empty-states-teach) | Say what to do next | “No results” | Rule |
| S3 | [Undo, don’t confirm](status/README.md#s3-undo-dont-confirm) | Do it, then offer Undo | “Are you sure?” for small things | Rule |
| S4 | [Skeleton handoff](status/README.md#s4-skeleton-handoff) | Content of a known shape takes over about 200 ms | It loads faster than that, or the shape is unknown | Everyday |
| S5 | [Toast stack](status/README.md#s5-toast-stack) | Several short messages can arrive close together | The message needs an answer: use a dialog | Everyday |
| S6 | [Badge pop](status/README.md#s6-badge-pop) | A cart or notification count goes up | The count changes all the time, or goes down | Everyday |
| S7 | [Number odometer](status/README.md#s7-number-odometer) | A total or counter changes while people watch | Numbers change many times a second, or fill a table | Everyday |
| S8 | [Checkmark draw](status/README.md#s8-checkmark-draw) | A payment, order or upload has really finished | Small, frequent saves | Accent |

### Promo pages

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| P1 | [Magnetic button](promo/README.md#p1-magnetic-button) | One main call to action on a landing page | Touch-first screens, dense toolbars | Accent |
| P2 | [Text decode](promo/README.md#p2-text-decode) | One short headline on a technical or playful brand | Body text, or anything read in a hurry | Accent |
| P3 | [Carousel depth](promo/README.md#p3-carousel-depth) | A few visual items to browse for pleasure | People need to compare or scan everything: use a grid | Accent |
| P4 | [Spotlight border](promo/README.md#p4-spotlight-border) | One card in a row should draw the eye, such as the plan you recommend | Touch-first pages, or many cards at once | Accent |
| P5 | [Scroll reveal stagger](promo/README.md#p5-scroll-reveal-stagger) | A long marketing or story page brings in its parts one by one | Product grids, search results, anything on the first screen | Accent |
| P6 | [Reveal with a mask](promo/README.md#p6-reveal-with-a-mask) | A wipe uncovers the picture | A plain fade | Rule |

### Webshop

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| W1 | [Quick add](webshop/README.md#w1-quick-add) | A button on each card that adds to the cart | Guessing a size, or leaving the page | Feature |
| W2 | [Star ratings](webshop/README.md#w2-star-ratings) | The average with the number of reviews | Five grey stars when there are no reviews | Feature |
| W3 | [Sale and bestseller badges](webshop/README.md#w3-sale-and-bestseller-badges) | One true badge per product | A badge on everything | Feature |
| W4 | [Colour swatches](webshop/README.md#w4-colour-swatches) | Every colour on the card, with its name | Dots without names | Feature |
| W5 | [Second image](webshop/README.md#w5-second-image) | The product in use, on hover or swipe | Important facts only in that picture | Feature |
| W6 | [Sticky filter and sort](webshop/README.md#w6-sticky-filter-and-sort) | One slim row that stays at the top | A bar that eats half the phone screen | Feature |
| W7 | [Best sellers first](webshop/README.md#w7-best-sellers-first) | Sort by recent sales, and say so | An order nobody can explain | Feature |
| W8 | [Product count and Clear all](webshop/README.md#w8-product-count-and-clear-all) | How many match, and one tap to start over | Making people switch off filters one by one | Feature |
| W9 | [Obvious sale price](webshop/README.md#w9-obvious-sale-price) | New price first and biggest, old one crossed out | Two prices that look the same | Feature |
| W10 | [Filter chips that stay](webshop/README.md#w10-filter-chips-that-stay) | Active filters in view, each removable with one tap | Hiding them inside the filter panel | Feature |
| W11 | [Quick view](webshop/README.md#w11-quick-view) | The card grows into a small window with the details | Hiding facts that only stand there | Feature |
| W12 | [Colour sweep](webshop/README.md#w12-colour-sweep) | The new colour wipes across the photo | A blank box while the photo loads | Feature |
| W13 | [Hover zoom](webshop/README.md#w13-hover-zoom) | The photo enlarges where the pointer is | A blurry blow-up of a small photo | Feature |
| W14 | [Wishlist heart](webshop/README.md#w14-wishlist-heart) | A heart on the photo that pops when pressed | Asking people to sign in before it saves | Feature |
| W15 | [Fly to cart](webshop/README.md#w15-fly-to-cart) | The product travels to the cart in an arc | Flying to a cart that is out of view | Feature |

## Adding something new

1. Choose the category by where people will use it, not by where the idea came from.
2. Give it the next number in that category. Don’t renumber the others, because people refer to them.
3. Use the same parts: when to use it, when not to, a prompt, and code. Put the same code in the category’s `demo.html`.
4. Add it to the tables here and in the category, to `index.html`, and to [SOURCES.md](SOURCES.md).

Where the ideas come from, and what has been tested: [SOURCES.md](SOURCES.md).
