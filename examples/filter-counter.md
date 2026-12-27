# Two orders, two matches. Can you ship either filter?

![Two M4 filter orders. Serial 500 matches A and B. Serial 600 has no match. After the supplier corrects the ranges, the orders match B and C respectively.](filter-counter.gif)

A parts desk needs one approved filter per order. In this fictional catalogue, both ends of each range count.

| Filter | Model | First serial | Last serial |
| --- | --- | ---: | ---: |
| A | M4 | 400 | 500 |
| B | M4 | 500 | 599 |
| C | M4 | 601 | 700 |
| D | M7 | 400 | 700 |

Two M4 orders arrive. P1 is for serial **500**. P2 is for **600**. A report shows two matches in total. Pick a response.

<details>
<summary>Ship the first match for each order</summary>

Both matches belong to P1. Taking the first picks A or B according to the sort order. P2 has no matching filter for its model. Filter D covers the number but belongs to M7. Hold both orders.

</details>

<details>
<summary>Ask the supplier about both boundaries</summary>

Yes. In this example, the supplier confirms A ends at 499 and C starts at 600. After the update, P1 has one match (B) and P2 has one (C). A single match still needs to agree with the approved catalogue.

</details>

## Try changing one boundary

Paste the example into the Advanced Editor of a new blank Power Query query. It uses invented data and makes no external requests. Start with both switches set to `false`. Change one to `true`, then try both.

```powerquery
let
    FixOverlap = false,
    FixGap = false,
    LastA = if FixOverlap then 499 else 500,
    FirstC = if FixGap then 600 else 601,
    Orders = #table(
        {"OrderID", "Model", "Serial"},
        {{"P1", "M4", 500}, {"P2", "M4", 600}}
    ),
    Filters = #table(
        {"Family", "FirstNo", "LastNo", "FilterID"},
        {
            {"M4", 400, LastA, "A"},
            {"M4", 500, 599, "B"},
            {"M4", FirstC, 700, "C"},
            {"M7", 400, 700, "D"}
        }
    ),
    ByModel = Table.NestedJoin(
        Orders, {"Model"}, Filters, {"Family"},
        "Candidates", JoinKind.LeftOuter
    ),
    Counted = Table.AddColumn(ByModel, "matches", (job) =>
        Table.RowCount(
            Table.SelectRows(job[Candidates], (part) =>
                part[FirstNo] <= job[Serial] and
                job[Serial] <= part[LastNo]
            )
        ), Int64.Type),
    Result = Table.SelectColumns(Counted, {"OrderID", "matches"})
in
    Result
```

Count the candidates **before expanding the match list**. That keeps the unmatched order visible and gives you one count for every input row.

<details>
<summary>Compare all four results</summary>

| Supplier correction | P1 count | P2 count | Orders to investigate |
| --- | ---: | ---: | --- |
| Neither | 2 | 0 | P1 and P2 |
| A ends at 499 | 1 | 0 | P2 |
| C starts at 600 | 2 | 1 | P1 |
| Both | 1 | 1 | Neither on this check |

Keep these two orders in a test file. Run them after every supplier refresh. To check for gaps elsewhere in this example, test all 301 serials from 400 to 700.

</details>

## When a supplier sends another file

If you already check this in Power Query, keep the counts there. If someone else reviews exports from several suppliers, a DevWorkroom subscription lets them apply the same rule to each prepared file and see the affected rows.

In Data Integrity Sentinel, use **Advanced JSON / import** with the [original counts](filters-original.json) and then the [corrected counts](filters-corrected.json). Use the download button on each file to get the JSON. Both samples require a count and allow only 1. The first run flagged rows 1 and 2. The second flagged neither.

The tool checks supplied counts. Your query finds the matches and your supplier confirms compatibility. The exercise above is free.

[View DevWorkroom plans for repeat checks](https://devworkroom.com/?utm_source=resource&utm_medium=lesson&utm_campaign=filter_counter#pricing)
