# Random full-weight-spectrum codes: exact codimension thresholds, binary obstruction and rare relative law

Candidate same-program probabilistic theorem, complementary to maximum weight spectrum (MWS) thresholds. Source Tim Alderson, *A note on full weight spectrum codes*, arXiv1807.11798v4 https://arxiv.org/abs/1807.11798, provides deterministic existence characterization: an [n,k]_q code with every positive Hamming weight 1,...,n exists iff n≤2^k−1. That theorem is credited, not reopened. FWS here means all n weight levels, unlike MWS which means all (q^k−1)/(q−1) projective messages have distinct weights. Other source Shi et al arXiv1802.00148 and Alderson–Neri arXiv1803.04020 deterministic MWS prior credited. Recent Castello–Polverino–Zullo arXiv2405.19911 concerns cyclic constant-dimension subspace code FWS, different. Direct fresh indexed exact term searches "full weight spectrum codes random probability threshold parity check", Diderot/WRS terms and current repo arXiv1807.11798 found no matching FWS probability law (priority provisional). No separate named conjecture claim and no public edits.

## 1. Result

Fix prime power q, n→∞, 0≤d=d_n≤n (codimension), k=n−d. Let C be uniform dimension-k linear subspace of F_q^n, and F the event its weight spectrum contains each positive integer through n. Put λ_n=n q^−d, and write a_n=1−(1−q^−d)^n.

If q≥3:
- λ_n→∞: P(F)→1.
- λ_n→λ∈(0,∞): P(F)→1−e^−λ.
- λ_n→0: P(F)→0.
More precisely, throughout q^d=o(n²) one has P(F)∼a_n, including the rare phase λ_n→0 but q^d≪n². No relative rare equivalence asserted for q^d comparable to or larger than n².

If q=2:
- Along any d with q^d=o(n²), P(F)∼2^−d a_n.
- In particular fixed d gives P(F)→2^−d (including d=0), and for every sequence d→∞ one has P(F)→0 (without extra restriction).
- For λ_n→λ∈(0,∞), the scaled probability 2^d P(F)→1−e^−λ; for λ_n→∞ it tends to1. The obstruction is unique full-weight vector 1^n, which must itself belong to the code.
The same statements cover arbitrary oscillating λ or d by their asymptotic equivalences/subsequences. For q≥3 this is a sharp log_q n codimension threshold; for binary codes high rate alone cannot eliminate the full-weight obstruction. No claim of deterministic optimal code length or of relative probabilities for deeper rare parameters.

## 2. Parity-check representation and pairwise independent weights

Let H be d×n with iid uniform F_q entries. Its kernel conditional on rank H=d is uniform dimension-k code (each codimension-d subspace has same number of ordered bases of annihilator); probability full rank is
 ∏_{i=0}^{d−1}(1−q^{i−n})≥c_q>0.
Unconditioned P(rank H<d)≤(q^d−1)q^−n via nonzero left kernel. Empty d=0 works deterministically H=0. For any nonzero projective coordinate vector x∈PG(n−1,q), indicator 1{Hx=0} has probability q^−d; indicators for distinct projective x,y pairwise independent since x,y independent linear forms on each random row. Number of projective vectors of weight w is
 A_q(n,w)=binom(n,w)(q−1)^(w−1).                 (1)
Thus absence probability of weight w in ker H is at most q^d/A_q(n,w) by second moment/Chebyshev, including if this upper bound exceeds1. Weight1 present exactly at least one zero column, with number Z~Bin(n,q^−d), probability a_n. For q≥3, all weights w≥2 have combined absence probability small if q^d=o(n²), as next section.

## 3. Summable reciprocal weight counts, q≥3

For n≥6,
 Σ_{w=2}^n 1/A_q(n,w) ≤ C_q/n².                 (2)
Indeed w=2 and n−2 terms ≤C/n²; 3≤w≤n−3 have binom(n,w)≥binom(n,3)=Θ(n³), hence their sum O(n^-2) (ignore (q−1)^(w−1)≥1). w=n−1,n have denominator at least (q−1)^(n−2) exponential because q≥3. This proves (2), and same bound holds for shortened lengths n−1.

Unconditioned, other weights all present except probability ≤C q^d/n². If λ_n bounded away from0, then q^d=O(n), so P(F)=a_n+o(1) and relative equivalence because a_n≥c>0. If λ_n→∞, a_n→1. If λ_n→0, P(F)≤a_n→0 even without q^d=o(n²). Full-rank conditioning preserves outer zero since rank full probability≥c_q; other leading positive limits rank failure exponentially small.

