---
title: "Two-sided oscillation in square-divisor Möbius sawtooth sums and a reciprocal-power Walfisz–Liu bound"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "For the square-divisor sum F_2(y)=Σ_{m≤√y} μ(m)({y/m²}−1/2)/m we prove quantitative two-sided unboundedness of order at least log_3 y/log_4 y. A separated prime-block CRT tilt controls all composite active Fourier contributions. We also sharpen the directly applicable prior upper bound to the Walfisz–Liu scale (log y)^(2/3)(loglog y)^(1/3) for every fixed positive integer reciprocal power. The upper proof combines Karatsuba's reciprocal-phase estimate, Möbius Type I/II decomposition and jump-safe trigonometric approximation."
---

# Results and prior status

Let ψ(t)={t}−1/2 with its right-continuous integer convention, μ the Möbius function, and for a fixed positive integer k put

$$
F_k(y)=\sum_{m\le y^{1/k}}\frac{\mu(m)}{m}\psi(y/m^k).
$$


**Theorem 1.** For integer y tending to infinity there are both positive and negative sequences with

$$
F_2(y)=\Omega_{\pm}(\log_3 y/\log_4 y).
$$


In plain-text formulas << and >> denote bounds up to constants. Here log_1 y=log y, log_(j+1)y=log(log_j y). In particular the square-divisor sum is unbounded on each side.

**Theorem 2.** For every fixed integer k≥1 and real y tending to infinity,

$$
F_k(y)\ll_k(\log y)^{2/3}(\log\log y)^{1/3}.
$$


The case k=1 recovers Liu's known bound. For k≥2 the estimate gains two powers of loglog y over the directly applicable result of Pétermann [4], Theorem 2. This is a standard-method extension with explicit proof and provisional priority.

In notation of MathOverflow 519982 [1], define b_k=id*λ_k with λ_k(m^k)=μ(m)m^(k−1), zero otherwise. Its Dirichlet series is ζ(s−1)/ζ(ks−k+1). The error in its summatory asymptotic y²/(2ζ(k+1)) is −yF_k(y)+O_k(y), as follows below. Consequently the original square-power error has two-sided quantitative oscillation Ω±(y log_3 y/log_4 y) and upper O(y(log y)^(2/3)(loglog y)^(1/3)). The suggested stronger square-root-loglog oscillation scale remains open.

The original author [1] proposes a CRT sine kernel and derives the arithmetic error formula. We credit that insight; our separated prime blocks and exact active-subset averaging resolve the composite terms in the lower-bound proof. Related arithmetic progression and fractional-part sums arise in Montgomery, Codecà and Pétermann. A direct prior search initially missed Pétermann's 1998 Theorem 2, but two independent reviewers checked the exact hypotheses against the square-supported weights and established that it already gives F_k(y) << _k(log y)^(2/3)(loglog y)^(7/3) for k≥2, hence the qualitative sublogarithmic upper question was already settled by this published theorem. We explicitly withdraw any claim of novelty for the independent weaker log/loglog upper derivation. The sharper exponent in Theorem 2 uses Pétermann's own primary reciprocal-phase Lemma C1 (Karatsuba) with a Type I/II and odd smoothing argument. Classical Liu treats k=1; Suzuki's stated broader class does not directly include k≥2 because its V2 moment bound fails. We attribute all these prior methods, and do not claim absolute priority for the sharper upper after scoped searches.

# Exact CRT averages and qualitative lower bound

In the lower-bound sections write F=F_2.

# 1. Exact weighted average despite variable cutoff

Fix finite squarefree D (product of selected primes $\mathcal P$), signed parameter ε with |ε|≤1, and nonnegative periodic weight

$$
w_D(y)=\prod_{p\mid D}(1+\epsilon\sin(2\pi y/p^2)),\quad T=D^2 .
$$

CRT gives period T and period mean exactly one. Write K_D=||w_D||∞ finite (dependence on D allowed). For squarefree m let d=gcd(m,D), t=m/d, so gcd(d,t)=1. Period mean of weighted sawtooth, denoted $\langle w_D\psi_m\rangle$, is over lcm(D²,m²). CRT averages inactive weight primes outside d to 1. Conditional on r=y mod d², the t² equally likely lifts of y mod m² are r+h d², h=0,…,t²−1 (order permuted by CRT). Direct arithmetic progression sum gives

