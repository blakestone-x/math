# A critical-window upper bound for complete Aldous–Broder–Prim order agreement

Candidate companion theorem, December 25, 2026. Independent mathematical and priority audits required. This strengthens the algorithm-order half of the accompanying Kúsz Problem 2 manuscript from the threshold upper regime and positive critical lower to a full two-sided critical bound. The model equality problem is not counted again.

## Abstract

In the complete-graph weighted spanning-tree model with iid uniform edge labels and conductances exp(−βU_e), we prove that the probability of complete construction-order agreement of Aldous–Broder and Prim is bounded away from one whenever β/n³ is bounded above. The proof uses nonoverlapping adjacent pairs in the global edge rank permutation. A positive fraction of n such pairs, with positive probability, have both edges cross the currently explored giant component of the starting vertex. Independence of sorted labels and edge permutation, together with the exact Dirichlet spacing formula, produces a close consecutive rank gap with probability bounded below at β=O(n³). Swapping that first qualifying pair is a measure-preserving involution preserving the entire earlier Prim history. A two-exit electrical comparison, already introduced by Kúsz, forces positive averaged disagreement. By averaging success factors over all qualified pair orientations, we also give a self-contained alternative proof of Kúsz's prior small-ratio converse. In combination with the independent companion upper and critical lower estimates, this gives an exact if-and-only-if characterization of probability-one and probability-zero regimes at scale n³, and both-sided bounds in every constant-order critical window. No precise critical scaling function is asserted.

## 1. Scope and theorem

Let K_n have m=binom(n,2) edges, each with iid U_e uniform on [0,1]. With finite inverse temperature β=β_n≥0, conductances are w_e=exp(−βU_e). Start Prim's minimum-label algorithm and weighted Aldous–Broder random walk at the same fixed deterministic vertex s=s_n. The latter records the edge by which each new vertex is first visited. Let E_n mean that all n−1 such recorded edges equal the ordered Prim edge list in the same environment. The probabilities below average over labels and walk.

This is exactly the coupling defined by Ágnes Kúsz, *The diameter of random spanning trees interpolating between the UST and the MST of the complete graph*, arXiv:2410.18269, §1.2, Theorem 1.4, printed p3–4, in the current version checked December 25, 2026. Theorem 1.4(a) proved P(E_n)→1 if β_n≫n³log n, while (b) proved P(E_n)→0 if β_n≪n³. Problem 2 asks to remove the logarithmic gap, as well as the separate model-equality gap. Her Proposition 2.13 gives the two-environment electrical comparison used below, and her §3.2, Lemmas 3.5–3.6 and Proposition 3.3 use close cut competitors around the giant to derive the small-ratio converse. We credit that mechanism and do not claim it new. Our critical positive-probability construction instead selects adjacent global ranks in nonoverlapping pairs and has an exact, transparent swap-invariance.

The accompanying manuscript *Sharp temperature orders for exact tree agreement and algorithm-order agreement: removing both logarithms in Kúsz's spanning-tree thresholds* proves for β_n>m the unconditional bounds
P(E_n^c) ≤ (n−1)(m/β_n)/(1−m/β_n)²,
P(E_n) ≥ exp(−(n−1)(m/β_n)/(1−m/β_n)²).
In particular P(E_n)→1 if β_n/n³→∞, and liminf P(E_n)>0 if liminf β_n/n³>0. We use these estimates only for the combined corollary; our new upper-away-one result is self-contained given standard giant-component asymptotics.

**Theorem.** For every finite A>0 there is η_A>0 such that if β_n≤A n³ eventually then limsup_n P(E_n)≤1−η_A. Thus
- P(E_n)→1 if and only if β_n/n³→∞;
- P(E_n)→0 if and only if β_n/n³→0;
- whenever 0<a≤β_n/n³≤A<∞ eventually, the agreement probability has liminf strictly positive and limsup strictly less than one.

The new theorem is its first upper bound. The lower critical and sufficient high-temperature-order statements use the preceding companion estimate; §6 additionally supplies an independent proof of Kúsz's prior small-ratio converse, without claiming that direction as a new result. No all-root simultaneous statement or quantitative limiting function is claimed.

## 2. A positive abundance of adjacent rank-pair opportunities

Let V_1<⋯<V_m be the sorted labels and π=(e_1,…,e_m) their edge order, so U_{e_j}=V_j. By symmetry, π is uniform and independent of the sorted values. Let G_j be the unweighted graph with first j edges e_1,…,e_j, and C_j the component of s in G_j. For all sufficiently large n take the fixed set J_n of odd integer j∈[n,⌊11n/10⌋−1], so the consecutive pairs (j,j+1) are disjoint, and |J_n|=Θ(n). Fix a sufficiently small absolute δ>0 below.

