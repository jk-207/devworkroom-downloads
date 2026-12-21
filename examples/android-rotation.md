# An Android rotation test that catches a half-restored form

The draft survives rotation. The selected delivery option disappears. A test that checks only the text field would pass.

Use this **fictional example** to test a build you control on an Android emulator or test device. No account or purchase is required for the exercise.

## Pick three things that should agree

Suppose a draft order has a note, a delivery choice and a summary. The note and choice are inputs. The summary should reflect the current choice. Adapt the names to a screen in your app where the draft should be retained.

| Item | Starting value | Why check it? |
| --- | --- | --- |
| Note | `Leave at blue door 41` | Distinguishes this draft from an empty or older draft. |
| Delivery | `Pickup` when the default is `Courier` | A default selection can conceal a reset. |
| Summary | `Pickup · no delivery fee` | Reveals a mismatch even when both input widgets look right. |

## Make the failure easy to isolate

1. Start a fresh draft in portrait. Enter the note, select **Pickup**, then dismiss the keyboard. Record all three values. Do not place an order.
2. **Control run** — Stay in portrait. Wait for any background calculation to settle. Check whether the selection changes by itself. A reset here means rotation is unnecessary to reproduce the problem.
3. **Rotation run** — Start another clean draft with the same inputs. Rotate to landscape. Before touching a field, record all three values. Check again after any loading indicator clears.
4. Rotate back to portrait. Change **Pickup** to **Courier**, then back to **Pickup**. Confirm that the summary follows each selection. A stale summary may only become visible after the next edit.
5. Repeat on the next build using the same emulator profile, API level and test data. If the screen cannot rotate, record the case as untested.

## Interpret the result before changing code

- **Note retained, selection reset, summary still shows Pickup.** Identify which value drives the selector and which drives the summary. A screenshot showing both values is more useful than “rotation broke the form”.
- **All three values reset.** Check whether a new draft was created. If you can inspect the test build, compare the draft identifier and the Activity lifecycle across the transition.
- **Values correct until loading finishes.** Check which result was applied last. Record the timing before deciding where the fault lies.

Rotation can trigger Activity recreation. Some apps handle configuration changes themselves. Record whether recreation occurred if you can establish it. A rotation pass alone says nothing conclusive about recovery after process death.

For Compose, Android’s [state-saving guide](https://developer.android.com/develop/ui/compose/state-saving) explains when to save small UI values and how to use `StateRestorationTester`. The [configuration change guide](https://developer.android.com/guide/topics/resources/runtime-changes) covers Activity recreation. Derive the summary from restored inputs where practical.

## Copy this comparison into a bug report

```text
Build / device / API level:
Activity recreated? yes / no / unknown
                   Note        Delivery       Summary
Portrait control:
Landscape first frame:
Landscape after load:
Back in portrait:
After changing delivery:
Retest build and first difference:
```

*DevWorkroom release exercises* · [Free report template](https://devworkroom.com/bug-report/) · [App Breaker for repeated checks](https://devworkroom.com/app-breaker/). Running the tools requires a subscription. Compare the three values manually when you use this exercise.