$$
\frac{1}{t^2}\sum_{h=0}^{t^2-1}\psi((r+h d^2)/(d^2t^2))
=\frac{1}{t^2}\psi(r/d^2).
$$

Thus period mean equals

$$
\frac{1}{t^2}\operatorname{Av}_{r\mathrm{mod}\, d^2}
 \psi(r/d^2)\prod_{p\mid d}(1+\epsilon\sin(2\pi r/p^2)).
$$

Because the weight here has mean 1 and |ψ|≤1/2, absolute mean≤1/(2t²)≤D²/(2m²). Hence $\sum_{m\ge1}\mu(m)\langle w_D\psi_m\rangle/m$ absolutely converges (squarefree m only).

We prove

$$
\lim_{Y\to\infty,\,Y\in\mathbb{N}}\frac{1}{Y}\sum_{Y\le y<2Y}w_D(y)F(y)
=\sum_{m\ge1}\frac{\mu(m)}{m}\langle w_D\psi_m\rangle .
$$

Call the preceding weighted limit identity (L1). Fix A≥2. For m≤√Y/A, cutoff includes m for all y in block. The average over Y integers differs period mean by at most C K_D T m²/Y (remove whole periods, remainder ≤period, each summand bounded). Sum errors with weight 1/m gives O(K_D T/A²), and the sum of period means tends the full series by absolute convergence as Y→∞. For remaining m∈(√Y/A,√y], use prime number theorem form M(u)=Σ_{n≤u}μ(n)=o(u). For fixed A, uniformly y∈[Y,2Y), the function $g_y(s)=s^{-1}\psi(y/s^2)$ on s∈[√Y/A,√y] has sup≤A/(2√Y) and total variation O(A³/√Y): y/s² decreases over [1,2A²]; ψ has O(A²) variation on that range including jumps; 1/s monotone and bounded. By partial summation against μ (Riemann-Stieltjes with jump convention, or discrete version), $|\sum_{\sqrt{Y}/A<m\le\sqrt{y}}\mu(m)g_y(m)|\le C_A\sup_{\sqrt{Y}/A\le u\le\sqrt{2Y}}|M(u)|/\sqrt{Y}=o_A(1)$, including endpoint floor changes. Multiplying bounded w_D does not alter limit. Let Y→∞ first, A→∞ second, gives (L1). This step is essential; naive full variable-cutoff periodic averaging has nonvanishing error.

# 2. Active-subset identity

Let

$$
I(a)=\operatorname{Av}_{r\mathrm{mod}\, a^2}\psi(r/a^2)\prod_{p\mid a}\sin(2\pi r/p^2),\qquad
C(a)=\prod_{p\nmid a}(1-p^{-3}).
$$

a squarefree, a=1 interpreted r=0, empty product, I(1)=−1/2. C(a)∈[1/ζ(3),1].

Denote limiting mean in (L1) by M_D(ε). Group summation m=dt with d|D and (t,D)=1; squarefree t. The first conditional mean formula gives factor ∑_{(t,D)=1}μ(t)/t³=∏_{p∤D}(1-p⁻³). Expand product over p|d by active subset a|d. Average ψ(r/d²) times product of active sine factors: conditional on r mod a², same progression identity gives factor (a/d)², times I(a). Therefore

$$
M_D(\epsilon)
=\prod_{p\nmid D}(1-p^{-3})
\sum_{d\mid D}\frac{\mu(d)}{d}\sum_{a\mid d}\epsilon^{\omega(a)}(a/d)^2 I(a)
$$

$$
=\sum_{a\mid D} C(a)\frac{\mu(a)}{a}\epsilon^{\omega(a)} I(a).
$$

Call the active-subset identity (L2). For the second equality let d=a d' and sum d'|D/a, collecting factors 1-p⁻³; coefficients C(a) are INDEPENDENT of D. This handles all composites containing unselected primes and all inactive factors, exactly, not by absolute harmonic sum over m.

# 3. Single prime contribution and trivial within-block bound

For q=a², k nonzero modulo q, geometric derivative sum yields discrete Fourier coefficient

$$
\operatorname{Av}_{r\mathrm{mod}\, q}\psi(r/q)e^{2\pi i k r/q}
=-\frac{1}{q(1-e^{2\pi i k/q})},
\quad |\,\cdot\,|\le \frac{1}{4q\|k/q\|}.
$$

