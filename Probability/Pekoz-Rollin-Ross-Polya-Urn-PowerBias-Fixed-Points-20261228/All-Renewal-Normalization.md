# All-renewal immigration urns: exact almost-sure normalizations and sharp log-moment / infinite-mean criterion

28 December 2026. Companion to PRR fixed-point existence/uniqueness; two independent cold internal mathematical/source audits passed. Distinct actual urn path result, not a new count of fixed-point theorem. Prior deterministic calendar martingale explicitly credited to PRR and He WRS-P009553-v1. The reciprocal-renewal question has a classical exact criterion in Newman (1990), credited below. 

## 1. Source and precise theorem

Peköz–Röllin–Ross arXiv:1607.03211v2, Bernoulli 25(1)2019, 189–220, DOI10.3150/17-BEJ983, https://arxiv.org/pdf/1607.03211v2. Source model after ordinary draw and replacement plus extra black immigration at renewal times T_j=τ_1+...+τ_j, independent iid nonnegative integer τ, π_0<1; multiple immigrants between draws allowed when τ_i=0, including initial T_j=0 as appropriate. Positive integers b,w initial black/white counts. Source Thm1.2–1.3 proves distribution and moment convergence under further assumptions; PDF p8 Question3.7 asks whether suitable martingales strengthen convergence to a.s. and Lp. This theorem confirms and sharpens actual deterministic-power a.s. range, including finite/infinite mean borders not covered by source. He WRS-P009553-v1 (Dec14 2026), https://worldresearchstate.com/research/papers/WRS-P009553/v/1/, exact deterministic calendar martingale normalization, moment product, growth criteria and fluctuation theorem for at most one immigration date per step, is prior; our conditional argument is a direct extension to arbitrary finite immigration multiplicities and prior-derived. PRR themselves give the conditional integer rising-factorial formula in Lemma 4.2 (Eq. 4.2) and the immigration-epoch product in Eq. 4.3, plus the positive denominator limit in Lemma 4.3 (Eq. 4.4) under their stronger source assumptions. These are mandatory prior. Charles M. Newman, *Convergence of the sum of reciprocal renewal times*, Statistics & Probability Letters 10(3), 185–187 (1990), [bibliographic record and abstract](https://ideas.repec.org/a/eee/stapro/v10y1990i3p185-187.html), already gives an exact almost-sure convergence/divergence criterion for sums of reciprocal renewal times. We treat the infinite-mean criterion and its proof below as prior-derived renewal analysis applied to this urn, not a first discovery of reciprocal renewal convergence. The distinct scope claimed is the sharp finite-mean LlogL urn criterion, explicit finite-mean deterministic slowly varying normalization, and all-real conditional moments and all-renewal urn convergence scope beyond those source assumptions. Historical priority is provisional.

Set μ=Eτ∈(0,∞], λ=μ/(μ+1) (λ=1 at μ∞), Y_i=τ_i+1, m=μ+1 finite or infinite. Let B_n=max{j:T_j≤n}, with empty max zero; finite a.s., perhaps positive B_0. Total after all immigration through n is S_n=b+w+n+B_n. White count W_n after n draws (white unchanged by immigration), W_0=w. Normalization
 D_n=∏_{j=0}^{n−1}(1+1/S_j), D_0=1.
Condition on entire immigration calendar, independently of draw randomness.

**Theorem.** For every allowed τ law, W_n/D_n→H with 0<H<∞ almost surely and in every positive real Lp, conditionally on almost every immigration calendar and unconditionally. Exact conditional moments for any real p>−w are
 E[H^p | calendar] = Γ(w+p)/Γ(w) ∏_{j≥0}(1+p/S_j)/(1+1/S_j)^p.        (M)
This includes negative moments in the open range. The product converges to finite positive value. No bounded calendar multiplicity assumption.

The random denominator D_n is regularly varying pathwise of index λ. The original source deterministic scaling W_n/n^λ has a finite strictly positive a.s. limit exactly when either
 (i) μ<∞ and E[τ log(1+τ)]<∞, or
 (ii) μ=∞ and ∫_1^∞ dt/(t E[min(τ+1,t)])<∞.                   (I)
