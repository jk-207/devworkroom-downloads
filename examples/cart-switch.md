# The customer chose blue. Why can’t you reproduce the bug?

[![A fictional shop shows a blue mug selected and a red mug in the cart. Watch the 20-second test.](cart-puzzle.png)](https://www.youtube.com/shorts/Q-mfxgQwd9M)

**A two-person test for shop teams.** Play the customer or the person helping them. All the details are fictional. You can do this on paper.

## Round 1 · The support ticket

> I chose blue and got red in my cart.

Your teammate opens the blue mug, adds one and gets blue. You both think you followed the same steps.

Which question would you ask first?

- **A** — How many mugs did you want?
- **B** — Which colour was on screen when you opened the page?
- **C** — Which payment method did you choose?

<details>
<summary><strong>Reveal the missing step</strong></summary>

**B.** The customer opened the **red** mug, then switched to blue. Your teammate started on blue. Both wanted one mug. Neither reached payment.

The steps differ before anyone clicks Add. Record the starting colour as well as the final choice.

</details>

## Round 2 · Is the colour or the switch the problem?

Use the same browser, product and test build. Empty the cart before each run. Here are three example results. Predict what to test in the last row before revealing the answer.

| Starting colour | Action | Expected in cart | Observed in this exercise |
| --- | --- | --- | --- |
| Blue | Leave it blue | Blue | Blue |
| Red | Switch to blue | Blue | Red |
| Red | Leave it red | Red | Red |
| Blue | ? | ? | ? |

<details>
<summary><strong>Try the reverse switch</strong></summary>

Start on blue and choose red. The expected cart line is **red**. In this exercise the cart still shows **blue**.

Both direct selections work. Both switches keep the starting colour in the cart. That tells a developer what to reproduce. It leaves the cause open. Check the cart’s item code against the selected option to distinguish a wrong item from a wrong picture or label.

</details>

## Round 3 · Hand it over

[Watch the first switch](https://www.youtube.com/shorts/Q-mfxgQwd9M). Give a teammate the note below. Can they repeat it without asking you anything?

> **Cart keeps the original colour after a switch**  
> Chrome, sample shop build 01, empty cart. Open the red mug, switch to blue and add one. Expect one blue mug. The cart shows one red mug. Opening the blue mug directly works.

For a real retest, use a store you control in a test environment. Stop before checkout. Run all four cases on the new build and record the actual cart lines.

**For a single report**, [copy the free template](https://devworkroom.com/bug-report/?utm_source=resource&utm_medium=github&utm_campaign=cart_exercise). No account is needed.

**For repeated handovers**, [see DevWorkroom plans](https://devworkroom.com/account/?utm_source=github&utm_medium=example&utm_campaign=cart_exercise#pricing). Subscribers can save [the fictional test file](cart-switch.json) and load it in [Bug Capsule](https://devworkroom.com/tools/?product=capsule). Our sample kept the three steps and replaced the test email with `[REDACTED EMAIL]`. Check the entire report for private details before sharing. You run the cart test yourself. Bug Capsule organises the evidence you supply.