(Use |1−e^{2π ix}|=2|sinπx|≥4||x||.) For a=p, k=1, imaginary part gives $I(p)=-\cot(\pi/p^2)/(2p^2)$. For every p≥2, $-I(p)\ge c_0'>0$; for example sin t≤t and cos t≥√2/2 for t≤π/4 yield √2/(4π). Since μ(p)=−1, C(p)≥1/ζ(3), the term for p with ε>0 is ≥c_0 ε/p for absolute c_0>0. With ε<0 it is ≤−c_0|ε|/p.

For any a, |I(a)|≤1/2. Let a finite prime block B have harmonic mass H_B=Σ_{p∈B}1/p∈[1,2]. Sum absolute contributions in (L2) for a nonempty subset of B with ω(a)≥2:

$$
\frac{1}{2}\sum_{a\mid\prod B,\ \omega(a)\ge2}\frac{|\epsilon|^{\omega(a)}}{a}
\le\frac{1}{2}(e^{|\epsilon| H_B}-1-|\epsilon| H_B)\le C_0\epsilon^2
$$

for |ε|≤1, absolute C0. Fix once and for all small η>0 with C0 η²≤c0 η/2. Then the total **nonempty within each block** contribution in (L2) is ≥c0 η/2 for ε=+η, and ≤−c0 η/2 for ε=−η. This controls arbitrarily many primes in one block without requiring spacing within it.

# 4. Cross-block suppression by separation

Construct finite successive disjoint blocks B1,B2,… with H_B∈[1,2], with extreme growth of minimal prime allowed. Such blocks beyond any given cutoff exist by divergence of reciprocal primes; take consecutive available primes until harmonic mass first exceeds 1 (overshoot≤1/2). Write D_{i−1}=product of earlier primes. Choose minimum prime of B_i, denoted P_i, to exceed 4 D_{i−1}² (strictly larger if needed). For any active product a=a0 a1 where a0>1 divides D_{i−1}, a1>1 divides product B_i, expand active sine product into exponential modes with signs σ_p∈{−1,+1} and coefficient moduli 2^{-ω(a)}; total absolute coefficient sum one. For each mode

$$
s_0=\sum_{p\mid a_0}\sigma_p/p^2,\qquad s_1=\sum_{p\mid a_1}\sigma_p/p^2.
$$

The rational a0² s0 is integer coprime to every prime dividing a0, because modulo p its only surviving term is ±(a0/p)². Thus s0 is nonintegral and $\|s_0\|\ge1/a_0^2$. Meanwhile $|s_1|\le H_{B_i}/P_i\le2/P_i<1/(2D_{i−1}²)\le1/(2a_0²)$. Therefore $\|s_0+s_1\|\ge1/(2a_0²)$, and the discrete Fourier coefficient for ψ(r/a²) at this mode is at most $1/(4 a^2\|s_0+s_1\|)\le1/(2a_1²)$. Averaging the sine expansion yields

$$
|I(a_0a_1)|\le C/a_1^2.
$$

Call the preceding Fourier estimate (L3). So all cross-block terms in (L2) whose latest occupied block is i have absolute sum at most

$$
C(\prod_{p\mid D_{i-1}}(1+\eta/p)-1)
 (\prod_{p\in B_i}(1+\eta/p^3)-1)
\le C e^{2\eta(i-1)}\eta/P_i^2 .
$$

Here Σ_{p∈B_i}1/p³≤H_B/P_i²≤2/P_i². Choose P_i further so the last expression≤2^{-i}. This choice is compatible with harmonic divergence beyond any cutoff, and the bound holds for either sign ε. Each multi-block active set belongs to exactly one latest-block sum; no duplication. Earlier contributions in (L2) frozen because C(a) independent of D. No claim growth rate in y is made from extreme scale separation.

# 5. Conclude both signs

Let D_L=product of first L blocks. By (L2), a=1 term constant $-1/(2\zeta(3))$, within-block contributions ≥(c0η/2)L for ε=+η, and total cross-block absolute contribution ≤Σ_i2⁻i≤1. Therefore

$$
M_{D_L}(+\eta)\to+\infty,\qquad M_{D_L}(-\eta)\to-\infty.
$$

