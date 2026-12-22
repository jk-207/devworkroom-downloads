# One workshop signup. Which change could explain the missing alert?

![Test W07 submitted at 10:07. Events received an alert at 10:08. Bookings still had none at 10:12.](workshop-inboxes.png)

The volunteer sees **Thank you**. Events staff have the signup. The person who assigns seats sees an empty inbox. Asking the volunteer to register again could reserve a second seat.

Try this with a teammate on paper. All results are fictional. The times are on 17 December in Sydney (UTC+11).

## You run bookings

In this exercise, both team inboxes should get an alert within five minutes. Your test site saved one entry for W07. You checked both junk folders.

**What would you put in a ticket so the next person can investigate without a volunteer’s email address?**

<details>
<summary>Compare your note with a sample handover</summary>

> **W07 · Workshop signup · Staging**  
> Submitted once at 10:07. Saw “Thank you” and found one saved entry. Expected both alerts by 10:12. Events received one at 10:08. Bookings received none by 10:12, including junk. One attempt. Later delivery unknown.

For a real test, use an authorised test form, fictional details and two test inboxes you control. Check saved entries only if the form keeps them and you have permission. Record your actual delivery target. Leave out private links, names and addresses.

</details>

## You look after the website

The first missed deadline you know about is **10:12**. You have three changes from the same test site.

| Time | Change |
| --- | --- |
| 09:40 | A · Team routing rule |
| 10:00 | B · Workshop email template |
| 10:17 | C · Reminder subject |

Which edit happened too late? Now your teammate finds another test. **W06 was submitted at 09:47 and had already missed its deadline at 09:52.** Which edit still fits both tests?

<details>
<summary>Reveal both results and one check to run next</summary>

C happened after both deadlines. B predates the W07 submission, but the W06 failure was already visible by then. **Only A predates both failures.** That makes it worth checking. The timing alone cannot identify the cause.

Ask the authorised administrator to check whether the test notification listed both destinations. If it did, compare the delivery status for each. If it did not, check the recipient rule. Record a late arrival separately from an alert that never arrives.

</details>

## When the next workshop opens

Use the same form with a fresh test reference. Record the saved entry, each inbox and the deadline again. You can do the whole exercise manually.

For teams comparing release histories, **ChangeTrace** sorts changes from the timeline you supply. We ran these two fictional files through the local analysis engine. Only the time of the first observed symptom changed.

| Sample | First missed deadline | Changes flagged for review |
| --- | --- | --- |
| [W07 only](workshop-first.json) | 10:12 | B and A |
| [W06 found](workshop-earlier.json) | 09:52 | A |

These files are free to inspect. The tool does not submit forms, read inboxes or prove which change caused a failure. To repeat the comparison with a subscription, download the two JSON samples. In ChangeTrace, select **Advanced JSON / import** and use **Choose an evidence file** to load and run each sample separately.

[Compare DevWorkroom plans](https://devworkroom.com/#pricing) if you regularly sort through changes after a release.
