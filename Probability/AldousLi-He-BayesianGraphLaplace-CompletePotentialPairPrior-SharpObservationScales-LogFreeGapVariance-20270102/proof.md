# Sharp observation scales and log-free gap variance for the complete-pair Bayesian graph Laplacian

2 January 2027. Independent mathematical reconstruction requested.

## 1. Problem, model and exact statements

David Aldous's author page *Spectral gap of Bayesian graph Laplacian*, https://www.stat.berkeley.edu/~aldous/Research/OP/gap_ion.html , poses two questions: whether the sampled spectral gap concentrates near its expectation for large graphs, and how long observation must continue for the posterior gap to approximate the true gap. The page describes independent Poisson observations followed by independent posterior weights. Its displayed density prefactor is inverted: the integral of p(k; tx) over x>0 is 1/t, so the normalized flat-prior density is t p(k;tx), not t^{-1}p(k;tx). The flat prior also does not give the exponential initial law asserted on the page. The proper rate-one exponential prior does. We keep both readings distinct. These corrections and a resistance-sensitive sufficient time and concentration theorem are already established in the exact December 7, 2026 paper by Zixuan He [H], WRS-P004067 v1, actual pp.1–6. They are not new here.

In the **complete potential-pair** model, let the deterministic symmetric true rates a_{ij}=a_{ji}≥0 be specified for every 1≤i<j≤n, zero rates allowed. The graph of positive rates is assumed connected when relative gap errors are discussed. The statistical model puts a prior on *every* pair, not just on a previously supplied true edge support. Let t≥0, N_e∼Poisson(t a_e) independently, and let W_e conditional on the counts be independent Gamma(1+N_e,t+b) weights (shape and rate), b=0 or 1. Put s=t+b>0; b=0 is allowed only for t>0, b=1 includes t=0. The true graph is deterministic; all probabilities below are conditional on its true rates, and, unless explicitly conditioned further, include both the counts and the posterior draws. We assert fixed-time marginals and moving deterministic time sequences, not a simultaneous continuous-time posterior coupling.

Write P=I−11^T/n for the orthogonal projection onto H=1^⊥. Write B_e=(e_i−e_j)(e_i−e_j)^T and L(w)=Σ_e w_e B_e. All smallest eigenvalues in this paper are on H; thus γ=λ_min(L(a)|H) is the true gap, and G_b(t)=λ_min(L(W)|H) is the sampled posterior gap. Let D=max_i Σ_{j≠i}a_{ij}. For t>0 define the bias-corrected sampled scalar
    C(t)=((t+b)G_b(t)−n)/t .
This scalar is not the spectral gap of a nonnegative weighted graph in general; it can be negative. It is the minimum eigenvalue on H of the affine matrix estimate ((t+b)L(W)−nP)/t. No minimax claim over all possible statistical estimators is made.

**Theorem 1 (exact variance control).** In the more general known-potential-edge model where the e's range over any fixed simple edge set (not necessarily all pairs), the sampled gap satisfies
    Var(G_b(t)|N) ≤ 4 E[G_b(t)|N]/s,
    Var(G_b(t)) ≤ 4 E[G_b(t)]/s + 4tD/s².                  (1)
In the complete-pair model in particular,
    Var(G_b(t)) ≤ (4n+12tD)/s² .                          (2)
The estimates hold for both prior conventions, including t=0 for the proper prior. They concentrate the gap around its **actual** expectation rather than the generally different gap of the mean matrix. There is no logarithmic dimension factor in (1) or (2). The first term reflects posterior sampling and the second observation randomness. Exact constants need not be optimal.

**Theorem 2 (finite-sample centering).** In the complete-pair model the mean matrix satisfies
    E L(W)=(nP+tL(a))/s,        m_b(t)=(n+tγ)/s .          (3)
For every x>0,
    P( |G_b(t)−m_b(t)| > [2√{(n+4tD)x}+2x]/s )
          ≤ 2(n−1)e^{−x}.                                (4)
Consequently, with an absolute C,
    |E G_b(t)−m_b(t)| ≤
       C [√{(n+tD)log(2n)}+log(2n)]/s .                  (5)
