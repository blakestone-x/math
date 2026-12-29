---
title: "Sharp hyperplane threshold and extremal stability for binary sumsets"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "We determine the exact finite-dimensional density threshold at which every sumset A+A in the binary vector space contains a hyperplane. An odd circuit of missing directions converts the obstruction to a folded-cube independent-set problem. The sharp threshold has asymptotic deficit constant 1/sqrt(2π), and every extremizer is affinely equivalent to a Hamming ball times at most one free coordinate. A sharp-scale stability window and missing-direction rigidity follow. Classical diameter, inertia and Hamming-ball ingredients are credited."
---

# Main theorem and context

Let G be the vector space F₂ⁿ for n≥2. Set m=2 floor(n/2) and

$$
T_m=\frac{1}{2}-\frac{\binom{m}{m/2}}{2^{m+1}}.
$$

**Theorem 1 (exact transition).** If |A|/2ⁿ>T_m, then A+A contains a linear hyperplane. At density exactly T_m there are examples whose sumsets contain no affine hyperplane. Thus the strict threshold is sharp for both linear and affine hyperplanes. As n grows the deficit 1/2−T_m is asymptotic to 1/sqrt(2πn).

**Theorem 2 (all extremizers).** Let K be the Hamming ball of radius m/2−1 in F₂ᵐ. Every extremizer at density T_m whose sumset contains no linear hyperplane is an affine image of K×F₂^(n−m). In particular it has no affine hyperplane and precisely (m+1)2^(n−m) missing directions.

**Theorem 3 (stability).** If m≥4 and the absolute cardinality deficit t=2ⁿT_m−|A| is an integer with 0≤t<m/2−1, the following are equivalent: A+A contains no linear hyperplane; A+A contains no affine hyperplane; A is contained in an affine image of the extremal product. In this case A+A is exactly the sumset of that extremal product under the induced linear map.

Tom Sanders [1], Theorem 1.2 and Proposition 2.4, proved a hyperplane guarantee in the deficit window ε≤2^(-9)/sqrt(n), and Green–Ruzsa's Hamming-ball (Niveau) example gives the known order of the obstruction (Theorem 1.3). Alon and Zamir [2] cite this same guarantee in their 2024 work on counting sumsets. Our threshold gives the exact finite-n bound rather than only this order, and the classification applies to all extremizers. The odd-circuit criterion for binary affine matroids and the missing-direction circuit/fibre structure are classical, in particular Geelen [6], Theorems 2.5 and 3.1. The classical folded-cube independence formula is an inertia bound due to Cvetković/Godsil [3]; Kleitman's diameter bound and Frankl's equality and stability theorems [4] are credited. The broader Green problem of bounded codimension for arbitrary fixed deficit constant has separate recent work by Kohlmeyer–Kruer [5], not a claim of this manuscript. Priority is provisional.

# Missing directions and odd circuits

Assume A is nonempty and write B=G minus (A+A), so 0∉B. If B is empty, every hyperplane is contained in the sumset. Otherwise, a linear hyperplane disjoint from B exists if and only if there is a linear functional f with f(b)=1 for every b in B. Such a functional exists exactly when every binary linear relation among elements of B has even support size: the desired map on span(B) is well-defined precisely under that condition, then extends to G.

If no linear hyperplane is present, choose an odd-cardinality subset C⊆B summing to zero with its cardinality r least. No nonempty proper subset of C sums to zero: an odd subset would violate minimality, and removal of a proper even subset would leave a smaller odd relation. Thus C is a circuit, r is odd and at least three, and dim span(C)=r−1. Write r=2k+1.

Within every coset of span(C), A is independent in the Cayley graph on F₂ʳ/<all-ones vector> whose generators are the coordinate vectors. This is the folded r-cube: its edge differences are precisely C. The eigencharacters indexed by even-weight vectors u∈F₂ʳ have eigenvalue r−2 wt(u), with multiplicity binom(r,j) at weight j. None is zero. The two inertia dimensions n₊ and n₋ sum to 2^(r−1); their difference is