Otherwise W_n/n^λ→0 a.s. (not an oscillatory nondegenerate normalization). In case (ii) and generally μ∞, convergence at this original deterministic scale also in every positive Lp, since D_n/n uniformly bounded; in finite μ case no all-moment claim at deterministic scale without additional UI or source Theorem1.2. Under original Theorem1.3 hypotheses, (i) or (ii) holds and all original moments do converge, hence upgrade to a.s. and every positive Lp.

For **all finite μ**, even when Eτ log(1+τ)=∞, define deterministic truncated-mean sum
 c_j=Σ_{i=1}^j E[min(Y_1,i)],  m=μ+1,
 L(n)=exp(−Σ_{j=1}^{⌊n/μ⌋} [1/c_j−1/(m j)]).                (L)
It is positive slowly varying, nonincreasing eventually, with L(n)→positive constant iff condition(i); otherwise L(n)↓0. Then W_n/(n^λ L(n)) has a strictly positive finite a.s. limit. This is an explicit deterministic slowly varying correction computed from τ law; the limit random variable includes calendar contribution and urn draws. No claim to identify law by the fixed-point mixture outside source convergence hypotheses. For μ∞ criterion(I) is exact but a deterministic corrected multiplicative norm in the divergent-integral regime is not asserted; the random D_n always works.

## 2. Conditional gamma-factorial martingale and all moments

On any locally finite deterministic calendar under source convention, S_n≥s+n for s=b+w>0, W_n≥w. Given W_n and calendar, next draw is white with probability W_n/S_n, so E W_{n+1}=(1+1/S_n)W_n conditionally. Thus H_n=W_n/D_n is nonnegative martingale conditional on calendar, and also martingale with respect to enlarged filtration revealing full calendar initially. For p>−w (including negative), f_p(x)=Γ(x+p)/Γ(x) positive on x≥w, with f_p(x+1)−f_p(x)=p f_p(x)/x, hence
 E[f_p(W_{n+1})|F_n]=(1+p/S_n)f_p(W_n), 
 E[f_p(W_n)|calendar]=f_p(w) ∏_{j<n}(1+p/S_j).
Factors positive since S_j≥W_j≥w and p>−w. Standard gamma asymptotic gives c_p x^p≤f_p(x)≤C_p x^p for x≥w, ratio→1 as x→∞. Normalized product
 ∏(1+p/S_j)/(1+1/S_j)^p
has log series absolutely summable and uniformly bounded in calendar, because finitely many initial terms well behaved uniformly S≥s and log difference O_p(1/S²), ∑(s+j)^−2 finite. Thus H_n has uniform positive and allowed negative moment bounds conditional on every calendar, constants independent calendar. Martingale convergence H_n→H finite a.s., expectation w by positive higher moments. Fatou for p negative implies H>0 a.s. (otherwise reciprocal moment infinite). All conditional/unconditional positive moments UI by higher moments, yielding Lp convergence all p>0. For given p∈(−w,0), choose p'∈(−w,p), giving UI also negative p powers.

For almost every renewal calendar S_n/n has finite positive limit: by ordinary SLLN on iid τ (infinite mean via truncation), T_j/j→μ∈(0,∞], inversion yields B_n/n→1/μ (with 1/∞=0). Multiple zero arrivals cause no problem for inversion, since T_j→∞ and inequalities T_B≤n<T_(B+1); for μ∞ upper bound from T_j/j→∞). Hence ∑1/S_n diverges and D_n→∞, W_n=D_n H_n→∞ a.s. Therefore f_p(W_n)/D_n^p→H^p and uniform UI established (gamma ratio bounded). Taking limit in formula proves (M) conditional on calendar. This martingale product mechanism is the deterministic He prior adapted to repeated immigration; not claiming first discovery of normalized calendar martingale.

Also for fixed t>0, log D_(⌊tn⌋)/D_n =sum log(1+1/S_j) over between indices (negate if t<1). Uniform S_j/j→1+1/μ along almost every calendar, squared error sum vanishes, harmonic interval limit =λ log t. Thus pathwise regular variation, also W_n eventually positive limit ratio and inherits exponent.

## 3. Immigration-epoch denominator identity

Write T_j+j=A_j=Σ_{i≤j} Y_i, Y_i=τ_i+1≥1. Start after initial B_0 immigrants at time0, so S_0=s+B_0. At ordinary draw n→n+1 total multiplies by (1+1/S_n); each subsequent extra immigrant at T_j=n+1 multiplies current total by (1+1/(s+T_j+j−1)). Telescoping gives exact
 D_n=(S_n/S_0) ∏_{j=B_0+1}^{B_n}(1+1/(s+A_j−1))^-1.         (D)
