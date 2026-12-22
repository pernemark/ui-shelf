# High-craft UI transitions playbook

AI coding tools default to a plain fade or slide unless the brief names the motion. This playbook names ten better ones, each with the job it does, its timing, a prompt to paste and tested code.

## Pick by the job

Use two or three per screen at most. Start with the ones marked Everyday; keep Accent ones for a single key moment.

| # | Transition | Reach for it when | Skip it when | Weight |
| --- | --- | --- | --- | --- |
| 1 | Toggle squash | A setting switches on or off at once | The change needs a Save button | Everyday |
| 2 | Hold to confirm | A delete is hard to undo | Undo is possible: offer Undo instead | Everyday |
| 3 | Magnetic button | One main call to action on a landing page | Touch-first screens, dense toolbars | Accent |
| 4 | Tab pill glide | Two to five options share one row | Tabs wrap or scroll | Everyday |
| 5 | Skeleton handoff | Content of a known shape takes over about 200 ms | It loads faster than that, or the shape is unknown | Everyday |
| 6 | Button to progress | One button starts a task with real progress | Progress can’t be measured | Everyday |
| 7 | Origin-aware menu | Any menu or popover opens from a trigger | Full-screen sheets on phones | Everyday |
| 8 | Search expand | Space is tight and search is secondary | Search is the main way in: show the field | Everyday |
| 9 | Velocity tilt | A slider shows its value in a bubble | Precise numeric entry | Accent |
| 10 | Liquid heart | Saving or liking is a moment to reward | The icon repeats down a long list | Accent |

## The ten transitions

Try them all, with a slow-motion switch, in [demo.html](demo.html) (download it and open it in a browser). Each entry has a prompt to paste into any AI tool, and plain HTML, CSS and JavaScript to copy. Every one needs this shared setup first:

```css
:root {
  --ease-out: cubic-bezier(.22, 1, .36, 1);      /* arrivals */
  --ease-edge: cubic-bezier(.4, 0, .2, 1);       /* edges that stretch */
  --ease-pop: cubic-bezier(.34, 1.4, .64, 1);    /* small overshoot */
  --ink: #0b0a10; --surface: #f8f6fb; --muted: #e6e4ea; --accent: #1fa74f; --danger: #ee4d43;
}
@media (prefers-reduced-motion: reduce) {
  .fx, .fx *, .fx::before, .fx::after, .fx *::before, .fx *::after {
    animation-duration: .01ms !important; animation-delay: 0s !important; animation-iteration-count: 1 !important;
    transition-duration: .01ms !important; transition-delay: 0s !important;
  }
}
```

```js
const calm = matchMedia('(prefers-reduced-motion: reduce)');
```

### 1. Toggle squash

The knob stretches as it slides, then lands round. In the video it reaches about 1.5 times its width mid-way and the whole move takes about 400 ms, while the track fades from grey to green.

```text
Make the switch knob stretch toward its new side, then land as a perfect circle. Animate its left and right edges separately: the leading edge moves at once, the trailing edge starts about 140 ms later. Total about 400 ms. Fade the track colour alongside. Use a native checkbox with role="switch".
```

<details><summary>Code: toggle squash</summary>

```html
<input class="fx switch" type="checkbox" role="switch" aria-label="Notifications">
```

```css
.switch { appearance: none; position: relative; width: 52px; height: 32px; margin: 0;
  border-radius: 99px; background: #d6d5da; cursor: pointer; transition: background .3s; }
.switch::before { content: ""; position: absolute; top: 3px; bottom: 3px; left: 3px; right: 23px;
  border-radius: 99px; background: #fff; box-shadow: 0 1px 3px #0003;
  transition: left .26s var(--ease-edge), right .26s var(--ease-edge) .14s; }
.switch:checked { background: var(--accent); }
.switch:checked::before { left: 23px; right: 3px;
  transition: right .26s var(--ease-edge), left .26s var(--ease-edge) .14s; }
```

</details>

### 2. Hold to confirm

A pale red fill crosses the button while it is held. Let go early and it drains back; hold to the end and the button turns solid red. In the video the hold lasts about 1.4 s and the drain takes under 500 ms. The button also shrinks slightly while pressed.

```text
Replace the delete confirmation dialog with a hold-to-confirm button. Holding fills it left to right, linearly, over 1.4 s; releasing early drains it in 450 ms and does nothing. On completion it turns solid red with a small pop. Support holding Space or Enter. A click from a screen reader or voice control, which cannot hold, gets a written confirmation instead.
```

<details><summary>Code: hold to confirm</summary>

```html
<button class="hold" type="button"><span>Hold to delete</span></button>
```

