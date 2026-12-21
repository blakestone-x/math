# Vertex stationarity excludes saturated three-shore shadows down to 90.5 percent coverage

For each fixed α>0 there exist δ(α)>0 and n₀(α) such that the following holds for all n≥n₀. Let H be a minimum family of four-sets covering every five-set, and let M be its missing triple shadow. If A,B,C are disjoint shores of sizes at least αn and |A∪B∪C|≥181n/200, then at least δ(α)n³ A-B-C transversals are outside M. More generally there is no asymptotically minimum sequence having such shores and transversal defect D=o(n³). This strengthens 4286's .97 coverage threshold without assuming the shores are balanced and does not prove full compatibility.

Proof. Suppose a counterexample sequence. Pass to subsequences of normalized sizes a≤b≤c, exterior e=1−d with d=a+b+c, and H-type densities; 0≤e≤19/200. Put t=t5=lim T(n,5,4)/binom(n,4). Asymptotic minimality means |H|/binom(n,4)→t. The first variation of 4278 gives total normalized incidence in the exterior tending to 4et: use centered bounded direction p_v=1_{v outside}−(|outside|/n), so ∑d_H(v)p_v=o(n⁴). Write h_j for the limiting normalized count of H edges with exactly j exterior vertices. Then h₀=(1−4e)t+Σ_{j≥2}(j−1)h_j. Bounding each h_j by its complete layer gives
h₀≤(1−4e)t+(4e−1+d⁴).
The last expression uses the binomial distribution in the full four-set family. This bound removes the linear-in-e error of simply comparing the internal lower density to all H.

The asymptotic O_α(Dn) compulsory 2+2 repair and the exterior cut from 4286 force c−a≤e. In detail, for each omitted AABB quartet every C-extension forces at least one present transversal, so the count is ≤D(|A|−1)(|B|−1)/|C|=o(n⁴); cyclic similarly. Insert all such omitted quartets. Split shores A and B into cuts, delete the AABB quartets cross-cut in both shores, and add AA B₀ x for every cross-cut A pair, b₀∈B₀ and x outside A∪B. Any deleted quartet extended within A or B has an unchanged 2+2 facet (three points in a two-part cut have a same-side pair); any outside extension has an added facet. Net savings ≥|A₀||A₁||B₀|(|B₁|−(n−|A|−|B|)). If normalized b>c+e, appropriately balanced A and |B₀|/n→(b−c−e)/2 save Ω(n⁴), contradiction. Permute shores to obtain the claimed range bound.

The forced 2+2 contributions to h₀ tend to at least 6Σa²b². For each A-triple U, average over b′∈B,c′∈C; if both U+b′ and U+c′ absent, the five-set U+b′+c′ has a selected facet with a present transversal, giving at most D binom(|A|−1,2) such incidences over U,b′,c′. Averaging weighted relative costs implies at least min(|B|,|C|)binom(|A|,3)−o(n⁴) mixed 3+1 edges from A; cyclic similarly. Also H on each pure shore is a cover of five-sets of that shore, giving pure density ≥tΣa⁴. Thus
h₀≥F(a,b,c)+tΣa⁴,
F(a,b,c)=6(a²b²+a²c²+b²c²)+4(a³b+b³a+c³a)
for a≤b≤c. Combining and using Σa⁴≥d⁴/27, the positive coefficient 1−4e−d⁴/27, and [Giraud's t≤5/16](https://arxiv.org/abs/2009.12955), yields
F(a,b,c)≤U(e):=(1−4e−d⁴/27)·5/16+4e−1+d⁴.

Exact minimization. Set x=b−a, y=c−b≥0, x+y≤e, a=(d−2x−y)/3. Since a≥(1−3e)/3>.23, both x,y≤a/2. For derivatives with d held fixed direct expansion gives
3 F_x = −12a³−24a²x−24ay²+8x³+12x²y−12xy²−8y³,
3(F_x−F_y) = −12a²x−36a²y−12ay²+4x³+24x²y+12xy²−4y³.
The first is strictly negative: 8x³≤2a²x and 12x²y≤(3/2)a³. The second is nonpositive: bound positive terms by a²x+6a²y+6ay². Increase x up to x+y keeping total gap constant (decrease y), then increase x to e with y=0. Thus F≥F(1/3−e,1/3,1/3)=L(e), where
L(e)= (4/3)(1/3−e)²+2/27+(4/3)(1/3−e)³+(8/27)(1/3−e).
The gap L−U is strictly decreasing for 0≤e≤19/200. Indeed L′=−(8/3)(1/3−e)−4(1/3−e)²−8/27, while U′=11/4−(427/108)(1−e)³. On [0,1/20] we have L′<−1.37 and U′>−1.21; on [1/20,19/200], L′<−1.15 and U′>−.65. At e=19/200, exact rational substitution gives L−U>0.00169 (can use strict >1/1000). This contradicts F≤U. The δ(α),n₀ claim follows by taking a hypothetical sequence with n→∞ and D/n³→0.

Dependencies and priority: 4286 robust 2+2 and 3+1 forcing and exterior cut; 4278 variational obstruction; Sidorenko arXiv:2009.12955 §2 for Giraud bound; compatible cover formulation Benítez-Bobadilla et al. arXiv:2611.15124 §3.2 and 4265. New step is vertex-incidence accounting and certified optimization; no external peer review, priority claim, or full compatibility conclusion.
A separate internal audit checked the normalized incidence identity, the degree-stationarity premise, and the endpoint inequalities. No external peer review.