Equation (4) is explicitly the identity-reference specialization of He's more general known-support resistance-sensitive Theorem 1; we credit the transform and matrix tail. Its extension to zero true rates is immediate for the complete-pair likelihood and is shown below for precision.

**Theorem 3 (sharp all-moving-time diffuse witness).** Fix d>0 and take the true rates a_{ij}=d/(n−1), so D=d and γ_n=nd/(n−1). For any deterministic sequence t=t_n≥0 with s>0 (and b possibly varying),
    sG_b(t)=n+tγ_n−(√2+o_P(1))√{n(1+2td/(n−1))log n}.     (6)
For t>0, equivalently,
    C(t)−γ_n=−(√2+o_P(1))√{n(1+2td/(n−1))log n}/t.        (7)
This is a direct but useful application of the triangular-array extreme-eigenvalue theorem of Ding–Jiang [DJ], fully credited. It is valid even for t/n→∞ and t→0.

**Theorem 4 (exact uniform consistency scales).** Fix D_0>0 and let deterministic graphs vary with n subject only to D≤D_0. Uniform convergence in probability of the raw posterior gap to the true gap,
    sup_{a:D≤D_0} P(|G_b(t_n)−γ|>ε)→0 for every ε>0,
holds if and only if t_n/n→∞. For the corrected sample C(t), the analogous assertion holds if and only if
    t_n/√(n log n)→∞.                                   (8)
Both necessity statements already hold on the single diffuse family of Theorem 3, whose gap tends to d>0 for any chosen d≤D_0. Thus the same sharp scales hold for relative errors on any fixed nonempty class D≤D_0 and γ≥γ_0>0 that contains a diffuse family of this kind (for example 0<γ_0≤D_0). The sufficient scales hold for all such positive-gap classes; we do not claim necessity for every smaller restricted class.

More precisely, in the raw model if t_n/n→c∈(0,∞), then G_b(t_n)−γ→1/c in probability uniformly over D≤D_0. If t_n/n→0, the raw error diverges positively in probability uniformly. In the debiased model on the diffuse family, if t_n/√(n log n)→c∈(0,∞), then
    C(t_n)−γ_n→−√2/c.                                    (9)
If this ratio tends to zero the error diverges negatively in probability. Conversely t_n/√(n log n)→∞ gives uniform consistency by (4). In fact the uniform worst-case leading error absolute coefficient is √2 for t_n=o(n) at every t_n>0:
    sup_{a:D≤D_0} P( t_n |C(t_n)−γ| > (√2+ε)√(n log n) )→0
for every ε>0, and (7) gives the matching constant. Here the supremum is of probabilities, not a simultaneous event over all possible graphs.

Finally, for D≤D_0 and γ≥γ_0>0, the raw sampled gap concentrates relatively around its actual expectation at *every* deterministic t_n≥0 allowed by its convention:
    sup_a P(|G_b(t_n)/E G_b(t_n)−1|>ε)→0.                 (10)
The absolute concentration bound (2) is valid even when relative gap assumptions are absent, and gives absolute concentration around its own mean when t_n≫√n. This is a sufficient scale, not claimed sharp for that different centering problem. In particular concentration around the expectation at short observation times does not imply estimation accuracy; the prior induces a large deterministic gap.

**Theorem 5 (conditional posterior mean removes sampling noise).** Let \bar L_b(t)=E[L(W)|N]=(nP+L(N))/s. Correct its smallest eigenvalue in the same manner:
    \bar C(t)=[s λ_min(\bar L_b(t)|H)−n]/t
         = λ_min(L(N)|H)/t .
For t>0 and x>0,
    P(|\bar C(t)−γ|> [2√{2tD x}+2x]/t) ≤ 2(n−1)e^(−x).    (11)
Thus t≫log n is sufficient uniformly for bounded D (and fixed positive gap for relative errors). The order log n cannot be reduced for uniform consistency of this estimator: the diffuse family with degree d has \bar C(t)=0 with probability tending to one when t d≤(1−ε)log n, for any fixed ε>0. Unlike (8), these are order statements, not an exact iff for every constant multiple of log n; the sharp threshold may depend on the error tolerance. Equation (11) is a familiar Poisson matrix-tail specialization and is included only to contrast a posterior draw with the conditional mean matrix.

