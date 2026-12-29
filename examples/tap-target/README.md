# Enter opens Size guide. A tap opens Help.

A shopper wants to check a shoe size. They tap the middle of **Size guide** and get support instead. Their colleague uses Tab and Enter and gets the measurements. Both see the same shop.

<img src="tap.png" width="404" alt="A shoe card has a small orange Help button above a separate green Size guide button. Pressing Enter on Size guide opens the guide. Tapping its centre opens Help.">

**Which would you inspect first, the size chart or the space around Help?** Take a guess, then open the answer. The exercise is free. You can finish it right here without an account or a download.

<details>
<summary><strong>Reveal the area that receives the tap</strong></summary>

<img src="explain.png" width="404" alt="A dashed rectangle around Help extends over the centre of Size guide. Help looks 48 pixels tall, but its active area is 128 pixels tall.">

There is a transparent strip below Help. It sits on top of Size guide. Even when the shopper aims at the centre, the browser hands the tap to Help. Pressing Enter activates the button that has keyboard focus.

We removed the extra strip in the fictional shop. **Help kept its full visible size.** We then tried both buttons again.

| Action | Original | Revised |
| --- | --- | --- |
| Tap the centre of Size guide | Help | Size guide |
| Click the same point with a mouse | Help | Size guide |
| Focus Size guide and press Enter | Size guide | Size guide |
| Tap Help | Help | Help |

We tested in Chrome with simulated touch at six widths from 320 to 1,280 CSS pixels. At 375 pixels wide, the two shoe cards had identical pixels before we turned on the outline. A screenshot alone would have missed the difference.

</details>

<details>
<summary><strong>Try both versions or run a two-person check</strong></summary>

**Optional offline demo.** Open [the shoe shop file](size-guide.html), choose **Download raw file** and open the saved HTML in a browser. The demo works locally and makes no network requests.

1. In **Original**, tap the middle of Size guide. A mouse click works too. Read what opened.
2. Use Tab to focus Size guide and press Enter. Compare the result.
3. Turn on **Outline the area that opens Help**. The text below the card describes the overlap as well.
4. Choose **Revised** and repeat. Check that Help still opens.

**For a team review**, ask one person to use touch and another to use a keyboard on the same authorised test page. Wait for the chat button to appear. Try the centre and the edges of the nearby control. Record the input method, screen width, exact control and what opened. Check a real phone as well. These steps test one interaction and cannot establish accessibility across the site.

</details>

## What changed between builds?

We recorded four measurements and ran DevWorkroom’s ConfigGuard comparison locally. It flagged **HELP_HIT_HEIGHT_PX** when we compared the original shop with the approved settings. The revised measurements matched all four. We used the separate tap test above to check the result.

[Approved snapshot](approved.json) · [Original snapshot](original.json) · [Revised snapshot](revised.json)

If you check a shop after every release, keep an approved snapshot and compare each new one against it. ConfigGuard flags changed settings by name. It does not measure the page, operate buttons or apply fixes. Use the same environment and local key for both snapshots. Keep the key and raw settings private.

The lesson and sample files are free. Running ConfigGuard requires a subscription. [Compare DevWorkroom plans](https://devworkroom.com/?utm_source=resource&utm_medium=workshop&utm_campaign=tap_target#pricing).
