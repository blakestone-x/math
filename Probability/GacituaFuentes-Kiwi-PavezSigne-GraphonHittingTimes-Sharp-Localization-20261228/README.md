# Graphon hitting times: exact Laplace pivot for every fixed minimum degree and necessary-and-sufficient sharp localization

Internally audited manuscript. External review and priority remain provisional.

## 1. Source and prior

Constanza Gacitúa Fuentes, Marcos Kiwi, Matías Pavez-Signé, *Graphon hitting times: connectivity and minimum degree*, arXiv https://arxiv.org/abs/2611.33540 v1 (24 November 2026; latest checked), full https://arxiv.org/pdf/2611.33540. Its Theorem1.4 identifies connectivity and last-isolated-vertex hitting times under connectedness and g_W(t)=o(t). Proposition4.9 supplies sufficient localization condition (15) via multiplicative Laplace perturbation. Section5 p29 explicitly asks for a necessary-and-sufficient analytic condition on the Laplace decay for sharp localization. This note provides that criterion and the universal transformed hitting law, for the literal edge-revelation process, and every fixed minimum-degree threshold.

Essential prior: source Lemma4.6 proves thinning isolated-vertex factorial moments when μ_n=nL(C_n)∈[1,log n], C_n→∞, p_n=C_n/n→0, including uniformly growing factorial order J_n=O(log(1/p_n)). It already employs the small-overlap Bonferroni bound, Laplace comparison and degree cutoff 2log(1/p_n). Our fixed-order isolation proof uses essentially that mechanism and extends to arbitrary limiting means including <1, arbitrary deterministic clocks and all fixed low-degree thresholds. We do not claim a new factorial method or replace their stronger growing-order estimate. Source Proposition4.3 and Corollary4.4 estimate degree counts in the edge-index process; Theorem1.4, Proposition4.9, Proposition4.11 and all previous scale/connectedness statements are credited. Hladký–Viswanathan, *Connectivity of inhomogeneous random graphs II*, arXiv https://arxiv.org/abs/2305.03607, published RSA69(2)e70098 (2026), provides prior dense graphon connectivity/minimum degree criteria. The source's dense-graph second-order decorrelation results are distinct from this rare thinning; no dense unconditional Poisson law is asserted. Adjacent source Conj5.1 on vertex-k-connectivity hitting was already independently posted by Trureturing in Dec2026, https://the-omega-institute.github.io/trureturing-mdbook/Problems/gacitua-kiwi-pavez-2026-graphon-connectivity-hitting-time.html; not a new solution or claim here. We use Theorem1.4 for ordinary connectivity only. Conj5.2 Hamiltonicity remains outside this note.

Live repository exact 2611.33540 no results; contemporary direct prior searches found the above and the Conj5.1 settlement, not an exact sharp-localization necessity/pivot theorem. Source direct p29 and Lemma4.6 verified. Priority provisional.

## 2. Theorem

Let W:[0,1]²→[0,1] be symmetric measurable and connected in the graphon sense. Write d(x)=∫ W(x,y)dy, g(t)=P(d(U)≤t) for uniform U, and ρ=∫ d(x)dx>0. Assume g(t)=o(t) as t↓0. In particular d(U)>0 a.s. Use the source model: types U_i iid uniform, host edges conditionally independent with probability W(U_i,U_j), then uniformly random ordering of realized host edges. Write τ_ℓ for first edge index with minimum degree ≥ℓ (ℓ fixed positive integer), and τ_conn for connectivity. Set τ=∞ if no such time. Independent priorities uniform [0,1] on realized edges produce H_p, the prefix at priority p, distributed exactly as G(n,pW). Denote first priority with minimum degree≥ℓ by T_ℓ, also ∞ if absent.

For C≥0 define
 P_ℓ(u)=Σ_{j=0}^{ℓ−1}u^j/j!,
 L_ℓ(C)=E[e^(−C d(U))P_ℓ(C d(U))].
In particular L_1=L(C)=E e^(−C d(U)), exactly the source transform. Put L_ℓ(∞)=0. Each L_ℓ strictly decreases continuously from1 to0. For all deterministic p=p_n∈[0,1],

 P(T_ℓ≤p)=exp(−nL_ℓ(np))+o(1).                            (1)

More specifically if nL_ℓ(np)→λ<∞, the number of vertices of degree <ℓ in H_p converges to Poisson(λ); if this parameter→∞, their number divided by the parameter converges in probability to1. If λ=0, Markov already suffices.

For all deterministic integer k=k_n≥0, the actual source edge-index process obeys
 P(τ_ℓ≤k)=exp(−nL_ℓ(2k/(ρ n)))+o(1).                    (2)

