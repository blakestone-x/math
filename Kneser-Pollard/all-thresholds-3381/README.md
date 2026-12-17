# Release guide

Read [theorem.md](theorem.md) with [proper-transform.md](proper-transform.md). They are the complete proof. The two diagnostics are optional: run `node verify.js` for the author's symmetry-reduced pair and trio census through order 15 (see [replay.txt](replay.txt)), or `node finite-check.js` for the independently written exhaustive pair check through order 11.

The claim is the numerical Kneser–Pollard inequality (2.42) at every positive integer threshold and the outlier/hole numerical refinement (2.43), with the stabilizer of the top popular sumset, plus the structural result in Theorem 1. It is not a proof of the proposed equality between top and reduced-level stabilizers: the explicit six-element counterexample prevents that equality. The target is [Grynkiewicz–Wang, Conjecture 2.2](https://arxiv.org/html/2601.17922v1#S2), not a new claim about Pollard's classical prime-order theorem. A December 17, 2026 literature check did not identify a prior proof of the same scope; no priority is asserted.

This research was AI-assisted. The proof is analytic, with independent internal mathematical review; the finite enumerations do not establish the all-groups theorem. No external peer review or formal verification is claimed.
