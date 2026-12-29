# B12 sold. Who chose B14?

A customer needs the aisle. They pick **B12, aisle, $48**. Someone else takes it first. Their basket now says **B14, centre, $48**. The total is right. Did the customer agree to change seats?

This free, two-minute rehearsal is for box office and web teams. The venue and seats are fictional. It needs no account, booking or payment.

**[Open the one-page rehearsal](aisle-seat-rehearsal.pdf)** or [download the interactive version](https://github.com/jk-207/devworkroom-downloads/raw/refs/heads/main/examples/box-office/seat-swap.html). Open the saved HTML in a browser. The exercise runs locally. For a text-only session, use the steps below.

## Take turns as the buyer and the box office

1. Ask the buyer to choose the aisle seat with the keyboard. In the exercise, use **Tab** to reach **Choose B12**, then press **Enter**.
2. The box office makes B12 unavailable. In the exercise, **Tab** to **Check availability** and press **Enter** to simulate this.
3. Stop before choosing another seat. Can the buyer tell what changed, where focus is and which choices remain? Read the basket aloud. If using a screen reader, record its announcement separately.

## Compare two possible outcomes

| What changed | First build | Corrected build |
| --- | --- | --- |
| B12 sold | The basket switches to B14 without asking. | The basket stays empty. The buyer can decline B14 or select it. |
| The buyer does nothing | The basket contains B14 at $48. | The basket is empty at $0. |
| The buyer needs the aisle | They have to spot the swap. | They can turn down the centre seat. |

The useful check is whether **the seat in the basket matches the last choice the buyer actually made**. A price check would miss this failure.

When testing your own booking system, use an authorised test event with fictional data. Repeat with the original seat still available, too. Stop before payment. This exercise covers one interaction. It cannot establish that an entire booking system is accessible.

## Keep the steps for the next update

Record the build, steps, expected behaviour, actual seat, exact message and focus location. Exclude names and booking details. Repeat on the next build and compare the two results.

We ran these checks ourselves. DevWorkroom’s paid Bug Capsule packaged the report and let us import it for the retest without retyping the steps. You still perform the checks and review any report for private details before sharing.

[Compare DevWorkroom plans for repeat reporting](https://devworkroom.com/?utm_source=workshop&utm_medium=organic&utm_campaign=seat_swap#pricing)
