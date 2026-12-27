# Signed countable-ray necessity and exact expected-supremum phase for bounded random multiplicative discounts

Two independent internal mathematical/source audits passed. Companion to the [deterministic-discount theorem](../Proof.md). Same program, no separate named count. The nonnegative-mark critical threshold is exact prior Skiredj–Berrada; the retained distinct scope is signed canonical-ray necessity and expected supremum integrability phase. Random uniformly contractive bounded discounts, not general OP31.

## 1. Model, exact statement and sources

At each vertex of a rooted branching tree draw IID reproduction vectors (N,C_1,...,C_N), where N is nonnegative integer, 1<m=EN<∞, and constants 0<c_-≤c_+<1 satisfy c_-≤C_i≤c_+ a.s. for every existing child. No independence of sibling discounts or between N and discounts required. Vertex marks Y_v are IID real, independent of the entire reproduction/discount tree, with E log(1+|Y|)<∞ so each fixed-tree ray has a.s. absolutely convergent series. For a vertex v let R_v be product of discounts on its path from root, and D(t)=Σ_{v∈t,v≠root} R_v Y_v for infinite rays t. Extinction convention empty boundary sup=0. An initial finite root mark can be added without affecting boundedness. Let α>0 be the unique solution

    EΣ_{i=1}^N C_i^α=1.                                      (1)

Existence and uniqueness follow from continuous strictly decreasing expectation (dominated by N), starting at m>1, tending zero since c_+<1.

Theorem:
(i) E|Y|^α<∞ implies a.s. absolute uniform tail convergence over ALL finite paths and rays. No offspring higher-moment or LlogL assumption needed in this direction. In fact the lower bound c_->0 on discounts is not needed for this sufficiency, provided all C_i>0.
(ii) Assume the weighted LlogL condition

    E[Zα log^+ Zα]<∞,  Zα=Σ_{i=1}^N C_i^α.                 (2)

If E|Y|^α=∞, on survival a.s. supremum |D(t)|=∞ even over a countable tree-determined family of canonical rays whose sums individually converge. Thus within (2) the critical moment is exact. Condition (2) holds if EN log^+ N<∞ and, with c_->0, is equivalent to it up to harmless bounded values.
(iii) Under (2), exact expected absolute/signed supremum integrability (unconditional, zero on extinction): for α>1, iff E|Y|^α<∞; for α=1, iff E[|Y| log(1+|Y|)]<∞; for α<1, iff E|Y|<∞. In the three finite cases E sup_ray Σ R_v|Y_v|<∞ even without (2). Proof below.

This extends in the retained signed/expected-integrability senses the deterministic-geometric framework of Zhenyuan Zhang arXiv:2602.18919v1 https://arxiv.org/pdf/2602.18919 Thm1/Prop2 (which requires a higher offspring moment for sufficiency and no zero offspring for necessity; its deterministic Proposition2 already gives finite expected supremum in the α>1 regime under stronger offspring hypotheses), and independently reconstructs the now-prior critical mark exponent for this uniformly contractive bounded random-discount subclass of Aldous–Bandyopadhyay 2005 Open Problem31. Original source https://projecteuclid.org/journals/annals-of-applied-probability/volume-15/issue-2/A-survey-of-max-type-recursive-distributional-equations/10.1214/105051605000000142.pdf#page=28 allows general random weights (even some >1) and marks jointly distributed, so no full conjecture claim. Aïdékon–Hu–Shi arXiv:2409.01048v2 https://arxiv.org/pdf/2409.01048, journal DOI10.1007/s10114-026-4459-4 online15Jun2026, Thm1.3 proves strict inequalities in mark-tail exponent relative to t* for general BRW under their H1/H2 conditions; not an arbitrary critical-moment theorem. Credit that exact strict-exponent prior, Athreya1985 deterministic strict-exponent, Biggins weighted martingale, and standard many-to-one. **Mandatory direct later prior:** Abderrahman Skiredj and Ismail Berrada, *Persistent occupation and critical marked sums on branching random walks*, arXiv:2610.33897v1 (24 Oct 2026), https://arxiv.org/pdf/2610.33897, Thm2.7 independent nonnegative marks give critical-moment sufficiency without higher offspring moment (and also dependent marks under some offspring q>1); Cor2.9 discusses uniform convergence and attained maximum; Thm2.10 proves positive-tilted-drift necessity with E W log^+ W finite, including our uniformly bounded random-discount assumptions. Their Thm2.11 also establishes the deterministic-discount finite-mean offspring/sparse-tail universality obstruction. Their pp30–31 stopping-line conditional martingale identity is earlier prior for that mechanism. Therefore (i) and nonnegative-mark part of (ii) are already covered, and this proof is a simpler independent reconstruction on a bounded subclass, not a first critical theorem. Retain distinction of signed countably many individually convergent rays in (ii), and expected-supremum integrability (iii), not found explicitly in inspected prior text. Search provisional. No priority claim for ordinary/nonnegative critical threshold.

