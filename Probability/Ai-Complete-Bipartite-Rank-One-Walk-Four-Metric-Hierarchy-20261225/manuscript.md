# Uniform-subset inversion on complete bipartite graphs

## Exact finite-field rank mixture and sharp TV, separation, entropy, chi-square and maximum-density mixing scales

Reviewed mathematical candidate, December 25, 2026. Two independent internal cold mathematical audits of the exact 23,012-byte antecedent (SHA-256 46178c76cd830b2a1ce6a8253f38587c82bb2dbee8e9cdca53e23fe6ce69e10d) passed: director (`Ai-Bipartite-Rank-One-Walk-Four-Metric-Director-Independent-Cold-Audit-20261225.md`) and Recovery4 (`Ai-Bipartite-Rank-One-Walk-Four-Metric-Mixing-Independent-Recovery4-Cold-Audit-20261225.md`). The latter independently enumerated 45 finite time-instance checks across five dimensions/fields, with exact agreement for rank-defect masses, separation, chi-square and maximum relative density. Exact checker `Ai-Bipartite-Rank-One-Walk-Independent-Recovery4-Exact-Checker-20261225.py`, 1,856 UTF-8 bytes SHA-256 e4f2a48e8fedcc069fbd661660049ef014dc0a6528737339fb3cf02b0540229d. These checks supplement the proof, not replace it; no external expert acceptance is claimed. This treats another distinct part of Ai's general-graph unrestricted inversion question, for every complete bipartite base and all balanced or unbalanced dimensions. It uses standard finite-field rank enumeration and additive Fourier analysis, explicitly credited. The main contribution is the exact metric hierarchy and limiting profiles, including a logarithmic intermediate entropy threshold in highly unbalanced dimensions. No human-expert acceptance, machine verification or established priority claimed.

## 1. Model and exact finite reduction

J. Ai, *Triangular cutoff threshold for the inversion walk on tournaments and the state space of restricted inversions*, arXiv:2603.01368v3, physical p14 §7(3), https://arxiv.org/pdf/2603.01368v3, explicitly calls extending its inversion cutoff to noncomplete graph orientations and repeated arcs a natural generalization. On the complete bipartite graph K_(a,b), an orientation discrepancy is a binary a×b matrix Y; an unrestricted uniformly random vertex subset includes independent uniform binary vectors u∈F₂^a, v∈F₂^b, and adds the outer product u v^T. We treat this exact case and its finite-field analogue for every fixed prime power q≥2. We use q=2 for literal orientations. This is distinct from fixed-k inversion, bounded-degree unrestricted results and complete-tournament triangular cutoff; no arbitrary nonbipartite or repeated-arc assertion here.

Let 1≤a≤b (transpose otherwise). Write d=b−a, F=F_q, and consider the additive random walk from zero on F^(a×b),

    Y_t=Σ_(j=1)^t u_j v_j^T = A_t B_t^T,                  (1)

where A_t and B_t have sizes a×t and b×t respectively with independent uniform field entries, all choices independent. The rank-zero increment is allowed, as is required for uniform subsets. Irreducibility holds since all elementary basis matrices can appear, and aperiodicity because zero increment has positive probability. Stationary π is uniform on all q^(ab) matrices, and translation reduces any fixed initial state to zero.

Set φ_s=Π_(j=1)^s(1−q^(−j)), s≥0, φ_0=1 and φ_∞=Π_(j≥1)(1−q^(−j))∈(0,1). For a×(a+c) uniform matrix with integer c≥−a denote by p_(a,c)(i) the probability the row deficiency is i=a−rank. For each valid i with max(0,−c)≤i≤a, the classical exact rank enumeration yields

    p_(a,c)(i)=q^(−i(i+c)) φ_a φ_(a+c)
                   /[φ_i φ_(i+c) φ_(a−i)].               (2)

Invalid indices have probability zero. For a=0 and c≥0 define p_(0,c)(0)=1. This formula follows by counting rank r matrices as Π_(j=0)^(r−1)(q^a−q^j)(q^(a+c)−q^j)/(q^r−q^j) and dividing by q^[a(a+c)]; it is known prior. For fixed integer c and a→∞ its limiting probability law on nonnegative i is

    p_c(i)= q^(−i(i+c)) φ_∞ /[φ_i φ_(i+c)],
        i≥max(0,−c), otherwise zero.                      (3)

