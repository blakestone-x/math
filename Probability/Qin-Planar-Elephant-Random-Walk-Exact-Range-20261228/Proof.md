# Exact planar elephant range at and above criticality

**Two independent mathematical and source audits passed; no priority or external acceptance claim.**

## 1. Source and claim

Shuo Qin, *Cover times and ranges of elephant random walks*, arXiv:2609.17264v1 (15 September 2026), https://arxiv.org/abs/2609.17264 ; PDF https://arxiv.org/pdf/2609.17264#page=25. Question 3, printed p.25, explicitly asks whether the range normalized by n/log n has a positive deterministic probability and L1 limit for d=2 and memory p∈[5/8,1), and its dependence on p. Theorem 1.4(i) already proves limit π for p<5/8, which we credit, and the paragraph before Question 3 notes that expected range is of order n/log n throughout. We answer exactly the remaining fixed-p range; no claim about torus cover-time constants, second-order fluctuations or p varying with n.

Let the planar elephant walk start at zero with uniform first direction, and each new direction copy a uniformly sampled past direction with probability p and choose uniformly from the other three with probability 1−p. Set α=(4p−1)/3. Let S_i be position and R_n={S_0,...,S_n}. Then, for every fixed 5/8≤p<1,

    (log n)/n |R_n| → 3π/[8(1−p)] in probability and L1.

In particular the coefficient at criticality is π, matching the known diffusive law continuously. The coefficient grows to infinity as p approaches 1 from below, and no endpoint assertion at p=1 is intended.

Direct source and priority screen: current arXiv abstract and PDF v1, printed pp.24–26, source §4.1 Lemma4.1(iii), Lemma5.2 (87), Lemma2.1, and earlier Qin *Recurrence and transience of multidimensional elephant random walks*, arXiv:2309.09795v5, published Annals of Probability 53 (2025), Proposition1.5 (nonzero supercritical limit), are dependencies. The author's research list https://sites.google.com/view/shuoqin/research and institution https://bimsa.net/people/ShuoQin/ list related work, including one-dimensional escape and distinct excited reinforced models. Live blakestone-x/math exact source ID search yielded no result. Queries exact source ID, planar elephant range, and site-restricted WRS, Left to Solve and AI Proof Watch yielded source records but no exact independent theorem. These screens are not proofs of absence; priority provisional. 

## 2. Count and position martingales; local entropy

Let F_i be the natural past of the walk. For each direction e, Δ_i(e)=# occurrences through i minus i/4. The next-step distribution is q_i(e)=1/4+αΔ_i(e)/i. Its mean vector is α S_i/i. Since α∈[1/2,1), all probabilities have uniform lower bound (1−α)/4. Put

    c_j=∏_{t=1}^{j−1}(1+α/t) ∼ j^α/Γ(1+α).

Both Δ_j/c_j and S_j/c_j are vector martingales, because E[Δ_{j+1}|F_j]=(1+α/j)Δ_j and likewise for S_j. Their one-step differences are bounded by C/c_{j+1}, using bounded increments and |Δ_j|+|S_j|≤Cj. In particular E||Δ_j||²≤Cj log(j+1) if α=1/2, ≤Cj^{2α} if α>1/2. This also follows from source Lemma2.1. For α>1/2 the count-vector and position martingales converge a.s. and in L2. Crucially the position limit is almost surely nonzero, by Qin's earlier Proposition1.5 in dimension two. We use this known theorem, not just a nonzero variance.

We record two entropy estimates, with TV bounded by sqrt(D/2). Uniformly for 1≤ℓ≤i, the conditional law P_{i,ℓ} of the next ℓ increments obeys

    D(P_{i,ℓ} || uniform^⊗ℓ) ≤ C [ℓ||Δ_i||²/i² + ℓ²/i²].       (1)

This is source Lemma4.1(iii); it follows by summing one-step entropy ≤C||Δ_j||²/j² and the conditional second moment from the martingale. We also need a more informative comparison with the frozen law q_i:

    D(P_{i,ℓ} || q_i^⊗ℓ) ≤ C [ℓ³||Δ_i||²/i⁴ + ℓ²/i²].          (2)

