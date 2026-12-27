# exact sublinear range exponent for rooted bridges on simple cubic expanders

Two independent internal mathematical/source audits passed, 2026-12-27 UTC. No first-priority or external acceptance claim.

## 1. Exact source and result

Thomas Sauerwald, He Sun and Danny Vagnozzi, The Support of Open Versus Closed Random Walks, ICALP 2023, LIPIcs 261, Article 103, DOI 10.4230/LIPIcs.ICALP.2023.103. Primary published PDF:
https://drops.dagstuhl.de/storage/00lipics/lipics-vol261-icalp2023/LIPIcs.ICALP.2023.103/LIPIcs.ICALP.2023.103.pdf

Their Section 6, printed p. 103:19, final paragraph explicitly proposes the possibility of linear-order lower bounds for closed walks on every bounded-degree expander. No lower time restriction is stated in that paragraph, and their original motivating Open Question 3 on p. 103:2 concerns every length 2ℓ<n and every root. Their Theorem 4.1 supplies bounded-degree, nonexpanding path-plus-tree examples with exponent 5/14; this is not an expander example. The distinction between lazy and nonlazy bridges matters, and the theorem below covers both (even lengths suffice for nonlazy). In the source, the bridge is a walk conditioned on the prescribed return. On regular graphs this conditional law is uniform over appropriately rooted closed walks for the nonlazy walk.

**Theorem.** For each ε>0 there exists a sequence of finite connected simple cubic graphs G_N with uniformly positive edge expansion (depending on ε, but independent of N), designated roots o_N, and an absolute-in-N exponent β∈(1/2,min(1,1/2+ε)) with the following property. For every integer sequence t=t_N→∞ satisfying t_N=o(log|V(G_N)|), the expected number R_t of distinct vertices visited by the lazy simple random walk from o_N conditioned on X_t=o_N is Θ(t^β), with constants independent of N,t. The same holds for nonlazy simple random walk, in particular at all even t_N. One may also use t_N≤c log|V(G_N)| for a suitable positive c and t_N→∞. Thus the proposed universal linear estimate is false already for regular expanders, even when the bridge length diverges. This does not refute a lower estimate under a uniform random root, or a lower estimate restricted to times at least a sufficiently large constant times log |V|.

The mechanism is a fixed finite spectral trap, not a large bottleneck. The exact power arises from the stationary occupancy distribution of a positive recurrent Doob transform, rather than the unrestricted walk.

## 2. Fixed gadget and finite expansion

Let T be the infinite simple cubic tree, delete one edge uv, and insert a finite chain W of L diamond blocks. Each block is K4 with one edge removed; its two endpoints of the removed edge are ports of degree 2, and its other two vertices have degree 3. Connect one port of each block to a port of the next; connect the two remaining end ports respectively to u and v. All degrees are 3, and the resulting connected infinite graph Γ_L is simple. Fix any vertex o in W. The two components beyond W are rooted binary trees (with u and v each at level 0); write m=4L for the number of inserted vertices. There are exactly two edges from W to the outside.

