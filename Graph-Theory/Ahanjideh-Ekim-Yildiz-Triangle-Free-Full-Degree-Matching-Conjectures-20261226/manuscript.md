# Triangle-free graphs with bounded maximum degree and matching number: the full extremal formula

Research manuscript, December 26, 2026. The proof has passed two independent mathematical reconstructions and an additional director audit. It is not formally machine-verified or externally peer-reviewed; priority remains provisional.

## Abstract

We establish the conjectured exact maximum number of edges of a triangle-free graph with bounded maximum degree d and bounded matching number m. The key observation is that a potential counterexample has small total degree deficiency, which forces the multiset common-neighbor condition D4 of the strong Brandt–Thomassé theorem. A maximal triangle-free extension is therefore an Andrásfai or Vega blow-up. Weighted independence counting excludes Vega graphs and all larger Andrásfai blow-ups (including the delicate endpoint equality), and a five-class degree-deficiency calculation yields the sharp upper bound for subgraphs of C5 blow-ups. Combined with existing extremal component constructions and a knapsack exchange, this proves Conjectures 6.1 and 6.4 of Ahanjideh, Ekim and Yıldız. The same bound also determines the odd-degree Z(d) parameter for all d≥9 by a short argument; the overlapping previously announced proof of Conjecture 6.5 is credited.

## 1. Primary sources, exact statement and relation to prior work

Milad Ahanjideh, Tınaz Ekim, Mehmet Akif Yıldız, Maximum size of a triangle-free graph with bounded maximum degree and matching number, arXiv:2207.02271v1, https://arxiv.org/pdf/2207.02271, §6 Conjectures 6.1, 6.4, 6.5. Published J. Combin. Optim. 47 (2024), article DOI 10.1007/s10878-024-01123-z.

Define f_Δ(d,m)=max{|E(G)|: G triangle-free simple finite, Δ(G)≤d, ν(G)≤m}. Write Z(d) for the smallest matching number of a triangle-free factor-critical d-regular graph if d even, or an almost d-regular one (exactly one vertex has degree d−1, all others d) if d odd, as in the source Definition 4.2. Lemma 4.7 in the cited exact v1 gives Z(d)=floor(5d/4) for even d and Z(d)≤floor(5(d+1)/4) for odd d. Lemma 4.6 gives Z(d)≥d+1 for d≥4 and the small values. Conjecture 6.1 is the intermediate range formula f_Δ(d,i)=di+i−d+1 for 7≤d<i<Z(d). The full conjecture 6.4 is

  m=kZ(d)+r, 0≤r<Z(d),
  f_Δ(d,m)=dm + k floor(d/2) + (r−d+1)_+,

where t_+=max(t,0). We prove both exact formulas for all d≥2 and m≥0.

Follow-up Ali Erdem Banak, Tınaz Ekim and Z. Caner Taşkın, Constructing extremal triangle-free graphs using integer programming, arXiv:2304.01729, https://arxiv.org/pdf/2304.01729, proves the intermediate conjecture for d=7,8,9,10 by computational search and provides a general lower construction in Proposition 4.1. We use that prior construction, not claim it as our own.

The proof invokes Tomasz Łuczak, Joanna Polcyn, Christian Reiher, Strong Brandt–Thomassé Theorems, arXiv:2406.10745v1, https://arxiv.org/pdf/2406.10745, Theorem 1.2, which states that any maximal triangle-free graph satisfying D4 is a blow-up of an Andrásfai or Vega graph. This is a deep prior structural theorem and is explicitly credited; our contribution is the degree-deficiency route to its hypotheses and exact extremal analysis afterward.

A conventional literature search dated 2026-12-26 located the original source, the integer-programming follow-up and seminar materials, but no complete published proof of Conjectures 6.1 and 6.4. TruReTuring publicly reports the proof of Conjecture 6.5 for odd d≥21 at https://www.trureturing.org/research/ahanjideh-ekim-yildiz-2022-z-of-d-conjecture-6-5/; this is overlapping prior and credited. The present paper does not claim first resolution of Conjecture 6.5 in that range. The odd intermediate cases and entire f_Δ formula are distinct from that Z-only claim. The literature search is not exhaustive; no first-priority claim is made.

## 2. Main degree-deficiency lemma

**Lemma.** Let d≥7 and n odd with

  2d+3≤n≤2 floor(5(d+1)/4)−1 if d odd,
  2d+3≤n≤2 floor(5d/4)−1 if d even.

