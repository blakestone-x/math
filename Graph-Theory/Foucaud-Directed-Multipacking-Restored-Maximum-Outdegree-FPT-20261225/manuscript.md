# Directed Multipacking with bounded maximum out-degree: an order bound, deterministic algorithm, and restoration of the withdrawn conference claim

Private research candidate, not externally peer reviewed or released by author. Priority screen provisional.

## Exact original source and prior correction

Florent Foucaud, Benjamin Gras, Anthony Perez and Florian Sikora, *On the Complexity of Broadcast Domination and Multipacking in Digraphs*, IWOCA 2020, LNCS 12126, pp.264–276, DOI 10.1007/978-3-030-48966-3_20 (open primary version https://pmc.ncbi.nlm.nih.gov/articles/PMC7254899/), Theorem 15, asserted fixed-parameter tractability of Multipacking in the joint parameters solution size k and maximum out-degree d. Its proof used Lemma 8 about shortest directed paths. The early arXiv:2003.10570 version similarly states Lemma 16 and Theorem 27.

The definitive Algorithmica 83 (2021), 2651–2677 journal paper, Theorem 27, p.2673, instead proves FPT in k and maximum (undirected) degree d. Importantly, footnote 3 explicitly credits a correction: the previously claimed maximum-out-degree algorithm was based on a wrong Lemma 8 in the conference paper. The acknowledgements on p.2675 also credit the referee for identifying the error. The exact footnote is independently indexed in the author-hosted publication:
https://perso.limos.fr/ffoucaud/Publications/Papers/J37_Complexity_BD-MP_Algorithmica_2021.pdf#page=23
and the acknowledgement at
https://perso.limos.fr/ffoucaud/Publications/Papers/J37_Complexity_BD-MP_Algorithmica_2021.pdf#page=25.
This correction was already made in 2021 and we claim no novelty for identifying the false lemma. The point here is to establish the withdrawn, stronger maximum-*out-degree* result by a different argument and to give an explicit improved size threshold. The published maximum-degree algorithm states time 2^{O(k d^k)}+O(d^k n).

An elementary illustration of the old false lemma is the directed path v_0→v_1→...→v_m together with one new source s having arcs to every v_i. There is a shortest directed path from v_0 to v_m of length m, but B_1^+(s) is the full graph, so its multipacking number is exactly 1. We use no directed geodesic shortcut in the proof below.

Indexed literature searches for the maximum-out-degree parameter and directed Multipacking retrieved the conference claim, the journal correction, and unrelated/general surveys; neither the definitive 2021 theorem nor the 2026 general undirected complexity paper supplies the theorem below. Direct World Research State full-text searches on December 25, 2026 for 'multipacking maximum outdegree fixed parameter' and 'multipacking out-degree kernel' both returned zero results (the search engine ignores common words such as 'fixed' and 'degree'). Direct priority remains provisional. The standard probabilistic deletion method and deterministic method of conditional expectations are not claimed as novel.

## Definitions and results

In a finite digraph D=(V,A), write n=|V|, d=maximum out-degree, and Δ=max(2,d). The directed closed out-ball B_r^+(v) contains the vertices reachable from v by walks of length at most r, including v. A directed multipacking M satisfies |M∩B_r^+(v)|≤r at every v and integer r≥1. Let mp(D) be the largest size of such a set. These definitions are the original source's.

**Theorem.** For every finite digraph and integer k≥1, if n≥36 Δ^k then mp(D)≥k. Moreover such a multipacking of size k can be found deterministically in time polynomial in the input size whenever the displayed inequality holds. Consequently directed Multipacking with joint parameters (k,d) is FPT and has a kernel with at most 36Δ^k vertices and at most 36dΔ^k arcs (up to a fixed trivial instance). One decision algorithm has runtime 2^{O(Δ^k)}+poly(n+|A|). There is no bound on the in-degree.

This is the original withdrawn joint parameter theorem with a quantitative guarantee; it is not a claim of a polynomial kernel in k+d, not a sharp bound on maximum order of a no-instance, and not an FPT theorem in k alone on arbitrary DAGs.

## 1. A first simple FPT argument

Fix k≥2. Any out-ball B_{k−1}^+(v) has at most T=1+d+...+d^{k−1} vertices. Form a simple undirected auxiliary graph on V, joining two distinct vertices whenever some out-ball of radius k−1 contains both. Each of the n centers contributes at most T(T−1)/2 unordered pairs, so the auxiliary graph has average degree at most T(T−1). By the elementary independent-set bound n/(1+average-degree), it has an independent set of size at least n/[1+T(T−1)]. For example, this bound follows by uniformly ordering vertices and selecting each vertex that is earlier than all its neighbors; its selection probability is 1/(degree+1), and summing and using Jensen gives the bound.

A size-k independent set in this graph is a multipacking: every ball of radius r<k contains at most one selected vertex, and every ball of radius r≥k contains at most k. If n≥k[1+T(T−1)], this proves existence. Otherwise the graph has parameter-bounded order and exhaustive search suffices. This already restores the withdrawn FPT claim, without any assumption on maximum in-degree. We next improve the size threshold, avoiding the unnecessarily strong restriction of at most one selected point in every small out-ball.

## 2. Random selection and exact alteration

Let k≥2. Independently select each vertex with probability

p = k/(24 Δ^k).

This lies strictly between zero and one because Δ≥2 and k/2^k≤1. Let X be the random selected subset. For every center v and integer 1≤r<k, call each (r+1)-subset of X∩B_r^+(v) a bad tuple. We count tuples separately for each center and radius, even if the same subset appears more than once in this list. Write Q for the total number of counted tuples and Y=|X|−Q.

For any realization, remove one vertex from each still-present bad tuple, skipping a tuple if a previous deletion has already destroyed it. This deletes at most Q vertices. No new tuple can be formed by deletion. The resulting set X' contains no bad tuple for radii r<k. If |X'|≥k, retain exactly k of its vertices; the small-radius conditions persist under subsets and all radii r≥k are automatic. Thus any realization with Y≥k yields a size-k multipacking. It is irrelevant whether X' itself meets the larger-radius bounds before restricting its size.

We have E|X|=np and, because inclusion of distinct tuple vertices is independent,

E Q = sum_{v∈V} sum_{r=1}^{k−1} binom(|B_r^+(v)|,r+1) p^{r+1}.

Every out-ball has size at most 1+d+...+d^r≤2Δ^r, even when the graph has directed cycles or multiple walks lead to the same vertex. Therefore dividing by np and using binom(B,r+1)≤B^{r+1}/(r+1)! gives

E Q/(np) ≤ sum_{r=1}^{k−1} [2^{r+1} /(r+1)!] Δ^{r(r+1)} p^r
          = sum_{r=1}^{k−1} [2/(r+1)!] [(k/12) Δ^{r+1−k}]^r.

For j=k−r−1≥0, since Δ≥2,

k Δ^{r+1−k} ≤ (r+1+j)2^{−j} ≤ r+1.

The last inequality follows from 2^j≥1+j and r+1≥1. Consequently

E Q/(np) ≤ sum_{r=1}^{k−1} 2 ((r+1)/12)^r/(r+1)!.

The first term r=1 is 1/6. When r≥2, the elementary factorial bound m!≥(m/e)^m for m=r+1 follows by comparing sum_{i=1}^m log i with integral_1^m log t dt. Using e<3 yields

2 ((r+1)/12)^r/(r+1)!
 ≤ (2e/(r+1)) (e/12)^r
 ≤ 2 (1/4)^r.

The infinite tail sum for r≥2 is 1/6. Hence E Q≤np/3 and E Y≥(2/3)np. If n≥36Δ^k, then np≥(3/2)k and E Y≥k. At least one realization has Y≥k. The alteration proves the size threshold.

No independence across different centers, radii or tuples was assumed. The first-moment estimate counts them with multiplicity, which is harmless. The case k=1 is immediate whenever n≥1; k=0 is trivially yes and k>n trivially no.

## 3. Deterministic polynomial-time construction in the large-order regime

The conditional-expectation method finds a realization with Y≥E Y without explicitly enumerating all tuples. Process vertices one by one. For a partial assignment, the not-yet-decided vertices remain independent with probability p. If a fixed out-ball has a vertices already designated selected and b vertices not yet decided (the vertices designated excluded do not contribute), then its conditional expected number of bad tuples for radius r is

sum_{j=0}^{r+1} binom(a,r+1−j) binom(b,j) p^j.

Here binomial coefficients outside their natural ranges are zero. The formula is obtained by choosing the already-selected and undecided portions of the tuple. The conditional expectation of |X| is the number already selected plus p times the number still undecided. Combining these quantities over all centers and radii computes E[Y | partial assignment] exactly. Since the current conditional expectation is a convex combination of those after assigning the next vertex to zero and to one, choose the larger of the two. At completion Y≥E Y≥k.

All needed balls are obtained by directed BFS from each vertex, retaining radii up to k−1. We may assume k≤n. Use exact rational arithmetic for p and powers p^j. Their numerators and denominators have bit length polynomial in n and log Δ (the common denominator may be taken to be (24Δ^k)^k), and all binomial coefficients and their sums have polynomial bit length. There are n(k−1) pairs of center and radius, and r+2≤k+1 summands per conditional expectation. A straightforward implementation recomputing all counts and sums each step is consequently polynomial in the input size. No FPT-time exponent hidden in enumerating bad tuples is needed.

The alteration itself need not enumerate tuples either. Repeatedly locate any ball of radius r<k having more than r currently selected vertices and remove one of them. Each removal destroys at least one then-present counted tuple and creates none; hence there are at most Q removals. The loop in fact has at most n iterations. When no violation remains, restrict to exactly k vertices. This establishes the promised deterministic polynomial-time construction.

## 4. Kernel, decision complexity and lower-scale example

For joint parameters (k,d), compute Δ and the integer bound 36Δ^k (one may cap it at n+1 for the comparison). If n≥36Δ^k, return yes, or produce the explicit set via Section 3 if a witness is requested. Otherwise retain the original instance as a graph-size kernel, with n<36Δ^k and at most dn arcs. For a standard yes/no kernel transformation the large-instance case may be replaced by a fixed one-vertex yes-instance and immediate no-cases by a fixed no-instance. This is a polynomial-time preprocessing, with output size bounded by an explicit, generally exponential function of the joint parameter. We do not describe it as a polynomial kernel.

On remaining instances enumerate all subsets of size k (or all vertex subsets) and check the directed out-ball inequalities with radius up to k−1. The order bound yields 2^{O(Δ^k)}+poly(n+|A|) time, absorbing factors polynomial in the reduced order in the exponential. The theorem works without a restriction on maximum underlying degree and hence includes arbitrarily large maximum in-degree. The exact 2021 journal maximum-degree theorem is a prior, weaker parameter guarantee, not our priority claim.

For d≥2 and k≥2, the complete outward d-ary rooted tree of depth k−1 has order 1+d+...+d^{k−1} and maximum out-degree d. Its root's radius-(k−1) ball contains every vertex, giving mp(D)≤k−1. Thus a universal yes threshold must exceed this order, and exponential dependence on k in such an order-only guarantee cannot generally disappear even on DAGs. This is not a hardness result against polynomial kernels: a more clever reduction can still compress these explicit no-instances. No optimality of the constant 36 or the exact Δ^k threshold is claimed.

## Status

The 2020 conference's false lemma and its correction in the 2021 journal were known, explicitly acknowledged by the original authors. Our distinct contribution is the rigorous maximum-out-degree theorem and explicit uniform order threshold with constructive proof. The separately developed no-digons/strongly-connected hardness theorem and nowhere-dense result address different original questions. This paper leaves the full k-only DAG problem and polynomial kernel questions open. Independent review and final priority checks are required before release.
