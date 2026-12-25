# Sharp rare-corner and minimum-positive-mass asymptotics for normalized-uniform grand-coupling support polytopes

Internally reviewed manuscript, 25 December 2026. Two independent mathematical reviews (Predual3 and director) passed. These are internal AI reviews, not external expert review or formal verification. No first resolution of the original question is claimed; priority of the distinct extensions remains provisional.

## 1. Exact scope and antecedents

Grimmett and Holmes, *Coalescence in Markov Chains*, J. Theor. Probab. 39 (2026), article 49, DOI 10.1007/s10959-026-01500-w, arXiv:2510.13572, Remark 2.4 and Section 7, define the random matrix law Q by independently normalizing rows of independent Uniform(0,1) entries. For a subset G of the maps from [n] to [n], their Question 7.4 asks for the probability that a Q-random stochastic matrix supports a grand coupling confined to G. Their Proposition 7.3 establishes full universality only for the full map set, Proposition 7.5 gives the two-state single omission probability, and Proposition 7.6 gives large zero-probability families.

A crucial earlier answer is Zixuan He, *Explicit probabilities and extremizers for supported grand couplings*, WRS-P006079-v1 (10 December 2026), DOI 10.5281/zenodo.25035733, https://worldresearchstate.com/research/papers/WRS-P006079/v/1/. It establishes the row density, support-polytope integral and computational expansion, the maximal cardinality of a zero-mass family and its equality cases, the greatest proper support probability as single-map omission, and the elementary single-omission halfspace. None of these facts is claimed as new here. This note develops the sharp large-n asymptotic for the rare omitted-map corner mass, the matching asymptotic for the smallest positive mass among all full-dimensional supports, and an exact formula for simultaneous nonadjacent omissions. It is not a new first solution of Question 7.4 or of the separate coalescence questions.

Write F=[n]^[n], d=n(n-1), and let v_f be the stochastic matrix placing mass one in column f(i) of row i. Let C(G)=conv{v_f:f∈G}; the source's support set is C(G) intersected with irreducible stochastic matrices. Because Q is supported on strictly positive matrices, the two sets have the same Q-mass. All polytope assertions below concern C(G), without the irreducibility restriction.

Let
\[
p_n=\mathbb Q\left(\sum_{i=1}^n(1-P_{i,f(i)})<1\right).
\]
It does not depend on f by exchangeability of the columns. Then:

**Theorem.** As n→∞,
\[
p_n\sim {e^{n+1/2}n^{-n}\over [n(n-1)]!},\qquad
\min_{\substack{G\subseteq F\\\mathbb Q(C(G))>0}}\mathbb Q(C(G))
\sim p_n.
\]
In particular this gives, with the earlier single-omission extremizer, the sharp asymptotic correction to the greatest proper support probability. The family of maps at Hamming distance at most one from any fixed f has exactly d+1 maps and mass p_n. No exact finite-n minimizer assertion is made for n≥3.

Moreover, if H⊂F has pairwise Hamming distance at least two, then
\[
C(F\setminus H)=\bigcap_{f\in H}\left\{P\in\Delta_{n-1}^{\,n}:\sum_i P_{i,f(i)}\leq n-1\right\},
\quad \mathbb Q(C(F\setminus H))=1-|H|p_n.
\]
Thus a whole independent family of missing maps has additive exact probability deficit. The largest possible such H has n^{n-1} elements, as deletion of any one coordinate is injective and the code defined by the sum of the n output labels modulo n being zero attains this bound.

## 2. Background formulas

Identify the product simplex with coordinates omitting one entry in every row. The deterministic map vertices are integer vectors in these coordinates. For a normalized uniform row p, use q_j=r p_j, r=Σq_j. The absolute Jacobian is r^{n-1}. The original cube imposes 0<r<1/max_j p_j. Thus the row density in simplex coordinates is
\[
{1\over n(\max_j p_j)^n}.
\]
Consequently the product density is
\[
\rho(P)=n^{-n}\prod_i(\max_j P_{ij})^{-n}.
\]
In particular it is continuous, bounded and strictly positive on the closed product simplex, and polytope boundaries of dimension below d have mass zero. These are antecedent facts, included to make the proof self-contained and fix the source's law; a uniform simplex row is a different law.