## 2. Expected total threshold count by tilted renewal spacing

Write S_v=−log R_v, each edge displacement X_i=−log C_i≥a=−log c_+>0; with lower discount bound also X_i≤b=−log c_-<∞. By (1), the measure

    μ_α(dx)=EΣ_i e^−α X_i 1{X_i∈dx}

is a probability law. The elementary many-to-one identity, proved by conditioning on each independent reproduction vector, says for any nonnegative function F of n path displacements,

    EΣ_{|v|=n} e^−α S_v F(X_{path})=E_α F(ξ_1,...,ξ_n),

where ξ_i IID μ_α. Let Q_n=ξ_1+...+ξ_n. Put p_v(u)=P(|Y|>u e^{S_v}). The expected number of all vertices with R_v|Y_v|>u is

    A(u)=EΣ_{v≠root}p_v(u)
        =Σ_{n≥1} E_α[e^{α Q_n}P(|Y|>u e^{Q_n})].

The latter is a tilted renewal sum. On every auxiliary path, Q_n increments ≥a, hence for fixed y≥0,

    Σ_{n≥1:Q_n<log(y/u)} e^{α Q_n}
       ≤ (1−e^−αa)^−1 (y/u)^α 1{y>u}.

Indeed the largest admissible term ≤(y/u)^α and previous terms decrease at least geometrically by e^−αa; if none, sum zero. This deterministic spacing bound avoids renewal regularity, moment assumptions or lattice subtleties. Integrate in independent y=|Y| and in the tilted path to obtain

    A(u)≤K u^−α E[|Y|^α 1{|Y|>u}].                          (3)

This yields finite A(u) at every positive threshold if E|Y|^α finite, including the difficult critical tail, not merely higher moment.

## 3. Ancestral-chain counting for random weights

Condition temporarily on the entire weighted tree. Mark probabilities on any ancestor at depth k satisfy p_v(u)≤p_k^*(u)=P(|Y|>u c_+^−k). With finite α moment, since c_+<1 we have

    B(u):=Σ_{k≥1}p_k^*(u)
       ≤Σ min(1,u^−α c_+^{α k} E|Y|^α)
       ≤K'(1+log(1/u)) for 0<u≤1.

For any h≥1, each last vertex v of depth k determines at most one chain for each choice of h−1 earlier depths; IID marks independent conditional tree. The expected conditional #chains of h marks above u along one ancestral line is therefore at most Σ_v p_v(u) B(u)^{h−1}/(h−1)!. Unconditioning and (3) show that probability of any path with ≥h such marks is ≤

    A(u) B(u)^{h−1}/(h−1)!.

At u=2^-j and h_j=ceil(K''(j+1)) for K'' sufficiently large, the factorial lower bound gives summable exponential decay in j, just as in deterministic companion, because A(2^-j)≤Ce^{j α log2} and B=O(j). Borel–Cantelli controls all paths simultaneously. For each fixed u>0 the global number above u is finite a.s. by finite expectation A(u). Dyadic summation then bounds the total contribution of weights ≤2^-J uniformly along any path by a random constant times Σ_{j≥J}(j+2)2^-j→0. All larger weights are globally finite, thus disappear beyond a finite random depth. This proves absolute uniform tail convergence under only finite m and α mark moment, with no use of Biggins theorem in sufficiency. Since partial ray sums depend on finitely many levels and boundary paths have their tree ultrametric, this also gives a continuous boundary function.

## 4. Weighted stopping-line lower counts on survival

For necessity assume both bounds on discounts and weighted LlogL (2). Invoke Biggins' martingale theorem, direct Lyons *A Simple Path to Biggins’ Martingale Convergence for Branching Random Walk* arXiv:math/9803100, author PDF https://rdlyons.pages.iu.edu/pdf/biggins3.pdf p2. In his notation m(α)=EΣ e^-αX_i=1 and m'(α) is usual derivative −EΣ X_i e^-αX_i (the displayed sign in OCR is clarified by the following spine formula). Finite derivative and strict entropy drift condition αm'(α)/m(α)<log m(α)=0 hold since a≤X_i≤b and EΣ e^-αX_i=1, so m'(α)∈[−b,−a]. Weighted LlogL (2) is precisely E[⟨α,L⟩ log+⟨α,L⟩]<∞. Therefore

    W_n=Σ_{|v|=n} e^-α S_v → W in L1 and a.s.,
    EW=1, W>0 a.s. on survival, W=0 on extinction.

