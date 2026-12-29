# Where did the 1 go?

An invoice field shows **AUD 25.00**. Its value is still **125.00**. The first digit is behind the currency code.

![A fictional invoice in Chrome. AUD covers the first digit when the prefix has a fixed space. Giving AUD its own column makes all six characters of 125.00 visible.](comparison.png)

## Try it in 30 seconds

1. [Download the offline exercise](try-it.html?raw=1) and open the saved HTML file in your browser. If GitHub shows code, choose **Download raw file**. The exercise works without scripts, an account or a network connection.
2. Select **$**. Both rows show the same number. Switch back to **AUD**. Only the top row loses a digit.
3. Focus the top amount and select all its text. Copy it into a plain text editor. Does the copied number match what you saw?

## What changed?

The first layout reserves two character widths for the prefix. Three letters take up more room. The second layout gives the prefix a column sized to its contents and puts a gap before the input.

```css
.price {
  display: grid;
  grid-template-columns: max-content minmax(0, 1fr);
  gap: 1ch;
}
.price input { min-width: 0; width: 100%; }
```

On a test invoice, keep the amount and screen width fixed and change only the prefix. Then try the longest amount you support on a narrow screen and at larger text sizes. Check the first **and** last digits. A separate prefix fixes this overlap, but a long amount can still run out of space.

## When you retest a release

Use this observation as a starting point for the handover.

| Screen | Prefix | Expected | Fixed space | Flexible space |
| --- | --- | --- | --- | --- |
| 360 px | $ | 125.00 | 125.00 | 125.00 |
| 360 px | AUD | 125.00 | 25.00 visible | 125.00 |

These are manual checks in a fictional example. For repeat handovers, DevWorkroom’s Bug Capsule packages the steps, expected result and observed result you enter. You still check the screen yourself. [Compare subscription plans](https://devworkroom.com/?utm_source=github&utm_medium=exercise&utm_campaign=currency_fit#pricing).
