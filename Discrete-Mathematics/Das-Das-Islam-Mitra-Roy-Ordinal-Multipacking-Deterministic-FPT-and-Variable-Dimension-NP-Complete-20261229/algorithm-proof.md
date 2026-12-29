# Deterministic linear-sized full ordinal multipacking, FPT and linear vertex kernel for all center orders (frozen 2026-12-29)

## Source and result scope

Arun Kumar Das, Sandip Das, Sk Samim Islam, Ritam Manna Mitra, Bodhayan Roy, *Multipacking in Euclidean Metric Space*, arXiv2411.12351v2 July15 2025, CALDAM2025 DOI10.1007/978-3-031-83438-7_10. Source §1 lines44–46 gives ordinal geometric multipacking definition, §1 line66 explicitly says full PLANAR complexity unknown, §5/Thm8 gives FPT for PLANAR **2-multipacking** only via bounded-degree graph independent set, §6 lines312–315 explicitly leaves full MP complexity and MMP(t) exact for t≥3 open, suggests higher dimensions. Thesis Islam arXiv2602.07927v1 §1.3 and §6.7/§8.5 same full geometric problem. We prove deterministic constant-factor approximation, linear lower bound, and FPT in requested packing cardinality for full geometric ordinal multipacking in every Euclidean dimension, indeed for every finite family of arbitrary center-dependent orders (not even symmetry or realizability needed). Thus this resolves these algorithmic aspects even planar; does NOT settle planar polynomial-time decision hardness, exact optimum, or exact MMP(t). Separate unrestricted-d Euclidean NP-hardness candidate is exact14102B currently under audit, not a dependency here. Prior graph-radius multipacking is a different notion (integer radius rather than k nearest neighbors; source graph radius NP-hard/GW2-hard/FPT sparse etc not contradicted).

Own GitHub exact source ID/title gates checked before work (2411.12351 zero, 2602.07927 graph treewidth/nowhere dense only, earlier index entries not same). Historical/current indexed searches ordinal full MP cardinality FPT etc found original planar 2-MP and graph-radius results; new direct WRS focused gate requested. Standard random alteration, conditional expectation, biased nearest-neighbor random walk gambler's ruin classical and fully credited; no first such technique claim. No release until final priority and two independent HARD audits.

## Theorem

Let V be any finite n-element labeled set, n≥2. For each center v∈V, choose any ordering of the OTHER n−1 points (no consistency across centers required). Let P_k(v) be the prefix set consisting of v and its first k−1 other points, for k=2,...,n. A full ordinal multipacking M is any set satisfying
|M∩P_k(v)|≤floor(k/2)    for every v and 2≤k≤n. 
This is the exact source condition N_s[v] with k=s+1. Then:

1. There is a deterministic polynomial-time algorithm producing a full ordinal multipacking of size at least 137n/3000 > n/22. In particular such a packing exists in any finite metric space with uniquely ranked nearest neighbors, any tie-breaking orders, and any dimension Euclidean. The same lower bound holds for r-truncated constraints, although our algorithm satisfies all prefixes.
2. Since |M|≤floor(n/2) for any feasible set (P_n(v)=V), this is a polynomial-time 1500/137<11 approximation for maximum full ordinal MP.
3. Parameterized decision "exists a full ordinal multipacking of cardinality at least k_0?" is FPT for arbitrary orders: if n≥22k_0, YES (and algorithm constructs at least k_0); else exhaustive search on n<22k_0 vertices takes O(2^(22k_0) poly(input size)). A linear vertex kernel results; the ordinal instance can be represented by O(k_0² log(k_0+2)) bits in remaining case, independently of original Euclidean coordinate bit length. For fixed-d geometric input this is an ordinal compression, not necessarily a same-dimension bit kernel. No dimension- or degree-dependent constant. n=1 trivial sole point is feasible (no k≥2 constraints), n=0 trivial.
4. Source's MMP(t) (fewest points ensuring any planar set has a full MP of size≥t) is at most 22t, all t≥1; indeed for n≥22t every set in every Euclidean dimension has such a packing. This is an upper bound, no exact value or existence monotonicity in n assumed. Also any rational point input can be processed by exact squared-distance rank sorting first.

## Proof

### 1. Alteration with exact excess potential

Let 0<p<1/2, q=1−p. Choose initial random subset S by independent Bernoulli p over all n points. For a prefix set P=P_k(v) define its excess e_P(S)=(|S∩P|−floor(k/2))_+, where t_+=max(t,0). Use potential
F(S)=|S| − sum_{v∈V} sum_{k=2}^n e_{P_k(v)}(S).
For any S (deterministic or sampled), process every listed prefix once in a predetermined order. If current subset violates its constraint, delete exactly its current excess number of selected points from that prefix (arbitrarily chosen). These deletions cannot cause another already-satisfied upper-bound constraint to fail. At a prefix the current excess is ≤its initial e_P(S), since subset only shrinks. Thus final output M is feasible and |M|≥F(S). No geometric independence or compatibility needed; repeated occurrences of same prefix only make potential lower.

Each prefix of size k has Binomial(k,p) selected count, regardless of its center, and E|S|=np. Hence
E F(S)=n[p−sum_{k=2}^n E(Bin(k,p)−floor(k/2))_+]
≥n[p−sum_{k=2}^∞ E(Bin(k,p)−floor(k/2))_+].         (1)
We calculate the infinite series exactly using a negatively drifting one-dimensional walk, rather than a coarse union bound.

### 2. Exact excess series by biased walk Green function

