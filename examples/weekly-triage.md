# Which bug would you fix first?

Your team gets seven tickets on Monday morning. One customer writes four times. Two other customers each report a failed upload. The last person says a saved draft has disappeared.

**Which issue do you investigate first?** Try the [seven fictional tickets](seven-tickets.csv) before opening the answer. The account labels are invented. Keep real customer records in your own private tracker.

<details>
<summary>Compare your call with ours</summary>

| Symptom | Messages | Accounts | First move |
| --- | ---: | ---: | --- |
| Saved draft appears to be missing | 1 | 1 | Check for possible data loss now. Confirm the account and workspace before drawing conclusions. |
| Upload below the advertised limit fails | 2 | 2 | Reproduce on the affected build. Try two file sizes with the same file type. |
| Saved filter resets on refresh | 4 | 1 | Link the follow-ups to one issue. Check whether the filter is meant to persist and whether reapplying it works. |

The first report needs prompt investigation even though it came from one account. The upload may block two customers from finishing a task. The four filter messages describe one customer's experience. Revisit the order if the impact changes.

</details>

## Turn the upload reports into one test

**Question for support** — “Can you confirm the size and type of the rejected file, and whether a smaller file of the same type works? Please keep the file itself private.”

On a test system you control, use dummy files and keep the build, browser and account the same. Reset the form between attempts.

- **Expected** — A form with a 10 MB limit accepts both a 1 MB PDF and a 6 MB PDF.
- **Observed in this example** — The smaller file works. The larger file returns “Too large”.
- **Decision** — Keep the reports linked while you check the size limit. If the files fail for different reasons, split the issue.
- **Done when** — Both files work on the corrected build and support can explain what changed.

## Copy this into your own tracker

```text
What was the user trying to finish?
What stopped them?
How many distinct accounts are affected?
What can they do in the meantime?
Is there a risk of data loss?
What one detail would narrow it down?
Which two cases will we retest?
Who owns the next check, and when?
```

## Where a subscription helps

If you only need a ticket, use the [blank report](bug-report.md) or the [free worked example](https://devworkroom.com/bug-report/?utm_source=resource&utm_medium=github&utm_campaign=weekly_triage).

If you prepare reports every release, [see the sample input](file-size.json) and [watch the 79-second walkthrough](https://youtu.be/NMXeqBnc9X8). Bug Capsule turns the steps and logs you provide into a report for review. Check for private details before sharing. Your team still groups the tickets and chooses the priority.

[Compare plans and subscribe to run Bug Capsule](https://devworkroom.com/account/?utm_source=github&utm_medium=worksheet&utm_campaign=weekly_triage#pricing) · [See the other tools](https://devworkroom.com/examples/)
