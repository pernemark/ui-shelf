# Promo pages

Home pages and campaigns that may show off a little. Use one per screen.

**[Try them in demo.html](demo.html)** (download it and open it in a browser). [Whole catalogue](../README.md)

## In this section

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| P1 | [Magnetic button](#p1-magnetic-button) | One main call to action on a landing page | Touch-first screens, dense toolbars | Accent |
| P2 | [Text decode](#p2-text-decode) | One short headline on a technical or playful brand | Body text, or anything read in a hurry | Accent |
| P3 | [Carousel depth](#p3-carousel-depth) | A few visual items to browse for pleasure | People need to compare or scan everything: use a grid | Accent |
| P4 | [Spotlight border](#p4-spotlight-border) | One card in a row should draw the eye, such as the plan you recommend | Touch-first pages, or many cards at once | Accent |
| P5 | [Scroll reveal stagger](#p5-scroll-reveal-stagger) | A long marketing or story page brings in its parts one by one | Product grids, search results, anything on the first screen | Accent |
| P6 | [Reveal with a mask](#p6-reveal-with-a-mask) | A wipe uncovers the picture | A plain fade | Rule |

The code uses the colours and curves from the [shared setup](../basics/README.md#shared-setup). Copy that once per project.

## The entries

### P1. Magnetic button

**Accent.** Use it when: one main call to action on a landing page. Skip it when: touch-first screens, dense toolbars.

The button leans toward a nearby cursor, and its label leans further, which gives it depth. In the video the pull starts before the cursor touches the button. The label travels about 1.4 times as far as the button.

```text
Make the main call-to-action magnetic. When a mouse comes within 60 px, move the button 28% of the way toward the cursor and move its label a further 40% of that distance. Ease back to rest when the cursor leaves. Measure from a wrapper that never moves, to avoid jitter. Off for touch and reduced motion.
```

<details><summary>Code</summary>

```html
<span class="fx magnet"><button type="button"><span>Get started →</span></button></span>
```

```css
.magnet { display: inline-block; --x: 0px; --y: 0px; }
.magnet button { padding: 14px 26px; border: 0; border-radius: 99px; background: var(--ink); color: #fff; font-weight: 600;
  translate: var(--x) var(--y); transition: translate .35s var(--ease-out); }
.magnet button span { display: block;
  translate: calc(var(--x) * .4) calc(var(--y) * .4); transition: translate .35s var(--ease-out); }
```

```js
function magnetic(el, { reach = 60, pull = .28 } = {}) {
  if (!matchMedia('(hover: hover) and (pointer: fine)').matches) return;
  addEventListener('pointermove', e => {
    const r = el.getBoundingClientRect();              // the wrapper never moves
    const dx = e.clientX - (r.left + r.width / 2), dy = e.clientY - (r.top + r.height / 2);
    const near = !calm.matches && Math.abs(dx) < r.width / 2 + reach && Math.abs(dy) < r.height / 2 + reach;
    el.style.setProperty('--x', near ? dx * pull + 'px' : '0px');
    el.style.setProperty('--y', near ? dy * pull + 'px' : '0px');
  }, { passive: true });
}
```

</details>

### P2. Text decode

**Accent.** Use it when: one short headline on a technical or playful brand. Skip it when: body text, or anything read in a hurry.

Letters scramble, then resolve into the headline. In the video pale orange symbols fill the line, turn a stronger orange and settle into black letters from left to right in about 1.2 s.

```text
When the headline changes, decode it: show random symbols in place of every letter, then settle the real letters from left to right over 1.1 s. Colour goes from pale accent to strong accent to text colour as each letter settles. Keep spaces fixed and use a monospace font so nothing jitters. Screen readers get the real text at once and never the symbols. Use it on one short headline, never on body text.
```

<details><summary>Code</summary>

```html
<h3 class="decode">Details make the product</h3>
```

```css
.decode { min-height: 2.6em; margin: 0; font: 700 24px/1.3 ui-monospace, monospace; }   /* one width per letter: no jitter */
.decode .live { position: absolute; width: 1px; height: 1px; overflow: hidden; clip-path: inset(50%); }
.decode i { font-style: normal; transition: color .25s; }
.decode .hot { color: #f0641e; }
.decode .pale { color: #f6c5ad; }
```

```js
function decode(el, text, { ms = 1100, glyphs = 'ABCDEFX0123456789$%#@*<>=+' } = {}) {
  clearInterval(el.decoding);
  if (calm.matches) { el.textContent = text; return; }
  const live = Object.assign(document.createElement('span'), { className: 'live', textContent: text });
  const show = document.createElement('span'); show.ariaHidden = 'true';       // screen readers get the real text only
  const letters = [...text].map(ch => show.appendChild(Object.assign(document.createElement('i'), { textContent: ch })));
  el.replaceChildren(live, show);
  const start = performance.now(), noise = () => glyphs[Math.random() * glyphs.length | 0];
  const step = () => {
    const front = (performance.now() - start) / ms * (letters.length + 8) - 8;
    letters.forEach((s, i) => {
      s.className = i < front ? '' : i < front + 6 ? 'hot' : 'pale';
      s.textContent = i < front || text[i] === ' ' ? text[i] : noise();
    });
    if (front >= letters.length) { clearInterval(el.decoding); el.textContent = text; }
  };
  step(); el.decoding = setInterval(step, 50);
}
```

</details>

### P3. Carousel depth

**Accent.** Use it when: a few visual items to browse for pleasure. Skip it when: people need to compare or scan everything: use a grid.

Side cards shrink and blur while the centre one stays sharp. In the video the neighbours sit at about 77% size, slightly blurred and paler. A click brings one to the front in about 450 ms, sharpening as it arrives.

Blur is costly to draw: keep it to the two visible neighbours. The code needs at least five cards to wrap cleanly.

```text
Give this carousel depth. The centre card is full size and sharp; its neighbours are 77% size, blurred by 2 px, paler and partly tucked behind it. On a click or arrow key, slide, scale and sharpen together over 450 ms. It wraps round without a visible jump. Never move on its own. Mark the current card for screen readers.
```

<details><summary>Code</summary>

```html
<div class="fx depth" role="group" aria-label="Collections">
  <button type="button" style="background:linear-gradient(#ffb066,#ee5414)">Halo</button>
  <button type="button" style="background:linear-gradient(#9fb0ff,#3c50dc)">Orbit</button>
  <button type="button" style="background:linear-gradient(#a5e3cc,#13826a)">Tide</button>
  <button type="button" style="background:linear-gradient(#ffb3d2,#d43f85)">Bloom</button>
  <button type="button" style="background:linear-gradient(#ffe29a,#dd9a1c)">Dune</button>
</div>
```

```css
.depth { position: relative; width: 280px; height: 170px; overflow: hidden; }
.depth button { position: absolute; inset: 10px 85px 32px; display: flex; align-items: end; padding: 12px; border: 0; border-radius: 14px; color: #fff; font-weight: 700;
  translate: calc(var(--o) * 76%); scale: calc(1 - var(--a) * .23); z-index: calc(5 - var(--a));
  filter: blur(calc(var(--a) * 2px)); opacity: calc(1 - var(--a) * .4);
  transition: translate .45s var(--ease-out), scale .45s var(--ease-out), filter .45s, opacity .45s; }
.depth [aria-current="true"] { box-shadow: 0 10px 20px #0003; }
.depth [data-far] { opacity: 0; visibility: hidden; }
```

```js
function carouselDepth(root) {
  const cards = [...root.children], n = cards.length;
  const go = to => cards.forEach((c, i) => {
    let o = (i - to + n) % n; if (o > n / 2) o -= n;                    // shortest way round: -2 … 2
    c.style.setProperty('--o', o); c.style.setProperty('--a', Math.abs(o));
    c.toggleAttribute('data-far', Math.abs(o) > 1); c.setAttribute('aria-current', o === 0);
  });
  root.addEventListener('click', e => { const i = cards.indexOf(e.target.closest('button')); if (i >= 0) go(i); });
  root.addEventListener('keydown', e => {
    const by = { ArrowLeft: -1, ArrowRight: 1 }[e.key]; if (!by) return;
    e.preventDefault(); const i = (cards.findIndex(c => c.ariaCurrent === 'true') + by + n) % n; go(i); cards[i].focus();
  });
  go(0);
}
```

</details>

### P4. Spotlight border

**Accent.** Use it when: one card in a row should draw the eye, such as the plan you recommend. Skip it when: touch-first pages, or many cards at once.

A soft light follows the pointer around the edge of a dark card. The card itself stays still.

The video’s snippet measures from whatever the pointer is over, so the light jumps when it crosses text. This one measures from the card.

```text
Give the dark card a 2 px border that lights up where the pointer is. Paint the border as a radial gradient centred on the pointer, in the accent colour, fading to the normal border colour. Set the position with two CSS variables. When the pointer leaves, the light goes out. On touch screens the card just keeps its normal border.
```

<details><summary>Code</summary>

```html
<article class="spotlit"><small>PRO</small><b>$12 <span>/month</span></b><span>✓ Unlimited projects</span><span>✓ Cancel any time</span></article>
```

```css
.spotlit { display: grid; gap: 4px; width: 230px; padding: 18px; border: 2px solid transparent; border-radius: 16px; color: #fff;
  background: linear-gradient(#15171b 0 0) padding-box, radial-gradient(160px at var(--x, -200px) var(--y, -200px), #ff7a3c, #2f323a) border-box; }
.spotlit b { font-size: 28px; line-height: 1.2; }
.spotlit small { color: #ff9a68; font-weight: 700; }
.spotlit b span { font-size: 14px; font-weight: 400; }
```

```js
function spotlight(card) {
  card.addEventListener('pointermove', e => { const r = card.getBoundingClientRect();
    card.style.setProperty('--x', e.clientX - r.left + 'px'); card.style.setProperty('--y', e.clientY - r.top + 'px'); });
  card.addEventListener('pointerleave', () => { card.style.removeProperty('--x'); card.style.removeProperty('--y'); });
}
```

</details>

### P5. Scroll reveal stagger

**Accent.** Use it when: a long marketing or story page brings in its parts one by one. Skip it when: product grids, search results, anything on the first screen.

Each row fades up as it enters the screen. Nobody needs to set delays: rows come in one after the other because they are at different heights.

The video moves rows 60 px. That much makes quick readers wait for the text, so it is 24 here. Because it is CSS, nothing stays invisible when a script fails.

```text
Fade each row in and move it up 24 px as it enters the screen, tied to the scroll position with animation-timeline: view(), and finished when 60% of the row is visible. CSS only. Without support, or with reduced motion, everything is simply visible. Never use it on the first screen or on lists people search through.
```

<details><summary>Code</summary>

```html
<ul class="fx reveal"><li>Behind the scenes</li><li>Voice recordings</li><li>Price list</li><li>Final edits</li><li>Spring lookbook</li><li>Studio playlist</li><li>Product shots</li><li>Launch notes</li></ul>
```

```css
.reveal { display: grid; gap: 8px; margin: 0; padding: 8px; list-style: none; }
.reveal li { padding: 14px; border-radius: 10px; background: #fff; box-shadow: 0 0 0 1px #0001; }
@media (prefers-reduced-motion: no-preference) {
  @supports (animation-timeline: view()) {
    .reveal li { animation: reveal linear both; animation-timeline: view(); animation-range: entry 0% entry 60%; }
  }
}
@keyframes reveal { from { opacity: 0; translate: 0 24px; } }
```

</details>

### P6. Reveal with a mask

**Do:** a wipe uncovers the picture. **Don’t:** a plain fade. **Why:** it makes a real entrance.

Run it from CSS, so the picture still shows if a script fails. One per screen, on the picture that matters.

```text
One key picture per screen may be revealed with a wipe.
```

<details><summary>Code</summary>

```html
<figure class="fx wipe"><div class="pic"></div><figcaption>New summer range</figcaption></figure>
```

```css
/* The picture is uncovered from the bottom up, then its caption */
.wipe > * { animation: wipe .5s var(--ease-edge) backwards; }
.wipe > * + * { animation-delay: .15s; }
@keyframes wipe { from { clip-path: inset(100% 0 0 0); } to { clip-path: inset(0); } }
```

</details>

## Check before you ship

- [ ] Only one showpiece per screen
- [ ] On a phone, with no hover, nothing is missing
- [ ] With reduced motion on, everything is simply there
- [ ] The first screen shows quickly on a slow connection

---

[Basics](../basics/README.md) · [Buttons and actions](../buttons/README.md) · [Forms and settings](../forms/README.md) · [Navigation](../navigation/README.md) · [Menus and dialogs](../menus/README.md) · [Lists, cards and tables](../lists/README.md) · [Status and feedback](../status/README.md) · **Promo pages** · [Webshop](../webshop/README.md)
