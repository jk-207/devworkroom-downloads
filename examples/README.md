# Reproduce a file upload bug

[Watch the 79-second walkthrough](https://youtu.be/NMXeqBnc9X8) · [Open the free template](https://devworkroom.com/bug-report/?utm_source=resource&utm_medium=github&utm_campaign=upload_lesson)

Suppose your form promises a 10 MB limit. A customer says the upload failed. Which detail would you ask for first?

Try **two file sizes** in an authorised test environment. Keep the browser, account and file type the same. Use dummy files and reset the form between attempts.

| File | Expected | First check | Retest |
| --- | --- | --- | --- |
| 1 MB | Accepted | Accepted | Accepted |
| 6 MB | Accepted | Too large | Accepted |

These are results from a fictional local example. ConfigGuard flagged a change to `MAX_UPLOAD_MB`. A separate check of the demo settings showed that 10 MB had become 5 MB. Restoring the approved limit in the demo let both sizes pass. In your own app, confirm the intended limit before making changes.

## For one ticket

Copy [the blank issue template](bug-report.md) into your tracker. Include both results and the exact error text. Leave out customer files, credentials and private links. You can do this without an account.

## For repeated testing

If your team collects logs every release, [compare DevWorkroom subscriptions](https://devworkroom.com/account/?utm_source=github&utm_medium=sample&utm_campaign=upload_lesson#pricing). All nine tools and the full guides are included.

1. Open [file-size.json](file-size.json) and use GitHub’s **Download raw file** control.
2. With an active subscription, [open Bug Capsule](https://devworkroom.com/tools/?product=capsule&utm_source=github) and import the sample.
3. Check that the three steps remain in order and the sample email is replaced with `[REDACTED EMAIL]`. Review the rest of the report before exporting. Automatic filtering can miss private information.

The JSON contains observations. It does not upload files, run a website test or change settings.

[Desktop downloads and support](../README.md)
