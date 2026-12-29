---
title: "Singleton-fiber invariant sets for zero-entropy open maps"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "Every continuous open surjection of a nonempty compact metric space with zero topological entropy has a nonempty compact invariant set each of whose points has a singleton full preimage. For a pointwise eventually periodic map this gives a totally invariant finite cycle. The result resolves the finite-sheet covering subclass of the eventual-periodicity question on closed manifolds and restricts surface branched-cover counterexamples to totally ramified cycles. Explicit compact nonmanifold examples show that the remaining obstruction is genuine."
---

# Statement and prior setting

Let X be a nonempty compact metric space and f:X→X a continuous open surjection. We prove:

**Theorem 1.** If h_top(f)=0, there exists a nonempty compact set K⊆X with f(K)=K, such that each y∈K has exactly one f-preimage in X, and that preimage lies in K. In particular the restricted map f|K is a homeomorphism.

**Theorem 2.** If every point of X is eventually periodic, then h_top(f)=0. In the setting of Theorem 1 there is a finite periodic cycle C with

$$
f^{-1}(C)=C.
$$

Every point on C has a singleton fiber in X.

Oussama Harrabi, MathOverflow 520020 [1], asks whether a continuous open self-map of a closed connected manifold, all of whose points are eventually periodic, must be a periodic homeomorphism. The current answer status is partly unverified because direct page rendering and different indexes disagree. We do not claim to resolve the general manifold problem. The zero-entropy fact and separation lower bound for uniformly separated multiple preimages are classical. In particular Bobok–Nitecki [2] discuss these lower bounds, and show why mere m-fold continuous maps without openness need not have positive entropy; Roberts [3] treats pointwise-finite mapping families. We apply elementary openness and compactness to force singleton-fiber invariant structure and derive the restricted consequences. No prior matching formulation was located in scoped second searches. Priority remains provisional.

# Eventual periodicity implies zero topological entropy

Let μ be any f-invariant Borel probability measure. For each m let D_m=Fix(f^(m!)). These closed sets increase with m and their union P is the set of periodic points. Since every point is eventually periodic, f^(-j)(P) increase to X. Invariance gives μ(f^(-j)(P))=μ(P), so μ(P)=1 by continuity from below. Thus μ(D_m)→1.

For any finite measurable partition Q with q cells, on D_m the itinerary repeats with period dividing m!, so the number of distinct n-step words there is at most q^(m!). On the complement there are at most q^n. Decompose on membership in D_m: the entropy of this two-part label is at most log2, and conditional entropy bounds give

$$
H_\mu(\bigvee_{j=0}^{n-1} f^{-j}Q)\le\log2+m!\log q+(1-\mu(D_m))n\log q .
$$

Divide by n and let n→∞, then m→∞. This gives zero measure entropy for every such partition, hence for every invariant μ. The variational principle gives h_top(f)=0 [4]. This part needs no openness or surjectivity.

# Openness and inverse trees

For an open continuous surjection g:X→X write D_g(y)=diam(g^(-1)(y)). It is finite and attained by compactness. It is lower semicontinuous: if D_g(y)>a, there are two preimages at distance greater than a; choose small open neighborhoods of those preimages whose cross distances are greater than a. The intersection of their open images is a neighborhood of y where the same lower bound holds for every fiber.

If every fiber contains at least two points, D_g is strictly positive and lower semicontinuous on compact X, so its minimum δ is positive. Choose two preimages of every node in a full backward binary tree above an arbitrary fixed root. Nodes at the same depth with different parent branches cannot coalesce, since forward images are deterministic. Any two leaves at depth n have forward iterates at some time between 0 and n−1 corresponding to a split pair at distance at least δ. Thus the 2^n leaves are (n,δ/2)-separated in the Bowen metric, giving h_top(g)≥log2. This separated-inverse-tree entropy argument is standard [2]; the uniform separation here follows from the open-fiber diameter observation.

All iterates g=f^j are open surjections with h_top(g)=j h_top(f). Under zero entropy none can have all fibers of size at least two. Define S_j={y:D_(f^j)(y)=0}. These sets are closed and nonempty. They are nested, because two distinct j-step preimages would have preimages of their own by surjectivity, producing at least two (j+1)-step preimages. Their compact intersection S_∞ is nonempty.

For any y∈S_∞ choose its unique backward history x_0=y, x_(-1), x_(-2),..., with f(x_(-m))=x_(-(m−1)). Every x_(-m) lies in S_∞: any alternative j-step preimage would produce an alternative (m+j)-step preimage of y. Form the backward limit set

$$
K=\bigcap_{N\ge1}\overline{\{x_{-m}:m\ge N\}}.
$$

