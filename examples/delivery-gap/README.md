# When €5 off means €3 more to pay

<img src="basket.png" alt="Fictional €78 basket. A €5 code brings goods to €73. Adding €8 delivery takes the total to €81. An €80 basket still qualifies for free delivery with the code." width="360">

**Check the amount due while the shopper can still remove the code.** If your basket says delivery is free, does the next screen agree?

In this fictional shop, delivery costs €8 below €75 **after** discounts. We tested seven baskets twice in a local demo. Three showed free delivery after the code even though €8 was due. Refreshing the quote fixed all three messages. The same three orders still cost more with the code.

## Try it before the next sale

Use your own test shop, a dummy basket and a single delivery option. Stop before placing an order.

1. Write down the total including delivery without the code.
2. Apply your test code. Record the new goods subtotal, the delivery quote beside the code and the delivery cost at the final step.
3. Remove the code. Check that the quote and total both return to their starting values.
4. Repeat with goods one cent below, exactly at and one cent above the free delivery minimum **after** the code.

| Goods after code | Delivery due | Effect of the €5 code |
| ---: | ---: | ---: |
| €74.99 | €8 | Pay €3 more |
| €75.00 | €0 | Save €5 |
| €75.01 | €0 | Save €5 |

For the €78 example, a clearer basket message would be **“The code saves €5 on items. Delivery now costs €8. Your total is €81, up €3.”** Give the shopper a way to remove the code there.

## Check a whole set of baskets

Use the [first run](before.csv) and [retest](after.csv) as free practice files. All amounts are in euro cents. The only difference in the demo is when the basket refreshes its delivery quote.

| Test | Calculation | What to check |
| --- | --- | --- |
| Quote accuracy | `fee_gap` = delivery due minus delivery shown | Any value other than zero |
| Real saving | `saving` = total without code minus total with code | Any negative value |

If you repeat this after each release, **Data Integrity Sentinel** can flag the rows for review. Supply the calculated columns in a CSV without customer details. Run a range check on `fee_gap` with both limits set to 0. Then check `saving` with a minimum of 0 and no maximum.

In our local test the tool flagged data rows 2, 3 and 4 for both checks. On the retest only the saving check flagged those rows. The tool checks the figures you supply. You run the baskets and decide whether to change the offer.

[Compare DevWorkroom subscription plans for repeated checks](https://devworkroom.com/?utm_source=github&utm_medium=merchant_example&utm_campaign=delivery_gap#pricing)

## How shops describe the minimum

Three Irish delivery pages illustrate why it helps to test the exact boundary. These examples were selected because they discuss discounts. We read their terms on 29 December 2026, Irish time. We did not test their checkouts. All figures in the demo above are fictional.

- [Little Oak Toys](https://www.littleoaktoys.ie/pages/frequently-asked-questions) includes €75 in its free delivery offer and distinguishes a discount from payment by gift card or store credit.
- [Semilac Ireland](https://www.semilac.ie/policies/shipping-policy) includes €100 after discounts in its free delivery offer.
- [JAKO Ireland](https://jako.ie/pages/shipping-info) describes its offer as applying above €100 after discounts and flags exceptions for some bulky items.

The difference between “over” and “at least” is a question to check with the shop. These pages tell us nothing about how often shoppers leave or whether a particular store has a problem.