The complete-pair prior thus creates two different obstacles: its raw deterministic pseudocount of n/s and its sampled independent unit-exponential Laplacian noise of order √(n log n)/s. Removing the former does not remove the latter. Substituting the conditional mean matrix removes that source of noise. The result is about the full n-vertex gap, not the giant-subgraph gap studied in Aldous–Li and our separate frequentist paper [AL27].

## 2. Exact factorization and the known matrix tail

An independent Gamma(1+N_e,s) draw can be generated as
    s W_e = Y_e=E_{e,0}+ Σ_{j=1}^{N_e} E_{e,j},
where the E's are independent rate-one exponentials, independent of all counts. At a fixed t this realizes the count-conditioned law exactly, and the whole collection Y_e is independent across e. It is convenient to write
    Y_e=E_{e,0}+J_e,              E J_e=t a_e .
For a true zero rate the J_e term is exactly zero, but E_{e,0} remains a genuine posterior pseudocount, as required by the chosen complete-pair prior. This is the mathematical reason restricting a prior to known positive edges would be a different model.

He [H], equation (1)–(2), computed exactly the unscaled scalar transform (our Y_e convention):
    E e^{u Y_e}=(1−u)^{-1} exp(t a_e u/(1−u)),     u<1;
    E Y_e=1+t a_e,       Var(Y_e)=1+2t a_e.
For |u|<1 its centered logarithm obeys
    log E e^{u(Y_e−1−ta_e)}
        =Σ_{k≥2}(1/k+t a_e)u^k
        ≤ (1+2t a_e) u²/[2(1−|u|)] .                    (12)
The same formulas hold if a_e=0. This is exactly the input of [H], Theorem 1, proved there from Tropp's trace-Laplace master tail [Tr, Theorem 3.6] with arbitrary deterministic reference. We restate the identity-reference calculation so the extension to all potential pairs is transparent.

The rank-one matrix B_e has sole nonzero eigenvalue 2; B_e²=2B_e. Thus on H, for 0<θ<1/2, (12) and diagonalization of B_e yield
    log E exp(± θ(Y_e−1−ta_e) B_e)
      ≼ θ²(1+2ta_e) B_e/(1−2θ).
On H one has Σ_{i<j} B_{ij}=nI_H and ||L(a)||≤2D, the latter from
    Σ_(i<j) a_ij(v_i−v_j)² ≤2 Σ_i d_i v_i² ≤2D ||v||².
Therefore the sum of all the matrix log transforms is bounded above by
    θ²(n+4tD)I_H/(1−2θ).
Tropp's bound and trace estimate in dimension n−1 give a one-sided tail of (n−1) exp(−θ z+θ²(n+4tD)/(1−2θ)). Taking θ=√x/(√(n+4tD)+2√x) and z=2√{(n+4tD)x}+2x gives exponent exactly −x. The union of both signs proves
    P(|| L(Y)−nI_H−tL(a)||>2√{(n+4tD)x}+2x)
        ≤2(n−1)e^(−x).                                  (13)
Our use of Tropp, scalar transform and the deterministic reference shift is precisely an instance of [H] rather than an independent rediscovery. Nonzero true rates on all pairs were already within their known-support formulation; allowing zero rates in the prior's potential support does not disturb the computation.

The identity (3) follows from the means of Y_e and the complete Laplacian formula. Since the additive nI_H is scalar, the gap of this mean matrix is exactly m_b(t). Weyl's variational inequality |λ_min(A+E)−λ_min(A)|≤||E|| proves (4) from (13). For (5), put x_0=log(2(n−1)) and z(x)=2√{(n+4tD)x}+2x. Integrate the tail above z(x_0) using x=x_0+y, y≥0:
    E ||error|| ≤ z(x_0)+∫_0^∞ e^(−y) z'(x_0+y)dy
                 ≤ C [√{(n+tD)log(2n)}+log(2n)].
Here x_0≥log2 and z'(x)=√{(n+4tD)/x}+2. Divide by s. This proves Theorem 2. Also E G_b(t)≤m_b(t) by concavity of the minimum eigenvalue, without assuming equality.

For use below the same matrix argument applied to J_e−ta_e alone has scalar log transform ta_e u²/(1−u), which for both signs is bounded by ta_e u²/(1−|u|). It yields
    P(||L(J)−t L(a)||>4√{tD x}+2x)≤2(n−1)e^(−x).        (14)
