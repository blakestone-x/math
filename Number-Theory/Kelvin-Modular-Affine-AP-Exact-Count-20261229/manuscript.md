---
title: "Exact minimum arithmetic-progression counts in modular affine mixed-radix sets"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited independent derivation"
abstract: "For n modular affine graph points lifted to integers in base n with m digits, we determine the exact minimum number of k-term arithmetic progressions over all slopes and intercepts. The count is a balanced residue-class pair formula on a rank-m lattice; explicit power slopes always attain the lower bound. This yields exact all-n minimax longest progression length, not just a threshold at perfect powers."
---

# Statement and attribution

Fix integers n≥2 and m≥2. Choose slopes r_j and intercepts c_j in {0,...,n−1} for j=1,...,m−1, and define y_j(a)=(r_j a+c_j) mod n in [0,n−1]. Let

$$
S=\{n^{m-1}a+\sum_{j=1}^{m-1}n^{m-1-j}y_j(a)+1:0\le a<n\}.
$$

For k≥2 put t=k−1, Q=t^m, and divide n=qQ+s with 0≤s<Q. Count progressions as distinct sets of k increasing integers (positive step).

**Theorem.** Over all slopes and intercepts, the minimum number of k-term progressions is

$$
Q\binom{q}{2}+sq.
$$

For 1<t<n it is attained by c_j=0 and the power slopes r_j=t^j mod n. The lower proof and count hold with any zero-slope digits as well (when a trailing digit is constant, remove it by an affine rescaling). For t=1 every pair counts; t≥n no k-term progression exists. Consequently the minimum possible length of a longest progression is ceil(n^(1/m)), and the universal k-term threshold is n=(k−1)^m+1. In the original two-digit setting, this is ceil(sqrt(n)) for every n, and n=(k−1)^2+1 is the exact threshold.

Tharun H.K., MathOverflow 519979 [1], states the three-term case and links a December 2026 Zenodo preprint with k-term extensions. The preprint itself could not be retrieved during two source checks, so we cannot establish which further cases it contains or claim first priority for the threshold. The lower threshold mechanism is classical: Korneenko–Metelskii (1993), Theorem 2 [2], proves that the convex hull of t^m+1 distinct points of a rank-m lattice contains t+1 equally spaced lattice points by residue pigeonholing. The residue pair sum and minimizing occupancy are direct quantitative refinements of the same elementary mechanism. We give an independent exact scalar-lift equivalence and simultaneous all-n,m,k sharpness construction; we do not present the classical lattice theorem or inaccessible source claims as new. The exact all-order count and explicit extremizers are the scope of this independent mathematical checkpoint.

# Proof

Write P_a=(a,y_1(a),...,y_{m−1}(a)) and Λ={(u,v_1,...,v_{m−1})∈Z^m : v_j ≡ r_j u (mod n)}. It has integer basis column (1,r_1,...,r_{m−1}) and n times each lower-coordinate unit vector, so rank m and Λ/tΛ has t^m classes. All points of the coset (0,c_1,...,c_{m−1})+Λ in cube [0,n−1]^m are exactly P_a, one per a. The scalar map is affine linear and one-to-one on this cube's integer points.

First establish exact AP correspondence (k=2 trivial). In an increasing scalar AP common difference D>0, the leading digits a_i are strictly increasing because exactly one point of S per leading digit, and their successive increments d_i are floor(D/n^(m−1)) or ceil(D/n^(m−1)). For last digit, reduction of scalar difference modulo n gives D ≡ r_{m−1}d_i (mod n). If two d_i differ by 1, this would force r_{m−1}≡0, contradiction. Hence all leading increments equal some d≥1. Each lower digit increment Δy_j is congruent to r_j d modulo n, and in [−(n−1), n−1], so its difference between any two steps equals n ε_j, ε_j∈{−1,0,1}. Subtract two scalar-step equalities; leading part cancels and gives Σ_j n^(m−1−j) ε_j=0 after division by n. If a coefficient is nonzero, highest nonzero power exceeds sum of lower powers for n≥2; impossible. Thus all ε_j=0, the scalar AP is exactly affine image of a lattice AP. Conversely every lattice AP in cube maps to scalar AP (reverse orientation if needed). For k=2, distinct endpoints always correspond.

