# Webshop collection page playbook

A collection page is the grid of products in a shop: a category, a sale or a search result. These ten upgrades help shoppers choose faster and with fewer page loads. They matter most in busy periods such as Black Friday, but they work all year.

[demo.html](demo.html) is one small shop page with all ten working together (download it and open it in a browser, and try it at phone width). For forms and general usability, see the [UX basics playbook](../ux-basics/README.md).

## The ten upgrades

| # | Upgrade | What shoppers get | Get it right | Effort |
| --- | --- | --- | --- | --- |
| 1 | Quick add | Into the cart straight from the grid | Needs a size first? Say “Choose size” instead | Medium |
| 2 | Star ratings | Proof that others like it | Real reviews only, always with the number of reviews | Small |
| 3 | Sale and bestseller badges | A reason to stop at a product | One badge per product, and it must be true | Small |
| 4 | Colour swatches | Every colour without opening the product | Name each colour; change the picture and the price too | Medium |
| 5 | Second image | The product in use | Hover with a mouse, swipe on a phone | Small |
| 6 | Sticky filter and sort | No scrolling back up | One slim row, so the products keep the screen | Small |
| 7 | Best sellers first | The proven picks at the top | Say that this is the order, and give new products a way in | Small |
| 8 | Product count and Clear all | They know how much is left, and can start over in one tap | Show the count before the filters are applied, too | Small |
| 9 | Obvious sale price | The deal at a glance | New price first and biggest, old price crossed out | Small |
| 10 | Filter chips that stay | What they’re looking at, and one tap to undo it | Same sticky bar as 6 | Small |

### Where to start

1. **2, 3, 7 and 9** mostly need data you already have. Begin here.
2. **6, 8 and 10** are one piece of work: a single sticky bar.
3. **1, 4 and 5** touch the cart, the product data and the photos, so plan more time.

## Limits worth keeping

- **Quick add (1)** is for products with nothing left to choose, or where the swatch already made the choice. Never guess a size. Keep people on the page, say that it worked, and show a way to the checkout.
- **Ratings (2)** without the number of reviews say little: 5.0 from two people isn’t 4.8 from 1,240. With no reviews, show nothing, not five grey stars.
- **Badges (3)** stop working when everything has one. Base “Bestseller” on sales figures, not on what you want to sell.
- **Swatches (4)** show about five, then “+3”. A colour that is sold out stays visible but is marked.
- **Second image (5)** must never be the only place for important information. Load it late, so the page stays quick.
- **Best sellers first (7)** feeds itself: what is on top sells more. Count sales over the last few weeks, not all time, and put new products in their own row or give them a badge.
- **Filters (6, 8, 10)** belong in the page address. Then Back, reload and sharing a link all keep them.

### Honest prices and reviews

This is not legal advice; check the rules where you sell.

- **In the EU,** a price cut must be shown against the lowest price you charged in the 30 days before it. You can’t raise the price first and then cross it out. The rule is in the Price Indication Directive, article 6a, and countries may add exceptions.
- **Also in the EU,** if you show reviews you must say whether and how you check that they come from real buyers. Fake reviews are banned.
- A countdown or “only 2 left” must be true too.

## More that suits a shop

The other playbooks have the rest, with code. The first one is already built into the demo here.

| Where | What | Details |
| --- | --- | --- |
| Product grid | Cards glide to their new place when people filter or sort | [Filter reflow](../ui-transitions/README.md#21-filter-reflow) |
| Product grid | Names and prices show before the pictures | [Text before pictures](../ux-basics/README.md#14-text-before-pictures) |
| Every page | The header shrinks on scroll and leaves room for products | [Sticky header shrink](../ui-transitions/README.md#25-sticky-header-shrink) |
| Every page | The cart count pops when something is added | [Badge pop](../ui-transitions/README.md#27-badge-pop) |
| Product page, phone | Sizes or sharing in a sheet from the bottom | [Bottom sheet spring](../ui-transitions/README.md#23-bottom-sheet-spring) |
| Product page | Delivery and returns in sections that open | [Accordion glide](../ui-transitions/README.md#26-accordion-glide) |
| Product page | Tabs for details, sizes and reviews | [Underline sweep](../ui-transitions/README.md#30-underline-sweep) |
| Comparing products | Only the rows that differ | [Show only the differences](../ux-basics/README.md#16-show-only-the-differences) |
| Cart | Remove at once, with Undo | [Undo, don’t confirm](../ux-basics/README.md#15-undo-dont-confirm) |
| Checkout | Optional fields marked, formats shown first | [Mark optional fields](../ux-basics/README.md#18-mark-optional-fields), [Show the format first](../ux-basics/README.md#20-show-the-format-first) |
| Account | Password rules up front, codes that paste properly | [Password rules](../ux-basics/README.md#17-password-rules-up-front), [One-time code](../ui-transitions/README.md#29-one-time-code-hop) |

If the header and the filter bar both stick, put the filter bar just below the header: set its `top` to the header’s compact height, 56 px. On a phone, let only the filter bar stick.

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

## Code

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
// add(product, colour) returns a promise.
function collection(root, products, { filters, sorts, add, locale = 'en', currency = 'USD' }) {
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

## Brief to paste into a new shop project

```text
Collection page rules for this shop
- Cards show: picture, name, rating with number of reviews, price, colours, quick add.
- Quick add only when nothing is left to choose. Otherwise the button says what to choose.
- At most one badge per card, and it is always true: sale first, then bestseller.
- A second picture on hover or swipe shows the product in use.
- Filter, sort and active filter chips share one slim bar that sticks to the top.
- Default order is best selling, based on recent sales, and the page says so.
- Always show the product count. One tap clears all filters, one tap removes one.
- Sale price first and largest, earlier price crossed out, saving in words.
  The earlier price is the lowest of the last 30 days.
- Filters and sorting live in the URL.
- Never invent ratings, review counts, stock levels or earlier prices.
```

## Check before you ship

- [ ] Add a product from the grid: the count goes up, a message confirms it, and you are still in the same place
- [ ] On a phone, scroll far down: filter, sort and chips are still there, and the bar isn’t taller than two rows
- [ ] Filter, open a product and go back: the filters are still on
- [ ] Every crossed-out price is the lowest of the last 30 days
- [ ] Products without reviews show no stars
- [ ] Pick a colour using only the keyboard
- [ ] Filter down to nothing: the page says what to do
- [ ] The first products show quickly on a slow phone connection

## Source and limits

The ten upgrades come from “10 collection page upgrades (to make shopping easier)” (65 seconds), about Black Friday for online shops. The video doesn’t name its author.

- **From the video:** the ten upgrades, the reasons shoppers like them and how each one looks. It shows no code and gives no figures for how much they help, so measure the effect in your own shop.
- **Added here:** the gliding cards (from another video, see the transitions playbook), the order to do them in, the limits, the price and review rules, the prompt and the code.
- **Tested:** in desktop Chromium with mouse, touch emulation and keyboard, and at phone width. Safari, Firefox, real phones and screen readers are untested. The script needs a browser from 2024 or later (`Object.groupBy`).
- **Text in the code** is sample English. Move it to your translation files.
