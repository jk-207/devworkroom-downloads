# Four thank-yous. Two go to the wrong team.

A community fundraiser wants to thank each team for each gift it helped bring in. Three gifts generated four notes. Every gift has the right number of notes. So does every team.

**Which two notes would you hold?**

<img src="notes.png" alt="Gift 17 credits Moss and Fern in both lists. Gift 18 credits Moss but queues Ivy. Gift 19 credits Ivy but queues Moss." width="480">

<details>
<summary><strong>Reveal the two notes</strong></summary>

Hold **18 to Ivy** and **19 to Moss**. The agreed list assigns 18 to Moss and 19 to Ivy. The two rows for gift 17 are both right. Deleting one would leave out a team.

This is a fictional recognition list. Each gift appears once in the gift register. Several teams can share credit for helping.

</details>

## How many queues would pass the totals check?

Cover the agreed column. You have these clues.

* Gift 17 needs two different teams. Gifts 18 and 19 need one each.
* Moss gets two notes, Fern gets one and Ivy gets one.
* You can only thank a team once for any particular gift.

Try to make a different queue that obeys all three rules.

<details>
<summary><strong>Compare your answer with every possible queue</strong></summary>

**Five queues fit. Only one matches the agreed list.**

| Gift 17 | Gift 18 | Gift 19 |
| --- | --- | --- |
| Moss + Fern | Ivy | Moss |
| **Moss + Fern** | **Moss** | **Ivy** |
| Moss + Ivy | Fern | Moss |
| Moss + Ivy | Moss | Fern |
| Fern + Ivy | Moss | Moss |

When Moss helps with 17, choose either Fern or Ivy as its partner. That leaves two ways to assign 18 and 19 for each choice. When Moss sits out 17, it has to get both remaining notes. That gives four plus one.

[Enumerate the five in SQLite](possible.sql). This small example tries all 126 ways of choosing four cells from a three-by-three grid. It illustrates the ambiguity. Use a direct comparison for a real list.

</details>

## A check that distinguishes them

Ask the team that approved the notes for its list of expected **gift and team pairs**. If you build both lists from the same export, the two can agree on the same error.

[Run the four-row comparison in SQLite](check.sql) using the fictional records included in the query. Both queries work in an empty session with no setup. The comparison counts each pair on each side. It also flags null IDs and repeated pairs, even if both lists contain the same repeat.

| Gift | Team | Expected | Queued |
| --- | --- | --- | --- |
| 18 | Ivy | 0 | 1 |
| 18 | Moss | 1 | 0 |
| 19 | Ivy | 1 | 0 |
| 19 | Moss | 0 | 1 |

Those four differences describe two notes. Each wrong assignment creates an extra pair and leaves a gap where the correct pair should be.

**Try the fix.** In the queue, set 18 to Moss and 19 to Ivy. Run the comparison again. Expect zero rows. Reverse the order of the four entries and check again. The result should stay empty.

For a different workflow, first decide what makes a note unique. If a team can receive two notes for one gift, include a stable note ID. For real records, use team IDs in place of names and reconcile locally. This exercise uses invented identifiers only.