Let D_k denote simple walk on integers started D_0=0, independent +1 increment probability p, −1 probability q. Then D_k has law 2Bin(k,p)−k. Its excess X_k=(Bin(k,p)−floor(k/2))_+ therefore equals (ceil(D_k/2))_+ in law. This identity correct for both parities: (2B−k)/2=B−k/2, ceiling=B−floor(k/2).

Set r=p/q∈(0,1). The probability of ever reaching positive integer j from zero equals r^j. Here is elementary justification: exponential martingale (q/p)^{D_k} since p(q/p)+q(p/q)=1. Stop at j or −L; finite absorption a.s. (in each block j+L consecutive identical increments there is fixed positive probability of exiting). Martingale bounded while stopped, so hitting-j-first probability is [1−(q/p)^(−L)]/[(q/p)^j−(q/p)^(−L)] → r^j. Events of hitting j before −L increase to the event of ever hitting j since finite hitting path has finite minimum. Strong law gives D_k→−∞ a.s. (p<q), so hitting 0 from 1 has probability one. Hitting 0 from −1 is r by translation. Starting from any j, probability of eventual return to j after leaving it is therefore p·1+q·r=2p. The successive return count is geometric by strong Markov, and expected visits to j starting at j, including initial, equal 1/(1−2p). Starting at zero, expected visits to positive j = r^j/(1−2p).

By Tonelli (all terms nonnegative),
sum_{k=0}^∞ E X_k
= sum_{j=1}^∞ ceil(j/2) r^j/(1−2p)
= [r(1+r)/(1−r²)²]/(1−2p).
The second equality groups j=2a−1,2a, both weighted by a, then uses sum_{a≥1} a x^{a−1}=(1−x)^−2. Since r=p/q and q+p=1, 1−r²=(q²−p²)/q²=(1−2p)/q² and r(1+r)=p/q². Hence
sum_{k=0}^∞ E X_k = p q²/(1−2p)^3.                  (2)
At k=0 excess zero; k=1 would have floor(k/2)=0, excess equal Bernoulli p and expectation p, but this prefix is NOT constrained by actual source. Subtract this artificial k=1 term. Substituting into (1) proves
E F(S)≥ n p[2−q²/(1−2p)^3].
In particular choose p=1/12, q=11/12, 1−2p=5/6. Then q²/(1−2p)^3=(121/144)/(125/216)=363/250. Thus the factor p(2−363/250)= (500−363)/(12·250)=137/3000. Exact integer comparison 137*22=3014>3000 proves >1/22. We do not claim optimal constant or optimize p.

### 3. Exact deterministic conditional expectation

Process the n vertex bits one at a time in fixed order, keeping each already assigned bit either 0 or1. For each prefix P_k(v), let a be number already assigned 1 and b the number still unassigned in that prefix. Under conditional independent Bernoulli p for the remaining bits, the expected excess is exactly
sum_{ell=0}^b (a+ell−floor(k/2))_+ binom(b,ell) p^ell (1−p)^(b−ell).
Expected subset cardinality is number of already assigned ones plus p times remaining total. Hence the current expectation of F is an explicitly computable rational sum over at most n(n−1) prefixes and at most n+1 terms each. For next bit, compute both conditional expectations given 0 or1. Their (q,p)-weighted mean equals old conditional expectation, so choose the larger, never decreasing expectation. After all bits fixed, F(S)≥its initial mean≥137n/3000. Exact rational arithmetic is polynomial time: p=1/12, denominators powers of 12 up to 12^n (O(n) bits), binomial values ≤2^n, O(poly(n)) sums and products, no real precision or sampling required. Recompute counts from scratch if desired; still polynomial (O(n^4) arithmetic operations suffices).

Apply deterministic repair of §1 to this S. All upper bounds satisfied, cardinality ≥F(S), proving first theorem claim. Since final cardinality integer, ceil of the real lower bound valid. Selecting a subset of an existing multipacking preserves feasibility, so a YES decision can always yield exactly requested size if desired.

### 4. Algorithmic consequences

For n≥2, last prefix P_n(v)=V enforces optimal cardinality≤floor(n/2). The deterministic output cardinality≥137n/3000 then gives approximation factor ≤1500/137<11. For requested k_0≥1 and n≥22k_0, deterministic output >n/22≥k_0, so YES and witness; otherwise n<22k_0, exhaustive subset search takes O(2^n n²) after building ordered prefixes or O(2^(22k_0)poly(input size)), proving fixed-parameter tractability. An explicit truncation of input to ordinal ranks (n lists of n−1 indices) uses O(n² log(n+2)) bits, so remaining instance has bit size O(k_0² log(k_0+2)); round-trip to fixed geometry not implied. For Euclidean rational inputs, squared-distance sorting is polynomial bit complexity and produces these orders; thus everything holds in particular in the plane, unlike separate variable-dimensional hardness. MMP(t) upper 22t follows by universal bound for every n≥22t. No exact MMP(t) claim.

## Remarks and boundaries

The original source's full planar *polynomial-time complexity* remains unresolved: this is FPT in solution size plus constant approximation, not P vs NP-complete in fixed dimension. Domain of our algorithm strictly broader than Euclidean because any ordered prefix lists suffice, even asymmetric and nonmetric. We credit classical probabilistic alteration, conditional expectations, gambler's ruin/Green functions; no first use of these techniques generally. We claim the explicit deterministic count/factor/kernel for full ORDINAL neighborhood MP as new only subject to prior gate. This also complements (but does not depend on) separate exact14102B variable-dimensional NP-completeness. Graph-radius multipacking not covered. Two independent hard audits and final source/registry gate before release.