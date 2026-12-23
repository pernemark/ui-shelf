# Status and feedback

Telling people what is going on: loading, saved, empty, removed, done.

**[Try them in demo.html](demo.html)** (download it and open it in a browser). [Whole catalogue](../README.md)

## In this section

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| S1 | [Text before pictures](#s1-text-before-pictures) | Names and prices at once, pictures after | A spinner until everything is in | Rule |
| S2 | [Empty states teach](#s2-empty-states-teach) | Say what to do next | “No results” | Rule |
| S3 | [Undo, don’t confirm](#s3-undo-dont-confirm) | Do it, then offer Undo | “Are you sure?” for small things | Rule |
| S4 | [Skeleton handoff](#s4-skeleton-handoff) | Content of a known shape takes over about 200 ms | It loads faster than that, or the shape is unknown | Everyday |
| S5 | [Toast stack](#s5-toast-stack) | Several short messages can arrive close together | The message needs an answer: use a dialog | Everyday |
| S6 | [Badge pop](#s6-badge-pop) | A cart or notification count goes up | The count changes all the time, or goes down | Everyday |
| S7 | [Number odometer](#s7-number-odometer) | A total or counter changes while people watch | Numbers change many times a second, or fill a table | Everyday |
| S8 | [Checkmark draw](#s8-checkmark-draw) | A payment, order or upload has really finished | Small, frequent saves | Accent |

The code uses the colours and curves from the [shared setup](../basics/README.md#shared-setup). Copy that once per project.

## The rules

### S1. Text before pictures

**Do:** names and prices at once, pictures after. **Don’t:** a spinner until everything is in. **Why:** people can start reading right away.

Send names and prices with the page and let the pictures arrive after. Give every picture its size, so nothing jumps when it appears. `loading="lazy"` is for pictures further down. The main picture at the top should do the opposite: load first, with `fetchpriority="high"`.

```text
Text shows before pictures load, and every picture has a width and height so nothing jumps.
```

<details><summary>Code</summary>

```html
<ul class="goods">
  <li><img src="lamp.jpg" width="400" height="400" loading="lazy" alt=""><b>Halo lamp</b><span>$129</span></li>
</ul>
```

```css
.goods img { display: block; width: 100%; height: auto; border-radius: 10px; background: var(--soft); }      /* a calm box until the picture is there */
```

</details>

### S2. Empty states teach

**Do:** say what to do next. **Don’t:** “No results”. **Why:** a dead end becomes a next step.

Repeat what they searched for, suggest one thing to try, and link to something that works. A list that is empty because it is new needs other words: say what will appear there and give the button that adds the first one.

```text
Empty lists and searches say what to do next.
```

<details><summary>Code</summary>

```html
<div class="empty" role="status">
  <b>No matches for “vegan cookies”</b>
  <p>Try a shorter search, or browse:</p>
  <a href="/snacks">Snacks</a> <a href="/best-sellers">Best sellers</a>
</div>
```

</details>

### S3. Undo, don’t confirm

**Do:** do it, then offer Undo. **Don’t:** “Are you sure?” for small things. **Why:** people tap through pop-ups without reading.

For small things that can be put back, act at once and offer Undo. Ask first only when it can’t be undone, as in [Separate destructive actions](../buttons/README.md#b3-separate-destructive-actions).

The video puts Undo in a message that disappears. Here it takes the place of the removed row and stays, so nobody has to be quick, and the keyboard lands right on it.

```text
Small actions that can be put back happen at once with an Undo, without a pop-up.
```

<details><summary>Code</summary>

```html
<ul class="cart-rows">
  <li><span>Halo lamp</span><button type="button">Remove</button></li>
  <li><span>Arc lamp</span><button type="button">Remove</button></li>
</ul>
```

```css
.cart-rows { margin: 0; padding: 0; list-style: none; }
.cart-rows li { display: flex; justify-content: space-between; align-items: center; gap: 12px; min-height: 48px; border-bottom: 1px solid #0002; }
.cart-rows .gone { color: #5d5b66; }
```

```js
// remove() and restore() change the real cart and return promises. failed(error) tells people if that didn't work.
function removeWithUndo(row, name, { remove, restore, failed }) {
  const gone = document.createElement('li'), text = document.createElement('span'), undo = document.createElement('button');
  gone.className = 'gone'; text.role = 'status'; undo.type = 'button'; undo.textContent = 'Undo';
  gone.append(text, undo); row.replaceWith(gone); text.textContent = `${name} removed`; undo.focus();
  const removed = remove();
  removed.catch(e => { gone.replaceWith(row); failed(e); });
  undo.addEventListener('click', async () => {
    gone.replaceWith(row); row.querySelector('button').focus();
    try { await removed; } catch { return; }                       // it was never removed, so there is nothing to put back
    try { await restore(); } catch (e) { row.replaceWith(gone); failed(e); }
  });
}
```

</details>

## Motion

### S4. Skeleton handoff

**Everyday.** Use it when: content of a known shape takes over about 200 ms. Skip it when: it loads faster than that, or the shape is unknown.

The loading shimmer itself reveals the content, with no hard swap. In the video the picture appears first, then the title, then the text, all within about 500 ms, and nothing changes size. The code below does it as one continuous wipe.

```text
When the data arrives, don't swap the skeleton for the content. Let the shimmer band make one last pass that wipes the skeleton away and the real content in, over about 600 ms. Stack both in the same grid cell with matching sizes so nothing shifts. Start the reveal as soon as data arrives. Set aria-busy while loading, and show no skeleton at all if data arrives within 200 ms.
```

<details><summary>Code</summary>

```html
<article class="fx handoff" aria-busy="true">
  <div class="skeleton" aria-hidden="true"><i style="height:90px"></i><i style="width:60%"></i><i style="width:85%"></i></div>
  <div class="content"><div class="pic"></div><b>Halo lamp</b><p>Hand-blown glass, warm light.</p></div>
</article>
```

```css
@property --p { syntax: "<percentage>"; inherits: true; initial-value: -20%; }
.handoff { display: grid; width: 260px; padding: 12px; border-radius: 14px; background: #fff; box-shadow: 0 2px 12px #0001; }
.handoff > * { grid-area: 1 / 1; }                      /* same cell: no layout shift */
.skeleton { position: relative; display: grid; gap: 10px; align-content: start; }
.skeleton i { height: 14px; border-radius: 6px; background: var(--muted); }
.skeleton::after { content: ""; position: absolute; inset: 0;
  background: linear-gradient(100deg, #fff0 calc(var(--p) - 14%), #fffc var(--p), #fff0 calc(var(--p) + 14%)); }
.handoff[aria-busy="true"] { animation: sweep 1.4s linear infinite; }
.handoff[aria-busy="true"] .content { visibility: hidden; }
.handoff[aria-busy="false"] { animation: sweep .6s var(--ease-edge) both; }
.handoff[aria-busy="false"] .content  { mask-image: linear-gradient(100deg, #000 calc(var(--p) - 14%), #0000 var(--p)); }
.handoff[aria-busy="false"] .skeleton { mask-image: linear-gradient(100deg, #0000 calc(var(--p) - 14%), #000 var(--p)); }
@keyframes sweep { from { --p: -20%; } to { --p: 120%; } }
```

```js
// When the data has arrived and the content is rendered (restarts the sweep as a reveal):
function handoff(card) { card.style.animation = 'none'; card.offsetWidth; card.style.animation = ''; card.setAttribute('aria-busy', 'false'); }
```

</details>

### S5. Toast stack

**Everyday.** Use it when: several short messages can arrive close together. Skip it when: the message needs an answer: use a dialog.

Notifications compress into a pile, then expand. In the video each new one slides up from below in about 300 ms. The older ones shrink behind it, 8 px higher, with their text hidden. Hovering spreads them into a readable list in about 450 ms.

The list must be on the page before the first toast, or screen readers may miss it. On touch screens a tap opens the pile.

```text
Stack notifications instead of listing them. The newest sits in front; older ones sit behind it, each 8 px higher and 5% smaller, with their text hidden. Show at most three. On hover or keyboard focus, spread them into a full list, nearest first. Each leaves after 6 seconds, but time stops for all of them while the pile is open. A toast flying in under the pointer must not count as a hover. Announce them politely to screen readers, and never put the only copy of an important message here.
```

<details><summary>Code</summary>

```html
<ol class="fx toasts" role="status"></ol>
```

```css
.toasts { --h: 52px; position: relative; width: 260px; height: calc(var(--h) * 3 + 16px); margin: 0; padding: 0; list-style: none; pointer-events: none; }
.toasts li { position: absolute; inset: auto 0 0; height: var(--h); display: flex; align-items: center; padding: 0 16px;
  border-radius: 12px; background: #fff; box-shadow: 0 0 0 1px #0001, 0 6px 18px #0001; z-index: calc(9 - var(--n));
  transform-origin: top; translate: 0 calc(var(--n) * -8px); scale: calc(1 - var(--n) * .05);
  transition: translate .4s var(--ease-out), scale .4s var(--ease-out), opacity .25s; }
.toasts .is-here { pointer-events: auto; }                    /* a toast flying in under the pointer is not a hover */
.toasts li::after { content: ""; position: absolute; inset: -8px 0; z-index: -1; }          /* bridges the gaps when open */
.toasts li > span { transition: opacity .2s; }
.toasts li:not(:first-child) > span { opacity: 0; }                                          /* only the newest is readable in the pile */
.toasts li:nth-child(n + 4), .toasts li.is-leaving { opacity: 0; pointer-events: none; }
.toasts:is(:hover, :focus-within) li { translate: 0 calc(var(--n) * (var(--h) + 8px) * -1); scale: 1; transition-delay: calc(var(--n) * 40ms); }
.toasts:is(:hover, :focus-within) li > span { opacity: 1; }
@starting-style { .toasts li { translate: 0 60px; opacity: 0; } }
```

```js
function toast(list, text, ms = 6000) {
  const li = document.createElement('li'), number = () => [...list.children].forEach((x, i) => x.style.setProperty('--n', i));
  li.append(Object.assign(document.createElement('span'), { textContent: text }));
  li.style.setProperty('--n', 0); list.prepend(li); number();
  setTimeout(() => li.classList.add('is-here'), 450);
  let left = ms;
  const clock = setInterval(async () => {
    if (list.matches(':hover, :focus-within') || (left -= 250) > 0) return;         // time stands still while someone reads
    clearInterval(clock); li.classList.add('is-leaving');
    await Promise.allSettled(li.getAnimations().map(a => a.finished)); li.remove(); number();
  }, 250);
}
```

</details>

### S6. Badge pop

**Everyday.** Use it when: a cart or notification count goes up. Skip it when: the count changes all the time, or goes down.

The count springs in, about 10% too big, and settles. The video uses 500 ms and starts from nothing.

Goes well with [Move in arcs](../basics/README.md#r10-move-in-arcs): the product flies to the cart in an arc, then the badge pops.

```text
When the cart count goes up, pop the badge: from 0 the first time, from 60% after that, to full size in 400 ms with cubic-bezier(.34, 1.56, .64, 1). When it goes down, just change the number. At zero, remove the badge. Put the count in the button's accessible name too, and show 99+ above 99.
```

<details><summary>Code</summary>

```html
<button class="fx badged" type="button" aria-label="Cart, empty"><svg viewBox="0 0 24 24" width="28" fill="none" stroke="currentColor" stroke-width="2" stroke-linejoin="round" aria-hidden="true"><path d="M5 8h14l1 12H4zM9 8V6a3 3 0 0 1 6 0v2"/></svg><span hidden>0</span></button>
```

```css
.badged { position: relative; display: grid; place-items: center; width: 64px; height: 64px; border: 0; border-radius: 16px; background: var(--muted); color: var(--ink); }
.badged span { position: absolute; top: -6px; right: -6px; min-width: 26px; height: 26px; padding: 0 6px; border-radius: 99px; background: #c62f26; color: #fff; font-size: 14px; font-weight: 700; line-height: 26px; }
.badged span[hidden] { display: none; }
```

```js
// label turns a number into the button's name, such as n => n ? `Cart, ${n} items` : 'Cart, empty'
function setBadge(btn, n, label) {
  const badge = btn.querySelector('span'), before = +btn.dataset.n || 0;
  btn.dataset.n = n; badge.textContent = n > 99 ? '99+' : n; badge.hidden = !n; btn.setAttribute('aria-label', label(n));
  if (n > before && !calm.matches) badge.animate({ scale: [before ? .6 : 0, 1] }, { duration: 400, easing: 'cubic-bezier(.34, 1.56, .64, 1)' });
}
```

</details>

### S7. Number odometer

**Everyday.** Use it when: a total or counter changes while people watch. Skip it when: numbers change many times a second, or fill a table.

Each digit rolls into place and never just swaps. In the video the leftmost digit starts first and the others follow about 70 ms apart, so the whole number takes about a second. Digits blur as they roll and fade at the top and bottom of their window.

Call it once with the first value to draw the number without motion. It handles digits 0 to 9 only, so force Latin digits in locales that use others.

```text
When this number changes, roll each digit vertically to its new value like an odometer. Start from the left, 60 ms apart, 800 ms each, slowing into place. Roll up for increases and down for decreases. Fade digits at the top and bottom edge. Use tabular figures so the width stays still, format with the user's locale, and expose the final number, not the rolling digits, to screen readers.
```

<details><summary>Code</summary>

```html
<span class="odometer"></span>
```

```css
.odometer { display: inline-flex; font-size: 48px; font-weight: 700; line-height: 1.2; font-variant-numeric: tabular-nums; }
.reel { height: 1.2em; overflow: hidden; mask-image: linear-gradient(#0000, #000 18% 82%, #0000); }
.reel > span { display: block; white-space: pre; }
```

```js
function odometer(el, value, { locale, ms = 800, stagger = 60 } = {}) {
  const text = value.toLocaleString(locale), down = value < Number(el.dataset.value ?? value);
  const at = [...el.querySelectorAll('.reel > span')].reverse().map(s =>       // where each reel is right now
    -(parseFloat(getComputedStyle(s).translate.split(' ')[1]) || 0) / (s.offsetHeight / 20));
  el.dataset.value = value; el.setAttribute('role', 'img'); el.setAttribute('aria-label', text);
  el.replaceChildren(...[...text].map(ch => {
    const box = document.createElement('span');
    if (!/\d/.test(ch)) { box.textContent = ch; return box; }
    const strip = box.appendChild(document.createElement('span'));
    box.className = 'reel'; strip.textContent = [...'01234567890123456789'].join('\n');
    strip.style.translate = `0 ${-ch * 5}%`; return box;                       // 20 digits: 5% each
  }));
  const strips = [...el.querySelectorAll('.reel > span')];
  if (at.length && !calm.matches) strips.forEach((s, i) => {
    let from = (at[strips.length - 1 - i] ?? 0) % 10, to = -parseFloat(s.style.translate.split(' ')[1]) / 5;
    if (down) { from += 10; to += to + 10 <= from ? 10 : 0; } else if (to < from) to += 10;
    s.animate({ translate: [`0 ${-from * 5}%`, `0 ${-to * 5}%`] },
      { duration: ms, delay: i * stagger, fill: 'backwards', easing: 'cubic-bezier(.3, .1, .2, 1)' });
  });
}
```

</details>

### S8. Checkmark draw

**Accent.** Use it when: a payment, order or upload has really finished. Skip it when: small, frequent saves.

The circle closes, then the tick draws itself. In the video the ring takes about 850 ms and the tick about 350 ms after it. A small swell and one fading ring finish it.

To use it as a loading state, tie the ring to real progress and draw the tick only at 100%.

```text
On success, draw the confirmation: a ring closes clockwise from the top in 800 ms, and only then the tick draws in 350 ms, short stroke first. Finish with an 8% swell and one ring that expands and fades. Play it once, for real completions only. Use SVG strokes, and announce the result in text as well.
```

<details><summary>Code</summary>

```html
<svg class="fx tick" viewBox="0 0 52 52" width="96" fill="none" role="img" aria-label="Done">
  <circle class="track" cx="26" cy="26" r="20"/><circle class="ping" cx="26" cy="26" r="20"/>
  <circle class="ring" cx="26" cy="26" r="20" pathLength="1" transform="rotate(-90 26 26)"/>
  <path class="mark" d="M17.5 26.5l6 6 11.5-12" pathLength="1"/>
</svg>
```

```css
.tick { overflow: visible; stroke: #169c5a; stroke-width: 4; stroke-linecap: round; stroke-linejoin: round; }
.tick .track { stroke: var(--muted); }
.tick .ring, .tick .mark { stroke-dasharray: 1 2; stroke-dashoffset: 1.01; }
.tick .ping { opacity: 0; transform-origin: center; }
.tick.is-done { animation: tick-pop .35s var(--ease-pop) 1.15s; }
.tick.is-done .ring { animation: tick-draw .8s cubic-bezier(.6, 0, .3, 1) forwards; }
.tick.is-done .mark { animation: tick-draw .35s var(--ease-edge) .85s forwards; }              /* only after the circle closes */
.tick.is-done .ping { animation: tick-ping .5s var(--ease-out) 1.2s; }
@keyframes tick-draw { to { stroke-dashoffset: 0; } }
@keyframes tick-pop { 40% { scale: 1.08; } }
@keyframes tick-ping { from { opacity: .5; stroke-width: 4; } to { opacity: 0; stroke-width: 1; transform: scale(1.4); } }
```

```js
const drawTick = svg => { svg.classList.remove('is-done'); svg.getBoundingClientRect(); svg.classList.add('is-done'); };
```

</details>

## Prompt: review what you already have

```text
Go through this project and check it against these rules. List what breaks them, worst first, with the file and line. Then fix it without changing the look more than needed. Use native HTML controls and put new text in the translation files.
1. Text shows before pictures load, and every picture has a width and height so nothing jumps.
2. Empty lists and searches say what to do next.
3. Small actions that can be put back happen at once with an Undo, without a pop-up.
```

## Check before you ship

- [ ] Remove something by mistake and get it back
- [ ] Search for nonsense and see where you end up
- [ ] Load the page on a slow connection: text comes first and nothing jumps
- [ ] Make it fail: the upload that stops, the content that never comes
- [ ] A screen reader hears the result, not the rolling digits

---

[Basics](../basics/README.md) · [Buttons and actions](../buttons/README.md) · [Forms and settings](../forms/README.md) · [Navigation](../navigation/README.md) · [Menus and dialogs](../menus/README.md) · [Lists, cards and tables](../lists/README.md) · **Status and feedback** · [Promo pages](../promo/README.md) · [Webshop](../webshop/README.md)
