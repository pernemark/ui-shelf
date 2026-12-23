# UX basics playbook

Thirteen small things that make any website or app easier to use. None of them needs a redesign. Each one says what to do, where it goes wrong, and gives tested code.

Try them side by side in [demo.html](demo.html) (download it and open it in a browser). For how things should move, see the [UI transitions playbook](../ui-transitions/README.md). For shop pages, see the [collection page playbook](../webshop-collection-page/README.md).

## The thirteen

| # | Tip | Do this | Not this | Why |
| --- | --- | --- | --- | --- |
| 1 | Main button in one spot | Same place on every step | It moves with the content | Thumbs remember places fast |
| 2 | Labels above inputs | A visible label that stays | A placeholder as the label | Placeholders vanish as soon as you type |
| 3 | Errors explain the fix | “Enter a valid email, like name@example.com” | “Invalid input” | People know what to change |
| 4 | Keep the scroll position | Back returns to the same row | Back jumps to the top | Nobody has to find their place again |
| 5 | Show progress | “Step 2 of 3” and a bar | A form with no end in sight | Less worry, fewer people give up |
| 6 | Obvious selected state | Check mark and border | Colour alone | Clear for colour-blind people too |
| 7 | Separate destructive actions | Delete far from Save, and quieter | Delete next to Save | Slips happen between neighbours |
| 8 | Empty states teach | Say what to do next | “No results” | A dead end becomes a next step |
| 9 | Explain disabled buttons | “Accept the terms to continue” | A grey button and silence | People stop guessing |
| 10 | Readable line length | 45 to 75 characters | Text across the whole screen | Long lines make people skim and lose their place |
| 11 | Fitts’s law | Big targets, close by | Tiny targets, far away | Faster to hit, fewer misses |
| 12 | Hick’s law | Three good choices | Eight equal ones | Every extra choice slows people down |
| 13 | Doherty threshold | Respond within 400 ms | Wait for the server in silence | Slower than that and it feels broken |

**Short on time?** Do 2, 3 and 9 on every form, then 7 wherever something can be deleted.

## How to do each one

The code uses these colours. Swap in your own.

```css
:root { --ink: #0b0a10; --line: #8a8892; --soft: #edebf0; --danger: #b3261e; --ok: #0f7a4f; }
```

### 1. Main button in one spot

Keep it at the bottom of the screen on every step, full width on a phone. Leave room for the phone’s own bar, and make sure the last field can still scroll clear of it.

```css
.cta-bar { position: sticky; bottom: 0; padding: 12px 16px calc(12px + env(safe-area-inset-bottom)); background: #fff; border-top: 1px solid #0001; }
.cta-bar button { width: 100%; min-height: 48px; border: 0; border-radius: 10px; background: var(--ink); color: #fff; font: inherit; font-weight: 600; }
```

### 2. Labels above inputs

A placeholder may show an example, never the name of the field. The right `type` and `autocomplete` bring up the right keyboard and fill the field in for people.

```html
<label for="email">Email</label>
<input id="email" name="email" type="email" autocomplete="email" required>
```

### 3. Errors explain the fix

Say what is wrong and show an example, next to the field. Check when people leave the field, not while they are still typing. Once it is marked wrong, clear the message as soon as it is right. Never empty what they typed.

Browsers accept `sam@example` as an email address, which is why the field has a `pattern`.

```html
<form class="signup">
  <label for="mail">Email</label>
  <input id="mail" name="mail" type="email" autocomplete="email" pattern=".+@.+\..+" required aria-describedby="mail-error">
  <p class="error" id="mail-error" role="alert"></p>
  <button>Sign up</button>
</form>
```

```css
[aria-invalid="true"] { border-color: var(--danger); box-shadow: 0 0 0 1px var(--danger); }
.error { margin: 4px 0 0; min-height: 1.5em; color: var(--danger); font-size: 14px; }
```

```js
// messages: { mail: { valueMissing: '…', patternMismatch: '…' } }, keys from the browser's ValidityState
function explainErrors(form, messages) {
  const fields = [...form.querySelectorAll('input[aria-describedby]')];
  const check = input => {
    const mine = messages[input.name] ?? {}, why = Object.keys(mine).find(k => input.validity[k]);
    const text = input.validity.valid ? '' : mine[why] ?? input.validationMessage;
    document.getElementById(input.getAttribute('aria-describedby')).textContent = text;
    input.setAttribute('aria-invalid', String(!!text));
    return !text;
  };
  form.noValidate = true;                                       // our words instead of the browser's bubble
  fields.forEach(f => {
    f.addEventListener('blur', () => f.value && check(f));
    f.addEventListener('input', () => f.getAttribute('aria-invalid') === 'true' && check(f));
  });
  form.addEventListener('submit', e => {
    const wrong = fields.filter(f => !check(f));
    if (wrong.length) { e.preventDefault(); wrong[0].focus(); }
  });
}
```

