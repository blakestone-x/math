# Direct pure-path count in the log-log distance regime for sharp random 0/1-polytope expansion

26 December 2026 UTC. Supporting addendum to exact frozen expansion source manuscript.md SHA8a9db4d6567689a788f93ebfcf9db697cbebf6993c323d58c7dc927157f08cb1. This proves the only nontrivial imported path lemma in the needed regime by a short direct bounded-differences argument. It is explicitly a simplification of Guo–Tomon's pure-path method (arXiv:2604.09520, Definition1 and Lemma3.3); no new independent claim for that prior lemma. The proof argument remains unchanged. Independent mathematical audits passed on the 6,671-byte frozen original (SHA ac429ef2e14beb2ef119120e8d5aa0a3ffe5729ef3a911821dcf807cb2de94ba); see expansion-formal-audit.md and expansion-prior-audit.md. Source construction explicitly credited.

Let p_n∈[η,1−η] for η>0 fixed and d=d_n largest odd integer ≤(1−ε)log_2 log n for fixed ε∈(0,1/2). Let α>0 fixed and let x,y be fixed distinct cube points at Hamming distance 3d, sampled and non-α-full, i.e. each has more than αn missing ordinary cube neighbors. Put D=binom(n,d), q=p_n(1−p_n)^(2^d−2). Then q=n^−o(1), d=O(log log n). We show that uniformly in x,y, conditional failure probability of having c^d q^7 D² pure length-seven paths is exp(−n^(2−o(1))) for some c=c(α)>0, in particular ≤exp(−n^1.5) for all large n. This is stronger than the required Lemma3.3 estimate in this specific asymptotic regime.

Condition on all statuses of x,y and their radius-one neighborhoods, consistent with x,y retained and the non-α-full assumption. These two closed neighborhoods are disjoint (distance 3d>2). Let F=supp(x xor y), |F|=3d; fix its ordered partition into d-blocks f_1,f_2,f_3 by increasing coordinate. There are at least αn−3d≥αn/2 absent ordinary coordinate directions outside F at each endpoint. Choose deterministic disjoint sets I_x,I_y from the respective eligible coordinate sets, both size floor(αn/4): choose first from x's set, then y's set has at least αn/2−αn/4≥αn/4 remaining. For large n their size L satisfies L−d+1≥αn/8.

For each t⊆I_x,u⊆I_y of size d, form pure path with block flips t,u,f_1,f_2,f_3,t,u. The five disjoint blocks can be denoted A,B,C1,C2,C3, with x encoded as empty via coordinate reflections. Each path's seven axis-aligned d-faces consists respectively of:
1. A varies, all others empty.
2. A full, B varies, all C empty.
3. A,B full, C1 varies, C2,C3 empty.
4. A,B,C1 full, C2 varies, C3 empty.
5. A,B,C1,C2 full, C3 varies.
6. B,C1,C2,C3 full, A varies.
7. C1,C2,C3 full, B varies, A empty.
Coordinates outside these blocks remain fixed as at x. Consecutive faces share exactly their common path endpoint, and nonconsecutive faces are disjoint: inspection of fixed empty/full statuses shows a conflict on at least one of the nonempty disjoint blocks in each nonconsecutive pair. In particular no interior point of a face equals a vertex of another face except these declared endpoints. All six interior path endpoints are distinct and at Hamming distance ≥d≥3 from both x,y; hence not in conditioned neighborhoods. The only preexposed status variables needed by the event of the path lying in G_d(V) are x,y retained and the ordinary directions inside first and last faces (which are absent by choice of I_x,I_y). Faces 2–6 have ≥d fixed flipped coordinates outside F relative to x or y, so no radius-one trial there. Requiring six interior endpoints retained and every nonendpoint point of the seven faces absent is internally consistent. Conditional probability at least p_n^6(1−p_n)^[7(2^d−2)]≥q^7; any preexposed absence only increases it.

Let Z count successful ordered choices (t,u). Distinct choices give distinct ordered paths (first and second block flip distinguish them), so lower bound on Z is a path count. Conditional expectation
  μ=EZ ≥ binom(L,d)^2 q^7 ≥ (α/8)^(2d) q^7 D²,
by comparing each factor (L−i)/(n−i)≥(L−d+1)/n≥α/8.

We do not assert pairwise independence of these path events. Apply bounded differences to Z as a function of all remaining independent cube-point statuses. A potentially influential point z can be normalized relative to x and considered by its support outside F. If it lies in first or last face, outside support is subset of t or u; if support size ≤1, its status was already conditioned on. If it lies in faces 2–6, it contains an entire t or u block outside F and thus ≥d coordinates. Therefore every unconditioned variable affecting Z has outside support S of size s≥2 (and s≤2d). All points along the seven faces have outside support subset of t∪u. Since I_x,I_y disjoint, a given z forces S∩I_x⊆t, S∩I_y⊆u; if S outside I_x∪I_y no influence. Put s_x=|S∩I_x|, s_y=|S∩I_y|. Number of choices potentially affected by z is at most
  binom(n−s_x,d−s_x)binom(n−s_y,d−s_y) ≤ D²(d/n)^(s_x+s_y)=D²(d/n)^s,
using factorial ratios (d−j)/(n−j)≤d/n; when s_x>d or s_y>d the count is zero. A change in z status alters each success indicator at most one, so this is a valid bounded-difference coefficient. There are at most 2^(3d) binom(n,s) possible z for a given outside size s, including arbitrary support inside F. Hence sum of squared influences Δ² satisfies
  Δ² ≤ 2^(3d) D⁴ Σ_(s=2)^(2d) binom(n,s)(d/n)^(2s)
      ≤2^(3d)D⁴ Σ_(s=2)^(2d)(d²/n)^s
      ≤2^(3d+1)D⁴ d⁴/n²
for large n. Thus
  μ²/Δ² ≥ (α/8)^(4d) q^14 n²/(2^(3d+1)d⁴)=n^(2−o(1)),
uniformly over exact radius-one status conditioning. McDiarmid inequality yields
  P(Z≤μ/2 | exact statuses) ≤ exp(−μ²/(2Δ²)) = exp(−n^(2−o(1))).
Choose c=(α/8)^2/2, then c^d q^7D²≤μ/2. Average over the statuses given x,y sampled and non-α-full: same uniform failure bound. Union over at most 2^(2n) ordered pairs is o(1), giving main manuscript event (d) directly and retaining same L,b scaling. No assumptions on p being below one-half, no independence between path successes, and no conditioning on global bad vertex sets. This provides a self-contained mathematical route from basic Chernoff/McDiarmid to the expansion theorem when combined with frozen minimum-degree companion and deterministic flow proof.

For credit: the pure path block construction and exposing radius-one missing sets were introduced by Guo–Tomon Definition1, Lemma3.3; their original proof uses staged conditioning and bounded differences. The direct all-pairs influence argument here is only a simpler derivation for d≈log log n, not an assertion that their lemma was unresolved. If using this appendix in final writeup, still cite their lemma and flow as conceptual prior. No source new-packet duplicate novelty count.