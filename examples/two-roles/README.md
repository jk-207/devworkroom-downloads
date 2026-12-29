# Who gets the 10 am reminder?

![Saturday museum roster. ID 17 is a member and the approved desk volunteer. After import, 17 is a member only. ID 21 was a member only and gained the desk shift. ID 38 leads the 11 am tour in both lists.](desk.png)

Your museum has just moved its membership records. Both lists show three people and four roles. **Would you send the reminders?**

<details>
<summary><strong>Check your answer</strong></summary>

**Hold the reminders.** The imported list would tell member **21** to open the desk. Volunteer **17** agreed to that shift. The 11 am tour still belongs to **38**.

Confirm the assignment with the shift lead. After the correction, check the reminder preview for both members. Only 17 should get the desk reminder.

</details>

## What changed on your roster?

Choose the closest symptom. These are fictional exercises. You can do all three on paper.

<details>
<summary><strong>Everyone is here, but a shift is empty</strong></summary>

Keep the three people in the picture. Cross out the yellow desk label on the imported side. Count the roles again.

**Three roles remain.** Member 17 needs two entries, one for membership and one for the desk. Check whether the import kept only one role per person. Merging the two entries would hide the shift.

</details>

<details>
<summary><strong>The totals match, but the wrong person gets a reminder</strong></summary>

Read across the yellow labels in the picture. Match each person’s ID with the exact role and shift.

**One pair is missing and one is unexpected.** The desk changed from 17 to 21. Start with the approved list to find what went missing. Start with the imported list to find what appeared. Check both directions before making the correction.

</details>

<details>
<summary><strong>One volunteer gets the same reminder twice</strong></summary>

Move the imported desk label back to 17 and add a second copy of that desk label under 17.

**Only the second desk entry repeats.** Membership and a desk shift belong together. Removing every repeated person ID would lose a valid role. Check for repeated assignments first. If there is only one, check the reminder settings separately.

</details>

## Take this to your next shift handover

Have one person read the approved assignments and another mark each match on the imported list **once**. Swap lists. Circle any unmatched entries and note the shift lead’s decision.

> Event and date ___ · Time ___ · Person ID ___ · Role ___  
> Expected ___ · Imported ___ · Checked by ___ · Reminder preview ___

Use one event per sheet. For a longer roster include the event, date and time in each assignment so next Saturday’s shift stays separate. Keep actual member details in your own system.

## Checking a new export every week?

A DevWorkroom subscription includes **Data Integrity Sentinel**. Reuse the six rules in these examples to flag blanks, repeats and mismatches in prepared lists. Your team supplies the approved assignments and checks the reminders. The tool does not connect to your roster, change shifts or send messages.

<details>
<summary><strong>See the sample files and the rows we flagged</strong></summary>

Each file contains two fictional lists for a single Saturday. In the files, `17|desk-10` means person 17 on the 10 am desk. Row numbers start at 1 in each list.

- [Empty desk](missing.json) — approved row 2 has no match.
- [Wrong volunteer](swapped.json) — approved row 2 and imported row 4 have no match.
- [Repeated shift](duplicate.json) — imported row 5 repeats row 4.
- [Corrected roster](restored.json) — none of the six rules flagged a row.

We checked these examples with the web and desktop analysis code. You can read the files without an account. To rerun one with a subscription, download the raw JSON file, open Data Integrity Sentinel, choose **Advanced JSON / import**, select the file and choose **Analyse evidence**. A clean result only covers the rules and data supplied.

</details>

[Compare monthly and annual DevWorkroom plans](https://devworkroom.com/?utm_source=resource&utm_medium=workshop&utm_campaign=two_roles#pricing)