For each fixed L and sign, (L1) ensures the weighted average over [Y,2Y) tends M_{D_L}(±η). Nonnegative weight w_D has average→1, so its weighted averages normalized by sum weights also tend the same limit. For every sufficiently large Y a point y∈[Y,2Y) has F(y) at least M_{D_L}(+η)−1, or at most M_{D_L}(−η)+1 for negative tilt (potentially different y). As L arbitrarily large, both limsup and liminf follow.
Source's identity for b summatory follows from convolution and $\sum_{j\le u}j=u²/2-u\psi(u)+O(1)$: multiply μ(m)m and sum m≤√y; O(Σ m)=O(y), main extension tail $y²Σ_{m>√y}1/m³=O(y)$. Thus E_b(y)/y=−F(y)+O(1), both signs unbounded. Exact qualitative dichotomy answered, not source's stronger conjectural Ω± sqrt(loglog y).


# Quantitative lower bound

# 1. Truncate active subsets by cardinality

Fix L≥2 planned blocks, same fixed small η>0 from preceding argument. Let R=ceil(20 e L), with e natural-log base. The final selected primes have total harmonic mass H≤2L. In expression (L2) of preceding argument all active terms with ω(a)>R have absolute total

$$
\frac{1}{2}\sum_{s>R}\frac{(\eta H)^s}{s!}\le\frac{1}{2}\sum_{s>R}(e\eta H/s)^s\le 1
$$

(for η≤1, ratio ≤1/10). Thus can bound these terms globally irrespective of geometry. We still sum *all* within-single-block contributions using their lower/upper signs; apply discarded-set bound only to large-cardinality cross-block terms, which are a subset of above and not double counted.

# 2. Build L blocks with controlled growth

By classical prime Mertens $\sum_{p\le x}1/p=\log\log x+B+o(1)$, there is a fixed P_* such that for all integers P≥P_* the primes in [P,P^{16}] have harmonic mass ≥1 (log16>1). Choose consecutive primes in this range until mass first reaches 1; H_B∈[1,2], maximum ≤P^{16}.

Let M_{i-1} be largest selected prime before block i, M0=2. Choose minimum cutoff P_i the ceiling of max(P_*, 8M_{i-1}^{2R}, e^{10 i}, 1000); if necessary multiply the fixed constant so $C e^{2\eta(i-1)}\eta/P_i^2\le2^{-i}$ for absolute C in qualitative cross bound. This does not change growth. Distinct blocks. For any active set spanning earlier blocks and latest block i, with ω(a)≤R, its earlier product a0≤M_{i-1}^R. Therefore $\|s_0\|\ge1/a_0^2$, new signed sine frequencies sum ≤2/P_i<1/(2a_0²), and qualitative coefficient $|I(a0a1)|≤C/a1²$ remains valid. Sum over small-cardinality cross terms ≤ the same bound extending its nonnegative estimate to all earlier/new subsets, ≤2^{-i}. Sum large-cardinality cross terms ≤1 by section1. Consequently

$$
M_D(+\eta)\ge cL-C,\quad M_D(-\eta)\le -cL+C
$$

absolute c>0, C, D product of these L blocks. All coefficients in weighted limiting mean still exact.

Growth: M_i≤P_i^{16}, so $\log M_i\le C R\,\log M_{i-1}+C i+C$. Since i≤L and R=O(L), one may absorb additive into multiplier $C' L\log M_{i-1}$ (log M≥log2). Thus $\log M_L\le (C'L)^L\log2$, and

$$
\log\log M_L\le C L\log(2L).
$$


# 3. Quantitative finite averaging

Classical unconditional Mertens effective estimate $|\sum_{m\le u}\mu(m)|≤C_M u\exp(-c_M\sqrt{\log u})$ for u≥2. Primary modern explicit reference: *New explicit bounds for Mertens function and the reciprocal of the Riemann zeta-function*, arXiv:2208.06141; the published bound includes a log x prefactor, absorbed by reducing the positive constant in the exponential; the stronger KV form is not needed. This estimate also immediately implies qualitative PNT used previously.

