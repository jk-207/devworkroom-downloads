# Booking errors fell from 10% to 5%. Would you sign off?

A room change fails if the old room stays reserved. A fictional scheduling app recorded 1,000 failures in 10,000 moves last week. This week it recorded 500 in 10,000. Both weeks cover the same environment.

**Pick the next check.** Open one answer before you scroll.

<details>
<summary><strong>Repeat the test with 10,000 more moves</strong></summary>

A larger test can give you a more precise answer to the wrong question. Find out who made the moves before you pick the next 10,000.

</details>

<details>
<summary><strong>Compare people who booked for themselves with people who booked for others</strong></summary>

Yes. The app has two paths. An organiser moves their own meeting. A delegate moves one for someone else. The share of moves made by delegates fell from 90% to 10%.

</details>

<details>
<summary><strong>Approve the release because the totals are the same size</strong></summary>

Each week has 10,000 moves, but one kind of move became much rarer. The total describes those weeks accurately. It cannot tell us whether either path improved.

</details>

## What changed?

| Failed moves | Week A | Week B |
|---|---:|---:|
| Organiser | 10 of 1,000 | 270 of 9,000 |
| Delegate | 990 of 9,000 | 230 of 1,000 |

Both paths got worse. The overall rate fell because the lower-risk path became much more common. This reversal is called **Simpson’s paradox**.

**What if Week B had the same mix of moves as Week A?**

<details>
<summary><strong>See the calculation and the one-slide explanation</strong></summary>

Apply Week B’s failure rates to Week A’s volumes.

- Organisers at 3% of 1,000 would have 30 failures.
- Delegates at 23% of 9,000 would have 2,070 failures.
- That gives 2,100 in 10,000, or **21%**. It’s a calculated comparison. The rate recorded in the fictional Week B remains **5%**.

In R, use the earlier counts as weights. The result is 0.21.

```r
weighted.mean(c(270/9000, 230/1000), w = c(1000, 9000))
```

![Organiser errors rose from 1% to 3% and delegate errors rose from 11% to 23%. At Week A’s mix, Week B would have a 21% error rate.](comparison.png)

</details>

**Try five mixes.** Open [the offline exercise](mix.html), choose **Download raw file** and open the saved HTML in a browser. Change only the share of delegate moves. Can you make Week B equal Week A’s recorded 10%? It works offline with fictional numbers, without scripts or a login.

<details>
<summary><strong>Check your answer</strong></summary>

35% delegate moves. Of 6,500 organiser moves, 195 would fail. Of 3,500 delegate moves, 805 would fail. That is 1,000 failures in 10,000, or 10%.

</details>

## What to do before the next release

In a test calendar, book a room for three weekly meetings. Move only the middle one. Check that the old room is free, the new room is reserved and the other two dates are untouched. Repeat on a fresh series as a delegate. Keep separate counts for each role.

We ran these fictional counts through **Release Guardian** with a threshold of one percentage point. The total triggered no warning. The two role counts triggered separate warnings. For a second run we kept Week B’s mix and used a fictional Week C with 90 failures in 9,000 organiser moves and 110 in 1,000 delegate moves. Neither role triggered a warning against Week B. That alone cannot prove a fix.

[Inspect both inputs and results](checks.json). You supply the counts by role. The tool compares them across releases. It doesn’t move meetings, identify the cause or calculate the fixed-mix example above.

Running this check at every release? [Compare DevWorkroom plans for repeat checks](https://devworkroom.com/?utm_source=resource&utm_medium=release&utm_campaign=room_mix#pricing). The exercise is free. Running Release Guardian requires a subscription.