If G is a nonbipartite triangle-free graph on n vertices with Δ(G)≤d, then

  D:=Σ_{x∈V(G)}(d−deg_G(x)) ≥ 3d−n−1.                (1)

Equivalently, writing n=2i+1,

  e(G)≤di+i−d+1.                                    (2)

We stress that the upper bound uses only nonbipartiteness and the stated order range; no factor-critical premise is needed. The hypothesized order range is broader than the original intermediate i<Z(d) when the known upper bound on Z is not yet attained.

Throughout its proof suppose toward contradiction that D<M−1 with M=3d−n. Here M≥2 for all d≥7 and the given n; since D≡nd≡d mod2 and M−1≡d mod2, the strict counterexample condition strengthens to D≤M−3. The order bound implies n≤(5d+3)/2, hence T=5d−2n≥−3. Every degree is at least d−D>0 (in fact d−D>n−2d+1). Let H be any maximal triangle-free supergraph of G on the same vertices; H is nonbipartite.

## 3. Strong structure from small total deficiency

Recall property D4 in the 2024 structural source: for each m≤4 (or m=2,3,4 suffices), every list of 3m vertices, with repetitions allowed, has m+1 list entries with a common neighbor. The list entries need not be distinct. We prove this property for G for every m≥1. If some vertex occurs at least m+1 times, any of its positive-degree neighbors is a common neighbor for those entries. Otherwise every vertex occurs at most m times, so

  Σ_{entries x} deg_G(x)
      =3md−Σ_{entries x}(d−deg_G(x))
      ≥3md−mD > mn,

using D<M. Averaging over all n vertices therefore gives a vertex adjacent to at least m+1 entries. Thus G satisfies D4, and the property persists under passing to H. By Łuczak–Polcyn–Reiher Theorem 1.2, H is a blow-up of either an Andrásfai graph Γ_k or a Vega graph. Blow-up classes are nonempty independent sets with all edges prescribed by the base graph.

For use below, if S is any finite vertex configuration in H with nonnegative weights w(x)≥0 and weighted independence number a_w, every neighborhood of H intersects S in an independent set, so

  Σ_{x∈S} w(x) deg_H(x) ≤ n a_w.                    (3)

Also deg_H≥deg_G, and if max w≤b, the left side is at least d Σw−bD. For configurations in H rather than G, no maximum degree bound on H is used.

### 3.1. Exclude Vega graphs

The structural source explicitly notes all Vega graphs contain the Mycielski–Grötzsch graph Υ; hence every Vega blow-up contains it. Use its usual description: outer vertices a_0,...,a_4 form C5; clones b_i adjacent to outer a_{i−1},a_{i+1}; all b_i mutually independent; apex c adjacent to all b_i and no a_i. Give weight 3 to each a_i, weight 2 to each b_i, and weight 3 to c. Total weight is 28 and every independent set has weight at most 10:
- If it contains c, it contains no clones and at most two outer vertices, weight≤9.
- With no c and no outer vertex it has at most all five clones, weight≤10.
- With one outer vertex, it can include at most three clones, weight≤9.
- With two nonadjacent outer vertices, their clone-neighbor sets have union size three (each set size two with one intersection), allowing at most two clones, weight≤10.
No independent set contains three outer vertices.

Apply (3) with b=3 to get 28d−3D≤10n, hence D≥(28d−10n)/3. This exceeds M−1 because

  (28d−10n)/3−(3d−n−1)=(19d−7n+3)/3
                                  ≥(d−5)/2>0,

using n≤(5d+3)/2 and d≥7. Contradiction. Hence H cannot be Vega.

### 3.2. Exclude Andrásfai graphs of order at least eight

The Andrásfai graph Γ_k has vertex set Z/(3k−1) with neighbors given by differences k,k+1,...,2k−1. Γ_1=K2, Γ_2=C5, Γ_3=M8 (the eight-cycle with opposite chords). Every Γ_k with k≥3 contains an induced Γ_3, as also illustrated in the structural source Figure 3.3(a). Explicitly choose the vertices in cyclic order

  0,1,k−1,k,k+1,2k−1,2k,2k+1.

Their eight positive circular gaps are 1,k−2,1,1,k−2,1,1,k−2. Sums of one or two consecutive gaps are≤k−1, three or four lie in [k,2k−1], and five-gap sums are complements of three-gap sums. Thus the chosen vertices induce Γ_3. This verification holds for k=3 as well.

