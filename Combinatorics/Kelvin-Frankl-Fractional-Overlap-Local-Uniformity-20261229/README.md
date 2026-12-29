# Fractional overlap and local uniformity in finitely generated union-closed families

**Status:** complete scoped sufficient abundance criterion and local-law theorem, independently internally audited. General Frankl conjecture remains open.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Independent verification and primary sources](VERIFICATION.md)

For a finite generating hypergraph, distinct unions correspond bijectively to canonical selections conditioned on no omitted generator being entirely covered. Using the lopsided method of Davis and classical Finner fractional product-space Hölder bounds, the paper gives a local sufficient certificate with arbitrary point degrees and fractional overlap weights, explicit point absence bounds, and a total-variation estimate for any joint generator-bit query.

A uniform criterion is explicit: maximum point degree d≥2, intersection bound r≥1, generator sizes between k and K, a=1−2^(−(d−1)), L=1+(d−1)(r−1), D=(d−1)K, b=a^max(ceil(k/L),k/r). If Db≤3/8, all points of degree t≥2 have frequency ≥1−(2/3)^t (at least 5/9), and s-bit query TV ≤s(D+1)b. The disjoint case also satisfies Frankl. This includes nonuniform and nonlinear bounded-overlap systems. The asymmetric estimate removes the maximum-size restriction for **average** local uniformity over randomly chosen generator indices; an exact glued complete-bipartite windmill demonstrates why uniform convergence over every individual generator cannot follow merely from the minimum size, even in degree-two linear systems.

This is an extension of [Davis's degree-three linear result](https://itsdavis.com/solved-conjectures/results/frankl-generator-families/high-girth/), not a new local-lemma or Finner inequality and not a claim about all union-closed extensions of a generating family. It does not assert universal all-point abundance without its stated conditions. Compile twice with standard pdflatex/AMS packages.

**Sharp exponential-rate companion:** [Optimal exponent for average local uniformity](SHARP-EXPONENTIAL-RATE.md). For fixed maximum point degree d and overlap r, with only a minimum generator size k, the worst average single-generator total-variation bias has exact exponential rate γ=−ln(1−2^(−(d−1)))/r. The upper and lower match in exponent, not in polynomial prefactor or uniform per-generator scope.
