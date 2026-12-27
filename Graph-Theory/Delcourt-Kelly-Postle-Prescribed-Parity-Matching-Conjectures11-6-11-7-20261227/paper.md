# Prescribed-parity perfect matchings in random graphs: a complete near-complete obstruction and superlogarithmic positive theorem

Research candidate, 27 December 2026; independently review before publication. No accepted erratum, external acceptance or formal verification claimed.

## Source and priority

Michelle Delcourt, Tom Kelly, Luke Postle, "Clique Decompositions in Random Graphs via Refined Absorption", arXiv:2402.17857v1 (27 February 2024), https://arxiv.org/abs/2402.17857 and https://arxiv.org/pdf/2402.17857, §11.2 printed p46 (PDF page index 45). Conjecture 11.6 asks for an induced perfect matching on the odd-degree vertices of G(n,p) with high probability whenever p >= n^(-1/2). They also suggest the wider range p >> log(n)/n. Conjecture 11.7 specifies an arbitrary deterministic map φ from [n] to {0,1}, with an even number of ones, and asks for a matching covering precisely those vertices whose degrees have the opposite parity to φ, under the same lower bound. This is motivated by selecting the optimal leave in an independent last random slice of their decomposition method. Neither printed conjecture imposes an upper restriction on p.

Important exact prior: Glock–Kühn–Osthus, Optimal path and cycle decompositions of dense quasirandom graphs, arXiv:1503.00494v2, https://arxiv.org/pdf/1503.00494, Lemma 3.7 pp7–8, already proves the odd-degree induced perfect matching for fixed p in (0,1). Its proof reveals all edges except those at one reserve vertex, establishing independent parity bits for the exposed neighbors and then using quasirandom expansion. That fixed-density theorem and the independent-reserve idea are credited; the present distinct theorem treats every deterministic prescribed parity vector, sparse varying p down to the stated superlogarithmic scale, and all near-complete regimes with their exact obstruction probability. The fixed-density prior could also be adapted to prescribed parity directly; no novelty is claimed for that special case.

Current arXiv abstract has only v1. MathDB's dedicated prescribed-parity entry (https://mathdb.com/p/362079/prescribed-parity-perfect-matching-conjecture-in-random-grap) still displays zero posted solutions on direct inspection. Current public search also found the unrelated Delcourt–Kelly–Postle Conjecture 11.3 absorber result (Hexagon 2612.08273v1), and the newer fractional triangle decomposition arXiv:2511.15877v2 (November 24 2026), whose introduction distinguishes the integral odd matching issue from its fractional problem. Their results do not establish the present full matching classification. Search of the current user repository default branch (results indexed at 739bcc40034cfd179d68d34c6f72fc8a4c9171dd) for source identifier 2402.17857, author names, prescribed parity, and odd-degree perfect matching found no exact matching result. Further general and specialist web queries including exact conjecture numbers and titles found no directly comparable full result, but negative search is provisional, not a guarantee of priority.

## Theorem

Let p=p_n in [0,1] with np/log n→∞. Independently of G=G(n,p), prescribe a deterministic parity vector φ_n:[n]→{0,1} with even sum. Define

- D={v: d_G(v) is not congruent to φ_n(v) modulo 2};
- B={v: n−1 is not congruent to φ_n(v) modulo 2}, b=|B|;
- q=1−p and μ=binom(n,2)q.

Then

P(G[D] has no perfect matching) = 1_{b=0} μ exp(−μ) + o(1).  (1)

The error tends to zero uniformly over deterministic φ_n (for a given sequence p_n satisfying the assumption); equivalently the statement holds along every such sequence of vectors and probabilities. An empty induced graph has the empty perfect matching. In particular:

1. The literal unrestricted-above Conjectures 11.6–11.7 are false: take odd n, φ=0, q=1/n². The failure probability tends to (1/2)e^(−1/2)>0.
2. The entire originally intended sparse regime np/log n→∞ with p=o(1), and the much wider range p≤1−ω(n^−2), have the desired property with high probability. So do p=1−o(n^−2) and p=1.
3. In the complete-degree parity prescription (all φ_n(v) equal n−1 modulo 2), the critical complement scale μ→λ in (0,∞) has success probability 1−λe^(−λ). Any other even prescription succeeds with high probability even in this window.
4. The largest possible limiting failure probability across this regime is 1/e, achieved by complete-degree parity and μ→1. The theorem is not simultaneous over vectors selected after observing G. Nor does it resolve the entire optimal triangle packing conjecture, which needs other decomposition steps.

The proof below uses only independent edge experiments, elementary Hall matching and concentration.