The omitted-map inequality already established in the cited prior is easily seen by setting a_i=1-P_{i,f(i)}. If a coupling avoids f, at least one row differs from f at each outcome, forcing Σa_i≥1. Conversely, on a probability circle of circumference one take measurable sets E_i of length a_i by placing intervals end-to-end modulo one. Their union covers the circle when Σa_i≥1. In row i set the output to f(i) outside E_i and otherwise select an output j≠f(i) with conditional probabilities P_ij/a_i using independent additional randomization. Zero-length events require no conditional assignment. This gives the desired row marginals and avoids the excluded map. The strict removed cap therefore has probability p_n; the hyperplane boundary has zero probability.

The closed cap has a particularly simple support: the convex hull of the Hamming-one neighborhood of f including f itself. Indeed, in coordinates x_ij=P_ij for j≠f(i) it is the ordinary simplex x≥0, Σx≤1, with vertices 0 and the d unit vectors. Its mass is p_n.

For reference, the earlier finite-dimensional threshold is also immediate: positive mass holds iff C(G) has full affine dimension d; hence at least d+1 maps are necessary and the cap example attains that number. If the affine span is deficient, some linear functional Σa_ijP_ij=b is constant on C(G) but nonconstant on the product simplex. Some row r has nonconstant coefficients. For any fixed choices of the other n−1 outputs, at most n−1 row-r choices satisfy the equation. Hence |G|≤(n−1)n^{n−1}, attained by forbidding a single output in one row. If n≥3, equality implies the row-r coefficients have a unique repeated value of multiplicity n−1. Since every fixed choice of the other outputs must give n−1 solutions, they must all require that same value, so all other rows have constant coefficients and the entire family is the single forbidden-row-output example. At n=2 every two-vertex subset of the square has dimension one and zero mass, including the two diagonal pairs. The maximum proper probability is 1−p_n by monotonicity and the one-omission identity. For n=2, each independent deficit is continuous and symmetric around 1/2, and so p_2=1/2. Each of the four three-vertex supports has mass 1/2; the least positive and greatest proper mass coincide. No claim of novelty for these thresholds or equality cases.

## 3. Sharp large-n rare-corner mass

Put m=n−1. In one row the deficit A has distribution S/(U+S), where U is uniform on (0,1) and independent of S, the sum of m independent such uniforms. When 0≤a≤1/2, write z=a/(1−a)≤1. For u∈(0,1), the event S≤uz is an m-dimensional simplex contained in the unit cube, of volume (uz)^m/m!. Integrating over u gives the exact formula
\[
\mathbb P(A\le a)={1\over n!}\left({a\over1-a}\right)^{n-1},
\qquad
f_A(a)={n-1\over n!}a^{n-2}(1-a)^{-n}.
\]

The A_i are independent across rows. Split p_n into the part with every A_i≤1/2 and its complement. For the first part, integration over a_i≥0, Σa_i<1 and max a_i≤1/2 gives exactly
\[
{n^{-n}\over d!}\mathbb E\left[\prod_i(1-B_i)^{-n}\mathbf1_{\{M\le1/2\}}\right],
\]
where (B_1,...,B_n,B_0) is Dirichlet(m,...,m,1), B_0=1−ΣB_i and M=max B_i. Indeed the unweighted monomial integral is Γ(m)^n/Γ(d+1), and multiplying by [(n−1)/n!]^n yields n^{-n}/d!.

Set S_0=ΣB_i. Then E B_0=1/(d+1), so n(1−S_0)→0 in probability. Next
\[
\mathbb E[n\sum_iB_i^2]
={n^2m(m+1)\over(d+1)(d+2)}\to1.
\]
Cauchy gives nΣB_i²≥S_0². Since S_0²→1 in expectation, their nonnegative difference goes to zero in L¹. In particular nΣB_i²→1 in probability.

