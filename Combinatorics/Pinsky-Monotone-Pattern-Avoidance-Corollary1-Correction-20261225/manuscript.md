# Repeated up/down subsequences of random 123- and 321-avoiders: all mixed words and a correction of Pinsky's Corollary 1

Reviewed mathematical manuscript, December25 2026; two independent internal mathematical audits passed. This is a separate extension of the finite-state theorem for nonmonotone length-three avoidance, with a distinct method based on the two decreasing tracks of a uniform 123-avoider and an exact Dyck path encoding. It produces rational limiting slopes for every fixed mixed word in the monotone avoidance classes, and contradicts two slopes printed in Pinsky's Corollary1. This is an internally audited mathematical correction, not an author-confirmed erratum. It does NOT challenge Pinsky's 132-avoider Theorems1–2 or the reversal/complement cases 231,312,213.

## 1. Exact model and theorem

Given a nonempty comparison word w on {U,D} of length ℓ≥2 with both letters present, let L_w(π) be the longest subsequence length of form kℓ+1, k≥1, whose comparisons are w^k, or zero if no complete copy exists. This is Ross G. Pinsky's exact convention in *Longest subsequence for certain repeated up/down patterns in random permutations avoiding a pattern of length three*, Discrete Math.349(2) (2026),114784, DOI10.1016/j.disc.2025.114784, arXiv:2411.11482v2 https://arxiv.org/pdf/2411.11482v2 pp1–2. For uniform 132-avoiders, Theorems1–2 prove slopes 3/7 for UUD and 4/11 for UUUD. Those two statements and their reversal/complement transfers to nonmonotone forbidden patterns are not challenged here.

**Theorem.** For a uniform 123-avoider π_n, if w contains UU cyclically (including the boundary between the last and first letters) then L_w(π_n)≤ℓ+1 deterministically. Otherwise rotate the cyclic word to a U and write

  w'=U D^{d_1} U D^{d_2} … U D^{d_k},  d_j≥1,
  ℓ=k+Σ_j d_j.

Define e_d as follows. On an iid fair sequence of symbols H,L, let τ_d be the earliest time the symbols observed so far have a length-d subsequence of the form H^a L^{d−a} with 0≤a≤d−1 (ends with at least one L). Let e_d=E τ_d. Then as n→∞,

  L_w(π_n)/n → μ_w = ℓ / (2k+Σ_j e_{d_j})             (1)

in probability and L^p for every finite p≥1, and E L_w∼μ_w n, Var(L_w)=o(n²). The slope is independent of cyclic rotation and of the ordering of the d_j, positive and rational. The analogous 321-avoidance result holds by swapping U,D throughout (so zero slope iff DD occurs cyclically). No general CLT or exact finite-n algebraic distribution theorem for monotone avoidance is asserted.

Here e_d is explicitly computable by the finite rational dynamic program

  E_d(h,b)=0  if b≥d;
  E_d(d−1,b)=2  if b<d;
  E_d(h,b)=1+(E_d(h+1,b)+E_d(h,1+max(h,b)))/2
               if 0≤h<d−1, 0≤b<d;
  e_d=E_d(0,0).                                       (2)

The two recursive branches strictly increase h or b until a boundary, so finite exact computation. In particular e_1=2, e_2=3, e_3=17/4. Thus for 123-avoiders,

  E L_UD/n →1/2 (classical prior),
  E L_UDD/n →3/5,
  E L_UDDD/n →16/25.                                  (3)

The second and third are incompatible with the values 3/7 and 4/11 printed in Pinsky's Corollary1(i),(ii) (physical PDF p5, lines at eq(1.3),(1.4), specifically the pairs (UDD,123),(UDDD,123)). Their reversal pairs (UUD,321),(UUUD,321) must similarly have the new slopes. Section6 below identifies the erroneous bijection-transfer step and an exact four-element counterexample. Our proof derives general actual limits without using that step.

## 2. Exact two-word / Dyck encoding

