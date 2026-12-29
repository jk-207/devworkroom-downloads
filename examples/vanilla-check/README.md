# Two vanilla lattes. Only one says so.

A café sells the same drink in two ways. One customer uses the Vanilla Latte shortcut. Another orders a plain latte and adds vanilla. The totals match. Would both customers get the same drink?

![Two fictional five-dollar lattes. The shortcut on ticket 41 leaves the flavour blank. The custom order on ticket 42 says vanilla.](tickets.png)

**[Get the free two-page café test](https://raw.githubusercontent.com/jk-207/devworkroom-downloads/main/examples/vanilla-check/vanilla-check.pdf)**. Print it or fill in the second page in a PDF reader. You can use it without an account.

## Run it before your next menu change

1. Use training mode with payments and fulfilment off. Pick a drink whose recipe calls for the flavour to appear on the station ticket.
2. Enter two dummy orders using the two paths above. Match the size, milk and flavour.
3. Have someone at the drink station read both tickets without looking at the order screen. Check the order number, station and flavour.
4. Record what arrived. Keep “no ticket” separate from “blank”. Repeat both paths after the change.

<details>
<summary><strong>What would you check if only ticket 41 lost the flavour?</strong></summary>

Compare the shortcut’s saved recipe with the option added to the plain latte. If both orders lack a flavour, trace their shared route. If one ticket never arrived, check the destination first. You need the real station output to confirm what happened.

</details>

## When you repeat this across menus

We ran three fictional exports through DevWorkroom’s **Data Integrity Sentinel**. Each export represents just this two-order test, where only vanilla is correct.

| Test | Shortcut | Custom | Result |
|---|---|---|---|
| [First pass](first.json) | Blank | Vanilla | Missing value on row 1 |
| [Retest](retest.json) | Vanilla | Vanilla | Neither rule flagged a row |
| [Next menu](next-menu.json) | Caramel | Vanilla | Unexpected flavour on row 1 |

A blank check alone would miss the caramel. We added a second rule that compares each supplied flavour with a one-entry list for this test. A real café menu will have other legitimate flavours. Limit this check to the pair.

[Inspect the results](results.json). The tool checks the records you supply. It cannot see your point-of-sale system or tell you that a physical ticket arrived. A missing row needs a separate check against your order list.

The shift card is free. Running your own checks in Data Integrity Sentinel requires a subscription. [Compare plans for repeat checks](https://devworkroom.com/?utm_source=resource&utm_medium=coffee&utm_campaign=syrup_pair#pricing).
