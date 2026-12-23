# Navigation

Finding the way: headers, tabs, search, sections that open, and getting back.

**[Try them in demo.html](demo.html)** (download it and open it in a browser). [Whole catalogue](../README.md)

## In this section

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| N1 | [Keep the scroll position](#n1-keep-the-scroll-position) | Back returns to the same row | Back jumps to the top | Rule |
| N2 | [Sticky header shrink](#n2-sticky-header-shrink) | A shop or article has a tall header, and people need the cart or menu while they scroll | The header is already slim | Everyday |
| N3 | [Tab pill glide](#n3-tab-pill-glide) | Two to five options share one row | Tabs wrap or scroll | Everyday |
| N4 | [Underline sweep](#n4-underline-sweep) | Text tabs above a page or product: details, sizes, reviews | Two to five short options in a box: use [Tab pill glide](#n3-tab-pill-glide) | Everyday |
| N5 | [Search expand](#n5-search-expand) | Space is tight and search is secondary | Search is the main way in: show the field | Everyday |
| N6 | [Accordion glide](#n6-accordion-glide) | Questions and answers, delivery terms, product details | Most people need most of the text: just show it | Everyday |
| N7 | [Dark mode wipe](#n7-dark-mode-wipe) | People switch theme with a visible control | The theme only follows the system setting | Accent |

The code uses the colours and curves from the [shared setup](../basics/README.md#shared-setup). Copy that once per project.

## The rules

### N1. Keep the scroll position

**Do:** back returns to the same row. **Don’t:** back jumps to the top. **Why:** nobody has to find their place again.

Browsers already do this on ordinary pages, so first make sure nothing breaks it: use real links, and don’t scroll to the top by script. You only need code when the list is filled in by JavaScript after the page has loaded.

The snippet in the video is shorter, but it shares one position between all pages and also uses it on fresh visits. A new page could then open halfway down.

```text
Going back returns people to where they were in the list.
```

<details><summary>Code</summary>

```js
// Call restoreScroll(promise) with the promise that resolves when the list is on the page.
const spot = 'scroll:' + location.pathname + location.search;     // one position per page
addEventListener('pagehide', () => sessionStorage.setItem(spot, scrollY));
async function restoreScroll(ready) {
  await ready;
  if (performance.getEntriesByType('navigation')[0]?.type === 'back_forward') scrollTo(0, sessionStorage.getItem(spot) ?? 0);
}
```

</details>

## Motion

### N2. Sticky header shrink

**Everyday.** Use it when: a shop or article has a tall header, and people need the cart or menu while they scroll. Skip it when: the header is already slim.

The header gives its space back as people scroll. It follows the scroll itself, not a clock, so it never runs behind.

The video animates `height` and `font-size`, which makes the browser lay out the page again on every frame. Here the header slides 40 px up behind the edge and only its contents move and scale.

```text
Make the header stick to the top and shrink from 96 to 56 px over the first 40 px of scrolling. Tie it to the scroll position with animation-timeline: scroll(), not to a scroll listener. Change only transforms, so the page below doesn't shift. Without support for scroll timelines, show the compact version once the header sticks.
```

<details><summary>Code</summary>

```html
<header class="fx shrink"><a class="logo" href="/">Lumen</a><nav><a href="/shop">Shop</a> <a href="/cart">Cart (2)</a></nav></header>
```

```css
.shrink { position: sticky; top: -40px; z-index: 5; display: flex; justify-content: space-between; align-items: center; height: 96px; margin: 0; padding: 40px 16px 0;
  background: #fff; color: var(--ink); border-bottom: 1px solid #0002; }      /* 96 px tall, 56 of them stay on screen */
.shrink a { color: inherit; text-decoration: none; }
.shrink nav a { margin-left: 16px; }
.shrink .logo { font-size: 20px; font-weight: 700; transform-origin: 0 50%; }
@media (prefers-reduced-motion: no-preference) {
  @supports (animation-timeline: scroll()) {
    .shrink > * { animation: header-row linear both; animation-timeline: scroll(); animation-range: 0 40px; }
    .shrink .logo { animation-name: header-logo; }
  }
}
@keyframes header-row { from { translate: 0 -20px; } }
@keyframes header-logo { from { translate: 0 -20px; scale: 1.5; } }
html { scroll-padding-top: 72px; }      /* links to a heading, and keyboard focus, stop below the header */
```

</details>

### N3. Tab pill glide

**Everyday.** Use it when: two to five options share one row. Skip it when: tabs wrap or scroll.

One white pill travels between tabs. Its front edge moves first and its back edge catches up, so it stretches across the gap. In the video it arrives in about 300 ms, overshoots a little and is still by about 800 ms.

If your pill only slides, use `--ease-edge`. If people switch tabs all day long, make it instant: [Used most, animates least](../basics/README.md#r7-used-most-animates-least).

```text
Use one shared pill behind the selected tab, not a background per tab. When the selection changes, the edge facing the new tab moves first and the opposite edge follows about 100 ms later with a slight overshoot. It must work in both directions. Build it on native radio buttons so arrow keys work.
```

<details><summary>Code</summary>

```html
<fieldset class="fx tabs"><legend>Range</legend>
  <label><input type="radio" name="range" value="day" checked>Day</label>
  <label><input type="radio" name="range" value="week">Week</label>
  <label><input type="radio" name="range" value="month">Month</label>
  <label><input type="radio" name="range" value="year">Year</label>
</fieldset>
```

```css
.tabs { position: relative; display: inline-flex; margin: 0; padding: 4px; border: 0; border-radius: 99px; background: var(--muted); }
.tabs legend, .tabs input { position: absolute; opacity: 0; pointer-events: none; }
.tabs label { position: relative; padding: 8px 14px; font-weight: 600; color: #77757e; cursor: pointer; transition: color .15s; }
.tabs label:has(:checked) { color: var(--ink); }
.tabs label:has(:focus-visible) { outline: 2px solid; border-radius: 99px; }
.tabs::before { content: ""; position: absolute; top: 4px; bottom: 4px; left: var(--l, 4px); right: var(--r, 75%);
  border-radius: 99px; background: #fff; box-shadow: 0 1px 4px #0002; }
.tabs[data-dir="right"]::before { transition: right .28s var(--ease-out), left .34s var(--ease-pop) .1s; }
.tabs[data-dir="left"]::before  { transition: left .28s var(--ease-out), right .34s var(--ease-pop) .1s; }
```

```js
function pillTabs(root) {
  let last = 0;
  const move = animate => {
    const tab = root.querySelector('input:checked').parentElement;
    if (animate) root.dataset.dir = tab.offsetLeft > last ? 'right' : 'left'; else delete root.dataset.dir;
    last = tab.offsetLeft;
    root.style.setProperty('--l', last + 'px');
    root.style.setProperty('--r', root.clientWidth - last - tab.offsetWidth + 'px');
  };
  root.addEventListener('change', () => move(true));
  new ResizeObserver(() => move(false)).observe(root);
}
```

</details>

### N4. Underline sweep

**Everyday.** Use it when: text tabs above a page or product: details, sizes, reviews. Skip it when: two to five short options in a box: use [Tab pill glide](#n3-tab-pill-glide).

The line slides to the new tab. Its front edge leads by 60 ms, so it stretches on the way. In the video this takes 450 ms.

This is [Tab pill glide](#n3-tab-pill-glide) with other clothes on: the same HTML and the same `pillTabs()`. Add the class `line` and these styles.

```text
Use one shared underline below the tabs. When the choice changes it slides to the new tab in 350 ms: the edge facing the new tab moves first and the other follows 60 ms later, with no bounce. It works in both directions. The selected tab is also bolder or darker, so it doesn't depend on the line alone.
```

<details><summary>Code</summary>

```html
<fieldset class="fx tabs line"><legend>Product information</legend>
  <label><input type="radio" name="info" checked>Details</label>
  <label><input type="radio" name="info">Sizes</label>
  <label><input type="radio" name="info">Reviews</label>
  <label><input type="radio" name="info">Delivery</label>
</fieldset>
```

```css
.tabs.line { padding: 0; border-bottom: 1px solid #0002; border-radius: 0; background: none; }
.tabs.line label { padding: 10px; }
.tabs.line::before { top: auto; bottom: -2px; height: 3px; border-radius: 3px; background: #d4451a; box-shadow: none; }
.tabs.line[data-dir="right"]::before { transition: right .35s var(--ease-out), left .35s var(--ease-out) .06s; }
.tabs.line[data-dir="left"]::before  { transition: left .35s var(--ease-out), right .35s var(--ease-out) .06s; }
```

</details>

### N5. Search expand

**Everyday.** Use it when: space is tight and search is secondary. Skip it when: search is the main way in: show the field.

The icon unrolls into the field and slides aside. In the video the circle widens from its centre in about 400 ms. The placeholder fades in once there is room, and the text cursor is ready straight away.

```text
Collapse search to a round icon button. On click, widen the same shape into the full field over 400 ms while the icon slides to the left end; fade the placeholder in after 140 ms. Focus the input immediately so typing is never lost. Escape clears and collapses it; losing focus collapses it only when empty.
```

<details><summary>Code</summary>

```html
<form class="fx search" role="search">
  <button type="button" aria-label="Search" aria-expanded="false">
    <svg viewBox="0 0 20 20" width="20" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="9" cy="9" r="5"/><path d="m13 13 4 4"/></svg>
  </button>
  <input type="search" name="q" aria-label="Search products" placeholder="Search products">
</form>
```

```css
.search { display: flex; align-items: center; overflow: hidden; width: 44px; height: 44px; margin-inline: auto;
  border-radius: 99px; background: #edebf0; transition: width .4s var(--ease-out); }
.search button { flex: none; display: grid; place-items: center; width: 44px; height: 44px; border: 0; background: none; color: inherit; }
.search input { flex: 1; min-width: 0; border: 0; outline: 0; padding: 0 16px 0 4px; background: none; font: inherit;
  opacity: 0; visibility: hidden; transition: opacity .1s; }
.search.is-open { width: 260px; }
.search.is-open input { opacity: 1; visibility: visible; transition: opacity .2s .14s; }
.search:focus-within { outline: 2px solid #0003; }
```

```js
function expandSearch(form) {
  const [btn, input] = [form.querySelector('button'), form.querySelector('input')];
  const set = open => { form.classList.toggle('is-open', open); btn.setAttribute('aria-expanded', open); };
  btn.addEventListener('click', () => {
    if (form.classList.contains('is-open') && input.value) return form.requestSubmit();
    set(true); input.focus();
  });
  form.addEventListener('focusout', e => { if (!input.value && !form.contains(e.relatedTarget)) set(false); });
  input.addEventListener('keydown', e => { if (e.key === 'Escape') { input.value = ''; btn.focus(); set(false); } });
}
```

</details>

### N6. Accordion glide

**Everyday.** Use it when: questions and answers, delivery terms, product details. Skip it when: most people need most of the text: just show it.

The answer opens and everything below slides down with it. The video takes 450 ms; 300 is enough for something people open several times.

With native `details`, the browser’s own page search can find and open closed answers. Browsers without `interpolate-size` open it at once.

```text
Build the accordion on native details and summary. Animate the height of the content from 0 to auto in 300 ms with interpolate-size: allow-keywords, so everything below slides along. Turn the arrow at the same time. Let several stay open: closing one automatically moves the text people are reading.
```

<details><summary>Code</summary>

```html
<div class="fx accordion">
  <details><summary>How long does delivery take?</summary><p>Two to four working days. You get a link to follow the parcel.</p></details>
  <details><summary>Can I return an order?</summary><p>Yes, within 30 days. The label is in the box.</p></details>
  <details><summary>Do you ship abroad?</summary><p>Yes, to all of Europe.</p></details>
</div>
```

```css
.accordion { width: 100%; interpolate-size: allow-keywords; }
.accordion details { border-bottom: 1px solid #0002; }
.accordion summary { display: flex; justify-content: space-between; align-items: center; min-height: 48px; font-weight: 600; cursor: pointer; list-style: none; }
.accordion summary::-webkit-details-marker { display: none; }
.accordion summary::after { content: ""; flex: none; width: 8px; height: 8px; margin: 0 6px; border: solid; border-width: 0 2px 2px 0; rotate: 45deg; transition: rotate .3s var(--ease-edge); }
.accordion [open] summary::after { rotate: 225deg; }
.accordion p { margin: 0; padding-bottom: 14px; }
@media (prefers-reduced-motion: no-preference) {
  .accordion details::details-content { height: 0; overflow: clip; transition: height .3s var(--ease-edge), content-visibility .3s allow-discrete; }
  .accordion [open]::details-content { height: auto; }
}
```

</details>

### N7. Dark mode wipe

**Accent.** Use it when: people switch theme with a visible control. Skip it when: the theme only follows the system setting.

The new theme spreads out from the switch like ink. In the video a black blot with rounded lobes grows from the switch and covers the page in about 900 ms, with droplets landing ahead of it. Text changes colour exactly where the edge passes. The code draws the blot without the separate droplets.

The page can't be clicked while the ink spreads, so keep it under a second.

```text
When the theme changes, reveal the new theme from the switch outward like spreading ink, over about 850 ms. Use the View Transitions API: clip the new page snapshot with a blot shape that starts at the switch and has rounded, uneven lobes. Don't fade colours one by one. Where the API is missing or reduced motion is on, switch at once. Remember the choice, and set it before first paint on the next visit.
```

<details><summary>Code</summary>

```html
<input class="fx switch" id="theme" type="checkbox" role="switch" aria-label="Dark mode">
```

```css
/* Theme colours live in variables on :root and :root[data-theme="dark"]. The switch is styled in Toggle squash. */
::view-transition-old(root), ::view-transition-new(root) { animation: none; mix-blend-mode: normal; }
```

```js
function inkWipe(origin, applyTheme, ms = 850) {
  if (calm.matches || !document.startViewTransition) return applyTheme();
  const b = origin.getBoundingClientRect(), x = b.left + b.width / 2, y = b.top + b.height / 2;
  const far = Math.hypot(Math.max(x, innerWidth - x), Math.max(y, innerHeight - y));
  const seed = Math.random() * 6;
  const blot = (r, rough) => 'polygon(' + Array.from({ length: 240 }, (_, i) => {
    const a = i / 240 * Math.PI * 2;                                  // same point count in every frame
    const edge = r + rough * (Math.abs(Math.sin(a * 5.5 + seed)) + Math.abs(Math.sin(a * 9 - seed)) * .7);      // round lobes, like ink
    return `${x + Math.cos(a) * edge}px ${y + Math.sin(a) * edge}px`;
  }).join() + ')';
  document.startViewTransition(applyTheme).ready.then(() => document.documentElement.animate(
    { clipPath: [blot(0, 0), blot(far * .3, 34), blot(far, 60)] },
    { duration: ms, easing: 'cubic-bezier(.4, 0, .6, 1)', pseudoElement: '::view-transition-new(root)' })).catch(() => {});
}
```

</details>

## Check before you ship

- [ ] Scroll down a list, open an item and go back: same place?
- [ ] Switch tabs with the arrow keys
- [ ] Jump to a heading: it isn’t hidden behind the sticky header
- [ ] Search for a word inside a closed section with the browser’s own search

---

[Basics](../basics/README.md) · [Buttons and actions](../buttons/README.md) · [Forms and settings](../forms/README.md) · **Navigation** · [Menus and dialogs](../menus/README.md) · [Lists, cards and tables](../lists/README.md) · [Status and feedback](../status/README.md) · [Promo pages](../promo/README.md) · [Webshop](../webshop/README.md)