Call a position L if it is a left-to-right minimum of the permutation, and H otherwise. For a 123-avoider, both the entries at L positions and those at H positions are strictly decreasing separately: an ascent among H entries would extend to a 123 using an earlier smaller entry before its first H. Let A=(A_1,...,A_n) be the sequence of types in position order, and B=(B_1,...,B_n) their types in decreasing value order (so B_j is type of the entry whose value is n+1−j). Write a(j)=#L in A[1:j], b(j)=#L in B[1:j], a(0)=b(0)=0.

Let i_t and r_t be the position and decreasing-value rank of the t-th L (same order), and j_s and q_s the position and decreasing-value rank of the s-th H. A new minimum has all prior entries larger, so r_t≥i_t. An H that is not a minimum follows some number t≥1 of L's, all counted before its position j_s=t+s; the latest L is smaller than this H, so b(q_s)<t, giving q_s=s+b(q_s)<j_s. Consequently a(j)≥b(j) for all j (because r_t≤j implies i_t≤j), and the pair (A_j,B_j)=(H,H) is forbidden when a(j−1)=b(j−1), since then the corresponding H has q_s=j_s=j. Finally a(n)=b(n), a common total L count.

Conversely, start with any pair A,B with equal totals, a(j)≥b(j) at all prefix indices, and no (H,H) pair at height zero. Assign the values n+1−j from B's L positions to A's L positions in their respective orders, and similarly H. This makes each track decreasing. For an L at position i_t we have b(i_t−1)≤a(i_t−1)=t−1, so its descending-value rank r_t≥i_t. For H at position j_s=t+s where t=a(j_s), one has q_s<j_s: if A_j=H then a(j−1)=t. If equality a(j−1)=b(j−1), the condition forbids B_j=H, while B_j=L would violate a(j)≥b(j); therefore a(j−1)>b(j−1), which means at least s H's in B[1:j−1]. Thus q_s≤j_s−1. For each L, all earlier H ranks are smaller than their position and hence than r_t, while earlier L ranks smaller from track order. So the L is a true new minimum. For H at j_s, q_s<t+s ⇒ b(q_s)<t, so the latest L is smaller, and it is truly nonminimum. This construction is inverse to the first, and the union of two decreasing tracks forbids 123.

Represent each pair of letters by two ordinary walk steps: first U if A_j=L else down, second U if B_j=H else down. Even-time height equals 2(a(j)−b(j)). The pair (L,H) is two ups, (H,L) two downs, (L,L) up-down and (H,H) down-up (the last forbidden on ground). Thus precisely the Dyck excursions of length 2n, with no additional restriction. This gives a direct bijection from 123-avoiders to Dyck paths. Equivalent two-track/Catalan bijections are classical and not claimed new. We give the exact one needed for our probabilistic comparison. A uniform avoider corresponds to a simple symmetric iid ±1 walk conditioned to be a Dyck excursion (nonnegative path, endpoint0).

Deterministic comparison facts for positions i<j:
* both entries in the same track: D;
* earlier H, later L: D (the later minimum is smaller than every predecessor);
* earlier L, later H: potentially U or D, but U is certain if a(i)−b(i)>j−i, because then b(j)≤b(i)+(j−i)<a(i). The decreasing-value rank q_s of that H satisfies q_s<j by above and b(q_s)≤b(j)<a(i), so it precedes the corresponding L in decreasing value order, hence is greater.

In particular within any block of K consecutive positions throughout which a(i)−b(i)>K, the comparison signs on every ordered pair depend only on types: U iff L→H, D otherwise. Call this the ideal two-track comparison rule. It is also realized by an actual simple permutation for any binary word, by putting all H values above all L values with each track descending.

## 3. Fixed-block approximation under uniform Dyck conditioning

We prove two facts for uniform Dyck paths. For every fixed K≥1, partition positions j=1,...,n into consecutive disjoint complete K-blocks and one leftover of size<K. Call a block good if the pair-height a(j)−b(j) is >K throughout it. It suffices that the preceding even-time height exceeds 4K+2 (since at each pair difference changes by at most1). The fraction of bad blocks tends to zero in probability.

Indeed count nonnegative walks of length t from0 to prescribed nonnegative height h by reflection:

  B(t,h)=binom(t,(t+h)/2)−binom(t,(t+h+2)/2)