The convergence is in total variation: pointwise from products, and domination by C_q q^(−i(i+c)) with summable tails for fixed c (all φ finite products between φ_∞ and one) proves total mass one and L¹ convergence. Classical rank-defect limit and even quantitative rates are known; no novelty there.

At integer t≥0 set c=t−a. Conditional on A_t of rank a−i, each column of Y_t is independent uniform on col(A_t), so the conditional rank distribution is that of an independent uniform (a−i)×b matrix. Thus the deficiency H_t=a−rank Y_t has exact law

    P_(a,b,t)(h)=Σ_(i=0)^h p_(a,c)(i) p_(a−i,d+i)(h−i).    (4)

Every expression respects invalid indices from (2). Under stationarity corresponding deficiency H_π has law p_(a,d). Both Y_t and π are invariant under GL(a,F)×GL(b,F) acting by left/right multiplication: (1) gives independent uniform matrices and stationarity is uniform. This action transitive on each rank stratum, so conditional on rank both laws uniform within that stratum. Consequently

    TV(t) = (1/2) Σ_h |P_(a,b,t)(h)−p_(a,d)(h)|,
    Ent(t)=Σ_h P_(a,b,t)(h) log[P_(a,b,t)(h)/p_(a,d)(h)].    (5)

Here Ent is relative entropy D(Law(Y_t)||π) with natural logarithm and 0 log0 convention. The stationary deficiency probabilities are all strictly positive for 0≤h≤a. Equations (2),(4),(5) are exact finite formulas, including t=0. No approximations to exponentially many states are needed.

We call sep(t)=1−min_y Law(Y_t)(y)/π(y), Chi(t)=Σ_y π(y)(Law(Y_t)(y)/π(y)−1)^2 (squared L²/chi-square divergence), and Sup(t)=max_y |Law(Y_t)(y)/π(y)−1|. These are divergences, not all normalized to [0,1]. We prove their exact profiles as well.

## 2. TV and separation: threshold at the smaller dimension

Conditioned on A_t of full row rank a, Y_t is exactly π. If A_t is deficient, Y_t cannot have rank a. Therefore every likelihood ratio is ≥p_(a,c)(0), with equality at every full row rank outcome. Hence

    sep(t)=1−p_(a,t−a)(0).                                 (6)

If t<a, this equals one. The first time T at which the columns of A_t span F^a is a strong stationary time on the natural increment-generation filtration: for every t, conditional on T=t and the A column history, B_t remains independent uniform, and Y_t uniform. Thus Y_T uniform independent of T. Moreover Pr(T>t)=sep(t), so this strong stationary time is optimal in the standard separation sense, since any strong stationary time S satisfies sep(t)≤Pr(S>t) (uniform mass π at each state on S≤t, by the Markov property with independent future increments). This can also be seen by full-rank outcomes as halting states; no new general strong stationary theorem claimed.

TV is bounded above by sep from the same full-rank mixture coupling. For t=a+c with c≥0, union over nonzero dependencies of a rows gives sep(t)≤q^(−c); more exactly full rank product Π_(j=c+1)^(a+c)(1−q^(−j)). For t=a−s with s≥0, Y_t rank≤a−s. Stationary deficiency≥s has probability ≤C_q Σ_(h≥s)q^(−h(h+d))≤C_q' q^(−s²) for s≥1 by (2), uniformly over dimensions. Thus if a→∞, TV and separation have bounded-window cutoff at time a for every b≥a, without assumption d converges; before diverging subtractions TV→1, after diverging additions TV→0.

We further give exact central profiles. Let a→∞ and fix integer c. Along d→d_0∈Z_≥0 (so eventually d=d_0), define

    P_(c,d0)(h)=Σ_(i=0)^h p_c(i) p_(d0+i)(h−i).             (7)

Then

    TV(a+c)→(1/2)Σ_(h≥0)|P_(c,d0)(h)−p_d0(h)|,
    sep(a+c)→1−p_c(0).                                   (8)