Next a pair of distinct points P_a,P_b has difference divisible by t in Λ exactly when they lie in same class modulo tΛ. The m-dimensional convex cube contains all intermediate points P_a+h(P_b−P_a)/t, h=0,...,t, and these stay in the affine lattice coset, giving t+1 points and unique AP, whose increasing order is determined by leading coordinate. Conversely every such AP has endpoints in same class. This is a bijection of endpoint pairs and APs, including k=2. Denote class counts N_i for Q=t^m possible classes. Exact count is Σ_i C(N_i,2). Because their sum is n, transferring one unit from N_i≥N_j+2 strictly decreases sum (difference N_i−N_j−1), so minimum possible is Q C(q,2)+s q. This bound is solely classical quotient pigeonhole/convexity; no originality claim for general lattice-convex pigeonhole argument.

Attainment: t=1 and t≥n trivial. Let 1<t<n. For the proposed slopes, consider unreduced integer slopes R_j=t^j before reordering. Actual modular graph identical to slopes r_j=R_j mod n. Using the lattice basis with R_j rather than r_j simply changes the lower basis coordinate z_j by an integer multiple of a, inducing a bijective triangular map on Λ/tΛ. Permuting lower coordinates likewise bijects classes; since t<n, nonzero slope t can be placed last to satisfy AP correspondence. Work with unreduced ordering for convenience. Set z_j=(y_j−t^j a)/n=−floor(t^j a/n). The residue class is determined by (a mod t,z_1 mod t,...,z_{m−1} mod t). Let B=floor(t^(m−1)a/n)∈{0,...,t^(m−1)−1}. For each j, floor(t^j a/n)=floor(B/t^(m−1−j)); this follows directly from B≤t^(m−1)a/n<B+1 and integer denominator. Thus (−z_j mod t) is the base-t representation of B, allowing leading zeroes. For each fixed B, a runs through the integers in [nB/t^(m−1), n(B+1)/t^(m−1)), an interval with floor or ceil(n/t^(m−1)) integers (possibly zero). This number lies between t q and t(q+1); if s=0 exactly tq. Among any segment of L consecutive integers, counts for a mod t differ at most one, so each class count is q or q+1. All Q counts sum to n, hence exactly s have q+1 and equality. This completes the theorem. This proves attainment.


# Trailing zero slopes and admissible rank

The reverse scalar AP argument above assumes a nonzero final slope. If the last slope is zero, its digit is a constant intercept, so subtract that constant suffix and divide the lift by n. Repeat for any trailing zero slopes until the final remaining slope is nonzero, then apply the same argument in the shorter mixed-radix representation. Constant removed digits have zero increments, so reattaching them preserves the equivalence between lattice progressions and scalar progressions in the full original dimension. If every slope is zero initially, the scalar points are already an affine progression in the leading coordinate; all lower increments vanish. Thus the theorem holds for arbitrary zeros, including the all-zero list. The power construction can be used in any order; moving a nonzero slope last is optional. Its lattice-class occupancy proof is unaffected by zero slopes or digit permutation.

For arbitrary finite lattice-convex sets in rank m, the pair-count formula gives the same universal lower bound for vector arithmetic progressions. The new attainment construction is entirely within the prescribed modular affine graph family. Restrictions that all slopes be units, as in some normal affine magic squares, define a different family; power slopes need not be units. No such restriction is asserted. Arbitrary nonaffine permutations are also outside the theorem.

# Independent computations

The supplied BigInt verifier performs direct scalar endpoint interpolation and compares exact lattice-class counts and the lower formula. It checks 71,668 arbitrary rank-two slope/intercept combinations, 4,640 deterministic mixed-radix configurations, and 3,132 explicit higher-rank attaining configurations, all passed. A separate exact scan covered rank-two geometric threshold through n=150, and direct minima over all rank-two residues through n=100. One cold referee independently checked 21,320 arbitrary rank-two combinations and 11,338 mixed-radix cases, including zero trailing slopes; another independently enumerated 3,830 configurations and 2,969,395 endpoint pairs including the critical t(t−1)+1 boundary. All discrepancies were zero. The analytic proof gives every parameter, so finite checks are supplemental. No external review, formal proof or settled priority is asserted. Because the original referenced preprint was unavailable, this is presented as an independent explicit derivation rather than a claim of solving a previously open general threshold.

# References

[1] Tharun H.K., Exact threshold for k-term arithmetic progressions in lifted modular affine sets, MathOverflow 519979 (25 December 2026). https://mathoverflow.net/questions/519979. Referenced preprint DOI 10.5281/zenodo.25624496 (full contents inaccessible in scoped checks).

[2] N. M. Korneenko and N. N. Metelskii, On Lattice Points in Polyhedral Cross-Sections, Discrete & Computational Geometry 10 (1993), 95–99, Theorem 2. DOI 10.1007/BF02573965.