M8 has independence number 3: for the 8-cycle alone an independent set of size four must be one of the two alternating sets; each contains opposite vertices, hence an M8 edge. Therefore any M8 in H, with unit weights, yields 8d−D≤3n, or

  D≥8d−3n=(M−1)+(T+1).                            (4)

If T≥−1, this contradicts D<M−1. The only other possibility in the stated ranges is T=−3: T is even for even d and odd for odd d; the even n-bound gives T≥2; for odd d the only negative possibilities are −1,−3. In the latter case (4) and parity D≤M−3 force exact equality

  D=8d−3n=M−3.                                     (5)

Here d must have the form d=4r+3 (r integer≥1), n=10r+9, D=2r−3. If d=7 (r=1), this is negative, impossible. Thus r≥2 and D>0.

Under equality (5), for every selected M8 configuration of H all inequalities
  3n ≥ Σ_{x∈M8} deg_H(x) ≥ Σ_{x∈M8}deg_G(x) ≥8d−D=3n
are equalities. In particular all positive-deficiency vertices of G belong to every M8 in H (otherwise the final inequality is strict). Also the degrees of G and H are equal at every vertex in any such configuration.

If H is a blow-up of Γ_k for k>3, use the cyclic translations of the explicit eight-vertex Γ_3 subgraph. Because 3k−1>8, for each base vertex some translated configuration omits it, and the blow-up admits a corresponding M8 using one vertex from each selected class. Thus every vertex of H is avoidable by some M8. This contradicts D>0. Therefore H must be a blow-up of Γ_3=M8.

Write its eight class sizes A_0,...,A_7 in eight-cycle order, where adjacency is differences ±1,4 (isomorphic to circular Γ_3 by multiplication by 3 mod8). Every vertex occurs in an M8 obtained by choosing one representative per class. Equality in average degrees for each such representative selection implies deg_G(x)=deg_H(x) for every x. Since G⊂H, we have G=H. Put δ_i=d−(A_{i−1}+A_{i+1}+A_{i+4})≥0, the deficiency of each vertex in class i. The sum of deficiencies over a representative tuple is 8d−3n=D, hence Σδ_i=D, whereas total graph deficiency is Σ A_i δ_i=D. Consequently any δ_i>0 requires A_i=1.

Now solve the 8-cycle-plus-opposite adjacency linear system. The inverse adjacency row is
  (2,2,−1,−1,−1,−1,−1,2)/3
and its cyclic translates. This follows by multiplying by the adjacency matrix: each row convolution with neighbors ±1,4 equals the Kronecker delta, as can be checked for the eight positions. Each inverse row sums to 1/3 and its coefficients are at most 2/3. Since the right side is d−δ_i, every class size satisfies

  A_i ≥ d/3−(2/3)Σδ_i = (d−2D)/3 =3,

where d=4r+3 and D=2r−3. No class is a singleton, contradicting D>0. This excludes all k≥3 including the endpoint.

Since Γ_1 is bipartite and H is nonbipartite, only Γ_2=C5 remains. Thus G is a subgraph of a C5 blow-up with five positive class sizes.

## 4. Exact deficiency bound in C5 blow-ups

Write a_i≥1 for the five class sizes, indexed modulo five. Let

  t_i = d−a_{i−1}−a_{i+1},  P=Σ (t_i)_+,  T=Σt_i=5d−2n.

Every vertex in class i has degree at most min(d,a_{i−1}+a_{i+1}). Therefore

  D≥Σ_i a_i (t_i)_+.                               (6)

The class sizes obey the exact relation

  a_i=M−t_{i−1}−t_i−t_{i+1},   M=3d−n.             (7)

One way to verify it is to replace each t by d minus the two adjacent class sizes; the right side becomes −n+a_{i−2}+a_{i−1}+2a_i+a_{i+1}+a_{i+2}=a_i. Thus a_i≥max(1,M−P).

If P>0, combine this with (6):

  D≥P max(1,M−P)≥M−1.

The last inequality follows immediately if P≥M−1. Otherwise P is an integer in [1,M−2], and P(M−P)≥M−1 by the concave quadratic's minimum at the endpoints of [1,M−1]. This contradicts the assumed counterexample.

It remains to handle P=0, so all t_i≤0. Since d,n are integers and given the order bound, T can only be −1 or −3 in this case (even d has T≥2, odd d gives T odd). Put r_i=−t_i≥0; their sum is 1 or 3. Then (7) says a_i=M+r_{i−1}+r_i+r_{i+1}≥M. The complete blow-up H has per-vertex degree d+r_i in class i. Regard G as obtained by deleting edges of H. Let m_i be the count of deletion incidences at class i, so its total deficiency in G is D_i=m_i−a_i r_i≥0 (since every vertex has degree at most d).