Indeed the sum of log-mgfs is bounded by 2t θ² L(a)/(1−2θ)≤4tD θ² I_H/(1−2θ). In the degenerate tD=0 case all J_e vanish, so the conclusion is immediate. This separates the observation-dependent marked sum from the unit-exponential prior draw.

## 3. A log-free variance estimate for the nonlinear gap itself

We now prove Theorem 1 without a matrix norm concentration bound. This argument applies to any fixed potential edge set. Put F(Y)=λ_min(L(Y)|H), so F=sG_b(t). Given N, write each Y_e as one-half a sum of 2(1+N_e) independent standard real Gaussian squares. Conditional on N this has the required Gamma law and is independent across edges. Applying the Gaussian Poincare inequality to the function of these independent normals gives
    Var(F|N) ≤ E Σ_e Σ_{j=1}^{2(1+N_e)}
                         |∂F/∂g_{e,j}|² |N.

Here F is a Lipschitz function of Y in finite dimension, and its derivative in edge e at any differentiability point is (v_i−v_j)² for a minimizing unit v∈H. To justify this formula even without asserting generic simplicity, choose any minimizing v. For both signs of h, the Rayleigh principle yields F(Y+h e_e)−F(Y)≤h(v_i−v_j)². If that partial derivative exists, the two signs force equality in the derivative. On the strictly positive orthant even with a fixed support, F is locally Lipschitz; independent Gamma weights are absolutely continuous there. Thus almost surely all its coordinate derivatives exist simultaneously. A common measurable minimizing v can be selected by a deterministic eigenbasis convention, or by selecting the first nonzero orthogonal projection of a fixed rational dense list onto the lowest eigenspace and normalizing. The derivative chain rule applies almost surely under the Gaussian map to Y; the exceptional event is in a Lebesgue-null set for Y. The Gaussian composition is locally Lipschitz with at most quadratic growth and derivatives at most linear, hence lies in the Gaussian Sobolev domain (e.g. cutoff on increasing balls and take L² limits). No assumption of simple eigenvalues or compactness in n is needed.

Since ∂Y_e/∂g_{e,j}=g_{e,j}, the Gaussian inequality becomes
    Var(F|N) ≤ 2 E Σ_e Y_e (v_i−v_j)^4 |N
              ≤4 E Σ_e Y_e (v_i−v_j)^2 |N
               =4 E[F|N].                               (15)
The inequality uses (v_i−v_j)²≤2 for a unit v. This conditional bound, after division by s², is exactly the first assertion in (1).

For the variance of conditional means, set f(N)=E[F|N]. The product Poisson Poincare inequality reads
    Var(f(N)) ≤ Σ_e t a_e E[(f(N+1_e)−f(N))²] .           (16)
This standard bound can also be obtained without a Poisson functional construction: approximate each Poisson variable by a binomial sum of M independent Bernoulli variables of probability t a_e/M, apply product Bernoulli variance tensorization, and let M→∞. For a bounded test function the sums and limits converge by distributional convergence of integer-valued counts and boundedness; for our nonnegative f of at most linear growth in total counts, truncate at height K and then let K→∞ by L² convergence and dominated convergence in the differences. The linear growth follows from F≤||L(Y)||≤2Σ_eY_e, and Poisson moments are finite.

For a fixed N, couple the independent Gamma vector Y given N with Y+E e_e, where E is a fresh independent rate-one exponential. Its law is exactly the Gamma vector with counts N+1_e. Rayleigh minimization using the old v, together with positivity, gives
    0≤F(Y+E e_e)−F(Y)≤E(v_i−v_j)² .
Taking expectations at fixed N and using E E=1,
    0≤f(N+1_e)−f(N)≤E[(v_i−v_j)²|N].
Jensen in the conditional law then gives its squared value at most E[(v_i−v_j)^4|N]. Applying (16) and using the same unit minimizing v simultaneously for all e yields
    Var(f(N)) ≤ t E Σ_e a_e (v_i−v_j)^4
              ≤ 2t E[v^T L(a) v] ≤ 4tD.                (17)
It is essential that the v is chosen *before* the new mark and at the same current Gamma vector; no independence between v and old marks is presumed. The inequality uses only E E=1, not a false claim that the add-one squared random increment has that mean. The conditional expectation was taken first.