For finite approximants use a sequence H_N of simple cubic expanders on N vertices with uniform positive edge expansion h and a designated edge u_N v_N whose radius-c log N neighborhood is a tree, for an absolute small c>0. Existence follows from standard random cubic graph facts: random simple cubic graphs have spectral expansion with high probability (Friedman's theorem), while breadth-first exploration around a fixed vertex in the configuration model exposes O(2^r) half-edges through depth r; the probability of any pairing collision is O(2^{2r}/N), tending to zero for r≤c log N with c small. Conditioning on simplicity (probability bounded away from zero for fixed cubic degree) preserves the latter property. Choose a neighbor edge of the root in that tree neighborhood, losing at most one layer. This uses only these classical facts, not any new random-regular graph theorem. References: J. Friedman, A proof of Alon's second eigenvalue conjecture and related problems, Memoirs AMS 195 (2008), 910; N.C. Wormald, Models of random regular graphs, Surveys in Combinatorics 1999, pp. 239–298, https://users.monash.edu.au/~nwormald/papers/regsurveyfull.pdf; also arXiv:math/0610858 for tree exploration in random regular graphs.

Replace u_N v_N by exactly W as above, producing G_N, and locate o_N as the copy of o. Edge expansion remains uniformly positive. Indeed, let S⊂V(G_N) have 0<|S|≤(N+m)/2 and S0=S∩V(H_N). Each original cut edge other than u_N v_N persists. If the latter edge crossed the old cut, a fixed connecting path through W has endpoints of different membership and therefore contributes at least one new cut edge. Hence

|∂_{G_N}S|≥|∂_{H_N}S0|≥h min(|S0|,N−|S0|).

The minimum is at least |S|−m: |S0|≥|S|−m, whereas N−|S0|≥N−|S|≥|S|−m. For |S|≥2m this gives ratio≥h/2. For 0<|S|<2m connectivity gives ratio≥1/(2m). Thus the uniform expansion constant is at least min(h/2,1/(2m)). Cheeger's inequalities also give a positive uniform relaxation gap for the lazy walks. No growing bottleneck is hidden in the construction.

The root ball in G_N out to radius c' log N, c'>0 sufficiently small, agrees exactly with that in Γ_L for all large N. Any walk of length at most this radius uses only vertices and edges in that agreement, so its full (rooted) path law and return-conditioned law agree exactly in finite and infinite graphs. One can alternatively use the smaller radius needed by a closed walk, but it is unnecessary.

## 3. Isolated top eigenvalue and its tail

Work first with the nonlazy transition operator P=A/3 on ℓ² of the vertices of Γ_L, with counting measure, so P is bounded self-adjoint and positivity preserving. The essential spectrum is the cubic-tree interval [−2√2/3,2√2/3], because on identifying the Hilbert space with ℓ²(T) plus m extra coordinates the perturbation is finite rank. The finite-dimensional extra zero operator does not change essential spectrum. The tree spectral radius is classical; for example it follows from the usual radial bounds or Kesten's tree computation.

For the vector 1_W the Rayleigh quotient is

⟨1_W,P1_W⟩/m = (3m−2)/(3m)=1−2/(3m).

Choose L large enough that this exceeds 2√2/3. Consequently λ=sup spectrum P is an isolated eigenvalue above the essential spectrum. It is strictly below 1: if P f=f for nonzero ℓ² f, then the finite Dirichlet form identity ⟨f,(I−P)f⟩=(1/3)Σ_{edges}{|f(x)−f(y)|²} forces f constant by connectedness, impossible in ℓ² on an infinite graph. (The edge sum converges by bounded degree.) λ is simple with a strictly positive normalized eigenvector φ: replacing an eigenvector by its absolute values cannot decrease the Rayleigh quotient, so |f| is also a top eigenvector. A nonnegative eigenvector is strictly positive by the eigen-equation and connectedness. Equality in the absolute-value comparison forces a real eigenvector's sign to be constant along every edge; orthogonality to a positive eigenvector therefore excludes any other independent top eigenvector. The complex space follows by taking real and imaginary parts.

Any top eigenvector is invariant under each automorphism permuting descendants of either rooted binary tree while fixing W. Indeed the permuted positive normalized eigenvector must be identical by simplicity. Hence on each arm it is radial. At every level r≥1 the eigen-equation is

3λ φ_r=φ_{r−1}+2φ_{r+1}.

The two characteristic roots are a=(3λ−sqrt(9λ²−8))/4 and b=(3λ+sqrt(9λ²−8))/4, with 1/2<a<1/√2<b. The coefficient of b^r must vanish by square summability over 2^r vertices on that arm. Therefore φ_r=C_i a^r for each arm i=1,2, with C_i>0 (the root-level matching follows since the recurrence holds for r≥1). As L→∞ the Rayleigh bound and λ≤1 imply λ→1, so a→1/2 from above. Define β=log 2/log(a^{−2}); then β∈(1/2,1), and selecting L large enough makes β<1/2+ε. L thereafter is fixed.

For the lazy operator P_lazy=(I+P)/2 the corresponding top eigenvalue is λ_lazy=(1+λ)/2, with precisely the same φ, hence same a and β. The Doob transform below is defined separately for either choice.

## 4. Bridge law under the positive recurrent Doob transform

Write K for either P or P_lazy, and ρ for its top eigenvalue λ or λ_lazy. The transformed transition matrix is

Q(x,y)=K(x,y) φ(y)/(ρ φ(x)).

It is stochastic by the eigen-equation, irreducible, and reversible with invariant probability π(x)=φ(x)² (normalized ℓ² norm 1). It is therefore positive recurrent. Aperiodicity holds in the lazy case by self-loops, and in the nonlazy case by the triangles inside each diamond (together with two-step returns). Classical countable-state Markov renewal theory gives

Q^t(o,o)→π(o)>0.

This can also be seen from unitary conjugation to K/ρ and the isolated top eigenvalue; the triangle excludes a bottom eigenvalue −ρ in the nonlazy case by the same absolute-value equality argument, and finite-rank perturbation controls essential spectrum. The Markov renewal version does not require this additional spectral observation.

For any path x0=o,...,xt=o, the telescoping φ ratio gives

Q(path)=ρ^{−t} K(path).

Consequently the two walk laws conditioned on return to o at time t agree exactly, not merely asymptotically. All subsequent calculations take place under Q and then condition on its return. Denote q0=π(o)>0. For all sufficiently large t, Q^t(o,o)≥q0/2.

## 5. Sharp upper bound

For all k≥0, reversibility gives

Q^k(o,v)= (π(v)/π(o)) Q^k(v,o) ≤ π(v)/π(o).

The union bound therefore implies

Pr_Q(v visited by time t | X_t=o)
 ≤ min(1, (t+1)π(v)/(q0 Q^t(o,o)))
 ≤ min(1,C(t+1)π(v)).

Sum this over W and the two arms. At level j each arm has 2^j vertices and π(v)=C_i² a^{2j}. With J=floor(log t/log(a^{−2})) and constants depending only on Γ_L,

Σ_{j≤J}2^j = O(2^J)=O(t^β),

t Σ_{j>J}(2a²)^j = O(t (2a²)^J)=O(t^β).

The last series converges because 2a²<1. Hence E[R_t | return]≤C' t^β. Notice the bound is valid on the actual complete bridge, including times close to both endpoints; it uses no temporal independence.

## 6. Matching lower bound via excursions

We provide the detailed uniform bound needed to avoid turning mere stationary mass into an unjustified hitting claim.

Under Q the excursions from o to successive positive return times to o are i.i.d. Their lengths have finite mean 1/q0. Let τ be the first positive return time to o. For v in either binary arm, define p_v=Pr_o^Q(T_v<τ), where T_v is the first hit of v. The renewal occupation identity and strong Markov property give

π(v)/q0 = E_o[Σ_{0≤k<τ}1_{X_k=v}]
          = p_v E_v[Σ_{0≤k<T_o}1_{X_k=v}].

The first equality is the standard excursion occupation formula (the expected occupation per return cycle normalized by its mean is an invariant probability, hence equals π); T_o is first hit from v. We show the latter expected occupation at v is bounded above uniformly over both arms and all their vertices.

At levels r≥1, the ratio of total outward to inward move probabilities under the Doob transform is exactly θ=2a²<1. For nonlazy, parent probability is 1/(3λ a), and each child probability a/(3λ); for lazy the parent probability is 1/(6λ_lazy a), and each child probability a/(6λ_lazy), with the remaining probability a self-loop. These parent probabilities are fixed strictly positive constants. From v at level r≥1, first move to its parent. The chance from level r−1 of hitting level 0 before hitting level r is at least 1−θ, by the exact gambler's ruin probability for the embedded biased nearest-neighbor radial chain (and for r=1 it is 1). Once at level 0, follow a fixed finite route along the boundary edge into W and within W to o, without revisiting the arm. Its probability has a fixed positive lower bound, independent of v or r, and we can choose the minimum over the two arms. Thus from any such v there is a uniform positive probability c1 of reaching o before the next positive visit to v. For v at level 0, follow the fixed path directly, again with positive probability. Combining the cases, the number of visits to v before T_o, including the initial visit, is geometrically dominated with mean≤1/c1 by restarting at each visit. Therefore

p_v≥ c1 π(v)/q0 ≥ c2 a^{2r}

with common c2>0.

Choose M=floor(q0 t/2), and let S_M be the time of completion of M excursions. By the i.i.d. finite-mean return-time law of large numbers, Pr(S_M>t)→0. Then for each v,

Pr_o^Q(v not visited by time t)
 ≤ (1−p_v)^M+Pr(S_M>t)
 ≤ exp(−M p_v)+o(1),

where the o(1) is independent of v. Fix K0 sufficiently large, and choose level r_t=floor(log(t/K0)/log(a^{−2})). Then t a^{2r_t}≥K0, so uniformly over all 2^{r_t} vertices of the first arm at that level, the first term is at most exp(−q0 c2 K0/3) for large t. Select K0 such that this is <q0/8; the o(1) is <q0/8 eventually. Dividing by Q^t(o,o)≥q0/2 shows that each such vertex is visited on the return-conditioned path with probability at least 1/2. Summing gives

E[R_t | return] ≥ (1/2)2^{r_t} ≥ c3 t^β.

Together with the upper bound and exact local path transfer, this proves the theorem.

One also gets tightness at this power and a lower-in-probability version: given δ>0 choose K0 larger so conditional expected fraction missing at the level is <δ²; Markov then bounds the probability more than a δ fraction of that level is missing by <δ. The upper bound gives upper-tightness by ordinary Markov. No claim of a unique limit distribution or log-periodic constant is needed or asserted.

## 7. Direct priority and boundaries

Primary original source checked as in §1. In particular the source's final suggestion is unqualified as to early-time restriction, not a formal numbered all-time conjecture; describe the answer as a negative result for the proposed universal linear lower bound, rather than assigning a conjecture number.

Important prior: Marios Stamoulis, supervised by Anđela Šarković, Cambridge King's Summer Research Programme 2024 presentation The Range of Random Walk Bridges, direct slides pp. corresponding to lines 179–230 at https://www.maths.cam.ac.uk/opportunities/careers-for-mathematicians/summer-research-mathematics/files/2024/Marios%20Stamoulis_SRF2024.pdf, specifically establishes linear lower bound with high probability for expander bridges at times t≥C t_rel log n, hence t≥C log n for an expander family (subject naturally to t small enough relative to n for the range bound to be possible). This is explicitly credited; the counterexamples here are strictly in the early time regime t=o(log n), with no contradiction.

Benjamini–Izkovsky–Kesten, EJP 12 (2007), 591–612, doi:10.1214/EJP.v12-408, math/0605050, high-girth expander linear-range statement is cited as prior in the original SSV paper; our graphs deliberately include triangles in the fixed gadget and are not high-girth. Direct current search surfaced arXiv:2609.35213, Very sharp distance and range transitions for random walk bridges on Ramanujan graphs, addressing vertex-transitive logarithmic-girth Ramanujan families and t∼log N, distinct from the localized positive recurrent trap mechanism. It should be credited as related work, not claimed superseded. Classical localized eigenvalues, reversible Doob transforms, gambler's ruin and renewal occupation are standard ingredients, not new theorems.

Live repository gate before writing: GitHub code search default main at displayed immutable reference c86bb58656e311861d20482de7105204535e1ba2. Exact "2007.12819" zero; exact ICALP DOI and title/author terms returned only the BIK Open Problems 2–3 and 4 proof packets' PRIOR-ART/AUDIT/paper references, no SSV expander counterexample. Indexed source queries for SSV title and expander bridge conjecture, spectral trap, positive-recurrent Doob bridge range yielded the Cambridge long-time result and the Ramanujan paper, no exact matching counterexample. Negative search is not a priority certificate; specialist direct registry gate and independent source check remain necessary.

No claim for arbitrary fixed starting distribution, all finite graph sizes, growing trap at fixed expansion, optimal exponent under a specified uniform expansion constant, all t∼log n, or a full resolution of the remaining universal bounded-degree range exponent. The expander question's literal early-time linear proposal is the targeted negative answer. The theorem is independent of the previously frozen BIK group-bridge programs: here a deterministic exceptional root lies in a finite spectral trap on nontransitive cubic expanders.
