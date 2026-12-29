# 52 pages. Two labels at half size.

![At the same zoom, page 50 shows an 80 mm citrus label and page 51 shows a 40 mm label. Both sheets are 100 mm wide.](compare.png)

[Get the 29-second walkthrough (MP4, 0.7 MB)](print-check.mp4?raw=1)

[Open the test batch (PDF)](citrus-test.pdf) · [Open the replacement (PDF)](citrus-replacement.pdf)

**Check the artwork before you approve a print run.** Both files have 52 square pages. A page count and a spot check of the first sheet would miss the problem.

## Try it without printing

1. Open the test PDF at page 50. Keep the zoom fixed as you move to pages 51 and 52.
2. Compare the white margins. The page stays 100 mm wide. The artwork drops from 80 mm to 40 mm on the last two pages.
3. Open the replacement at the same zoom. The artwork is back to 80 mm across on all 52 pages.

These fictional proofs include a deliberate size change. We measured the artwork in the exported files and checked the rendered pages on screen. No printer or third-party application was tested.

## Check every row in a batch

[First measurements (CSV)](test-widths.csv) · [Replacement measurements (CSV)](replacement-widths.csv)

For this job, accept widths from **79 to 81 mm**. Each data row corresponds to one page. In a spreadsheet, filter the width_mm column for blank or out-of-range values. Use your own approved tolerance on a real job.

| Export | Missing widths | Outside the range |
| --- | --- | --- |
| Test batch | None | Pages 51 and 52 |
| Replacement | None | None |

If you review exports after every change, a DevWorkroom subscription includes **Data Integrity Sentinel**. Choose the CSV, select **width_mm**, then run **Every row has a value** and **Numbers stay within a range** as separate checks. Enter 79 and 81 for the second check.

We ran those checks on both sample files. The first range check flagged rows 51 and 52. The replacement had no flagged rows. The tool checks the measurements you supply. Your team still measures the artwork and approves the proof.

[Compare DevWorkroom plans](https://devworkroom.com/?utm_source=github&utm_medium=sample&utm_campaign=label_51#pricing)
