# Optimal quadratic coordinate order for every ordinary and restricted double-sumset size

Independent internal mathematical audits passed, December 26, 2026. Priority provisional; no external peer review. This improves a prior quartic realization bound, not the original existence question.

## 1. Source and scope

Melvyn B. Nathanson, *Diversity, equity, and inclusion for problems in additive number theory*, arXiv:2603.15556v4 https://arxiv.org/pdf/2603.15556, §4 p4 Problem 1, asks for polynomial coordinate bounds realizing every size of ordinary/restricted double sumsets. The earlier source is Nathanson, *Problems in additive number theory. VI: Sizes of sumsets of finite sets*, Acta Math. Hungar. 176 (2025), 498–521 DOI10.1007/s10474-025-01559-7 arXiv2411.02365v5 §4 Problems6–7. The source ranges of attainable sizes are already known: [2k−1, binom(k+1,2)] for ordinary k≥1 and [2k−3, binom(k,2)] for restricted k≥2.

**Material exact prior:** TrueTuring, *Polynomial bounds for Nathanson's double-sumset realizations*, direct verified blueprint https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Arith/Additive/NathansonDoubleSumsetPolynomialBound.html, Dec9 2026, states and formally certifies realization of all these ordinary/restricted sizes in [0,32k⁴]. Its construction already uses an interval plus an extra point to realize each deficit in the appropriate triangular ranges and separated padding to retain that deficit. Thus the original polynomial-existence question has an affirmative prior solution. We use that same core-deficit construction, spelling it out for self-containment. **The new claim is only a sharp quadratic rather than quartic coordinate order**, using a classically known Sidon sequence with large inherent spacing, instead of scaling generic padding by an additional factor. No novelty claim for the core, separation idea, or Sidon sequence.

For A finite set of nonnegative integers, let 2A={a+b:a,b∈A}, and let restricted 2A={a+b:a,b∈A,a≠b}. Define N_o(k) and N_r(k) to be the least N for which every attainable ordinary or restricted double-sumset size respectively can be realized by a k-element set A⊂[0,N] (restricted k≥2). The ordinary k=1 case is trivial.

**Theorem.** For every integer k≥2, every ordinary admissible t and every restricted admissible t has a witness A⊂[0,19k²]. Consequently both N_o(k)=Θ(k²) and N_r(k)=Θ(k²), and the optimal polynomial exponent in the source questions is 2. Explicit lower bounds are
N_o(k)≥(binom(k+1,2)−1)/2,
N_r(k)≥(binom(k,2)−1)/2.
The construction is deterministic polynomial time in k when emitting all k coordinates (trial division to find the prime suffices); no claim of polynomial bit time in log k for fully explicit output, or optimal leading coefficient.

## 2. Exact core deficits, credited to prior quartic construction

The ordinary deficit of an A of size k is binom(k+1,2)−|2A|, the number of unordered-pair sum slots in excess of distinct sums. The restricted deficit is binom(k,2)−|restricted 2A|. To obtain any admissible t for given k, let d be the appropriate target deficit.

Ordinary case: d is an arbitrary integer in [0,binom(k−1,2)], using the minimum 2k−1. If k=1 choose {0}; otherwise the triangular intervals
[binom(m−1,2),binom(m,2)], 1≤m≤k−1,
cover all such d (binom(0,2)=binom(1,2)=0). Choose m with d in this interval. Let core C=[0,m−1]∪{x}, with integer x chosen between m and 2m−1 inclusive. It has c=m+1≤k elements. The sums of two interval elements fill [0,2m−2]. Sums x+[0,m−1] fill [x,x+m−1]; these intervals overlap or touch because x≤2m−1, and their union is exactly [0,x+m−1]. The remaining sum 2x is larger than x+m−1 because x≥m. Hence |2C|=x+m+1, increasing by one for every x step. Its deficit
binom(m+2,2)−x−m−1
decreases through all integers from binom(m,2) at x=m to binom(m−1,2) at x=2m−1. Choose x giving d exactly. This covers m=1, core {0,1}, deficit zero.

Restricted case: for k=2 choose {0,1}; otherwise d∈[0,binom(k−2,2)], using minimum 2k−3. The triangular intervals
[binom(m−2,2),binom(m−1,2)], 2≤m≤k−1,
cover all such d. Choose m. Again C=[0,m−1]∪{x}, now x between m and 2m−2 inclusive. Restricted interval sums fill [1,2m−3]: for y≤m−1 take 0+y, for y≥m take (m−1)+(y−m+1), distinct since y≤2m−3. All remaining restricted sums x+[0,m−1] fill [x,x+m−1]; intervals overlap or touch, union [1,x+m−1]. No 2x permitted. Hence restricted size x+m−1, and respective deficit binom(m+1,2)−x−m+1 runs through all integers from binom(m−1,2) at x=m down to binom(m−2,2) at x=2m−2. Choose x giving d exactly. At m=2 core {0,1,2}, d=0.

Thus in either case we have an exact-size core c≤k with required deficit, maximum C_max≤2k. If c=k we are done, without padding.

## 3. Quadratic Sidon padding with inherent large gaps