Call j∈J_n good if both edges e_j,e_{j+1} cross the cut of C_{j−1} and if
δ n≤ |C_{j−1}| ≤ (1−δ)n.
This event depends only on the rank permutation, not the sorted labels.

There is a constant b>0 such that, uniformly in these j for large n,
P(δn≤|C_{j−1}|≤(1−δ)n)≥b. To verify this with only the standard supercritical Erdős–Rényi giant theorem, couple G_j with the threshold graphs of the same iid labels. For p_−=1.9/n, the number of labels≤p_− has mean (0.95+o(1))n and variance O(n), so with probability tending to one it is at most n−1. Similarly p_+=2.3/n gives at least ⌊1.1n⌋ edges with probability tending to one. Then throughout the indicated range, G(n,p_−)⊆G_{j−1}⊆G(n,p_+). The standard giant theorem for c>1 states that the largest component of G(n,c/n) has size (ρ(c)+o_P(1))n, where ρ(c)∈(0,1) solves ρ=1−exp(−cρ) and the other largest components are sublinear. Choose δ smaller than both ρ(1.9)/2 and (1−ρ(2.3))/2. By exchangeability s belongs to the giant at p_− with probability tending to ρ(1.9)>0 (ties, irrelevant asymptotically, can be settled by an independent uniform choice). On that event and the high-probability upper bound for the largest component at p_+, the component C_{j−1} is in the required interval simultaneously. This proves the uniform probability claim. The supercritical giant theorem is standard, also used by Kúsz in Lemma3.6; see, e.g., Rick Durrett, *Random Graph Dynamics*, Cambridge University Press, Theorem 2.3.2.

Condition on the prefix e_1,…,e_{j−1} of the uniform permutation. If C_{j−1} is balanced as above, every cut edge of C_{j−1} is absent from the prefix by definition of component. There are d=|C_{j−1}|(n−|C_{j−1}|)≥δ²n² such edges, among M=m−j+1 remaining edges. The chance that both next edges cross this cut is exactly (d/M)((d−1)/(M−1)), by uniform sampling without replacement. It is bounded below by a positive constant depending only on δ, for all large n. Consequently E K_n≥c n for some c>0, where K_n is the number of good pairs. Since K_n≤|J_n|≤n, it follows that
P(K_n≥c n/2)≥c/2
for all sufficiently large n (because E K_n≤c n/2+n P(K_n≥c n/2)). This does not require independence between different good-pair events, nor a high-probability lower count.

## 3. Close adjacent spacings and exact swap involution

Fix A>0. For the rest of the proof suppose β≤A n³ and define t=log 2/(A n³), independent of β. A good pair j is qualified when V_{j+1}−V_j≤t. Write F for the event that there exists a qualified pair. Conditional on π, the spacings of the order statistics, including the two endpoint spacings, have uniform density on the m-dimensional simplex of nonnegative m+1 coordinates summing to 1. This is immediate by the unit Jacobian of the map from (ordered values) to spacings and the constant joint ordered density m!. For any specific K distinct spacing indices, the probability all those spacings exceed t is exactly (1−Kt)^m if Kt≤1, and zero otherwise: subtract t from those coordinates, then scale the resulting simplex by 1−Kt in its dimension m. Equality boundary events have probability zero. Each good pair selects the distinct internal spacing V_{j+1}−V_j. Hence
P(F | π) = 1−(1−K_n t)_+^m.
On K_n≥cn/2, for every large n, mK_nt≥constant_{A,c}>0 because m~n²/2. Thus P(F)≥p_A>0 eventually, by (1−x)^m≤exp(−mx) for 0≤x≤1 and the lower probability from §2.

On F select the smallest j∈J_n that is qualified. Define transformation I of the full label environment by exchanging the two labels V_j,V_{j+1} between edges e_j,e_{j+1}; all other edge labels unchanged.

The selected index is unchanged by I. To see this, the sorted vector and thus all spacing sizes remain unchanged. At the chosen pair, the entire prefix through j−1 is unchanged; the set of the two next edges is unchanged; their both-cross condition is invariant. Every earlier tested index j'∈J_n has j'+1≤j−1 because pairs are nonoverlapping, so its prefix, pair edge identities and spacing are all unchanged. Therefore no previously nonqualifying pair becomes qualifying and the first selected index is the same. Later pairs need not be analyzed. It follows that I is an involution on F, with no fixed points because labels distinct. Conditional on the sorted values, the edge permutation is uniform; I is a bijection of the permutations in F for those fixed sorted values, so preserves the law restricted to F. This is the needed measure-preserving pairing, not a swap chosen by an uncontrolled stopping rule on the walk.