when parity matches, zero otherwise. Standard central binomial bound and the binomial difference identity imply B(t,h)≤C(h+1)2^t/(t+1)^(3/2) with universal C (also at t=0). Proof: difference equals (h+1)/((t+h)/2+1) times first term, denominator≥(t+1)/2, first term ≤C2^t/sqrt(t+1). The conditional probability Dyck height at time t equals h is B(t,h)B(2n−t,h)/C_n, by reversing the suffix. For t∈[εn,(2−ε)n], fixed h≤4K+2, and C_n∼4^n/(sqrtπ n^(3/2)), this is O_{ε,K}(n^−3/2). Summing fixed heights and averaging over complete block starts inside these times tends to zero. Outside central range there are at most O(ε n/K+1) starts. Let n→∞, then ε↓0; expectation bad fraction→0, and Markov yields claim. No uniform approximation across all n positions or long index gaps is assumed.

For any fixed bounded function φ of a K-letter binary type word, the average of φ(A_block) over complete blocks converges in probability to its iid fair type expectation. In the underlying unconditional iid walk, A_j is just the odd-numbered step label, so complete blocks independent iid uniform binary words. Hoeffding gives exponentially small deviations in number floor(n/K) of blocks. Conditioning on Dyck excursion, which has probability C_n/4^n∼1/(sqrtπ n^(3/2)), still sends deviations to zero. This proves the empirical average statement, even though A under Dyck conditioning is not globally iid.

Let m_w(A_block) be the maximum number of comparisons in a subsequence of that binary block following a prefix of the cyclic word from any phase, using the ideal rule. Set x_w(A_block)=m_w+1, length at least1 for nonempty blocks, at most K. For good blocks it equals the true corresponding unrestricted-phase local longest subsequence in π_n by §2.

**Upper bound.** Restrict any global completed subsequence to a block. Its nonempty restriction follows some phase of w (because positions in block consecutive within the subsequence), so length≤x_w on each good block, and ≤K on bad blocks. Thus

  L_w(π_n) ≤ Σ_(good blocks) x_w + K #(bad blocks) + K.

For every fixed K, normalized upper bound in probability is E_iid x_w(A_K)/K + o_P(1).

**Lower bound if no cyclic UU.** Rotate the word to begin at a U and end at a D. On each good block choose an ideal/actual subsequence of maximal arbitrary-phase length x_w. Delete at most ℓ−1 initial points to align rotation, then trim fewer than ℓ points from its end so the remaining length is a multiple of ℓ (or discard if too short). Positive chunk then follows w'^a except final D bridge omitted, and starts with an ascent. That first vertex must be an L in the actual 123-avoider: otherwise an earlier smaller vertex plus this ascent is a 123. Concatenate all positive chunks from good blocks in index order. Every bridge to the next first L is D, as it is a later true left-to-right minimum. Hence combined subsequence follows rotated repetitions except final D, and loses at most 2ℓ points per block. Delete at most another 2ℓ points overall to re-align original w and to end with a completed copy, or use empty convention if too short. The same loss bound is valid for empty/discarded chunks, as then x_w≤2ℓ. Therefore

  L_w(π_n) ≥ Σ_(good blocks) (x_w−2ℓ) −2ℓ.

Using both fixed-block facts, this gives normalized lower bound in probability E_iid x_w(A_K)/K −2ℓ/K+o_P(1), with no independence required among good blocks. Consequently it remains only to establish the iid ideal comparison limit

  lim_(K→∞) E_iid x_w(A_K)/K = μ_w.                       (4)

Taking n first then K→∞ in the two bounds will prove this same limit in probability for uniform 123-avoiders. Bounded 0≤L_w/n≤1 gives L^p for any finite p and the moment claims. This order of limits avoids needing an increasing local radius and avoids any treatment of long-range exceptional comparisons.

If cyclic UU occurs inside w, no copy can be realized because two successive U comparisons would be a 123. If only across the cyclic boundary, two full copies impossible; at most one, so bound ℓ+1. This handles all zero-slope cases. (No assumption that w is primitive is needed.)

