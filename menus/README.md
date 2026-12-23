# Menus and dialogs

Things that open on top of the page and go away again.

**[Try them in demo.html](demo.html)** (download it and open it in a browser). [Whole catalogue](../README.md)

## In this section

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| M1 | [Origin-aware menu](#m1-origin-aware-menu) | Any menu or popover opens from a trigger | Full-screen sheets on phones | Everyday |
| M2 | [Quick dropdowns](#m2-quick-dropdowns) | Open in 150 to 250 ms; 200 is a good default | 700 ms | Rule |
| M3 | [Popovers start at 95%](#m3-popovers-start-at-95) | `scale(.95)` plus a fade | Growing from `scale(0)` | Rule |
| M4 | [Stage the focus](#m4-stage-the-focus) | Dim and blur everything behind the dialog | Dialog and page compete | Rule |
| M5 | [No bounce on everyday UI](#m5-no-bounce-on-everyday-ui) | Dialogs and menus arrive and stop | A delete dialog that jiggles | Rule |
| M6 | [Bottom sheet spring](#m6-bottom-sheet-spring) | A phone needs room for a few choices: share, sort, pick a size | Desktop: use a menu or a dialog. Long forms: use a page | Everyday |

The code uses the colours and curves from the [shared setup](../basics/README.md#shared-setup). Copy that once per project.

## The entries

### M1. Origin-aware menu

**Everyday.** Use it when: any menu or popover opens from a trigger. Skip it when: full-screen sheets on phones.

The menu grows from the button you clicked, not from nowhere. In the video it scales up from about 78% at its top-right corner in about 250 ms, with items appearing top to bottom. It closes the same way in about 200 ms. The trigger stays highlighted while the menu is open.

Radix and Base UI already calculate this corner. In Radix’s dropdown menu, set `transform-origin: var(--radix-dropdown-menu-content-transform-origin)`; in Base UI, `var(--transform-origin)`.

This is an expressive menu. For one people open all day, start from 95%, open in 200 ms, close in 140, and keep the `transform-origin`: [Quick dropdowns](#m2-quick-dropdowns), [Popovers start at 95%](#m3-popovers-start-at-95).

```text
Make every menu and popover grow from its trigger. Set transform-origin to the corner that touches the trigger, and update it when the menu flips to another side. Open from scale 0.78 to 1 in 280 ms with the items fading in 20 ms apart; close in 180 ms. Keep the trigger highlighted while it is open. Escape closes it and returns focus to the trigger.
```

<details><summary>Code</summary>

```html
<div class="fx menu">
  <button type="button" aria-expanded="false" aria-controls="more-menu" aria-label="More actions">•••</button>
  <ul id="more-menu"><li><button>Rename</button></li><li><button>Duplicate</button></li><li><button>Share link</button></li><li><button>Delete</button></li></ul>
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

### M2. Quick dropdowns

**Do:** open in 150 to 250 ms; 200 is a good default. **Don’t:** 700 ms. **Why:** any slower and the interface seems to be thinking.

200 ms is a good default. The code opens from 95% size and leaves about 30% faster, so it covers [Shorter exits](../basics/README.md#r9-shorter-exits) and [Popovers start at 95%](#m3-popovers-start-at-95) too. Toggle the class `is-open`.

```text
Dropdowns and menus open in 150 to 250 ms.
```

<details><summary>Code</summary>

```html
<div class="fx pop">Newest<br>Price<br>Rating</div>
```

```css
/* Opens in 200 ms from 95%, leaves about 30% faster */
.pop { --in: .2s; --out: .14s; --from: .95; transform-origin: top; scale: var(--from); opacity: 0; visibility: hidden;
  transition: scale var(--out) var(--ease-edge), opacity var(--out), visibility 0s var(--out); }
.pop.is-open { scale: 1; opacity: 1; visibility: visible; transition: scale var(--in) var(--ease-out), opacity var(--in); }
```

</details>

### M3. Popovers start at 95%

**Do:** `scale(.95)` plus a fade. **Don’t:** growing from `scale(0)`. **Why:** it appears in place instead of inflating from a dot.

The code in [Quick dropdowns](#m2-quick-dropdowns) does this with `--from`. Set `transform-origin` to the side that touches the button, as in [Origin-aware menu](#m1-origin-aware-menu).

```text
Popovers scale from 0.95 with a fade, never from 0, with transform-origin at the trigger.
```

### M4. Stage the focus

**Do:** dim and blur everything behind the dialog. **Don’t:** dialog and page compete. **Why:** if everything is loud, nothing is.

Only when people must deal with the dialog first. A menu or a toast doesn’t dim the page.

```text
Dialogs that need an answer dim the page behind them.
```

<details><summary>Code</summary>

```html
<dialog class="fx staged">Rename project</dialog>
```

```css
/* Open with showModal(): the page behind steps back */
.staged::backdrop { background: #0b0a1080; backdrop-filter: blur(4px); animation: dim .2s; }
@keyframes dim { from { opacity: 0; } }
```

</details>

### M5. No bounce on everyday UI

**Do:** dialogs and menus arrive and stop. **Don’t:** a delete dialog that jiggles. **Why:** bounce is for delight, not for decisions.

A dialog asks people to think. Let it arrive and stop. [Bottom sheet spring](#m6-bottom-sheet-spring) overshoots on purpose, so keep that one for light choices such as sharing.

```text
No bounce or overshoot on dialogs, menus, forms or anything destructive.
```

<details><summary>Code</summary>

```html
<dialog class="fx crisp"><b>Delete this file?</b></dialog>
```

```css
/* A dialog arrives and stops */
.crisp[open] { animation: crisp .2s var(--ease-out); }
@keyframes crisp { from { opacity: 0; scale: .96; } }
```

</details>

### M6. Bottom sheet spring

**Everyday.** Use it when: a phone needs room for a few choices: share, sort, pick a size. Skip it when: desktop: use a menu or a dialog. Long forms: use a page.

The sheet shoots up, goes about 5% too far, and settles. The video uses 600 ms and prints its curve on screen, used here as it is.

The bounce belongs to light choices such as sharing. For a filter or cart that people open all day, use `--ease-out` and 300 ms.

```text
Open the choices in a sheet from the bottom edge, using a native dialog. It rises in 600 ms with this curve: linear(0, .55 15%, 1.05 40%, .99 65%, 1), so it overshoots once and settles. Extend the sheet's colour below the screen edge so no gap shows during the overshoot. Close in 220 ms with no bounce. Escape, a tap outside and a visible button all close it.
```

<details><summary>Code</summary>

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

## Prompt: review what you already have

```text
Go through this project and check it against these rules. List what breaks them, worst first, with the file and line. Then fix it without changing the look more than needed. Use native HTML controls and put new text in the translation files.
1. Dropdowns and menus open in 150 to 250 ms.
2. Popovers scale from 0.95 with a fade, never from 0, with transform-origin at the trigger.
3. Dialogs that need an answer dim the page behind them.
4. No bounce or overshoot on dialogs, menus, forms or anything destructive.
```

## Check before you ship

- [ ] Everything closes with Escape, and focus goes back to the button that opened it
- [ ] Everyday menus open within 250 ms and close faster
- [ ] Nothing serious bounces
- [ ] Open it near each edge of a phone screen

---

[Basics](../basics/README.md) · [Buttons and actions](../buttons/README.md) · [Forms and settings](../forms/README.md) · [Navigation](../navigation/README.md) · **Menus and dialogs** · [Lists, cards and tables](../lists/README.md) · [Status and feedback](../status/README.md) · [Promo pages](../promo/README.md) · [Webshop](../webshop/README.md)