Fix t>0. Let L_t be first crossing line of vertices S_v≥t whose parents have S<t. Since edge displacements ≥a>0 and locally finite tree, each such line is finite, with depths ≤ceil(t/a), and S_v∈[t,t+b]. It may be empty on extinction. The stopping-line information ℱ_t reveals offspring and discounts of all vertices with S<t, including their children crossing the level, but not reproduction at the line vertices. This is a finite-depth exploration and line subtrees are independent fresh weighted trees conditional on ℱ_t: prove by sequentially revealing reproduction only at already-discovered eligible vertices; each decision to reveal is measurable before that vertex's reproduction, and independent unrevealed variables retain original laws. The sigma-fields increase in t and exhaust whole weighted tree, since every vertex has finite S. Branching decomposition, for each fixed t and all sufficiently deep generations, assigns each deep vertex to a unique ancestor on L_t; passing to W using finite line yields

    W=Σ_{v∈L_t} e^-α S_v W^(v),

where W^(v) are independent copies of W conditional ℱ_t. Hence

    W_t:=Σ_{v∈L_t} e^-α S_v=E[W|ℱ_t].

Use this identity along any deterministic increasing sequence t_j→∞, the martingale convergence theorem and exhaustion to conclude W_{t_j}→W a.s. No claim of continuity in t needed. In particular on survival line cardinality N_j=|L_{t_j}| obeys N_j≥e^{α t_j} W_{t_j}, because every line weight ≤e^-α t_j.

Choose t_j=j(b+1), j≥1. Overshoot bound S∈[t_j,t_j+b] makes all these line sets disjoint (intervals nonoverlapping), regardless of genealogy. Conditional ℱ_{t_j}, count I_j of line vertices with infinite descendant subtree is Bin(N_j,s), where s=P(ordinary GW survival)>0. Although W is not ℱ_{t_j}-measurable, for any deterministic lower cutoff e^{α t_j/2} a Chernoff bound conditioned on ℱ gives

    P(I_j < sN_j/2, N_j≥e^{α t_j/2})
       ≤exp(−c_s e^{α t_j/2}).

These bounds summable. On survival W>0 implies N_j≥e^{α t_j/2} eventually, so Borel–Cantelli gives I_j≥(s/2)N_j≥(sW/4)e^{α t_j} eventually a.s. This is a quenched eventual lower count of immortal vertices on disjoint lines; no independence of line sizes or survival flags across j asserted.

## 5. Necessity at the critical moment, including signs

For fixed u>0 and conditioned on such a surviving weighted tree, marks on the disjoint immortal line vertices are independent. Each v∈L_{t_j} satisfies S_v≤t_j+b, so its probability of R_v|Y_v|>u is at least P(|Y|>u e^{t_j+b}). Consequently sum of these probabilities over immortal line vertices is at least

    C_tree Σ_{j large} e^{α t_j} P(|Y|>u e^{t_j+b}).

By geometric interval comparison for t_j=j(b+1), this series diverges exactly if E|Y|^α=∞, for any fixed u>0. To see, put thresholds x_j=u e^{t_j+b} and note x_{j+1}/x_j=e^{b+1}>1; ∫_0^∞ αx^{α−1}P(|Y|>x)dx on each interval is bounded above and below by constants times x_j^α times tail at endpoints, and x_j^α is fixed multiple of e^{αt_j}. Finite initial intervals irrelevant. Thus conditional Borel–Cantelli gives arbitrarily large discounted marks on immortal vertices, a.s. simultaneously for integer thresholds.