## 4. Prim history at the chosen rank

For any fixed environment and any rank j with e_j crossing C=C_{j−1}, Prim's visited set is exactly C at its first step taking an edge of rank ≥j. Indeed before its first such step every added edge has rank<j and connects its new vertex to the previously visited tree, so all visited vertices lie in C. If some vertex of C remains outside, there is a path from s to it consisting of ranks<j, and the first edge of this path that leaves the visited set is a crossing edge of rank<j; the greedy minimum cannot yet have rank≥j. Therefore before the first rank≥j step all of C, and only C, has been visited. Since e_j crosses C, the chosen edge is e_j itself. The index exists because if the entire graph were visited with edges<j then C would be the entire graph, contrary to balanced size. Its earlier Prim edges, and their ordering and newest vertex, are determined by the labels of ranks<j only (they are chosen whenever a rank<j crossing exists).

For the selected pair in §3, e_{j+1} also crosses C. In the swapped environment I(U), ranks<j labels and identities agree exactly. Prim therefore has the same entire history and current newest vertex x before leaving C. The next chosen edge is now e_{j+1}, since its label is V_j. The conductances of these two edges in the original environment are a=exp(−βV_j) and b=exp(−βV_{j+1}), with 0<b≤a and
b/a=exp[−β(V_{j+1}−V_j)]≥exp(−βt)≥1/2.
In I(U) these two conductances are swapped. The internal conductances of C and all other cut conductances remain unchanged.

## 5. Two-exit electrical comparison and conclusion

We provide the needed two-environment comparison directly, attributing it to Kúsz's Proposition 2.13. Consider the killed walk inside C, started at x, and give each edge crossing C its own absorbing exit label (even when their outside endpoints coincide). This is equivalent to the original walk until exit. Temporarily suppress all cut exits other than g=e_j and h=e_{j+1}; internal conductance graph connected because C has a Prim tree. Under the original two-exit walk, write q(x) for the probability to leave by h (wrong), and under the swapped conductances write q'(x) for probability to leave by g (wrong). The inside endpoints of g,h may coincide.

If they coincide, the ratio of absorbing exit rates at that vertex is always a:b in each environment, whence q(x)=q'(x)=b/(a+b). If distinct, let their inside endpoints be y,z, and R the effective resistance between y,z in the internal conductance graph on C. In the original two-exit network set boundary potential 0 at correct sink g, potential 1 at wrong sink h. Its harmonic voltage is q at internal vertices. The two sink resistances and the equivalent internal resistance are in series, so the current magnitude is
I_0=(1/a+R+1/b)^(−1)
and q(y)=I_0/a, q(z)=1−I_0/b. In the swapped environment put boundary potential 0 at correct sink h, potential 1 at wrong sink g. The same absolute current flows, and q'(z)=I_0/a, q'(y)=1−I_0/b. Hence the sum q+q' on the connected internal graph has identical boundary values at y,z equal to 1−I_0(1/b−1/a). At every other internal vertex both functions are harmonic for the same internal graph, so by uniqueness of the Dirichlet problem the sum is constant on C. Since I_0≤1/(1/a+1/b), and 1/b−1/a≥0,
q(x)+q'(x) ≥ 1− (1/b−1/a)/(1/a+1/b) = 2b/(a+b).
This agrees with the same-endpoint case. These conclusions follow from Kirchhoff and elementary hitting-probability harmonicity, and do not depend on the identity of x.

Restoring the other cut exits can only increase the probability of an incorrect exit in either environment. Formally use the symmetric-rate continuous-time walk with only g,h exits (its embedded jump chain is the corresponding discrete walk), and superimpose independent killing clocks for each other cut edge while at its inside endpoint. If the auxiliary walk exits by its wrong edge and no other killing occurred first, the restored walk exits wrong too; if killing occurred, it also exits wrong. Thus the auxiliary wrong-event inclusion holds in the coupling. Consequently the actual wrong-exit probabilities Q,Q' satisfy Q+Q'≥2b/(a+b)≥2/3. All hitting times exist almost surely since internal finite connected C and positive exit rates.

In the original full construction-order event E_n, conditional on agreeing at previous discoveries, the walk is exactly at x with visited set C immediately before the selected step. Strong Markov implies its probability of correctly exiting C at that step is 1−Q. Thus P(E_n|U)≤1−Q even without assuming prior agreement likely. Analogously P(E_n|I(U))≤1−Q'. Their sum is at most 2−2/3=4/3.

