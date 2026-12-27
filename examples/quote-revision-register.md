# Quote revision register for freelancers

![Two $900 quotes. Q41-R1 includes three landing pages. Q41-R2 includes two landing pages and a launch email. Which did the client approve?](quote-revision-preview.png)

“Approved. Please start.” The link now shows the revised quote. If the client read the original, you could spend tomorrow building the wrong thing.

**[Download the free fillable register (PDF)](https://github.com/jk-207/devworkroom-downloads/raw/refs/heads/main/examples/quote-revision-register.pdf)** · Two pages · No account needed

Save a copy and open it in a PDF reader. Page 1 shows the example. Type into page 2 or print it. Keep the filled copy private.

## Before you brief the designer

1. Save each quote as you send it, even when both use the same link. Record the filename, date, deliverables and total.
2. Write **HOLD** if the reply could refer to either version. Here’s a question you can adapt.

   > Could you confirm Q41-R2 for $900, covering two landing pages and one launch email?

3. Once the client confirms a specific version, record its ID and the message reference. Give the designer the matching file.

## Which check fits your workload?

| One project · free register | Weekly handoffs · paid DevWorkroom tool |
| --- | --- |
| Compare the client’s reply with each saved quote. | Use Data Integrity Sentinel to find blank or unknown version IDs across a prepared export. |
| Write down the confirmed ID and scope. | Check each flagged row against your records, then rerun the same rules on the updated export. |

**A real ID can still be the wrong one.** In our fictional test, row 1 had no version and row 2 pointed to Q57-R3, which was missing from the list of saved quotes. Both were flagged. After checking the replies and entering Q41-R2 and Q57-R1, both flags cleared. Swapping Q41-R2 back to Q41-R1 also passed because both versions existed. Only the client’s reply tells you which one to use.

<details>
<summary>Try the two sample files with a subscription</summary>

Download the [original JSON](quote-revisions-before.json) and [corrected JSON](quote-revisions-after.json) using the download button on each file. In Data Integrity Sentinel, choose **Advanced JSON / import**, select one file and choose **Analyse evidence**. Repeat for the second file. The samples contain fictional IDs only.

The tool checks the rules in the supplied JSON. It cannot read the register, recover an overwritten quote or decide what the client agreed to. Keep private client files and messages out of the sample.

</details>

[Compare DevWorkroom plans for repeat checks](https://devworkroom.com/?utm_source=resource&utm_medium=example&utm_campaign=quote_revisions#pricing)
