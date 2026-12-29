![Two fictional balls of Rose 018, one from lot 31 and one from lot 32. Which went into the scarf?](rose.png)

**[Print four free yarn keepers (PDF)](https://raw.githubusercontent.com/jk-207/devworkroom-downloads/main/examples/yarn-keepers/yarn-keepers.pdf)**

Choose page 1 for A4 or page 2 for US Letter. Print just that page. No account needed.

### Make one before you lose the band

1. Cut out a card and copy the brand, range, shade code and dye lot. Keep any leading zero in the code.
2. Punch the two circles and tie a short leftover strand through them, or tape it to the back. Keep the original band for care instructions.
3. Add the shop name and a short web address. Pack the card with the project. At a market, try the address on a phone before handing out a batch.

**Which rose?** The shade code alone cannot tell you. If your card says lot 31, ask the shop for 31 and compare the yarn with your strand. A matching number alone cannot guarantee a colour match.

### Packing kits for a shop?

Reused dye lots are normal. A missing lot leaves your customer guessing. Before packing the next run, check that each kit has its own tag ID and that the shade and lot are filled in.

| Tag | Shade | Dye lot |
| --- | --- | --- |
| K01 | 018 | 31 |
| K02 | 018 |  |
| K03 | 018 | 31 |

For one batch, check the table by eye. For repeat batches, DevWorkroom subscribers can open Data Integrity Sentinel, choose **Advanced JSON / import** and paste the [fictional batch](batch.json). The rules check for missing values and repeated tag IDs.

Run it once. K02 is missing its lot. The fictional band says 32. Replace the empty lot with "32" and run it again. The warning clears. Entering the wrong number would also clear it, so compare every number with the actual yarn band.

[Compare DevWorkroom subscriptions for repeat checks](https://devworkroom.com/?utm_source=github&utm_medium=craft&utm_campaign=yarn_keeper#pricing)
