# Exact hyperplane covers of bounded-alphabet real grids

**Theorem.** For any fixed Q≥2, let X=A₁×⋯×Aₙ be a real coordinate grid with 2≤|Aᵢ|≤Q and N=|X|. The maximum, over all subsets S⊂X, of the number of affine hyperplanes needed to cover exactly S (touch no point of X outside S) is Θ_Q(N/n²), uniformly over all coordinate values and spacings. In particular it is Θ_q(qⁿ/n²) for every fixed q-ary grid.

**Context.** [Tom Johnston, arXiv:2612.40891v1](https://arxiv.org/html/2612.40891v1) recently proved the sharp order for the binary cube by a private-coordinate canopy and dependent-random-choice product method. This extends that order to arbitrary bounded, heterogeneous alphabets, including irregularly spaced real coordinates. It does not answer the binary asymptotic constant question (Johnston Problem 5).

**Key ingredient.** The nonbinary extension needs a careful exact-trace property: use the smallest and second-smallest coordinate values for private positions. If a grid point lies in the affine span of these selected points, every affine coefficient must be either zero or at least one. Their sum is one, so the point must be one of the selected points. This prevents additional unwanted grid intersections. The varying-alphabet full-shattering bound is classical Karpovsky–Milman, and we reprove it using a short fiber union/intersection induction. Combined with Johnston's DRC and product construction, it gives an exact pattern of size Ω_Q(n²/L) in density e^(−L), sufficient for greedy covering. Counting affine bases gives the matching lower order.

**Verification.** Two independent hard internal audits passed. The proof is self-contained in the accompanying manuscript apart from the standard Chernoff estimate; no numerical or Lean claim. Indexed direct prior search found no matching arbitrary bounded alphabet theorem; direct WRS registry was unavailable, so priority remains provisional. Not externally peer-reviewed. No claim when Q grows with n, nor explicit hard subsets or sharp asymptotic constants.

The original binary result, Alon–Füredi, Aaronson et al. counting argument, Karpovsky–Milman generalized shattering and Fox–Sudakov dependent random choice are explicitly credited.

[Manuscript PDF](manuscript.pdf) · [TeX source](manuscript.tex).