```css
.hold { --hold: 1400ms; position: relative; overflow: hidden; padding: 12px 40px; border: 0; border-radius: 10px;
  background: #edebf0; color: #b3372f; font-weight: 600; touch-action: none; user-select: none;
  transition: scale .2s var(--ease-pop), background .15s, color .15s; }
.hold::before { content: ""; position: absolute; inset: 0; background: #ee4d4344;
  transform: scaleX(0); transform-origin: left; transition: transform .45s var(--ease-edge); }
.hold span { position: relative; }
.hold.is-holding { scale: .97; }
.hold.is-holding::before { transform: scaleX(1); transition: transform var(--hold) linear; }
.hold.is-done { background: var(--danger); color: #fff; scale: 1.03; }
```

```js
function holdToConfirm(btn, onConfirm, { ms = 1400, ask = () => confirm('Delete this item?') } = {}) {
  let timer;
  btn.style.setProperty('--hold', ms + 'ms');
  const finish = () => { stop(); btn.classList.add('is-done'); onConfirm(); };
  const start = () => { if (timer || btn.classList.contains('is-done')) return;
    btn.classList.add('is-holding'); timer = setTimeout(finish, ms); };
  const stop = () => { clearTimeout(timer); timer = 0; btn.classList.remove('is-holding'); };
  btn.addEventListener('pointerdown', e => e.button === 0 && start());
  for (const t of ['pointerup', 'pointerleave', 'pointercancel', 'blur']) btn.addEventListener(t, stop);
  const isKey = e => e.key === ' ' || e.key === 'Enter';
  btn.addEventListener('keydown', e => { if (isKey(e)) { e.preventDefault(); if (!e.repeat) start(); } });
  btn.addEventListener('keyup', e => { if (isKey(e)) { e.preventDefault(); stop(); } });
  // Screen readers and voice control click without holding: ask in words instead.
  btn.addEventListener('click', e => { if (e.detail === 0 && ask()) finish(); });
}
```

</details>

### 3. Magnetic button

The button leans toward a nearby cursor, and its label leans further, which gives it depth. In the video the pull starts before the cursor touches the button. The label travels about 1.4 times as far as the button.

```text
Make the main call-to-action magnetic. When a mouse comes within 60 px, move the button 28% of the way toward the cursor and move its label a further 40% of that distance. Ease back to rest when the cursor leaves. Measure from a wrapper that never moves, to avoid jitter. Off for touch and reduced motion.
```

<details><summary>Code: magnetic button</summary>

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

### 4. Tab pill glide

One white pill travels between tabs. Its front edge moves first and its back edge catches up, so it stretches across the gap. In the video it arrives in about 300 ms, overshoots a little and is still by about 800 ms.

```text
Use one shared pill behind the selected tab, not a background per tab. When the selection changes, the edge facing the new tab moves first and the opposite edge follows about 100 ms later with a slight overshoot. It must work in both directions. Build it on native radio buttons so arrow keys work.
```

<details><summary>Code: tab pill glide</summary>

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

### 5. Skeleton handoff

The loading shimmer itself reveals the content, with no hard swap. In the video the picture appears first, then the title, then the text, all within about 500 ms, and nothing changes size. The code below does it as one continuous wipe.

```text
When the data arrives, don't swap the skeleton for the content. Let the shimmer band make one last pass that wipes the skeleton away and the real content in, over about 600 ms. Stack both in the same grid cell with matching sizes so nothing shifts. Start the reveal as soon as data arrives. Set aria-busy while loading, and show no skeleton at all if data arrives within 200 ms.
```

<details><summary>Code: skeleton handoff</summary>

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

### 6. Button to progress

The button becomes the progress bar, then turns back. In the video the label fades and the shape widens and thins into a track in about 350 ms. The fill and the percentage start after that. The return is described but not shown.

```text
When the upload starts, morph the button itself into the progress bar: fade the label, then widen and thin the shape into a track over 350 ms. Start the fill only once the track has formed, and show the percentage under its right end. At 100% pause briefly, then morph back into the button showing "Done". On failure, morph back showing "Try again". Drive it from real progress and reserve the space so nothing around it moves.
```

<details><summary>Code: button to progress</summary>

```html
<div class="fx morph" data-state="idle">
  <div class="shell"><span class="fill"></span><button type="button">Upload ↑</button></div>
  <output class="pct"></output>
</div>
```

