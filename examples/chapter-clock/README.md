# The verdict moved. The chapter link didn’t.

Your editor adds four seconds at 00:04. A listener taps **Verdict** at 00:10 and hears the interview. Which chapter times should you change?

<img src="ten-seconds.png" width="400" alt="At ten seconds, Cut A plays the three taps for Verdict. Cut B plays the two taps for Interview. Four seconds were added after the opening.">

[Watch and hear both cuts in 19 seconds](https://raw.githubusercontent.com/jk-207/devworkroom-downloads/main/examples/chapter-clock/listen.mp4) · [Download the free practice files](https://raw.githubusercontent.com/jk-207/devworkroom-downloads/main/examples/chapter-clock/chapter-check.zip)

## Try it in your editor

The ZIP contains two short WAVs, two label tracks, a blank handoff sheet and instructions. We made the taps for this exercise. The quiet gaps are intentional. No sign-in or client audio needed.

1. Open **A-original.wav**. In Audacity, choose **File → Import → Labels** and select **A-labels.txt**. The opening has one tap, the interview two and the verdict three.
2. Open **B-revised.wav** in a new project. Import **A-labels.txt** again. Play from just before 00:10. Which cue changed?
3. Import **B-labels.txt** on a separate track. Compare the first cue and the two that follow it.

<details>
<summary><strong>Check the three times without downloading anything</strong></summary>

| Chapter | Cut A | Cut B |
| --- | ---: | ---: |
| Opening | 00:01 | 00:01 |
| Interview | 00:06 | 00:10 |
| Verdict | 00:10 | 00:14 |

**Keep 00:01. Move only the two later times.** The extra four seconds are part of Cut B. Adding four seconds to every timestamp would break the opening.

If the approved file still matches the list but a player sounds different, compare the delivered version with the master first. An insert added at playback can shift timing for one listener. A blanket change could make other listeners’ links worse.

</details>

## Take it to the next edit

Copy the [blank handoff sheet](episode-handoff.txt). Write down the file revision and one cue before the edit. Check two after it. Record the file time and what the player actually played separately. Confirm all chapter links before release.

**Checking batches of episodes?** DevWorkroom’s paid Data Integrity Sentinel can flag exceptions across a prepared list. We calculated each listed time minus the corresponding cue time in the approved file, in seconds. We then set a rule that requires zero difference in this example.

| File check | Result |
| --- | --- |
| [Old list against Cut B](before.json) | Rows 2 and 3 flagged. Both links are four seconds early. |
| [Updated list against Cut B](retest.json) | No rows flagged by these rules. |

Those JSON examples show the inputs for the subscriber tool. The sheet and practice files are free. The tool checks the supplied numbers. You listen to the edit and correct the timestamps.

[Compare DevWorkroom subscription plans for repeat checks](https://devworkroom.com/?utm_source=resource&utm_medium=podcast&utm_campaign=chapter_clock#pricing)
