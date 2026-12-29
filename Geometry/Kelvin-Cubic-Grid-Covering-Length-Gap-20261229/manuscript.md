---
title: "A Euclidean length gap for 23-link cubic-grid covering chains"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "A 23-link polygonal chain covering the 64 points of the 4-by-4-by-4 integer grid has Euclidean length at least 62+sqrt(2), even with arbitrary real bends and possible retracing. We prove a general endpoint-slack bound for maximal signed-axis runs in unit-edge grid Hamiltonian paths, then show that a sufficiently short arbitrary polygonal cover would require at least as many links as such a Hamiltonian order. Exact independent checks corroborate the bound and verify the published upper construction."
---

# Statement, source and prior

For n≥4, d≥3 let N=n^d and G={0,...,n−1}^d. A unit-edge Hamiltonian order visits each grid point once and every consecutive displacement is a signed coordinate unit vector. Its maximal same-direction runs are the consecutive blocks with the same signed displacement.

**Theorem.** If such an order has r maximal runs, then

$$
(n-1)r-(N-1)\ge 2(n-2)^{d-1}+d-3.
$$

Consequently, every polygonal chain through all N grid points, with arbitrary real vertices and fewer than

$$
\lceil\frac{N-1+2(n-2)^{d-1}+d-3}{n-1}\rceil
$$

nondegenerate links, has length at least N−2+sqrt(2). In particular, every 23-link chain through the 4³ grid has

$$
L\ge 62+\sqrt{2}.
$$

This strengthens the elementary distance bound 63 without requiring grid-valued bends, noncrossing, or nonretracing. The exact minimum is not determined. Pessolano–Ripà [1] prove that 23 links are necessary and sufficient for the cubic grid, even allowing arbitrary-real-vertex chains in the lower bound. Their explicit construction in Fig. 2 has length 46+14sqrt(2)+9sqrt(3)+4sqrt(6), approximately 91.185406. Marco Ripà [2] asks for the shortest Euclidean length among such 23-link trails and separately the non-self-intersecting variant. We do not claim that either endpoint of this interval is optimal or a simple-path upper construction. The classical nested-cube argument (Collins–Moret 1998, Collins 2004), as presented in Bereg et al. [4] §4.2.1 Observations 10–11 and equation (5), already counts central links and adjacent shortened links. We credit that method explicitly. The additional d−3 corner-shell endpoint slack and the arbitrary-real-bend Euclidean first-visit reduction give the present finite length gap. Earlier hyperplane bounds in the broader covering-path problem are stronger asymptotically; we do not claim asymptotic superiority.

# Run deficits and the central charge

Every run is monotone in one coordinate, between distinct integer values a,b in [0,n−1], and has length |a−b|≤n−1. Reversal of direction in the same axis would revisit a point, so consecutive maximal runs necessarily use distinct axes. The total deficit is

$$
D=(n-1)r-(N-1)=\sum_j(n-1-\ell_j).
$$

Split each nonnegative integer run deficit into its two endpoint slacks. For increasing runs the start slack is a and end slack n−1−b; for decreasing runs the start slack is n−1−a and end slack b. An endpoint with interior moving coordinate has slack at least one.

Call a run central if it visits an all-interior point, so its fixed coordinates are interior. Here interior means every coordinate lies in {1,...,n−2}. Since each central run contains at most n−2 interior vertices, the number C of such runs is at least (n−2)^(d−1). Let e∈{0,1,2} be the number of the first and last runs that are central.