Indeed first deficiency tight by (3); for each fixed i, conditional second deficiency converges in TV by (3) with gap d0+i and first dimension a−i→∞. Sum over finitely many bounded i then discard tail to prove TV convergence of (4), and use (5). The separation statement follows (6). Profile (8) is an explicit convergent series in q,c,d0; it distinguishes balanced and near-balanced graph widths. For each finite c its TV limit is strictly between zero and one. It is positive because probability of deficiency zero is p_c(0)p_d0(0)<p_d0(0); if c negative p_c(0)=0. It is <1 because both P_(c,d0) and p_d0 have positive probability for every finite h≥max(0,−c), so overlap nonzero. The profiles tend to one as c→−∞ and zero as c→∞ by uniform cutoff estimates.

If d=b−a→∞ while a→∞, the stationary matrix is full row rank with probability tending to one, and conditional rank Y_t equals rank A_t with probability at least 1−q^(−d), since (a−i)×b uniform full-row failure at most q^(a−i−b)≤q^(−d) by union bound. Thus TV differs from sep by at most O(q^−d) uniformly in t (the rank-deficiency laws are within q^−d of respectively rank A_t deficiency and zero; TV of first versus point zero equals sep). In particular

    TV(a+c), sep(a+c) → 1−p_c(0).                         (9)

This is 1 for c<0, and 1−Π_(j=c+1)^∞(1−q^−j) for c≥0. If d oscillates, all possible limits are the (8)–(9) subsequential profiles; cutoff location unchanged. Integer c and integer t are intrinsic lattice; no continuum rounding error claimed away from these exact offsets.

If a=a_0 fixed and b→∞, for each fixed integer t the TV limit is exactly sep(t)=1−p_(a0,t−a0)(0) by same gap bound, with no TV/separation cutoff at a diverging location. For tolerances strictly between zero and one, mixing times are bounded; e.g. t=a+c upper with fixed c, and at t=a fixed positive full-rank probability gives nontrivial limiting distance. More generally bounded a read along integer subsequences. This includes stars (a=1, q=2): TV(t) tends 2^−t, agreeing the refresh interpretation. The number of edges ab may diverge arbitrarily fast while TV mixing remains bounded.

## 3. Exact Fourier divergences and two additional scales

Identify characters of additive F^(a×b) by test matrix F_0 and a fixed nontrivial additive character of F_q (trace-pairing notation). The one-step eigenvalue at F_0 is

    E ψ(u^T F_0 v)
       =Pr(F_0 v=0)=q^(−rank F_0),                         (10)

by averaging u first and then v. Thus all eigenvalues nonnegative; finite Fourier inversion and Parseval give

    Chi(t)=Σ_(r=1)^a N_(a,b)(r) q^(−2tr),
    Sup(t)=Σ_(r=1)^a N_(a,b)(r) q^(−tr),                   (11)

where N_(a,b)(r) counts matrices of rank r. For Sup, triangle inequality bounds every density difference by the sum of nontrivial coefficients, and equality occurs at state zero where all characters one. Standard rank count gives

    N_(a,b)(r)=q^[r(a+b−r)] φ_a φ_b /
                           [φ_(a−r) φ_(b−r) φ_r].         (12)

These are exact finite expressions; no use of TV approximation in deriving other norms.

For any dimension sequence b→∞, 1≤a≤b, consider integer times and bounded offsets

    c_2=t−(a+b)/2,    c_∞=t−(a+b).

Define for each positive integer a or a=∞,

    F_a(c; h) = Σ_(r=1)^a q^[−r(r+h c)] (φ_a/φ_(a−r))/φ_r,
    F_∞(c; h) = Σ_(r≥1) q^[−r(r+h c)]/φ_r,

with h positive (we use h=2,1). Then

    Chi(t)−F_a(c_2;2)→0,
    Sup(t)−F_a(c_∞;1)→0,                                  (13)

