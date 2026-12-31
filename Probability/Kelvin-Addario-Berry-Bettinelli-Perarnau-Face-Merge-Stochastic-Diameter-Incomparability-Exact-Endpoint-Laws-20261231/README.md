# Face merging need not increase random planar-map diameter

Primary source: Addario-Berry–Bettinelli–Perarnau, [Diameters of random plane maps, arXiv:2612.48978v1](https://arxiv.org/html/2612.48978v1), §6.1 stochastic monotonicity question.

**Negative answer, even without digons.** For a uniform rooted bipartite plane map with digon-free prescribed face profile d, n edges, f faces and v=n−f+2 vertices, the exact probability of largest possible diameter v−1 is

P(diam=v−1) = f! v! / [2(n−1)! ∏ binom(2c−1,c)^{d_c}].

The graph must be a path after collapsing parallel edges; planar rotations force single and double bundles. Counting ordered face lists gives the exact numerator. The classical Tutte–Schaeffer denominator is credited.

Merging half-degrees a,b to a+b−1 multiplies this largest-diameter probability by (n−1)B(a)B(b)/(f B(a+b−1)). The profile d₂=39,d₁₉=d₂₀=1 (117 edges) merged to d'₂=39,d'₃₈=1 has unchanged 78 vertices, but its probability of diameter 77 decreases by ratio 225026972171777160/225033800443083067 < 1. Infinite families give ratios tending to zero.

This refutes the full stochastic-order question, not the ordering of typical diameters. It is distinct from the earlier primal–dual product counterexamples and does not address the separate dual upper-bound conjecture.

See paper.tex and VERIFICATION.md. The exact enumeration is corroborative, not required for the analytic theorem.

The exact endpoint-reversal pair classification is also proved: for some profile a merge of half-degrees a≤b decreases the maximal-diameter mass iff B(a)B(b)/B(a+b−1)<1/2. The threshold b is 125,22,14,12,10 for a=5,6,7,8,9 respectively, no such b for a≤4, and all b≥a for a≥10. This is an endpoint criterion only. The source's own digon-removal coupling allows the same law on effective no-digon profiles.

**Both directions fail for these counterexamples.** The exact bottom endpoint is P(diam=2) = v/∏B(c)^{d_c} plus an all-quadrangles correction E_f/|M_d|, where E_f=0,1,2 for f=1,2,≥3 respectively, and zero for non-all-quadrangle profiles. Every allowed cover strictly decreases the diameter-two CDF, so our top-tail reversals make the two distributions strictly stochastically incomparable. The star-map count uses a plane-tree permutation correspondence and classical noncrossing-partition enumeration; the extra term counts simple K_{2,f} maps.