Use the classical construction of P. Erdős and P. Turán, *On a problem of Sidon in additive number theory, and on some related problems*, J. London Math. Soc. s1-16 (1941), pp.212–215; author primary PDF https://combinatorica.hu/~p_erdos/1941-01.pdf. For an odd prime p put b_i=2pi+u_i where u_i is the least nonnegative residue of i² modulo p, for 0≤i<p. Their standard construction on 1≤i<p also works with i=0, as verified here. This sequence has all unordered double sums unique. Indeed if b_i+b_j=b_s+b_t, then 2p(i+j−s−t)=u_s+u_t−u_i−u_j, whose absolute value is at most 2(p−1)<2p. Therefore i+j=s+t, and equality also gives i²+j²≡s²+t² mod p. Since p odd, the two equalities give ij≡st modp. The two pairs are the roots (including multiplicities) of the same monic quadratic over F_p, hence equal as multisets modulo p and equal as integer multisets because all indices lie in [0,p−1]. This handles repeated summands as well. Consecutive gaps satisfy b_{i+1}−b_i=2p+u_{i+1}−u_i≥p+1 by the residue range. Cilleruelo–Lê ([author PDF, p.6](https://matematicas.uam.es/~franciscojavier.cilleruelo/Papers/On%20a%20question%20of%20Sarkozy%20-%20revision%204.pdf#page=6)) also record the whole p-element Erdős–Turán family and its inherited ≥p spacing; neither the inherent gap nor the Sidon family is novel. These large gaps are the crucial feature: no additional scaling by the core diameter is needed.

By Bertrand's postulate, for k≥2 select an odd prime 2k<p<4k. Put r=k−c≥1 and B={b_i:0≤i<r}, a Sidon subset of the classical sequence (r≤k<p). Put B_max=max B, B_min=b0=0. Then B_max≤2p(k−1)+(p−1)<8k², and all distinct b_i gaps≥p+1>2k≥C_max. Set
L=B_max+2C_max+1,
A=C∪(L+B).
The union is disjoint, all elements nonnegative integers, and |A|=c+r=k. Check sum classes exactly:
* Core-core ordinary or restricted sums lie in [0,2C_max].
* Mixed sums lie in [L,L+B_max+C_max]. This interval starts strictly above 2C_max, because L=B_max+2C_max+1. For each b∈B, its mixed sums L+b+C are c distinct integers in [L+b,L+b+C_max]. For distinct b the intervals are disjoint by the consecutive gap bound, so exactly cr mixed sums. Every mixed sum is allowed in either ordinary or restricted setting because the elements lie in distinct blocks.
* Padding-padding sums lie in [2L,2L+2B_max]. This interval is disjoint from mixed because L>B_max+C_max (C_max≥0). All unordered ordinary pairs on padding give distinct sums by Sidon property, exactly binom(r+1,2); all unordered restricted pairs give distinct sums, exactly binom(r,2), including zero if r=1.

Thus in the ordinary case,
|2A|=|2C|+cr+binom(r+1,2)=binom(c+1,2)−d+cr+binom(r+1,2)=binom(k+1,2)−d=t.
In the restricted case,
|restricted 2A|=|restricted 2C|+cr+binom(r,2)=binom(c,2)−d+cr+binom(r,2)=binom(k,2)−d=t.
No collisions occur either within mixed classes or across ranges. The same core deficit is exactly preserved. Finally max A=L+B_max=2B_max+2C_max+1<16k²+4k+1≤19k² for k≥2. If r=0, core bound alone suffices, and initial k=1,2 cases already addressed. This proves upper bounds.

Choice m and x is integer triangular interval search; prime can be found by testing every integer from 2k+1 to4k−1 by trial division, all O(k) candidates with O(√k) trial divisors. Generating r residues uses polynomially many arithmetic/bit operations in k (numbers have O(log k) bits). Coordinates explicit sorted by construction. A much stronger bit-time claim in binary k is not needed; output itself k elements.

## 4. Sharpness of exponent

For ordinary maximal target t=binom(k+1,2) and restricted maximal t=binom(k,2), existence follows even from the upper construction (or classical Sidon). If A⊂[0,N], all its ordinary or restricted sums lie in [0,2N], at most 2N+1 distinct integers, so N≥(t−1)/2 for those targets. Thus uniform worst-case coordinate bound is at least order k² for both. Combined with upper 19k² proves Θ(k²), and any uniform polynomial bound with exponent below two impossible. We do not assert sharp leading constants (classical Sidon difference lower bounds may improve them).

## 5. Priority/novelty screen

Primary Nathanson survey and earlier article directly located; user exact repo ID query 2603.15556 zero before investigation. Targeted TrueTuring gate found exact previous quartic construction and formal proof at link in §1. The quartic proof's ordinary/restricted deficit intervals and separated padding are exactly the structural base reused here. This manuscript is a stronger quantitative improvement only. Targeted conventional and indexed specialist searches for Nathanson double sumset quadratic coordinate bounds, optimal realizations, quadratic Sidon padding and source ID returned quartic prior and older exponential source, no exact quadratic binomial-deficit witness. Erdős–Turán padding prior primary directly opened. Current wider specialist database coverage unavailable; no first-priority or external verification claim. The proof is simple enough for direct scrutiny; two independent cold reviews passed, formalization not performed; no external edits or publication.