### 4. Keep the scroll position

Browsers already do this on ordinary pages, so first make sure nothing breaks it: use real links, and don’t scroll to the top by script. You only need code when the list is filled in by JavaScript after the page has loaded.

```js
// Call restoreScroll(promise) with the promise that resolves when the list is on the page.
const spot = 'scroll:' + location.pathname + location.search;     // one position per page
addEventListener('pagehide', () => sessionStorage.setItem(spot, scrollY));
async function restoreScroll(ready) {
  await ready;
  if (performance.getEntriesByType('navigation')[0]?.type === 'back_forward') scrollTo(0, sessionStorage.getItem(spot) ?? 0);
}
```

The snippet in the video is shorter, but it shares one position between all pages and also uses it on fresh visits. A new page could then open halfway down.

### 5. Show progress

Give the number in words and as a bar, and name the step. Count honestly: if a step can be added on the way, don’t promise three.

```html
<p id="step">Step 2 of 3: Payment</p>
<progress value="2" max="3" aria-labelledby="step"></progress>
```

### 6. Obvious selected state

Two signals at least: a check mark and a thicker border. Build it on real radio buttons, so the keyboard and screen readers work by themselves. The thicker border is drawn inside, so nothing jumps.

```html
<fieldset class="options"><legend>Choose a plan</legend>
  <label><input type="radio" name="plan" value="month">Monthly</label>
  <label><input type="radio" name="plan" value="weeks" checked>Every 2 weeks</label>
  <label><input type="radio" name="plan" value="once">One time</label>
</fieldset>
```

```css
.options { display: grid; gap: 8px; margin: 0; padding: 0; border: 0; }
.options label { display: flex; flex-direction: row-reverse; justify-content: space-between; align-items: center; min-height: 44px; padding: 0 12px;
  border: 1px solid var(--line); border-radius: 10px; cursor: pointer; }
.options input { appearance: none; display: grid; place-items: center; width: 22px; height: 22px; margin: 0; border: 1px solid var(--line); border-radius: 50%; }
.options input:checked { border-color: var(--ink); background: var(--ink); }
.options input:checked::before { content: "✓"; color: #fff; font-size: 14px; line-height: 1; }
.options label:has(:checked) { border-color: var(--ink); box-shadow: inset 0 0 0 2px var(--ink); font-weight: 600; }
.options label:has(:focus-visible) { outline: 3px solid #4c6fff; outline-offset: 2px; }
```

### 7. Separate destructive actions