## 4. Ideal two-track problem solved by greedy renewal

Work now on an infinite iid fair H,L sequence with ideal comparisons U only for ordered L,H, D otherwise. Suppose cyclic word has no UU and use rotation w'=U D^{d_1}…U D^{d_k}. Require a completed cycle to start and end at L, so repetitions can concatenate with common endpoint. Every intermediate segment U D^d necessarily starts at an L, then U reaches H. Its d following symbols must be weakly H*L* and end in L, because switching from L to H would create U instead of D. Conversely these conditions suffice.

Greedy for such segment starting at a fixed L: choose earliest later H (geometric waiting time G with parameter1/2, mean2), then read iid subsequent symbols until a d-symbol H*L* subsequence ending L exists. That earliest finish is τ_d defined in theorem. This greedy endpoint cannot be later than any feasible alternative segment: choosing H earlier leaves a superset of suffixes, and τ_d is the earliest feasible completion among that suffix. Once endpoint L fixed, earlier completion never worsens any future segment because the comparison rule depends only on endpoint type and later types. By induction first choose earliest L in sequence, then greedily choose each segment in order d_1,...,d_k,d_1,... . Every completed-cycle endpoint is earliest among all such paths. Thus the greedy method counts the exact maximum number of complete cycles whose endpoint is L for this rotated starting phase.

All stopping times are finite with finite mean (wait first H then d successive L occurrences if necessary), and independent future types after each stopping time by iid. The times for consecutive complete cycles are iid, each equal in law to sum of k independent pairs G+τ_{d_j} with respective d_j. Finite mean 2k+Σ e_d. Renewal strong law (or iid SLLN applied to cycle lengths and inversion of their increasing sum) gives cycle count per K→ reciprocal mean almost surely, initial geometric wait for an L negligible. Completed length (ℓ times cycles +1 when nonempty) has limit μ_w.

To pass from this constrained statistic to arbitrary-phase longest comparison prefix x_w, the difference is bounded by an absolute constant depending only on ℓ. Given any arbitrary-phase path, trim ≤ℓ−1 points to start at the designated rotated U (if too short the bound trivial); thus starts L. Retain as many whole cycles as possible, trimming ≤ℓ−1 comparisons. If its endpoint not L, discard its final full cycle; all preceding complete cycle endpoints are L because followed by a required U. Lose at most 3ℓ points (and if no complete cycle remains this upper bound still valid). The constrained optimum itself is a valid arbitrary-phase subsequence. Therefore both share almost-sure normalized limit on the iid stream. Since x_w≤K, bounded convergence proves (4). This also proves positive rational slope once (2) established, and cyclic ordering invariance. The full proof covers all fixed mixed words, not merely one U per shortest period.

## 5. Evaluate τ_d exactly

While reading iid symbols after the initial H, retain h = #H observed, capped at d−1, and b=max length of an H*L* subsequence ending in L so far, capped at d, with b=0 if none. At new H, b unchanged and h increases by1 until cap. At new L, longest ending there can extend the best prior ending L or append to all previous H, so b'=min(d,1+max(h,b)). Neither saturation nor capping loses a hitting event: h≥d−1 means next L always completes. Thus τ_d expected remaining time solves (2), with boundary h=d−1,b<d giving exactly mean2 to next L, other absorbing boundary b≥d. Interior recurrences strictly increase one nonnegative coordinate, making finite recursion rational and unambiguous.

For d1, next L wait mean2. For d2, completion is first L at time at least2 (any preceding symbol suffices), mean3. For d3, the recursion gives E_3(2,b)=2 (b<3), E_3(1,2)=1+(2+0)/2=2, E_3(1,1)=1+(2+2)/2=3, E_3(1,0)=1+(2+2)/2=3 (since 1+max(1,0)=2). E_3(0,2)=1+(2+0)/2=2; E_3(0,1)=1+(3+2)/2=7/2; E_3(0,0)=1+(3+7/2)/2=17/4. Then UDD period3 has denominator2+3=5, UDDD period4 denominator2+17/4=25/4. This gives (3).