Repeated times sequentially telescope correctly. Since A_j≥j, s≥2, the difference log(1+1/(s+A_j−1))−1/A_j=O_s(j^-2), absolutely summable. Initial omitted finite factors irrelevant constants. Therefore as n→∞ (B_n→∞ a.s.)
 log D_n−log S_n+Σ_{j≤B_n}1/A_j → random finite real C_0.      (D')
As S_n/n→1+1/μ, statements reduce to asymptotics of renewal reciprocal sum.

## 4. All finite-mean exact deterministic centering and LlogL criterion

Assume m=E Y<∞. Put Ŧ_i=min(Y_i,i), independent not identical and η_i=Ŧ_i−EŦ_i. Then ∑P(Y_i>i)≤E Y<∞, so by BC the actual difference A_j−Σ_{i≤j}Ŧ_i is eventually a fixed finite random constant E0. Set c_j=Σ EŦ_i≥j and c_j/j→m by Cesàro and monotone convergence. Let C_j=Ση_i. We have
 Σ_{i≥1} Var(η_i)/i² ≤Σ_i E[min(Y,i)^2]/i² ≤C E Y<∞,
because for fixed Y≥1 the sum over i≤Y is at most floor(Y) and over i>Y is Y²Σ i^-2≤C Y. Hence independent centered series ∑η_i/i converges a.s. and L² (Kolmogorov or independent L² martingale). Kronecker lemma C_j/j→0 a.s. Also
 EΣ_j C_j²/j³ =Σ_i Var(η_i) Σ_{j≥i}j^-3≤C Σ_i Var(η_i)/i²<∞,
so Σ C_j²/j³<∞ a.s.

Define deterministic weights v_i=Σ_{j≥i}c_j^-2, finite and O(1/i) since c_j≥j. Independent centered series ∑v_i η_i converges a.s. (variance sum finite). For each horizon N, exact finite summation
 Σ_{j≤N} C_j/c_j² = Σ_{i≤N}v_i η_i − C_N Σ_{j>N}c_j^-2.
Second term O(|C_N|/N)→0, so weighted partial sum on left converges. Since A_j=c_j+C_j+E0 eventually and A_j,c_j≥j, exact reciprocal expansion
 1/A_j−1/c_j =−(A_j−c_j)/c_j²+(A_j−c_j)²/(c_j² A_j).
First series converges from centered sum plus constant E0 times summable c_j^-2, and second absolutely summable from square bound. Consequently
 Σ_j (1/A_j−1/c_j) converges almost surely.                   (C)
This is exact even for E Y log(1+Y)=∞, not merely a leading approximation.

From c_j≤mj, the differences d_j=1/c_j−1/(m j) nonnegative. Let R_j=mj−c_j=Σ_{i≤j}e_i, e_i=E[(Y−i)_+]. Then
 d_j=R_j/(m j c_j) ≍ R_j/j²
uniform with fixed m since j≤c_j≤m j. By nonnegative Tonelli,
 Σ_j R_j/j²=Σ_i e_i Σ_{j≥i}j^-2 ≍Σ_i e_i/i.
For Y≥1, Σ_i (Y−i)_+/i comparable to Y log(1+Y) up to constant multiples and an additive constant (upper bound Y harmonic floorY, lower use i≤Y/2, so residual≥Y/2). Thus sum finite iff E[Y log(1+Y)]<∞, equivalent to Eτ log(1+τ)<∞. Also d_j=o(1/j) since c_j/j→m. This shows L(n) in Eq(L) slowly varying: ratio L(tn)/L(n) has log sum over proportional interval of o(1/j)→0, exact limits positive or zero as stated.

Combine (D'),(C), harmonic sum ∑_{j≤B_n}1/(m j)=(log B_n+γ+o(1))/m, and B_n∼n/μ. The sum of d_j up to B_n differs from sum up to ⌊n/μ⌋ by o(1), since d_j=O(1/j) and indices ratio→1. Hence log D_n−λ log n−log L(n)→ finite random constant. Exponentiation and H_n→H>0 prove deterministic corrected norm. If L→positive, original power gives positive limit; if L→0, original power tends0. No annealed higher moment bound for this deterministic scale inferred just from random denominator moments.

## 5. All infinite-mean exact conservative criterion

Assume m=∞. By truncated SLLN A_j/j→∞, S_n/n→1, B_n/n→0. From (D') D_n/n→finite strictly positive iff Σ1/A_j<∞ and otherwise →0. Determine that event exactly. Let L_Y(u)=E[e^(-uY)]. Tonelli gamma integral reciprocal gives
 EΣ_{j≥1}1/A_j=∫_0∞ Σ_j L_Y(u)^j du = ∫_0∞ L_Y(u)/(1−L_Y(u)) du.      (E)
At u≥u0>0 finite since Y≥1 implies L_Y≤e^-u. As u↓0 L_Y→1, and
 (1−e^-1) E[min(uY,1)] ≤1−L_Y(u)≤E[min(uY,1)].
Thus finite iff ∫_0^{u0} du/[u E min(Y,1/u)]<∞, by t=1/u equivalent to criterion(I).

If expectation finite, a.s. finite nonnegative sum. If expectation infinite, let X_N=Σ_{j≤N}1/A_j. Diagonal contribution E(1/A_i)^2≤E1/A_i. For k≥1, A_(i+k)≥A'_k=Σ_{i<j≤i+k}Y_j independent of A_i and distributed as A_k, so
 E[1/(A_i A_(i+k))]≤E1/A_i E1/A_k.
Hence E X_N²≤E X_N+2(E X_N)^2. Paley–Zygmund then gives P(X_N≥0.5 E X_N)≥c>0 for N large; E X_N→∞, monotonic X_N implies P(X_∞=∞)≥c. The event Σ1/A_j=∞ invariant under changing finitely many Y_i: eventual A_j differ by fixed constant and both ≥j, so reciprocal sum difference absolutely bounded ∑C/j². It is a tail event, probability zero or one, therefore divergence a.s. This proves exact criterion, not just mean.

Original n scaling for μ∞ also all positive Lp in either case: S_n≥s+n implies D_n≤∏_{j<n}(1+1/(s+j))=(s+n)/s. Thus W_n/n≤C H_n and H_n uniform all positive moments. If (I) fails convergence to zero in every positive Lp; if holds positive a.s. limit and Lp likewise. As examples P(τ>t)≥C t^{−(1−ε)} gives E min(Y,t)≥c t^ε, integral finite, recovers source superheavy branch. Tail P(τ>t)∼c/[t (log t)^b] with b≤1 has infinite mean; truncated mean order (log t)^(1−b) for b<1, loglog t for b=1. Criterion(I) finite exactly b<0, and diverges at b≥0 within infinite-mean range (direct integral substitution), illustrating near-border failure of original n normalization. For finite mean tail with b>1, LlogL condition holds exactly b>2; equality b=2 diverges. Exact corrections from §4, no unstated constant for this example.

## 6. Source implications, prior and limitations

Source Thm1.3 finite all-moment assumption implies LlogL; source tail lower condition implies (I). Then a.s. positive limit at original scale proved here. Source all integer moments convergence (Thm1.2 for every k under those hypotheses) gives uniform UI of every positive real order and identifies distribution from Thm1.3, so a.s. and Lp upgrade resolves its suggested Q3.7 for that regime. Beyond it, the exact positive a.s. normalizer is proved as above, but source fixed-point law identification not automatically extended; sibling Theorem A/B establishes unique mixture fixed points independently.

He deterministic calendar WRS-P009553-v1 exact title *Calendar criteria and limit-law identifiability for urns with deterministic immigration*, direct prior reviewed Dec14 at URL above, source Kuba 2406.19110, includes D_n martingale, conditional moment product, positivity, growth and stable CLT for deterministic at-most-one-immigrant calendar. This manuscript credits that extensively overlapping calendar mechanism, no new priority claim for it. New content is iid random renewal harmonic criterion in (I), finite-mean deterministic correction in (L), exact necessity of LlogL, extension to source multiple-zero interarrivals, and consequent all-arrival a.s. classification. Ordinary renewal SLLN, gamma factorial and Paley–Zygmund are standard. Earlier live WRS searches exact PRR source and broad terms locate only deterministic prior; Diderot 330 and Luminary 807 source ID, Pekoz, Pólya urn, immigration zero, no matching. Targeted broader log-moment renewal criterion gate still required before release. No arbitrary annealed moments outside proved scope, no full stochastic path CLT extension, no publication until independent dual audit.
