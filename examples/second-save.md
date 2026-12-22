# Both say Saved. Which one gets announced?

*DevWorkroom · 23 December 2026*

A class starts with eight learners. Someone arrives late. The tutor changes the count to nine. Two screens show **Updated. 9 present.** Can the tutor tell that the correction worked without searching the page or pressing Save again?

![Registers A and B both show the change from eight to nine. Would the same message be announced?](registers.svg)

## Try it in two minutes

[Open the offline exercise](second-save.html), choose **Download raw file** on GitHub and open the saved HTML in a browser. It works offline with JavaScript. It uses fictional counts and sends nothing. You can also follow the steps below on a test copy of your own form.

1. Start your usual screen reader before opening the exercise. Record its name and version along with the device, browser and build. Without a screen reader, mark speech **untested**.
2. In Register A, use the keyboard to activate **Save 8 present**. Pause and listen before moving. Note the visible text, what you heard and which control still has focus.
3. Activate **Correct to 9**. Repeat the observation. Some interfaces use different code for an edit.
4. Repeat both actions in Register B with the same settings. Compare the two records. Reload the exercise to start again.

## Keep these observations separate

| Action | Visible result in the exercise | Words announced | Focus after activation |
| --- | --- | --- | --- |
| A · Save | Saved. 8 present. | Untested | Check |
| A · Correct | Updated. 9 present. | Untested | Check |
| B · Save | Saved. 8 present. | Untested | Check |
| B · Correct | Updated. 9 present. | Untested | Check |

Write **none heard** only after you listened. A screen recording without the screen reader audio cannot settle this question. On a real test system, reopen the record separately to verify the stored count. This example only changes text.

## Why the screens look identical

Register A updates an ordinary paragraph. Register B puts the message into a status region that exists before the first action. Both display the same words. Here is the entire region in B before a button is pressed.

```html
<p role="status" aria-atomic="true"></p>
```

The status role lets assistive technology present a change without taking focus from the button. Keeping the whole sentence together gives the number context. Actual speech varies. Test the combination people use, including a correction as well as the first save. Read [W3C’s explanation of the status role](https://www.w3.org/WAI/WCAG22/Techniques/aria/ARIA22) for the pattern and its test procedure.

## A ticket the next tester can use

Copy this into your tracker. Use a dummy class and leave out names, identifiers and private logs.

```text
Build, device, browser and screen reader versions
First save — visible / announced / focused control
Correction — visible / announced / focused control
Count after reopening the record, if available
What should have happened
What changed on the next build with the same setup
```

Give a teammate the steps and have them repeat the correction. Compare their notes before closing the ticket.

A free DevWorkroom teaching example. Created with AI assistance for the scenario, code and comparison checks. The exercise does not simulate screen reader speech or certify accessibility.
