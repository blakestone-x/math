# Fathom proof batch 35: A202062 in the exact upstream formulation

The [adapter](../201-avoiding-ascent-sequences/lts-adapter/README.md) proves the exact theorem type for [Left to Solve arxiv-2109.09928](https://lefttosolve.com/p/arxiv-2109.09928): the all-length recurrence and five initial values for the actual number of 201-avoiding ascent sequences. It proves equality between the site’s bounded-function count and the standalone prover’s list count, then transports the recurrence.

The standalone proof and exact adapter passed on Lean 4.24.0 and 4.33.1 with version-matched Mathlib for the adapter. The 4.33.1 compatibility patch is applied to a scratch copy of the standalone proof sources. The only change to the pinned upstream statement in the replay is narrowing its Mathlib import; the definitions and theorem type stay intact. Lean reports the standard three axioms only. This is a local machine check, not a site submission, intake result, or proof of asymptotics.

This dedicated branch builds on the earlier complete A202062 proof at `66eddb1c5080dfebd45f3496e32ab6b7abe04995`; it is not a continuation of the separate 30–34 review line.