Indeed, conditioned on F_i, the martingale decomposition at j=i+r gives

    E||Δ_{i+r}/(i+r)−Δ_i/i||² | F_i
       ≤ C [(r/i²)²||Δ_i||² + r/i²].

For the deterministic term use c_{i+r}/[(i+r)c_i]−1/i=O(r/i²), uniformly for r≤i, by the product expression; for the random term use orthogonality and c_{i+r}² Σ_{s=i}^{i+r−1} c_{s+1}^{−2}≤Cr. One-step relative entropy between q_{i+r} and q_i is at most C||q_{i+r}−q_i||² via D(P||Q)≤Σ(P−Q)²/Q and the positive lower bound. The chain rule, summing r=0,...,ℓ−1, proves (2). These are conditional estimates, no independent future count-state assumption.

A second source dependency, Lemma5.2 (87), printed p.26, gives for all m≥0,k≥1 and dimension 2,

    sup_{x∈Z²} P(S_{m+k}−S_m=x | F_m) ≤ C/k a.s.              (3)

The simultaneous inequality for countable targets/times applies to an F_m-measurable target as well. It is a bound for the actual elephant, not a comparison to an unconditional SRW.

## 3. Classical planar walk facts and uniform small-bias escape

For iid uniform planar walk W, let a_l denote the probability of no positive-time return by l. Classical E|{W_0,...,W_l}|∼π l/log l (also used in Qin §5.1). Reversal of iid increments gives E range =Σ_{j=0}^l a_j, and a_j decreases, hence a_l∼π/log l. To see the monotone density implication explicitly, difference sums up to λl and l or up to l and l/λ bound a_l above and below; after dividing by block length both leading asymptotics are π/log l. Also E L_l∼(1/π)log l for local time L_l=Σ_{j=0}^l1{W_j=0}, by even-time local CLT P(W_{2j}=0)∼1/(π j). And E L_l²≤2(E L_l)² by summing ordered pairs and the Markov property. Thus for some absolute c>0, P(L_l≥c log l)≥c for all large l by Paley–Zygmund.

Now consider any iid law q on the four directions tending to uniform, with nonzero drift μ=(q_{+1}−q_{−1},q_{+2}−q_{−2}). Define

    Z=2 sqrt(q_{+1}q_{−1})+2 sqrt(q_{+2}q_{−2}),
    q*_{±j}=sqrt(q_{+j}q_{−j})/Z.

Exponential tilt yields exact P_q(W_r=0)=Z^r P_{q*}(W_r=0): in a zero-displacement word the positive and negative counts for each axis agree. The identity 1−Z=Σ_j(sqrt(q_{+j})−sqrt(q_{−j}))² implies 1−Z ≍||μ||² uniformly near uniform. For centered q* the even-time return probability is (1+o(1))/(π j) as j→∞, q*→uniform, uniformly in such joint limits; also ≤C/j for all j≥1. For completeness, write q*_{±1}=a,q*_{±2}=b,a+b=1/2, a,b near1/4, and use Fourier inversion of (2a cos t1+2b cos t2)^{2j}. Only (0,0) and (π,π) on the torus have absolute value 1, each with uniform quadratic Gaussian bound and expansion. The contribution from the complement of fixed neighborhoods is geometrically small. Each Gaussian integral, after the scale sqrt(j), is 1/(8π j sqrt(ab)); their sum tends 1/(π j). This proves both the uniform relative asymptotic and the uniform bound.

It follows that G_q(0)=Σ_{r≥0}P_q(W_r=0)∼(1/π)log(1/(1−Z²)) as q→uniform with μ≠0, since Σ_{j≥1}Z^{2j}/j=−log(1−Z²) diverges and finite initial terms are bounded. Exact infinite no-return probability is 1/G_q(0), by renewal of returns. The finite no-return probability at l differs from the infinite one by ≤Σ_{r>l}P_q(W_r=0)≤CΣ_{j>l/2} Z^{2j}/j. In particular if l||μ||²≥n^δ with fixed δ>0, this tail is exponentially small in n^δ (with constants adjustable). 

