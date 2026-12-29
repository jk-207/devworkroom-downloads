# Is it 8 or 9 in Vancouver?

![Vancouver on 4 November 2026 at 16:00 UTC. Chrome showed 09:00 and our Node.js build showed 08:00. A week earlier, both showed 09:00.](one-hour.png)

An assistant schedules a weekly call for **9 am in Vancouver**. The booking page and the reminder both use 16:00 UTC. On 28 October they agree. A week later their Vancouver times differ by an hour.

The meeting is fictional. We measured the two times with the same JavaScript on one Mac. Which time should the assistant put in the reminder?

<details>
<summary><strong>Show the answer and the Seattle check</strong></summary>

**9 am in Vancouver.** On 4 November 2026, Seattle sees the same call at **8 am**. Both cities use the term “Pacific time”, but they followed different clock rules that week.

| At 16:00 UTC | Vancouver | Seattle |
| --- | ---: | ---: |
| Wed 28 Oct 2026 | 09:00 | 09:00 |
| Wed 4 Nov 2026 | 09:00 | 08:00 |

If you manage a repeating invite, first ask whose local time should stay fixed. Open a test occurrence on each side of the clock change. Compare the booking page, the invite and the reminder in the same city. A correct Seattle time can still be an incorrect Vancouver time.

</details>

## Reproduce the difference

We formatted two fixed dates in two named time zones. Each cell below shows the local time for 16:00 UTC. We used the Los Angeles time zone for Seattle.

| Date and city | Chrome | Node.js | Python |
| --- | ---: | ---: | ---: |
| 28 Oct · Vancouver | 09:00 | 09:00 | 09:00 |
| 28 Oct · Seattle | 09:00 | 09:00 | 09:00 |
| 4 Nov · Vancouver | 09:00 | **08:00** | 09:00 |
| 4 Nov · Seattle | 08:00 | 08:00 | 08:00 |

Our test used Chrome 159.0.8154.113 and Node.js 26.5.1 on macOS. We checked the results separately with Python’s `zoneinfo`. Your results can differ with another set of time zone rules.

<details>
<summary><strong>Run the four checks with JavaScript</strong></summary>

The same function works in a local browser test page and a Node.js script. It formats dates in memory. It makes no network requests and sends no invites.

```js
function meetingTimes() {
  const zones = ["America/Vancouver", "America/Los_Angeles"]
  const dates = ["2026-10-28", "2026-11-04"]
  return dates.flatMap(day => {
    const utc = day + "T16:00:00Z"
    return zones.map(timeZone => {
      const clock = new Intl.DateTimeFormat("en-GB", {
        timeZone,
        hour: "2-digit",
        minute: "2-digit",
        hourCycle: "h23"
      })
      return { utc, timeZone, local: clock.format(new Date(utc)) }
    })
  })
}
console.table(meetingTimes())
```

In Node.js, record `process.version`, `process.versions.icu` and `process.versions.tz` with the output. Ours reported `v26.5.1`, `78.3` and `2026a`. In Chrome, we repeated the check with the browser’s default zone set to Sydney and then UTC. The four readings stayed the same.

</details>

## Why the week matters

[British Columbia kept Vancouver at UTC−7](https://news.gov.bc.ca/releases/2026AG0013-000209) while [US daylight saving time ended on 1 November 2026](https://www.nist.gov/pml/time-and-frequency-division/popular-links/daylight-saving-time-dst). The [IANA time zone database](https://data.iana.org/time-zones/tzdb/NEWS) recorded the Vancouver change in release **2026b**. Our Node build reported **2026a**. That difference is consistent with the one-hour discrepancy.

If your team updates its time zone data, repeat all four checks before changing a customer’s invite. Adding an hour to every reading would break the dates that were already correct.

## Hand off the next check

Keep the UTC input, city, software version and actual result together. [These sample observations](observations.json) contain the three steps and four comparisons. The clock readings came from the tests above. We used DevWorkroom’s Bug Capsule to package them into a report. Review every field before sharing a report.

If you repeat these checks across releases, a subscription includes Bug Capsule for preparing consistent reports. [Compare DevWorkroom plans](https://devworkroom.com/?utm_source=resource&utm_medium=github&utm_campaign=two_pacific#pricing).
