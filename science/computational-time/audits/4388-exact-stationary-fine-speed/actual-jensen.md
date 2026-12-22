# Actual projected Jensen finite part via harmonic reference transfer

Dec22. This transfers the harmonic continuum reference of [harmonic continuum](harmonic-continuum.md) to the actual stationary uncut logarithmic projected Jensen gap \(D_\alpha\), using the quantitative adaptive kernels and weighted tails from the actual center-motion absolute-constant proof. The harmonic reference and this transfer were independently audited. The separate exact trim theorem is [4387](../4387-absolute-trim-constant/theorem.md).

## Result

For fixed α>2, \(s=(α-2)l\), \(l=\log_2L,\ a=l/L,\ L=\log_2N,\ \theta=π/(L+αl)\), \(C_0=4π²/3,\ c=π/4,\ κ=π²/2\), use terminal packet \(\mu_i\), \(A,A_1,t,t_1,Z\) and \(\mathcal K_i=E[t(\ln(t/A))²]\) as earlier. Write \(\bar\gamma_i\) derivative reward phase-average coefficient of 4331. Then actual projected candidate conditional Jensen gap in stationary narrow frame satisfies
\[
\boxed{L³ E D_\alpha
 =2κ[(α-2)l-\log_2l-\log_2(α-2)-\bar\gamma_i+\log_2 C_0]
   -\frac{2c_i}{\ln2}\mathcal K_i+o(1).}
\tag{Dconst}
\]
Together with actual Mconst this gives
\[
L³(E M_\alpha-E D_\alpha)
 =2κ[(3-α)l+\bar\gamma_i-\log_2 C_0-2]+o(1).
\]
Thus actual speed comparison reduces to the remaining \(L^{-3}\) narrow moving trim residual, not to unknown marked logarithmic square or gap moment mean. We avoid ever assuming \(E A_1\) or \(E(A_1 H/A)\) finite: harmonic reference treats full gap-dependent harmonic weight.

## 1. Weighted tails and adaptive truncation

Use same fixed even T∼bL², old W=W_0, terminal relative front mass w=W_T 2^-F_T, old-adaptive \(B_{\rm old}=W2^{-F_T}\). Conditional at terminal shape C_T fresh candidate sine ratio U_proj has conditional mean cosθ and uniform positive compact ratios. Therefore
 \(D_\alpha(C_T)=E[\phi(U_\mathrm{proj}/\cosθ)|C_T]\), \(\phi(z)=z-1-\ln z\ge0\),
 and by high-location mark variance (earlier move §8 and alpha-motion §1)
\[
D_\alpha\le C a²P_2/G_\alpha²+\mathrm{tiny}
       \le C a P_2/G_\alpha+\mathrm{tiny}
\]
since G_\alpha≥ca. Tiny errors arbitrarily inverse polynomial choosing high-location cutoff K l with K large. 

Use large-w stopping-anchor weighted tail from center-motion absolute proof:
 \(L² E[P2/G_\alpha 1_{w>w_0}]\le C l²(l+\ln w_0)/w_0.\)
Scale for D by L³a=l L², choose w0=l^C with C sufficiently large (e.g. 10) so scaled tail negligible. Insert smooth cutoff χ(w/w0) equal1 for w≤w0 and zero for w≥2w0. Lower old-adaptive scale B_old<d_min=a/l^B: uniform adaptive bound P≤C d_min/L² and D bounded give L³ contribution O(l^{1-B}), choose B large. Upper B_old>d_max=l^D with w≤2w0: center-motion weighted tail proof gives scaled \(L² E[P2/G_\alpha; w≤2w0,B_\mathrm{old}>d_\mathrm{max}]\le C w0 l(w0/dmax+a)+Cw0 l²(a+L^{-2+2ε})+\mathrm{tiny}\); multiply by l for D, choose D≫C. Same conditional weighted tail estimates show GoodBulk^c initial states contribute o(1) after L³ D scaling: P(GoodBulk^c) polynomial L-small and tiny J/small Wrel probabilities small, conditional expectation bound by C w0 l²/L² (times a for D). This positivity transfer does not require keeping actual exceptional-start probability tiny at unweighted level; weighted bounds take care of it.

On GoodBulk as before, substantial genuine bulk subforest central raw Y≥cW0 holds except conditional failure O(L^-A) for large A, via narrow strip lower estimate. For terminal w≤2w0 and retained d_min≤B_old≤dmax, frame shift O(l) after upper raw Ville (failure tiny), central sine positive contribution≥c B_old. Negative sine mass in tip units ≤Cw/L³ (or crude w/L²), negligible versus d_min. Thus actual old sine S in tip units ≥c B_old, and deterministic G≥ca gives S=wG≥ca, hence S≥c(a+B_old). Candidate projected ratios compact positive. This is the same key stable denominator as M transfer.