Call classes with r_i>0 excess classes. If one excess class i has no adjacent excess class on the five-cycle, every edge deleted at i has its other endpoint in a nonexcess class. Thus D≥m_i≥a_i r_i≥M: all such incidences at the normal endpoints contribute to their deficiencies.

If there is no isolated excess class, the only possibilities with Σr_i=3 are a connected pair of adjacent excess classes with values (2,1), or a path of three consecutive excess classes each with value 1. Their induced excess graph is bipartite, with sides L,R. Write R_L=Σ_{i∈L} a_i r_i, R_R similarly, and D_L,D_R for deficiency sums. Let e_L,e_R count edges deleted between classes in L,R respectively and nonexcess classes. Deleted edges with both endpoints excess contribute once to each side, so

  e_L−e_R=(R_L+D_L)−(R_R+D_R).

Consequently |R_L−R_R|≤e_L+e_R+D_L+D_R≤D, because the external deleted edges count once toward deficiencies at nonexcess endpoints (disjoint from D_L+D_R).

For a pair of adjacent excess classes with values (2,1), relation (7) gives both sizes M+3. The imbalance equals M+3. For three consecutive excess classes with values all 1, their two end classes have sizes M+2, the middle size M+3, and the path's bipartition imbalance is 2(M+2)−(M+3)=M+1. Either gives D≥M, again impossible. The remaining pattern Σr=1 has an isolated excess class handled earlier. This exhausts P=0.

Thus every possible H is ruled out, proving the lemma and the exact upper bound (2).

## 5. Complete intermediate and full extremal formulas

### 5.1. Conjecture 6.1

Use the prior structural lemma of Ahanjideh–Ekim–Yıldız, Corollary 3.5 and Lemma 4.5, restated in their subsequent Lemma 4.9/Model 1: an extremal graph has a decomposition into d-stars and factor-critical triangle-free components with matching sizes j between d and Z(d). For fixed m=i with d<i<Z(d), at most one non-star component can occur, since each uses at least d matching units and Z(d)<2d. If none, the size is at most di. Otherwise let j be the matching size of the factor-critical component. It has 2j+1 vertices and is nonbipartite (any nontrivial factor-critical bipartite graph is impossible, since removing vertices from each of its two sides would require inconsistent part balance). For j=d use the prior exact formula d²+1. For d<j≤i<Z(d), the order hypothesis of our lemma holds by source Lemma 4.7. Thus in either case its edge count is at most dj+j−d+1. The stars contribute at most d(i−j), giving total at most di+j−d+1≤di+i−d+1.

The matching lower bound is due to the follow-up paper arXiv:2304.01729 Proposition 4.1. For self-containedness write i=d+t, 0<t<Z(d)−d. Start from K_{d+t,d+t}, distinguish d−1 vertices F on each side (the two F classes), and t+1 vertices H on each side. Between the F classes remove t disjoint perfect matchings; remove all edges between the H classes; add one new vertex v joined to both H classes. The resulting graph is triangle-free: deleting v leaves bipartite, and its H-neighborhood is independent. Each old vertex has degree d, and v degree 2t+2≤d by the range t≤floor(5(d+1)/4)−d−1 and d≥7. Its order is 2i+1 so ν≤i without needing an explicit perfect matching. Count degrees to get e=di+t+1=di+i−d+1. Hence f_Δ(d,i)=di+i−d+1, the full Conjecture 6.1.

### 5.2. Conjecture 6.4

For m=0 there are no edges. For 0<m<d, the exact value f_Δ(d,m)=dm is the original source Theorem 3.3, with m disjoint d-stars attaining it. These cases agree with the asserted formula; in what follows m≥d.

Using the source's Lemma 4.9/Model 1, after subtracting dm base edges the extremal problem is unbounded integer knapsack with items j=d,...,Z(d), size j, profit j−d+1 if j<Z(d) and R=floor(d/2) if j=Z(d). Unused units are filled by d-stars of zero extra profit. The end-item values f_Δ(d,d)=d²+1 and f_Δ(d,Z)=dZ+R are prior Theorems 3.4 and 4.8. For d≤6 the original source already gives the full formula. For d≥7, we now show the maximum profit is obtained by maximal reservation of Z items and at most one intermediate item.

