# UX basics playbook

Twenty-three small things that make any website or app easier to use. None of them needs a redesign. Each one says what to do, where it goes wrong, and gives tested code.

Try them side by side in [demo.html](demo.html) (download it and open it in a browser). For how things should move, see the [UI transitions playbook](../ui-transitions/README.md). For shop pages, see the [collection page playbook](../webshop-collection-page/README.md).

## The twenty-three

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
| 14 | Text before pictures | Names and prices at once, pictures after | A spinner until everything is in | People can start reading right away |
| 15 | Undo, don’t confirm | Do it, then offer Undo | “Are you sure?” for small things | People tap through pop-ups without reading |
| 16 | Show only the differences | Hide the rows that are the same | A long table where most rows match | Nobody has to compare row by row |
| 17 | Password rules up front | Rules that tick off as you type | “Doesn’t meet requirements” afterwards | It’s right the first time |
| 18 | Mark optional fields | “Company (optional)” | Leaving people to guess | They skip what they can |
| 19 | Buttons say what happens | “Cancel subscription”, “Download size guide” | “OK”, “Click here” | Clear without reading the rest |
| 20 | Show the format first | “Day/month/year, like 25/12/2026” | “Invalid date” afterwards | Fewer errors to fix |
| 21 | Visible keyboard focus | A thick frame around the active control | Removing the outline | People always know where they are |
| 22 | Contrast in every state | Check hover, disabled and placeholder too | Checking only normal text | Text fades just when it matters |
| 23 | Tables that work on phones | First column stays, or rows become cards | Swiping until the labels are gone | Every value keeps its label |

**Short on time?** Do 2, 3, 9 and 18 on every form, then 7 wherever something can be deleted, then 21 and 22 once for the whole site.

**Building a shop?** 14, 15, 16 and 23 fit product lists, the cart and comparison tables. 17, 18 and 20 fit the account and checkout pages.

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

### 14. Text before pictures

Send names and prices with the page and let the pictures arrive after. Give every picture its size, so nothing jumps when it appears. `loading="lazy"` is for pictures further down. The main picture at the top should do the opposite: load first, with `fetchpriority="high"`.

```html
<ul class="goods">
  <li><img src="lamp.jpg" width="400" height="400" loading="lazy" alt=""><b>Halo lamp</b><span>$129</span></li>
</ul>
```

```css
.goods img { display: block; width: 100%; height: auto; border-radius: 10px; background: var(--soft); }      /* a calm box until the picture is there */
```

### 15. Undo, don’t confirm

For small things that can be put back, act at once and offer Undo. Ask first only when it can’t be undone, as in 7.

The video puts Undo in a message that disappears. Here it takes the place of the removed row and stays, so nobody has to be quick, and the keyboard lands right on it.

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

### 16. Show only the differences

Mark the rows that differ, and offer a switch that hides the rest. Start with the whole table, so people know what was compared. Two to four products is enough.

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

### 17. Password rules up front

Show the rules before people type and tick them off as they go. Allow pasting, because password managers need it, and let people see what they typed.

The video’s example asks for a number and a symbol. Length helps more: the NIST guidelines (SP 800-63B) advise against forced symbols and ask for a minimum length and a check against leaked passwords. The server must check the same rules.

```html
<label for="pw">Create a password</label>
<div class="pw"><input id="pw" type="password" autocomplete="new-password" aria-describedby="pw-rules"><button type="button" aria-pressed="false">Show</button></div>
<ul class="rules" id="pw-rules"><li>At least 12 characters</li><li>Not the word “password”</li></ul>
```

```css
.pw { display: flex; gap: 8px; }
.pw button { flex: none; min-height: 44px; padding: 0 14px; border: 1px solid var(--line); border-radius: 10px; background: #fff; }
.rules { margin: 6px 0 0; padding: 0; list-style: none; font-size: 14px; color: #5d5b66; }
.rules li::before { content: "○ "; }
.rules .is-met { color: var(--ok); }
.rules .is-met::before { content: "✓ "; }
```