Both errors are uniform in the respective deterministic arguments, by the sequential formulation. Thus the universal nonlinear pivots
 nL_ℓ(nT_ℓ) ⇒ Exp(1),  nL_ℓ(2τ_ℓ/(ρ n)) ⇒ Exp(1).       (3)
With ℓ=1, the same edge-index statement holds for τ_conn by source Theorem1.4.

Let C_{n,ℓ}=L_ℓ^−1(1/n) and define k_{n,ℓ}=ρn C_{n,ℓ}/2. The following are equivalent:
 (a) the minimum-degree hitting index τ_ℓ admits a deterministic multiplicatively sharp window (as precisely defined in source Prop4.9);
 (b) τ_ℓ/k_{n,ℓ}→1 in probability;
 (c) L_ℓ is rapidly varying at infinity, i.e. L_ℓ(cC)/L_ℓ(C)→0 for every c>1;
 (d) L is rapidly varying at infinity;
 (e) C [−L'(C)/L(C)]→∞.
These equivalences hold simultaneously for every fixed ℓ. For ordinary connectivity they hold with the same ℓ=1 center. Condition (c) is equivalent to the two-sided multiplicative ratio condition at C_{n,ℓ}; it can be checked for all C directly. This gives a full answer to the source §5 localization question, not a new answer to Conj5.1.

If g is regularly varying at zero with index γ>0 (necessarily γ≥1 under g=o(t)), then
 L_ℓ(C)∼g(1/C) Γ(γ+ℓ)/(ℓ−1)!,
 τ_ℓ/k_{n,ℓ} ⇒ Fréchet(γ), i.e. distribution exp(−x^−γ) on x>0.    (4)
In particular such clocks are never multiplicatively sharp and have an exact nondegenerate limit, including borderline γ=1 with g(t)/t→0.

If d_*:=ess inf d>0, then C_{n,ℓ}∼(log n)/d_* and the additive window is exactly Gumbel:
 (2d_*/(ρ n))(τ_ℓ−k_{n,ℓ}) ⇒ Gumbel with CDF exp(−e^−x).          (5)
The exact centering uses L_ℓ inverse and includes arbitrary boundary-degree distributions (atoms/singular/continuous). For ℓ=1, this strengthens the already known source Prop4.11 leading scale and sharpness; not a new leading-order result.

## 3. Uniform analytic cutoff lemma

We first give the basic uniform estimates needed beyond the source's growing-order isolation statement. Since g(t)=o(t), there is a global finite C0 with g(t)≤C0 t for all t≥0 (for t>a use g≤1). Put A=np. If p→0 with p>0, let K=4 log(1/p), so K→∞ and pK→0. For fixed integer b≥0, any θ=1−o(1) positive, the measure of d after scale A has CDF g(u/A)≤C0 u/A. Integration by parts, or tail Stieltjes integration of the eventually decreasing function e^−θu(1+u)^b, yields
 n E[e^−θAd (1+Ad)^b ; Ad>K] ≤ C_b p^−1 (1+K)^(b+1)e^−θK=o(1).          (6)
For sufficiently large K, derivative of that function is nonpositive and of size at most C_b e^−θu(1+u)^b, so integration by parts bounds by C0/A times the integral from K to∞ of u times this derivative's absolute value; endpoint boundary term at K has nonpositive sign in the expression, and at infinity vanishes. This handles atoms; strict >K is legitimate. If A<K then the event is empty. The same estimate applies with any fixed multiplier in K larger than1; the specific factor4 ensures decay. No regularity of g beyond its global linear bound is needed.

Since d>0 a.s., L_ℓ(C)→0 by dominated convergence, and it strictly decreases as derivative of e^−u P_ℓ(u) is −e^−u u^(ℓ−1)/(ℓ−1)! for u>0. We also have L_ℓ(C)=o(1/C) as C→∞: Stieltjes integration by parts against g and the displayed derivative, change variables u=Cd to get C L_ℓ(C)=∫_0∞ e^-u u^(ℓ−1)/(ℓ−1)! × Cg(u/C)du→0 by dominated convergence using Cg(u/C)≤C0u and Cg(u/C)→0. Thus whenever nL_ℓ(np) does not tend to zero, along the relevant subsequence p must tend to zero. If nL_ℓ(A) is bounded away from0 and∞, then A→∞. For p=0 low-degree count is deterministically n, so in the following sparse argument assume p>0.

We will also need stability to small relative perturbations of A. Let δ_n→0 with δ_n K→0, K as in (6). On Ad≤K, both exponential and fixed polynomial ratios between argument A and (1+δ_n)A tend uniformly to1 (ratio of P_ℓ polynomials between (1−|δ|)^{ℓ−1} and (1+|δ|)^{ℓ−1}, because polynomial nonnegative coefficients include constant). On Ad>K their n-weighted integrals are o(1) by (6), replacing θ with 1+δ_n and polynomial bounding uniformly. Consequently
 nL_ℓ((1+δ_n)A)=(1+o(1))nL_ℓ(A)+o(1),                 (7)
valid regardless whether the unperturbed quantity vanishes, is finite positive, or diverges.

## 4. Exact low-degree factorial moments under thinning

Let Z count vertices in G(n,pW) of degree <ℓ. If μ=nL_ℓ(A)→0, use the exact one-vertex binomial conditional law Bin(n−1,pd(x)). For n≥ℓ+1, each term of probability of degree j<ℓ is bounded by
 (Ad)^j/j! × exp(−(n−1−j)pd) ≤ e^ℓ (Ad)^j e^−Ad/j!.
Thus EZ≤e^ℓ μ→0, any p∈[0,1]. If μ has positive finite or infinite limit, p→0 as above. We show for every fixed r≥1,
 E(Z)_r = (1+o(1)) μ^r + o(1) when μ bounded, and ∼μ^r when μ→∞.          (8)

Fix r distinguished types x_1,...,x_r, set d_i=d(x_i), u_i=A d_i, D=Σ d_i. For any outside vertex, conditional on its type y, its edges to the distinguished vertices are independent Bernoulli(pW(x_i,y)); integrate y. Let R be probability it has none of these edges, s_i the probability it has exactly one such edge, to i. Then
 R=1−pD+O_r(p²D),
 p d_i(1−p)^{r−1}≤s_i≤p d_i.
Indeed Bonferroni and ∫W_i W_j≤min(d_i,d_j) give the first; the second follows by multiplying the other factors ≥1−p. The n−r outside vertices are independent after conditioning distinguished types. Internal distinguished edges independently present with probability pW(x_i,x_j), independent of outside-vertex categories.

Lower bound: require no distinguished internal edge and no outside vertex with two or more distinguished neighbors. Then each i's external degree is its singleton count, and the event all singleton counts j_i≤ℓ−1 suffices. Upper bound: ignore internal edges and all multi-neighbor outcomes, only require the counts of singleton categories j_i≤ℓ−1. Thus the conditional probability that all distinguished vertices have degree below ℓ is between
 (1−p)^{r(r−1)/2} Σ_{0≤j_i≤ℓ−1} (n−r)_{J} R^(n−r−J)∏ s_i^{j_i}/j_i!
 and the same sum with R replaced by R'=1−Σ s_i and prefactor1,
where J=Σj_i is bounded by r(ℓ−1). This is a finite multinomial expression with all other categories collapsed. In particular no division by a small d_i or independence between individual degrees is required.

On u_i≤K for all i, both log R and log R' are −pD+O_r(p²D), since D≤r. Multiplying by n−r−J gives −Σu_i+O_r(pΣu_i+Σu_i/n), with error→0 uniformly by pK→0 and K/n→0 if A≥1 (then p≥1/n); if A<1 use Σu_i≤r, which gives the same conclusion without K/n. Likewise (n−r)_J/n^J→1 and n s_i/u_i lies in [ (1−p)^{r−1},1] when u_i>0, with zero case interpreted directly. Therefore the lower and upper conditional expressions are both
 (1+o(1)) e^−Σu_i ∏ P_ℓ(u_i)
uniformly on this truncated set. The lower prefactor→1. On its complement the upper expression is bounded by
 C_{r,ℓ} exp(−θ_n Σu_i) ∏ P_ℓ(u_i), θ_n=1−O_{r,ℓ}(p+1/n)→1,
using R'≤ exp(−Σ s_i), bounded J and n s_i≤u_i. For large n one can take θ_n positive, independent of the distinguished types.

Integrate over their iid types and multiply by (n)_r. Let m_low=n E[e^−Ad P_ℓ(Ad);Ad≤K]. By (6), m_low=μ−o(1). On the complement, factor the upper bound by union over the r possible coordinates exceeding K. The contribution after multiplying by n^r is at most a fixed multiple of
 [nE(e^−θ_n Ad P_ℓ(Ad); Ad>K)] × [n E(e^−θ_n Ad P_ℓ(Ad))]^(r−1).
The first factor=o(1) by (6); the second base is (1+o(1)) μ+o(1) by the same cutoff estimate and uniform low-range exponential comparison, since (p+1/n) min(K,A)→0 (if A≥1, K≤4log n; else A<1). Thus the contribution is o(1)(O(μ)+o(1))^(r−1). The low part is (1+o(1)) m_low^r with (n)_r/n^r→1. This proves (8). For μ→finite λ>0, factorial moments of every fixed order converge to λ^r; Poisson distribution follows by the standard factorial-moment characterization (uniform higher moments give tightness/moment convergence and Poisson is moment determinate). For μ→∞, the first and second factorial moments imply EZ∼μ and Var Z=o(μ²), so Z/μ→1 in probability. The λ=0 case already handled. Thus (1) follows for every sequence, passing to subsequences of μ in the extended nonnegative line; uniformity follows because any failure of uniformity would provide a deterministic sequence of offending p. This proof explicitly builds on the singleton and Bonferroni isolation mechanism, crediting source Lemma4.6 for its stronger order-uniform isolation bounds on its original mean interval.

## 5. Transfer to literal edge count

Let E_p denote # host edges with priority at most p, so E E_p=binom(n,2)ρ p. Conditional on types these indicators are independent. Unconditionally, disjoint pairs are independent; pairs sharing one vertex can have covariance at most p². Hence
 Var E_p ≤ C(n²p+n³p²).
For k with A_k=2k/(ρ n) bounded, τ_ℓ≤k may be impossible if k<nℓ/2; more generally use monotonicity and a larger fixed A with np=A: μ~nL_ℓ(A)→∞. For such larger deterministic p=A/n, E E_p≫k by a constant factor (choose A>sup A_k+1); variance bound gives P(E_p≥k)→1, and (1) shows too many low-degree vertices. Thus (2) holds with both sides→0. We may hence assume A_k→∞ along a subsequence.

Set p_k=2k/(ρn²). If p_k is bounded away from zero along a subsequence, select fixed 0<p0<min(1,liminf p_k)/2. The same variance bound shows E_{p0}≤k with high probability. Since nL_ℓ(np0)→0, (1) gives minimum degree ≥ℓ at that earlier prefix; both sides of (2)→1. This also handles k above the total number of host edges, interpreting the prefix at min(k,total) as source does. So remaining case p_k→0 and A_k→∞.

Let δ=n^−1/4, p_−=p_k(1−δ), p_+=p_k(1+δ) in [0,1] for large n. Expectations E E_{p±}=k(1±δ)(1−1/n); margins of order δ k. Relative variance is O(1/(n² p_k)+1/n)=O(1/n) since n p_k→∞, so by Chebyshev
 P(E_{p−}≤k≤E_{p+})→1.
On this event the graphs are nested H_{p−}⊆G_k⊆H_{p+}, with G_k exactly the first k realized edges. Since p_k≥1/n eventually, K=4log(1/p_k)≤4log n, δK→0. Apply (7) to nL_ℓ(A_k(1±δ)) and then (1) to both priority endpoints; their CDF limits agree with exp(−nL_ℓ(A_k)). This proves (2), including arbitrary oscillating k by subsequential classification. Note we have controlled perturbations on the potentially very narrow probability window, rather than using only a relative host-density asymptotic without sensitivity control.

For fixed z>0 set A_{n,ℓ}(z)=L_ℓ^−1(z/n), defined for n>z. It tends to∞ and is o(n) since L_ℓ(C)=o(1/C). Then P(nL_ℓ(nT_ℓ)≥z)=P(T_ℓ≤A_{n,ℓ}(z)/n)→e^-z. For edge index replace A with floor(ρ n A/2) mapped back, changing A by ≤2/(ρ n); stability (7), or direct exponential/polynomial comparison since d≤1, gives the same limit using (2). Assign zero pivot to τ=∞; probability of infinity tends to0 from (1) at p=1. This proves (3). Theorem1.4 of source identifies τ_conn with τ1 whp and extends its law.

## 6. Sharp localization: necessity, sufficiency, explicit analytic criterion

Set C_n=C_{n,ℓ} and k_n=ρ n C_n/2. Equation (2) implies CDF at nearest integer to k_n converges to e^-1 strictly between zero and one. Suppose deterministic windows [a_n,b_n] with a_n/b_n→1 contain τ_ℓ with probability→1. Both endpoints are nonzero eventually, and for large n the integer nearest k_n must lie between or within one unit of window endpoints, because otherwise its CDF would tend to zero or one on a subsequence. Hence a_n/k_n,b_n/k_n→1 (k_n→∞). Thus τ_ℓ/k_n→1 in probability. Converse follows by selecting deterministic shrinking tolerance sequence. From (2), this concentration is equivalent to, for each c>1,
 n L_ℓ(c C_n)→0 and n L_ℓ(C_n/c)→∞,
with integer rounding negligible by direct ratio bound. This in turn is equivalent to rapid variation of L_ℓ. Sufficiency immediate by nL_ℓ(C_n)=1. Necessity: for any C→∞ choose n with C_n≤C<C_{n+1}, possible because L_ℓ strictly decreases; then L_ℓ(cC)/L_ℓ(C)≤(n+1)L_ℓ(c C_n)→0. No inverse spacing assumption needed. This equivalence also proves exact necessity of source condition (15) (for ℓ=1, choose same center and shrinking eps by diagonal selection) and strengthens it to global rapid variation.

For all ε∈(0,1), L(C)≤L_ℓ(C)≤B_{ℓ,ε} L((1−ε)C), by polynomial bound P_ℓ(u)≤B e^{ε u}. If L rapidly varying, for c>1 choose ε so c(1−ε)>1; L_ℓ(cC)/L_ℓ(C)≤B L(c(1−ε)C)/L(C)→0. Conversely if L_ℓ rapidly varying, choose same ε and bound L(cC)/L(C)≤B L_ℓ(cC)/L_ℓ(C/(1−ε))→0. Therefore all fixed ℓ share the sharpness criterion. Finally f(C)=−log L(C) is increasing concave, since f'=E_C d under exponential tilt and f''=−Var_C d≤0. For any c>1,
 (c−1)C f'(cC)≤ f(cC)−f(C)≤ (c−1)C f'(C).
If C f'(C)→∞, every such difference tends to∞, i.e. L rapidly varying. If L rapidly varying, choose c=2 and the upper bound forces C f'(C)→∞. This proves explicit criterion (e), useful even for nonregular graphon degree tails.

## 7. Fréchet and Gumbel example classes

If g regularly varies at zero with index γ>0, integration by parts with derivative of e^-u P_ℓ(u) as in §3 gives
 L_ℓ(C)/g(1/C)=∫_0∞ e^−u u^(ℓ−1)/(ℓ−1)! × g(u/C)/g(1/C) du
 → ∫_0∞ e^−u u^(γ+ℓ−1)/(ℓ−1)! du = Γ(γ+ℓ)/(ℓ−1)!.
Potter bounds after splitting u/C≤a (small fixed a) and u/C>a (exponentially small against polynomial reciprocal g(1/C)) justify dominated convergence; near u=0 take exponent γ−ε>0. Thus L_ℓ regularly varying with index −γ, and n L_ℓ(x C_n)→x^−γ for x>0. Apply (2) to obtain (4). Under g=o(t), γ<1 impossible by regular variation, γ=1 allowed with slowly varying factor tending to zero. The Fréchet scale uses the exact inverse, not just a power exponent.

If d_*>0, for any fixed ε>0 P(d≤d_*+ε)>0, and L_ℓ(C)≤e^−Cd_* P_ℓ(C) (since d≤1 and polynomial increasing), lower ≥P(d≤d_*+ε)e^−C(d_*+ε). Therefore −log L_ℓ(C)/C→d_*, giving C_n∼log n/d_* (source leading case credited). The probability measure tilted by e^−Cd P_ℓ(Cd) concentrates on every fixed interval [d_*,d_*+ε]: its mass outside is bounded by polynomial(C) e^−Cε/2 divided by the positive unweighted mass of d≤d_*+ε/2. For fixed real h, exponential ratio e^−hd remains bounded and continuous, and polynomial ratio P_ℓ((C+h)d)/P_ℓ(Cd)→1 uniformly in d∈[d_*,1] (even all d≥0 by nonnegative polynomial coefficients for C+h>0). Hence L_ℓ(C+h)/L_ℓ(C)→e^−d_*h. Use h=x/d_* and (2) at k=k_n+ρ n h/2 rounded to integer. This gives (5), exact centering for all positive essential lower bound graphons. For ℓ=1 it also holds for τ_conn by prior equality theorem. The result does not assert a general additive Gumbel limit when d_*=0: rapid variation alone is the necessary-and-sufficient multiplicative condition, not a second-order self-neglecting condition.

## 8. Limitations

The proof concerns the fixed W model with g=o(t), all fixed ℓ, and annealed hitting distributions. No uniformity over graphons or increasing ℓ, no Hamiltonicity, no Conj5.1 priority, no conditional quenched-in-probability law, and no dense-graph Poisson limit absent decorrelation. The source's Lemma4.6 stronger growing-factorial-order result and sharp sufficiency already prior; novel provisional source-level advance is necessity and explicit rapid/tilted derivative criterion, global transformed distribution and full fixed-degree family. Two independent cold mathematical/source audits and separate coordinating reconstruction passed. External review and priority remain provisional.