## 1. A robust binomial matching lemma

For m→∞ with pm/log m→∞, a G(m,p) graph has, with probability 1−m^(-A) for every fixed A>0 eventually, the following property: if m is even it has a perfect matching; if m is odd then deletion of any single vertex leaves a perfect matching.

Indeed, for even m=2k partition the vertices deterministically into two k-sets and retain only cross edges. By Hall's theorem a missing perfect matching requires some nonempty subset S in one side with fewer than |S| neighbors. If |S|=r this means there are k−r+1 vertices in the other side completely avoiding S. For r>(k+1)/2 swap the two sides and use the avoiding set instead. Thus the probability is at most

2 Σ_{1≤r≤(k+1)/2} C(k,r) C(k,r−1) (1−p)^{r(k−r+1)}
≤ 2 Σ_{r≥1} [k² exp(−pk/2)]^r.

Because pk/log k→∞, the geometric ratio is smaller than any fixed negative power of k eventually. If m is odd, for each possible single deletion apply the preceding argument to a fixed balanced partition of the remaining vertices. The union of at most m failure probabilities is again smaller than any fixed inverse power. Nothing requires independence between the deletion tests. The same estimates are uniform for m between cn and n with fixed c>0 under np/log n→∞.

## 2. The half-parity device away from the complete endpoint

Fix halves U,V with sizes differing by at most one. Whenever n min(p,1−p)/log n→∞, the following proof applies. Conditional on G[U], the parity indicator 1_{x∈D} for each x∈U is determined by its exposed internal degree, its fixed target parity, and the parity of an independent Bin(|V|,p) variable. Distinct x use disjoint row edges of the U-by-V cross-edge matrix. Consequently these indicators are conditionally independent and each has probability of one within

δ_U=(1/2)|1−2p|^{|V|}

of 1/2. (It equals 1/2 plus or minus this quantity, with sign depending on exposed degree, target and sign of 1−2p.) Couple each bit to an independent fair bit using independent uniforms in the conditional law. The conditional probability that any bit differs is at most |U|δ_U=o(1), since |1−2p|≤exp(−2 min(p,1−p)). The joint law of G[U] and D∩U is thus at total variation distance o(1) from its law with an independent fair thinning of U. This retains the actual distribution of the internal graph.

Under the independent-thinning law the selected size lies between n/8 and 3n/8 with probability 1−o(1), and conditional on the selected set, its induced graph is precisely G(m,p). Apply Section 1 to conclude that G[D∩U] has the robust matching property and linear size with probability 1−o(1) in the original experiment.

Exactly the same conclusion holds marginally for V. It is essential that this argument does NOT assert independent thinning jointly on both halves: cross-row and cross-column parities are dependent. A union bound over the two marginal conclusions gives both robust properties with high probability, which is sufficient.

The number of mismatch vertices is always even: modulo 2, its cardinality is Σ_x d_G(x)+Σ_x φ(x)=0 by the handshake lemma. If the two half counts are even, take the union of their perfect matchings. If both counts are odd, use one edge between the two mismatch sets and robustly match their remainders after deleting its endpoints. Such an edge exists with high probability simultaneously for EVERY pair of half-subsets of cardinality at least n/8, independently of how the mismatch sets were selected. The chance of an exception is bounded by 2^n (1−p)^{n²/64} (replace n/8 by its ceiling), which is o(1), as pn→∞. Hence dependence on the very edges used for parity creates no gap. This finishes the theorem whenever n min(p,1−p)/log n→∞; μ→∞ here.

For completeness it suffices henceforth to consider subsequences with p→1: if p is bounded away from 1, the hypothesis of this section follows immediately from np/log n→∞. Every sequence has further subsequences of these two types.

## 3. Complement representation and elementary dense matching

Let H=G(n,q) be the complement of G and O=O(H) its odd-degree set. Since d_G(x)=n−1−d_H(x), one has D=B symmetric-difference O. Both B and O have even size: for B use Σ(n−1−φ(x))=n(n−1)−Σφ(x), even. Write M=e(H) and W=Σ_x C(d_H(x),2), the number of unordered incident edge pairs. The deterministic inequalities

2M−2W ≤ |O| ≤ 2M, Δ(H) ≤ 1+2W

hold (including the edgeless case). The first follows vertex by vertex because d−(d mod 2)≤d(d−1), and the second because any degree d≥1 satisfies d≤1+d(d−1). Also deg_{G[D]}(x)≥|D|−1−Δ(H).