$$
n_+-n_-=\sum_{j=0}^{k}(-1)^j\binom{r}{j}=(-1)^k\binom{r-1}{k}.
$$

To see the first formula, pair the even weights above k with complementary odd weights below or equal to k. The last identity follows by Pascal cancellation. The span of coordinate basis vectors at an independent set is totally isotropic for the adjacency quadratic form. Its projections into each definite eigenspace are injective, so its dimension is at most min(n₊,n₋). We obtain

$$
\alpha\le 2^{r-2}-\frac{1}{2}\binom{r-1}{(r-1)/2}.
$$

Summing the coset bounds gives |A|/2ⁿ≤T_(r−1). This also follows by mapping C to the r highest-weight vectors of F₂^(r−1) and invoking Kleitman's diameter theorem.

The thresholds T_(2k) strictly increase: the normalized central binomial coefficient at 2k+2 is its value at 2k times (2k+1)/(2k+2). Since r−1≤m, the upper bound in Theorem 1 follows. More precisely if rank(B)=s then density≤T_(2 floor(s/2)). Stirling's formula gives the asserted asymptotic constant.

# Sharp construction and equality

For even m, let K={x:wt(x)≤m/2−1}, with |K|=2^(m−1)−binom(m,m/2)/2. Exactly the vectors of weights at most m−2 are in K+K: necessity follows by addition, and sufficiency by partitioning any such support into two sets of size at most m/2−1. The omitted set is C₀={u}∪{u+eᵢ:1≤i≤m}, where u is the all-ones vector. It affinely spans F₂ᵐ, since its differences from u are the standard basis. Therefore (K×F₂^(n−m))+(K×F₂^(n−m)) omits C₀×F₂^(n−m), whose affine span is G. No affine hyperplane lies in the sumset, proving sharpness.

If a set at threshold has no linear hyperplane, its shortest odd circuit must have r=m+1, by strict monotonicity. It is carried by a linear isomorphism of H=span(C) onto the set C₀: the two circuits have the same single relation, their total sum. Each A-slice in a coset of H has Hamming diameter at most m−2, and each is maximally large because their density bound averages to equality.

For m≥4, Frankl's Theorem 1 [4] states that in dimension m a maximum family of diameter m−2 is a translate of the ball of radius m/2−1. For m=2 this is trivial, since diameter zero means a singleton. In even n there is one slice, proving the affine classification. In odd n there are two slices, translates by c₀,c₁ of K. The affine shear (x,z)↦(x+c₀+z(c₀+c₁),z) aligns their centers. Thus every extremal set is affinely equivalent to the stated product, proving Theorem 2.

# Missing-set rigidity in a wider window

The following is the sumset specialization of Geelen's circuit and contraction-fibre analysis [6], Theorem 3.1, Cases 1–2 for shortest odd circuit length at least five; the elementary proof also handles the dimension-three exception. Set T₀=0. Suppose A+A has no linear hyperplane and |A|/2ⁿ>T_(m−2). Its shortest odd circuit C has exactly m+1 elements, and no odd dependency of size ≤m−1 exists. Let H=span(C). Every h∈H has two complementary subset representations in C, exactly one even. If h is nonzero and not in C, its even representation has size between two and m−2. If also h∈B, adjoining h would give a smaller odd relation. Hence B∩H=C.

For even n, H=G and B=C. For odd n, either B minus H is empty or choose b₀ in it. Each other b outside H differs from b₀ by a sum of exactly two C-elements: if the even representation had size ≥4, the complementary odd representation together with b,b₀ makes a shorter odd relation. Likewise the two-element representations of outside differences from b₀ must be pairwise intersecting, for disjoint pairs would produce a forbidden even representation of size four for the difference of two outside points.

Thus in odd n,

$$
B=C\cup\{b_0\}\cup\{b_0+c_i+c_j:\{i,j\}\in\mathcal{E}\},
$$

