# High-craft UI transitions playbook

AI coding tools default to a plain fade or slide unless the brief names the motion. This playbook names thirty better ones, each with the job it does, its timing, a prompt to paste and tested code. [Seventeen tips](#seventeen-tips-for-how-motion-feels) then cover how any motion should feel.

## Pick by the job

Building a shop? Look at 21, 23, 25, 26, 27 and 30 first. Use two or three per screen at most. Start with the ones marked Everyday; keep Accent ones for a single key moment.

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
| 11 | Dark mode wipe | People switch theme with a visible control | The theme only follows the system setting | Accent |
| 12 | Number odometer | A total or counter changes while people watch | Numbers change many times a second, or fill a table | Everyday |
| 13 | Text decode | One short headline on a technical or playful brand | Body text, or anything read in a hurry | Accent |
| 14 | Drag lift | People set their own order in a list | The order is automatic, or the list is very long | Everyday |
| 15 | Avatar fan-out | A small group of two to seven people | Bigger groups: show a count that opens a list | Everyday |
| 16 | Toast stack | Several short messages can arrive close together | The message needs an answer: use a dialog | Everyday |
| 17 | Swipe actions | Touch-first lists with one or two quick actions | Desktop tools: show the buttons | Everyday |
| 18 | Checkmark draw | A payment, order or upload has really finished | Small, frequent saves | Accent |
| 19 | Carousel depth | A few visual items to browse for pleasure | People need to compare or scan everything: use a grid | Accent |
| 20 | Delete collapse | One row leaves a list | Many rows leave at once: fade the list | Everyday |
| 21 | Filter reflow | People filter or sort a grid of cards | The grid is reloaded from the server and nearly everything changes | Everyday |
| 22 | Spotlight border | One card in a row should draw the eye, such as the plan you recommend | Touch-first pages, or many cards at once | Accent |
| 23 | Bottom sheet spring | A phone needs room for a few choices: share, filter, pick a size | Desktop: use a menu or a dialog. Long forms: use a page | Everyday |
| 24 | Floating label | A short form with short labels, such as sign-in | Long forms or long labels: put the label above | Everyday |
| 25 | Sticky header shrink | A shop or article has a tall header, and people need the cart or menu while they scroll | The header is already slim | Everyday |
| 26 | Accordion glide | Questions and answers, delivery terms, product details | Most people need most of the text: just show it | Everyday |
| 27 | Badge pop | A cart or notification count goes up | The count changes all the time, or goes down | Everyday |
| 28 | Scroll reveal stagger | A long marketing or story page brings in its parts one by one | Product grids, search results, anything on the first screen | Accent |
| 29 | One-time code hop | People type a short code from a text message or an app | The code has letters or no fixed length | Everyday |
| 30 | Underline sweep | Text tabs above a page or product: details, sizes, reviews | Two to five short options in a box: use the pill, 4 | Everyday |

## The transitions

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

### 11. Dark mode wipe

The new theme spreads out from the switch like ink. In the video a black blot with rounded lobes grows from the switch and covers the page in about 900 ms, with droplets landing ahead of it. Text changes colour exactly where the edge passes. The code draws the blot without the separate droplets.

```text
When the theme changes, reveal the new theme from the switch outward like spreading ink, over about 850 ms. Use the View Transitions API: clip the new page snapshot with a blot shape that starts at the switch and has rounded, uneven lobes. Don't fade colours one by one. Where the API is missing or reduced motion is on, switch at once. Remember the choice, and set it before first paint on the next visit.
```

The page can't be clicked while the ink spreads, so keep it under a second.

<details><summary>Code: dark mode wipe</summary>

```html
<input class="fx switch" id="theme" type="checkbox" role="switch" aria-label="Dark mode">
```

```css
/* Theme colours live in variables on :root and :root[data-theme="dark"]. The switch is styled in 1. */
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

### 12. Number odometer

Each digit rolls into place and never just swaps. In the video the leftmost digit starts first and the others follow about 70 ms apart, so the whole number takes about a second. Digits blur as they roll and fade at the top and bottom of their window.

```text
When this number changes, roll each digit vertically to its new value like an odometer. Start from the left, 60 ms apart, 800 ms each, slowing into place. Roll up for increases and down for decreases. Fade digits at the top and bottom edge. Use tabular figures so the width stays still, format with the user's locale, and expose the final number, not the rolling digits, to screen readers.
```

Call it once with the first value to draw the number without motion. It handles digits 0 to 9 only, so force Latin digits in locales that use others.

<details><summary>Code: number odometer</summary>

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

### 13. Text decode

Letters scramble, then resolve into the headline. In the video pale orange symbols fill the line, turn a stronger orange and settle into black letters from left to right in about 1.2 s.

```text
When the headline changes, decode it: show random symbols in place of every letter, then settle the real letters from left to right over 1.1 s. Colour goes from pale accent to strong accent to text colour as each letter settles. Keep spaces fixed and use a monospace font so nothing jitters. Screen readers get the real text at once and never the symbols. Use it on one short headline, never on body text.
```

<details><summary>Code: text decode</summary>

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

### 14. Drag lift

The card lifts, its shadow grows and the list parts around it. In the video the card rises in about 150 ms, slightly larger and tilted 2 to 3°. The neighbours slide out of the way before it is dropped.

```text
Make this list reorderable by its handles. On grab, lift the row: scale 1.05, rotate 2 degrees, larger shadow, in 180 ms. It then follows the pointer with no lag. Neighbours slide aside in 250 ms as soon as the row passes their middle, so the gap shows where it will land. On drop it settles into the gap. Arrow keys on a focused handle move the row too. A cancelled drag puts everything back.
```

Rows must be the same height. For mixed heights, scrolling lists or dragging between lists, use a drag-and-drop library and copy the look.

<details><summary>Code: drag lift</summary>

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

### 15. Avatar fan-out

Stacked faces spread apart when you start to hover. In the video they move outward from the middle one in about 450 ms, and the face under the cursor grows and rises a little. They close again in about 250 ms.

```text
Show the avatars as an overlapping stack. On hover or keyboard focus, spread them outward from the middle one until none overlap, in 450 ms with a slight overshoot; close in 240 ms. The one under the pointer grows 12% and rises 4 px. Cover the gaps with invisible hit areas so hover doesn't flicker, and reserve the full width so nothing around it moves. Each avatar is a link with the person's name.
```

Set `--i` on each item to its distance from the middle: -2, -1, 0, 1, 2.

<details><summary>Code: avatar fan-out</summary>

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

### 16. Toast stack

Notifications compress into a pile, then expand. In the video each new one slides up from below in about 300 ms. The older ones shrink behind it, 8 px higher, with their text hidden. Hovering spreads them into a readable list in about 450 ms.

```text
Stack notifications instead of listing them. The newest sits in front; older ones sit behind it, each 8 px higher and 5% smaller, with their text hidden. Show at most three. On hover or keyboard focus, spread them into a full list, nearest first. Each leaves after 6 seconds, but time stops for all of them while the pile is open. A toast flying in under the pointer must not count as a hover. Announce them politely to screen readers, and never put the only copy of an important message here.
```

The list must be on the page before the first toast, or screen readers may miss it. On touch screens a tap opens the pile.

<details><summary>Code: toast stack</summary>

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

### 17. Swipe actions

The row slides and the actions stretch out behind it. In the video the buttons start as thin slivers and widen with the finger, and their labels fade in once they fit. Pulling further stretches them beyond their resting size; on release they spring back to it.

```text
Let this row be swiped left to reveal its actions. Tie the buttons' width directly to the drag, starting from nothing, and fade their labels in once there is room. Past the resting width, keep stretching them with resistance. On release, settle open or closed in 350 ms. Vertical scrolling must still work. Tabbing to the actions opens the row and Escape closes it. Offer the same actions somewhere visible too, because swiping is hard to discover.
```

<details><summary>Code: swipe actions</summary>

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

### 18. Checkmark draw

The circle closes, then the tick draws itself. In the video the ring takes about 850 ms and the tick about 350 ms after it. A small swell and one fading ring finish it.

```text
On success, draw the confirmation: a ring closes clockwise from the top in 800 ms, and only then the tick draws in 350 ms, short stroke first. Finish with an 8% swell and one ring that expands and fades. Play it once, for real completions only. Use SVG strokes, and announce the result in text as well.
```

To use it as a loading state, tie the ring to real progress and draw the tick only at 100%.

<details><summary>Code: checkmark draw</summary>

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

### 19. Carousel depth

Side cards shrink and blur while the centre one stays sharp. In the video the neighbours sit at about 77% size, slightly blurred and paler. A click brings one to the front in about 450 ms, sharpening as it arrives.

```text
Give this carousel depth. The centre card is full size and sharp; its neighbours are 77% size, blurred by 2 px, paler and partly tucked behind it. On a click or arrow key, slide, scale and sharpen together over 450 ms. It wraps round without a visible jump. Never move on its own. Mark the current card for screen readers.
```

Blur is costly to draw: keep it to the two visible neighbours. The code needs at least five cards to wrap cleanly.

<details><summary>Code: carousel depth</summary>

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

### 20. Delete collapse

The row folds away and the list closes the gap. In the video the row turns pale red on the click and holds for about 300 ms. It then folds up from its top edge while the rows below rise, in about 550 ms.

```text
When a row is deleted, tint it pale red at once, then fold it away along its top edge while its height closes to zero, in 450 ms, so the rows below rise in the same movement. Never remove it first and let the list jump. Move keyboard focus to the next row's button. If the server refuses the delete, bring the row back and say why. Offer Undo.
```

Pairs well with 2: hold to confirm, then collapse.

<details><summary>Code: delete collapse</summary>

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

### 21. Filter reflow

Every card that stays glides to its new place, so people see what was left out. In the video this takes 500 ms. Filters get pressed a lot, so the code here takes 350.

```text
When the grid is filtered or sorted, don't redraw it in one jump. Measure where each card is, make the change, then let every card that stays glide from its old place to its new one in 350 ms, easing out. New cards fade in from 95% size; removed cards simply go. A second click midway starts from where the cards are right then.
```

The video uses `document.startViewTransition()`. That is less code, but it freezes the page while it runs. This version can be interrupted and also works in browsers without View Transitions. It runs in the shop page of the [collection page playbook](../webshop-collection-page/README.md).

<details><summary>Code: filter reflow</summary>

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

### 22. Spotlight border

A soft light follows the pointer around the edge of a dark card. The card itself stays still.

```text
Give the dark card a 2 px border that lights up where the pointer is. Paint the border as a radial gradient centred on the pointer, in the accent colour, fading to the normal border colour. Set the position with two CSS variables. When the pointer leaves, the light goes out. On touch screens the card just keeps its normal border.
```

The video’s snippet measures from whatever the pointer is over, so the light jumps when it crosses text. This one measures from the card.

<details><summary>Code: spotlight border</summary>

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

### 23. Bottom sheet spring

The sheet shoots up, goes about 5% too far, and settles. The video uses 600 ms and prints its curve on screen, used here as it is.

```text
Open the choices in a sheet from the bottom edge, using a native dialog. It rises in 600 ms with this curve: linear(0, .55 15%, 1.05 40%, .99 65%, 1), so it overshoots once and settles. Extend the sheet's colour below the screen edge so no gap shows during the overshoot. Close in 220 ms with no bounce. Escape, a tap outside and a visible button all close it.
```

The bounce belongs to light choices such as sharing. For a filter or cart that people open all day, use `--ease-out` and 300 ms.

<details><summary>Code: bottom sheet spring</summary>

```html
<button class="open-sheet" type="button">Share</button>
<dialog class="fx bottom-sheet" aria-labelledby="share-title">
  <h3 id="share-title">Share to</h3>
  <button type="button">Copy link</button><button type="button">Message</button><button type="button">Email</button>
  <form method="dialog"><button>Close</button></form>
</dialog>
```

```css
.bottom-sheet { inset: auto 0 0; width: min(100%, 460px); max-width: none; max-height: 80dvh; margin: 0 auto; border: 0; border-radius: 20px 20px 0 0;
  padding: 20px 20px calc(20px + env(safe-area-inset-bottom)); background: #fff; color: var(--ink); box-shadow: 0 60px 0 #fff;      /* fills the gap below while it overshoots */
  translate: 0 calc(100% + 60px); transition: translate .22s var(--ease-edge), display .22s allow-discrete, overlay .22s allow-discrete; }
.bottom-sheet[open] { translate: 0 0; transition: translate .6s linear(0, .55 15%, 1.05 40%, .99 65%, 1), display .6s allow-discrete, overlay .6s allow-discrete; }
@starting-style { .bottom-sheet[open] { translate: 0 calc(100% + 60px); } }
.bottom-sheet::backdrop { background: #0b0a1080; opacity: 0; transition: opacity .22s, display .22s allow-discrete, overlay .22s allow-discrete; }
.bottom-sheet[open]::backdrop { opacity: 1; }
@starting-style { .bottom-sheet[open]::backdrop { opacity: 0; } }
.bottom-sheet h3 { margin: 0 0 8px; }
.bottom-sheet button { width: 100%; min-height: 48px; border: 0; border-radius: 10px; background: none; color: inherit; text-align: left; }
.bottom-sheet form button { margin-top: 8px; background: var(--muted); text-align: center; font-weight: 600; }
.open-sheet { min-height: 44px; padding: 0 20px; border: 0; border-radius: 10px; background: var(--ink); color: #fff; }
```

```js
function bottomSheet(btn, sheet) {
  btn.addEventListener('click', () => sheet.showModal());
  sheet.addEventListener('click', e => { const r = sheet.getBoundingClientRect();      // a tap outside
    if (e.target === sheet && (e.clientY < r.top || e.clientX < r.left || e.clientX > r.right)) sheet.close(); });
}
```

</details>

### 24. Floating label

The label sits in the empty field and moves up to the border when it is needed. The video takes 300 ms and moves it once there is text. Here it moves as soon as the field is active, so it never sits where people are about to type.

```text
Put a real label inside the field. When the field gets focus, holds text or is filled in by the browser, move the label up onto the border at 75% size in 200 ms. Use only CSS: placeholder=" " with :placeholder-shown. The label must never disappear, and it needs 4.5:1 contrast in both places.
```

A label above the field is still the safe default: it is easier to read and can’t be mistaken for text already typed in. See [tip 2 in UX basics](../ux-basics/README.md#2-labels-above-inputs).

<details><summary>Code: floating label</summary>

```html
<div class="fx float"><input id="float-mail" type="email" autocomplete="email" placeholder=" "><label for="float-mail">Email address</label></div>
```

```css
.float { position: relative; width: 260px; max-width: 100%; }
.float input { width: 100%; height: 54px; padding: 0 14px; border: 1px solid #8a8892; border-radius: 10px; background: #fff; color: var(--ink); font: inherit; }
.float label { position: absolute; left: 10px; top: 15px; padding: 0 4px; line-height: 24px; background: #fff; color: #5d5b66; transform-origin: 0 50%; pointer-events: none;
  transition: translate .2s var(--ease-out), scale .2s var(--ease-out), color .2s; }
.float input:focus + label, .float input:not(:placeholder-shown) + label { translate: 0 -27px; scale: .75; color: var(--ink); }
.float input:autofill + label { translate: 0 -27px; scale: .75; color: var(--ink); }
```

</details>

### 25. Sticky header shrink

The header gives its space back as people scroll. It follows the scroll itself, not a clock, so it never runs behind.

```text
Make the header stick to the top and shrink from 96 to 56 px over the first 40 px of scrolling. Tie it to the scroll position with animation-timeline: scroll(), not to a scroll listener. Change only transforms, so the page below doesn't shift. Without support for scroll timelines, show the compact version once the header sticks.
```

The video animates `height` and `font-size`, which makes the browser lay out the page again on every frame. Here the header slides 40 px up behind the edge and only its contents move and scale.

<details><summary>Code: sticky header shrink</summary>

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

### 26. Accordion glide

The answer opens and everything below slides down with it. The video takes 450 ms; 300 is enough for something people open several times.

```text
Build the accordion on native details and summary. Animate the height of the content from 0 to auto in 300 ms with interpolate-size: allow-keywords, so everything below slides along. Turn the arrow at the same time. Let several stay open: closing one automatically moves the text people are reading.
```

With native `details`, the browser’s own page search can find and open closed answers. Browsers without `interpolate-size` open it at once.

<details><summary>Code: accordion glide</summary>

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

### 27. Badge pop

The count springs in, about 10% too big, and settles. The video uses 500 ms and starts from nothing.

```text
When the cart count goes up, pop the badge: from 0 the first time, from 60% after that, to full size in 400 ms with cubic-bezier(.34, 1.56, .64, 1). When it goes down, just change the number. At zero, remove the badge. Put the count in the button's accessible name too, and show 99+ above 99.
```

Goes well with tip 8: the product flies to the cart in an arc, then the badge pops.

<details><summary>Code: badge pop</summary>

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

### 28. Scroll reveal stagger

Each row fades up as it enters the screen. Nobody needs to set delays: rows come in one after the other because they are at different heights.

```text
Fade each row in and move it up 24 px as it enters the screen, tied to the scroll position with animation-timeline: view(), and finished when 60% of the row is visible. CSS only. Without support, or with reduced motion, everything is simply visible. Never use it on the first screen or on lists people search through.
```

The video moves rows 60 px. That much makes quick readers wait for the text, so it is 24 here. Because it is CSS, nothing stays invisible when a script fails.

<details><summary>Code: scroll reveal stagger</summary>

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

### 29. One-time code hop

Each digit fills its box and the highlight hops to the next one.

```text
Show six boxes for the code, but use one real input on top of them, with autocomplete="one-time-code" and inputmode="numeric". Each digit fills its box and the highlighted frame moves on in 120 ms. Pasting, deleting and the phone's own code suggestion must fill all boxes. Check the code when the last digit is in, and if it is wrong, say so and keep it editable.
```

The video uses six separate inputs and moves focus between them. That is why so many code fields break when people paste, delete or tap the phone’s suggestion. One input does all three by itself, and a screen reader reads one field instead of six.

<details><summary>Code: one-time code hop</summary>

```html
<label for="otp">Code from the text message</label>
<div class="fx otp"><i></i><i></i><i></i><i></i><i></i><i></i><b></b><input id="otp" inputmode="numeric" autocomplete="one-time-code" maxlength="6" pattern="[0-9]{6}"></div>
```

```css
.otp { --w: 40px; --g: 8px; position: relative; display: flex; gap: var(--g); width: calc(6 * var(--w) + 5 * var(--g)); margin-top: 8px; overflow: clip; overflow-clip-margin: 4px; }
.otp i { flex: none; width: var(--w); height: 52px; border: 1px solid #8a8892; border-radius: 10px; background: #fff; transition: background .12s; }
.otp i.is-filled { background: #e3f4e9; }
.otp b { position: absolute; inset: 0 auto 0 0; width: var(--w); border: 2px solid var(--ink); border-radius: 10px; opacity: 0; translate: calc(var(--at, 0) * (var(--w) + var(--g))) 0; transition: translate .12s var(--ease-out); }
.otp:focus-within b { opacity: 1; }
.otp input { position: absolute; inset: 0 auto 0 0; width: calc(100% + 60px); padding: 0 0 0 calc((var(--w) - 1ch) / 2); border: 0; outline: 0; background: none; color: var(--ink); caret-color: transparent;
  font: 600 24px/52px ui-monospace, Menlo, Consolas, monospace; letter-spacing: calc(var(--w) + var(--g) - 1ch); }
```

```js
// done(code) runs once the last digit is in.
function codeField(root, done) {
  const input = root.querySelector('input'), boxes = [...root.querySelectorAll('i')]; let sent = '';
  const show = () => { boxes.forEach((b, i) => b.classList.toggle('is-filled', i < input.value.length));
    root.style.setProperty('--at', Math.min(input.selectionStart, boxes.length - 1)); };
  input.removeAttribute('maxlength');                                      // or a pasted "482 917" loses its last digit
  input.addEventListener('input', () => {
    const at = input.value.slice(0, input.selectionStart).replace(/\D/g, '').length;
    input.value = input.value.replace(/\D/g, '').slice(0, boxes.length); input.setSelectionRange(at, at); show();
    if (input.value.length === boxes.length && input.value !== sent) done(input.value);
    sent = input.value;
  });
  for (const type of ['focus', 'click', 'keyup', 'select']) input.addEventListener(type, show);
}
```

</details>

### 30. Underline sweep

The line slides to the new tab. Its front edge leads by 60 ms, so it stretches on the way. In the video this takes 450 ms.

```text
Use one shared underline below the tabs. When the choice changes it slides to the new tab in 350 ms: the edge facing the new tab moves first and the other follows 60 ms later, with no bounce. It works in both directions. The selected tab is also bolder or darker, so it doesn't depend on the line alone.
```

This is 4 with other clothes on: the same HTML and the same `pillTabs()`. Add the class `line` and these styles.

<details><summary>Code: underline sweep</summary>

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

## Seventeen tips for how motion feels

The transitions above say what moves. These say how: they apply to any of the thirty, and to plain menus, lists and dialogs too. **Read 17 first: it decides whether to animate at all.** Tips 1 to 4, 9, 10, 13 and 16 are safe defaults. Keep the rest for moments that deserve some character.

| # | Tip | Do this | Not this | Why |
| --- | --- | --- | --- | --- |
| 1 | Stagger list rows | Rows arrive about 50 ms apart | All rows at once | The list feels alive, and the eye is led down it |
| 2 | Quick dropdowns | Open in 150 to 250 ms; 200 is a good default | 700 ms | Any slower and the interface seems to be thinking |
| 3 | Shorter exits | Leave about 30% faster than you arrived | Exit as slow as the entrance | Nobody wants to watch something leave |
| 4 | Popovers start at 95% | `scale(.95)` plus a fade | Growing from `scale(0)` | It appears in place instead of inflating from a dot |
| 5 | Squash and stretch | The knob stretches while it moves | A rigid knob | It feels physical. This is transition 1 |
| 6 | Anticipation | A tiny wind-up before a big move | It just leaves | It looks thrown, not deleted |
| 7 | Follow-through | The container lands first and its contents catch up | Everything moves as one block | The parts seem to have weight |
| 8 | Move in arcs | Objects that travel follow a curve | A straight line | Straight looks robotic; an arc looks tossed |
| 9 | Ease in and out for moves | Speed up, then slow down | Linear | Linear motion is how you spot a beginner |
| 10 | No bounce on everyday UI | Dialogs and menus arrive and stop | A delete dialog that jiggles | Bounce is for delight, not for decisions |
| 11 | Pulse to confirm | The tick draws and one ring goes out | “Saved” just appears | People feel that it worked |
| 12 | Expand the same element | The card itself grows into the detail | A new panel replaces it | The eye never loses it |
| 13 | Crossfade icons with blur | Old icon shrinks and blurs out as the new one sharpens | A hard swap | A swap looks like a glitch; a blur looks like a morph |
| 14 | Rubber-band past the edge | Resistance, then it springs back | A dead stop | A hard stop feels broken |
| 15 | Reveal with a mask | A wipe uncovers the picture | A plain fade | It makes a real entrance |
| 16 | Stage the focus | Dim and blur everything behind the dialog | Dialog and page compete | If everything is loud, nothing is |
| 17 | The more it’s used, the less it animates | A command menu’s highlight moves instantly | Animating it on every key press | A nice effect once is a delay the hundredth time |

The same video series goes on with Fitts’s law, Hick’s law and the Doherty threshold. Those are about using a screen, not moving things on it, so they are in the [UX basics playbook](../ux-basics/README.md).

### Limits worth keeping

- **1:** stop adding delay after about eight rows. Stagger when a list first appears, not on every sort or filter.
- **6:** a wind-up delays the move, so keep it under 200 ms and use it on one important action, such as Send. The action itself starts on the click.
- **8:** arcs suit things that fly somewhere, such as a product into the cart. Menus, tabs and panels still move straight.
- **9:** linear is still right where it shows real time or progress: progress bars, spinners and the fill in 2.
- **11:** only for a save the person asked for, and only once it has really succeeded. Autosave stays quiet. For a payment or an order, use the bigger transition 18.
- **14:** phones already do this when a page or list scrolls, so never rebuild scrolling for it. Use it on things you drag yourself: a bottom sheet, a photo viewer, a map.
- **15:** run it from CSS, so the picture still shows if a script fails. One per screen, on the picture that matters.
- **16:** only when people must deal with the dialog first. A menu or a toast doesn’t dim the page.
- **17:** anything opened dozens of times a day or driven by the keyboard gets no motion, or under 100 ms.
- **Which easing:** arriving uses `--ease-out`, moving from place to place uses `--ease-edge`, and `--ease-pop` is only for rewards.

### Where the tips and the transitions disagree

The transitions show what different videos do, and they don’t fully agree. The code above keeps each video’s character. In a tool people use all day, follow the tips:

- **7, origin-aware menu** grows from 78% in 280 ms. That is expressive. For an everyday menu use 95%, 200 ms in and 140 ms out, and keep its `transform-origin`.
- **2, 4 and 15** use `--ease-pop`, which overshoots a little. Swap it for `--ease-out` where bounce would feel out of place.
- **23, bottom sheet spring** overshoots, which tip 10 warns about. Keep it for light choices and leave it out for filters, carts and anything serious.
- **4, tab pill glide** stretches its pill. If yours only slides, use `--ease-edge`.
- **4 and 7 again:** tip 17 beats both. If people switch or open them all day long, make the change instant.

### Prompt: review the motion you already have

```text
Review every animation and transition in this project against these rules, list what breaks them, then fix it without changing behaviour:
1. List rows enter about 50 ms apart, with no extra delay after the eighth row.
2. Dropdowns and menus open in 150 to 250 ms.
3. Exits take about 30% less time than entrances.
4. Popovers scale from 0.95 with a fade, never from 0, with transform-origin at the trigger.
5. Switch knobs stretch while they move.
6. One important action may wind up for under 200 ms before it goes.
7. When a card or panel slides in, the container lands first and its contents settle just after.
8. Objects that fly to a target follow an arc.
9. Things moving across the screen ease in and out. Linear only for progress, spinners and timers.
10. No bounce or overshoot on dialogs, menus, forms or anything destructive.
11. A save the person asked for confirms with a drawn tick and one pulse, after it has succeeded.
12. Things that open into a larger view grow from the same element; nothing is swapped for a new panel.
13. Icons that change state crossfade with scale and blur in under 200 ms.
14. Custom drag surfaces resist past their edge and spring back. Leave native scrolling alone.
15. One key picture per screen may be revealed with a wipe.
16. Dialogs that need an answer dim the page behind them.
17. Whatever is used most animates least. Remove motion from command menus, keyboard navigation and other things used dozens of times a day.
Never delay the action itself for an animation, and honour prefers-reduced-motion.
```

<details><summary>Code: tips 1 to 10</summary>

Needs the shared setup above. Tip 5 is transition 1.

```html
<!-- 1 --><ul class="fx cascade"><li>Order 1042</li><li>Order 1041</li><li>Order 1040</li></ul>
<!-- 2, 3, 4: toggle is-open --><div class="fx pop">Newest<br>Price<br>Rating</div>
<!-- 6 --><button class="fx throw" type="button" aria-label="Send"><svg viewBox="0 0 24 24" width="24" fill="currentColor"><path d="M21 3 3 10.5l7 3.5 3.5 7z"/></svg></button>
<!-- 7 --><article class="fx arrive"><div class="pic"></div><b>Halo lamp</b><span>Hand-blown glass</span><span>Warm light</span></article>
<!-- 10 --><dialog class="fx crisp"><b>Delete this file?</b></dialog>
```

```css
/* 1. Rows 50 ms apart; from the eighth on they arrive together, so a long list never keeps people waiting */
.cascade li { animation: row-in .3s var(--ease-out) backwards; animation-delay: calc(min(sibling-index() - 1, 7) * 50ms); }
@keyframes row-in { from { opacity: 0; translate: 0 10px; } }

/* 2, 3, 4. Opens in 200 ms from 95%, leaves about 30% faster */
.pop { --in: .2s; --out: .14s; --from: .95; transform-origin: top; scale: var(--from); opacity: 0; visibility: hidden;
  transition: scale var(--out) var(--ease-edge), opacity var(--out), visibility 0s var(--out); }
.pop.is-open { scale: 1; opacity: 1; visibility: visible; transition: scale var(--in) var(--ease-out), opacity var(--in); }

/* 6. Pull back for 180 ms, then go; a fresh icon fades in afterwards */
.throw.is-sent svg { animation: throw .45s both, throw-back .3s var(--ease-out) .9s forwards; }
@keyframes throw {
  40% { translate: -5px 5px; scale: .88; opacity: 1; animation-timing-function: cubic-bezier(.5, 0, 1, .6); }
  100% { translate: 56px -56px; scale: 1; opacity: 0; }
}
@keyframes throw-back { from { translate: 0; scale: .5; opacity: 0; } to { translate: 0; scale: 1; opacity: 1; } }

/* 7. The card lands first, then its contents, top to bottom */
.arrive { animation: arrive .35s var(--ease-out) backwards; }
.arrive > * { animation: settle .5s var(--ease-out) backwards; animation-delay: calc(sibling-index() * 35ms); }
@keyframes arrive { from { translate: 60px; opacity: 0; } }
@keyframes settle { from { translate: 28px; } }

/* 9. Anything that moves from one place to another on screen */
.moves { transition: translate .3s var(--ease-edge); }

/* 10. A dialog arrives and stops */
.crisp[open] { animation: crisp .2s var(--ease-out); }
@keyframes crisp { from { opacity: 0; scale: .96; } }
```

```js
// 6. Play the throw. Send at once; don't wait for the icon.
const throwIcon = btn => { btn.classList.remove('is-sent'); btn.offsetWidth; btn.classList.add('is-sent'); };

// 8. A copy of el flies to target along an arc. Update the count on the click, not when it lands.
function flyArc(el, target, { lift = 70, ms = 600 } = {}) {
  if (calm.matches) return;
  const a = el.getBoundingClientRect(), b = target.getBoundingClientRect(), ghost = el.cloneNode(true);
  const dx = b.left + b.width / 2 - a.left - a.width / 2, dy = b.top + b.height / 2 - a.top - a.height / 2;
  ghost.removeAttribute('id'); ghost.inert = true; ghost.ariaHidden = 'true';
  Object.assign(ghost.style, { position: 'fixed', left: a.left + 'px', top: a.top + 'px', width: a.width + 'px', height: a.height + 'px',
    margin: 0, zIndex: 99, pointerEvents: 'none' });
  document.body.append(ghost);
  ghost.animate(Array.from({ length: 25 }, (_, i) => {
    const t = i / 24;                                                 // straight line, plus a hump that is highest half-way
    return { translate: `${dx * t}px ${dy * t - lift * 4 * t * (1 - t)}px`, scale: 1 - .6 * t, opacity: t > .85 ? (1 - t) / .15 : 1 };
  }), { duration: ms, easing: 'cubic-bezier(.4, 0, .2, 1)' }).finished.finally(() => ghost.remove());
}
```

</details>

<details><summary>Code: tips 11 to 17</summary>

Needs the shared setup above. Tip 17 needs no code: leave the animation out. The slide for tip 12 uses `layoutId` from the Motion library for React. If your project already has Motion, use that; the code here does it with the browser’s own View Transitions.

```html
<!-- 11 --><button class="fx saved" type="button"><svg viewBox="0 0 16 16" width="16" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m3 8.5 3.5 3.5L13 4.5" pathLength="1"/></svg><span>Save</span></button><span class="live" role="status"></span>
<!-- 12 --><article class="grows"><b>Project brief</b><p>Launch the spring range.</p><div class="more"><div class="pic"></div><p>Photos by Friday, copy by Monday.</p></div></article>
<!-- 13 --><button class="fx swap" type="button" aria-label="Copy link"><svg viewBox="0 0 24 24" width="24" fill="none" stroke="currentColor" stroke-width="2"><rect x="8" y="8" width="12" height="12" rx="2"/><path d="M16 4H6a2 2 0 0 0-2 2v10"/></svg><svg viewBox="0 0 24 24" width="24" fill="none" stroke="#0f7a4f" stroke-width="2.5"><path d="m5 13 4.5 4.5L19 7"/></svg></button>
<!-- 14 --><div class="fx band"><div>One<br>Two<br>Three<br>Four<br>Five<br>Six<br>Seven<br>Eight</div></div>
<!-- 15 --><figure class="fx wipe"><div class="pic"></div><figcaption>New summer range</figcaption></figure>
<!-- 16 --><dialog class="fx staged">Rename project</dialog>
```

```css
/* 11. The button turns green, the tick draws, one ring goes out */
.saved { display: inline-flex; gap: 8px; align-items: center; padding: 12px 24px; border: 0; border-radius: 10px;
  background: var(--ink); color: #fff; font-weight: 600; transition: background .15s; }
.saved svg { display: none; }
.saved.is-saved { background: #0f7a4f; animation: ring .4s var(--ease-out) .3s; }
.saved.is-saved svg { display: block; }
.saved.is-saved path { stroke-dasharray: 1 2; animation: check .2s var(--ease-edge) .1s backwards; }
.live { position: absolute; width: 1px; height: 1px; overflow: hidden; clip-path: inset(50%); }
@keyframes check { from { stroke-dashoffset: 1.01; } }
@keyframes ring { from { box-shadow: 0 0 0 0 #0f7a4f99; } to { box-shadow: 0 0 0 10px #0f7a4f00; } }

/* 12. The browser moves and resizes the same card; its contents keep their shape */
.grows .more { display: none; }
.grows.is-open .more { display: block; }
::view-transition-group(grows) { animation-duration: .3s; animation-timing-function: var(--ease-out); }
::view-transition-old(grows), ::view-transition-new(grows) { height: 100%; object-fit: cover; object-position: top left; }

/* 13. Both icons share one cell; one shrinks and blurs out while the other sharpens */
.swap { display: grid; place-items: center; }
.swap svg { grid-area: 1 / 1; transition: opacity .18s, scale .18s var(--ease-out), filter .18s; }
.swap svg:last-child, .swap.is-on svg:first-child { opacity: 0; scale: .5; filter: blur(4px); }
.swap.is-on svg:last-child { opacity: 1; scale: 1; filter: blur(0); }

/* 14. Springs back when the finger lets go */
.band { overflow: hidden; touch-action: none; cursor: grab; user-select: none; }
.band > * { transition: translate .4s var(--ease-out); }
.band.is-dragging > * { transition: none; }

/* 15. The picture is uncovered from the bottom up, then its caption */
.wipe > * { animation: wipe .5s var(--ease-edge) backwards; }
.wipe > * + * { animation-delay: .15s; }
@keyframes wipe { from { clip-path: inset(100% 0 0 0); } to { clip-path: inset(0); } }

/* 16. Open with showModal(): the page behind steps back */
.staged::backdrop { background: #0b0a1080; backdrop-filter: blur(4px); animation: dim .2s; }
@keyframes dim { from { opacity: 0; } }
```

```js
// 11. Call it when the server has confirmed the save, not on the click.
function markSaved(btn, { text = 'Saved', ms = 1600 } = {}) {
  const label = btn.querySelector('span'), live = btn.nextElementSibling;
  btn.dataset.label ??= label.textContent; clearTimeout(btn.back);
  label.textContent = live.textContent = text; btn.classList.add('is-saved');
  btn.back = setTimeout(() => { label.textContent = btn.dataset.label; live.textContent = ''; btn.classList.remove('is-saved'); }, ms);
}

// 12. change() switches the element between small and large.
function growSame(el, change) {
  if (calm.matches || !document.startViewTransition) return change();
  el.style.viewTransitionName = 'grows';
  document.startViewTransition(change).finished.finally(() => { el.style.viewTransitionName = ''; });
}

// 14. For surfaces you drag yourself. give: 0 is a hard stop, .55 feels like a phone.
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

## Rules for all of them

- **Motion explains something.** Each one shows where a thing came from, what it became or how far along it is. If it explains nothing, cut it.
- **Parts move at different times.** The leading edge goes first and the trailing edge catches up. This one idea drives the toggle, the pill, the magnetic label, the tilt and the rolling digits.
- **One object changes; nothing is swapped.** The button becomes the bar, and the skeleton becomes the card.
- **Leaving is faster than arriving.** Take about 30% off: close in 200 ms what opened in 300 ms.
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
  - Changing totals: each digit rolls to its new value, left to right.
  - Reordering: the row lifts, its shadow grows and the list parts around it.
  - Avatar groups: the stack spreads from the middle on hover or focus.
  - Notifications: they pile up, newest in front, and spread out on hover or focus.
  - Swipe rows: the action buttons widen with the finger.
  - Deleting a row: it folds away while the list closes the gap.
  - Filtering or sorting a grid: the cards that stay glide to their new places.
  - Choices on a phone: a sheet rises from the bottom edge; it closes faster than it opens.
  - Tall headers: they shrink with the scroll, and the page below doesn't shift.
  - Accordions: the text below slides along, built on native details.
  - A cart count that goes up: the badge pops.
  - One-time codes: one real input drawn as boxes, and the highlight hops along.
  - Text tabs: one underline slides, front edge first.
- Accents, at most one per screen: magnetic main button, slider bubble that tilts with
  drag speed, heart that fills like liquid, theme change that spreads like ink, headline
  that decodes, tick that draws itself, carousel with depth, border that lights up under the
  pointer, rows that fade up on scroll (never on the first screen).
- Timing and feel, for everything that moves:
  - Menus and dropdowns open in 150 to 250 ms; exits take about 30% less time.
  - Popovers start at 95% size with a fade, never from 0. List rows enter 50 ms apart.
  - Arrivals ease out; moves across the screen ease in and out; linear only for progress.
  - No bounce on dialogs, menus, forms or anything destructive.
  - Whatever is used most animates least: no motion on command menus or keyboard navigation.
  - A card that opens grows from itself; icons crossfade with a blur; dialogs dim the page.
  - Objects that fly to a target follow an arc; a big send-off may wind up first (under 200 ms).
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
- [ ] Everyday menus open within 250 ms, close faster than they open, and nothing serious bounces
- [ ] Failure has a state too: the upload that fails, the content that never loads

## Source and limits

The names and what each one does come from five short videos:

- **1 to 10:** "10 high-craft transitions AI won't give you unless you ask for them" (39 seconds) by Miles Yoon (@milesyoon on Instagram).
- **11 to 20:** "10 more high-craft transitions AI won't give you unless you ask for them" (46 seconds). A comment shown in the video names @theecommguy as its author.
- **21 to 30:** "AI builds it fast. These 10 transitions will make it feel expensive." (46 seconds). The video doesn’t name its author.
- **Tips 1 to 10:** "10 design tips for better UI/UX" (46 seconds). The video doesn’t name its author.
- **Tips 11 to 17:** "10 design tips for better UI/UX" (50 seconds), whose slides are numbered 11 to 20. It doesn’t name its author either.

What comes from where:

- **From the videos:** the names, the spoken descriptions and the visible behaviour. Timings were read off the frames (24 and 30 per second), so each is good to about 40 ms, and the editor may have changed the speed.
- **Added here:** when to use or skip each one, the general rules, the prompts, the code and the accessibility handling. The first two videos show no code or settings. The two with tips show a few values on screen: 50 ms, 150 to 250 ms, 30% and 0.95. The one behind 21 to 30 shows a short snippet for each. The code here is written anew, and each entry says where and why it differs. The limits, the easing choices and the review prompt in the tips are added here.
- **Tested:** the code ran in desktop Chromium with mouse, keyboard and reduced motion. Safari, Firefox and real phones are untested. Where `sibling-index()` is missing, menu items appear together instead of one by one. Without the View Transitions API, the theme and the card in tip 12 switch at once. Without scroll timelines, 25 goes straight to its compact form and 28 just shows the rows.
- **Text in the code** (labels, “Done”, “Try again”) is sample English. Move it to your translation files.