Compactness gives K nonempty and contained in S_∞. Continuity gives f(K)⊆K. Conversely, for any z∈K choose a convergent subsequence of backward points approaching z; their predecessors have a subsequence converging to w∈K with f(w)=z. Therefore f(K)=K. Each y in K has a unique preimage in X and it belongs to K. The restricted map is a continuous bijection of compact Hausdorff K, hence a homeomorphism. This proves Theorem 1. If all points are eventually periodic, a point of K reaches a cycle C⊆K. Every y in C has exactly the cycle predecessor as its full preimage in X. So f^(-1)(C)=C, proving the other assertion.

# Coverings and branched-cover restrictions

On a closed connected manifold, a nonempty continuous open self-map is surjective because its image is compact and open, hence clopen. A local homeomorphism on a compact manifold gives a finite-sheet covering, with constant sheet number on the connected target. If degree≥2, each fiber has at least two points; Theorem 1 excludes that. Thus the map is a homeomorphism. Injectivity cancels a transient preperiod, giving pointwise periodicity. Montgomery's classical theorem [5] gives a common period. This resolves the local-homeomorphism subclass, not the general open-map problem.

For a topological branched covering of a closed connected surface S to itself of unsigned sheet degree d≥2, let e_x be the local degree. Each fiber has total local degree d. In the singleton cycle of length p from Theorem 2 each point must therefore be totally ramified, e_x=d. The Riemann–Hurwitz formula [6] gives

$$
p(d-1)\le\sum_x(e_x-1)=(d-1)\chi(S).
$$

So p≤χ(S). For χ≤0 this is impossible; for the projective plane it requires a totally ramified fixed point, and for the sphere a totally ramified fixed point or two-cycle. In fact χ<0 is already forbidden for nontrivial self covers by Riemann–Hurwitz, and χ=0 has only unbranched covers, previously excluded. The new constraint is the necessary invariant cycle on the positive Euler characteristic surfaces. Open light maps of surfaces are branched coverings by Stoïlow [7], but a general continuous open map need not be assumed light.

For a C¹ orientation-consistent branched self-cover of a closed orientable smooth manifold, the unsigned sheet count equals the absolute topological degree. The classical Misiurewicz–Przytycki entropy-degree theorem [8] gives h_top≥log|deg f|; eventual periodicity thus forces degree one and the preceding homeomorphism argument applies. This is a classical corollary, not a newly proved entropy-degree inequality.

# A nonmanifold obstruction

On the one-point compactification of the nonnegative discrete integers, let f(n)=max(n−1,0), f(∞)=∞. The map is continuous, open and onto: finite isolated point images are open, cofinite neighborhoods of ∞ have cofinite images and inverse images. Every orbit eventually fixed, f is not injective, and {∞} is a totally invariant singleton cycle.

Even compact connected locally connected spaces suffice for a noninjective example. Take the Hawaiian earring of circles C_j, j≥1, shrinking to their common tangent point p. Let f restrict to a homeomorphism C_j→C_(j−1) preserving p for j≥2, and the identity on C1. Away from p continuity and openness are local. At p every neighborhood contains all sufficiently small circles entirely and small arcs around p in finitely many remaining circles, so its image contains a neighborhood of p; shrinking diameters also ensure continuity. The union of the images is the entire earring. Every point reaches C1 and is then fixed, p is fixed and has unique preimage, yet f is not injective. This proves the need for additional topology in the full manifold question.

# Independent verification and scope

Two independent referees reconstructed the invariant-measure entropy proof, lower semicontinuous diameter bound, inverse-tree separation, nested singleton sets and backward limit invariance. They checked the covering argument, Riemann–Hurwitz and smooth degree restrictions, and both compact counterexamples. A separate literature check explicitly credited the earlier separated-preimage entropy result. The proof is analytic and topological, not finite simulation. No external review, formal verification, definitive priority or full eventual-periodicity theorem on closed manifolds is claimed.

# References

[1] O. Harrabi, Are open pointwise eventually periodic maps on closed manifolds periodic?, MathOverflow 520020 (December 2026). https://mathoverflow.net/questions/520020.

[2] J. Bobok and Z. Nitecki, Topological entropy of m-fold maps, Ergodic Theory and Dynamical Systems 25 (2005), 375–401. DOI 10.1017/S0143385704000574.

[3] J. W. Roberts, Pointwise Finite Families of Mappings, Canadian Mathematical Bulletin 18 (1975). DOI 10.4153/CMB-1975-134-x.

[4] Viana and Oliveira, Foundations of Ergodic Theory, chapter 10, variational principle. DOI 10.1017/CBO9781316422601.011.

[5] D. Montgomery, Pointwise periodic homeomorphisms, American Journal of Mathematics 59 (1937), 118–120.

[6] C. Petronio, The Hurwitz existence problem for surface branched covers, Winter Braids Lecture Notes 7 (2020). DOI 10.5802/wbln.34.

[7] R. Luisto and P. Pankka, Stoïlow's theorem, arXiv:1701.05726. https://arxiv.org/abs/1701.05726.

[8] M. Misiurewicz and F. Przytycki, Topological entropy and degree of smooth mappings (1977).
