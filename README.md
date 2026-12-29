# DevWorkroom

Official desktop downloads and practical testing examples for people shipping apps and websites.

**[Download for Mac or Windows](https://devworkroom.com/?utm_source=github&utm_medium=readme#downloads)** · [See App Breaker](https://devworkroom.com/app-breaker/?utm_source=github&utm_medium=readme) · [Compare plans](https://devworkroom.com/account/?utm_source=github&utm_medium=readme#pricing)

## What do you need to check?

- **A 4 pm pickup when the shop closes at 2?** [Download the free holiday hours check (fillable PDF)](https://github.com/jk-207/devworkroom-downloads/raw/refs/heads/main/examples/closing-time.pdf). Compare the business listing, contact page and pickup page before customers set out.
- **Ordered blue, but the cart says red?** [Try the two-person cart test](examples/cart-switch.md). A 20-second clip shows the change. Compare your answer with the sample report.
- **Seven tickets and one developer?** [Choose which issue to investigate first](examples/weekly-triage.md). Copy the questions into your next release review.

<details>
<summary><strong>Checking holiday hours across several shops? See which row the paid tool flagged.</strong></summary>

Two fictional shops have different closing times on 31 December. West closes at 2 pm. East closes at 5 pm. The West contact page shows 5 pm. Checking for a valid time alone would miss the mistake.

1. Compare the [first check](examples/closing-before.json) with the [retest](examples/closing-after.json). Both files are free to inspect.
2. In our local **Data Integrity Sentinel** check, row 2 of `observed` failed. The combination `West | 2026-12-31 | 17:00` was missing from the approved list. Changing the time to `14:00` cleared the warning.
3. For repeat checks, subscribers can import either file with **Advanced JSON / import** and reuse the rules with their own tables. Keep the shop, date and local time together in the `slot` column.

You collect the times and check that every page is listed. The tool checks the rows you supply. It cannot tell whether someone skipped a page or whether the live hours have changed.

[Compare DevWorkroom plans for repeat checks](https://devworkroom.com/?utm_source=github&utm_medium=readme&utm_campaign=closing_time#pricing)

</details>

## Give a developer a bug they can reproduce

“Uploads are broken” leaves a developer guessing. Try sending **“A 1 MB file works. A 6 MB file gets ‘Too large’ even though the limit is 10 MB.”**

1. Hold the account, file type and build constant. Change just the size.
2. Record the exact error alongside one example that worked.
3. Check the approved limit with the person responsible for the app. After a fix, repeat both tests.

[Copy a blank issue template](examples/bug-report.md) · [Open the free report worksheet](https://devworkroom.com/bug-report/?utm_source=resource&utm_medium=github&utm_campaign=upload_example)

### Try the sample in DevWorkroom

Save [file-size.json](examples/file-size.json) and load it in [Bug Capsule](https://devworkroom.com/tools/?product=capsule&utm_source=github). Review the steps, expected result and filtered log. In this fictional example the test email becomes `[REDACTED EMAIL]`. Always check for private details before sharing a report.

In our local size check, **ConfigGuard** compared two configuration snapshots and flagged `MAX_UPLOAD_MB changed`. The report identifies the setting. A separate review of the demo configuration showed the limit had dropped from 10 MB to 5 MB.

| Test file | First check | After restoring the demo limit |
| --- | --- | --- |
| 1 MB | Accepted | Accepted |
| 6 MB | Too large | Accepted |

These are local validation results with fictional data. No files were sent to a live service.

## Test a CSV importer with Python

[Run five small cases](examples/python-csv-check.md) to see why a quoted comma, a missing field and an empty quantity need different checks. Both snippets use the Python standard library.

## Check a WooCommerce price update

[Try the three-product puzzle](examples/woocommerce-price-check.md). Two products have the wrong price, yet the total matches. The exercise includes a staging CSV, a control product and a report template.

## Test a mobile release

Two manual exercises with fictional data and a report you can copy into your tracker.

- **[iOS · Correct a form error at the largest text size](examples/ios-dynamic-type.md)** — Compare the same step with the keyboard open and closed.
- **[Android · Rotate a half-finished form](examples/android-rotation.md)** — Catch a draft that keeps the note but loses its delivery choice.

## Could a customer book an expired quote?

[Try the two-tab exercise](examples/quote-clock.md). The $840 quote expired at 17:00. One tab still says **Accept**. Find out what happened before reporting a booking at the old price.

For a one-off report, copy the ticket at the end of the exercise. If your team retests quotes after every release, Bug Capsule can turn your observations into numbered steps and filter common private details from logs. In our local check, Bug Capsule replaced the test email in [this sample ticket](examples/quote-ticket.json) with `[REDACTED EMAIL]`. Review the output before sharing. You still test the booking yourself.

[Compare subscriptions for repeat testing](https://devworkroom.com/?utm_source=github&utm_medium=readme&utm_campaign=quote_clock#pricing)

## Trace a missing workshop signup alert

[Try the two-inbox exercise](examples/workshop-inboxes.md). One team got the email. The other missed it. See how an earlier test changes which website edit is worth investigating. Includes two sample timelines for ChangeTrace.

## Could a tutor tell the class count changed?

[Compare two class registers](examples/second-save.md). Both show eight learners, then nine. Try the correction with a keyboard and a screen reader. The free lesson includes an offline example and a ticket you can copy.

For teams repeating these checks on each release, Bug Capsule turns your observations into numbered steps and filters common sensitive details. In the two [sample reports](examples/register-reports.json), it masked a fictional tutor email and kept the first save and the correction separate. Review the output before sharing. You still check speech and focus yourself.

[Compare DevWorkroom subscriptions](https://devworkroom.com/#pricing)

## Choose your next step

- **Testing a site you control?** [App Breaker](https://devworkroom.com/app-breaker/?utm_source=github&utm_medium=readme) offers browser checks for verified public HTTPS sites.
- **Learning to build an app?** [Read the basic guide](https://devworkroom.com/guide/?utm_source=github) or [explore sample reports](https://devworkroom.com/examples/?utm_source=github).
- **Ready to run a tool?** [Create an account](https://devworkroom.com/account/?utm_source=github&utm_medium=readme#create-account) and choose a subscription.

The basic guide and blank report are free. Tool runs and full guides require a subscription.

For help, email [DevWorkroom support](mailto:support@devworkroom.com). Keep credentials, customer information and private logs out of public issues.
