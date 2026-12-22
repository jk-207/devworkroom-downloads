# You tapped Add to bag. Why did Help open?

*DevWorkroom · 23 December 2026 · A two-minute CSS exercise*

A shopper taps the yellow plus on the green button. Help opens. The designer taps the words on the same button and adds a tote. Both are telling the truth.

![On the original row the transparent part of Help covers the yellow plus. In the revision the two controls have an eight-pixel gap.](bag-targets.svg)

## Try the two taps

Open [the practice shop](bag-tap.html) on GitHub and choose **Download raw file**. Open the saved HTML file in a browser. Everything runs offline. There is no account, shopping cart or payment step. You can also follow the results below without downloading anything.

1. In **A**, click the words **Add to bag**. Read the result below the button.
2. Click the **yellow plus** at the right end of the same button. Then click the question mark.
3. Turn on **Show button boundaries**. What reaches farther than its visible icon?
4. Switch to **B**. Repeat all three clicks.

| Click location | A · Original | B · Revised |
| --- | --- | --- |
| Add to bag text | Added to bag | Added to bag |
| Yellow plus | **Help opened** | Added to bag |
| Question mark | Help opened | Help opened |

Both rows look alike with the boundaries turned off. In this example the centre of the plus is 17 CSS pixels inside the green button. Help overlaps the last 32 pixels. Its visible circle sits outside the green area, but part of its transparent button sits on top of the plus.

## The layout change

In A, the row reserves 64 pixels for a 96-pixel button. The browser puts the extra 32 pixels over its neighbour.

```css
/* Original row */
.actions { position: relative; padding-right: 64px; }
.help { position: absolute; right: 0; width: 96px; }
```

In B, the controls share a wrapping row. Help takes 56 pixels and the gap takes eight. That leaves the green button the same width in our two previews. Help still has a generous target of its own. At narrower widths the controls can wrap.

```css
/* Revised row */
.actions { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; }
.add { flex: 1 1 144px; min-height: 64px; }
.help { width: 56px; min-height: 64px; }
```

## One line that saves a second round of testing

> In layout A, clicking the yellow plus opens Help. Clicking the words Add to bag adds the tote. In B, both clicks add the tote and the question mark still opens Help.

We checked the six outcomes in desktop Chrome at widths of 320 and 388 CSS pixels. In the 320-pixel preview, pressing Enter on the focused Add button worked in both versions. Keyboard testing alone would have missed this overlap.

For a real handover, open the link where the shopper found it, then repeat in the phone’s usual browser. Record the route, screen width, tap location and visible result separately. Keep the item and sign-in state the same where possible. Stop before checkout. These previews do not test any particular app or device.

## For the next release

You can use the table on its own. If you hand off fixes every week, our [two Bug Capsule reports](bag-reports.json) show how a DevWorkroom subscription turns your observations into numbered steps for the original and the retest. You still perform the checks and review the reports before sharing.

[Compare DevWorkroom plans](https://devworkroom.com/#pricing)