Each marginal B_i has the beta law with integer parameters m and d+1−m. Equivalently it is the m-th order statistic of d independent uniforms, so for t∈[0,1]
\[
\mathbb P(B_i>t)=\mathbb P(\operatorname{Bin}(d,t)\le m-1).
\]
For t≥2/n one has dt≥2m, and the standard binomial Chernoff bound gives probability at most exp(−dt/8). Taking the union bound,
\[
\mathbb P(M>t)\le n e^{-dt/8}\quad(t\ge2/n).
\]
Thus M≤2/n with probability tending to one. On this event, for n sufficiently large Taylor's theorem uniformly yields
\[
-n\sum_i\log(1-B_i)
=nS_0+{n\over2}\sum_iB_i^2+O(n\sum_iB_i^3)
=nS_0+{n\over2}\sum_iB_i^2+O(nM^2).
\]
The error goes to zero because ΣB_i≤1 and M≤2/n. Therefore subtracting n from the logarithm leaves a random variable tending to 1/2 in probability.

This convergence also holds at the level of the weighted integral, which is important because the density is not bounded uniformly in n. For 0≤b≤1/2, the Taylor series gives −log(1−b)≤b+b². On M≤1/2 we therefore have
\[
e^{-n}\prod_i(1-B_i)^{-n}\le e^{nM},
\]
using n(S_0−1)≤0 and ΣB_i²≤MΣB_i≤M. On M≤2/n this is bounded by e², so bounded convergence in probability gives the limit e^{1/2} for its expectation there. On 2/n<M≤1/2, the expectation of e^{nM} is bounded by
\[
e^2\mathbb P(M>2/n)+\int_{2/n}^{1/2}n e^{nt}\mathbb P(M>t)\,dt.
\]
The displayed union-Chernoff estimate bounds this by
\[
ne^{2-d/(4n)}
+n^2\int_{2/n}^{1/2}e^{-(d/8-n)t}\,dt=o(1).
\]
The first term tends to zero exponentially in n and so does the second by extending the integral to infinity for n>9. Hence
\[
\mathbb E\left[e^{-n}\prod_i(1-B_i)^{-n}
\mathbf1_{\{M\le1/2\}}\right]\to e^{1/2}.
\]

It remains to bound the part in which some A_i>1/2. By a union bound and independence, it is at most n times the probability that the other n−1 deficits sum to less than 1/2. For nonnegative a_i with this sum bound, each is at most 1/2 and \prod_i(1-a_i)≥1−Σa_i≥1/2. Inserting the exact density and bounding its denominator product by 2^n yields
\[
\mathbb P\left(\sum_{i=1}^{n-1}A_i<1/2\right)
\le {2^n n^{-(n-1)}2^{-(n-1)^2}\over[(n-1)^2]!}.
\]
Here the monomial Dirichlet integral scales by (1/2)^{(n−1)^2}. The ratio of n times this bound to e^{n+1/2}n^{-n}/d! goes to zero: d−(n−1)^2=n−1, so the factorial ratio is at most d^{n−1}, and the logarithm of the ratio is at most −(log 2)n²+O(n log n). The asymptotic for p_n follows.

## 4. The least positive support-polytope mass

Fix any G with positive mass. Its full affine span contains a d-simplex T formed by d+1 affinely independent deterministic map vertices v_{f_0},...,v_{f_d}. In the omitted-entry coordinates its determinant is a nonzero integer, so |T|≥1/d!. This determinant estimate holds even if f_0 is far from every other vertex; it does not assume a corner simplex.

A uniform point P of T has barycentric coordinates Λ=(Λ_0,...,Λ_d) with Dirichlet(1,...,1) law. For each row choose any modal output g(i) so P_{i,g(i)}=max_j P_ij. In a tie, choose the smallest label; the following inequality does not depend on this choice. Define a_i=1−P_{i,g(i)}, A=Σa_i. Then
\[
A=\sum_{\ell=0}^d\Lambda_\ell\,d_H(f_\ell,g)
\ \ge\ 1-\max_\ell\Lambda_\ell.
\]
Indeed all the f_\ell are distinct, and at most one equals g; every remaining term has distance at least one.

