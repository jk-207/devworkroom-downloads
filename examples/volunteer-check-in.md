# Volunteer check-in template for a last-minute gate change

**Four shifts filled. Who still has the old gate?** At 7:30 am the festival moves check-in from East gate to the blue tent inside West gate. The shift still starts at 9 am. Volunteers need to arrive at 8:45.

[Download the free two-page check-in sheet](https://github.com/jk-207/devworkroom-downloads/raw/refs/heads/main/examples/volunteer-gate-change.pdf)

Print page one or save a blank copy and fill it in with a PDF reader. Page two gives the crew a practice round and a message they can adapt. No account needed.

### Run a 60-second handover

Ask a second lead which shift codes they would follow up before 8:15. These are fictional replies.

| Shift | Last reply | Brief |
| --- | --- | --- |
| V1 | 7:34 · West, blue tent, 8:45 | 2 |
| V2 | 7:20 · East, lawn desk, 8:45 | 1 |
| V3 | No reply | — |
| V4 | 7:56 · West, blue tent, 8:45 | 2 |

<details>
<summary>Reveal the two open shifts</summary>

**V2** replied before the change. **V3** has no reply. A list of people who never answered misses V2.

Ask each to repeat the gate, meeting point and arrival time through your usual team channel. Record the matching version only after you hear back. At handover, give each open shift a follow-up owner.

</details>

### Checking a longer roster every week?

Use shift codes and keep contact details in your private roster. Compare the version each person confirmed with the current brief. Update the list only when you have the new information.

For larger exports, DevWorkroom subscribers can run two checks in **Data Integrity Sentinel**. Here is what the tool found on the [practice CSV](gate-before.csv), where version 2 is current.

| Check on confirmed_version | Result |
| --- | --- |
| Required | Data row 3 has no version |
| Range with minimum 2 and maximum 2 | Data row 2 has an older version |

After both volunteers confirm the new details in this example, the [second CSV](gate-after.csv) passes both checks. The tool checks the file you supply. Your team still contacts volunteers, verifies replies and updates the roster.

[Compare DevWorkroom plans for repeat CSV checks](https://devworkroom.com/?utm_source=github&utm_medium=template&utm_campaign=gate_change#pricing)
