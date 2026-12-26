# One jacket came back. Why can two people buy it?

**A 60-second stock check for shop teams** · Two rounds with fictional returns · Play here without signing in

![One navy jacket on the rack. At 09:08 the shop adds one unit under R17. At 09:11 the warehouse also adds one under R17. The stock count starts at zero.](one-jacket.png)

## Round 1 · A second sale comes in

You start with no navy jackets in size M. One comes back, passes inspection and gets a label, **R17**. Your shop and warehouse both add to the same stock total. Each physical jacket gets one label and should add one unit.

| Time | Source | Style and size | Return label | Added |
| --- | --- | --- | --- | --- |
| 09:08 | Shop | NV-M | R17 | 1 |
| 09:11 | Warehouse | NV-M | R17 | 1 |

A shopper buys the jacket. **Can you fill the next order from this rack?**

<details>
<summary>Reveal the count</summary>

**No.** Both systems counted R17. After one sale, the screen says one is left. The rack is empty.

Look up both entries against the receiving log. In this example the shop already recorded the return, so the warehouse entry would count it again. Check which system should record the increase before changing any stock.

</details>

## Round 2 · Same style, different label

Start again at zero. This time two inspected jackets are on the rack.

| Time | Source | Style and size | Return label | Added |
| --- | --- | --- | --- | --- |
| 09:08 | Shop | NV-M | R17 | 1 |
| 09:11 | Warehouse | NV-M | R18 | 1 |

**Which column tells you whether a jacket was counted twice?**

<details>
<summary>Reveal the useful column</summary>

**Return label.** R17 and R18 belong to separate jackets. Both entries are valid. The style code NV-M repeats because the jackets are the same size and colour. Removing a row on that basis would hide a jacket you could sell.

</details>

## Try the same check on your next export

Use a copy of the stock increases for one location. Choose a reference that both systems share and that should occur once per returned unit. In a spreadsheet, highlight repeated references. Check missing references separately. Match any flagged rows to your receiving log.

If your store uses one reference for a whole parcel, or each system assigns a different ID, this test alone cannot tell you how many items came back. Check individual lines and quantities.

### When you repeat this every week

With a DevWorkroom subscription, run **Data Integrity Sentinel** on a CSV export. Select `unit_ref` and **Values do not repeat**. Run **Every row has a value** separately for blanks. We ran these checks on the fictional examples below.

| Practice CSV | Duplicate check on unit_ref |
| --- | --- |
| [One jacket, counted twice](returns-one.csv) | Flags data row 2 |
| [One jacket, reviewed list](returns-reviewed.csv) | No repeats |
| [Two separate jackets](returns-two.csv) | No repeats |

The second data row is line three including the header. The check flags a repeat in the file. You decide what the physical count supports. The tool makes no changes to your store.

[See a stock check and subscription options on DevWorkroom](https://devworkroom.com/examples/#stock)
