# Can an iPhone user fix the error at the largest text size?

A sign-up screen can look fine at the largest Dynamic Type setting. Then an error adds three lines of text, the keyboard stays open and the button disappears.

This is a **manual exercise** for a test build you control. It uses a fictional invitation form. Substitute a comparable form in your app. The point is to test whether someone can recover from a mistake.

## Set up a fair comparison

Use one compact iPhone or iOS Simulator in portrait. Keep the build, language, display zoom, orientation and software keyboard the same. Record the device model and iOS version. If the simulator uses your Mac keyboard, make sure the onscreen keyboard is visible before comparing results.

1. Begin with the default text size. Open a fresh form.
2. Type `riley@` into the email field. Trigger validation using the app’s normal interaction. If the app validates on losing focus, return to the field.
3. Read the error. Can you identify which field to change? Can you reach the field and its correction instructions with the keyboard up, scrolling if needed?
4. Correct the address to `riley@example.com`. Check that the error clears and that you can reach **Continue**. Stop before sending an invitation. If your app rejects example domains, use a fictional address accepted by your test build.
5. In **Settings → Accessibility → Display & Text Size → Larger Text**, enable **Larger Accessibility Sizes** and move the slider to the largest size. Open a fresh form and repeat steps 2–4 at the larger size. Restore your original settings afterwards.

## The comparison that narrows the defect

| What you see | What to try next |
| --- | --- |
| Only the error is cut short | Try a longer validation message at the same size. Check line limits and the height available to the error label. |
| You can only reach the correction after hiding the keyboard | Check whether the keyboard has an obvious dismissal path. Compare the scrollable area with and without the keyboard. |
| The button moves below the fold but you can scroll to it | Finish the correction. A longer layout can still support the whole task. |
| The error text never grows | Compare it with adjacent body text. Check whether the style responds to Dynamic Type before closing the issue. |

**Keep the successful case.** A screenshot at the default size helps the developer see what changed. Capture the same step at the largest size with the same keyboard state. Use only fictional inputs.

## Copy into an issue

```text
Title: [Which correction becomes difficult] at [text size]
Build / iOS / device / language:
Field and validation trigger:
Default size, keyboard visible:
Largest size, keyboard visible:
Largest size, keyboard dismissed:
Can I read the whole error, fix the value and reach Continue?
First step that failed:
Retest build and result:
```

Apple documents [iPhone text settings](https://support.apple.com/guide/iphone/make-text-easier-to-read-iph3c076905a/ios) and [scaling fonts with Dynamic Type](https://developer.apple.com/documentation/uikit/scaling-fonts-automatically).

*DevWorkroom release exercises* · [Free report template](https://devworkroom.com/bug-report/) · [See how the subscription tools support repeated testing](https://devworkroom.com/app-breaker/). The manual exercise is free. A person still needs to judge readability and ease of correction.
