# Critical Cauchy trees: exact joint height-width scales and all product limits

**Theorems.** The joint inverse problem for local critical Cauchy offspring laws has a precise answer: if the width is prescribed as `n/V(log n)`, with V tending to infinity additively slowly varying, it can be attained in probability if and only if V is asymptotically equivalent to a nondecreasing function; jointly the height scale must be the integral of V on the logarithmic axis. Every compatible pair is constructed with all offspring probabilities positive.

The normalized product height × width / (n log n) is asymptotically deterministic for every such law. Its possible sets of subsequential probability limits are **exactly all nonempty closed intervals [a,b] within [0,1]**, including every singleton, all extremes and oscillatory intervals. No arbitrary critical-law constant claim is made.

**Prior work.** [Addario-Berry, Donderwinkel and Kortchemski (2025)](https://arxiv.org/abs/2311.06163), Theorem 1.3, Corollary 1.4 and Section 6 Question 4, provide the original local-Cauchy height/width asymptotics and `O_P(n log n)` product bound. [Donderwinkel and Khanfir](https://arxiv.org/abs/2501.00458) prove the general product order bound, which is credited. Our earlier 0418 packet gave a negative example for the proposed arbitrary local-Cauchy height scale; our 0441 paper characterized exact attainable height scales via convexity. The present result settles the joint inverse scales and sharp classification of product limit sets within that class.

[Proof (PDF)](proof.pdf) | [LaTeX](proof.tex) | [Independent internal audit](audit.md).

**Status.** Complete analytic theorem in the stated scope, independent internal cold audit passed December 23, 2026. Targeted primary literature search found no matching all-interval or joint inverse result. External mathematical review and priority remain outstanding.

Compile `pdflatex -interaction=nonstopmode -halt-on-error proof.tex` twice. No computation needed for the proof.
