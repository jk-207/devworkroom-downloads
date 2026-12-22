# The quote expired. Why can I still tap Accept?

![Two views of fictional quote Q18 at 17:01 Sydney time. The tab left open since 16:59 offers Accept. A fresh tab offers Request update. Both show $840.](quote-clock.png)

A landscaper sends an $840 quote for a garden bed. The customer opens it before the deadline, steps away to measure the garden and returns two minutes later. The price may need a fresh supplier check. **Could the customer still book at the old price?**

In this fictional exercise the quote expires at **17:00 sharp on 23 December 2026 in Sydney (UTC+11)**. At that instant both tabs should offer **Request update**. Decide what you would tell the landscaper based on the picture alone.

<details>
<summary><strong>Reveal what happened when the customer tapped Accept</strong></summary>

The simulated booking check returned **Expired**. No booking was created. The old tab kept the label it chose at 16:59. The booking check used the time of the tap.

A screenshot supports a report about a misleading button. A claim about a sale at an expired price needs separate evidence. Record the decision and whether a booking exists. Even an error on screen leaves that second question open in a real system.

</details>

## Replay it without waiting

You can finish this exercise here. To try the buttons, open [the standalone simulation](quote-clock.html), choose **Download raw file** on GitHub and open the saved HTML file in a browser. It uses fictional data and makes no network requests.

1. Leave the recheck off. At **16:59**, try Accept. This is the control. A fix that always hides Accept would fail it.
2. Move the clock to **17:00**. Compare the two labels and try the left button. Try again at **17:01**.
3. Turn on **Recheck** to simulate returning to the original tab. Predict which result will change before you repeat the three times.

<details>
<summary><strong>Compare the labels and the booking rule</strong></summary>

| Sydney time | Left open | On return with recheck | Fresh tab |
| --- | --- | --- | --- |
| 16:59 | Accept | Accept | Accept |
| 17:00 | Accept | Request update | Request update |
| 17:01 | Accept | Request update | Request update |

The recheck changes the old label at and after the deadline. The simulated booking rule stays the same. It permits acceptance strictly before 17:00. Selecting Request update takes a separate path that never tries to book.

**One case still needs a test.** A customer who keeps reading the same tab as the clock passes 17:00 never returns to it. A fix triggered only by returning can miss that customer. The simulation models the return path only.

</details>

## What to put in the ticket

> At 17:01 the original tab for Q18 still offered Accept. A fresh tab offered Request update. The simulated submission returned Expired and created no booking. Both tabs should offer Request update from 17:00 Sydney time.

On an authorised staging system, agree on the exact deadline and time zone first. Use a fake quote, a controlled test clock and disabled outbound messages. Keep the quote revision, account and build fixed. Check the resulting booking record with the team.

**Try one more case.** Leave the page in view through the cutoff. Record the label, the decision on submission and the resulting booking count separately.