```css
.morph { --v: 0; display: grid; place-items: center; width: 260px; height: 64px; position: relative; }
.shell { position: relative; overflow: hidden; width: 120px; height: 44px; border-radius: 99px; background: var(--ink);
  transition: width .35s var(--ease-out), height .35s var(--ease-out), background .15s; }
.shell button { position: absolute; inset: 0; width: 100%; border: 0; background: none; color: #fff; font-weight: 600; transition: opacity .15s .15s; }
.fill { position: absolute; inset: 0; border-radius: 99px; background: var(--ink); opacity: 0;
  translate: calc(var(--v) * 1% - 100%); transition: translate .2s linear; }
.pct { position: absolute; right: 0; bottom: 4px; font-size: 12px; opacity: 0; transition: opacity .2s; }
[data-state="busy"] .shell { width: 260px; height: 8px; background: var(--muted); }
[data-state="busy"] .shell button { opacity: 0; transition-delay: 0s; }
[data-state="busy"] .fill { opacity: 1; transition: translate .2s linear, opacity 0s .35s; }  /* after the morph */
[data-state="busy"] .pct { opacity: 1; }
```

```js
// task(report) returns a promise and calls report(0..100) as it goes.
function buttonToProgress(root, task) {
  const btn = root.querySelector('button'), pct = root.querySelector('.pct'), label = btn.textContent;
  const report = v => { root.style.setProperty('--v', v); pct.textContent = Math.round(v) + '%'; };
  const wait = ms => new Promise(r => setTimeout(r, ms));
  btn.addEventListener('click', async () => {
    if (root.dataset.state === 'busy') return;
    report(0); root.dataset.state = 'busy'; btn.setAttribute('aria-disabled', 'true');
    let text = 'Done ✓';
    try { await task(report); report(100); await wait(400); } catch { text = 'Try again'; }
    btn.textContent = text; root.dataset.state = 'idle'; btn.removeAttribute('aria-disabled');
    if (text !== 'Try again') { await wait(1500); btn.textContent = label; }
  });
}
```

</details>

### 7. Origin-aware menu

The menu grows from the button you clicked, not from nowhere. In the video it scales up from about 78% at its top-right corner in about 250 ms, with items appearing top to bottom. It closes the same way in about 200 ms. The trigger stays highlighted while the menu is open.

```text
Make every menu and popover grow from its trigger. Set transform-origin to the corner that touches the trigger, and update it when the menu flips to another side. Open from scale 0.78 to 1 in 280 ms with the items fading in 20 ms apart; close in 180 ms. Keep the trigger highlighted while it is open. Escape closes it and returns focus to the trigger.
```

Radix and Base UI already calculate this corner. In Radix’s dropdown menu, set `transform-origin: var(--radix-dropdown-menu-content-transform-origin)`; in Base UI, `var(--transform-origin)`.

<details><summary>Code: origin-aware menu</summary>

```html
<div class="fx menu">
  <button type="button" aria-expanded="false" aria-controls="m1" aria-label="More actions">•••</button>
  <ul id="m1"><li><button>Rename</button></li><li><button>Duplicate</button></li><li><button>Share link</button></li><li><button>Delete</button></li></ul>
</div>
```

```css
.menu { position: relative; display: inline-block; }
.menu > button { border: 0; border-radius: 8px; padding: 8px 10px; background: #edebf0; }
.menu ul { position: absolute; top: calc(100% + 8px); right: 0; width: 160px; margin: 0; padding: 6px; list-style: none; z-index: 5;
  border-radius: 12px; background: #fff; box-shadow: 0 8px 28px #0002;
  transform-origin: top right;                          /* the corner that touches the trigger */
  scale: .78; opacity: 0; visibility: hidden;
  transition: scale .18s var(--ease-edge), opacity .15s, visibility 0s .18s; }
.menu li { opacity: 0; transition: opacity .1s; }
.menu li button { width: 100%; padding: 8px; border: 0; border-radius: 6px; background: none; text-align: left; }
.menu li button:hover { background: #edebf0; }
[aria-expanded="true"] + ul { scale: 1; opacity: 1; visibility: visible; transition: scale .28s var(--ease-out), opacity .12s; }
[aria-expanded="true"] + ul li { opacity: 1; transition: opacity .16s calc(sibling-index() * 20ms); }
```

```js
function originMenu(root) {
  const trigger = root.querySelector('[aria-expanded]');
  const set = open => trigger.setAttribute('aria-expanded', open);
  trigger.addEventListener('click', () => set(trigger.ariaExpanded !== 'true'));
  root.querySelector('ul').addEventListener('click', () => { set(false); trigger.focus(); });
  root.addEventListener('keydown', e => { if (e.key === 'Escape') { set(false); trigger.focus(); } });
  root.addEventListener('focusout', e => { if (e.relatedTarget && !root.contains(e.relatedTarget)) set(false); });
  document.addEventListener('pointerdown', e => { if (!root.contains(e.target)) set(false); });
}
```