Put Delete at the other end and make it plain text, so only Save looks like the main button. Distance prevents slips. It doesn’t replace a way back, so also offer Undo, or [hold to confirm](../ui-transitions/README.md#2-hold-to-confirm).

```html
<div class="actions"><button class="delete" type="button">Delete</button><button class="save">Save</button></div>
```

```css
.actions { display: flex; justify-content: space-between; align-items: center; gap: 24px; }
.actions button { min-height: 44px; padding: 0 20px; border: 0; border-radius: 10px; font: inherit; font-weight: 600; }
.actions .save { background: var(--ink); color: #fff; }
.actions .delete { padding: 0 8px; background: none; color: var(--danger); }
```

### 8. Empty states teach

Repeat what they searched for, suggest one thing to try, and link to something that works. A list that is empty because it is new needs other words: say what will appear there and give the button that adds the first one.

```html
<div class="empty" role="status">
  <b>No matches for “vegan cookies”</b>
  <p>Try a shorter search, or browse:</p>
  <a href="/snacks">Snacks</a> <a href="/best-sellers">Best sellers</a>
</div>
```

### 9. Explain disabled buttons

Show the reason next to the button. The video uses `disabled`, but the keyboard skips such a button, so some people never hear the reason. `aria-disabled` keeps it reachable, and a press can point to what is missing.

On short forms it is often better to leave the button on and explain what is missing when it is pressed, as in 3.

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

### 10. Readable line length

```css
.prose { max-width: 65ch; line-height: 1.6; }
```

`65ch` is about 65 characters, inside the comfortable 45 to 75. It applies to running text, not to tables or cards.

### 11. Fitts’s law

Make the next action big and put it where the hand or pointer already is. Use at least 44 by 44 pixels for touch. A small icon can keep its looks and still have a large area to hit.

```css
.icon-button { position: relative; width: 24px; height: 24px; padding: 0; border: 0; background: none; }
.icon-button::after { content: ""; position: absolute; inset: -10px; }      /* 24 px to look at, 44 px to hit */
```

### 12. Hick’s law

Show the two or three choices most people want and put the rest behind “More”. Recommend one where you honestly can. This is about choices that compete, not about hiding things people came to find: a long country list is fine if it can be searched.

```html
<div class="menu3">
  <button>Share</button><button>Export</button>
  <details><summary>More</summary><button>Duplicate</button><button>Rename</button><button>Move to…</button><button>Archive</button></details>
</div>
```

### 13. Doherty threshold

React at once, then let the server catch up. If it fails, put things back and say so. Do this for small, reversible things such as likes, favourites and list order. **Never for payments, orders or deletes:** show that work is going on and wait for the real answer.

If something must take longer than 400 ms, show straight away that it has started.

```js
async function optimistic({ apply, undo, send, failed }) {
  apply();
  try { await send(); } catch { undo(); failed(); }
}
```

## Prompt: review an existing site

```text
Go through every page and form in this project against these rules. List what breaks them, worst first, with the file and line. Then fix them without changing the look more than needed:
1. The main button sits in the same place on every step of a flow.
2. Every input has a visible label above it. Placeholders are examples only.
3. Error messages say how to fix the problem, sit next to the field and are announced to screen readers. What was typed is kept.
4. Going back returns people to where they were in the list.
5. Flows with several steps show "Step 2 of 3" and the name of the step.
6. Selected options have a check mark and a border, never colour alone.
7. Destructive buttons are away from the main button and look quieter.
8. Empty lists and searches say what to do next.
9. A button that can't be used yet says why, and the keyboard can reach it.
10. Running text is at most about 65 characters wide.
11. Touch targets are at least 44 by 44 pixels, and the next action is close by.
12. Menus lead with the two or three most used choices.
13. Every action shows a reaction within 400 ms. Payments, orders and deletes wait for the server.
Use native HTML controls. Put all new text in the translation files.
```

## Brief to paste into a new project

Put this in the project’s `AGENTS.md`, `CLAUDE.md` or design notes.

```text
Usability rules for this project
- Forms: label above every input; errors next to the field, in words that explain the fix;
  never clear what people typed; a blocked button says why.
- Flows: main button always in the same place; show "Step 2 of 3".
- Lists: going back keeps the scroll position; empty lists say what to do next.
- Selection is never shown by colour alone.
- Delete is far from Save, quieter, and can be undone or must be confirmed.
- Text is at most 65 characters wide. Touch targets are at least 44 by 44 pixels.
- Lead with two or three choices; the rest go behind "More".
- React within 400 ms. Update small reversible things at once and roll back on failure;
  never do that for payments, orders or deletes.
```

## Check before you ship

- [ ] Fill in every form wrongly on purpose: does each message tell you what to change?
- [ ] Go through it with the keyboard only
- [ ] View it in greyscale: can you still see what is selected and what is wrong?
- [ ] On a phone, scroll down a list, open an item and go back
- [ ] Search for nonsense and see where you end up
- [ ] Slow the network down in the browser’s tools: does every press still react at once?

## Source and limits

- **1 to 10:** “10 Design tips for better UI/UX”, part 2 (50 seconds). A pinned comment shown in the video names @theecommguy as its author.
- **11 to 13:** the last three slides of another video with the same title (50 seconds, slides numbered 11 to 20). It doesn’t name its author. Its first seven slides are in the [UI transitions playbook](../ui-transitions/README.md#seventeen-tips-for-how-motion-feels).

What comes from where:

- **From the videos:** the thirteen tips, the reasons, the example texts in 3 and 9, 45 to 75 characters with `65ch` and a line height of 1.6, and 400 ms.
- **Added here:** 44 pixels, the limits, the prompts and the code. The first video shows short snippets. 4 and 9 are done differently here, for the reasons given there, and 6 uses real radio buttons.
- **Tested:** in desktop Chromium with mouse and keyboard and at phone size. The demo acts out tip 4 inside a card; its code was tested on real pages. Safari, Firefox, real phones and screen readers are untested.
- **Text in the code** is sample English. Move it to your translation files.