```js
// tests: one function per rule in the list, in the same order
function passwordField(input, tests) {
  const rules = document.getElementById(input.getAttribute('aria-describedby')).children, show = input.nextElementSibling;
  input.addEventListener('input', () => tests.forEach((ok, i) => rules[i].classList.toggle('is-met', ok(input.value))));
  show.addEventListener('click', () => { const on = input.type === 'password'; input.type = on ? 'text' : 'password'; show.setAttribute('aria-pressed', String(on)); });
}
```

### 18. Mark optional fields

Write “(optional)” in the label, in words. First ask whether you need the field at all: the best optional field is the one you removed.

```html
<label for="company">Company <span>(optional)</span></label>
<input id="company" name="company" autocomplete="organization">
```

### 19. Buttons say what happens

Use a verb and a thing. It matters most when the thing itself is called cancel: “Cancel” and “OK” under “Cancel your subscription?” can mean either. Links work the same way, because many people with a screen reader jump from link to link.

```html
<b>Cancel your subscription?</b>
<p>The delivery on the 14th will not be sent.</p>
<button>Keep subscription</button> <button>Cancel subscription</button>
<a href="/size-guide.pdf">Download size guide (PDF)</a>
```

### 20. Show the format first

Put the format and an example under the label, where they stay while people type. Then be generous: accept spaces, dots and dashes, and tidy up yourself. Say the date back in words, because 05/04 means two different days in two countries.

For dates close to today, `<input type="date">` is often easier and needs no hint. For country, phone and postal code, `autocomplete` saves most of the typing.

```html
<label for="start">Start date</label>
<p class="hint" id="start-hint">Day/month/year, like 25/12/2026</p>
<input id="start" inputmode="numeric" aria-describedby="start-hint start-says">
<p class="error" id="start-says" role="status"></p>
```

```css
.hint { margin: 0 0 4px; color: #5d5b66; font-size: 14px; }
```

```js
// '5.4.2026' gives a date; '31/02/2026' and half a date give null
function readDate(text) {
  const [, d, m, y] = text.trim().match(/^(\d{1,2})[\s./-]+(\d{1,2})[\s./-]+(\d{4})$/) ?? [];
  const date = new Date(y, m - 1, d);
  return date.getDate() === +d && date.getMonth() === m - 1 ? date : null;
}
function sayDate(input, says, locale = 'en-GB') {
  input.addEventListener('change', () => { const date = readDate(input.value);
    input.setAttribute('aria-invalid', String(!!input.value && !date));
    says.style.color = date ? 'var(--ok)' : '';
    says.textContent = !input.value ? '' : date ? '✓ ' + date.toLocaleDateString(locale, { weekday: 'long', day: 'numeric', month: 'long', year: 'numeric' })
      : 'Write the date as day/month/year, like 25/12/2026'; });
}
```

### 21. Visible keyboard focus

Never remove the outline without putting something better in its place. The dark line shows on light backgrounds and the white one on dark, so one rule works everywhere. `:focus-visible` keeps it away from mouse clicks.

```css
:focus-visible { outline: 3px solid #1f3fd6; outline-offset: 2px; box-shadow: 0 0 0 2px #fff; }
html { scroll-padding-block: 80px; }      /* a sticky bar never covers the focused control */
```

### 22. Contrast in every state

Text needs a contrast of at least 4.5 to 1, large text and the edges of controls 3 to 1. Check placeholder, hover, focus, error and disabled, and text on pictures. The accessibility rules let disabled buttons off, but people still need to read “Sold out”. On a picture, put a dark layer behind the text and check it against the brightest spot.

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

### 23. Tables that work on phones

Two ways, depending on what people do with the table:

- **Comparing** across columns: keep the table and let it scroll sideways, with the first column staying put.
- **Looking up one row**, such as an order or a plan: turn each row into a card where every value has its label.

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

