# When two layered bars give the same readings

**[Measurement theorem](information/README.md)** · [Noise extension](information/noise.md) · [Illustrated report](information/Hidden-hot-spots.pdf). A lower bound for continuous measurements meets a stepped-heater protocol under a layer-spacing condition. The finite-test obstruction extends to arbitrary preassigned integrable heater and weight families.

**27 December 2026 · AI-assisted research drafts.** The peaks throughout these notes are temperature rises under steady uniform generation with the ends at zero. The resistance at every join has the same nonnegative value. Mean temperature refers to the average along the bar.

## Which measurements are enough?

| Question | Result |
|---|---|
| [How far apart can two peaks be?](contrast.md) | Matching the two separate currents and mean for every affine heater, end temperatures and common resistance leaves a worst-case peak ratio of order $1+(K^{-1}+r)^{-1/4}+\sqrt{N\min(Kr,1)}$ at prescribed resistance $r$, contrast $K\ge2$ and at most $N\ge16$ joins. Both bounds have absolute constants. |
| [Can a finite example more than double the peak?](binary.md) | Yes. At $K=200$, 49 identical pieces rearranged at $r=1/10$ give a ratio $8891863/4425115$. With 25 pieces a quadratic heater separates means by over 17.5% at every common resistance, while every affine heater fails. |
| [Can readings hide repeated changes of peak ranking?](matched.md) | Yes. Fix polynomial degree, point sensors and observation intervals in advance. With contrast two, a rearrangement can match all those steady tests while the hotter sample changes arbitrarily many times. |
| [What if one bar is more conductive everywhere?](ordered.md) | When material boundaries move but their count stays fixed, the mean can always be lower and the peak comparison reverse exactly $2n$ times with $2n+3$ joins. An upper bound gives linear order in general. |

The [earlier six-piece result](../README.md) has a different observation protocol involving a summed current and time-dependent heating. The examples here do not establish transient equivalence. The [two-dimensional bridge](../../bridge/bonds/optimized/README.md) illustrates a peak reversal with one physical layout change. Its sign-change count remains open.

## Reproduce the finite checks

From this directory, with Python 3 and assertions enabled, run

~~~sh
python3 -B check.py | diff - checks.txt
python3 -B exact.py | diff - exact.txt
python3 -B contrast.py | diff - contrast.txt
~~~

All three scripts use the standard library. [check.py](check.py) verifies exact signs in the two reversal constructions, [exact.py](exact.py) integrates the 13-, 25- and 49-piece examples and [contrast.py](contrast.py) checks a growing-contrast family at zero and positive resistance. The proofs cover infinite families analytically. Exact examples alone cannot certify those quantifiers.

These are model results. Small widths and small absolute differences occur. The statements do not presume manufacturing tolerances or measurement accuracy. External proof review, experimental validation and an assessment of priority remain open.

