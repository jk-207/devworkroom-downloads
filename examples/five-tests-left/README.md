# Five Tests Left

**One seat. Two tickets. You get five tests to find out why.** A deduction game for two players, ages 12 and up. Allow 5–10 minutes. There’s also a solo edition.

[Print the board and 12 cards](https://raw.githubusercontent.com/jk-207/devworkroom-downloads/main/examples/five-tests-left/five-tests-left.pdf) · [Download the offline solo game](https://raw.githubusercontent.com/jk-207/devworkroom-downloads/main/examples/five-tests-left/solo.zip)

Both editions are free. Print the two pages single-sided, or unzip the solo game and open **five-tests-left.html** in a browser. No account, external data or real booking needed.

## Try one round here

The box office has a secret card. Its two settings always produce two tickets. Every other booking produces one. Which two settings are on the card?

<img src="seat.png" width="460" alt="Guest on phone with a code gets two tickets. Guest on laptop with a code also gets two. Guest on phone without a code gets one.">

<details>
<summary><strong>Reveal the pair and try a replay</strong></summary>

**Guest + Code.** The phone and laptop both gave two tickets. Guest and Code are the only settings shared by both doubles.

Start a fresh booking each time. Select one seat, A07, and confirm once.

| Run | Account and device | Promo | Tickets |
| --- | --- | --- | --- |
| B | Guest on phone | STAGE | 2 |
| A | Guest on phone | None | 1 |
| B | Guest on phone | STAGE | 2 |

Only the code changed. The duplicate disappeared, then returned. This is a fictional rule. A similar pattern in a real app helps someone repeat a fault but cannot establish the underlying cause.

</details>

## A handoff for a pair of testers

One person plays the box office. The other tests up to five fresh bookings and guesses the secret. Swap roles. After the reveal, give another player a short report. Can they repeat the failing booking, a passing comparison and the original failure without asking a question?

Use the account type, device, code and build. Include the action, expected ticket count and each actual count. Label this as a practice exercise in a portfolio. Keep real customer details out.

## When you repeat the check on a new build

Compare the [original report input](original.json) with the [fictional retest](retest.json). The steps stay the same. The build and counts change from 2, 1, 2 to 1, 1, 1. You can read both files for free.

DevWorkroom subscribers can import each sample into **Bug Capsule**. It organises the four steps, keeps the build with the result and replaces the sample email with `[REDACTED EMAIL]`. You run the tests yourself. Check each export before sharing because automatic filtering can miss private details.

[Compare DevWorkroom plans for repeat reporting](https://devworkroom.com/?utm_source=resource&utm_medium=game&utm_campaign=five_tests_left#pricing)

Game and examples by DevWorkroom. Please share the original page so players get the current files.