The `role` attributes look unnecessary, but `display: block` can make a screen reader forget that it’s a table. They bring that back.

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
14. Text shows before pictures load, and every picture has a width and height so nothing jumps.
15. Small actions that can be put back happen at once with an Undo, without a pop-up.
16. Comparison tables mark the rows that differ and can hide the rest.
17. Password rules are visible before typing and tick off one by one. Pasting works and the password can be shown.
18. Optional fields say "(optional)". Fields nobody needs are removed.
19. Buttons and links say what happens. No "OK", "Submit" or "Click here".
20. Fields with a fixed format show it with an example under the label, and accept common variations.
21. Keyboard focus is clearly visible everywhere and never hidden behind a sticky bar.
22. Text has a contrast of at least 4.5:1 in every state: placeholder, hover, disabled, error and on pictures.
23. On phones, tables keep their first column in view or turn into cards with a label for each value.
Use native HTML controls. Put all new text in the translation files.
```

## Brief to paste into a new project

Put this in the project’s `AGENTS.md`, `CLAUDE.md` or design notes.

```text
Usability rules for this project
- Forms: label above every input; errors next to the field, in words that explain the fix;
  never clear what people typed; a blocked button says why. Optional fields say so.
  Formats and password rules are shown before typing.
- Flows: main button always in the same place; show "Step 2 of 3".
- Lists: going back keeps the scroll position; empty lists say what to do next.
- Selection is never shown by colour alone.
- Delete is far from Save, quieter, and can be undone or must be confirmed.
  If it can be undone, don't ask: do it and offer Undo.
- Buttons and links say what happens, never "OK" or "Click here".
- Text first, pictures after, and nothing jumps when they load.
- Focus is always visible. Contrast is at least 4.5:1 in every state, also hover and disabled.
- Tables on phones keep the first column in view or become cards with labels.
- Text is at most 65 characters wide. Touch targets are at least 44 by 44 pixels.
- Lead with two or three choices; the rest go behind "More".
- React within 400 ms. Update small reversible things at once and roll back on failure;
  never do that for payments, orders or deletes.
```

## Check before you ship

- [ ] Fill in every form wrongly on purpose: does each message tell you what to change?
- [ ] Go through it with the keyboard only: can you always see where you are?
- [ ] Paste a password from a password manager
- [ ] Remove something by mistake and get it back
- [ ] Open every table on a phone
- [ ] View it in greyscale: can you still see what is selected and what is wrong?
- [ ] On a phone, scroll down a list, open an item and go back
- [ ] Search for nonsense and see where you end up
- [ ] Slow the network down in the browser’s tools: does every press still react at once?

## Source and limits

- **1 to 10:** “10 Design tips for better UI/UX”, part 2 (50 seconds). A pinned comment shown in the video names @theecommguy as its author.
- **11 to 13:** the last three slides of another video with the same title (50 seconds, slides numbered 11 to 20). It doesn’t name its author. Its first seven slides are in the [UI transitions playbook](../ui-transitions/README.md#seventeen-tips-for-how-motion-feels).
- **14 to 23:** “10 design tips for better UX/UI” (56 seconds, slides also numbered 11 to 20). It doesn’t name its author.

What comes from where:

- **From the videos:** the twenty-three tips, the reasons, the example texts in 3 and 9, 45 to 75 characters with `65ch` and a line height of 1.6, 400 ms, and the colours and contrast values in 22, which were calculated again and are right.
- **Added here:** 44 pixels, the limits, the prompts and the code. The videos show short snippets. 4, 9, 15 and 17 are done differently here, for the reasons given there, and 6 uses real radio buttons.
- **Tested:** in desktop Chromium with mouse and keyboard and at phone size. The demo acts out tip 4 inside a card; its code was tested on real pages. Safari, Firefox, real phones and screen readers are untested.
- **Not legal advice:** many shops in the EU must meet accessibility rules since June 2025. 2, 3, 6, 21 and 22 help with that, but they don’t cover it all.
- **Text in the code** is sample English. Move it to your translation files.