## 4. Upper bound on expected range

Put b=2(1−α)∈(0,1], choose C0=16, m0=floor(n/log² n), and l_-=floor(n^b/log^{C0} n). Cover [m0,n] by successive full blocks of l_- increments and a final remainder. The initial segment and remainder contribute ≤m0+l_-+2=o(n/log n). On full blocks with start m≥m0, the unconditional expected conditional entropy to uniform, from (1) and the second moment bounds, is at most

    C[ l_- m0^{2α−2} + l_-²/m0² ] for α>1/2;
    C[ l_- log n/m0 + l_-²/m0² ] for α=1/2.

Each is o(log^−2 n), uniformly in starts (l_-≤m0 for n large). Jensen and Pinsker show that the expected block range, divided by l_-+1, differs from the iid uniform value by o(1/log n), uniformly. Summing all full block ranges as an upper bound on the union gives

    limsup E[(log n)|R_n|/n] ≤ π/b,                              (4)

since log l_-∼b log n. Qin already used an entropy-block argument for the diffusive result and noted its applicability for order bounds in the remaining regimes; the essential new part is the lower bound with the exact matching coefficient.

## 5. Supercritical lower bound: frozen drift and long-return suppression

Assume α>1/2. Fix ε∈(0,1), choose δ>0 with δ<2α−1 and 3δ<4α−2, and take l=floor(n^{b+δ}). Thus l=o(n) by a power. For each η>0 select finite M and m>0 such that the simultaneous good event

    G_n={max_{εn≤i≤n}||Δ_i||≤M n^α, min_{εn≤i≤n}||S_i||≥m n^α}

has liminf probability at least 1−η. Existence follows from almost-sure convergence of the normalized count and position martingales, with the position limit nonzero; the factors c_i/n^α are uniformly comparable to positive constants for i≥εn. For fixed M,m the good event need not have probability tending to 1, and we send η down to zero at the end.

For each eligible i from ceil(εn) through n−l, let I_i be the indicator of no return to S_i in the next l steps, and p_i=E[I_i|F_i]. On the time-i good state, q_i approaches uniform and its drift norm is between fixed positive multiples of n^{α−1}. From (2), TV to the frozen iid law is bounded by a polynomially small term, uniformly on these states: l²/i²=O(n^{2(b+δ−1)}) and l³||Δ_i||²/i⁴=O(n^{2−4α+3δ}). The iid estimates of §3 yield

    p_i = (π/b+o(1))/log n                                    (5)

uniformly on good states, because l||μ||²≥c n^δ and log(1/||μ||²)=b log n+O(1). This estimate holds even though the physical drift fluctuates, because the entire conditional increment block was compared in TV.

We also show that long returns do not occur among these macroscopic times, with high probability on G_n. For fixed εn≤i<j≤n, on |S_i|≥m n^α, if S_j=S_i then the position martingale M^S_j=S_j/c_j must move by norm

    ||M^S_j−M^S_i||=||S_i||(1/c_i−1/c_j) ≥ C(ε,m,α)(j−i)/n.

The last inequality follows from summing 1/c_t−1/c_{t+1}=(α/t)/(c_t(1+α/t)), over i≤t<j≤n. Azuma applied to the two coordinates, conditional on F_i, with increments bounded by C_ε n^−α, shows

    P(S_j=S_i | F_i) ≤ 4 exp(−c (j−i)n^{2α−2})

on the good time-i state. Union bound over at most (n+1)² pairs with j−i≥l gives o(1), since l n^{2α−2}~n^δ. Thus on G_n except for an event of probability o(1), every eligible I_i=1 is an actual last visit up to n.

The martingale residuals D_i=I_i−p_i are not independent, but for j≥i+l they are orthogonal since D_i is F_j-measurable and E[D_j|F_j]=0. They are bounded by 1, so E(Σ_i D_i)²≤Cnl. Therefore (log n)/n Σ_i D_i→0 in L2. On G_n, (5) yields sum p_i at least (1−ε−o(1))(π/b)n/log n. Actual last visits are distinct sites. Combining with the long-return bound proves, for every fixed ε and η, that the liminf probability of normalized range at least (1−ε)π/b−o(1) is ≥1−η. Sending η and ε to zero gives the desired one-sided lower bound in probability.

