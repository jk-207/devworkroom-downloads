# The guitar loaded. Where did the tuning pegs go?

![One sold-out listing shown twice. On the left both ends of a red guitar are missing. On the right all six tuning pegs and the base fit inside the same square.](guitar-frame.svg)

**Before you hand over a shop, check the same product in stock and sold out.** Can a customer still see the whole item and read its stock status on both a phone and a laptop?

## Try it on a fictional shop

[Open the practice file on GitHub](guitar-crop.html), choose **Download raw file**, then open the saved HTML in a modern browser. The exercise is free and works offline. You don't need a shop or a login.

1. Start with a wide window. Leave **Show the sold-out listing** on. Count the tuning pegs.
2. Clear that box. What changed even though the image file stayed the same?
3. Turn it back on and narrow the window to phone size. Check again.
4. Switch on **Fit the whole instrument**. Check both widths again with the badge showing.

<details>
<summary>See the results without downloading anything</summary>

| Window | In stock | Sold out | Sold out with the fit setting on |
| --- | --- | --- | --- |
| 1,280 × 800 | Whole guitar | Both ends missing | Whole guitar and badge |
| 390 × 844 | Whole guitar | Whole guitar and badge | Whole guitar and badge |

In this example, one desktop rule tells the tall image to fill a square when stock runs out. CSS `object-fit: cover` crops the ends. Changing it to `contain` leaves room at the sides so the whole guitar fits. A close-up might be ideal for a second photo. Here the first photo needs to show the entire instrument.

</details>

## Copy this into a handover ticket

> On the Ember Six listing at 1,280 × 800, switch from in stock to sold out. The badge appears but the tuning pegs and base disappear. At 390 × 844 the whole guitar stays visible. Please keep all six pegs, the base and the sold-out badge visible at both sizes.

## Checking each release

For a one-off check, two browser windows are enough. For repeat checks, a DevWorkroom subscription lets you run App Breaker on a verified public HTTPS site you own. Run each public example separately and compare the desktop and mobile screenshots in the reports when available.

You decide whether the crop is right. App Breaker doesn't change stock, sign in to a private shop or fix the image.

[See how App Breaker works and view subscription options](https://devworkroom.com/app-breaker/?utm_source=resource&utm_medium=handover&utm_campaign=guitar_frame)
