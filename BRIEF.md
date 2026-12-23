# Brief to paste into a new project

Put these in the project’s `AGENTS.md`, `CLAUDE.md` or design notes. Delete the lines you don’t want. [Whole catalogue](README.md)

## Easy to use

For every project.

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

## Motion

For projects where things move.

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

## Webshop

For the product grid in a shop.

```text
Collection page rules for this shop
- Cards show: picture, name, rating with number of reviews, price, colours, quick add.
- Quick add only when nothing is left to choose. Otherwise the button says what to choose.
- At most one badge per card, and it is always true: sale first, then bestseller.
- A second picture on hover or swipe shows the product in use.
- Filter, sort and active filter chips share one slim bar that sticks to the top.
- Default order is best selling, based on recent sales, and the page says so.
- Always show the product count. One tap clears all filters, one tap removes one.
- Sale price first and largest, earlier price crossed out, saving in words.
  The earlier price is the lowest of the last 30 days.
- Filters and sorting live in the URL.
- Never invent ratings, review counts, stock levels or earlier prices.
```
