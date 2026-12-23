# Forms and settings

Everything people fill in, choose or switch: sign-in, checkout, settings.

**[Try them in demo.html](demo.html)** (download it and open it in a browser). [Whole catalogue](../README.md)

## In this section

| | Entry | Do, or use when | Don’t, or skip when | Type |
| --- | --- | --- | --- | --- |
| F1 | [Labels above inputs](#f1-labels-above-inputs) | A visible label that stays | A placeholder as the label | Rule |
| F2 | [Mark optional fields](#f2-mark-optional-fields) | “Company (optional)” | Leaving people to guess | Rule |
| F3 | [Show the format first](#f3-show-the-format-first) | “Day/month/year, like 25/12/2026” | “Invalid date” afterwards | Rule |
| F4 | [Errors explain the fix](#f4-errors-explain-the-fix) | “Enter a valid email, like name@example.com” | “Invalid input” | Rule |
| F5 | [Password rules up front](#f5-password-rules-up-front) | Rules that tick off as you type | “Doesn’t meet requirements” afterwards | Rule |
| F6 | [Obvious selected state](#f6-obvious-selected-state) | Check mark and border | Colour alone | Rule |
| F7 | [Show progress](#f7-show-progress) | “Step 2 of 3” and a bar | A form with no end in sight | Rule |
| F8 | [Toggle squash](#f8-toggle-squash) | A setting switches on or off at once | The change needs a Save button | Everyday |
| F9 | [Floating label](#f9-floating-label) | A short form with short labels, such as sign-in | Long forms or long labels: put the label above | Everyday |
| F10 | [One-time code](#f10-one-time-code) | People type a short code from a text message or an app | The code has letters or no fixed length | Everyday |
| F11 | [Velocity tilt](#f11-velocity-tilt) | A slider shows its value in a bubble | Precise numeric entry | Accent |

The code uses the colours and curves from the [shared setup](../basics/README.md#shared-setup). Copy that once per project.

## The rules

### F1. Labels above inputs

**Do:** a visible label that stays. **Don’t:** a placeholder as the label. **Why:** placeholders vanish as soon as you type.

A placeholder may show an example, never the name of the field. The right `type` and `autocomplete` bring up the right keyboard and fill the field in for people.

```text
Every input has a visible label above it. Placeholders are examples only.
```

<details><summary>Code</summary>

```html
<label for="email">Email</label>
<input id="email" name="email" type="email" autocomplete="email" required>
```

</details>

### F2. Mark optional fields

**Do:** “Company (optional)”. **Don’t:** leaving people to guess. **Why:** they skip what they can.

Write “(optional)” in the label, in words. First ask whether you need the field at all: the best optional field is the one you removed.

```text
Optional fields say "(optional)". Fields nobody needs are removed.
```

<details><summary>Code</summary>

```html
<label for="company">Company <span>(optional)</span></label>
<input id="company" name="company" autocomplete="organization">
```

</details>

### F3. Show the format first

**Do:** “Day/month/year, like 25/12/2026”. **Don’t:** “Invalid date” afterwards. **Why:** fewer errors to fix.

Put the format and an example under the label, where they stay while people type. Then be generous: accept spaces, dots and dashes, and tidy up yourself. Say the date back in words, because 05/04 means two different days in two countries.

For dates close to today, `<input type="date">` is often easier and needs no hint. For country, phone and postal code, `autocomplete` saves most of the typing.

```text
Fields with a fixed format show it with an example under the label, and accept common variations.
```

<details><summary>Code</summary>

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

</details>

### F4. Errors explain the fix

**Do:** “Enter a valid email, like name@example.com”. **Don’t:** “Invalid input”. **Why:** people know what to change.

Say what is wrong and show an example, next to the field. Check when people leave the field, not while they are still typing. Once it is marked wrong, clear the message as soon as it is right. Never empty what they typed.

Browsers accept `sam@example` as an email address, which is why the field has a `pattern`.

```text
Error messages say how to fix the problem, sit next to the field and are announced to screen readers. What was typed is kept.
```

<details><summary>Code</summary>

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

</details>

### F5. Password rules up front

**Do:** rules that tick off as you type. **Don’t:** “Doesn’t meet requirements” afterwards. **Why:** it’s right the first time.

Show the rules before people type and tick them off as they go. Allow pasting, because password managers need it, and let people see what they typed.

The video’s example asks for a number and a symbol. Length helps more: the NIST guidelines (SP 800-63B) advise against forced symbols and ask for a minimum length and a check against leaked passwords. The server must check the same rules.

```text
Password rules are visible before typing and tick off one by one. Pasting works and the password can be shown.
```

<details><summary>Code</summary>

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

</details>

### F6. Obvious selected state

**Do:** check mark and border. **Don’t:** colour alone. **Why:** clear for colour-blind people too.

Two signals at least: a check mark and a thicker border. Build it on real radio buttons, so the keyboard and screen readers work by themselves. The thicker border is drawn inside, so nothing jumps.

```text
Selected options have a check mark and a border, never colour alone.
```

<details><summary>Code</summary>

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

</details>

### F7. Show progress

**Do:** “Step 2 of 3” and a bar. **Don’t:** a form with no end in sight. **Why:** less worry, fewer people give up.

Give the number in words and as a bar, and name the step. Count honestly: if a step can be added on the way, don’t promise three.

```text
Flows with several steps show "Step 2 of 3" and the name of the step.
```

<details><summary>Code</summary>

```html
<p id="step">Step 2 of 3: Payment</p>
<progress value="2" max="3" aria-labelledby="step"></progress>
```

</details>

## Motion

### F8. Toggle squash

**Everyday.** Use it when: a setting switches on or off at once. Skip it when: the change needs a Save button.

The knob stretches as it slides, then lands round. In the video it reaches about 1.5 times its width mid-way and the whole move takes about 400 ms, while the track fades from grey to green.

Animators call this squash and stretch: a thing that changes shape as it moves feels physical, and a rigid one feels like a picture of a switch.

```text
Make the switch knob stretch toward its new side, then land as a perfect circle. Animate its left and right edges separately: the leading edge moves at once, the trailing edge starts about 140 ms later. Total about 400 ms. Fade the track colour alongside. Use a native checkbox with role="switch".
```

<details><summary>Code</summary>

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

### F9. Floating label

**Everyday.** Use it when: a short form with short labels, such as sign-in. Skip it when: long forms or long labels: put the label above.

The label sits in the empty field and moves up to the border when it is needed. The video takes 300 ms and moves it once there is text. Here it moves as soon as the field is active, so it never sits where people are about to type.

A label above the field is still the safe default: it is easier to read and can’t be mistaken for text already typed in. See [Labels above inputs](#f1-labels-above-inputs).

```text
Put a real label inside the field. When the field gets focus, holds text or is filled in by the browser, move the label up onto the border at 75% size in 200 ms. Use only CSS: placeholder=" " with :placeholder-shown. The label must never disappear, and it needs 4.5:1 contrast in both places.
```

<details><summary>Code</summary>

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

### F10. One-time code

**Everyday.** Use it when: people type a short code from a text message or an app. Skip it when: the code has letters or no fixed length.

Each digit fills its box and the highlight hops to the next one.

The video uses six separate inputs and moves focus between them. That is why so many code fields break when people paste, delete or tap the phone’s suggestion. One input does all three by itself, and a screen reader reads one field instead of six.

```text
Show six boxes for the code, but use one real input on top of them, with autocomplete="one-time-code" and inputmode="numeric". Each digit fills its box and the highlighted frame moves on in 120 ms. Pasting, deleting and the phone's own code suggestion must fill all boxes. Check the code when the last digit is in, and if it is wrong, say so and keep it editable.
```

<details><summary>Code</summary>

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

### F11. Velocity tilt

**Accent.** Use it when: a slider shows its value in a bubble. Skip it when: precise numeric entry.

The value bubble swings with how fast you drag. In the video it leans back up to about 40° against the direction of travel. When the drag stops it swings slightly past upright, then settles in about half a second.

```text
Make the slider's value bubble tilt with drag speed, like something hanging from the thumb. It leans away from the direction of travel, up to 40 degrees, pivoting at its pointer. Drive the angle with a spring so it overshoots once and settles when the drag stops. Use smoothed velocity, not position. Stop the animation loop at rest. Keep a native range input.
```

<details><summary>Code</summary>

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

## Prompt: review what you already have

```text
Go through this project and check it against these rules. List what breaks them, worst first, with the file and line. Then fix it without changing the look more than needed. Use native HTML controls and put new text in the translation files.
1. Every input has a visible label above it. Placeholders are examples only.
2. Optional fields say "(optional)". Fields nobody needs are removed.
3. Fields with a fixed format show it with an example under the label, and accept common variations.
4. Error messages say how to fix the problem, sit next to the field and are announced to screen readers. What was typed is kept.
5. Password rules are visible before typing and tick off one by one. Pasting works and the password can be shown.
6. Selected options have a check mark and a border, never colour alone.
7. Flows with several steps show "Step 2 of 3" and the name of the step.
```

## Check before you ship

- [ ] Fill in every form wrongly on purpose: does each message tell you what to change?
- [ ] Paste a password from a password manager, and a one-time code with a space in it
- [ ] Go through it with the keyboard only
- [ ] View it in greyscale: can you still see what is selected and what is wrong?
- [ ] Let the browser fill in the form: labels and text don’t overlap

---

[Basics](../basics/README.md) · [Buttons and actions](../buttons/README.md) · **Forms and settings** · [Navigation](../navigation/README.md) · [Menus and dialogs](../menus/README.md) · [Lists, cards and tables](../lists/README.md) · [Status and feedback](../status/README.md) · [Promo pages](../promo/README.md) · [Webshop](../webshop/README.md)