</details>

### 8. Search expand

The icon unrolls into the field and slides aside. In the video the circle widens from its centre in about 400 ms. The placeholder fades in once there is room, and the text cursor is ready straight away.

```text
Collapse search to a round icon button. On click, widen the same shape into the full field over 400 ms while the icon slides to the left end; fade the placeholder in after 140 ms. Focus the input immediately so typing is never lost. Escape clears and collapses it; losing focus collapses it only when empty.
```

<details><summary>Code: search expand</summary>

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

### 9. Velocity tilt

The value bubble swings with how fast you drag. In the video it leans back up to about 40° against the direction of travel. When the drag stops it swings slightly past upright, then settles in about half a second.

```text
Make the slider's value bubble tilt with drag speed, like something hanging from the thumb. It leans away from the direction of travel, up to 40 degrees, pivoting at its pointer. Drive the angle with a spring so it overshoots once and settles when the drag stops. Use smoothed velocity, not position. Stop the animation loop at rest. Keep a native range input.
```

<details><summary>Code: velocity tilt</summary>

```html
<div class="fx tilt"><output></output><input type="range" min="0" max="100" value="20" aria-label="Volume"></div>
```

```css
.tilt { --thumb: 20px; position: relative; width: 260px; padding-top: 44px; }
.tilt input { width: 100%; margin: 0; height: var(--thumb); accent-color: var(--ink); }
.tilt output { position: absolute; top: 0; left: calc(var(--thumb) / 2 + (100% - var(--thumb)) * var(--at));
  padding: 6px 10px; border-radius: 8px; background: var(--ink); color: #fff; font-size: 13px; font-weight: 600;
  translate: -50%; rotate: var(--deg, 0deg); transform-origin: 50% calc(100% + 6px); pointer-events: none; }
```

```js
function velocityTilt(root, { max = 40, gain = .1, stiffness = 260, damping = 15 } = {}) {
  const input = root.querySelector('input'), out = root.querySelector('output');
  const at = () => (input.value - input.min) / (input.max - input.min);
  let raf = 0, then, x = at(), v = 0, deg = 0, spin = 0;
  const paint = () => { root.style.setProperty('--at', at()); out.textContent = input.value; };
  const tick = now => {
    const dt = then ? Math.min((now - then) / 1000, 1 / 30) : 1 / 60; then = now;
    const next = at() * input.offsetWidth;
    v += ((next - x) / dt - v) * .3; x = next;                     // smoothed px per second
    const target = Math.max(-max, Math.min(max, -v * gain));       // lean back, away from travel
    spin += ((target - deg) * stiffness - spin * damping) * dt; deg += spin * dt;
    const rest = Math.abs(v) < 1 && Math.abs(deg) < .1 && Math.abs(spin) < 1;
    root.style.setProperty('--deg', (rest ? 0 : deg) + 'deg');
    raf = rest ? 0 : requestAnimationFrame(tick);
  };
  input.addEventListener('input', () => { paint();
    if (!raf && !calm.matches) { then = 0; raf = requestAnimationFrame(tick); } });
  x *= input.offsetWidth; paint();
}
```

</details>

### 10. Liquid heart

The heart fills like a glass, sloshes, then settles. In the video a wavy red level rises from the tip in about 550 ms while the heart swells slightly. The black outline turns red only when it is nearly full.

```text
When the item is saved, fill the heart outline from the bottom like liquid: a wavy surface rises over about 600 ms, moving sideways as it goes. Swell the icon by about 9% early on. Turn the outline from black to red only as it fills up. Un-saving drains it in 250 ms. Use an SVG clip path and a button with aria-pressed.
```

Give the clip path a different `id` for each heart on a page.

<details><summary>Code: liquid heart</summary>

```html
<button class="fx heart" type="button" aria-pressed="false" aria-label="Save to favourites">
  <svg viewBox="0 0 24 24" width="72" fill="none">
    <clipPath id="heart"><path d="M12 21C12 21 3 14.5 3 8.5A4.6 4.6 0 0 1 12 6.8A4.6 4.6 0 0 1 21 8.5C21 14.5 12 21 12 21Z"/></clipPath>
    <g clip-path="url(#heart)"><g class="level"><path class="wave" d="M-12 0q3-3 6 0t6 0 6 0 6 0 6 0 6 0 6 0 6 0V30H-12Z"/></g></g>
    <path class="line" d="M12 21C12 21 3 14.5 3 8.5A4.6 4.6 0 0 1 12 6.8A4.6 4.6 0 0 1 21 8.5C21 14.5 12 21 12 21Z"/>
  </svg>
</button>
```

