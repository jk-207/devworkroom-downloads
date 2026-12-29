# Reproduce a file upload bug

[Watch the 79-second walkthrough](https://youtu.be/NMXeqBnc9X8) · [Open the free template](https://devworkroom.com/bug-report/?utm_source=resource&utm_medium=github&utm_campaign=upload_lesson)

[Testing something else? Choose a test by symptom.](#choose-a-test-by-symptom)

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

## Choose a test by symptom

Open the line that matches your problem. Each exercise uses fictional data and works without an account.

<details>
<summary><strong>Two orders cost the same but one drink loses its flavour</strong></summary>

[Try the two-latte check](vanilla-check/). Use two dummy orders to check a café menu shortcut. Includes a printable shift card and three fictional exports.

</details>

<details>
<summary><strong>Booking errors fell by half but both roles had more trouble</strong></summary>

[Would you sign off?](room-mix/) Compare the two roles, then change who makes the bookings. Includes a one-slide answer and an offline exercise.

</details>

<details>
<summary><strong>A planner reminder disappears on the weekly page</strong></summary>

[Try the January 2027 planner](january-planner/). Test one typed reminder across a month, a week and a day, then change the next date to check that they stay separate.

</details>

<details>
<summary><strong>Two teams get thanked for the wrong gifts</strong></summary>

[Check the thank-you queue](thank-you-swap/). Find the two wrong notes. See why five different lists pass every team and gift count.

</details>

<details>
<summary><strong>A booking for one seat produces two tickets</strong></summary>

[Play Five Tests Left](five-tests-left/). Find the two settings behind a duplicate ticket. Try a solo game or print the cards for a partner, then see whether your partner can repeat the result.

</details>

<details>
<summary><strong>A podcast chapter link plays the wrong segment after an edit</strong></summary>

[Hear both cuts at the ten-second mark](chapter-clock/). Try two practice recordings and label tracks. Copy the handoff sheet to check a real export against a player.

</details>

<details>
<summary><strong>Enter opens the size guide but tapping it opens Help</strong></summary>

[Reveal the invisible overlap](tap-target/). Compare touch and keyboard results on a fictional shoe card, then retest both buttons. Includes a free offline demo and three settings snapshots.

</details>

<details>
<summary><strong>All 50 pieces of laundry came back, yet two trips look wrong</strong></summary>

[Try the hotel laundry exercise](return-slips/). Fold the printed answer under or open the three slips on a phone. Decide which receipts need a second look.

</details>

<details>
<summary><strong>The volunteer count matches, but someone else gets the shift</strong></summary>

[Check the museum roster](two-roles/). Choose the problem you see and practise checking a missing, reassigned or repeated shift.

</details>

<details>
<summary><strong>A meeting reminder is an hour early in Vancouver</strong></summary>

[Compare the two clocks](two-pacific/). Run the same four checks in a browser and on a server, then see which time to put in the reminder.

</details>

<details>
<summary><strong>A yarn kit is missing the dye lot needed for a repeat order</strong></summary>

[Print four yarn keepers](yarn-keepers/) for your project bags. Try a three-kit packing check and see why two identical dye lots can be fine.

</details>

<details>
<summary><strong>A renewal reminder is queued for a contract that just renewed</strong></summary>

One owner has two service agreements. A last-minute renewal changes the list. [Make two decisions at the service desk](renewal-desk/) and print the checklist for your next run.

</details>

<details>
<summary><strong>A discount raises the final price</strong></summary>

A €5 code makes a €78 basket cost €81. What changes when the basket starts at €80?

[Check the delivery quote and the real saving](delivery-gap/). See why correcting the message can still leave the shopper paying more.

</details>

<details>
<summary><strong>One return added two items to stock</strong></summary>

Match each stock entry to a physical item. Did two teams scan the same jacket, or did two jackets come back on one order?

[Try the two rounds](one-jacket.md). For weekly imports, Data Integrity Sentinel can flag repeated unit references. Your team checks the shelf.

</details>

<details>
<summary><strong>The form said “Thank you” but nobody assigned a seat</strong></summary>

Before you ask someone to register again, check who received the first alert and when. A second signup could take another seat.

[Follow the signup through two inboxes](workshop-inboxes.md). When this happens after an update, ChangeTrace can help you decide which changes to investigate first using your timeline.

</details>

<details>
<summary><strong>Pickup works but the shopper can't get a delivery price</strong></summary>

An update went out two minutes before checkout failed. Would undoing it help? Try a one-minute handover with a teammate.

Choose [shop support](pass-the-ticket/support.md) or [the person on call](pass-the-ticket/on-call.md). Each has one clue the other needs. [Play the full case solo](pass-the-ticket/).

</details>

<details>
<summary><strong>The last two labels shrank but the page count is right</strong></summary>

[Compare two 52-page sample batches](label-51/). Look at pages 50 and 51 at the same zoom. Then check the measurements against the approved width. No printer required.

</details>

<details>
<summary><strong>A price looks like 25.00 instead of 125.00</strong></summary>

[Switch the prefix between AUD and $](currency-fit/). Find the missing digit and check what happens when the prefix gets its own space.

</details>

<details>
<summary><strong>A pop-up disappears but the shop won’t scroll</strong></summary>

A shopper closes a notice. The next product is still out of reach. Try the same swipe with reduced motion on.

[Compare the two swipes](fade-out/). The still image, short recording and two sample reports show what changed.

</details>

<details>
<summary><strong>A saved link opens the right time but hides the date</strong></summary>

Open the old link on a phone. Can you name the day of the class without scrolling? Check again after the notice bar appears.

[Use the handover sheet](jump-link-sheet.md). If you test many pages, Data Integrity Sentinel can flag negative gaps in the measurements you supply.

</details>

<details>
<summary><strong>The site is live but the page still says noindex</strong></summary>

A setting says `'false'`. Does the template treat it as text or as a boolean? Compare the final HTML and response headers after each change.

[Predict what PHP prints](php-noindex.md). ConfigGuard can compare settings across releases. You still need to check the output when only the code changes.

</details>

The examples are free. Running the tools requires a DevWorkroom subscription.

[Desktop downloads and support](../README.md)
