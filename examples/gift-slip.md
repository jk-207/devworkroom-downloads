# Two slips hide the price. Only one is ready to pack.

A customer wants to send a garden set as a gift. They want **no price** in the box and **every line** of their note. Which slip would you use?

<img src="gift-slips.png" width="420" alt="Practice gift slips. A shows $36 and all three lines, To Jo, For your new garden, From Kit. B has no price and stops after For your new garden. C has no price and includes From Kit.">

**Pick a slip to check your decision.**

<details>
<summary>A · The complete note with a price</summary>

The recipient would see $36. Put the parcel aside and check the gift layout. Covering the price on one copy leaves the next order at risk.

</details>

<details>
<summary>B · The note ending in “garden”</summary>

The price has gone, but so has the name of the person who sent the gift. A short message passes this check. Add a middle line, open a new preview and check the last line again.

</details>

<details>
<summary>C · The note ending in “From Kit” without a price</summary>

This one meets both requirements. Before sealing a real parcel, check the physical insert against the approved message. A preview alone cannot tell you whether the printer clipped the edge.

</details>

## Can your support team reproduce it?

Try this on a **fictional draft** in a test shop. No checkout, charge or shipment is needed.

1. Open the gift layout with two lines, “To Jo” and “From Kit”. Check the price and the last line.
2. Insert “For your new garden” on its own line between them. Keep everything else the same.
3. Open a fresh preview. Check those same two things. Give a teammate the build, the layout and the exact line breaks. Can they get the same result?

In our fictional shop, build B fits just two lines. A tester who checks only a short note might close the ticket. Keep both examples for the next layout change.

| Practice build | Two lines | Three lines |
| --- | --- | --- |
| [A · original report](gift-slip-a.json) | Price visible | Price visible |
| [B · first fix](gift-slip-b.json) | Pass | Sender missing |
| [C · retest](gift-slip-c.json) | Pass | Pass |

## When the layout changes again

For one parcel, compare the slip with the note by hand. If you support several shops, keep the same steps and expected outcome for each release. Update the build and what actually happened.

We used **Bug Capsule** to format the three linked reports. Its filter replaced a fictional email address in each sample log with `[REDACTED EMAIL]`. Review every field before sharing. Names and other private details can remain. Your team performs the checks. The tool packages the evidence.

This exercise is free. Bug Capsule requires a subscription.

[Compare DevWorkroom plans for repeat testing](https://devworkroom.com/?utm_source=github&utm_medium=exercise&utm_campaign=gift_signoff#pricing)
