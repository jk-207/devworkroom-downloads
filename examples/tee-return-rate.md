# Four sold, six returned. Should you cancel the next order?

A tee shop sold four shirts in January. Six came back that month. Before cancelling a restock, the buyer asks **how many of the four January shirts came back by 31 January?**

![Four sold and six returned. Of the six, four were bought in December, one in January and one has a missing order date.](tee-window.png)

## Try it in a minute

[Open the six fictional receipts](tee-unknown.csv). Each row is one different shirt physically received back by the shop. There are no cancellations, exchanges or duplicate scans. The four sales come from the shop’s separate January sales total.

1. Count the January values in `received_on`. All six reached the returns desk in January.
2. Read `ordered_on` instead. Four sales were in December, one in January and one date is missing.
3. Check the original order behind receipt **R06**. Open either outcome below. In a real export, keep the date blank until you find it.

<details>
<summary><strong>R06 was ordered on 31 December</strong></summary>

Only R05 came from the four shirts sold in January. **1 out of 4 = 25%** by the cutoff. [Inspect the December version](tee-dec.csv).

</details>

<details>
<summary><strong>R06 was ordered on 12 January</strong></summary>

R05 and R06 both came from January sales. **2 out of 4 = 50%** by the cutoff. [Inspect the January version](tee-jan.csv).

</details>

## What the buyer can say today

**25% to 50% of January shirts had come back by 31 January. One order date still needs checking.** The desk handled six returns, including earlier sales. Dividing all six by four gives 150% because the two groups differ.

More shirts could come back in February. Give each sales month the same time to accrue returns before comparing it with another month. Four sales alone tell you little about the next batch.

## Before the next export

For six rows, filter the order date column for blanks. For repeated exports, DevWorkroom subscribers can use **Data Integrity Sentinel** to flag the rows to investigate. Try the sample files with column `ordered_on` and the rule **Every row has a value**.

| File | Result from the sample check |
|---|---|
| Original | Data row 6 flagged, receipt R06 |
| December version | No blanks flagged |
| January version | No blanks flagged |

Both completed files pass the same check. Only the original order tells you which date belongs there. The tool checks the field. You verify the source and calculate the rate.

[Compare DevWorkroom plans for repeat checks](https://devworkroom.com/?utm_source=github&utm_medium=example&utm_campaign=return_window#pricing)