For relative law when λ_n→0 and q^d=o(n²), condition on any specified zero column H_i=0, probability q^−d. Remaining d×(n−1) matrix iid uniform, kernel contains all weights 2,...,n−1 with probability≥1−C q^d/n² by (2). Then original kernel contains weight1 via e_i, each weight 2,...,n−1 by padding zero, and weight n by adding e_i to a weight-(n−1) shortened vector. Consequently
 P(Z>0 and F fails) ≤ Σ_i P(H_i=0, F fails) ≤ n q^−d · C q^d/n² = C/n.
Since λ_n≫1/n under q^d=o(n²), this is o(λ_n) and a_n∼λ_n. Equivalently relative error O(q^d/n²) in rare phase. Rank failure exp small relative a_n because q^d=o(n²) and a_n≥const/n eventually. Thus conditional full-rank P(F)∼a_n throughout q^d=o(n²), including fixed d.

## 4. Binary: unique full-weight vector, exact quotient and central conditioning

For q=2, F implies B={H 1^n=0}, probability 2^−d unconditioned. Under uniform actual dimension-k code, P(B)=(2^k−1)/(2^n−1)≤2^−d/(1−2^-n), exact via uniform symmetric count of nonzero vectors. Thus d→∞ gives unconditional actual P(F)→0 everywhere.

Conditional on B, each row of H is uniform on hyperplane orthogonal to 1^n, independent across rows; equivalently all n−1 columns iid and last column their sum. Any fixed subset of fewer than n columns is iid uniform: for a row, fixing fewer than n field coordinates leaves 2^{n−r−1} satisfying completions, independent of values. Hence each Z indicator is Bernoulli 2^−d, and every fixed r≤n−1 joint zero-column probability is 2^−dr. In particular E(Z)_r=(n)_r2^−dr for every r<n, so under B:
 if λ_n→λ∈(0,∞), Z⇒Poisson(λ) by factorial moments,
 if λ_n→∞, P(Z=0)≤1/λ_n→0 by pairwise independence,
 if λ_n→0, P(Z>0)∼λ_n by union upper and pair-inclusion lower (E binom(Z,2)≤λ_n²/2).
Consequently P(Z>0|B)∼a_n for all sequences λ_n (use compactified subsequence extraction; when λ tends0 both equivalent λ). d=0 deterministic fine.

Under B, kernel membership for x is same as x+1^n. On quotient V=F_2^n/span(1^n), restriction of random H row is uniform linear form on quotient. Distinct nonzero quotient vectors have pairwise independent inclusion events exactly probability 2^−d. For each w with 2≤w≤n−2, choose all weight-w vectors as representatives, except if w=n/2 take one from each complement pair. They are distinct nonzero quotient vectors; #≥(1/2)binom(n,w). Thus conditional absence of that weight ≤2^{d+1}/binom(n,w). By sum over w from2 through n−2 ≤C/n² (same combinatorial bound as (2), excluding endpoints and weight1/n−1),
 P(any weight in [2,n−2] absent | B) ≤ C 2^d/n².       (3)
If weight1 present under B, complement supplies weight n−1; weights n already secured. Therefore for λ_n bounded away from zero and 2^d=o(n²), conditional P(F|B)=P(Z>0|B)+o(1)∼a_n. Actual P(F)=P(B)P(F|B) in iid H before rank conditioning.

For relative rare phase λ_n→0 and 2^d=o(n²), condition on B and any H_i=0. Remaining n−1 columns iid conditioned on rowwise zero sum, exactly same model as B in shortened length n−1. They contain shortened all-ones; for each w=2,...,n−3, missing probability aggregate ≤C2^d/n² by shortened version of (3). This interval includes every w=2,...,floor(n/2) for n≥6. With H_i=0 the weight1 vector e_i is present; with B, complement supplies all weights >n/2 from ≤n/2 (and n itself). Thus on good shortened event F holds. Use union bound under B:
 P(Z>0 but not F | B) ≤ n 2^−d · C2^d/n² = C/n = o(λ_n).
So P(F|B)∼a_n throughout 2^d=o(n²), and unconditioned P(F)∼2^−d a_n. Finally rank failure absolute probability ≤2^{d−n}, exponentially tiny relative 2^−d a_n (polynomial lower in this range), so actual uniform dimension-k kernel probability has same equivalent. One may also condition rank under B directly using quotient codimension d and dimension n−1; either way valid. This addresses all binary codimension regimes at probability (not deep rare relative) level.

The theorem supplies the opposite full-spectrum probability threshold and field dichotomy to the earlier MWS collision theorem, using the distinct parity-check representation. Source deterministic existence remains credited and unaffected.