uniformly when the respective offsets lie in a fixed bounded interval. This follows by substituting (12) into (11); the sole ratio omitted is φ_b/φ_(b−r), which tends to one at each fixed r as b→∞. All factors bounded by φ_∞^−1, and central offset bound gives summable envelope C q^(−r²+Kr), so truncate r uniformly and pass to limit. If a→∞ we may replace F_a by F_∞ by same argument. If a stays fixed, the finite rank sum applies directly. All central formulas keep lattice phase (a+b)/2 may be half-integer).

The endpoint estimates are also uniform for arbitrary b→∞. When c_2 or c_∞→+∞, rank sums with dominant q^(−r²−h c r)/φ_∞ tend zero. When the corresponding offset→−∞, the rank-one term dominates from below and diverges, since φ_a/φ_(a−1)=1−q^−a≥1−q^−1 and likewise b. Hence χ-square divergence has sharp bounded-window convergence scale (a+b)/2, sup-relative divergence at a+b, both locations diverge as b→∞. By the exact positive strictly decreasing central sums, any fixed positive divergence threshold is crossed within O(1) of its respective scale, even for fixed a.

If d=b−a→∞ these are generally later than TV and separation; if a bounded the discrepancy is extreme: TV/separation mix in O(1), while chi-square needs order b/2 and Sup order b. This is meaningful because mixing in a quadratic or worst-relative norm can be much slower than operational TV mixing, despite all eigenvalues being exactly known.

## 4. Balanced relative entropy profile

For a→∞ and d→d_0 finite, fixed c=t−a integer, the entropy has limit

    Ent(a+c) → Σ_(h≥0) P_(c,d0)(h)
                   log[P_(c,d0)(h)/p_d0(h)].              (14)

Unlike TV, this requires a tail/integrability argument, not merely weak or TV convergence of deficiency laws. Formula (2) yields for all valid h

    −log p_(a,d)(h) = h(d+h) log q + O_q(1),               (15)

uniformly a,d,h, since all φ ratios bounded above/below by constants depending only on q. For fixed c, the first deficiency I has p_(a,c)(i)≤C_q q^(−i(i+c)). Given I=i, second J has p_(a−i,d+i)(j)≤C_q q^(−j(j+d+i))≤C_q q^(−j²) because d,i≥0. Uniformly over all a with fixed bounded c,d, the sum H=I+J therefore has superexponential quadratic tail (e.g. by the union bound on I or J exceeding h/2), so for large h its point probabilities ≤C exp(−c_0 h²+O(h)) with fixed constants. This controls the expectation of (15) on large h tails uniformly when d bounded. It also controls ∑ P(h) log P(h) tails: when probabilities ≤e^−1, function −x log x increasing in x allows domination by exponential times polynomial. Thus finite-coordinate convergence from (7) and uniform summable tails prove (14). The same bounds apply to limiting rank mixture.

The balanced entropy profile is finite and nonzero at every finite c (rank-zero-deficiency mass differs from stationary, so distributions not equal). It tends to infinity as c→−∞: if t=a−s, all Y_t have deficiency≥s, so D(P||π)≥−log π(H≥s) by conditioning on this event, at least s² log q−O_q(1) from §2. It tends to zero as c→∞, uniformly for bounded d. One robust estimate uses the full-row-rank mixture: write P=(1−ε)π+ε Q where ε=Pr(I≥1)≤q^−c. Convexity in first measure yields Ent(P||π)≤ε Ent(Q||π). In Q, rank distribution is conditional on I≥1. This conditional I has uniformly bounded second moment for c≥0, since ε≥q^(−c−1) by the factor indexed j=c+1 of the full-rank product, while p_(a,c)(i)≤C q^(−i(i+c)). Dividing by ε and summing i² for i≥1 gives bounded sum. Conditional J has uniformly bounded second moments from its same rank tail; thus H under Q bounded second moment uniformly. Since d bounded, (15) bounds Ent(Q||π)≤E_Q[-log π_rank(H)] (minus nonnegative Shannon entropy), uniformly. So Ent≤C_(q,d_bound) q^−c→0. This also shows bounded-window entropy convergence scale a in balanced regime. We do not need strict monotonicity of each integer-step limiting series for these scale conclusions.

## 5. Highly unbalanced relative entropy: exact intermediate logarithmic window

