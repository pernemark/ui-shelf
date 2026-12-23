# Sources and limits

The ideas come from nine short videos. Everything was rewritten, and most of the code is new. [Whole catalogue](README.md)

| Video | Length | Author | Entries |
| --- | --- | --- | --- |
| “10 high-craft transitions AI won’t give you unless you ask for them” | 39 s | Miles Yoon (@milesyoon on Instagram) | F8, B5, P1, N3, S4, B6, M1, N5, F11, B10 |
| “10 more high-craft transitions AI won’t give you unless you ask for them” | 46 s | A comment shown in the video names @theecommguy | N7, S7, P2, L6, L9, S5, L7, S8, P3, L8 |
| “AI builds it fast. These 10 transitions will make it feel expensive.” | 46 s | Not named | L3, P4, M6, F9, N2, N6, S6, P5, F10, N4 |
| “10 design tips for better UI/UX” | 46 s | Not named | L4, M2, R9, M3, B9, R11, R10, R8, M5, and squash and stretch in F8 |
| “10 design tips for better UI/UX”, slides 11 to 20 | 50 s | Not named | B7, L5, B8, L10, P6, M4, R7, R2, R3, R4 |
| “10 Design tips for better UI/UX”, part 2 | 50 s | A pinned comment shown in the video names @theecommguy | B1, F1, F4, N1, F7, F6, B3, S2, B4, R1 |
| “10 design tips for better UX/UI”, slides 11 to 20 | 56 s | Not named | S1, S3, L1, F5, F2, B2, F3, R5, R6, L2 |
| “10 collection page upgrades (to make shopping easier)” | 65 s | Not named | W1, W2, W3, W4, W5, W6, W7, W8, W9, W10 |
| “My average convo with Claude” | 36 s | Not named | W11, W12, W13, W14, W15, B11, and the hover pictures in W5 |

## What comes from where

- **From the videos:** the names, the reasons and the visible behaviour. Timings were read off the frames, so each is good to about 40 ms, and the editor may have changed the speed.
- **Added here:** when to use or skip each one, the limits, the prompts, the code and the accessibility handling. Where the code does something differently from the video, the entry says so and why.
- **No sales figures:** the webshop videos give none, so measure the effect in your own shop.

## What has been tested

- All code ran in desktop Chromium with mouse and keyboard, at computer and phone width, and with reduced motion. Safari, Firefox, real phones and screen readers are untested.
- Some effects need a recent browser. Without support they fall back quietly: menu items appear together instead of one by one, the theme and the card in L5 switch at once, the header in N2 goes straight to its compact form, the rows in P5 just show, and the quick view in W11 opens at once. The webshop script needs a browser from 2024 or later (`Object.groupBy`).
- The demo of N1 acts it out inside a card; its code was tested on real pages.

## Good to know

- Text in the code is sample English. Move it to your translation files.
- Nothing here is legal advice. Many shops in the EU must meet accessibility rules since June 2025. F1, F4, F6, R5, R6 help with that, but they don’t cover it all. For prices and reviews, see [the webshop section](webshop/README.md#honest-prices-and-reviews).