or B=C, with E a pairwise-intersecting family of pairs of indices of C. A pairwise-intersecting family of edges is contained in a star or a triangle, by considering whether three pairwise intersecting edges have a common vertex. Hence |B|≤2n for odd n≥5. For n=3 the general window allows a singleton A and |B|=7; at the exact threshold |A|=2 and |B|=6. The description remains valid. Since C affinely spans H, an outside point makes B affinely span G; if no outside point exists then the other coset of H is an affine hyperplane contained in A+A. This gives an exact description of missing directions in the entire wider window, not a claim to classify all underlying A there.

# Stability of the original set

Put d=m/2−1 and assume m≥4 and t<d. The absolute gap to the next smaller-circuit threshold is

$$
2^n(T_m-T_{m-2})=2^{n-m}\frac{\binom{2d}{d}}{d+1}\ge d.
$$

The last inequality is the standard Catalan recurrence (C₁=1, C₂=2, successive ratios at least two for d≥2). Consequently a counterexample in this window has an odd circuit of rank m. Every slice in its span has diameter at most m−2 and its deficit from the maximum is at most t, since all deficits are nonnegative and sum to t.

Frankl's Theorem 1, inequality (9) [4], states for the even diameter 2d that a family not contained in a translated radius-d ball has deficit at least binom(m−d−1,d)−1=d for m=2d+2. Our slices must therefore be contained in translated balls, and the same affine shear aligns them. Conversely any subset of the extremal product omits its entire set of missing directions, and so its sumset contains no affine hyperplane.

Moreover, in this stability window that omitted set already has size (m+1)2^(n−m), matching the upper bound from missing-direction rigidity (m+1 for even n; 2n for odd n≥5). Thus the missing set, and hence the sumset, is exactly the same as that of the extremal product under the induced linear map. This proves Theorem 3.

# Verification, prior art and limits

Two independent internal auditors reconstructed the odd-circuit bound, both folded-cube inertia and the diameter-based alternative, checked the Frankl uniqueness/stability hypotheses in the primary text, the affine-shear classification and missing-direction argument including n=3. Included exact code exhausts all 65,805 nonempty subsets in dimensions 2–4, and checks the construction in dimensions 2–14. Additional independent exact calculations used near-ball deletions and the folded-cube spectra. Computations supplement the analytic proof. Neither the classical inertia bound nor the Hamming ball, Geelen's missing-direction fibre structure, Kleitman diameter or Frankl stability ingredient is presented as new.

We do not assert any sharp threshold for codimension two or higher, an unrestricted solution of Green's sumset problem, definitive priority, or external referee acceptance. The contribution is the exact codimension-one threshold, full affine descriptions of extremizers and the stable near-extremal range, combining the established ingredients; the missing-direction structure itself is explicitly credited to Geelen.

# References

[1] T. Sanders, Green's sumset problem at density one half, Acta Arithmetica 146 (2011), 91–101, Theorems 1.2, 1.3, Proposition 2.4. https://arxiv.org/abs/1003.5649.

[2] N. Alon and O. Zamir, Sumsets in the Hypercube, https://arxiv.org/abs/2403.16589.

[3] C. Godsil, Graph Spectra notes, folded quotient and cubelike spectrum, §17.9. https://www.math.uwaterloo.ca/~cgodsil/quagmire/Fields24/pdfs/GrfSpc3.pdf. Classical Cvetković inertia bound.

[4] P. Frankl, A stability result for families with fixed diameter, Theorem 1 and inequality (9), including original Kleitman (1966) diameter theorem. https://users.renyi.hu/~pfrankl/2016-6.pdf.

[5] J. Kohlmeyer and L. Kruer, Green Problem 51 related result, 2026. Registry entry PALOMAR-2026-11-27-000030; cited only for distinction, not used in our argument. https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-27-000030.

[6] J. Geelen, A geometric version of the Andrásfai–Erdős–Sós theorem, arXiv:1401.5769v2, Theorems 2.5, 3.1 (Cases 1–3) and 4.2. https://arxiv.org/abs/1401.5769.