We use the elementary matching fact that an even graph on m vertices with minimum degree at least m/2 has a perfect matching. For m=0 it is immediate. Otherwise take a maximum matching; if vertices u,v remain unmatched then they are nonadjacent and all their neighbors are matched. For each matched edge, absence of an augmenting path of length three implies at most two adjacencies from {u,v} to its endpoints. (Three or four adjacencies necessarily give distinct neighbors at opposite endpoints.) Thus d(u)+d(v)≤2|matching|≤m−2, contradicting minimum degree. This proves the fact.

Assume henceforth q→0.

## 4. Complement regimes with μ→∞

First suppose along a subsequence nq≥a>0. Conditional on H[U] the row-bit calculation from Section 2 gives independent membership indicators for D∩U; every probability of one is at least (1−|1−2q|^{|V|})/2, bounded below by a positive constant because q→0 and nq≥a. Chernoff's inequality, uniformly over the internal graph and φ, yields |D|≥cn with high probability for some constant c>0. On the other hand Δ(H)=o_p(n): for every fixed ε>0 the union bound and the binomial tail estimate give P(Δ(H)≥εn)≤n (e(n−1)q/(εn))^{εn}→0. The minimum-degree matching fact therefore applies to G[D] with high probability.

It remains to consider nq→0 and μ→∞. Then M/μ→1 in probability by binomial variance, while

E W = n C(n−1,2) q² = O(μ nq)=o(μ).

Markov and the deterministic inequalities imply |O|=(2+o_p(1))μ and Δ(H)=o_p(μ).

The arbitrary prescribed B cannot substantially cancel O. Indeed:
- If b≤μ then |D|≥|O|−b≥(1−o_p(1))μ.
- If b≥3μ then |D|≥b−|O|≥(1−o_p(1))μ.
- If μ<b<3μ then E|B∩O|≤b(n−1)q=o(μ), since an odd vertex has some incident edge. Hence |D|=b+|O|−2|B∩O|≥(3−o_p(1))μ.

These estimates are uniform in the deterministic set B. Thus |D| tends to infinity, with Δ(H)=o_p(|D|), and the minimum-degree lemma applies with high probability. The two subsequence cases cover all diverging μ, and both agree with (1) since μe^(−μ) tends to zero.

## 5. The exact bounded-complement window

Suppose μ remains bounded. Then nq=O(1/n), M=O_p(1), and E W=O(1/n). With probability 1−o(1), H is a matching (possibly empty). On this event, O is exactly the set of the 2M endpoints and G[D] is a complete graph minus an induced matching. For any even size at least four it automatically has a perfect matching by minimum degree m−2≥m/2.

If b→∞, |D|≥b−2M→∞ in probability, so success follows. If b is bounded and positive (hence at least two), the expected number of H incidences at B is at most b(n−1)q=o(1); with high probability B and O are disjoint. Then |D|=b+2M≥2. Size at least four succeeds as above; size two occurs only when b=2,M=0, and its unique edge exists. Thus all positive even b sequences succeed with high probability, by the subsequence principle.

If b=0, D=O. On the matching-complement event, M=0 gives the empty perfect matching, M=1 gives two vertices whose edge is missing, and M≥2 gives success. Thus

P(failure) = P(M=1)+o(1)
= μ(1−q)^{binom(n,2)−1}+o(1)
= μe^(−μ)+o(1),

uniformly for bounded μ. When q=0 the displayed binomial formula also holds with zero probability. This is the actual failure event up to vanishing probability, not merely a lower bound.

## 6. Universal sequence conclusion and source interpretation

Take any sequence satisfying np/log n→∞ and any sequence of even deterministic prescriptions, and consider any subsequence. There is a further subsequence either bounded away from p=1 or tending to p=1. In the first, Section 2 proves (1). In the second, pass further to bounded μ or μ→∞ and, where needed, nq bounded below or nq→0 and b bounded or b→∞. Sections 4–5 prove (1) in every subcase. Since every subsequence has a further subsequence along which the error tends to zero, the entire error does. All bounds depend only on the prescribed sizes (or are uniform conditional bounds), proving the stated uniformity. In particular, any fixed positive distance between the original conjectured probability and one can occur asymptotically only if b=0 and μ has a finite positive limit along a subsequence.

The principal application suggested in the source uses a low-density independent last slice. For every deterministic φ or random φ chosen independently of that slice, (1) yields the desired perfect matching throughout the author's proposed p≫log(n)/n range when p=o(1). For their literal p≥n^(−1/2) with arbitrary approach to one, (1) also gives the complete correction. The sharp transition at the lower isolated-vertex scale p of order log(n)/n is not asserted here. The general q-clique optimal-leave packing problem is distinct and not settled by this matching theorem.
