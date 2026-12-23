# Lists, cards and tables

Rows, cards and tables: comparing, sorting, filtering, removing.

**[Try them in demo.html](demo.html)** (download it and open it in a browser). [Whole catalogue](../README.md)

## In this section

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| L1 | [Show only the differences](#l1-show-only-the-differences) | Hide the rows that are the same | A long table where most rows match | Rule |
| L2 | [Tables that work on phones](#l2-tables-that-work-on-phones) | First column stays, or rows become cards | Swiping until the labels are gone | Rule |
| L3 | [Filter reflow](#l3-filter-reflow) | People filter or sort a grid of cards | The grid is reloaded from the server and nearly everything changes | Everyday |
| L4 | [Stagger list rows](#l4-stagger-list-rows) | Rows arrive about 50 ms apart | All rows at once | Rule |
| L5 | [Expand the same element](#l5-expand-the-same-element) | The card itself grows into the detail | A new panel replaces it | Rule |
| L6 | [Drag lift](#l6-drag-lift) | People set their own order in a list | The order is automatic, or the list is very long | Everyday |
| L7 | [Swipe actions](#l7-swipe-actions) | Touch-first lists with one or two quick actions | Desktop tools: show the buttons | Everyday |
| L8 | [Delete collapse](#l8-delete-collapse) | One row leaves a list | Many rows leave at once: fade the list | Everyday |
| L9 | [Avatar fan-out](#l9-avatar-fan-out) | A small group of two to seven people | Bigger groups: show a count that opens a list | Everyday |
| L10 | [Rubber-band past the edge](#l10-rubber-band-past-the-edge) | Resistance, then it springs back | A dead stop | Rule |

The code uses the colours and curves from the [shared setup](../basics/README.md#shared-setup). Copy that once per project.

## The rules

### L1. Show only the differences

**Do:** hide the rows that are the same. **Don’t:** a long table where most rows match. **Why:** nobody has to compare row by row.

Mark the rows that differ, and offer a switch that hides the rest. Start with the whole table, so people know what was compared. Two to four products is enough.

```text
Comparison tables mark the rows that differ and can hide the rest.
```

<details><summary>Code</summary>

```html
<label class="only-diff"><input type="checkbox"> Show only differences</label>
<table class="compare">
  <thead><tr><td></td><th scope="col">Halo</th><th scope="col">Arc</th></tr></thead>
  <tbody>
    <tr><th scope="row">Material</th><td>Glass</td><td>Steel</td></tr>
    <tr><th scope="row">Bulb</th><td>E27</td><td>E27</td></tr>
    <tr><th scope="row">Cable</th><td>2 m</td><td>2 m</td></tr>
    <tr><th scope="row">Price</th><td>$129</td><td>$189</td></tr>
  </tbody>
</table>
```

```css
.compare { width: 100%; border-collapse: collapse; }
.compare th, .compare td { padding: 8px; border-bottom: 1px solid #0002; text-align: left; }
.compare tbody th { font-weight: 400; color: #5d5b66; }
.compare .differs td { background: #fdeee2; font-weight: 600; }
.only-diff:has(:checked) + .compare tbody tr:not(.differs) { display: none; }
```

```js
function markDifferences(table) {
  for (const row of table.tBodies[0].rows)
    row.classList.toggle('differs', new Set([...row.querySelectorAll('td')].map(c => c.textContent.trim())).size > 1);
}
```

</details>

### L2. Tables that work on phones

**Do:** first column stays, or rows become cards. **Don’t:** swiping until the labels are gone. **Why:** every value keeps its label.

Two ways, depending on what people do with the table:

- **Comparing** across columns: keep the table and let it scroll sideways, with the first column staying put.
- **Looking up one row**, such as an order or a plan: turn each row into a card where every value has its label.

The `role` attributes look unnecessary, but `display: block` can make a screen reader forget that it’s a table. They bring that back.

```text
On phones, tables keep their first column in view or turn into cards with a label for each value.
```

<details><summary>Code</summary>

```html
<div class="table-scroll" role="region" aria-label="Plans" tabindex="0"><table>
  <thead><tr><th scope="col">Plan</th><th scope="col">Price</th><th scope="col">Every</th><th scope="col">You save</th></tr></thead>
  <tbody><tr><th scope="row">Monthly</th><td>$54.99</td><td>4 weeks</td><td>10%</td></tr></tbody>
</table></div>

<table class="as-cards" role="table">
  <thead role="rowgroup"><tr role="row"><th scope="col">Plan</th><th scope="col">Price</th><th scope="col">Every</th></tr></thead>
  <tbody role="rowgroup"><tr role="row"><th scope="row" role="rowheader">Monthly</th><td role="cell" data-label="Price">$54.99</td><td role="cell" data-label="Every">4 weeks</td></tr></tbody>
</table>
```

```css
.table-scroll { overflow-x: auto; }
.table-scroll table { border-collapse: collapse; white-space: nowrap; }
.table-scroll th, .table-scroll td, .as-cards th, .as-cards td { padding: 10px 14px; border-bottom: 1px solid #0002; text-align: left; }
.table-scroll th:first-child { position: sticky; left: 0; background: #fff; box-shadow: 1px 0 #0002; }

@media (max-width: 600px) {
  .as-cards thead { position: absolute; clip-path: inset(50%); }
  .as-cards tr, .as-cards th, .as-cards td { display: block; }
  .as-cards tr { margin-bottom: 12px; padding: 8px 14px; border: 1px solid #0002; border-radius: 10px; }
  .as-cards th, .as-cards td { padding: 6px 0; border: 0; }
  .as-cards td { display: flex; justify-content: space-between; }
  .as-cards td::before { content: attr(data-label); color: #5d5b66; }
}
```

</details>

## Motion

### L3. Filter reflow

**Everyday.** Use it when: people filter or sort a grid of cards. Skip it when: the grid is reloaded from the server and nearly everything changes.

Every card that stays glides to its new place, so people see what was left out. In the video this takes 500 ms. Filters get pressed a lot, so the code here takes 350.

The video uses `document.startViewTransition()`. That is less code, but it freezes the page while it runs. This version can be interrupted and also works in browsers without View Transitions. It also runs in the [webshop demo](../webshop/README.md).

```text
When the grid is filtered or sorted, don't redraw it in one jump. Measure where each card is, make the change, then let every card that stays glide from its old place to its new one in 350 ms, easing out. New cards fade in from 95% size; removed cards simply go. A second click midway starts from where the cards are right then.
```

<details><summary>Code</summary>

```html
<div class="chips21"><button type="button" aria-pressed="true">All</button> <button type="button" aria-pressed="false">Lamps</button> <button type="button" aria-pressed="false">Chairs</button></div>
<ul class="fx reflow">
  <li data-id="1" data-kind="Lamps"><i style="background:#f0703a"></i>Halo<span>$129</span></li>
  <li data-id="2" data-kind="Chairs"><i style="background:#5b6ee0"></i>Bow<span>$240</span></li>
  <li data-id="3" data-kind="Lamps"><i style="background:#f0703a"></i>Arc<span>$189</span></li>
  <li data-id="4" data-kind="Chairs"><i style="background:#5b6ee0"></i>Knit<span>$310</span></li>
  <li data-id="5" data-kind="Chairs"><i style="background:#5b6ee0"></i>Loop<span>$180</span></li>
  <li data-id="6" data-kind="Lamps"><i style="background:#f0703a"></i>Dome<span>$99</span></li>
</ul>
```

```css
.reflow { display: grid; grid-template-columns: repeat(3, 1fr); gap: 8px; width: 100%; min-height: 172px; margin: 10px 0 0; padding: 0; align-content: start; list-style: none; font-size: 13px; }
.reflow li { padding: 6px; border-radius: 10px; background: #fff; box-shadow: 0 0 0 1px #0001, 0 4px 12px #0001; }
.reflow li[hidden] { display: none; }
.reflow i { display: block; height: 40px; margin-bottom: 4px; border-radius: 6px; }
.reflow span { float: right; }
.chips21 button { min-height: 36px; padding: 0 14px; border: 1px solid #0003; border-radius: 99px; background: #fff; color: var(--ink); }
.chips21 [aria-pressed="true"] { background: var(--ink); color: #fff; }
```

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
```

</details>

### L4. Stagger list rows

**Do:** rows arrive about 50 ms apart. **Don’t:** all rows at once. **Why:** the list feels alive, and the eye is led down it.

The list feels alive and the eye is led down it. Stop adding delay after about eight rows, so a long list never keeps people waiting. Stagger when a list first appears, not on every sort or filter.

```text
List rows enter about 50 ms apart, with no extra delay after the eighth row.
```

<details><summary>Code</summary>

```html
<ul class="fx cascade"><li>Order 1042</li><li>Order 1041</li><li>Order 1040</li></ul>
```

```css
/* Rows 50 ms apart; from the eighth on they arrive together, so a long list never keeps people waiting */
.cascade li { animation: row-in .3s var(--ease-out) backwards; animation-delay: calc(min(sibling-index() - 1, 7) * 50ms); }
@keyframes row-in { from { opacity: 0; translate: 0 10px; } }
```

</details>

### L5. Expand the same element

**Do:** the card itself grows into the detail. **Don’t:** a new panel replaces it. **Why:** the eye never loses it.

If your project already has the Motion library for React, use its `layoutId`. The code here does the same with the browser’s own View Transitions. Without them, the card switches at once.

```text
Things that open into a larger view grow from the same element; nothing is swapped for a new panel.
```

<details><summary>Code</summary>

```html
<article class="grows"><b>Project brief</b><p>Launch the spring range.</p><div class="more"><div class="pic"></div><p>Photos by Friday, copy by Monday.</p></div></article>
```

```css
/* The browser moves and resizes the same card; its contents keep their shape */
.grows .more { display: none; }
.grows.is-open .more { display: block; }
::view-transition-group(grows) { animation-duration: .3s; animation-timing-function: var(--ease-out); }
::view-transition-old(grows), ::view-transition-new(grows) { height: 100%; object-fit: cover; object-position: top left; }
```

```js
// change() switches the element between small and large.
function growSame(el, change) {
  if (calm.matches || !document.startViewTransition) return change();
  el.style.viewTransitionName = 'grows';
  document.startViewTransition(change).finished.finally(() => { el.style.viewTransitionName = ''; });
}
```

</details>

### L6. Drag lift

**Everyday.** Use it when: people set their own order in a list. Skip it when: the order is automatic, or the list is very long.

The card lifts, its shadow grows and the list parts around it. In the video the card rises in about 150 ms, slightly larger and tilted 2 to 3°. The neighbours slide out of the way before it is dropped.

Rows must be the same height. For mixed heights, scrolling lists or dragging between lists, use a drag-and-drop library and copy the look.

```text
Make this list reorderable by its handles. On grab, lift the row: scale 1.05, rotate 2 degrees, larger shadow, in 180 ms. It then follows the pointer with no lag. Neighbours slide aside in 250 ms as soon as the row passes their middle, so the gap shows where it will land. On drop it settles into the gap. Arrow keys on a focused handle move the row too. A cancelled drag puts everything back.
```

<details><summary>Code</summary>

```html
<ul class="fx lift">
  <li>Write the script<button class="grip" type="button" aria-label="Move Write the script">⠿</button></li>
  <li>Record the voice<button class="grip" type="button" aria-label="Move Record the voice">⠿</button></li>
  <li>Pick the thumbnail<button class="grip" type="button" aria-label="Move Pick the thumbnail">⠿</button></li>
</ul>
```

```css
.lift { display: grid; gap: 8px; width: 260px; margin: 0; padding: 0; list-style: none; }
.lift li { display: flex; justify-content: space-between; align-items: center; padding: 6px 6px 6px 14px; position: relative;
  border-radius: 10px; background: #fff; box-shadow: 0 0 0 1px #0001; translate: 0 var(--dy, 0px);
  transition: translate .25s var(--ease-out), scale .18s var(--ease-out), rotate .18s var(--ease-out), box-shadow .18s; }
.lift .is-lifted { z-index: 1; scale: 1.05; rotate: 2deg; box-shadow: 0 0 0 1px #0001, 0 14px 28px #0003;
  transition: scale .18s var(--ease-out), rotate .18s var(--ease-out), box-shadow .18s; }     /* no lag behind the pointer */
.lift.is-settled li { transition: none; }
.grip { width: 36px; height: 36px; border: 0; background: none; color: #8a8892; cursor: grab; touch-action: none; }
```

```js
// Rows must be the same height. onReorder(li, newIndex) saves the order.
function dragLift(list, onReorder = () => {}) {
  let d;
  const place = (li, i) => { const rest = [...list.children].filter(x => x !== li); list.insertBefore(li, rest[i] ?? null); onReorder(li, i); };
  list.addEventListener('pointerdown', e => {
    const grip = e.target.closest('.grip'); if (!grip || d || e.button) return;
    const all = [...list.children], li = grip.closest('li'), from = all.indexOf(li);
    d = { li, all, from, to: from, y: e.clientY, step: all.length > 1 ? all[1].offsetTop - all[0].offsetTop : 0 };
    grip.setPointerCapture(e.pointerId); li.classList.add('is-lifted');
  });
  list.addEventListener('pointermove', e => {
    if (!d || d.done) return;
    const dy = e.clientY - d.y, { from, step } = d;
    d.to = step ? Math.max(0, Math.min(d.all.length - 1, from + Math.round(dy / step))) : from;
    d.all.forEach((li, i) => li.style.setProperty('--dy', (li === d.li ? dy
      : i > from && i <= d.to ? -step : i < from && i >= d.to ? step : 0) + 'px'));      // the list parts around it
  });
  const drop = async e => {
    if (!d || d.done) return;
    d.done = true; if (e.type === 'pointercancel') { d.to = d.from; d.all.forEach(li => li.style.removeProperty('--dy')); }
    d.li.classList.remove('is-lifted'); d.li.style.setProperty('--dy', (d.to - d.from) * d.step + 'px');
    await Promise.allSettled(list.getAnimations({ subtree: true }).map(a => a.finished));
    list.classList.add('is-settled'); d.all.forEach(li => li.style.removeProperty('--dy'));
    if (d.to !== d.from) place(d.li, d.to);
    list.offsetWidth; list.classList.remove('is-settled'); d = null;
  };
  list.addEventListener('pointerup', drop); list.addEventListener('pointercancel', drop);
  list.addEventListener('keydown', e => {
    const by = { ArrowUp: -1, ArrowDown: 1 }[e.key], li = e.target.closest('.grip')?.closest('li'); if (!by || !li || d) return;
    e.preventDefault(); const i = [...list.children].indexOf(li) + by;
    if (i >= 0 && i < list.children.length) { place(li, i); e.target.focus(); }
  });
}
```

</details>

### L7. Swipe actions

**Everyday.** Use it when: touch-first lists with one or two quick actions. Skip it when: desktop tools: show the buttons.

The row slides and the actions stretch out behind it. In the video the buttons start as thin slivers and widen with the finger, and their labels fade in once they fit. Pulling further stretches them beyond their resting size; on release they spring back to it.

```text
Let this row be swiped left to reveal its actions. Tie the buttons' width directly to the drag, starting from nothing, and fade their labels in once there is room. Past the resting width, keep stretching them with resistance. On release, settle open or closed in 350 ms. Vertical scrolling must still work. Tabbing to the actions opens the row and Escape closes it. Offer the same actions somewhere visible too, because swiping is hard to discover.
```

<details><summary>Code</summary>

```html
<div class="fx swipe">
  <div class="front"><b>Invoice ready</b><br>Due at the end of the month</div>
  <div class="actions"><button type="button" style="background:#555bd8">Archive</button><button type="button" style="background:#d83a31">Delete</button></div>
</div>
```

```css
@property --open { syntax: "<length>"; inherits: true; initial-value: 0px; }
.swipe { position: relative; overflow: hidden; width: 280px; border-radius: 12px; touch-action: pan-y; transition: --open .35s var(--ease-out); }
.swipe.is-dragging { transition: none; user-select: none; }
.front { padding: 10px 14px; border-radius: 12px; background: #fff; box-shadow: inset 0 0 0 1px #0001; translate: calc(var(--open) * -1); cursor: grab; }
.actions { position: absolute; inset: 0 0 0 auto; display: flex; gap: 6px; width: var(--open); padding-left: 6px; overflow: hidden; }
.actions button { flex: 1; min-width: 0; padding: 0; overflow: hidden; border: 0; border-radius: 12px; color: #fff; font-size: 13px; font-weight: 600;
  opacity: clamp(0, (var(--open) - 40px) / 60px, 1); }                                       /* labels never squeeze into slivers */
```

```js
function swipeActions(row, rest = 148) {
  const front = row.querySelector('.front'); let open = 0, d;
  const set = px => { open = px; row.style.setProperty('--open', px + 'px'); };
  front.addEventListener('pointerdown', e => { if (!e.button) d = { x: e.clientX, y: e.clientY, from: open }; });
  front.addEventListener('pointermove', e => {
    if (!d) return;
    const dx = d.x - e.clientX;
    if (!d.on) { if (Math.abs(dx) < 6) return; d.on = true; front.setPointerCapture(e.pointerId); row.classList.add('is-dragging'); }
    const to = d.from + dx; set(Math.max(0, to > rest ? rest + (to - rest) * .45 : to));     // past rest, the buttons stretch
  });
  const end = () => { if (!d) return; row.classList.remove('is-dragging');
    if (d.on) set(open > (d.from ? rest * .75 : rest * .35) ? rest : 0); else set(0); d = null; };
  front.addEventListener('pointerup', end); front.addEventListener('pointercancel', end);
  row.addEventListener('focusin', () => set(rest));                                          // Tab reveals the actions
  row.addEventListener('focusout', e => { if (!row.contains(e.relatedTarget)) set(0); });
  row.addEventListener('keydown', e => { if (e.key === 'Escape') { document.activeElement.blur(); set(0); } });
}
```

</details>

### L8. Delete collapse

**Everyday.** Use it when: one row leaves a list. Skip it when: many rows leave at once: fade the list.

The row folds away and the list closes the gap. In the video the row turns pale red on the click and holds for about 300 ms. It then folds up from its top edge while the rows below rise, in about 550 ms.

Pairs well with [Hold to confirm](../buttons/README.md#b5-hold-to-confirm): hold, then collapse.

```text
When a row is deleted, tint it pale red at once, then fold it away along its top edge while its height closes to zero, in 450 ms, so the rows below rise in the same movement. Never remove it first and let the list jump. Move keyboard focus to the next row's button. If the server refuses the delete, bring the row back and say why. Offer Undo.
```

<details><summary>Code</summary>

```html
<ul class="fx rows">
  <li><div class="fold"><div class="row">Cover photo<button type="button" aria-label="Delete Cover photo">✕</button></div></div></li>
  <li><div class="fold"><div class="row">Old draft<button type="button" aria-label="Delete Old draft">✕</button></div></div></li>
  <li><div class="fold"><div class="row">Old draft, copy<button type="button" aria-label="Delete Old draft, copy">✕</button></div></div></li>
  <li><div class="fold"><div class="row">Script<button type="button" aria-label="Delete Script">✕</button></div></div></li>
</ul>
```

```css
.rows { width: 260px; margin: 0; padding: 0; list-style: none; overflow: hidden; border-radius: 12px; background: #fff; box-shadow: 0 0 0 1px #0001, 0 6px 18px #0001; }
.rows li { display: grid; grid-template-rows: 1fr; transition: grid-template-rows .45s var(--ease-edge) .15s; }
.fold { min-height: 0; overflow: hidden; transform-origin: top; transform: perspective(500px) rotateX(0deg);
  transition: transform .45s var(--ease-edge) .15s, background .12s, opacity .15s .42s; }
.row { display: flex; justify-content: space-between; align-items: center; padding: 4px 4px 4px 14px; border-bottom: 1px solid #0001; }
.row button { width: 36px; height: 36px; border: 0; background: none; color: #8a8892; }
.rows .is-going { grid-template-rows: 0fr; pointer-events: none; }                     /* the gap closes */
.is-going .fold { background: #fde4e2; transform: perspective(500px) rotateX(-80deg); opacity: 0; }  /* the row folds */
```

```js
async function collapseRow(li) {
  const next = (li.nextElementSibling ?? li.previousElementSibling)?.querySelector('button');
  li.classList.add('is-going'); li.inert = true; next?.focus({ preventScroll: true });
  await Promise.allSettled(li.getAnimations({ subtree: true }).map(a => a.finished));
  li.remove();
}
```

</details>

### L9. Avatar fan-out

**Everyday.** Use it when: a small group of two to seven people. Skip it when: bigger groups: show a count that opens a list.

Stacked faces spread apart when you start to hover. In the video they move outward from the middle one in about 450 ms, and the face under the cursor grows and rises a little. They close again in about 250 ms.

Set `--i` on each item to its distance from the middle: -2, -1, 0, 1, 2.

The spread overshoots a little. Use `--ease-out` where bounce would feel out of place.

```text
Show the avatars as an overlapping stack. On hover or keyboard focus, spread them outward from the middle one until none overlap, in 450 ms with a slight overshoot; close in 240 ms. The one under the pointer grows 12% and rises 4 px. Cover the gaps with invisible hit areas so hover doesn't flicker, and reserve the full width so nothing around it moves. Each avatar is a link with the person's name.
```

<details><summary>Code</summary>

```html
<ul class="fx faces">
  <li style="--i:-2"><a href="#ana" aria-label="Ana" style="background:#f9cfae">A</a></li>
  <li style="--i:-1"><a href="#ben" aria-label="Ben" style="background:#c9d2fb">B</a></li>
  <li style="--i:0"><a href="#cleo" aria-label="Cleo" style="background:#bfe8d5">C</a></li>
  <li style="--i:1"><a href="#dee" aria-label="Dee" style="background:#fbdc8c">D</a></li>
  <li style="--i:2"><a href="#eli" aria-label="Eli" style="background:#f5c8df">E</a></li>
</ul>
```

```css
.faces { display: flex; margin: 0; padding: 0; list-style: none; }
.faces li { position: relative; z-index: calc(9 - var(--i)); transition: translate .24s var(--ease-edge); }
.faces li + li { margin-left: -30px; }
.faces li::before { content: ""; position: absolute; inset: -6px; }                 /* bridges the gaps, so hover never flickers */
.faces a { position: relative; display: grid; place-items: center; width: 48px; height: 48px; border-radius: 50%; border: 2px solid #fff;
  color: var(--ink); font-weight: 600; text-decoration: none; transition: scale .2s var(--ease-pop), translate .2s var(--ease-pop), box-shadow .2s; }
.faces:is(:hover, :focus-within) li { translate: calc(var(--i) * 34px); transition: translate .45s var(--ease-pop); }   /* outward from the middle */
.faces a:is(:hover, :focus-visible) { scale: 1.12; translate: 0 -4px; box-shadow: 0 8px 16px #0002; }
```

</details>

### L10. Rubber-band past the edge

**Do:** resistance, then it springs back. **Don’t:** a dead stop. **Why:** a hard stop feels broken.

Phones already do this when a page or list scrolls, so never rebuild scrolling for it. Use it on things you drag yourself: a bottom sheet, a photo viewer, a map.

```text
Custom drag surfaces resist past their edge and spring back. Leave native scrolling alone.
```

<details><summary>Code</summary>

```html
<div class="fx band"><div>One<br>Two<br>Three<br>Four<br>Five<br>Six<br>Seven<br>Eight</div></div>
```

```css
/* Springs back when the finger lets go */
.band { overflow: hidden; touch-action: none; cursor: grab; user-select: none; }
.band > * { transition: translate .4s var(--ease-out); }
.band.is-dragging > * { transition: none; }
```

```js
// For surfaces you drag yourself. give: 0 is a hard stop, .55 feels like a phone.
function rubberBand(box, { give = .55 } = {}) {
  const track = box.firstElementChild; let d, y = 0;
  const end = () => Math.min(0, box.clientHeight - track.offsetHeight);
  const soft = over => (1 - 1 / (over * give / box.clientHeight + 1)) * box.clientHeight;      // the further, the harder
  const set = to => { y = to; track.style.translate = `0 ${y}px`; };
  box.addEventListener('pointerdown', e => { if (e.button) return; d = { y: e.clientY, from: y }; box.setPointerCapture(e.pointerId); box.classList.add('is-dragging'); });
  box.addEventListener('pointermove', e => { if (!d) return;
    const to = d.from + e.clientY - d.y, min = end();
    set(to > 0 ? soft(to) : to < min ? min - soft(min - to) : to); });
  for (const t of ['pointerup', 'pointercancel']) box.addEventListener(t, () => { if (!d) return; d = null; box.classList.remove('is-dragging'); set(Math.max(end(), Math.min(0, y))); });
}
```

</details>

## Prompt: review what you already have

```text
Go through this project and check it against these rules. List what breaks them, worst first, with the file and line. Then fix it without changing the look more than needed. Use native HTML controls and put new text in the translation files.
1. Comparison tables mark the rows that differ and can hide the rest.
2. On phones, tables keep their first column in view or turn into cards with a label for each value.
3. List rows enter about 50 ms apart, with no extra delay after the eighth row.
4. Things that open into a larger view grow from the same element; nothing is swapped for a new panel.
5. Custom drag surfaces resist past their edge and spring back. Leave native scrolling alone.
```

## Check before you ship

- [ ] Filter, then change your mind halfway through the movement
- [ ] Reorder with the keyboard
- [ ] Every swipe action can also be reached without swiping
- [ ] Open every table on a phone

---

[Basics](../basics/README.md) · [Buttons and actions](../buttons/README.md) · [Forms and settings](../forms/README.md) · [Navigation](../navigation/README.md) · [Menus and dialogs](../menus/README.md) · **Lists, cards and tables** · [Status and feedback](../status/README.md) · [Promo pages](../promo/README.md) · [Webshop](../webshop/README.md)