Let K=||w_D||∞≤2^{ω(D)}≤D, period T=D². Choose A=D³, $Y=\lceil\exp(C_1(\log(2D))^2)\rceil$, absolute C1 sufficiently large. Repeat qualitative average proof without limits:
- m≤√Y/A, summed periodic replacement error ≤C K T/A²≤C D^{-3}.
- absolute tail of period means above √Y/A ≤C D² A²/Y=C D^8/Y.
- remaining cutoff m∈(√Y/A,√y] for y∈[Y,2Y) handled by same g_y variation O(A³/√Y), now $u\ge\sqrt{Y}/A$ implies $\log u\ge \tfrac12 C_1(\log(2D))^2-3\log D\ge c C_1(\log(2D))^2$ choosing C1 large. Effective Mertens and u≤√(2Y) give unweighted tail ≤C A³ exp(−c'\sqrt{C_1}\log(2D)). Multiplying K≤D yields ≤C D^{10}(2D)^{-c'\sqrt{C_1}}. Choose C1 to make this ≤O(D^{-3}) (and all lower bound domain requirements hold).
Thus $|Y^{-1}\sum_{Y≤y<2Y}w_D(y)F(y)-M_D(\pm\eta)|\le C$ universally, actually o(1) as D grows. Weight mean over this interval differs from 1 by ≤C K T/Y≤C D³/Y, so lies in [1/2,2] for sufficiently large L. Therefore at least one integer y_+∈[Y,2Y) has F(y_+)≥c'L, and at least one y_- similarly F(y_-)≤−c'L for all sufficiently large L (weights different signs; points need not coincide). Since F bounded on every finite set these samples tend to infinity.

# 4. Express in terms of the actual sample

Every selected prime ≤M_L, hence elementary $\log D≤M_L\log M_L$ (even without Chebyshev). For our y≤2Y, $\log y≤C(\log(2D))^2$, hence $\log_2 y≤C+2\log\log(2D)≤C+4\log M_L$, then using (A)

$$
\log_3 y≤ C+\log\log M_L≤ C' L\log(2L).
$$

For large z, z/log z increasing. Set z=log_3 y. Plug preceding upper bound and divide by log of that bound to get z/log z≤C'' L for sufficiently large L. Thus |F(y_±)|≥c'L≥c''' $\log_3 y_±/\log_4 y_±$, with requested separate signs. Source summatory error $E_b(y)=-yF(y)+O(y)$ transfers both signs after reversing. No uncontrolled size assumption on the CRT representative; sample existence derived from explicit finite averaging.


# Earlier published upper bound: verifying the hypothesis

For comparison, Pétermann [4], Theorem 2 (printed pp. 206–207), directly applies to v(m^k)=μ(m)/m and v(n)=0 off perfect kth powers for k≥2. This multiplicative function satisfies (h1) with α=0: Σ_(n≤x)n|v(n)|=Σ_(m≤x^(1/k)) m^(k−1)μ(m)^2=x/(kζ(2))+O_k(x^(1−1/(2k))), by squarefree counting and partial summation. Its squared moment Σ(nv(n))² << _k x^(2−1/k) satisfies (h2*) with any fixed sufficiently small positive logarithmic exponent; prime powers beyond k vanish. For (h3*) the only nonzero prime-power term p^νv(p^ν) is −p^(k−1) at ν=k, monotone and bounded in absolute value by p^(ν−1). For (h4), Σ γ^Ω(n)|v(n)|≤Π_(p≤x^(1/k))(1+γ^k/p) << _γ(log x)^(γ^k). Take β=0 and b=1/2 in that theorem's truncation x exp(−(log x)^b); the omitted kth-power tail costs O_k(sqrt(log x)+1) by the harmonic sum. Thus the printed logarithmic exponent 7/3 is a direct earlier upper bound.

Suzuki [6], Theorem 1, does not directly yield the desired sharper exponent for this weight when k≥2: taking its v(n)=n v_P(n) gives second moment of order x^(2−1/k), rather than x times a log power. Hence the argument below invokes the primary Karatsuba reciprocal-phase estimate directly rather than incorrectly applying Suzuki's hypotheses.

# A sharper all-fixed-power upper bound

# Primary reciprocal exponential estimate

