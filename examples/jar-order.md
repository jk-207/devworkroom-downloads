# The cheaper jar costs $7 more at checkout. Why?

You need 25 empty jars for a candle order. A quotes $1.50 each. B quotes $1.70. Both sell identical jars in full cases. Which order takes less cash today?

![For 24 jars, A costs $44 delivered and B costs $55. For 25 jars, A costs $62 and B costs $55. A needs a third case.](jar-order.svg)

## Compare the two quotes

These are fictional US dollar prices for the same delivery date. Each supplier charges delivery once.

- **A** sells 12 for $18, plus $8 delivery. Two cases cover 24. For 25 you need three cases, so you pay $62 and have 11 jars left.
- **B** sells 10 for $17, plus $4 delivery. Three cases cover either order. You pay $55 and have five left when you make 25 candles.

B takes $7 less cash for this batch. A gives you six more jars for that $7. Will you use them before your next order?

## Try your own numbers

Open the [free offline comparison sheet](jar-order.html) and use **Download raw file** on GitHub. Open the saved HTML file in your browser. Switch between 24 and 25, then replace the sample numbers. You can print the comparison. It needs no account and sends no data.

You can also count boxes, tins or bottles instead of jars.

On paper, write the quote date and check that both prices cover the same item, currency, tax basis and delivery deadline. Use these steps for each supplier.

1. Divide the quantity you need by the number in a case. Round up to a whole case and check the supplier’s minimum order.
2. Multiply the case count by the price per case. Add delivery once.
3. Subtract the quantity you need from the number you’ll receive. Keep that spare stock beside the total.

Recheck shipping if the order crosses a weight or free delivery threshold. Compare the final quotes before ordering.

## When a new price list arrives

A case price of $18 pasted into a **per jar** column looks like a valid number. For our sample, we expected a price between $1 and $2 before delivery. We checked two fictional lists in DevWorkroom’s Data Integrity Sentinel.

| Sample list | A | B | Result |
| --- | ---: | ---: | --- |
| [As entered](jar-original.csv) | $18.00 | $1.70 | Row 1 flagged |
| [After manual correction](jar-corrected.csv) | $1.50 | $1.70 | No range warnings |

Both files use the same rule. The check identifies rows outside the range you set. A wrong price inside the range can pass. Check for blanks separately.

The comparison sheet is free. If you check fresh exports every week, a DevWorkroom subscription lets you run rules across the list. You decide what to correct. [See another stock check and subscription options](https://devworkroom.com/examples/#stock).
