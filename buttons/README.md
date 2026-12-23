# Buttons and actions

Anything people press to make something happen: save, send, delete, like.

**[Try them in demo.html](demo.html)** (download it and open it in a browser). [Whole catalogue](../README.md)

## In this section

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| B1 | [Main button in one spot](#b1-main-button-in-one-spot) | Same place on every step | It moves with the content | Rule |
| B2 | [Buttons say what happens](#b2-buttons-say-what-happens) | “Cancel subscription”, “Download size guide” | “OK”, “Click here” | Rule |
| B3 | [Separate destructive actions](#b3-separate-destructive-actions) | Delete far from Save, and quieter | Delete next to Save | Rule |
| B4 | [Explain disabled buttons](#b4-explain-disabled-buttons) | “Accept the terms to continue” | A grey button and silence | Rule |
| B5 | [Hold to confirm](#b5-hold-to-confirm) | A delete is hard to undo | Undo is possible: offer Undo instead | Everyday |
| B6 | [Button to progress](#b6-button-to-progress) | One button starts a task with real progress | Progress can’t be measured | Everyday |
| B7 | [Pulse to confirm](#b7-pulse-to-confirm) | The tick draws and one ring goes out | “Saved” just appears | Rule |
| B8 | [Crossfade icons with blur](#b8-crossfade-icons-with-blur) | Old icon shrinks and blurs out as the new one sharpens | A hard swap | Rule |
| B9 | [Anticipation](#b9-anticipation) | A tiny wind-up before a big move | It just leaves | Rule |
| B10 | [Liquid heart](#b10-liquid-heart) | Saving or liking is a moment to reward | The icon repeats down a long list | Accent |
| B11 | [Button morph](#b11-button-morph) | One press starts something that takes a moment: add to cart, save, send | You know how far along it is: use [Button to progress](#b6-button-to-progress). It takes over ten seconds: say what is happening | Everyday |

The code uses the colours and curves from the [shared setup](../basics/README.md#shared-setup). Copy that once per project.

## The rules

### B1. Main button in one spot

**Do:** same place on every step. **Don’t:** it moves with the content. **Why:** thumbs remember places fast.

Keep it at the bottom of the screen on every step, full width on a phone. Leave room for the phone’s own bar, and make sure the last field can still scroll clear of it.

```text
The main button sits in the same place on every step of a flow.
```

<details><summary>Code</summary>

```css
.cta-bar { position: sticky; bottom: 0; padding: 12px 16px calc(12px + env(safe-area-inset-bottom)); background: #fff; border-top: 1px solid #0001; }
.cta-bar button { width: 100%; min-height: 48px; border: 0; border-radius: 10px; background: var(--ink); color: #fff; font: inherit; font-weight: 600; }
```

</details>

### B2. Buttons say what happens

**Do:** “Cancel subscription”, “Download size guide”. **Don’t:** “OK”, “Click here”. **Why:** clear without reading the rest.

Use a verb and a thing. It matters most when the thing itself is called cancel: “Cancel” and “OK” under “Cancel your subscription?” can mean either. Links work the same way, because many people with a screen reader jump from link to link.

```text
Buttons and links say what happens. No "OK", "Submit" or "Click here".
```

<details><summary>Code</summary>

```html
<b>Cancel your subscription?</b>
<p>The delivery on the 14th will not be sent.</p>
<button>Keep subscription</button> <button>Cancel subscription</button>
<a href="/size-guide.pdf">Download size guide (PDF)</a>
```

</details>

### B3. Separate destructive actions

**Do:** delete far from Save, and quieter. **Don’t:** delete next to Save. **Why:** slips happen between neighbours.

Put Delete at the other end and make it plain text, so only Save looks like the main button. Distance prevents slips. It doesn’t replace a way back, so also offer Undo, or [Hold to confirm](#b5-hold-to-confirm).

```text
Destructive buttons are away from the main button and look quieter.
```

<details><summary>Code</summary>

```html
<div class="actions"><button class="delete" type="button">Delete</button><button class="save">Save</button></div>
```

```css
.actions { display: flex; justify-content: space-between; align-items: center; gap: 24px; }
.actions button { min-height: 44px; padding: 0 20px; border: 0; border-radius: 10px; font: inherit; font-weight: 600; }
.actions .save { background: var(--ink); color: #fff; }
.actions .delete { padding: 0 8px; background: none; color: var(--danger); }
```

</details>

### B4. Explain disabled buttons

**Do:** “Accept the terms to continue”. **Don’t:** a grey button and silence. **Why:** people stop guessing.

Show the reason next to the button. The video uses `disabled`, but the keyboard skips such a button, so some people never hear the reason. `aria-disabled` keeps it reachable, and a press can point to what is missing.

On short forms it is often better to leave the button on and explain what is missing when it is pressed, as in [Errors explain the fix](../forms/README.md#f4-errors-explain-the-fix).

```text
A button that can't be used yet says why, and the keyboard can reach it.
```

<details><summary>Code</summary>

```html
<label><input type="checkbox" id="terms"> I agree to the terms</label>
<button class="go" aria-describedby="why">Continue</button>
<p id="why" role="status"></p>
```

```css
.go[aria-disabled="true"] { background: var(--soft); color: #5d5b66; cursor: not-allowed; }
```

```js
// missing() returns the reason in words, or '' when all is well. field is where to send people.
function explainDisabled(btn, missing, field) {
  const why = document.getElementById(btn.getAttribute('aria-describedby'));
  const update = () => { why.textContent = missing(); btn.setAttribute('aria-disabled', String(!!missing())); };
  field.addEventListener('change', update);
  btn.addEventListener('click', e => { if (missing()) { e.preventDefault(); field.focus(); } });
  update();
}
```

</details>

## Motion

### B5. Hold to confirm

**Everyday.** Use it when: a delete is hard to undo. Skip it when: undo is possible: offer Undo instead.

A pale red fill crosses the button while it is held. Let go early and it drains back; hold to the end and the button turns solid red. In the video the hold lasts about 1.4 s and the drain takes under 500 ms. The button also shrinks slightly while pressed.

The pop at the end overshoots a little. Use `--ease-out` where bounce would feel out of place.

```text
Replace the delete confirmation dialog with a hold-to-confirm button. Holding fills it left to right, linearly, over 1.4 s; releasing early drains it in 450 ms and does nothing. On completion it turns solid red with a small pop. Support holding Space or Enter. A click from a screen reader or voice control, which cannot hold, gets a written confirmation instead.
```

<details><summary>Code</summary>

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

### B6. Button to progress

**Everyday.** Use it when: one button starts a task with real progress. Skip it when: progress can’t be measured.

The button becomes the progress bar, then turns back. In the video the label fades and the shape widens and thins into a track in about 350 ms. The fill and the percentage start after that. The return is described but not shown.

No percentage to show, only a short wait? Use [Button morph](#b11-button-morph).

```text
When the upload starts, morph the button itself into the progress bar: fade the label, then widen and thin the shape into a track over 350 ms. Start the fill only once the track has formed, and show the percentage under its right end. At 100% pause briefly, then morph back into the button showing "Done". On failure, morph back showing "Try again". Drive it from real progress and reserve the space so nothing around it moves.
```

<details><summary>Code</summary>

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

### B7. Pulse to confirm

**Do:** the tick draws and one ring goes out. **Don’t:** “Saved” just appears. **Why:** people feel that it worked.

Only for a save the person asked for, and only once it has really succeeded. Autosave stays quiet. For a payment or an order, use the bigger [Checkmark draw](../status/README.md#s8-checkmark-draw).

```text
A save the person asked for confirms with a drawn tick and one pulse, after it has succeeded.
```

<details><summary>Code</summary>

```html
<button class="fx saved" type="button"><svg viewBox="0 0 16 16" width="16" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="m3 8.5 3.5 3.5L13 4.5" pathLength="1"/></svg><span>Save</span></button><span class="live" role="status"></span>
```

```css
/* The button turns green, the tick draws, one ring goes out */
.saved { display: inline-flex; gap: 8px; align-items: center; padding: 12px 24px; border: 0; border-radius: 10px;
  background: var(--ink); color: #fff; font-weight: 600; transition: background .15s; }
.saved svg { display: none; }
.saved.is-saved { background: #0f7a4f; animation: ring .4s var(--ease-out) .3s; }
.saved.is-saved svg { display: block; }
.saved.is-saved path { stroke-dasharray: 1 2; animation: check .2s var(--ease-edge) .1s backwards; }
.live { position: absolute; width: 1px; height: 1px; overflow: hidden; clip-path: inset(50%); }
@keyframes check { from { stroke-dashoffset: 1.01; } }
@keyframes ring { from { box-shadow: 0 0 0 0 #0f7a4f99; } to { box-shadow: 0 0 0 10px #0f7a4f00; } }
```

```js
// Call it when the server has confirmed the save, not on the click.
function markSaved(btn, { text = 'Saved', ms = 1600 } = {}) {
  const label = btn.querySelector('span'), live = btn.nextElementSibling;
  btn.dataset.label ??= label.textContent; clearTimeout(btn.back);
  label.textContent = live.textContent = text; btn.classList.add('is-saved');
  btn.back = setTimeout(() => { label.textContent = btn.dataset.label; live.textContent = ''; btn.classList.remove('is-saved'); }, ms);
}
```

</details>

### B8. Crossfade icons with blur

**Do:** old icon shrinks and blurs out as the new one sharpens. **Don’t:** a hard swap. **Why:** a swap looks like a glitch; a blur looks like a morph.

For small icons that change state: copy and copied, play and pause, menu and close.

```text
Icons that change state crossfade with scale and blur in under 200 ms.
```

<details><summary>Code</summary>

```html
<button class="fx swap" type="button" aria-label="Copy link"><svg viewBox="0 0 24 24" width="24" fill="none" stroke="currentColor" stroke-width="2"><rect x="8" y="8" width="12" height="12" rx="2"/><path d="M16 4H6a2 2 0 0 0-2 2v10"/></svg><svg viewBox="0 0 24 24" width="24" fill="none" stroke="#0f7a4f" stroke-width="2.5"><path d="m5 13 4.5 4.5L19 7"/></svg></button>
```

```css
/* Both icons share one cell; one shrinks and blurs out while the other sharpens */
.swap { display: grid; place-items: center; }
.swap svg { grid-area: 1 / 1; transition: opacity .18s, scale .18s var(--ease-out), filter .18s; }
.swap svg:last-child, .swap.is-on svg:first-child { opacity: 0; scale: .5; filter: blur(4px); }
.swap.is-on svg:last-child { opacity: 1; scale: 1; filter: blur(0); }
```

</details>

### B9. Anticipation

**Do:** a tiny wind-up before a big move. **Don’t:** it just leaves. **Why:** it looks thrown, not deleted.

Keep the wind-up under 200 ms and use it on one important action, such as Send. The action itself starts on the click; only the picture waits.

```text
One important action may wind up for under 200 ms before it goes.
```

<details><summary>Code</summary>

```html
<button class="fx throw" type="button" aria-label="Send"><svg viewBox="0 0 24 24" width="24" fill="currentColor"><path d="M21 3 3 10.5l7 3.5 3.5 7z"/></svg></button>
```

```css
/* Pull back for 180 ms, then go; a fresh icon fades in afterwards */
.throw.is-sent svg { animation: throw .45s both, throw-back .3s var(--ease-out) .9s forwards; }
@keyframes throw {
  40% { translate: -5px 5px; scale: .88; opacity: 1; animation-timing-function: cubic-bezier(.5, 0, 1, .6); }
  100% { translate: 56px -56px; scale: 1; opacity: 0; }
}
@keyframes throw-back { from { translate: 0; scale: .5; opacity: 0; } to { translate: 0; scale: 1; opacity: 1; } }
```

```js
// Play the throw. Send at once; don't wait for the icon.
const throwIcon = btn => { btn.classList.remove('is-sent'); btn.offsetWidth; btn.classList.add('is-sent'); };
```

</details>

### B10. Liquid heart

**Accent.** Use it when: saving or liking is a moment to reward. Skip it when: the icon repeats down a long list.

The heart fills like a glass, sloshes, then settles. In the video a wavy red level rises from the tip in about 550 ms while the heart swells slightly. The black outline turns red only when it is nearly full.

Give the clip path a different `id` for each heart on a page.

On a product card, the smaller [Wishlist heart](../webshop/README.md#w14-wishlist-heart) fits better.

```text
When the item is saved, fill the heart outline from the bottom like liquid: a wavy surface rises over about 600 ms, moving sideways as it goes. Swell the icon by about 9% early on. Turn the outline from black to red only as it fills up. Un-saving drains it in 250 ms. Use an SVG clip path and a button with aria-pressed.
```

<details><summary>Code</summary>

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

### B11. Button morph

**Everyday.** Use it when: one press starts something that takes a moment: add to cart, save, send. Skip it when: you know how far along it is: use [Button to progress](#b6-button-to-progress). It takes over ten seconds: say what is happening.

The button shrinks to a circle with a spinner, then grows back in green with a tick and the result. In the video it shrinks in about 300 ms, the tick comes before the words, and the wait is about a second. While it is a circle, a second press does nothing, so nobody orders twice.

The spinner stays for at least 600 ms, so a quick answer doesn’t flicker. If it fails, the button says so and can be pressed again. The server should ignore doubles too.

```text
When this button starts a request, let it show the wait itself. The label fades, the button shrinks to a circle with a spinner in 350 ms, and further presses do nothing. On success it grows back, turns green and shows a tick with what happened, such as "Added to cart", then returns to normal after 2.5 seconds. On failure it grows back with "Couldn't add it. Try again". Keep its space so nothing around it moves, keep the focus on it, and announce each step to screen readers.
```

<details><summary>Code</summary>

```html
<div class="fx loads">
  <button type="button"><span>Add to cart</span></button>
  <span class="says" role="status"></span>
</div>
```

```css
.loads { position: relative; width: 100%; max-width: 280px; height: 48px; }      /* keeps its place while the button shrinks */
.loads button { position: relative; display: block; width: 100%; height: 100%; margin: auto; padding: 0; overflow: hidden; border: 0; border-radius: 99px;
  background: var(--ink); color: #fff; font: inherit; font-weight: 600; white-space: nowrap; cursor: pointer; transition: width .35s var(--ease-edge), background .25s; }
.loads button span { transition: opacity .2s .15s; }
.loads button::after { content: ""; position: absolute; inset: 0; width: 20px; height: 20px; margin: auto; border: 3px solid #fff5; border-top-color: #fff; border-radius: 50%; opacity: 0; transition: opacity .15s; }
.loads[data-state="busy"] button { width: 48px; }
.loads[data-state="busy"] button span { opacity: 0; transition: opacity .1s; }
.loads[data-state="busy"] button::after { opacity: 1; animation: load-turn .8s linear infinite; }
.loads[data-state="done"] button { background: var(--ok); }
.loads[data-state="done"] button span::before { content: "✓ " / ""; }
.loads .says { position: absolute; width: 1px; height: 1px; overflow: hidden; clip-path: inset(50%); }
@keyframes load-turn { to { rotate: 1turn; } }
```

```js
// work() returns a promise. The result is true when it went well.
async function loadInside(box, work, { busy = 'Adding…', done = 'Added to cart', failed = 'Couldn’t add it. Try again', rest = 2500 } = {}) {
  if (box.dataset.state === 'busy') return false;                       // a second press changes nothing
  const label = box.querySelector('button span'), says = box.querySelector('.says'), first = box.dataset.label ??= label.textContent;
  const show = (state, text) => { box.dataset.state = state; label.textContent = text || first; says.textContent = text; };
  clearTimeout(box.timer); box.dataset.state = 'busy'; says.textContent = busy;
  try { await Promise.all([work(), new Promise(r => setTimeout(r, 600))]); }
  catch { show('failed', failed); return false; }
  show('done', done); box.timer = setTimeout(() => show('idle', ''), rest);
  return true;
}
```

</details>

## Prompt: review what you already have

```text
Go through this project and check it against these rules. List what breaks them, worst first, with the file and line. Then fix it without changing the look more than needed. Use native HTML controls and put new text in the translation files.
1. The main button sits in the same place on every step of a flow.
2. Buttons and links say what happens. No "OK", "Submit" or "Click here".
3. Destructive buttons are away from the main button and look quieter.
4. A button that can't be used yet says why, and the keyboard can reach it.
5. A save the person asked for confirms with a drawn tick and one pulse, after it has succeeded.
6. Icons that change state crossfade with scale and blur in under 200 ms.
7. One important action may wind up for under 200 ms before it goes.
```

## Check before you ship

- [ ] Every button says what happens, also when you read it on its own
- [ ] On a slow connection, press every button that sends something twice: it is sent once
- [ ] Click twice quickly: nothing is sent twice and nothing jumps
- [ ] Go through every step on a phone: the main button hasn’t moved
- [ ] Make the request fail: the button says so and works again
- [ ] Hold to confirm works with the keyboard, and a screen reader gets another way

---

[Basics](../basics/README.md) · **Buttons and actions** · [Forms and settings](../forms/README.md) · [Navigation](../navigation/README.md) · [Menus and dialogs](../menus/README.md) · [Lists, cards and tables](../lists/README.md) · [Status and feedback](../status/README.md) · [Promo pages](../promo/README.md) · [Webshop](../webshop/README.md)