Now let d=b−a→∞, allowing a bounded or tending to infinity arbitrarily. Set integer time t=a+c, with c−log_q d staying bounded (so c→∞). We prove uniformly for such central sequences

    Ent(t) = [(1−q^−a)/(q−1)] (log q) d q^(−c) + o(1).     (16)

Thus when c−log_q d→u and a→a_*∈{1,2,...}∪{∞}, the entropy limit is

    [(1−q^(−a_*))/(q−1)] (log q) q^(−u),                  (17)

with q^−∞=0. This is a third distinct convergence scale, a+log_q d, between TV/sep a and usually the much later quadratic/sup-norm scales. The proof uses the exact rank mixture, not a generic comparison of TV and entropy.

Recall H=I+J with I deficiency of A_t, J deficiency of the conditional (a−I)×b matrix. For c≥0 the probability I≥1 is

    1−Π_(j=c+1)^(a+c)(1−q^−j)
      = [(1−q^−a)/(q−1)] q^−c + O_q(q^(−2c)),             (18)

uniform in a, by sum of the geometric series and a pairwise inclusion-exclusion (product equals probability independent Bernoulli failures absent). Furthermore the rank probabilities p_(a,c)(i)≤C_q q^(−i(i+c)) imply Σ_(i≥2) i² p_(a,c)(i)=O_q(q^(−2c)), and E I²=O_q(q^−c). Consequently

    EI = [(1−q^−a)/(q−1)] q^−c+O_q(q^(−2c)).               (19)

Conditionally on I=i, J satisfies
    p_(a−i,d+i)(j)≤C_q q^(−j(j+d+i)), j≥1,
including J=0 always when a−i=0; hence EJ and E J² are O_q(q^−d) uniformly in a,i. From (19) and (I+J)²≤2(I²+J²),

    EH = [(1−q^−a)/(q−1)]q^−c
                                    +O_q(q^(−2c)+q^−d),
    E H² = O_q(q^−c+q^−d).                                (20)

No approximation to the rank law conditional on a rare event beyond these controlled tails is needed.

The entropy exact formula in (5) is

    Ent(t)= E[-log p_(a,d)(H)] − H_Sh(H),

where H_Sh denotes discrete Shannon entropy. By (15), the stationary log mass differs from (log q)H(d+H) by a uniformly bounded amount for all H. To get a vanishing rather than merely constant error, refine at H=0: p_(a,d)(0)=Π_(j=d+1)^(a+d)(1−q^−j), so −log p_(a,d)(0)=O_q(q^−d); on H>0 use uniform bound from (15). Therefore

    Ent(t)= (log q)[d EH+E H²] − H_Sh(H)
                               + O_q(Pr(H>0)+q^−d).        (21)

In the central window c=log_q d+O(1), EH→0 and EH²→0 by (20), so the error probabilities vanish. A nonnegative integer random variable of mean μ has entropy at most (1+μ)log(1+μ)−μ log μ (geometric law maximizes entropy at fixed mean, from KL nonnegativity to the matching geometric law; μ=0 by continuity). This tends zero as μ→0. Hence H_Sh(H)→0 with no hidden growing support issue. Also d q^(−2c)=O(1/d)→0, d q^−d→0. Substituting (20) into (21) proves (16).

Entropy decreases under the walk by the standard data-processing inequality, since π stationary. For c−log_q d→+∞, expansion (18)–(21) applies directly (c→∞) and d q^−c→0, so Ent→0. For c−log_q d→−∞, compare by monotonicity with the later integer time a+floor(log_q d−M) for each fixed M. Formula (16) at that time has lower bound a constant depending only on q times q^M, since 1−q^−a≥1−q^−1, then let M→∞; Ent→∞. Thus for any fixed positive entropy tolerance its crossing occurs within O(1) of a+log_q d, including bounded a. This confirms a true bounded-window entropy convergence scale. For d oscillating between bounded and unbounded, use the balanced and unbalanced subsequences; there is no assumption of converging aspect ratio.

## 6. Summary of sharp locations and lattice interpretation

For the graph orientation case q=2, with a≤b and b→∞:

