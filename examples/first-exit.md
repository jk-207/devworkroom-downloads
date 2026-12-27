# 100% done. Where’s my certificate?

![Studio lighting at 09:02. The course player shows 100% but the certificate is locked.](course-ticket.svg)

**What would you check before asking someone to repeat a lesson?** Pick a reply below to see what happens.

In this fictional course, finishing the last activity and choosing **Exit course** should unlock a certificate within two minutes. The learner exited at 09:00. The only screenshot shows the player just before exit.

<details>
<summary><b>A · “Could you reopen the lesson and exit again?”</b></summary>

The certificate appears. The learner can get on with their day.

Support can now see only the latest result. Did the first attempt arrive late, or did the second exit make the difference? We can't tell from that screen. A successful retry still leaves a question for the next release.

</details>

<details>
<summary><b>B · “I’ll check what the training record saved first.”</b></summary>

At 09:02 the record still says **In progress**. Note the time, the screen and the version before retrying. The screenshot shows how far the learner got. The record tells you what the system saved.

You can now help the learner and give the course team a test they can repeat without involving that person.

</details>

## Try the first exit on two releases

Use fresh test enrolments. Keep the course, starting point and exit method the same. In this example the two-minute deadline comes from the fictional course rules. Use your own course’s completion criteria and timing.

| Check | Version 4.1 | Version 4.2 |
| --- | --- | --- |
| Player before exit | 100% | 100% |
| Exit course | Once | Once |
| Record two minutes later | In progress | Complete |
| Certificate | Locked | Available |

**Copy this into a support ticket**

> Studio lighting 4.1. Finished the last activity at 100% and selected Exit course once at 09:00. At 09:02 the record still showed In progress and the certificate was locked. Expected Complete and a certificate by 09:02. Checked before reopening.

If the record already says **Complete**, check the certificate rules separately. A locked certificate alone doesn't tell you which step went wrong.

## Keep the test for the next release

For an occasional report, use the text above. For repeat checks, DevWorkroom subscribers can reuse [the four steps in this Bug Capsule example](first-exit.json). Copy the file contents into **Advanced JSON / import** in Bug Capsule. Change the version and actual result for the next test and keep the original report.

You run the test yourself. Bug Capsule organises the evidence you enter. Review it before sharing and leave out learner details.

[See DevWorkroom plans for repeat testing](https://devworkroom.com/?utm_source=resource&utm_medium=exercise&utm_campaign=course_exit#pricing)
