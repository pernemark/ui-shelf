# Basics

Rules that hold on every page, whatever you build. Start here.

**[Try them in demo.html](demo.html)** (download it and open it in a browser). [Whole catalogue](../README.md)

## In this section

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| R1 | [Readable line length](#r1-readable-line-length) | 45 to 75 characters | Text across the whole screen | Rule |
| R2 | [Big, close targets (Fitts’s law)](#r2-big-close-targets-fittss-law) | Big targets, close by | Tiny targets, far away | Rule |
| R3 | [Fewer choices (Hick’s law)](#r3-fewer-choices-hicks-law) | Three good choices | Eight equal ones | Rule |
| R4 | [Answer within 400 ms (Doherty threshold)](#r4-answer-within-400-ms-doherty-threshold) | Respond within 400 ms | Wait for the server in silence | Rule |
| R5 | [Visible keyboard focus](#r5-visible-keyboard-focus) | A thick frame around the active control | Removing the outline | Rule |
| R6 | [Contrast in every state](#r6-contrast-in-every-state) | Check hover, disabled and placeholder too | Checking only normal text | Rule |
| R7 | [Used most, animates least](#r7-used-most-animates-least) | A command menu’s highlight moves instantly | Animating it on every key press | Rule |
| R8 | [Ease in and out](#r8-ease-in-and-out) | Speed up, then slow down | Linear | Rule |
| R9 | [Shorter exits](#r9-shorter-exits) | Leave about 30% faster than you arrived | Exit as slow as the entrance | Rule |
| R10 | [Move in arcs](#r10-move-in-arcs) | Objects that travel follow a curve | A straight line | Rule |
| R11 | [Follow-through](#r11-follow-through) | The container lands first and its contents catch up | Everything moves as one block | Rule |

## Shared setup

Copy this once per project. All code in the catalogue builds on it. Change the colours to your own.

```css
:root {
  --ease-out: cubic-bezier(.22, 1, .36, 1);      /* arrivals */
  --ease-edge: cubic-bezier(.4, 0, .2, 1);       /* moves from place to place */
  --ease-pop: cubic-bezier(.34, 1.4, .64, 1);    /* small overshoot, for rewards */
  --ink: #0b0a10; --surface: #f8f6fb; --muted: #e6e4ea; --soft: #edebf0; --line: #8a8892;
  --accent: #1fa74f; --danger: #b3261e; --ok: #0f7a4f;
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

## Reading and reach

### R1. Readable line length

**Do:** 45 to 75 characters. **Don’t:** text across the whole screen. **Why:** long lines make people skim and lose their place.

`65ch` is about 65 characters, inside the comfortable 45 to 75. It applies to running text, not to tables or cards.

```text
Running text is at most about 65 characters wide.
```

<details><summary>Code</summary>

```css
.prose { max-width: 65ch; line-height: 1.6; }
```

</details>

### R2. Big, close targets (Fitts’s law)

**Do:** big targets, close by. **Don’t:** tiny targets, far away. **Why:** faster to hit, fewer misses.

Make the next action big and put it where the hand or pointer already is. Use at least 44 by 44 pixels for touch. A small icon can keep its looks and still have a large area to hit.

```text
Touch targets are at least 44 by 44 pixels, and the next action is close by.
```

<details><summary>Code</summary>

```css
.icon-button { position: relative; width: 24px; height: 24px; padding: 0; border: 0; background: none; }
.icon-button::after { content: ""; position: absolute; inset: -10px; }      /* 24 px to look at, 44 px to hit */
```

</details>

### R3. Fewer choices (Hick’s law)

**Do:** three good choices. **Don’t:** eight equal ones. **Why:** every extra choice slows people down.

Show the two or three choices most people want and put the rest behind “More”. Recommend one where you honestly can. This is about choices that compete, not about hiding things people came to find: a long country list is fine if it can be searched.

```text
Menus lead with the two or three most used choices.
```

<details><summary>Code</summary>

```html
<div class="menu3">
  <button>Share</button><button>Export</button>
  <details><summary>More</summary><button>Duplicate</button><button>Rename</button><button>Move to…</button><button>Archive</button></details>
</div>
```

</details>

### R4. Answer within 400 ms (Doherty threshold)

**Do:** respond within 400 ms. **Don’t:** wait for the server in silence. **Why:** slower than that and it feels broken.

React at once, then let the server catch up. If it fails, put things back and say so. Do this for small, reversible things such as likes, favourites and list order. **Never for payments, orders or deletes:** show that work is going on and wait for the real answer.

If something must take longer than 400 ms, show straight away that it has started.

```text
Every action shows a reaction within 400 ms. Payments, orders and deletes wait for the server.
```

<details><summary>Code</summary>

```js
async function optimistic({ apply, undo, send, failed }) {
  apply();
  try { await send(); } catch { undo(); failed(); }
}
```

</details>

### R5. Visible keyboard focus

**Do:** a thick frame around the active control. **Don’t:** removing the outline. **Why:** people always know where they are.

Never remove the outline without putting something better in its place. The dark line shows on light backgrounds and the white one on dark, so one rule works everywhere. `:focus-visible` keeps it away from mouse clicks.

```text
Keyboard focus is clearly visible everywhere and never hidden behind a sticky bar.
```

<details><summary>Code</summary>

```css
:focus-visible { outline: 3px solid #1f3fd6; outline-offset: 2px; box-shadow: 0 0 0 2px #fff; }
html { scroll-padding-block: 80px; }      /* a sticky bar never covers the focused control */
```

</details>

### R6. Contrast in every state

**Do:** check hover, disabled and placeholder too. **Don’t:** checking only normal text. **Why:** text fades just when it matters.

Text needs a contrast of at least 4.5 to 1, large text and the edges of controls 3 to 1. Check placeholder, hover, focus, error and disabled, and text on pictures. The accessibility rules let disabled buttons off, but people still need to read “Sold out”. On a picture, put a dark layer behind the text and check it against the brightest spot.

```text
Text has a contrast of at least 4.5:1 in every state: placeholder, hover, disabled, error and on pictures.
```

<details><summary>Code</summary>

```css
input::placeholder { color: #6b7280; opacity: 1; }                    /* 4.8 to 1 on white */
.buy { background: var(--ink); color: #fff; }
.buy:hover { background: #33373e; }                                   /* 11.9 to 1 */
.buy:disabled { background: #e5e7eb; color: #4b5563; }                /* 6.1 to 1 */
.on-photo { background: linear-gradient(#0000, #000c); color: #fff; }
```

```js
// contrast('#6b7280', '#ffffff') → 4.83. Put it in a test, so nobody lightens a colour by accident.
function contrast(a, b) {
  const light = hex => { const [r, g, b] = [1, 3, 5].map(i => parseInt(hex.slice(i, i + 2), 16) / 255).map(v => v <= .04045 ? v / 12.92 : ((v + .055) / 1.055) ** 2.4);
    return .2126 * r + .7152 * g + .0722 * b; };
  const [hi, lo] = [light(a), light(b)].sort((x, y) => y - x);
  return Math.round((hi + .05) / (lo + .05) * 100) / 100;
}
```

</details>

## Motion

These hold for everything that moves:

- **Motion explains something.** Each one shows where a thing came from, what it became or how far along it is. If it explains nothing, cut it.
- **Parts move at different times.** The leading edge goes first and the trailing edge catches up. This one idea drives the toggle, the pill, the magnetic label, the tilt and the rolling digits.
- **One object changes; nothing is swapped.** The button becomes the bar, and the skeleton becomes the card.
- **Leaving is faster than arriving.** Take about 30% off: close in 200 ms what opened in 300 ms.
- **Interruptible.** A second click mid-motion reverses from where it is and never queues.
- **Input never waits.** The state changes on the click, and the motion follows.
- **Every input works.** Use native controls, visible focus and full keyboard use. Hover effects add to the control and never carry meaning.
- **Reduced motion is respected.** Under `prefers-reduced-motion`, states change at once. Only the hold-to-confirm fill stays, because it shows how long is left.
- **Cheap to draw.** Prefer `transform`, `opacity` and `mask`. Animating size is fine inside one small, isolated control, never on a page section.

### R7. Used most, animates least

**Do:** a command menu’s highlight moves instantly. **Don’t:** animating it on every key press. **Why:** a nice effect once is a delay the hundredth time.

**This one decides whether to animate at all.** Anything opened dozens of times a day, or driven by the keyboard, gets no motion, or under 100 ms. There is no code: leave the animation out.

```text
Whatever is used most animates least. Remove motion from command menus, keyboard navigation and other things used dozens of times a day.
```

### R8. Ease in and out

**Do:** speed up, then slow down. **Don’t:** linear. **Why:** linear motion is how you spot a beginner.

Arriving uses `--ease-out`, moving from place to place uses `--ease-edge`, and `--ease-pop` is only for rewards. Linear is right where it shows real time or progress: progress bars, spinners and the fill in [Hold to confirm](../buttons/README.md#b5-hold-to-confirm).

```text
Things moving across the screen ease in and out. Linear only for progress, spinners and timers.
```

<details><summary>Code</summary>

```css
/* Anything that moves from one place to another on screen */
.moves { transition: translate .3s var(--ease-edge); }
```

</details>

### R9. Shorter exits

**Do:** leave about 30% faster than you arrived. **Don’t:** exit as slow as the entrance. **Why:** nobody wants to watch something leave.

If something arrives in 300 ms, let it leave in about 200. The code in [Quick dropdowns](../menus/README.md#m2-quick-dropdowns) does this with `--in` and `--out`.

```text
Exits take about 30% less time than entrances.
```

### R10. Move in arcs

**Do:** objects that travel follow a curve. **Don’t:** a straight line. **Why:** straight looks robotic; an arc looks tossed.

For things that fly somewhere, such as a product into the cart. Menus, tabs and panels still move straight. Update the count on the click, not when the picture lands. Goes well with [Badge pop](../status/README.md#s6-badge-pop). In a shop, [Fly to cart](../webshop/README.md#w15-fly-to-cart) uses this code.

```text
Objects that fly to a target follow an arc.
```

<details><summary>Code</summary>

```js
// A copy of el flies to target along an arc. Update the count on the click, not when it lands.
function flyArc(el, target, { lift = 70, ms = 600, end = .4 } = {}) {
  if (calm.matches) return;
  const a = el.getBoundingClientRect(), b = target.getBoundingClientRect(), ghost = el.cloneNode(true);
  const dx = b.left + b.width / 2 - a.left - a.width / 2, dy = b.top + b.height / 2 - a.top - a.height / 2;
  ghost.removeAttribute('id'); ghost.inert = true; ghost.ariaHidden = 'true';
  Object.assign(ghost.style, { position: 'fixed', left: a.left + 'px', top: a.top + 'px', width: a.width + 'px', height: a.height + 'px',
    margin: 0, zIndex: 99, pointerEvents: 'none' });
  document.body.append(ghost);
  ghost.animate(Array.from({ length: 25 }, (_, i) => {
    const t = i / 24;                                                 // straight line, plus a hump that is highest half-way
    return { translate: `${dx * t}px ${dy * t - lift * 4 * t * (1 - t)}px`, scale: 1 - (1 - end) * t, opacity: t > .85 ? (1 - t) / .15 : 1 };
  }), { duration: ms, easing: 'cubic-bezier(.4, 0, .2, 1)' }).finished.finally(() => ghost.remove());
}
```

</details>

### R11. Follow-through

**Do:** the container lands first and its contents catch up. **Don’t:** everything moves as one block. **Why:** the parts seem to have weight.

The container arrives first and what is inside settles just after, a few hundredths of a second apart. For cards and panels that slide in, not for every list.

```text
When a card or panel slides in, the container lands first and its contents settle just after.
```

<details><summary>Code</summary>

```html
<article class="fx arrive"><div class="pic"></div><b>Halo lamp</b><span>Hand-blown glass</span><span>Warm light</span></article>
```

```css
/* The card lands first, then its contents, top to bottom */
.arrive { animation: arrive .35s var(--ease-out) backwards; }
.arrive > * { animation: settle .5s var(--ease-out) backwards; animation-delay: calc(sibling-index() * 35ms); }
@keyframes arrive { from { translate: 60px; opacity: 0; } }
@keyframes settle { from { translate: 28px; } }
```

</details>

## Prompt: review what you already have

```text
Go through this project and check it against these rules. List what breaks them, worst first, with the file and line. Then fix it without changing the look more than needed. Use native HTML controls and put new text in the translation files.
1. Running text is at most about 65 characters wide.
2. Touch targets are at least 44 by 44 pixels, and the next action is close by.
3. Menus lead with the two or three most used choices.
4. Every action shows a reaction within 400 ms. Payments, orders and deletes wait for the server.
5. Keyboard focus is clearly visible everywhere and never hidden behind a sticky bar.
6. Text has a contrast of at least 4.5:1 in every state: placeholder, hover, disabled, error and on pictures.
7. Whatever is used most animates least. Remove motion from command menus, keyboard navigation and other things used dozens of times a day.
8. Things moving across the screen ease in and out. Linear only for progress, spinners and timers.
9. Exits take about 30% less time than entrances.
10. Objects that fly to a target follow an arc.
11. When a card or panel slides in, the container lands first and its contents settle just after.
```

## Check before you ship

- [ ] Tab through the page: can you always see where you are?
- [ ] Check the contrast of placeholder, hover and disabled, not only normal text
- [ ] At quarter speed in the browser’s animation tools, moves speed up and slow down, and exits are shorter than entrances
- [ ] Turn on reduced motion: every state still reads clearly
- [ ] Slow the network down: does every press still react at once?

---

**Basics** · [Buttons and actions](../buttons/README.md) · [Forms and settings](../forms/README.md) · [Navigation](../navigation/README.md) · [Menus and dialogs](../menus/README.md) · [Lists, cards and tables](../lists/README.md) · [Status and feedback](../status/README.md) · [Promo pages](../promo/README.md) · [Webshop](../webshop/README.md)
