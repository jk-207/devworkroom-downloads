# The pop-up closed. Why can’t I scroll?

A shopper closes a tea tasting notice. The shop looks ready to use, but one swipe leaves them staring at the same tea. They can’t reach the next product.

**[Watch both swipes side by side](https://raw.githubusercontent.com/jk-207/devworkroom-downloads/main/examples/fade-out/shelf.gif)** · Silent, 10 seconds, plays once. The still below shows the result without motion.

<img src="./still.png" width="430" alt="The same swipe moves the original tea shop zero pixels and the revised shop 225 pixels. Only the revised page reveals Garden mint.">

## What changed?

Our fictional shop locked scrolling while the notice was open. The first version waited for the fade to finish before unlocking the page.

When the shopper requested reduced motion, our CSS skipped the fade entirely. The notice disappeared, but the browser never sent the [transitionend event](https://developer.mozilla.org/en-US/docs/Web/API/Element/transitionend_event) the shop was waiting for.

We moved the unlock step into the close action. The fade could still play for people who wanted it. We left the reduced motion preference in place.

```js
// In this example, only the tasting notice locks the page.
closeButton.addEventListener('click', () => {
  notice.classList.add('closed')
  document.documentElement.classList.remove('locked')
})
```

Here, the closed notice stops receiving taps immediately. If another dialog is still open, keep its scroll lock in place.

## Try the same check on your test shop

1. Open a page with a pop-up. Pick a product just below the visible area.
2. Close the pop-up, swipe up once and record the first new product you can read.
3. Start again at the top with reduced motion enabled. Use the same pop-up, screen size and swipe. If the notice appears only once, reset the test session between runs.

We replayed the same touch movement in a phone-sized Chrome window on a local test page. These measurements describe the demo. A physical phone may scroll a different distance.

| Motion setting | Original shop | Revised shop |
| --- | --- | --- |
| Standard | Garden mint visible · 225 px | Garden mint visible · 225 px |
| Reduced | Garden mint out of view · 0 px | Garden mint visible · 225 px |

## Hand the result to a developer

Include the motion setting in the first step. A developer who only tests with the fade on could easily miss the problem.

Compare the free [original report](./before.json) and [retest](./after.json). We ran the swipes in Chrome and entered what we observed. Bug Capsule kept the same three steps and expected result when we changed the build and outcome.

For teams repeating checks across releases, a DevWorkroom subscription includes Bug Capsule. [View plans and register](https://devworkroom.com).
