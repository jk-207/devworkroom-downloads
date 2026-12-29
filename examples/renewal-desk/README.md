# One client. Two sites. Which renewal stays?

A shop owner renews one air conditioning contract. The other site still has ten days left. Should both sites disappear from your reminder list?

**[Download the two-minute desk exercise (PDF)](https://raw.githubusercontent.com/jk-207/devworkroom-downloads/main/examples/renewal-desk/two-sites.pdf)**

Tap a choice or follow the page numbers. You can also [read the pages here](two-sites.pdf). Use the last page as a team checklist. The exercise is free, with no account or customer data required.

## For the person running the huddle

Put one person in charge of the agreements and another in charge of the reminder list. Ask each person to choose independently. Compare their choices after the second round.

<details>
<summary><strong>Reveal the two decisions and the late renewal</strong></summary>

Our fictional team only considers agreements with 0 to 30 days left, including both endpoints. North and South belong to the same owner. West belongs to another customer.

| Agreement | 8 am | 9 am |
| --- | --- | --- |
| North N17 | 370 days left | 370 days left |
| South S18 | 10 days left | 375 days left |
| West W05 | 24 days left | 24 days left |

At 8 am keep South from the first pair. West also qualifies. At 8:55 South renews. Refresh the list and keep West only. Check the intended recipient, permissions and any holds separately.

**The trap** is that a perfect test of the 8 am file still passes at 9 am. Ask who checks that a more recent file is available.

</details>

## If this happens every week

You can do the exercise by hand. With a DevWorkroom subscription, Data Integrity Sentinel can check a fresh list for missing or repeated agreement IDs and day counts outside the chosen window.

1. Open [the fictional 9 am data](queue.json). In Data Integrity Sentinel, choose **Advanced JSON / import** and paste the sample. Read the analysis notice before continuing.
2. Run the check. Row 1 has 375 days left. Confirm the renewal in the exercise before excluding S18 from this reminder queue.
3. Remove the S18 object and its trailing comma from your practice copy. Run the check again. W05 passes the four rules.

We ran this example locally in the web and desktop engines. Both flagged the refreshed South entry. Neither flagged the old file. The tool checks the supplied values. It cannot update your records, decide who may be contacted or send a reminder.

[Compare DevWorkroom subscriptions](https://devworkroom.com/?utm_source=github&utm_medium=practice&utm_campaign=two_sites#pricing)