Law preservation of I on F gives
E[P(E_n|U)·1_F] = ½ E[(P(E_n|U)+P(E_n|I(U)))·1_F] ≤ (2/3)P(F).
On F^c the conditional probability is at most 1. Therefore P(E_n)≤1−P(F)/3≤1−p_A/3 for every sufficiently large n with β≤A n³. This proves the new upper bound. The argument requires no control on the uncovered history of the random walk, and no independence between its success and F.

## 6. An independent proof of the prior small-ratio converse by averaging all pair orientations

Theorem1.4(b) of Kúsz already establishes P(E_n)→0 for β_n/n³→0. We now show that the above adjacent-pair construction gives an alternative self-contained proof, and explicitly credit her prior result. This extension is not needed for the new upper-away-one statement.

### 6.1. A deterministic product bound on each orientation class

Take any fixed increasing set J of nonoverlapping adjacent rank pairs (all j odd, for example) and a fixed nonnegative spacing tolerance t with βt≤log 2. Define goodness and qualification exactly as in §§2–3, with some fixed δ>0. Let Q be the set of qualified pair indices and L=|Q|. For any subset of Q, swap the edge identities at those adjacent pairs, leaving sorted values fixed.

All tested goodness properties and Q itself are invariant under these swaps. Indeed, for each test pair, all preceding swapped pairs contribute both their edges to its prefix (so the prefix graph remains exactly unchanged), all later swapped pairs contribute neither, and swapping its own pair preserves both-cross status. The balanced component of each test pair is consequently fixed. Sorted spacings remain fixed too. Thus, conditional on the sorted values and the orbit of the permutation under all these swaps, all 2^L orientations of the qualified pairs are uniform. Distinctness of edge identities means that no nonempty subset of swaps fixes the permutation; the orientation bits are independent unbiased bits under this conditioning.

For any one orientation, at a qualified pair j, Prim visits exactly C_{j−1} before choosing its edge of rank j, as proved in §4. This component does not depend on any orientation bit; the exact Prim history and newest vertex x_j may depend on earlier orientation bits, but cannot depend on later bits or on the pair's own orientation because all earlier choices have ranks<j. Also the steps corresponding to different qualified indices are encountered strictly in increasing index order: upon choosing the edge of rank j, the start component grows by at least one vertex in G_j; every later component C_{j'−1}, j'>j, contains this enlarged component. So the visited set at the later tested step strictly contains the earlier one.

Bound the conditional correct-exit probability at each such discovery by the probability in a two-exit walk keeping just the pair's edges as sink exits; this only increases the correct-exit probability by the killing-clock comparison of §5. Denote this two-exit correct probability by p_j. For a fixed environment, the probability of all order agreements is at most ∏_{j∈Q} p_j: by strong Markov at each discovery on the event of matching all earlier discoveries, the full probability is the product of actual correct-exit probabilities at every Prim step. The selected steps are distinct and the other factors are at most one.

Crucially, p_j is independent of every **later** orientation bit, once earlier bits and its own bit are fixed. The internal conductances on C_{j−1} cannot be affected by a later swapped pair: that pair's two edges cross a larger start component C_{j'−1} containing C_{j−1}, so each has at least one endpoint outside even the larger component, and therefore is not an internal edge of the earlier component. The two retained sink conductances at j depend only on its own bit. The starting vertex x_j is determined by earlier history, already shown invariant under later swaps. The two-exit electrical comparison now implies that for each fixed earlier orientation tuple, the mean of p_j over its own unbiased bit is at most 2/3. (The correct probabilities in the two orientations sum to at most 4/3.)

Average the product over orientation bits in reverse order. All earlier factors are independent of the latest remaining bit, and the mean of its latest factor is at most 2/3 for each fixed earlier tuple. Repeat inductively to obtain
E[P(E_n|U) | sorted values, permutation orbit] ≤ (2/3)^L.
This conditional proof is valid even when earlier swaps change the newest vertex at later qualified pairs. It does not assume electrical behavior of the unrestricted cut is independent across steps, and does not condition on any random-walk event when pairing labels.

### 6.2. Diverging qualified count under small ratio

Fix a large constant λ>2, independent of n, and take disjoint adjacent pairs with odd j in [⌈λ n/2⌉,⌊(λ+0.2)n/2⌋−1]. There are Θ(n) such pairs for large n. Choose δ>0 depending on λ, smaller than both ρ(λ−0.1)/2 and (1−ρ(λ+0.3))/2. The same monotone sandwich as in §2, now at parameters (λ−0.1)/n and (λ+0.3)/n, gives a simultaneous balanced-root event B_n throughout this range with liminf P(B_n)≥ρ(λ−0.1). The number of threshold-graph edges lies on the appropriate side of the endpoints with probability approaching one by their means and variances. The giant theorem and exchangeability establish the same root-component lower and upper facts.