Pétermann, On an estimate of Walfisz and Saltykov, JTNB 10 (1998), DOI 10.5802/jtnb.225, primary PDF https://www.numdam.org/article/JTNB_1998__10_1_203_0.pdf printed p209 (PDF index7, screenshot checked), Lemma C1:
for positive integer k, 0<ε<=1, z>=Q^{k+ε}, exp(48(k+1)^2/ε²)<Q<=Q'<=2Q, and β=log Q/log z, one has
 |Σ_{Q<=q<=Q'} e(z/q^k)|  <<  Q^(1−cβ²)
with some c>0. The lemma is obtained from Karatsuba's theorem; take fixed k and ε=1, hence positive constants uniform in Q,z. The primary source's notation ambiguous if Q must be integer, so take Q=floor X always; use differences of prefixes (endpoints O(1)) for subintervals of [X,2X]. A negative phase is handled by conjugation. We also use standard second derivative estimate (Heath-Brown arXiv:1601.04493v3 equation (1), r=2).

Put L=log y, ell=log L, γ=K(ell/L)^(1/3), K large fixed depending on k. Thus γ→0, γL/ell→∞, and γ³L=K³ell. For X∈[y^(γ/20),y], real A with F0=|A|/X^k∈[y^(γ/3),y²], any subinterval I of [X,2X], claim


$$
|\sum_{n\in I} e(A/n^k)|\ll_k X L^{-100}.
$$

Call this (U1).
If F0<X, second derivative λ approximately _k F0/X² gives normalized bound √F0/X+1/√F0 << _k X^-1/2+y^(-γ/6) << L^-100. If F0>=X, then |A|>=X^(k+1)>=Q^(k+1) and Q is large enough for C1. log Q≥γL/21 eventually and log|A|≤(k+2)L. Therefore Q^(−cβ²)=exp(−c(logQ)^3/(log|A|)²)≤exp(−c_k γ³ L)=L^(−c_k K³). Pick K so c_kK³>=101. Small O(1) endpoints absorbed since X grows faster than L^100. This proves (U1) uniformly; no growing derivative order required.

# Möbius weighted middle exponential sums

For N∈[y^γ/2,y^(1/k−γ)], I⊂[N,2N], integer 1≤|h|≤H=ceil(γ^-4) (H<=L² eventually), show


$$
|\sum_{n\in I} \mu(n)e(hy/n^k)|+|\sum_{n\in I}e(hy/n^k)|\ll_k N L^{-40}.
$$

Call this (U2).
Direct unweighted (U1): F0=|h|y/N^k between y^(kγ) and y² eventually. Define U=floor(N^.1), a=μ 1_{n<=U}, b=μ−a. μ=2a−a*a*1+b*b*1 by μ*1=δ since (b−a)*(b+a)*1=b−a. On I, a zero. Type I group l=de<=U², coefficient ≤τ(l). Inner scale X=N/l≥N^.8≥y^(γ/20) eventually, phase A=hy/l^k, F0=|h|y/N^k. Apply (U1); sum τ(l)/l≤(1+log y)^2, giving O(N L^-98).
Type II group d>U,m=et>U, α_d=b(d) bounded1, β_m=(b*1)(m) bounded τ(m). Dyadically partition into D≤d<2D, M≤m<2M, clipped d>U; nonempty dm∈I implies N/4≤DM≤2N and D,M>U/2≥y^(γ/20) eventually. At most O(L²) boxes. CS in d, expand m1,m2:
 |S|² << D Σ_{m1,m2 approximately M}|β_{m1}β_{m2}| |Σ_{d∈I(m1,m2)}e(hy(m1^-k−m2^-k)/d^k)|.
Inner I(m1,m2) intersection d box, d>U and both product intervals, hence interval. Close pairs gap≤M y^(-γ/2), total weight ≤(2M y^(-γ/2)+1)Σ τ(m)² by 2ab≤a²+b². τ²≤τ4 (prime powers), Σ_{m<=X}τ4(m)≤X(1+logX)^3, so weight  << M² y^(-γ/20)L³. Inner sums trivial D. For farther pairs, by mean value theorem
 |hy(m1^-k−m2^-k)|/D^k approximately _k (|h|y/N^k)(|m1−m2|/M).
Lower  >> _k y^((k−1/2)γ)≥y^(γ/3) eventually even k=1; upper ≤y² since H≤L² and N≥y^γ/2. Apply (U1). Total far pair weight ≤(Στ)^2 << M²L². Consequently
 |S|² << _k D²M²(y^(-γ/20)L³+L^-98) << _k D²M² L^-98.
Take root and sum O(L²) boxes giving O_k(N L^-47), stronger than (U2). Short subintervals and all real y included.

# Sawtooth jump-safe and endpoints

Take η=γ, H=ceil γ^-4. Let ψ_η periodic continuous agree with ψ off dist(t,Z)<η, interpolate linearly on [−η,η] between ψ(−η)=.5−η and ψ(η)=η−.5. This function is odd in signed representative [−.5,.5] and mean zero, bounded, Lip O(1/η). At exact integer ψ−ψ_η difference -.5, abs≤1. Let R_η≥indicator of dist≤η be continuous periodic, equal1 on this arc, taper to0 at distance2η. Mean O(η), bounded by1, Lip O(1/η). Fejér convolution K_H for both gives uniform approximation O(Lip log H/H)=O(γ³ log H)=o(γ), from K_H(t)≤min(H,C/(H||t||²)) and unit integral. Coefficients bounded by supremum norm, ≤H frequencies each sign; mean ψ_η=0 exact, so weighted polynomial has no constant Möbius mode. Apply (U2) to all nonzero modes for both, H L^-40=o(γ), constant R mode O(γ). Hence weighted ψ_η sum and unweighted R sum O_k(Nγ). Since |μ|≤1 and |ψ−ψ_η|≤R_η, original sawtooth sum O_k(Nγ) uniformly all partial intervals. Abel summation with 1/n gives O_k(γ) per dyadic interval. There are O(L) middle intervals. Below y^γ and above y^(1/k−γ) up to y^(1/k), harmonic absolute contribution O(γL+1) (high cut nonempty for large y γ<1/(2k)). Total O_k(γL)=O_k(L^(2/3)ell^(1/3)).

# General source arithmetic mean

For k>=1 define b_k=id * λ_k, λ_k(m^k)=μ(m)m^{k−1}, zero elsewhere. Then DS ζ(s−1)/ζ(ks−k+1). Summatory T(y/m^k) multiplied by μ(m)m^{k−1} yields main y²/(2ζ(k+1)) (extend absolutely, tail y² times Σ_{m>y^(1/k)} m^(−k−1)=O_k(y)), error −y F_k(y)+O_k(y) (remainder Σ m^{k−1}=O_k(y)). Thus exact Liu-scale error for all fixed k. For k=1 recovers prior Euler totient estimate, no novelty.


# Independent verification and scope

Two cold referees reconstructed the active-divisor identity, moving cutoff, Fourier coefficient sign, separated-block scale, quantitative Mertens bound and sampling. One independently checked 108 exact rational CRT projection cases spanning 1,136,802 residue terms and 60 active subset terms without discrepancies. The included exact BigInt supplement independently verifies 108 periodic projections and 187 active-subset terms over 1,143,932 residue terms using shifted rational delta weights; all pass. This checks the CRT algebra, not sine transcendental estimates. The upper bound received two separate cold proofs/audits of the reciprocal-phase lemma, exact Möbius identity, Type I/II scales, divisor moments, odd jump interpolation and Fejér approximation. The earlier stronger-than-our-first-attempt published upper was discovered by the second referee and separately verified in the primary scan. All attribution is explicit. The argument is analytic, not a numerical inference. No external referee, formal Lean proof or settled priority is claimed.

The exact optimal scale of oscillation for F_2, particularly the stronger suggested sqrt(loglog y), remains open. The k≥2 upper extension is limited to each fixed power; there is no uniform claim when k grows with y.

# References

[1] MathOverflow 519982, Is the error term in the mean value of ζ(s−1)/ζ(2s−1) of size O(x)?, December 2026. https://mathoverflow.net/questions/519982.

[2] H. L. Montgomery (1987), oscillation methods for totient error terms; related sine/resonance context.

[3] Codecà (1984), Pétermann (1990), arithmetic progression means and fractional-part sums; the direct submultiplicativity hypothesis of the 1990 result is not assumed here.

[4] Y.-F. S. Pétermann, On an estimate of Walfisz and Saltykov, Journal de Théorie des Nombres de Bordeaux 10 (1998), 203–215, Theorem 2 and Lemma C1 (p. 209). DOI 10.5802/jtnb.225. https://www.numdam.org/article/JTNB_1998__10_1_203_0.pdf.

[5] H.-Q. Liu, On Euler's function, Proceedings of the Royal Society of Edinburgh A 146 (2016), 769–775.

[6] K. Suzuki, arXiv:1811.02556v2, Theorem 1; prior generalization of the Liu scale under stated assumptions. https://arxiv.org/abs/1811.02556.

[7] D. R. Heath-Brown, A new k-th derivative estimate for exponential sums via Vinogradov's mean value, arXiv:1601.04493v3, equation (1), classical second derivative bound. https://arxiv.org/abs/1601.04493.

[8] E. S. Lee and B. C. Leong, New explicit bounds for Mertens function and the reciprocal of the Riemann zeta-function, arXiv:2208.06141v5. https://arxiv.org/abs/2208.06141.

