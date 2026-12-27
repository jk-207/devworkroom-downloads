# A two-ticket test for bakery pickup changes

![Bake 6 or 18? The 9 am slot just closed. A paid order for 12 croissants at 9 am and another for 6 at 10 am. Fictional Saturday bakery exercise.](bake-6-or-18.png)

**Fold the answer under and ask the team for tomorrow’s bake count.** [Print the one-page exercise](https://github.com/jk-207/devworkroom-downloads/raw/refs/heads/main/examples/bake-6-or-18.pdf).

<details>
<summary>Reveal the answer and the production check</summary>

**18 croissants.** At this fictional bakery, closing a slot prevents new orders. Both existing tickets are still due. Counting only orders in open slots would leave a dozen off the prep sheet.

1. Pull all paid orders still due on Saturday. Include pickup times hidden from new customers and account for cancellations and refunds.
2. Compare the tickets with the times the counter can cover. If 9 am is unavailable, check capacity and agree on a new time with the customer.
3. If A moves to 10 am, reprint the list. You should see two tickets at 10 am and 18 croissants in total.

For a system you use, check how it treats existing orders when you close a slot. Rehearse with paper tickets before changing a live schedule.

</details>

### If your counter handles several pickup windows

We ran the same two fictional tickets through DevWorkroom’s Data Integrity Sentinel. A reference rule checked each ticket’s pickup time against open times in a prepared JSON export. Closing 9 am flagged the first ticket. After the agreed move to 10 am, the flag cleared. Staff still need to check capacity, contact the customer and count the pastries.

The exercise is free. Running the tool requires a subscription. [See more shop examples](https://devworkroom.com/examples/?utm_source=resource&utm_medium=editorial&utm_campaign=bake_count).