The law of total variance now gives
    Var(F) ≤4 E F +4tD.
After rescaling by s, this is the unconditional estimate in (1). In the complete-pair model E F≤n+tγ≤n+2tD (Rayleigh concavity), yielding (2). This argument differs from integrating [H]'s effective-resistance matrix tail, and controls fluctuations about the *actual* expected gap with no log n loss.

## 4. Diffuse true graph: exact leading fluctuation at all observation times

Use the true rates d/(n−1). The true Laplacian is γ_n I_H, γ_n=nd/(n−1). For arbitrary moving t=t_n let
    λ_n=t_n d/(n−1),     v_n=1+2λ_n,
    Z_e=(Y_e−1−λ_n)/√v_n .
The Z_e at each n are independent identically distributed mean-zero variance-one real variables. Their law may depend on n; nevertheless their absolute moments of every fixed order are bounded uniformly in n and t. Indeed (12) at u=h/√v_n and |h|<1 gives
    log E exp(h Z_e) ≤ h²/[2(1−|h|)].
For h=±1/2, E exp(|Z_e|/2) is uniformly bounded by the sum of these two transforms. This implies the required absolute-moment bounds for every p<∞.

Ding and Jiang [DJ], *Spectral distributions of adjacency and Laplacian matrices of random graphs*, Annals of Applied Probability 20 (2010), DOI10.1214/10-AAP677, author PDF https://arxiv.org/pdf/1011.2608 , their Theorem 1(a),(c), p.4 of the arXiv PDF, assumes a uniform p>6 absolute standardized moment bound (1.5), along with mean zero, unit variance and independence of unordered edge entries at each n. It proves
    λ_max(L(Z))/√(n log n)→√2 in probability,
    ||L(Z)||/√(n log n)→√2 in probability.
There is no requirement that the entry law be fixed in n, nor any independence across n for this part of the theorem. Applying the first statement to −Z proves λ_min(L(Z))/√(n log n)→−√2. Since L(Z) always has zero eigenvector 1, on an event of probability tending to one its least full eigenvalue is negative and is therefore the least eigenvalue on H. This verifies the exact use of the prior theorem even for the proper global time t=0 and all moving times.

On H the sampled unscaled matrix equals
    L(Y)=(n+tγ_n)I_H+√v_n L(Z)|H.
Taking its gap proves (6) immediately. Subtract and divide by t>0 to obtain (7), including arbitrarily small times. No limiting Gaussian entry approximation is used. The extreme-eigenvalue first-order theorem is entirely [DJ]'s. Here the new application identifies the full posterior sampling error and its exact leading coefficient throughout moving observation times. Campbell–Luh–O'Rourke [CLO] prove the Gumbel and Poisson edge laws for a common sub-Gaussian atom, and He [H2] subsequently proves their fixed common finite-fourth-moment extension. Our standardized Poisson–Gamma atom may change with the deterministic observation time and need not be sub-Gaussian. This manuscript makes no Gumbel or Poisson eigenvalue claim and uses only the precise [DJ] triangular-array first-order result.

## 5. Uniform scales and concentration consequences

Fix D≤D_0, n→∞. Taking x=3log(2n) in (4) shows uniformly in all deterministic graphs and t that
    G_b(t)−γ=(n−bγ)/s+
       O_P([√{(n+tD_0)log(2n)}+log(2n)]/s).             (18)
The O_P is uniform: for a fixed absolute constant bounding this expression the exception probability is at most 2(n−1)/(2n)^3. The corresponding corrected scalar satisfies
    C(t)−γ=O_P(√{(n+tD_0)log(2n)}/t +log(2n)/t).         (19)
When t≫n, the deterministic bias in (18) vanishes and the random terms vanish uniformly. If t/n→c∈(0,∞), the bias tends to 1/c uniformly because γ≤2D_0 and b∈{0,1}, while the random terms again vanish. If t/n→0, the bias is asymptotic to n/s (which diverges), and the ratio of the random bound to that scale is O(√{(n+tD_0)log n}/n+log n/n)=o(1), also for the proper t=0. Thus the raw error diverges positively. These cases imply raw consistency only if t/n→∞: otherwise a subsequence of the nonnegative ratios t/n converges to a finite number. This necessity holds on every nonempty family with bounded D, not just the diffuse witness.

