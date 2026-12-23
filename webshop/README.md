# Webshop

Fifteen features for a shop. W1 to W10 belong to the page where people choose: a category, a sale or a search result. W11 to W15 are for looking closer, saving and adding to the cart.

**[Try the shop in demo.html](demo.html)**: one small shop with all of them working together (download it and open it in a browser, also at phone width). [Whole catalogue](../README.md)

## In this section

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| W1 | [Quick add](#w1-quick-add) | A button on each card that adds to the cart | Guessing a size, or leaving the page | Feature |
| W2 | [Star ratings](#w2-star-ratings) | The average with the number of reviews | Five grey stars when there are no reviews | Feature |
| W3 | [Sale and bestseller badges](#w3-sale-and-bestseller-badges) | One true badge per product | A badge on everything | Feature |
| W4 | [Colour swatches](#w4-colour-swatches) | Every colour on the card, with its name | Dots without names | Feature |
| W5 | [Second image](#w5-second-image) | The product in use, on hover or swipe | Important facts only in that picture | Feature |
| W6 | [Sticky filter and sort](#w6-sticky-filter-and-sort) | One slim row that stays at the top | A bar that eats half the phone screen | Feature |
| W7 | [Best sellers first](#w7-best-sellers-first) | Sort by recent sales, and say so | An order nobody can explain | Feature |
| W8 | [Product count and Clear all](#w8-product-count-and-clear-all) | How many match, and one tap to start over | Making people switch off filters one by one | Feature |
| W9 | [Obvious sale price](#w9-obvious-sale-price) | New price first and biggest, old one crossed out | Two prices that look the same | Feature |
| W10 | [Filter chips that stay](#w10-filter-chips-that-stay) | Active filters in view, each removable with one tap | Hiding them inside the filter panel | Feature |
| W11 | [Quick view](#w11-quick-view) | The card grows into a small window with the details | Hiding facts that only stand there | Feature |
| W12 | [Colour sweep](#w12-colour-sweep) | The new colour wipes across the photo | A blank box while the photo loads | Feature |
| W13 | [Hover zoom](#w13-hover-zoom) | The photo enlarges where the pointer is | A blurry blow-up of a small photo | Feature |
| W14 | [Wishlist heart](#w14-wishlist-heart) | A heart on the photo that pops when pressed | Asking people to sign in before it saves | Feature |
| W15 | [Fly to cart](#w15-fly-to-cart) | The product travels to the cart in an arc | Flying to a cart that is out of view | Feature |

### Where to start

1. **W2, W3, W7 and W9** mostly need data you already have. Begin here.
2. **W6, W8 and W10** are one piece of work: a single sticky bar.
3. **W1, W4 and W5** touch the cart, the product data and the photos, so plan more time.
4. **W11 to W15** are polish. Add them when the first ten work.

The code for W11 to W15 also needs the [shared setup](../basics/README.md#shared-setup). Copy that once per project.

## The entries

### W1. Quick add

**Do:** a button on each card that adds to the cart. **Don’t:** guessing a size, or leaving the page. **Why:** one step less to the checkout.

For products with nothing left to choose, or where the swatch already made the choice. If a size is missing, the button says “Choose size” and leads to the product. Say that it worked, and show a way to the checkout.

```text
Quick add on each card. If the product still needs a choice, link to it with "Choose size" instead. After adding: update the cart count, confirm in text, offer Checkout, and stay on the page.
```

### W2. Star ratings

**Do:** the average with the number of reviews. **Don’t:** five grey stars when there are no reviews. **Why:** shoppers trust what others like.

5.0 from two people isn’t 4.8 from 1,240, so always show how many. With no reviews, show nothing. Real reviews only: see [Honest prices and reviews](#honest-prices-and-reviews).

```text
Star rating with the average and the number of reviews. Nothing when there are no reviews.
```

### W3. Sale and bestseller badges

**Do:** one true badge per product. **Don’t:** a badge on everything. **Why:** a reason to stop and look.

Badges stop working when everything has one. Base “Bestseller” on sales figures, not on what you want to sell.

```text
At most one badge per card: sale first, then bestseller.
```

### W4. Colour swatches

**Do:** every colour on the card, with its name. **Don’t:** dots without names. **Why:** people see their options without opening the product.

Choosing a colour changes the picture and the price too. Show about five, then “+3”. A colour that is sold out stays visible but is marked.

```text
Colour swatches as radio buttons with colour names. Choosing one changes the picture, price and link.
```

### W5. Second image

**Do:** the product in use, on hover or swipe. **Don’t:** important facts only in that picture. **Why:** people see it in action without leaving the page.

Hover with a mouse, swipe on a phone. Fade it in over 200 ms. Load it late, so the page stays quick. In one of the videos the Quick add button also slides up on hover; here it is always there, because phones have no hover.

```text
A second picture on hover with a mouse and by swiping on touch, loaded lazily.
```

### W6. Sticky filter and sort

**Do:** one slim row that stays at the top. **Don’t:** a bar that eats half the phone screen. **Why:** no scrolling back up.

It shares one bar with [Filter chips that stay](#w10-filter-chips-that-stay). If the header sticks too, put the bar just below it: set its `top` to the header’s compact height, 56 px in [Sticky header shrink](../navigation/README.md#n2-sticky-header-shrink). On a phone, let only this bar stick.

```text
A slim bar with Filter and Sort that sticks to the top while scrolling.
```

### W7. Best sellers first

**Do:** sort by recent sales, and say so. **Don’t:** an order nobody can explain. **Why:** the proven picks come first.

This feeds itself: what is on top sells more. Count sales over the last few weeks, not all time, and put new products in their own row or give them a badge.

```text
Sort by best selling by default, based on recent sales, and show that in the sort control.
```

### W8. Product count and Clear all

**Do:** how many match, and one tap to start over. **Don’t:** making people switch off filters one by one. **Why:** they know how much is left.

Show the count before any filter is on, too. If nothing matches, say what to do: [Empty states teach](../status/README.md#s2-empty-states-teach).

```text
A product count that updates with the filters, and one Clear all button.
```

### W9. Obvious sale price

**Do:** new price first and biggest, old one crossed out. **Don’t:** two prices that look the same. **Why:** the deal is clear at a glance.

Write out the saving as well. The old price has to be honest: see [Honest prices and reviews](#honest-prices-and-reviews).

```text
Sale price first and largest, the earlier price crossed out next to it, then the saving. The earlier price is the lowest of the last 30 days.
```

### W10. Filter chips that stay

**Do:** active filters in view, each removable with one tap. **Don’t:** hiding them inside the filter panel. **Why:** people see why they get these results.

Keep filters and sorting in the page address. Then Back, reload and sharing a link all keep them.

```text
Active filters as chips in the same sticky bar, each removable with one tap.
```

### W11. Quick view

**Do:** the card grows into a small window with the details. **Don’t:** hiding facts that only stand there. **Why:** people look closer without losing their place.

In the video the photo and its white card grow into a window in about 450 ms. The name, sizes and button then fade in from top to bottom. The page behind goes dim but stays put.

It also suits products that need a choice first: let “Choose size” open it. On phones the product page is one tap away, so the button only shows for a mouse or the keyboard. Keep the real product link, for search engines and for people who want everything.

```text
Add a Quick view button to each product card, shown on hover and on keyboard focus. The card grows into a native dialog in 350 ms with the View Transitions API: the photo and the panel move and resize, then the name, price, choices and Add to cart fade in 40 ms apart. Closing goes back into the card in 220 ms. Escape, the close button and a click outside all close it, and focus returns to the button. Without support or with reduced motion it opens at once. Keep the normal product link.
```

<details><summary>Code</summary>

```html
<button class="quick" type="button">Quick view</button>   <!-- on each card -->

<dialog class="fx quick-view" aria-labelledby="quick-name">      <!-- once on the page -->
  <div class="inside"><div class="photo"></div><div class="about"></div></div>
  <button class="shut" type="button" aria-label="Close">✕</button>
</dialog>
```

```css
.quick { min-height: 44px; padding: 0 18px; border: 0; border-radius: 99px; background: #fff; color: #0b0a10; font-weight: 600; box-shadow: 0 2px 10px #0003; }
@media (hover: hover) { .quick:not(:focus-visible) { opacity: 0; transition: opacity .15s; } .card:hover .quick { opacity: 1; } }
@media (hover: none) { .quick { display: none; } }

.quick-view { width: min(100% - 32px, 760px); max-height: calc(100dvh - 32px); padding: 0; border: 0; border-radius: 16px; background: #fff; color: inherit; }
.quick-view::backdrop { background: #0b0a1080; }
.quick-view .inside { display: grid; grid-template-columns: repeat(auto-fit, minmax(min(100%, 260px), 1fr)); gap: 20px; padding: 16px; }
.quick-view .about { display: grid; gap: 12px; align-content: center; justify-items: start; }
.quick-view .shut { position: absolute; top: 8px; right: 8px; width: 44px; height: 44px; border: 0; border-radius: 50%; background: #fffc; color: inherit; }
.quick-view[open] .about > * { animation: quick-in .3s var(--ease-out) backwards; animation-delay: calc(.1s + sibling-index() * 40ms); }
@keyframes quick-in { from { opacity: 0; translate: 0 8px; } }

/* The card and its photo grow into the window. Closing is quicker. */
::view-transition-group(quick-panel), ::view-transition-group(quick-photo) { animation-duration: .35s; animation-timing-function: var(--ease-out); }
:root:not(:has(.quick-view[open]))::view-transition-group(quick-panel), :root:not(:has(.quick-view[open]))::view-transition-group(quick-photo) { animation-duration: .22s; }
::view-transition-group(quick-panel) { overflow: clip; border-radius: 16px; background: #fff; }      /* solid all the way */
::view-transition-old(quick-panel), ::view-transition-new(quick-panel) { height: 100%; object-fit: cover; object-position: top left; }
```

```js
// fill(dialog) puts the product into the window. Both the card and the window need a picture.
function quickView(card, dialog, fill) {
  const name = (el, on) => { el.style.viewTransitionName = on ? 'quick-panel' : ''; el.querySelector('img').style.viewTransitionName = on ? 'quick-photo' : ''; };
  const grow = (from, to, change) => {
    if (calm.matches || !document.startViewTransition || !card.isConnected) return change();
    name(from, true);
    const t = document.startViewTransition(() => { name(from, false); change(); name(to, true); });
    t.ready.catch(() => {}); t.finished.finally(() => name(to, false));
  };
  const close = () => dialog.open && grow(dialog, card, () => dialog.close());
  dialog.oncancel = e => { e.preventDefault(); close(); };                                         // Escape
  dialog.onclick = e => { if (e.target === dialog || e.target.closest('.shut')) close(); };        // outside, or the cross
  grow(card, dialog, () => { fill(dialog); dialog.showModal(); });
}
```

</details>

### W12. Colour sweep

**Do:** the new colour wipes across the photo. **Don’t:** a blank box while the photo loads. **Why:** the eye sees exactly what changed.

In the video the new colour comes in from the right in about 400 ms, and the ring slides to the chosen dot. The code follows the dots: pick one to the left and it sweeps from the left. It waits until the new photo has loaded, so there is never a gap. Use it on the big photo in [Quick view](#w11-quick-view) or on the product page; in the grid a plain change is enough. For a ring that slides, see [Tab pill glide](../navigation/README.md#n3-tab-pill-glide).

```text
When someone picks another colour, load the new photo first, then wipe it in over the old one in 450 ms with clip-path. Sweep from the side of the chosen swatch. If they pick again before it has loaded, only the last choice counts. Update the alt text, colour name and price at the same time.
```

<details><summary>Code</summary>

```html
<div class="sweeps"><img src="lamp-sand.jpg" alt="Dune table lamp in sand"></div>
```

```css
.sweeps { display: grid; overflow: hidden; border-radius: 12px; }
.sweeps img { grid-area: 1 / 1; display: block; width: 100%; aspect-ratio: 1; object-fit: cover; }
```

```js
async function sweepTo(box, src, alt, { fromLeft = false, ms = 450 } = {}) {
  const next = box.next = new Image(); next.src = src; next.alt = alt;
  await next.decode().catch(() => {});
  if (box.next !== next) return;                       // they have picked another colour since
  const old = [...box.querySelectorAll('img')]; box.append(next);
  if (!calm.matches) await next.animate({ clipPath: [fromLeft ? 'inset(0 100% 0 0)' : 'inset(0 0 0 100%)', 'inset(0)'] },
    { duration: ms, easing: 'cubic-bezier(.4, 0, .2, 1)' }).finished;
  old.forEach(i => i.remove());
}
```

</details>

### W13. Hover zoom

**Do:** the photo enlarges where the pointer is. **Don’t:** a blurry blow-up of a small photo. **Why:** people can judge the fabric or the finish.

In the video the photo grows to about three times its size and follows the pointer. The photo must be about three times larger than it is shown, or it only gets blurry. Put the large one in `data-large`, and it loads the first time someone zooms.

Phones have no hover: there a tap zooms in and a finger moves around. With the keyboard, Enter zooms and the arrow keys move.

```text
Let people zoom into the product photo. With a mouse, hovering enlarges it to 3 times and the enlarged part follows the pointer. On touch, a tap zooms and a finger moves around. With the keyboard, Enter zooms and the arrow keys move. Load a photo with enough pixels on the first zoom. Nothing around the photo moves.
```

<details><summary>Code</summary>

```html
<button class="fx zooms" type="button" aria-pressed="false" aria-label="Zoom in on the picture">
  <img src="lamp.jpg" data-large="lamp-large.jpg" alt="Dune table lamp in sand">
</button>
```

```css
.zooms { display: grid; width: 100%; padding: 0; overflow: hidden; border: 0; border-radius: 12px; background: none; cursor: zoom-in; }
.zooms img { display: block; width: 100%; aspect-ratio: 1; object-fit: cover; transform-origin: var(--x, 50%) var(--y, 50%); transition: scale .3s var(--ease-out), transform-origin .15s ease-out; }
.zooms.is-zoomed { touch-action: pinch-zoom; }      /* a finger moves the picture, not the page */
.zooms.is-zoomed img { scale: 3; }
```

```js
function hoverZoom(box) {
  let x = 50, y = 50;
  const zoomed = () => box.classList.contains('is-zoomed'), keep = n => Math.min(100, Math.max(0, n));
  const aim = (a, b) => { x = keep(a); y = keep(b); box.style.setProperty('--x', x + '%'); box.style.setProperty('--y', y + '%'); };
  const at = e => { const b = box.getBoundingClientRect(); aim((e.clientX - b.left) / b.width * 100, (e.clientY - b.top) / b.height * 100); };
  const zoom = on => {
    box.classList.toggle('is-zoomed', on); box.setAttribute('aria-pressed', on);
    if (on) box.querySelectorAll('[data-large]').forEach(i => { i.src = i.dataset.large; delete i.dataset.large; });
  };
  box.addEventListener('pointerenter', e => { if (e.pointerType === 'mouse') { at(e); zoom(true); } });
  box.addEventListener('pointermove', e => { if (zoomed()) at(e); });
  box.addEventListener('pointerleave', e => { if (e.pointerType === 'mouse') zoom(false); });
  box.addEventListener('click', e => { if (e.pointerType === 'mouse') return; if (e.pointerType) at(e); else aim(50, 50); zoom(!zoomed()); });      // a tap, or Enter
  box.addEventListener('keydown', e => {
    const step = { ArrowLeft: [-15, 0], ArrowRight: [15, 0], ArrowUp: [0, -15], ArrowDown: [0, 15] }[e.key];
    if (step && zoomed()) { e.preventDefault(); aim(x + step[0], y + step[1]); }
  });
}
```

</details>

### W14. Wishlist heart

**Do:** a heart on the photo that pops when pressed. **Don’t:** asking people to sign in before it saves. **Why:** saving something feels good, and people come back to it.

In the video the heart turns red, swells, and sends out one ring and eight small dots in about half a second. A short “Saved to wishlist” follows. Removing it is quiet. If you ask people to sign in, do it later, when they open the list. For a bigger, slower heart see [Liquid heart](../buttons/README.md#b10-liquid-heart).

```text
Put a heart button on each product photo, at least 44 px, with aria-pressed and the product's name in its label. On save, fill it red at once, let it pop, and send out one ring and eight dots in 500 ms. Say "Saved to wishlist" in a status message. Removing has no animation. If saving fails, put the heart back and say so. Don't require sign-in to save.
```

<details><summary>Code</summary>

```html
<button class="fx wish" type="button" aria-pressed="false" aria-label="Save Dune table lamp to wishlist"><svg viewBox="0 0 24 24" width="20" aria-hidden="true"><path d="M12 20.5C5 15.5 2.5 12 2.5 8.5a4.8 4.8 0 0 1 9.5-1.4 4.8 4.8 0 0 1 9.5 1.4c0 3.5-2.5 7-9.5 12z"/></svg></button>
<p class="wish-note" role="status"></p>      <!-- once on the page -->
```

```css
.wish { position: relative; display: grid; place-items: center; width: 44px; height: 44px; padding: 0; border: 0; border-radius: 50%; background: radial-gradient(#fff 18px, #0000 19px); color: #e0352b; }
.wish path { fill: #0000; stroke: #0b0a10; stroke-width: 2; stroke-linejoin: round; }
.wish[aria-pressed="true"] path { fill: currentColor; stroke: currentColor; }
.wish.is-new svg { animation: wish-pop .5s var(--ease-pop); }
.wish.is-new::before { content: ""; position: absolute; inset: 4px; border: 2px solid; border-radius: 50%; opacity: 0; animation: wish-ring .5s var(--ease-out); }
.wish.is-new::after { content: ""; position: absolute; width: 4px; height: 4px; border-radius: 50%; opacity: 0; animation: wish-dots .5s var(--ease-out) .08s;
  box-shadow: 0 -28px, 20px -20px, 28px 0, 20px 20px, 0 28px, -20px 20px, -28px 0, -20px -20px; }
@keyframes wish-pop { 0% { scale: .4; } 55% { scale: 1.3; } }
@keyframes wish-ring { from { scale: .5; opacity: 1; } to { scale: 1.5; opacity: 0; } }
@keyframes wish-dots { from { scale: .4; opacity: 1; } 60% { opacity: 1; } to { scale: 1.1; opacity: 0; } }
.wish-note { position: fixed; inset: auto 0 24px; z-index: 10; width: fit-content; margin: auto; padding: 12px 20px; border-radius: 99px; background: #0b0a10; color: #fff; font-weight: 600; box-shadow: 0 0 0 2px #fff; pointer-events: none;
  opacity: 0; translate: 0 8px; transition: opacity .2s, translate .2s; }
.wish-note.is-on { opacity: 1; translate: 0; }
```

```js
// save(on) returns a promise. The heart changes at once and goes back if saving fails.
async function toggleWish(btn, note, save) {
  const on = btn.getAttribute('aria-pressed') !== 'true', turn = btn.turn = (btn.turn ?? 0) + 1;
  const set = v => { btn.setAttribute('aria-pressed', v); btn.classList.toggle('is-new', v && on); };
  const say = text => { note.textContent = text; note.classList.add('is-on'); clearTimeout(note.timer); note.timer = setTimeout(() => note.classList.remove('is-on'), 2500); };
  set(on);
  try { await save(on); if (btn.turn === turn) say(on ? 'Saved to wishlist' : 'Removed from wishlist'); }
  catch { if (btn.turn === turn) { set(!on); say('Couldn’t save that. Please try again.'); } }
}
```

</details>

### W15. Fly to cart

**Do:** the product travels to the cart in an arc. **Don’t:** flying to a cart that is out of view. **Why:** people see where it went.

In the video a small copy lifts off the photo, flies in an arc and lands in the cart about a second after the click, and then the count goes up. Here it takes 0.7 seconds and the shop doesn’t wait for it: the count changes as soon as the shop has answered, and the cart gives a small nudge when the picture lands.

It only runs when the cart is in view, so it needs a header that stays: [Sticky header shrink](../navigation/README.md#n2-sticky-header-shrink). Always confirm in words too. The flight itself is `flyArc()` from [Move in arcs](../basics/README.md#r10-move-in-arcs); copy that first.

```text
When a product is added, fly a small copy of its photo to the cart in an arc over 700 ms, shrinking to about 40 px, then nudge the cart icon. Send the request on the click; never wait for the picture. Skip the flight when the cart is out of view or with reduced motion. Confirm in text as well.
```

<details><summary>Code</summary>

```js
// Needs flyArc() from Move in arcs
function flyToCart(photo, cart) {
  const at = cart.getBoundingClientRect();
  if (calm.matches || at.bottom <= 0 || at.top >= innerHeight) return;           // the cart is out of view
  flyArc(photo, cart, { lift: 90, ms: 700, end: Math.min(1, 40 / photo.offsetWidth) });
  cart.animate({ scale: [1, 1.25, 1] }, { duration: 300, delay: 640, easing: 'ease-out' });
}
```

</details>

## Honest prices and reviews

This is not legal advice; check the rules where you sell.

- **In the EU,** a price cut must be shown against the lowest price you charged in the 30 days before it. You can’t raise the price first and then cross it out. The rule is in the Price Indication Directive, article 6a, and countries may add exceptions.
- **Also in the EU,** if you show reviews you must say whether and how you check that they come from real buyers. Fake reviews are banned.
- A countdown or “only 2 left” must be true too.

## More that suits a shop

| Where | What | Entry |
| --- | --- | --- |
| Product grid | Cards glide to their new place when people filter or sort. Already built into the demo | [Filter reflow](../lists/README.md#l3-filter-reflow) |
| Product grid | Names and prices show before the pictures | [Text before pictures](../status/README.md#s1-text-before-pictures) |
| Every page | The header shrinks on scroll and leaves room for products | [Sticky header shrink](../navigation/README.md#n2-sticky-header-shrink) |
| Every page | The cart count pops when something is added | [Badge pop](../status/README.md#s6-badge-pop) |
| Product page | Add to cart shows that it is working. Already built into the demo | [Button morph](../buttons/README.md#b11-button-morph) |
| Product page, phone | Sizes or sharing in a sheet from the bottom | [Bottom sheet spring](../menus/README.md#m6-bottom-sheet-spring) |
| Product page | Delivery and returns in sections that open | [Accordion glide](../navigation/README.md#n6-accordion-glide) |
| Product page | Tabs for details, sizes and reviews | [Underline sweep](../navigation/README.md#n4-underline-sweep) |
| Comparing products | Only the rows that differ | [Show only the differences](../lists/README.md#l1-show-only-the-differences) |
| Cart | Remove at once, with Undo | [Undo, don’t confirm](../status/README.md#s3-undo-dont-confirm) |
| Checkout | Optional fields marked, formats shown first | [Mark optional fields](../forms/README.md#f2-mark-optional-fields), [Show the format first](../forms/README.md#f3-show-the-format-first) |
| Account | Password rules up front, codes that paste properly | [Password rules up front](../forms/README.md#f5-password-rules-up-front), [One-time code](../forms/README.md#f10-one-time-code) |

## Prompt: upgrade a collection page

```text
Improve this shop's collection page. Keep the current look, components and colours, and use real data only. If a field is missing (review count, earlier price, sales figures), leave that part out and tell me; never make up values.
1. Quick add on each card. If the product still needs a choice, link to it with "Choose size" instead. After adding: update the cart count, confirm in text, offer Checkout, and stay on the page.
2. Star rating with the average and the number of reviews. Nothing when there are no reviews.
3. At most one badge per card: sale first, then bestseller.
4. Colour swatches as radio buttons with colour names. Choosing one changes the picture, price and link.
5. A second picture on hover with a mouse and by swiping on touch, loaded lazily.
6. A slim bar with Filter and Sort that sticks to the top while scrolling.
7. Sort by best selling by default, based on recent sales, and show that in the sort control.
8. A product count that updates with the filters, and one Clear all button.
9. Sale price first and largest, the earlier price crossed out next to it, then the saving. The earlier price is the lowest of the last 30 days.
10. Active filters as chips in the same sticky bar, each removable with one tap.
When the grid is filtered or sorted, let the cards that stay glide to their new places in 350 ms.
Keep filters and sorting in the URL. Everything works by keyboard, and count changes are announced to screen readers. All text goes in the translation files.
```

## The code for W1 to W10

Plain HTML, CSS and JavaScript with no library. In a real shop the server should render the first page of products, so it shows at once and search engines can read it; then use the script for changes.

<details><summary>Code: page</summary>

```html
<main class="shop">
  <h1>All lamps</h1>
  <div class="tools">
    <div class="bar">
      <button class="open-filters" type="button">Filter</button>
      <label>Sort: <select class="sort"></select></label>
    </div>
    <div class="chips" role="group" aria-label="Active filters"></div>
  </div>
  <p class="count" role="status"></p>
  <ul class="grid"></ul>
  <dialog class="sheet" aria-label="Filters"><form method="dialog"><div class="groups"></div><button class="show"></button></form></dialog>
  <div class="added"><span role="status"></span><a href="/checkout">Checkout →</a></div>
</main>
```

</details>

<details><summary>Code: styles</summary>

```css
.shop { --ink: #0b0a10; --muted: #5d5b66; --soft: #efedf3; --sale: #b3261e; max-width: 1200px; margin: auto; padding: 0 16px 96px; color: var(--ink); }
:where(.shop) :is(button, select) { font: inherit; cursor: pointer; }
.shop :focus-visible { outline: 3px solid #4c6fff; outline-offset: 2px; }
.vh { position: absolute; width: 1px; height: 1px; overflow: hidden; clip-path: inset(50%); }

/* 6, 8, 10. One sticky bar for filter, sort and chips */
.tools { position: sticky; top: 0; z-index: 5; margin: 0 -16px; padding: 8px 16px; background: #fffffff2; border-bottom: 1px solid #0001; }
.bar { display: flex; gap: 8px; justify-content: space-between; }
.bar > * { display: flex; align-items: center; min-height: 44px; padding: 0 14px; border: 1px solid #0003; border-radius: 99px; background: #fff; font-weight: 600; white-space: nowrap; }
.bar select { border: 0; background: none; font-weight: 600; min-height: 42px; }
.chips { display: flex; gap: 8px; overflow-x: auto; scrollbar-width: none; }
.chips:not(:empty) { padding: 8px 3px 3px; }
.chips button { flex: none; min-height: 36px; padding: 0 14px; border: 0; border-radius: 99px; background: var(--ink); color: #fff; font-size: 14px; font-weight: 600; }
.chips .clear { position: sticky; right: -3px; border-radius: 0; background: #fff; color: var(--ink); text-decoration: underline; }      /* always in reach, however many chips */
.count { margin: 12px 0; color: var(--muted); }
.shop [id], .shop a, .shop button, .shop input { scroll-margin-top: 130px; }      /* keyboard focus never hides under the bar */

/* The card */
.grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(min(100%, max(160px, 22%)), 1fr)); gap: 20px 12px; margin: 0; padding: 0; list-style: none; }
.card { position: relative; display: flex; flex-direction: column; gap: 6px; min-width: 0; background: #fff; }
.card h2 { margin: 0; font-size: 16px; }
.card h2 a { color: inherit; text-decoration: none; }
.card p { margin: 0; }
.over { position: absolute; inset: 0 0 auto; aspect-ratio: 1; pointer-events: none; }      /* buttons on the picture */
.over > * { pointer-events: auto; }
.over .quick { position: absolute; bottom: 10px; left: 50%; translate: -50%; white-space: nowrap; }
.over .wish { position: absolute; top: 4px; right: 4px; }

/* 5. Two pictures: swipe on touch, hover with a mouse */
.shots { display: flex; overflow-x: auto; scroll-snap-type: x mandatory; scrollbar-width: none; border-radius: 12px; background: var(--soft); aspect-ratio: 1; }
.shots img { flex: 0 0 100%; width: 100%; height: 100%; object-fit: cover; scroll-snap-align: start; }
@media (hover: hover) and (pointer: fine) {
  .shots { display: grid; overflow: hidden; }
  .shots img { grid-area: 1 / 1; }
  .shots img + img { opacity: 0; transition: opacity .2s; }
  .card:hover .shots img + img { opacity: 1; }
}

/* 3. One badge */
.badge { position: absolute; top: 8px; left: 8px; padding: 4px 8px; border-radius: 6px; background: var(--ink); color: #fff; font-size: 12px; font-weight: 700; pointer-events: none; }
.badge.sale { background: var(--sale); }

/* 2. Stars: the gold layer is as wide as the average */
.rating { font-size: 14px; color: var(--muted); }
.stars { position: relative; display: inline-block; color: #cfccd6; letter-spacing: 1px; }
.stars::before { content: "★★★★★"; }
.stars::after { content: "★★★★★"; position: absolute; inset: 0 auto 0 0; width: var(--fill); overflow: hidden; white-space: nowrap; color: #d98200; }

/* 4. Swatches are radio buttons */
.swatches { display: flex; gap: 2px; margin: 0 0 0 -8px; padding: 0; border: 0; }
.swatches input { appearance: none; width: 36px; height: 36px; margin: 0; border: 8px solid #0000; border-radius: 50%; background: var(--c) padding-box;
  outline: 1px solid #0004; outline-offset: -8px; cursor: pointer; }      /* 20 px dot, 36 px to hit */
.swatches input:checked { outline: 2px solid var(--ink); outline-offset: -5px; }
.swatches input:focus-visible { outline: 3px solid #4c6fff; outline-offset: -4px; }

/* 9. Sale price first */
.price { font-weight: 700; }
.price ins { color: var(--sale); font-size: 20px; text-decoration: none; }
.price del { color: var(--muted); font-weight: 400; }
.price small { display: block; color: var(--sale); font-size: 13px; }

/* 1. Quick add sits at the bottom of every card, so the buttons line up */
.add { display: grid; place-items: center; min-height: 44px; margin-top: auto; padding: 0 12px; border: 0; border-radius: 10px; background: var(--ink); color: #fff; font-weight: 600; text-decoration: none; }
a.add { background: var(--soft); color: var(--ink); }
.added { position: fixed; inset: auto 16px 16px; z-index: 9; display: flex; justify-content: space-between; gap: 16px; max-width: 420px; margin: auto; padding: 14px 18px; border-radius: 12px; background: var(--ink); color: #fff; box-shadow: 0 0 0 2px #fff, 0 8px 24px #0005;
  opacity: 0; visibility: hidden; translate: 0 12px; transition: opacity .14s, translate .14s, visibility 0s .14s; }
.added.is-on { opacity: 1; visibility: visible; translate: 0; transition: opacity .2s, translate .2s; }
.added a { color: inherit; font-weight: 700; white-space: nowrap; }

/* The filter sheet */
.sheet { width: min(100%, 360px); height: 100dvh; max-height: none; margin: 0; padding: 20px; border: 0; }
.sheet::backdrop { background: #0b0a1080; }
.sheet form { display: flex; flex-direction: column; min-height: 100%; }
.sheet fieldset { margin: 0 0 16px; padding: 0; border: 0; }
.sheet legend { font-weight: 700; }
.sheet label { display: flex; gap: 10px; align-items: center; min-height: 44px; }
.sheet input { width: 20px; height: 20px; accent-color: var(--ink); }
.sheet .show { position: sticky; bottom: 0; min-height: 48px; margin-top: auto; border: 0; border-radius: 10px; background: var(--ink); color: #fff; font-weight: 600; }
@media (prefers-reduced-motion: reduce) { .shop * { transition-duration: .01ms !important; } }
```

</details>

<details><summary>Code: script</summary>

Prices are whole cents. Products look like this: `{ id, name, url, price, was, rating, reviews, sold, added, bestseller, needs, colours: [{ name, hex, image, inUse, price }] }`. `was` is the lowest price of the last 30 days, `sold` is recent sales, and `needs` is what must be chosen first, such as `'size'`.

```js
// change() hides, adds, removes or reorders the cards. They are matched by data-id, so it may also redraw them.
function glide(grid, change) {
  const place = c => { const a = c.getBoundingClientRect(), g = grid.getBoundingClientRect(); return { x: a.left - g.left, y: a.top - g.top }; };
  const shown = () => [...grid.children].filter(c => c.offsetParent);
  const from = new Map(shown().map(c => [c.dataset.id, place(c)]));       // mid-move, this is where the card is now
  shown().forEach(c => c.gliding?.cancel());
  change();
  if (!from.size || matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  for (const c of shown()) {
    const a = from.get(c.dataset.id), b = place(c);
    c.gliding = c.animate(a ? { translate: [`${a.x - b.x}px ${a.y - b.y}px`, '0 0'] } : { opacity: [0, 1], scale: [.95, 1] },
      { duration: 350, easing: 'cubic-bezier(.22, 1, .36, 1)' });
  }
}

// filters: { glass: { group: 'Material', label: 'Glass', test: p => … } }   sorts: { best: { label, by: (a, b) => … } }, first one is the default
// add(product, colour) returns a promise. extras(product) may return more HTML for the card, such as W11 and W14 inside <div class="over">.
function collection(root, products, { filters, sorts, add, extras = () => '', locale = 'en', currency = 'USD' }) {
  const $ = s => root.querySelector(s), url = new URL(location.href);
  const esc = s => String(s).replace(/[&<>"']/g, c => `&#${c.charCodeAt(0)};`);
  const money = n => new Intl.NumberFormat(locale, { style: 'currency', currency }).format(n / 100);
  const on = new Set(url.searchParams.getAll('filter').filter(f => Object.hasOwn(filters, f)));
  const first = Object.keys(sorts)[0];
  let sort = Object.hasOwn(sorts, url.searchParams.get('sort') ?? '') ? url.searchParams.get('sort') : first, timer;

  const price = (p, c) => { const now = c.price ?? p.price;                                                   // 9
    if (!(p.was > now)) return money(now);
    return `<ins><span class="vh">Now </span>${money(now)}</ins> <del><span class="vh">Was </span>${money(p.was)}</del>
      <small>Save ${money(p.was - now)} (${Math.floor((1 - now / p.was) * 100)}%)</small>`; };
  const shots = c => `<img src="${esc(c.image)}" alt="" loading="lazy"><img src="${esc(c.inUse)}" alt="" loading="lazy">`;   // 5
  const card = p => { const c = p.colours[0], sale = p.was > (c.price ?? p.price);
    return `<li class="card" data-id="${esc(p.id)}">
      <a class="shots" href="${esc(p.url)}" tabindex="-1" aria-hidden="true">${shots(c)}</a>
      ${sale ? '<span class="badge sale">Sale</span>' : p.bestseller ? '<span class="badge">★ Bestseller</span>' : ''}
      ${extras(p)}
      <h2><a href="${esc(p.url)}">${esc(p.name)}</a></h2>
      ${p.reviews ? `<p class="rating"><span class="stars" style="--fill:${p.rating * 20}%" aria-hidden="true"></span>
        <span class="vh">Rated</span> ${p.rating.toLocaleString(locale, { minimumFractionDigits: 1 })} <span class="vh">out of 5, reviews:</span> (${p.reviews.toLocaleString(locale)})</p>` : ''}
      <p class="price">${price(p, c)}</p>
      ${p.colours.length > 1 ? `<fieldset class="swatches"><legend class="vh">Colour of ${esc(p.name)}</legend>${p.colours.map((x, i) =>
        `<input type="radio" name="c-${esc(p.id)}" value="${i}" aria-label="${esc(x.name)}" title="${esc(x.name)}" style="--c:${esc(x.hex)}" ${i ? '' : 'checked'}>`).join('')}</fieldset>` : ''}
      ${p.needs ? `<a class="add" href="${esc(p.url)}">Choose ${esc(p.needs)}<span class="vh"> for ${esc(p.name)}</span></a>`
        : `<button class="add" type="button">Quick add<span class="vh"> ${esc(p.name)}</span></button>`}</li>`; };

  // Inside a group any match will do (glass or metal); between groups all must match (glass and under $50).
  const found = () => { const groups = Object.values(Object.groupBy(on, f => filters[f].group));
    return products.filter(p => groups.every(g => g.some(f => filters[f].test(p)))).sort(sorts[sort].by); };

  function show() {
    const list = found(), n = list.length, many = `${n} ${n === 1 ? 'product' : 'products'}`;
    glide($('.grid'), () => { $('.grid').innerHTML = list.map(card).join(''); });      // cards that stay travel to their new place
    $('.count').textContent = on.size ? `${n} of ${products.length} products` : many;                          // 8
    if (!n) $('.count').textContent = 'No products match all of these. Remove a filter to see more.';
    $('.chips').innerHTML = [...on].map(f => `<button type="button" data-off="${esc(f)}"><span class="vh">Remove filter </span>${esc(filters[f].label)} ✕</button>`).join('')   // 10
      + (on.size ? '<button class="clear" type="button">Clear all</button>' : '');
    $('.show').textContent = `Show ${many}`;
    root.querySelectorAll('.groups input').forEach(i => { i.checked = on.has(i.value); });
    url.searchParams.delete('filter'); on.forEach(f => url.searchParams.append('filter', f));
    if (sort === first) url.searchParams.delete('sort'); else url.searchParams.set('sort', sort);
    try { history.replaceState(history.state, '', url); } catch { /* opened as a file */ }
  }

  $('.sort').innerHTML = Object.entries(sorts).map(([k, s]) => `<option value="${esc(k)}">${esc(s.label)}</option>`).join('');   // 7
  $('.sort').value = sort;
  $('.groups').innerHTML = Object.entries(Object.groupBy(Object.keys(filters), f => filters[f].group)).map(([g, ids]) =>
    `<fieldset><legend>${esc(g)}</legend>${ids.map(f => `<label><input type="checkbox" value="${esc(f)}">${esc(filters[f].label)}</label>`).join('')}</fieldset>`).join('');

  $('.sort').addEventListener('change', e => { sort = e.target.value; show(); });
  $('.open-filters').addEventListener('click', () => $('.sheet').showModal());
  $('.sheet').addEventListener('click', e => { if (e.target === e.currentTarget && (e.offsetX > e.target.clientWidth || e.offsetX < 0)) e.target.close(); });
  $('.groups').addEventListener('change', e => { on[e.target.checked ? 'add' : 'delete'](e.target.value); show(); });
  $('.chips').addEventListener('click', e => { const b = e.target.closest('button'); if (!b) return;
    if (b.dataset.off) on.delete(b.dataset.off); else on.clear();
    show(); ($('.chips button') ?? $('.open-filters')).focus(); });                                          // focus never gets lost
  $('.grid').addEventListener('change', e => { const li = e.target.closest('.card'), p = products.find(x => String(x.id) === li.dataset.id), c = p.colours[e.target.value];   // 4
    li.querySelector('.shots').innerHTML = shots(c); li.querySelector('.price').innerHTML = price(p, c);
    li.querySelectorAll('a').forEach(a => { a.href = p.url + (p.url.includes('?') ? '&' : '?') + 'colour=' + encodeURIComponent(c.name); }); });
  $('.grid').addEventListener('click', async e => { const b = e.target.closest('button.add'); if (!b || b.ariaBusy === 'true') return;       // 1
    const li = b.closest('.card'), p = products.find(x => String(x.id) === li.dataset.id), c = p.colours[li.querySelector('.swatches :checked')?.value ?? 0];
    const say = $('.added span'), box = $('.added'); let text = `${p.name}, ${c.name}: added to cart`;
    b.ariaBusy = 'true'; try { await add(p, c); } catch { text = `Couldn’t add ${p.name}. Please try again.`; } b.ariaBusy = 'false';
    say.textContent = text; box.classList.add('is-on'); clearTimeout(timer); timer = setTimeout(() => box.classList.remove('is-on'), 6000); });
  show();
}
```

</details>

## Check before you ship

- [ ] Add a product from the grid: the count goes up, a message confirms it, and you are still in the same place
- [ ] On a phone, scroll far down: filter, sort and chips are still there, and the bar isn’t taller than two rows
- [ ] Filter, open a product and go back: the filters are still on
- [ ] Every crossed-out price is the lowest of the last 30 days
- [ ] Products without reviews show no stars
- [ ] Pick a colour using only the keyboard
- [ ] Filter down to nothing: the page says what to do
- [ ] The first products show quickly on a slow phone connection
- [ ] Open and close the quick view with the keyboard: focus comes back to where you were
- [ ] Zoom in: the photo gets sharper, not blurrier
- [ ] Save something to the wishlist with the network off: the heart goes back and says why

---

[Basics](../basics/README.md) · [Buttons and actions](../buttons/README.md) · [Forms and settings](../forms/README.md) · [Navigation](../navigation/README.md) · [Menus and dialogs](../menus/README.md) · [Lists, cards and tables](../lists/README.md) · [Status and feedback](../status/README.md) · [Promo pages](../promo/README.md) · **Webshop**