The density estimate −log(1−a_i)≥a_i+a_i²/2 and Cauchy give
\[
\rho(P)\ge n^{-n}\exp\left(nA+\frac12A^2\right).
\]
If M_\Lambda=max Λ_\ell≤b, this is at least n^{-n}\exp(n(1-b)+(1-b)^2/2). Each barycentric marginal has beta(1,d) law. Let b=3log(d+1)/d. For sufficiently large n, b<1; the union bound gives
\[
\mathbb P(M_\Lambda>b)\le(d+1)(1-b)^d\le(d+1)^{-2}.
\]
Moreover nb→0. Integrating the density over T gives, uniformly in all possible choices of G,
\[
\mathbb Q(C(G))\ge\mathbb Q(T)
\ge {n^{-n}\over d!}(1-(d+1)^{-2})
\exp\left(n(1-b)+(1-b)^2/2\right)
\sim {e^{n+1/2}n^{-n}\over d!}
\]
where the asymptotic applies to the explicit lower bound. There are finitely many G for each n, so the minimum among positive masses exists. The corner simplex from Section 2 has mass p_n, furnishing the matching upper bound. This completes the sharp uniform asymptotic. This argument does not conclude that the corner simplex is the exact minimizer at each n.

## 5. Independent missing maps: exact simultaneous truncations

For f∈F let L_f(P)=Σ_iP_{i,f(i)}. At a product-simplex vertex v_g, L_f(v_g)=n−d_H(f,g). The cut L_f≤n−1 removes only v_f among the original vertices. Each original edge from v_f is obtained by changing one row's chosen output, so its opposite endpoint lies on the cut hyperplane. Thus a single truncation at v_f creates no new vertices. The argument below also handles simultaneous truncations, where it is necessary to check that edges previously introduced by other cuts do not create new crossing points.

Enumerate H={f_1,...,f_s}. Start with the full product simplex K_0. Suppose inductively K_{j-1} has exactly the original vertices other than v_{f_h} for h<j, and equals the intersection of the previous halfspaces with the full product simplex. The new vertex v=v_{f_j} strictly satisfies every previous inequality, since d_H(f_j,f_h)≥2. Hence near v the earlier constraints are inactive, and the tangent cone is the original product-simplex tangent cone. Its extreme rays are precisely the original edge directions from v. Every original neighbor of v remains a vertex of K_{j-1}, because it is not among the omitted maps and all its previous constraints are satisfied. The original edge segment to that neighbor is therefore retained. Each ray terminates at that original neighbor, as the product-simplex inequalities forbid longer extension. Hence the incident edges of K_{j-1} at v are exactly the original ones.

A vertex of a polytope intersected with a halfspace is an original retained vertex or lies where the cutting hyperplane intersects an original edge. For completeness, a new vertex belongs to the relative interior of its smallest face of the old polytope; if that face has dimension at least two then intersecting with a single hyperplane leaves a line segment through the point, contradicting extremality. Here every edge crossing the new cut is incident to the only removed vertex v; its retained endpoint already lies on the cutting hyperplane. No new vertices are created. The induction proves the claimed simultaneous-cut identity. The remaining vertex set is nonempty for n≥2 because no independent set can exhaust the full product graph.

For distinct f,g∈H,
\[
L_f(P)+L_g(P)\le 2n-d_H(f,g)\le 2n-2.
\]
This follows row by row: when f(i)≠g(i) the two entries sum to at most one, and otherwise twice one entry is at most two. Thus the strict omitted caps L_f>n−1 are pairwise disjoint. Their boundaries have zero Q-mass. Every cap has the same probability p_n, yielding the exact additive identity.

For n=2 the maximum independent family has two diagonal vertices. Its complement is the other diagonal, of zero mass, agreeing with 1−2p_2=0. For larger n the formula applies regardless of the size or combinatorial structure of H, provided the stated minimum Hamming distance holds. No similar additivity claim is made for adjacent missing maps.

## 6. Verification and limitations

All proof ingredients given explicitly above are elementary change of variables, product-simplex geometry, beta and Dirichlet integrals, integer determinants, and a binomial Chernoff estimate. The original finite-cardinality thresholds and density are prior results, not additional independent discoveries. The exact rare-corner prefactor and the uniform minimum-positive-mass asymptotic concern n→∞, not an algorithm for mapping supports to arbitrary prescribed coalescence counts.

The internal repository was searched for the exact primary arXiv identifier with no result, and broad indexed literature search was performed. The direct WRS search found the exact earlier work of He cited above; The subsequent direct full-text review of He's prior did not identify the rare-corner asymptotic, minimum-positive-mass theorem, or Hamming-separated additive truncation extension. Two independent internal mathematical reviews passed the distinct results. Priority remains provisional and further external literature review is welcome.
