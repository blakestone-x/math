# Independent audit: weighted Double Slab threshold

**Date:** 2026-12-17 UTC  
**Reviewed:** v2, SHA-256 `be742e5ce0a9f767d11a90934995ec77cebf77e9bb7277f9e9225414328a1c59`  
**Verdict:** PASS, internal mathematical review; not external peer review or formal verification.

I checked [3409](https://github.com/blakestone-x/math/blob/a164ad28b801cb4a02a254321af95ccfebba8655/Square-Partitions/cubic-double-slab-coexistence-3409/theorem.md) at its pinned commit against the previously reviewed text and checked the scalar input [Theorem 1.1](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/build/paper.tex).

* For \(1/\pi<d<1/2\), \(P_E=2\) forces a coordinate slab. Its open complement contains the full \(A,B\) interface up to negligible sets, by the two-phase structure of reduced interfaces. Reflection in each boundary plane matches the one-sided trace with itself, not with the trace from the opposite boundary. Thus the doubled set has exactly twice the relative perimeter even for nonconstant face traces.
* The doubled height \(2H>1\) is uniquely longest. Volume and this length are equal, so the pullback perimeter integrand is \(\sqrt{(2H)^2|\nu_x|^2+|\nu_t|^2}\). Equality in the scalar lower bound forces zero horizontal derivative even at the two scalar tie fractions. The resulting single interval on the vertical circle has length \(2a\); invariance fixes its midpoint at \(0\) or \(H\) modulo \(2H\), since the interval and its complement both have positive measure. Its restriction is an end interval of length \(a\).
* On a compact set of the stated fractions a vanishing-gap sequence has a limiting slab by lower semicontinuity and the scalar lower bound. The explicit basin in 3409 applies to the converging partitions without requiring identical volumes, yielding a contradiction. This gives the needed uniform positive denominator in the threshold quotient.
* Every subthreshold minimizer satisfies \(P<3\), so it stays outside the uniform mismatch basin. At the threshold the positive chamber coefficients and convergence of the weighted objective imply convergence of each individual perimeter on any extracted minimizing subsequence. This gives a non-slab threshold minimizer and attainment of the maximum \(D_*\) of \(P_E-2\).
* For \(q<q_*\) a maximizing threshold trial gives \(F(q)\le3+(q-q_*)D_*\). The denominator \(q-q_*<0\) reverses the comparison. For the converse, the excess of a subthreshold minimizer evaluated at \(q_*\) is nonnegative, hence contributes a nonpositive term to the same quotient. The remaining term has upper limit at most \(D_*\) by compactness and perimeter convergence. The left slope is therefore \(D_*>0\), and the right slope is zero.

This is a tension transition under the stated strict isotropic premise; it does not identify the isotropic onset or its volume derivative.