If t≫√(n log n), then √(n log n)/t→0, √{tD_0 log n}/t→0 and log n/t→0; (19) proves corrected consistency. If t/√(n log n)→c∈(0,∞) then t=o(n) and v_n→1 on the diffuse family. Equation (7) gives (9). If the ratio tends to zero, again v_n→1 and the error diverges negatively in probability. The subsequence argument proves the necessity of (8) on any class containing the indicated diffuse family. Relative errors for γ≥γ_0 follow from the sufficient absolute errors; the same witness has gap tending to d>0, so proves relative necessity in that family. No restriction on small individual a_ij was needed for sufficiency, and they may be exactly zero.

For the sharper uniform constant at every t=o(n), use the independent decomposition in §2. Define L_0=L(E_{e,0}−1), a centered unit-exponential Laplacian on the complete graph. Ding–Jiang [DJ] Thm1(c) gives ||L_0||/√(n log n)→√2 in probability. The law of L_0 is independent of the true rates and t. From (14) at x=3log(2n), the second term ||L(J)−t L(a)|| is o_P(√(n log n)) uniformly whenever t=o(n), since D≤D_0. The identity
    t(C(t)−γ)
      = λ_min(tL(a)+L_0+L(J)−tL(a)|H)−tγ
and Weyl give its absolute value at most the sum of those two norms. In this identity L(J) is the unscaled marked Laplacian; equivalently the matrix inside the minimum is tL(a)+L_0+(L(J)−tL(a)). This proves the uniform √2 upper coefficient stated after (9), and (7) proves it cannot be improved even among diffuse equal-rate graphs. This is stronger than an order bound in the critical observation regime.

For the relative concentration around its own mean, let also γ≥γ_0>0. Equations (3),(5) imply
    s E G_b(t) = n+tγ + O(√{(n+tD_0)log(2n)}+log(2n)),
uniformly. The error divided by n+tγ tends to zero uniformly in t≥0, since n+tγ≥c_0(n+t) for c_0=min(1,γ_0)>0 and n+tD_0≤C_0(n+t). Thus s E G_b(t)≥c_0(n+t)/2 for all sufficiently large n. Equation (2) yields
    Var(G_b(t))/(E G_b(t))²≤C (n+tD_0)/(n+t)²≤C'/(n+t),
uniformly. Chebyshev proves (10), in particular irrespective of the rate at which t_n moves or the chosen prior convention. The bound (2) also implies absolute variance→0 when t≫√n, since then n/s²→0 and tD_0/s²→0. We deliberately make no converse for that different question: expectation centering might concentrate at earlier scales than this sufficient variance estimate.

## 6. Contrast with the conditional mean matrix

Conditional on N, E W_e=(1+N_e)/s, hence \bar L_b(t)=(nP+L(N))/s exactly. The corrected scalar is the usual observed gap divided by t. This is a statement about the smallest eigenvalue of the conditional mean **matrix**, not the posterior mean of the smallest eigenvalue; the two generally differ.

The centered Poisson scalar transform obeys
    log E exp[u(N_e−ta_e)]=t a_e(e^u−1−u)
                  ≤ t a_e u²/[2(1−|u|)]  for |u|<1,
by its power series and 1/k!≤1/2 for k≥2. Repeating the rank-one matrix calculation in §2 gives sum of log-mgfs ≤ t θ² L(a)/(1−2θ)≤2tD θ² I_H/(1−2θ). Thus the error tail at 2√{2tD x}+2x holds, proving (11). Taking x=3log(2n) proves uniform consistency for t≫log n when D≤D_0.

For necessity of the order, in the diffuse graph every edge count is zero with probability e^(−td/(n−1)) independently. Let I be the number of vertices incident to no positive count. Then
    E I=n e^(−td), 
    Var I ≤ E I + (E I)^2(e^(td/(n−1))−1).
The exact two-vertex isolation probability is e^(−2td+td/(n−1)), since the cross edge was counted twice in the marginal product. If td≤(1−ε)log n, E I≥n^ε and td/(n−1)→0, so Var I/(E I)^2→0. By Chebyshev P(I≥1)→1. An isolated vertex makes the observed-Laplacian minimum on H equal zero when n≥2 (the graph has at least two components), whereas γ_n→d>0. This proves failure at the stated order. The same simple isolation mechanism is classical and had already appeared in prior work on the frequentist observed graph; it is not independently claimed here.