Let I_j indicate goodness at pair j, and let p_j^* be its conditional probability given the global permutation prefix through j−1. Reveal all pairs in order (including any skipped ranks before the range). Whenever its prefix root component is balanced, p_j^*≥c_δ>0 by the same without-replacement calculation. Indexing pairs consecutively, I_j−p_j^* is a martingale-difference sequence bounded absolutely by 1, since goodness is determined by the prefix and next two ranks, and the next pair prefix contains both. If there are M_n≥c_0 n tested pairs, on B_n one has ∑ p_j^*≥c_δ M_n. By Azuma–Hoeffding, the probability that ∑(I_j−p_j^*)≤−c_δ M_n/2 is exponentially small in M_n and tends zero. Therefore for some c_λ>0 the number K of good pairs satisfies
liminf P(K≥c_λ n) ≥ ρ(λ−0.1).
The martingale argument does not condition future prefix balances on their past values; it bounds an unconditional martingale event, then intersects with B_n.

Set t_n=min(log 2/(1∨β_n),1/(2m)). This is positive, β_n t_n≤log 2, and mt_n≤1/2. Conditional on the edge permutation, each selected internal spacing S_r between two consecutive ranks has uniform-simplex law. A single spacing is ≤t_n with probability p=1−(1−t_n)^m≥mt_n/2, using (1−t)^m≤e^(−mt) and 1−e^(−x)≥x/2 for x≤1/2. Two distinct spacing indicators for being ≤t_n have covariance
(1−2t_n)^m−(1−t_n)^{2m}≤0
by the same shifted-simplex survival formula and 1−2t≤(1−t)². Thus conditional on permutation E L=K p and Var L≤K p. If β_n/n³→0 and K≥c_λ n, then Kmt_n→∞ uniformly: if the minimum defining t_n is the second term this equals K/2; otherwise it grows at least as a positive constant times n³/(1∨β_n), tending to infinity. Conditional Chebyshev then gives P(L<r | π)→0 uniformly over these permutations for every fixed integer r≥1.

We conclude limsup P(L<r)≤1−ρ(λ−0.1). Combining with the orientation-averaged product bound from §6.1 yields
limsup P(E_n) ≤ 1−ρ(λ−0.1)+(2/3)^r
for every fixed λ>2 and r≥1. First let r→∞ and then λ→∞; ρ(c)→1 as c→∞ (the standard giant fraction equation). Thus lim P(E_n)=0 whenever β_n/n³→0. This is an independent proof of the already known Kúsz lower-disorder direction.

## 7. Combined conclusion
Combine the accompanying lower bound for β/n³≥a and upper agreement regime β/n³→∞ with §6 (or Kúsz's prior small-ratio result). If β/n³ fails to diverge, there is a bounded subsequence, giving agreement bounded away from one there. If β/n³ fails to tend to zero, there is a positive-lower-ratio subsequence, giving agreement bounded away from zero there. This proves both iff characterizations and two-sided critical bounds. ∎

## 8. Prior and limitations

Kúsz's Proposition2.13 (same electrical swapped-exit comparison) and supercritical giant close-competitor strategy in §3.2 are explicitly credited. The new mechanism selects nonoverlapping adjacent global ranks, uses exact simplex survival probability for the selected gaps, and produces a measure-preserving selection-stable involution to obtain a finite critical-probability bound. The multi-orientation argument provides a separate proof of the prior small-ratio result. It does not claim a new electrical principle or reproduce the prior small-temperature regime as new.

Indexed primary source arXiv:2410.18269v1 §2.3 Prop2.13, §3.2 and current-version Theorem1.4/Problem2 inspected December 25, 2026; the source establishes only extreme ratio asymptotics, not this bounded-ratio upper. Same-day direct WRS gate in the companion for Kúsz algorithm agreement exact title/source/fulltext had zero matching works. That gate remains provisional. We have not identified a sharp critical limiting function or proved uniform agreement across all initial vertices chosen after seeing the labels. No external peer review or Lean formalization claimed.


Independent exact regression on small complete graphs: 350 random rank orders with n=4,…,8, checking 149 nonempty orientation classes and 442 exact rational two-exit factors. All goodness/qualified-pair invariance, identical component before chosen rank, independence of earlier factors from future orientations, paired mean bounds and total product mean bound tests passed. This supplements the analytical proof; no simulation of the random-walk cover time is used.