## 6. Critical lower bound: late-return clustering

Assume α=1/2 and fix ε∈(0,1). Take l=floor(n/log^{16} n), and define

    G_n={||Δ_m||≤sqrt(n) log³ n for all ceil(εn)≤m≤2n}.

By the count martingale, E||Δ_{2n}/c_{2n}||²=O(log n), the vector maximal L2 inequality, and max_{m≤2n}c_m≤C sqrt(n),

    P(G_n^c)=O(log^−5 n)=o(1/log n).                          (6)

On any good state at time m≥εn and ≤n, (1) shows TV of the conditional next l increments to uniform is O(log^−5 n) (the term l||Δ_m||²/m²≤C_ε log^−10 n). The same bound holds for half-blocks. For eligible i from ceil(εn) through n−l, let I_i,p_i as in §5. Consequently p_i=(π+o(1))/log n uniformly on good states. The orthogonal-residual variance O(nl) again gives negligible normalized residual.

The key issue is that critical drift cannot suppress all returns after l, so I_i may overcount actual last visits. We bound those errors via the cluster of returns after a first late hit. Let h=floor(l/2), H_i={no return to S_i through i+h}; then H_i is F_{i+h}-measurable. On good time-i states its conditional probability is (π+o(1))/log n, so by (6) P(H_i)=O(1/log n), uniformly. Define

    V_i=Σ_{k=i+l+1}^{n+l} 1{S_k=S_i}.

For every k in this sum condition at time i+h and apply (3) to the F_{i+h}-measurable target S_i−S_{i+h}. Thus

    E[1_{H_i} V_i] ≤ C P(H_i) Σ_{k=i+l+1}^{n+l} 1/(k−i−h)
                   = O(loglog n/log n),                     (7)

uniformly. There are at most n+l terms and the smallest denominator is at least l/2, so the harmonic sum is O(loglog n).

Let T_i be the first return strictly after i+l, possibly infinite. On A_i={H_i, T_i≤n, ||Δ_{T_i}||≤sqrt(n)log³ n}, a stopping-time event measurable at T_i, the conditional next l increments have the same TV bound as from a deterministic good time state, by conditioning on T_i=m. The SRW local-time Paley–Zygmund estimate (§3) implies probability at least c of ≥c log n visits to S_{T_i}=S_i in the interval [T_i,T_i+l], including the initial time. These visits all lie in the summation defining V_i. Hence integrating the conditional bound gives E[1_{H_i}V_i]≥c² log n P(A_i), and (7) yields

    P(A_i)=O(loglog n/log² n).

If I_i=1 but i is not the last visit, then H_i and T_i≤n. Such an event lies in A_i or G_n^c, so uniformly in eligible i its probability is o(1/log n). The expected number of false local last visits is o(n/log n), and their normalized count converges to zero in probability by Markov. This argument does not assume that later returns are independent, nor use a weak drift approximation over a time of order n.

Combining with (6), uniform p_i and the residual variance, the normalized true range is at least (1−ε)π−o_P(1); send ε down to zero.

## 7. L1 and scope

Let X_n=(log n)|R_n|/n, r=π/b. We proved P(X_n<r−ξ)→0 for each ξ>0. Since X_n≥0, bounded convergence in probability gives E(r−X_n)_+→0. Identity

    E|X_n−r|=E X_n−r+2 E(r−X_n)_+

and (4) imply E|X_n−r|→0, giving probability convergence as well. In terms of p, b=8(1−p)/3. At p=5/8 the critical calculation yields r=π exactly.

The proof depends on the known nonzero supercritical normalized position theorem and the uniform conditional point-probability estimate from the actual source. It uses only finite windows for global lower bound, with martingale drift suppression supercritically and conditional late-hit clustering critically. The iid comparison in §3 uses both period-two saddle neighborhoods; omission of the second would give an erroneous factor two. This is an exact first-order range law for all fixed critical and supercritical memory parameters, not an a.s. law or torus result.