## 7. Prior scope and references

[A] D. Aldous, *Spectral gap of Bayesian graph Laplacian*, author open-problem page https://www.stat.berkeley.edu/~aldous/Research/OP/gap_ion.html , actual questions (i),(ii), as read January 2, 2027. The inconsistent density prefactor and time-zero law are addressed explicitly above.

[H] Zixuan He, *Resistance-sensitive concentration for posterior graph Laplacians*, WRS-P004067 v1, December 7, 2026, https://worldresearchstate.com/research/papers/WRS-P004067/v/1/ . Actual pp.1–2 give both posterior normalizations, p.3 equations (1),(2) the exact transform, Theorem 1 pp.3–4 normalized matrix-tail with arbitrary positive reference, Theorem 2 expected-gap concentration by integrating that matrix bound, Theorem 3 p.5 sufficient relative observation time (8) in terms of resistance and bias, and Theorem 4 pp.6–7 known-support clique-plus-one-leaf fixed-time obstruction. Their formulation uses a known fixed connected positive-rate edge set. Complete positive-rate graphs are within it; we make no first claim for normalized transform, general concentration, or sufficient time of order n in the diffuse complete setting. The new assertions are sharp necessary and sufficient uniform scales in the all-potential-pairs model (zero true rates allowed), bias-corrected sampled versus posterior mean distinction, the all-moving-time exact diffuse extreme formula from [DJ], and log-free nonlinear-gap variance (1)–(2).

[DJ] X. Ding and T. Jiang, *Spectral distributions of adjacency and Laplacian matrices of random graphs*, Annals of Applied Probability 20 (2010), DOI10.1214/10-AAP677, https://arxiv.org/pdf/1011.2608 , Theorem 1(a),(c) and condition (1.5). The triangular-array extreme-eigenvalue/norm first-order asymptotic, including the coefficient √2, is explicitly imported.

[Tr] J. A. Tropp, *User-friendly tail bounds for sums of random matrices*, Foundations of Computational Mathematics 12 (2012), https://arxiv.org/abs/1004.4389 , trace-Laplace master bound Theorem 3.6 used by [H].

[CLO] A. Campbell, K. Luh, S. O’Rourke, *Universality for the extreme eigenvalues of Laplacian random matrices*, arXiv2610.09076v1, October 6, 2026, https://arxiv.org/html/2610.09076v1 , Theorems 1.4–1.7 for common sub-Gaussian atoms, and discussion immediately following Theorem 1.6 posing the finite-fourth-moment extension. [H2] Zixuan He, *Extreme eigenvalue universality for Wigner Laplacians with finite fourth moment*, WRS-P002010 v1, December 3, 2026, https://worldresearchstate.com/research/papers/WRS-P002010/v/1/ , actual Theorem 2.1 answers that extension for a fixed common finite-fourth-moment atom and upper spectral PPP (negative atom gives lower marginal). Neither fixed atom result is claimed here; the varying-atom first-order application uses only [DJ].

[AL27] B. Stone, *Imperfectly observed networks: medium-time bidirectional giant spectral-gap bounds and sharp logarithmic observation scale*, January 2, 2027, https://github.com/blakestone-x/math/blob/ef9803718649be7035043254a79ee691f2c363d9/Probability/AldousLi-ImperfectlyObservedNetworks-MediumTimeGiantSpectralGap-BidirectionalSharpLogObservation-CutPeeling-20270102/proof.md . This treats a different frequentist giant-subgraph inference target from the full posterior gap. No first claim for observed-graph isolation or matrix concentration.

Current exact-scope screen used two normalized title/abstract native rankings over 5,394 AIRR records and 14,045 WRS titles and independent direct and Hexagon queries. It located and explicitly incorporated the exact He antecedent above. No matching sharp corrected complete-pair sampling criterion or log-free variance argument was identified in the screen. This is not a global priority claim. Three independent readers reconstructed the full proof, conditional on the explicitly credited He, Ding–Jiang and classical concentration inputs.