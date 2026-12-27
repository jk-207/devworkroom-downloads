# Website handover template for saved links

**Both pottery classes start at 11. Which day did the old link open?** A customer can land on the correct section and still book the wrong class if the page header covers the date.

![In the original layout only 11 am is visible. In the update the same link also shows Sunday 13 June above the time.](jump-link-comparison.svg)

Use this sheet when a redesign changes the navigation, a notice bar or a section heading. The project lead sets the acceptance rule, the tester records what a visitor sees and the client signs off on the result. The complete exercise is free to use without an account.

## Try the two-minute exercise

1. Open the [offline practice file](jump-link-lab.html). In GitHub, choose **Download raw file**, then open the saved HTML in a current browser. It uses only HTML and CSS. You can also use the worked example below without downloading anything.
2. Leave **Original** and **On** selected. Choose **Use the saved link**. Without scrolling the class list, read the first line below the notice.
3. Choose **Back to top**, turn the notice **Off**, then try the same link. What changed?
4. Repeat both settings with **Updated**. Keep the link, browser and screen width the same.

## Copy this into your handover

~~~text
Page and release  ____________________________________________
Old link source   ____________________________________________
Public path and section  _____________________________________
What must the visitor see together?  _________________________
Browser, screen width and zoom  ______________________________
Tester and date  _____________________________________________

                         First readable line       Pass / Hold
Original, notice off     _____________________     ___________
Original, notice on      _____________________     ___________
Updated, notice off      _____________________     ___________
Updated, notice on       _____________________     ___________

Missing or incorrect destination  ____________________________
Change needed and owner  _____________________________________
Retest evidence and date  ____________________________________
Other browsers or widths still to check  _____________________
Decision, scope and approver  _________________________________
~~~

Start with a public link somebody already has, such as a bookmark or a link on a printed timetable. Remove private details before sharing evidence. If the link goes to the wrong section, hold it for a separate fix. A visible heading for the wrong class still fails.

## Worked example

The fictional studio expects **Sunday 13 June** and **11 am** together on arrival. Its saved link points to `#workshop-b`. The same test in Chrome at 375 and 1,200 pixels wide gave these results.

| Build | Notice | First readable line below the header | Decision |
| --- | --- | --- | --- |
| Original | Off | Sunday 13 June | Pass |
| Original | On | 11:00 am | Hold |
| Updated | Off | Sunday 13 June | Pass |
| Updated | On | Sunday 13 June | Pass |

**Handover note.** The original reserved 68 pixels for a 56-pixel header. Adding the notice made the header 108 pixels tall. The heading began 40 pixels behind it. The updated layout reserves space for the current header plus 12 pixels. Both updated cases passed at the two widths tested. Check other supported browsers, zoom levels and longer notices before wider sign-off.

## Repeating this across a site

The [eight example rows](jump-link-rows.csv) include an optional measurement. Subtract the bottom edge of the sticky header from the top edge of the target heading, using the same screen coordinates. A negative gap means overlap in this layout. Review the wording and position yourself as well.

For a handful of links, mark the rows by hand. For recurring exports, DevWorkroom’s Data Integrity Sentinel can flag gaps below zero in a CSV. On this sheet a minimum of 0 on `gap_px` flagged data rows 2 and 6. Run the required-value check separately to catch blanks. The tester supplies the measurements and judges whether the destination makes sense.

[Compare DevWorkroom plans](https://devworkroom.com/?utm_source=resource&utm_medium=template&utm_campaign=jump_link#pricing) if you want to run the file checks on each release. The tool requires a subscription.
