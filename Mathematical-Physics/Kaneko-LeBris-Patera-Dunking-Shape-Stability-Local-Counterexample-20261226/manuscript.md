# Certified conduction dunking: local failure of the proposed shape stability

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [probability-audit.md](probability-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 0cd2e10e0976e0abe50990be1fe522ae7504b3bf29a2b8c3587bdc64f25c16e4. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

**Status:** private mathematical candidate for independent audit, 26 Dec 2026. This is an exact counterexample to a literal source conjecture, not an experimental cooling result or claim of an accepted erratum. External priority is provisional.

## Primary source and precise question
K. Kaneko et al., *Certified Lumped Approximations for the Conduction Dunking Problem*, arXiv:2412.16357v1, https://arxiv.org/abs/2412.16357 and https://arxiv.org/pdf/2412.16357. Section 7.1, PDF p.33 (zero-index page32), Eq. (65), defines for planar domains the distance
D(Ω1,Ω2) = [C1 d_H(Ω1,Ω2)+C2 |P1−P2|]/max(diamΩ1,diamΩ2),
where C1,C2>0 and C1+C2=1, and proposes a Lipschitz bound for the difference in the homogeneous shape-dependent coefficient φ. The paper explicitly calls the statement a conjecture without proof. Section 7 restricts properties to uniform σ=κ=1, not convex domains only. Its examples include nonconvex domains, notably the rectangular small-angle triangular extension, and small-angle/big-domain configurations. The preceding related arXiv:2406.12047 §5 contains numerical shape investigations, not a general positive theorem.

Equations (19)–(22), PDF pp.12–13, define for any bounded connected Lipschitz Ω, A=|Ω|, P=|∂Ω|, γ=P/A,
−Δξ=A^(−1/2)γ in Ω; ∂νξ=−A^(−1/2) on ∂Ω; ∫Ωξ=0;
φ(Ω)=∫Ω|∇ξ|².
The source establishes positivity and scale invariance. The coefficient enters the asymptotic lumping error φ B/(γe), so large φ can invalidate a geometry-blind small-Biot criterion. The counterexample below concerns this exact coefficient and hence the proposed shape metric, not a claim that the finite-Biot transient itself diverges.

The printed Table 1 of the source already gives thin right triangles W→0 with φ∼2/(3W²); therefore global universal Lipschitz continuity cannot follow even within convex domains, since the proposed distance between arbitrary shapes is bounded after scaling/translation. That elementary global obstruction is already implicit in their own results. The stronger counterexample here is local at a fixed nondegenerate square, with area and perimeter converging and simply connected domains, no degenerating external aspect ratio. It refutes even continuity at that fixed reference.

## Exact local counterexample

Let Q=(0,1)². Choose 0<ε≤1/20 and 0<w≤ε; put h=1/2. Take Ω_{ε,w} to be the interior of the union of the three closed rectangles
[0,1]²,
[1,1+ε]×[h−w/2,h+w/2],
[1+ε,1+2ε]×[h−ε/2,h+ε/2].
This is the square, a narrow neck, and a small square chamber. When w=ε the neck and chamber align; we need only w<ε. It is a bounded connected simply connected Lipschitz polygon, with the neck openings shared by the adjacent rectangles. Its area and perimeter are exactly
A=1+εw+ε²,
P=4+6ε−2w.
In particular A→1 and P→4 uniformly as ε→0. The distance of every point of Ω_{ε,w} to the closed unit square is at most 2ε, and every square point lies in its closure. The Hausdorff distance of the closures is exactly 2ε. In the printed normalized distance,
D(Ω_{ε,w},Q)≤(2C1+6C2) ε/√2≤6ε/√2.
The denominator is at least diam Q=√2. Thus these converge to Q even without optimizing translations/rotations/scalings. Both inradius and diameter stay uniformly bounded away from zero and infinity. If exact equal area is desired, scale Ω by A^(−1/2), which changes the Hausdorff and perimeter estimates only by O(ε²), preserves φ by source property P1.

For every v∈H¹(Ω), weak formulation and Cauchy–Schwarz give
∫Ω ∇ξ·∇v = A^(−1/2)(γ∫Ωv −∫∂Ωv),
φ(Ω) ≥ [γ∫Ωv−∫∂Ωv]²/(A∫Ω|∇v|²)
when the denominator is positive.
Subtracting the mean of v is unnecessary; the functional vanishes on constants.

Use v(x,y)=min(1,max(0,(x−1)/ε)), a globally Lipschitz function. It is zero on Q, affine from 0 to 1 along the neck, and one on the chamber. Exact integrals:
∫Ωv=εw/2+ε²,
∫∂Ωv=ε+4ε−w=5ε−w,
∫Ω|∇v|²=w/ε.
The boundary integral uses the two exposed horizontal neck sides, each contributing ε/2, and the chamber perimeter 4ε with opening w removed. The interface between neck and core/chamber is interior, not boundary.

As w≤ε and ε≤1/20, γ≤P≤4+6ε≤4.3. Hence
∫∂Ωv−γ∫Ωv ≥4ε−(4.3)(3ε²/2) ≥3ε.
Also A≤1+2ε²<9/8. Therefore
**φ(Ω_{ε,w}) ≥ 8 ε³/w.**
In particular w=ε⁴ yields φ≥8/ε→∞, while D→0, area→1, perimeter→4. More generally for any positive M(ε)→∞, take w=ε³/M(ε) (eventually w≤ε) to obtain φ≥8M(ε). The failure can be arbitrarily rapid.

The unit square has φ=2/3 by source tensorization. Direct check: ξ(x,y)=−x²−y²+x+y−1/3, giving −Δξ=4=P/A, ∂νξ=−1 on all four walls, mean zero, and Dirichlet energy 2/3. Thus the coefficient fails to be locally bounded in every D-neighborhood of Q and hence is neither continuous nor Lipschitz there.

This result is stronger than the global aspect-ratio observation and remains meaningful when geometric approximation is measured simultaneously by Hausdorff distance, volume and surface area. A tiny appendage with tiny connection can create arbitrarily large weak sensitivity despite negligible geometric bulk. The reason is the mismatch between chamber boundary heat-flux load O(ε) and neck conductance O(w/ε).

## Optional smooth-domain strengthening

The theorem above already exactly fits the source's polygonal setting. A smooth counterexample sequence approaching Q can also be obtained without asserting continuity of φ: for each fixed ε,w, round each polygon corner at a scale ρ≪w (inside disjoint corner disks), with a smooth arc agreeing with each straight side outside the disk, to obtain a smooth simply connected region. Such local rounding changes area and perimeter by O(ρ²) and O(ρ), respectively, and changes the integrals of the same globally Lipschitz fixed v by o(1) as ρ→0. In particular for each fixed ε,w, choose ρ so that the new energy denominator is at most 2w/ε, the numerator at least (5/2)ε, and its area at most 9/8. The same bound, with universal smaller constant, then gives divergence. One may instead start from a smooth fixed body having a straight exposed boundary segment and attach the neck there: exact core v=0, same chamber integrals, and γ remains bounded, so the estimate holds as above. Smooth rounded appendage then proves discontinuity at a smooth fixed reference, with no uniform lower bound on local neck width or curvature. This is a construction by choosing each smoothing sufficiently fine, not a claim of uniform smoothing estimates across all widths.

## Scope and practical reading

A shape-stability theorem needs geometric control sensitive to bottlenecks, not just external Hausdorff and perimeter distance. A uniform bound for the Neumann inverse and trace is a natural additional assumption; uniform near-identity bi-Lipschitz diffeomorphisms with controlled Jacobians give direct variational comparison, but no claim for the source's metric under any additional class is made here. The result does not contradict the reported specific numerical examples or prove the finite-B cooling error large for the tiny chamber. It says the asymptotic coefficient is not captured reliably by their distance alone.

Direct current source and priority gate: GitHub code search on public blakestone-x/math exact 2412.16357 returned no result. Conventional primary and author searches for Kaneko/Le Bris/Patera conduction dunking Lipschitz stability, 2412.16357 conjecture counterexample, and aiXiv indexed exact topic yielded the original work and related thermal modeling, no matching neck-chamber coefficient discontinuity. Specialized aiXiv direct public search inaccessible (HTTP403 on earlier ordinary checks; no bypass); no exhaustive priority guarantee. The source's own thin-triangle divergence and classical thin-neck Neumann degeneracy are credited as motivation; this is an explicit exact application to its proposed coefficient/metric, not first discovery of bottleneck sensitivity.