```css
.heart { border: 0; background: none; }
.heart .wave { fill: #fb4f52; }
.heart .line { stroke: var(--ink); stroke-width: 1; transition: stroke .15s; }
.heart .level { transform: translateY(23px); transition: transform .25s var(--ease-edge); }
.heart[aria-pressed="true"] .level { transform: translateY(2px); transition: transform .65s cubic-bezier(.4, .3, .5, 1); }
.heart[aria-pressed="true"] .wave { animation: slosh .7s ease-out; }
.heart[aria-pressed="true"] .line { stroke: #d9363c; transition-delay: .5s; }
.heart[aria-pressed="true"] svg { animation: swell .6s var(--ease-out); }
@keyframes slosh { from { transform: translateX(0) scaleY(1.3); } to { transform: translateX(-12px) scaleY(1); } }
@keyframes swell { 30% { scale: 1.09; } }
```

```js
const toggleHeart = b => b.addEventListener('click', () => b.setAttribute('aria-pressed', b.ariaPressed !== 'true'));
```

</details>

## Rules for all ten

- **Motion explains something.** Each of the ten shows where a thing came from, what it became or how far along it is. If it explains nothing, cut it.
- **Parts move at different times.** The leading edge goes first and the trailing edge catches up. This one idea drives the toggle, the pill, the magnetic label and the tilt.
- **One object changes; nothing is swapped.** The button becomes the bar, and the skeleton becomes the card.
- **Leaving is faster than arriving.** Close in about 200 ms what opened in about 300 ms.
- **Interruptible.** A second click mid-motion reverses from where it is and never queues.
- **Input never waits.** The state changes on the click, and the motion follows.
- **Every input works.** Use native controls, visible focus and full keyboard use. Hover effects add to the control and never carry meaning.
- **Reduced motion is respected.** Under `prefers-reduced-motion`, states change at once. Only the hold-to-confirm fill stays, because it shows how long is left.
- **Cheap to draw.** Prefer `transform`, `opacity` and `mask`. Animating size is fine inside one small, isolated control, never on a page section.

## Brief to paste into a new project

Put this in the project’s `AGENTS.md`, `CLAUDE.md` or design notes. Delete the lines you don’t want.

```text
Motion rules for this project
- Never ship a plain fade or slide where one of these fits:
  - Switches: the knob stretches toward its target, then lands round (about 400 ms).
  - Hard-to-undo deletes: press and hold 1.4 s to confirm; letting go early drains the fill.
  - Segmented tabs: one pill glides; its front edge leads and its back edge catches up.
  - Loading cards: the shimmer sweep itself wipes the real content in, with no layout shift.
  - Tasks with measurable progress: the button morphs into the progress bar and back.
  - Menus and popovers: scale from the corner touching the trigger; close faster than open.
  - Compact search: the icon unrolls into the field and slides aside.
- Accents, at most one per screen: magnetic main button, slider bubble that tilts with
  drag speed, heart that fills like liquid.
- Different parts of one object move at different times. Never swap one element for another.
- State changes on input; motion follows and can be interrupted.
- Honour prefers-reduced-motion. Everything works by keyboard and touch.
- Use the project's own colours, radii and easing tokens. Add no animation library
  unless the project already has one.
```

## Check before you ship

- [ ] At quarter speed in the browser’s animation tools, the parts visibly move at different times
- [ ] Clicking twice quickly leaves the right state, with no jump
- [ ] It works with keyboard only, and focus stays visible and in place
- [ ] It works on a phone, with no hover needed
- [ ] With reduced motion on, every state still reads clearly
- [ ] Nothing around the control shifts while it moves
- [ ] Failure has a state too: the upload that fails, the content that never loads

## Source and limits

The ten names and what each one does come from the 39-second video “10 high-craft transitions AI won’t give you unless you ask for them” by Miles Yoon (@milesyoon on Instagram).

- **From the video:** the names, the spoken descriptions and the visible behaviour. Timings were read off its 24 frames per second, so each is good to about 40 ms, and the editor may have changed the speed.
- **Added here:** when to use or skip each one, the general rules, the prompts, the code and the accessibility handling. The video shows no code or settings.
- **Tested:** the code ran in desktop Chromium with mouse, keyboard and reduced motion. Safari, Firefox and real phones are untested. Where `sibling-index()` is missing, menu items appear together instead of one by one.
- **Text in the code** (labels, “Done”, “Try again”) is sample English. Move it to your translation files.