Every central run end incidence, except at the two global ends of the path, has an adjacent run at that turn. Its neighbor's moving coordinate is fixed on the central run and thus interior, because the axes differ. Charge one slack unit at that neighbor's endpoint. Distinct central incidences charge distinct run endpoints, even when two central runs are adjacent (they charge each other's endpoint). This accounts for 2C−e units, giving a basic lower bound.

# Additional slack forced by corners

For a point v let q(v) be its number of boundary coordinates (coordinate equal to 0 or n−1). All points in central runs have q≤1. A cube corner has q=d, and is necessarily a run endpoint since it cannot be an interior point of any nondegenerate monotone run. Across one run, the endpoint values of q differ by at most one.

On a transition from q=k to q=k+1 for k≥2, the moving coordinate at the start is interior, so that endpoint has positive slack. It is uncharged by the central construction because no preceding central run could have an endpoint with q≥2. Likewise on a transition from k+1 to k, the ending moving coordinate is interior and its slack is uncharged, since no following central run touches that vertex. Distinct transitions pay distinct endpoint slacks.

From a central-run endpoint with q≤1 to a visited corner or conversely, the endpoint sequence must cross the levels 2→3,...,d−1→d or their reverses. This yields at least d−2 uncharged slack units. If e≤1, then D≥2C−e+d−2≥2C+d−3. If e=2, both global ends have q≤1, and the path must rise to a corner and return, using at least 2(d−2) additional units. Thus D≥2C−2+2(d−2)≥2C+d−3 for d≥3. Since C≥(n−2)^(d−1), the stated theorem follows. For 4³ it requires D≥8 and r≥ceil(71/3)=24. For 4⁴ it gives r≥91.

# From arbitrary real polygonal links to grid runs

Suppose a real polygonal chain visits every grid point and has length L<N−2+sqrt(2). List the N distinct points in chronological order of first visit. All first-visit gaps have length at least one, and their total is at most L. If even one gap were as long as sqrt(2), the sum would be at least N−2+sqrt(2). Thus all gaps have length less than sqrt(2), and their endpoint displacements are signed coordinate units (the squared lattice distance is a positive integer below two). These endpoints form a unit-edge Hamiltonian order.

Given a gap whose unit displacement is u, break its traversed arclength into positive fragments of the physical links with oriented unit directions v_j and fragment lengths λ_j. Then

$$
1=\sum_j\lambda_j (u\cdot v_j),\qquad\sum_j\lambda_j<\sqrt{2} .
$$

At least one participating link satisfies u·v_j>1/sqrt(2), otherwise the sum is less than one. Such a dominant oriented link cannot satisfy this strict projection bound for two distinct signed coordinate axes: opposite signs are impossible and orthogonal projections would have squared sum exceeding one.

Choose one gap from each maximal run of the unit Hamiltonian order and a dominant physical link for each chosen gap. Their indices are nondecreasing by chronological traversal, and consecutive runs have different signed axes, so their selected indices strictly increase. The number of physical links is at least r, contradicting the assumed link-count bound. Therefore every chain in the designated link range has length at least N−2+sqrt(2), regardless of arbitrary bends, repeated visits, or crossings. This argument is strict only below the claimed length; no equality construction is asserted.

# Independent exact checks and limitations

The author enumerated all 576 oriented positive runs in 4³, with 864 adjacent-central and 1,296 two-central-neighbor local constraints, all exact. A separate complete unit-axis DFS, quotienting the four start-vertex symmetry orbits, inspected 1,456,502 states, 46,580 degree prunes, and no solution with at most 23 runs; its declared cap was not reached. Another independent min-plus relaxation enumerated 36 run types using only endpoint boundary counts, central-hit indicator and exact deficit; for 6–23 abstract runs with four central runs and a corner, the minimum deficit was 8, incompatible with a true length-63 Hamiltonian order with ≤23 runs. These finite checks corroborate the proof, independent of the general endpoint-slack argument.

The source's 23-link upper construction was reproduced by independent integer cross products and exact Fraction incidence checking: 64 distinct covered points, 78 segment-point incidences, all 253 segment pairs free of positive-length retracing, and exact radical coefficients {1:46,2:14,3:9,6:4}. It is the prior source construction, not our new upper bound.

Heuristic local reroutes of up to five links in an integer box and restricted reordering of the source supporting lines produced no better upper length; floating pruning and locality mean that failure is not a proof of optimality. Searches with 24 or 26 axis runs reached their caps; no assertion of the true optimal grid run number is made. Two independent reviewers checked the dominant-link reduction and base run estimate, and the strengthened endpoint-slack proof was independently reviewed. No machine-formal proof or external referee acceptance.

# References

[1] Pessolano and Ripà, arXiv:2611.28108v1 (17 November 2026), Theorem 1.4, Remark 1.5, Fig. 2. https://arxiv.org/abs/2611.28108.

[2] Marco Ripà, Shortest polygonal trail with 23 segments visiting all vertices of the 4×4×4 grid, MathOverflow 521037 (December 2026). https://mathoverflow.net/questions/521037.

[3] Kranakis, Krizanc, Meertens and Urrutia, Link Length of Rectilinear Hamiltonian Tours in Grids (1994). https://ir.cwi.nl/pub/1454/1454D.pdf.

[4] Bereg et al., Traversing a Set of Points with a Minimum Number of Turns (2009); related Traversing the Cube manuscript https://kam.mff.cuni.cz/~valtr/t%2Bp.pdf.