Complement of a permutation swaps every comparison U↔D and maps Av123 bijectively to Av321. For 321 case use complement word and same formulas. Reversal would also transfer suitable rotations, but is unnecessary. This completes theorem.

## 6. The precise Pinsky source correction and finite checks

Pinsky's source arXiv2411.11482v2 Corollary1 p5 explicitly claims 3n/7 for UDD on Av123 and 4n/11 for UDDD on Av123, plus UUD/UUUD respectively on Av321. On p6 its proof transfers from Av132 to Av123 via the classical Simion–Schmidt bijection preserving left-to-right minima and arranging the other entries in decreasing order. The proof only argues about copies within an interval between consecutive left-to-right minima, and treats this as sufficient to preserve the global longest repeated-subsequence statistic. This overlooks that extra D comparisons can span minima/intervals. An exact small counterexample to pointwise preservation of L is π=3421. It avoids both 132 and 123, and maps to itself because its sole nonminimum 4 remains unchanged. The UUD-completed length on the 132 side is 0 (only four points and signs UDD); UDD-completed length on the 123 side is 4. Thus those statistics are not preserved even under this bijection. The finite counterexample alone does not disprove an asymptotic constant; the rigorous limit above does so.

Our independent exact enumeration of Dyck paths through n=10 reconstructed 123-avoiders via §2, directly checked avoidance, and computed comparison subsequence maxima without the ideal approximation. Exact mean ratios (decimal display) at n=10 (C_10=16796) were UDD≈0.580799, UDDD≈0.525661. A separate direct uniform-Dyck simulation sampled via exact completion-count step probability up = (h+2)(r−h)/(2r(h+1)), where r remaining steps and h current height, implemented in floating point. The actual (not ideal) subsequence DP over endpoints and phases on 20 random permutations each at n=100,500,1000 gave mean ratios respectively (0.607,0.636), (0.6092,0.6436), (0.5965,0.6378); 5 samples at n=3000 gave (0.5965,0.6361). These are limited finite numerical sanity checks, not proof, and no statistical confidence claim is needed. For reproducibility the finite expectation recursion (2) uses rational arithmetic only. Analytic proof uses no numerical assertion.

## 7. Prior and status

Primary Pinsky source quoted precisely above; its prior 132-avoiding slopes and exact earlier alternating results (Firro–Mansour–Wilson 2007, *Longest alternating subsequences in pattern-restricted permutations*, EJC14 R34, §3) explicitly credited. For ordinary random permutations, repeating-word slopes and CLT have separate prior literature credited by Pinsky (source p3); our ideal binary-track renewal occurs only via the constrained avoidance model. Simion–Schmidt, *Restricted permutations*, EJC6 (1985),383–406, and classical Catalan bijections between 123-/321-avoiders and Dyck paths predate this work. No first Dyck bijection, two-track description, renewal theory or finite DP claim.

The separate nonmonotone avoidance paper by internal colleagues (all mixed w in Av132 and its three reversal/complement classes) is not used mathematically here; its prior source gate recorded no exact WRS/Hexagon/EP matching result. Conventional targeted Pinsky UDD/UDDD 123 avoiding and repeated word monotone avoidance searches recovered primary source and alternating prior, not a correction or general rational slope. Supplementary direct independent WRS screening: exact2411.11482, Pinsky UDD 123 avoiding, Pinsky Corollary1 123 avoiding subsequence returned zero; broad monotone pattern avoiding periodic subsequence returned only off-topic WRS-P000449. Priority remains provisional. The printed source result is not author-confirmed as erroneous.

## 8. Verification provenance

The exact candidate (19,931 UTF-8 bytes, SHA-256 26c027dbf2757b8519e44191ca050b554dee841287ecf36496ba8b6899ad76fc) independently passed both full internal mathematical audits: director (2,019 bytes; audit-director.md) and Recovery4 (5,883 bytes, SHA-256 fd4c57726621aae49d2593c21f3375ef77ed0f91e07253e03391f69e5be11e93; audit-recovery4.md). This revised version records status and prior screening only, with all mathematical statements and proof text unchanged. No formal verification, human referee acceptance or author-confirmed erratum.