Partition adaptive B_old into O(l) dyadic bins [d,2d), truncated endpoints, d∈[d_min,d_max]. Uniform adaptive quantitative kernel (stronger weighted-gap metric) holds on u=B_old/d∈[1,2] and these d with arbitrary fixed l^-p accuracy. On each bin normalize D test by (a+d)²/a². Deterministic actual high-location sine variance estimate in tip units Var(S_cand)≤C a² w²+\mathrm{tiny} (all high particles' sine O(a), total squared raw weights/w²≤1, low squared weights tiny), S≥c(a+d). Hence normalized conditional D bounded by C w0²+tiny on GoodBulk and central good event. Even on a rare kernel approximation failure (not necessarily superpolynomial L), normalized conditional D is polynomial-log bounded; global central-floor failure probability O(L^-A) times unnormalized bounded D harmless. Per-bin prefactor after L³ expectation is
 \(L³ (d/L²) a²/(a+d)²= L d a²/(a+d)²\le C L a = C l\).
Thus arbitrary l^-p rare-kernel errors (p arbitrarily large) suffice across O(l) bins. Below we compare a normalized CONDITIONAL log Jensen kernel; do not naively normalize a fresh raw log test with nonzero linear term, which would create d/a factors.

## 2. Eliminate other-root fresh fluctuations by centered Taylor

Fix terminal cloud under rare adaptive event, split actual winning initial root's terminal particles and all other-root terminal particles. Current old-frame sine \(S=S_w+S_b\) in tip units, fresh actual candidate \(S^U=\lambda S+X_w+X_b\), λ=cosθ, where \(X_w,X_b\) are independent centered deviations under fresh marks. Full ratio \(S^U/(\lambda S)\) lies in deterministic compact positive interval, so ratio with other-root randomness replaced by its mean, \(1+X_w/(\lambda S)\), also lies in same interval (conditional expectation over independent other marks). Bounded φ'' and conditional centered X_b show
 \[
 |D_\alpha-E_w\phi(1+X_w/(\lambda S))|
 \le C\operatorname{Var}(X_b|\mathcal F_T)/S².
 \tag{5}
 \]
This is exact conditional Taylor, not an absolute fresh-background comparison amplified by d/a.

On quantitative adaptive packet/background good events, other-root raw mass/W0 bounded, and maximal other-root individual weight/W0≤L^-1 with relative failure O(L^-1) by unrestricted terminal Mallein bound at threshold z=log W0−l, independent designated winner. Current center differs from old c0 by O(l), and F_T=log W0+O(l) in all polylog bins (exclude initial Wrel<L^ε or logW>Cl by uniform adaptive bound). For high other parent x≥log₂W0−K l with K fixed large, both child sine weights O(a) because θ(x-h_T) near π within O(a), including ±1 jump. For lower parents, raw individual/W0≤L^-K. Thus conditional variance in (5) satisfies on good background
 \[
 \operatorname{Var}(X_b)\le C B_{\rm old}²[a² L^{-1}+L^{-K}]
 \le C d²[a² L^{-1}+L^{-K}]
 \]
using bounded other-root raw mass/W0, independent families. Multiply (5) by (a+d)²/a², use S lower to get error ≤C d²(L^-1+L^{-K}/a²), polynomial L-small uniformly d≤polylog. On background bad event (relative probability O(l^-p) for arbitrary p from adaptive profile rate, or polynomial max weight bound), use polynomial normalized conditional D and winner-only conditional Jensen bound ≤C Var(X_w)/S²≤same total variance upper, so negligible in integrated normalized test. Hence fresh background can be treated as deterministic mean at desired constant-order expectation.

## 3. Winner harmonic kernel approximation in normalized centered test

On retained adaptive bins, quantitative kernel gives tip packet P with strong weighted-gap metric, background raw in tip units \(B=d e^{-\kappa b}u\), ordinary background old sine cB with c=π/4, errors on scale d arbitrarily polynomial-log small in bounded metric. Old w ideal \(w^*=A+B\); actual w difference from this given by packet raw/background errors; smooth χ(w/w0) transfers with polylog Lipschitz. Moment cutoff A,A_1≤polylog is permitted (strong packet power tail, uniform bounded metric rate); fresh marked sums coupled by matching particle counts/depths and marks. Bad packet cutoff probability can be arbitrary l^-p; normalized actual conditional Jensen polynomial on good bulk, so contribution negligible.

Let \(k(w)=s+\log_2(C_0 w), s=(α-2)l\). Winner old sine exact in tip units is \(\sum2^{-d_j}\sin(\theta[k(w)+d_j])\); fresh mark same sine with jumps ±1. Uniform angular expansion (or strong-gap cutoff proof) on retained supports yields
 old winner \(=\theta[k(w)A+A_1]+o(a l^{-p})\),
 fresh winner \(=\theta[k(w)t+t_1-Z]+o(a l^{-p})\)
in rare bounded metric at arbitrary power by choosing cutoffs; \(Z=\sum 2^{-d_j}Z_j\) signed marks, \(Et=A,Et_1=A_1,EZ=0\). Here errors are on scale **a**, not d, for winner: θ gap weight bounded by O(a) times weighted-gap metric, Taylor curvature on polylog depths negligible polynomial L-small; tail weighted first gap can be made tiny using strong packet metric. Old vs ideal w in logarithm incurs error \(O(\theta A l^{-p}\operatorname{polylog})=o(a l^{-p'})\) choosing rate; w,w*≥1 and background scale d polynomial l. Ordinary other-root mean sine error O(d l^-p) as established. Multiplication by cosθ in old mean denominator and centering difference cosθ−1=O(L^-2) negligible after scaling (winner only O(a) or background O(d), but background centered deviation canceled in (5)). 

Thus ideal harmonic old/fresh sine numerator
 \(S^*=cB+\theta(k(w^*)A+A_1)\),
 \(T^*=cB+\theta(k(w^*)t+t_1-Z)\),
 with \(ET^*=S^*\), both ≥c'(a+d) on u∈[1,2] (k~s≥cαl, t≥A/2≥1/2, |Z|≤t, and nonnegative gap marks). Candidate harmonic ratio T*/S* lies in compact positive interval uniformly because t,t1 weighted sums with bounded positive marks and |Z|≤t, k≫1. Centered ideal deviation \(Δ^*=T^*-S^*\) has magnitude ≤a polylog on compact strong packet supports; mapping Δ*/a Lipschitz polylog over packet metric and u and shared marks. Actual \(X_w/a\) approximates Δ*/a at arbitrary power, as above, and \(S/(a+d)\) approximates S*/(a+d) similarly. Therefore if \(z=(a+d)X_w/(a\lambda S)\), \(z^*=(a+d)Δ^*/(a S^*)\), they are close at arbitrary polylog rate, polynomial bounded on cutoffs. The normalized centered Jensen test
 \[
 (a+d)^2/a² \ \phi(1+(a/(a+d))z)
 \]
is uniformly polynomial-log Lipschitz in z on compact positive ratios and |z|≤polylog: derivative \((a+d)/a \phi'(1+(a/(a+d))z)= z/[1+(a/(a+d))z]\), no large factor a^-1. The same compact ratio bounds hold along line interpolation of actual and ideal z. Thus normalized conditional Jensen transfers via quantitative adaptive shared-mark kernel at arbitrary l^-p error. Bounded polynomial Lipschitz test extensions/cutoffs for packet and w ensure no unbounded testing; normalized actual conditional D bound handles exceptional packet/background tests, as argued above. Fresh mark errors on omitted sibling tails use weighted-gap metric.

The ideal Jensen \(E\phi(T^*/S^*)=\ln S^*-E\ln T^*\) since ET*=S*. Put \(x=cB/\theta\), \(k(w^*)=s+\log_2(C_0(A+B))\). This is exactly harmonic \(j_{k(w^*)}(P,x)\) of the continuum reference note. 
On each bin after multiplying L³ scale, error O(l) times arbitrary l^-p; sum O(l) bins negligible. The adaptive law has background raw variable B=d e^-κb u with transformed intensity \(c_i L^{-2}dB \mu_i\). Thus
 \[
 L³ E D_\alpha
 = c_i L\int_{e^{-\kappa b}d_{\min}}^{e^{-\kappa b}d_{\max}}
     E_\mu[j_{s+\log_2(C_0(A+B))}(P,cB/\theta)\,
             \chi((A+B)/w0)]dB+o(1).
 \tag{6}
 \]
Packet cutoffs can be removed as shown next. All use actual stationary law and quantitative adaptive rare transfer, not only conditional weak limit.


**Explicit weighted-gap depth truncation rate for the angular Taylor above.** Fix any target exponent p (including the desired polylog test norms). In the quantitative kernel's small seam choose r=C_r log₂l, short mark delay cutoff M=l^{B'} so that normalized discarded long-delay probability ≤C δ^-2(r+ln M)/√M=o(l^{-p'}), with p' as large as needed. A unique short subtree at an exact terminal tip has support in gaps d≤r+M (bounded ±1 jumps; exact tip restriction). The omitted actual same-root sibling **strong gap norm** has relative bounded-metric expectation O(δ^-2(1+r)^q2^-qr) for q∈(0,1) by the weighted-gap MRCA replacement of move's theorem, plus tiny multiple-mark/safety events. Choose C_r to make this at most l^-p'' with p'' large even after Markov at threshold l^-p'. Thus outside d≤r+M, actual packet strong norm is ≤l^-p' except normalized rare probability O(l^-p'), with all auxiliary exponents fixed. The limiting μ packet admits the same bound: couple its exact-tip law to threshold-r exact-tip occupation packet in stronger weighted Wasserstein, error C_q(1+r)^q2^-qr; the finite-r occupation long delay tail into n>M is C(1+r+ln M)/√M. On matched short packet and strong difference ≤l^-p', its tail beyond r+M ≤l^-p'. Arbitrarily small polylog exception therefore follows for both actual and limiting packets, **not merely from tightness of total strong norm**. For d_j≤r+M=poly(l), Taylor of sin at θ(k(w)+d_j) has error O(θ³(k(w)+M+r)^3) times packet raw mass ≤poly(l), negligible relative a, and signed jump/cos terms analogous. For larger gaps use global sine Lipschitz bound by θ(k(w)+d_j) (and Marked sums bounded per family), so omitted first-gap norm absorbs tail after division by a= l/L. This explicitly justifies angular linearization at arbitrary fixed polylog accuracy on all dyadic bins and the normalized Jensen test, including M≫l.

## 4. Remove ideal cutoffs and replace log(A+B) by log A

Change variable x=c B/θ. Let k_x=s+log₂(C0(A+θ x/c)). Earlier harmonic kernel bounds:
 \(0≤j_k(P,x)≤C k² A/(x+k A)^2\),
 \(|\partial_k j_k|≤C k A/(x+kA)^2\)
for k≥2, uniform packet with finite gap norm; these were proved from conditional mark variance and covariance, not gap mean. Since A≥1, all parameters ≥s for large N. Define \(K_A=s+C\ln A+C\). For x≤A K_A, j≤C/A, integral ≤C K_A. For x>A K_A, k_x≤C(K_A+\ln(x/(A K_A)))\) since θ≤1 and logarithms elementary, so integrate \(C A k_x²/x²\) ≤C K_A. Same bound for k_ref=s+log₂(C0 A). Thus both integrals finite conditionally and averaged \(\int j≤C(s+E\ln A)\). Packet strong norm power tail implies on A>l^{C/2} or strong norm cutoff large, expected integral ≤C E[(s+\ln A)1_\mathrm{tail}]=o(1) choosing C large. On A≤l^{C/2}, ideal w cutoff omitted only B≥w0−A≥w0/2; upper adaptive tail likewise B≥d_max*constant; corresponding x≥c L w0/2 or c L dmax, integrate C A k_x²/x² gives polynomial l/L→0. Lower adaptive excluded B<d_min*constant gives x≤C L dmin=C l^{1-B}, j≤C/A≤C, hence negligible. So remove these cutoffs at o(1) inside integral. 

For replacement \(k_\mathrm{ref}=s+\log_2(C_0A)\), k_x−k_ref=log₂(1+θ x/(cA)). Set x=s A y. Along parameter path k between ref and k_x, bound integrated derivative times dx:
 \(sA\cdot Ck A/(sAy+kA)^2=C(k/s)/(y+k/s)^2\).
Here k/s≥1 and ≤C(1+ln A+ln(1+y)) uniformly (s≥1, θ s=O(a)≤const). Multiply parameter difference ≤C ln(1+y) to dominate by
 \(C(1+\ln A+\ln(1+y))\ln(1+y)/(1+y)^2\),
 jointly integrable by packet log moment. For fixed packet and y, parameter difference →0 as θs→0. Dominated convergence gives integral difference o(1). Thus (6) becomes
 \(L³ ED_\alpha=(c_i Lθ/c)\int E j_{k_\mathrm{ref}}(P,x)dx+o(1)
 =4c_i \int E j_{k_\mathrm{ref}}dx+o(1)\),
since Lθ/c=4+O(a), integral O(l) and a l→0. Invoke harmonic continuum reference (1) with s=(α−2)l, yielding Dconst exactly. No finite raw or weighted gap expectation used.

## Remaining

Mconst and Dconst cancel the same conditional marked log-square and logloglog terms. Actual speed identity yields
 \(L³ v_N+κL−6κl=2κ(\bar\gamma_i−\log₂C_0−2)−L³ E Q_\alpha+o(1)\).
The constant-order actual narrow moving trim is supplied by [4387](../4387-absolute-trim-constant/theorem.md). Together these complete the [speed theorem](theorem.md). Independent internal audits passed.
