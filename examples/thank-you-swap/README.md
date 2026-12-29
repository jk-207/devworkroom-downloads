# Which thank-yous would you hold?

<img src="lab/notes.png" alt="Gift 17 credits Moss and Fern. In the queue, gifts 18 and 19 thank Ivy and Moss in the opposite order to the approved list." width="440">

[Try the free puzzle and see all five possible answers](lab/). You can solve it on paper or run the two SQLite examples. No account required.

## If you prepare this list every week

For a one-off list, keep the free comparison. If you regularly hand a file to a teammate who needs the exact rows to review, Data Integrity Sentinel can flag them in a supplied JSON snapshot. Running the tool requires a DevWorkroom subscription.

| Use this example | What the check shows |
| --- | --- |
| [Before the fix](check.json) | Rows 3 and 4 in each list need review. |
| [After the fix](fixed.json) | No findings for these rules, even with the queue in reverse order. |

**What you prepare**  
Keep the approved list separate from the queue. In each file, make one key per gift and team, such as `18/Moss`. This example uses short codes that never contain a slash. For your next check, replace the two lists in the example snapshot and keep the six rules.

**What the tool checks**  
Each key must be present, unique in its list and found in the other list. Checking both ways catches a missing note as well as an extra one. The tool checks only the snapshot you supply. Your team verifies the original assignments and makes corrections. The tool does not send notes or change your records.

Use fictional or de-identified data. Keep donor details out of the file.

[Compare monthly and annual plans for repeat checks](https://devworkroom.com/?utm_source=resource&utm_medium=fundraising&utm_campaign=thank_you_swap#pricing)