Write Z=Z(d). We have Z≤d+R−1. For d≥8 this follows from Lemma 4.7: for even d the bound floor(5d/4) suffices; for odd d≥9, floor(5(d+1)/4)≤d+floor(d/2)−1 by integer comparison (if d=4s+1, s≥2, compare 5s+2 with 6s; if d=4s+3, s≥2, compare 5s+5 with 6s+3). For d=7, Z(7)=9 is known from the integer-programming follow-up. Thus R≥Z−d+1 and Z<2d.

Take any two intermediate items a,b∈[d,Z−1]; their total size exceeds Z. Replace by a single Z item, and when s=a+b−Z≥d include one intermediate item of size s (which is <Z because a,b<Z). If s≥d the profit difference is R+d−Z−1≥0. If s<d, simply omit the remainder into stars; old profit a+b−2d+2≤Z−d+1≤R, so replacement does not lower profit. In both cases total size stays feasible; number of intermediate items decreases and number of Z items increases. Iterating yields an optimum with at most one intermediate item. 

Writing m=kZ+r, 0≤r<Z, if such a solution has fewer than k Z items, replace its possible intermediate by one Z item (or add one if none), feasible since remaining capacity is ≥Z before retaining an intermediate. Profit does not decrease since R≥Z−d+1> j−d+1 for j<Z. Continue to k Z items. The remainder r permits one intermediate item r when r≥d, profit r−d+1; otherwise none fits. Therefore exactly

  f_Δ(d,m)=dm + k floor(d/2) + max(0,r−d+1),

as asserted in Conjecture 6.4, including all large m. The proof also provides the constructive extremal decomposition in terms of known Z(d) components and prior B_{d,i} lower constructions. We do not claim every extremal graph has that decomposition, only existence of one.

### 5.3. Numerical Z(d) and priority attribution

For odd d≥9 the degree-deficiency lemma forces Z(d)=floor(5(d+1)/4). In fact source Lemma 4.6 implies any candidate realizing Z has matching number j≥d+1. If j<floor(5(d+1)/4), its order n fits our lemma, which gives total deficiency D≥3d−n−1≥(d−5)/2≥2. But by definition an almost d-regular factor-critical graph has deficiency exactly 1. Contradiction. Lemma 4.7 supplies the opposite inequality. For d=7, follow-up source reports Z(7)=9, for d in {2,3,4,5,6} original Lemmas 4.6–4.7 give the known values. For even d all values floor(5d/4) are prior.

As stated above, TruReTuring's public proof covers original Conjecture 6.5 (odd d≥21) already, and earlier IP computations include several odd small degrees. Our argument is an independent unified deduction for all odd d≥9, not a first claim on their established range. We make no independent priority assertion for any individual small degree. The main contribution is the complete edge-count formula f_Δ and general degree-deficiency structural argument, distinct from computing Z alone.

## 6. Verification and limitations

This manuscript gives exact finite graph inequalities, uses no computational assumption or solver. The deep structural theorem and prior factor-critical decomposition/lower constructions are cited explicitly and are dependencies. The source future hypotheses on arbitrary triangle-forbidden subfamilies or connected extremizers are not addressed. We establish the full Conjectures 6.1 and 6.4 as stated and recover known Z values with the credit noted.

Independent internal reconstructions checked the multiset D4 property, the precise structural theorem, the weighted independence numbers, the M8 equality and inverse adjacency argument, the C5 deficiency cases, the extremal component reduction, lower construction, and knapsack calculation. These checks are not external peer review; the paper relies on the cited structural results and is not fully formalized. Priority remains provisional.

## References

1. M. Ahanjideh, T. Ekim, M. A. Yıldız, *Maximum size of a triangle-free graph with bounded maximum degree and matching number*, Journal of Combinatorial Optimization **47** (2024), DOI: [10.1007/s10878-024-01123-z](https://doi.org/10.1007/s10878-024-01123-z); [arXiv:2207.02271](https://arxiv.org/abs/2207.02271).
2. A. E. Banak, T. Ekim, Z. C. Taşkın, *Constructing extremal triangle-free graphs using integer programming*, [arXiv:2304.01729](https://arxiv.org/abs/2304.01729).
3. T. Łuczak, J. Polcyn, C. Reiher, *Strong Brandt–Thomassé Theorems*, [arXiv:2406.10745](https://arxiv.org/abs/2406.10745), Theorem 1.2.
4. TruReTuring, *Z(d) conjecture 6.5*, [public proof for odd d≥21](https://www.trureturing.org/research/ahanjideh-ekim-yildiz-2022-z-of-d-conjecture-6-5/), accessed 2026-12-26.