The canonical-ray sign argument in deterministic companion §3 applies unchanged: choose for each immortal vertex v one ray through v depending only on weighted tree, countably many. Their series individually absolutely converge a.s. because R_{t_k}≤c_+^k and E log(1+|Y|)<∞. Conditional on tree and magnitudes for symmetric Y, for any chosen large immortal mark its independent sign gives canonical-ray absolute value at least its magnitude with probability≥1/2 even conditional on all other signs. Hence conditional probability of unbounded supremum at least1/2, and tail 0–1 (finite sign flips uniformly bounded across rays) upgrades to one. For nonsymmetric Y, independent-copy difference symmetric, tail ≥P(|Y|>2x)P(|Y'|≤x), hence infinite α moment also for difference; if original canonical sup bounded almost surely given tree, both copies bounded contradict difference, and conditional mark tail 0–1 forces original unbounded almost surely. This proves necessity on survival for actual convergent sums. In particular α critical moment criterion is exact under (2) (which includes E NlogN finite). No necessity claim without weighted LlogL or lower bound c_->0: large overshoots or martingale degeneration would alter the count argument.

## 6. Sharp expected supremum integrability in this subclass

Above chain bound also gives E maximal path count at threshold u≤1 bounded by C(1+log(1/u)) if α moment finite (sum the factorial probability estimate over h, using h≥K(1+log(1/u)) as in deterministic companion). For u>1 maximal path count bounded by total count A(u). Integrating level counts over u (layer cake, supremum over countable finite paths is measurable) gives finite expected maximum absolute sum if ∫_1∞ A(u)du<∞, as small-u log integral finite. When α>1 this follows from (3) and finite α moment. When α=1 it follows from (3) and E[|Y|log(1+|Y|)]<∞ by Tonelli. When α<1 and E|Y| finite, easier use EΣ_v R_v|Y_v|=E|Y| Σ_{n≥1}(EΣ C_i)^n<∞, since EΣ C_i≤c_+^{1−α} EΣ C_i^α<1. None require (2).

Necessity of these expected bounds under (2):
- If α>1 and α moment infinite, a.s. unbounded on survival (already proved), positive survival probability, so expected sup infinite.
- If α<1 and E|Y| infinite, select any immortal vertex v at positive depth and its canonical ray, given surviving weighted tree. For symmetric marks, conditional sign inequality gives P(M>u|tree,mags)≥1/2 if R_v|Y_v|>u; integrating in u yields E[M|tree]≥(R_v/2)E|Y|=∞. For nonsymmetric marks difference has infinite first absolute moment and symmetric; triangle inequality forces original E[M|tree]=∞ since both copies identical. Thus unconditional expected sup infinite.
- If α=1 and E|Y| infinite, same argument. Otherwise E|Y| finite but E[|Y|log(1+|Y|)]=∞. On surviving weighted tree, choose the disjoint immortal line vertices from §4 at all sufficiently large j. The maximum M_mark over these vertices satisfies
    P(M_mark>u|tree) ≥ 1−exp[−C_tree A_-(u)],
    A_-(u)=Σ_{j≥J_tree} e^{t_j}P(|Y|>u e^{t_j+b}).
  By geometric spacing and finite EY, A_-(u)≤C u^-1 EY→0. Thus conditional tail ≥C'_tree A_-(u) for all sufficiently large u. For any fixed lower integration limit u0≥1, integrate A_-(u) over u≥u0: for fixed y, contribution equals Σ_{j≥J}(e^-b y−u0 e^{t_j})_+. For y large this is ≥c y log y by counting all t_j≤log(y/(2u0e^b)), each term ≥e^-b y/2. Infinite E Ylog(1+Y) gives infinite conditional expected M_mark. For symmetric marks canonical sup M has conditional sign probability ≥1/2 to exceed any threshold exceeded by M_mark, by selecting one such vertex depending only on magnitudes. Tonelli yields E M infinite. For nonsymmetric, Y−Y' has infinite log-moment-weighted first moment via tail comparison above and same finite first moment, then symmetric and triangle inequality transfer. This proves necessity.

Together these show exact expectation criterion for signed canonical sup and hence for full absolute/signed ray sup under (2); for positive cases uniform convergence ensures the full ray sup is measurable (continuous on compact locally finite tree boundary, or finite-path bound).

## 7. Scope

The result allows all bounded uniformly positive strict-contraction discounts, arbitrary sibling correlations and offspring dependence, independent IID marks with arbitrary signs. It covers a real random-multiplicative subclass beyond the fixed geometric model, and exact critical case rather than strict tail exponents. It does not cover some weights≥1, zero or arbitrarily tiny discounts for necessity, weighted martingale degeneracy, or joint dependence of mark and reproduction. No full Aldous–Bandyopadhyay Open Problem31 solve. Biggins and many-to-one are classical; Skiredj–Berrada already prove the nonnegative threshold and stopping-line martingale converse. The spacing-controlled tilted mark intensity and elementary ancestral-chain counting are an alternate elementary argument on the bounded subclass; the retained signed countable-ray converse and exact expected-supremum integrability phase are provisional distinct contributions. Two independent mathematical/source audits passed; external priority remains provisional and no external validation.