* TV and separation at a, bounded width if a→∞; exact balanced profile (8) and unbalanced (9). If a bounded, TV and separation mix in bounded time, exact limit (9) with finite a rank formula.
* Relative entropy at a when d=b−a bounded, explicit rank-mixture profile (14). When d→∞, entropy at a+log_2 d with profile (16)–(17) including fixed a. 
* Chi-square at (a+b)/2, exact central lattice profile (13) h=2.
* Maximum relative density difference at a+b, central lattice profile (13) h=1.

All these statements mean the specified distance tends to its near-stationary endpoint after diverging positive shifts from the location and to its far endpoint before diverging negative shifts, along valid nonnegative integer times; for the unbounded divergences the far endpoint is infinity. At every fixed positive tolerance below initial distance, central estimates and monotonicity give crossing times equal to stated location plus O(1) on the indicated regimes. The formulas retain integer-time offsets rather than asserting exact nonlattice rounding. Individual profiles use any subsequences along which central offsets, the width gap (where needed), and finite/sizing a have limits. The explicit parameter-dependent central formulas (13),(16) are uniform at bounded offsets without subsequence.

For example take a→∞, b−a≫a. The TV/separation scale is a, entropy is delayed by log_2(b−a), chi-square by order b/2, maximum relative density by order b. If a=1, the star refreshes in O(1) TV time while entropy requires log_2 b and L² requires b/2. This illustrates genuine differences in norms for the same finite random walk, not merely constants. The same hierarchy for every fixed field q is the natural algebraic extension; only q=2 is a tournament/graph orientation walk.

No negative-time or zero-edge graph issue is needed here (a,b≥1); isolated vertices outside K_(a,b) do not change the increment law because their independent bits affect no edge. Neither general dense nonbipartite graphs nor uniform nonzero rank-one increments without zero holds are claimed.

## 7. Source, established rank facts, and prior

[1] Jiangdong Ai, *Triangular cutoff threshold for the inversion walk on tournaments and the state space of restricted inversions*, arXiv:2603.01368v3, https://arxiv.org/pdf/2603.01368v3, §7(3) p14 general noncomplete graph inversion extension. This paper answers complete bipartite unrestricted case, distinct from complete tournament cutoff and fixed-k results. A separate sparse unrestricted motif theorem is not claimed again (its maximum-degree condition does not generally cover complete bipartite graphs). The finite-field model for q≠2 is an algebraic extension, not the source's literal graph walk.

[2] J. Fulman and L. Goldstein, *Stein's method and the rank distribution of random matrices over finite fields*, arXiv:1211.0504v3, https://arxiv.org/abs/1211.0504. Exact finite rank-defect distribution and its limiting law with total variation rates are established. Equations (2),(3) here are classical, not new rank enumeration. The GL(a)×GL(b) orbit classification and product-rank conditional reduction are elementary consequences, not claimed first general finite-field matrix product distribution.

[3] The bilinear forms distance-regular graph has rank-one difference adjacency, a classical algebraic association scheme; our increments include zeros, obtained by uniform left and right vectors. Fourier calculation (10) and rank count agree with standard finite-field rank spectrum methods. We claim no first rank Fourier formula or new association scheme. Strong stationary time and separation inequality are classical methods (e.g. Aldous–Diaconis). The metric hierarchy and exact central profiles in this inversion-walk application are the candidate contribution.

Conventional direct queries “bilinear forms graph random walk mixing cutoff rank one matrices finite fields”, “rank-one random walk matrices finite field additive mixing separation”, “complete bipartite inversion walk uniform subset mixing rank matrix tournament Ai” returned adjacent distance-regular/bilinear forms theory, generic finite-field walk literature and rank-law results, not a matching full metric hierarchy or exact balanced/unbalanced TV profiles. Independent direct WRS (12,447 works) targeting “bilinear forms rank one walk cutoff” and “complete bipartite inversion walk cutoff” returned zero; exact Ai source gate already checked. These are provisional priority screens only; no peer-reviewed priority or external expert confirmation. The explicit conditional rank formulas are independently derivable and should be credited to any earlier exact shared application if further screening finds one.
