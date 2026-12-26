# Exact limiting laws of nearly critical INAR(1): discrete self-decomposability and a counterexample to the 2007 conjecture

**Final verification update, 26 December 2026:** dual independent editorial fidelity reviews passed; all 13 exact Lean modules passed author, root and independent imported-object replay, with 224 standard-only independent cumulative reports. Exact editorial source SHA256 f1df4e766a28e0d10cb795431f71b7b5f6975ecdda06300ea5db218ba2fff761. Status-only update, no mathematical changes.

26 December 2026. AI-assisted mathematical manuscript; mathematical audits completed internally; independent expert review and research-priority verification remain outstanding. The formal appendix distinguishes direct compiler verification and independent object replay. Primary source: László Györfi, Márton Ispány, Gyula Pap and Katalin Varga, “Poisson limit of an inhomogeneous nearly critical INAR(1) model,” Acta Sci. Math. (Szeged) 73 (2007), 789–815, arXiv:math/0703754, direct journal PDF https://acta.hu/download.phtml?id=2967. The unnumbered Open Problem, printed p.809, immediately following Theorem 5 (printed p.806) and Example 2, conjectures that every compound Poisson law is attainable as a limiting distribution of an inhomogeneous INAR(1) process. The intended context is their nearly critical model with diverging cumulative thinning deficit, not an unrestricted INAR process (which trivially realizes any law with zero thinning and identical innovations). We give a complete characterization in that intended setting, a counterexample robust even to summable thinning deficits if all thinning probabilities are strictly less than one, and an exact separate classification retaining every moment/series hypothesis of their Theorem 5. Discrete self-decomposability and its compound Poisson characterization are classical Steutel–van Harn results, explicitly credited.

## 1. Model and statements

For independent immigration variables ε_n in N_0, and independently Bernoulli-thin each existing particle with probability ρ_n∈[0,1], consider
\[
X_0=0,\quad X_n=T_{\rho_n}X_{n-1}+\varepsilon_n,\qquad T_s X=\sum_{\ell=1}^{X}\xi_\ell,\quad \xi_\ell\overset{\rm iid}{\sim}{\rm Bernoulli}(s).
\]
Thinnings at different generations and all immigration variables are independent as in source Eq.(1.1). Fix any deterministic schedule satisfying
\[
0\le \rho_n<1,\quad \rho_n\to1,\quad \sum_n(1-\rho_n)=\infty.
\tag{C}
\]
No moments of immigration are assumed in Theorem A. Write a probability law π on N_0 with pgf P; call π **discretely self-decomposable (DSD)** if for every s∈(0,1), \(P(z)=P(1-s+s z)Q_s(z)\), z∈[0,1], for some probability generating function Q_s. This is the classical binomial-thinning version of self-decomposability.

**Theorem A (full limit characterization).** Under any schedule (C), the set of all attainable proper weak marginal limits of X_n is precisely the DSD probability laws on N_0. Equivalently these are exactly the laws with pgf
\[
P(z)=\exp\left(\sum_{j\ge1}\mu_j(z^j-1)\right),\qquad
\mu_j\ge0,\quad \sum_j\mu_j<\infty,\qquad
j\mu_j\ \text{nonincreasing in }j.
\tag{1}
\]
In particular \(2\,\mathrm{Poisson}(\alpha)\), α>0, is not attainable; here μ_2=α and μ_j=0 for all j≠2. This disproves the source's conjecture under its natural nontrivial near-critical regime. No immigration factorial moment hypothesis is needed. Moreover every law (1) is realizable by independent compound Poisson immigrations whose probability of being nonzero tends to zero. For an arbitrary fixed schedule (C), one explicit construction gives the exact finite-time pgf
\[
P_n(z)=\frac{P(z)}{P(1-\rho_{1:n}+\rho_{1:n}z)},\qquad
\rho_{1:n}=\prod_{\ell=1}^n\rho_\ell.
\tag{2}
\]

**Theorem B (exact source Theorem 5 subclass).** If one additionally retains source p.806 Theorem 5(ii), namely for every j≥1
\[
\lim_{n\to\infty}\frac{m_{n,j}}{j(1-\rho_n)}=\lambda_j\in[0,\infty),\quad
m_{n,j}=E[(\varepsilon_n)_j],
\qquad
\frac1{j!}\sum_{i=0}^\infty\frac{(-1)^i}{i!}\lambda_{j+i}
\quad\text{exists},
\tag{3}
\]
then the attainable limit laws are exactly those (1) satisfying
\[
\sum_{k\ge1} 2^k k^r\mu_k<\infty \quad\text{for every integer }r\ge0.
\tag{4}
\]
For those laws, the source series (5.7) is absolutely convergent and equals μ_j. For each schedule (C), the explicit residual construction in Theorem A realizes the law and actually satisfies (3). The moment-restricted classification is strictly smaller than the unrestricted DSD class; source Example 2 with μ_j=1/j² is a DSD law outside (4) and requires relaxation of (3), in agreement with the source.

**Theorem C (robust counterexample without diverging deficit).** Suppose only ρ_n<1 for all n and ρ_n→1 (no assumption on \(\sum(1-\rho_n)\)). More generally, every proper limiting distribution that puts positive probability on the positive integers has two consecutive integers of positive probability. In particular, a nonzero limit supported entirely on even integers, such as \(2\,\mathrm{Poisson}(\alpha)\) for α>0, is impossible. The claim holds also for arbitrary initial integer-valued probability laws, not just zero start. If strict ρ_n<1 is dropped and the sequence is eventually 1, arbitrary laws can of course be realized by a single final immigration; this trivial case is not the source's Theorem 5 regime.

## 2. Why every proper limit under (C) is DSD

For 0≤k≤n the branching/immigration construction gives
\[
X_n\stackrel d=T_{\rho_{k+1:n}}X_k+Z_{k,n},
\tag{5}
\]
with the two terms independent and nonnegative integer valued. This follows by tracking descendants of the population at k separately from later immigrants. For each individual present at k, survival to time n is an independent Bernoulli event of probability product \(\rho_{k+1:n}\); immigrant descendants use independent offspring marks. Equivalently compose the binomial thinning pgfs, which multiply parameters. The random variable Z is the process of all subsequent immigration surviving until n, independent of X_k and its subsequent descendants. Both marginals can therefore be realized as independent on one probability space.

Suppose X_n⇒π (a proper probability distribution on N_0). Fix s∈(0,1) and t=−log s>0. For all sufficiently large indices \(\rho_n>0\). Let \(b_n=\sum_{\ell=n_0+1}^n-\log\rho_\ell\) for fixed n_0 large. Then b_n→∞ by \(-\log\rho_\ell\ge1-\rho_\ell\) and (C), while increments b_n−b_{n−1}→0. For each large n select k(n) with
\(b_{k(n)}\le b_n-t<b_{k(n)+1}\).
Such k exists since b_n is nondecreasing and tends to infinity. It tends to infinity because \(b_n-t\to\infty\). Consequently \(b_n-b_{k(n)}\to t\), and \(\rho_{k(n)+1:n}\to s\).

Tightness of X_n and (5) imply tightness of Z_{k(n),n}, since it is nonnegative and stochastically bounded by X_n. Take a convergent subsequence Z⇒R_s. Also \(T_{\rho_{k(n)+1:n}}X_{k(n)}\Rightarrow T_s X\), X∼π, by convergence of the thinning parameter and input law. An elementary justification: for bounded continuous test functions on N_0, restrict input X_k≤M, sum over its finitely many possible values using point-mass convergence and continuity of each binomial law, then control the remaining terms by tightness. Independence of the two components in (5) passes to their limits, by product-marginal convergence on this discrete state space (or pgf factorization). Thus
\[
X\stackrel d=T_s X'+R_s,\qquad X'\sim\pi,\quad R_s\perp X'.
\]
This is DSD for arbitrary s. No assumption that the immigration itself is infinitesimal, compound Poisson, or integrable has been used. The only schedule requirements are (C), indeed the argument uses solely ρ_n→1 and divergence of the product exponent eventually.

## 3. Classical DSD law characterization, with a self-contained proof

Theorem (1)'s equivalence is due to the classical discrete analogues of self-decomposability. See F.W. Steutel and K. van Harn, “Discrete analogues of self-decomposability and stability,” Annals of Probability 7 (1979),893–899, DOI10.1214/aop/1176994950, direct author archive https://pure.tue.nl/ws/files/1956807/Metis199408.pdf; and their later monograph *Infinite Divisibility of Probability Distributions on the Real Line* (2004). We prove the representation here for completeness, not claim novelty for this general theorem.

### Necessity: DSD implies compound Poisson with j μ_j decreasing

Let P be a DSD pgf. First \(p_0=P(0)>0\). Otherwise the least point m≥1 of its support has p_m>0. The thinning T_s X has positive mass at zero for every s∈(0,1), so any independent remainder R_s with law Q_s has minimum support m (minimum support of a sum of independent nonnegative integer variables is the sum of the minima). Thus \(p_m=P(1-s)P(R_s=m)\le P(1-s)\). Let s↑1 to get p_m≤P(0)=0, contradiction.

The DSD pgf identity holds as an analytic identity in the open disk by the identity theorem (for |z|<1, \(|1-s+s z|<1\)). As s↑1, the remainder mass at zero is \(Q_s(0)=p_0/P(1-s)\to1\). Fix one s sufficiently close to 1 that Q_s(0)>1/2. Then for every |z|≤1,
\[
|Q_s(z)|\ge Q_s(0)-\sum_{j\ge1}[z^j]Q_s\ge2Q_s(0)-1>0.
\]
If P(z_0)=0 for some |z_0|<1, the identity implies P(1-s+s z_0)=0, and iteration implies \(P(1-s^n+s^n z_0)=0\) for every n. But these arguments tend to 1 within the unit disk; any pgf is continuous at 1 from inside the closed disk by dominated convergence of its nonnegative absolutely summable coefficients. Contradiction to P(1)=1. Therefore P is zero-free on the open unit disk.

Take the analytic logarithm \(H(z)=\log P(z)\) on the disk with H(0)=log p_0 real; along [0,1) it is the ordinary real log. Its real power series is \(H(z)=H(0)+\sum_{j≥1}b_j z^j\). Write s=1-h, h↓0. For each compact disk |z|≤r<1, and sufficiently small h, the arguments z+h(1-z) stay in a larger compact subdisk. Taylor expansion uniformly there gives
\[
Q_{1-h}(z)=\exp(H(z)-H(z+h(1-z)))
=1-h(1-z)H'(z)+O_r(h^2).
\]
For every coefficient j≥1, [z^j]Q_{1-h}(z)≥0, so Cauchy coefficient estimates for the uniform analytic expansion and division by h give
\[
c_j:=j b_j-(j+1)b_{j+1}\ge0.
\tag{6}
\]
Thus the real sequence j b_j is nonincreasing. It cannot become negative: if j_0 b_{j_0}≤−c<0, all later b_j≤−c/j, and for real x↑1 the partial-tail bound on H(x) gives \(H(x)\to-\infty\), contradicting \(\log P(x)\to0\). Hence b_j≥0. Now monotone convergence as x↑1 shows \(\sum_{j≥1}b_j=-\log p_0<∞\). Put μ_j=b_j; this gives (1), including the degenerate zero law. Nonnegative μ with finite sum indeed encodes a compound Poisson distribution on N_0. Since j μ_j is nonincreasing and μ summable, \(\lim_{j\to\infty}j\mu_j=0\), else μ_j≥constant/j. The canonical differences
\[
c_j=j\mu_j-(j+1)\mu_{j+1}\ge0,
\qquad\sum_{j≥1}c_j=\mu_1
\tag{7}
\]
therefore form a finite nonnegative measure. This completes the classical necessity, with no unstated moment assumption.

### Sufficiency and explicit residual compound Poisson law

Conversely suppose μ obeys (1), and define H(z)=Σ μ_j(z^j−1). Define \(B(z)=-(1-z)H'(z)\) on |z|<1. By termwise analytic differentiation and (7),
\[
B(z)=\sum_{j≥1}c_j(z^j-1).
\tag{8}
\]
The right side extends continuously to the closed unit disk because Σc_j<∞. For s=e^-t∈(0,1) and real z∈[0,1), define L_v(z)=1-e^-v+e^-v z. Chain differentiation gives
\[
\frac d{dv}H(L_v(z))=(1-L_v(z))H'(L_v(z))=-B(L_v(z)).
\]
Consequently
\[
H(z)-H(L_t(z))=\int_0^t B(L_v(z))\,dv .
\tag{9}
\]
For each v≥0, \(B(L_v(z))=\sum_{j≥1}c_j[(1-e^{-v}+e^{-v}z)^j-1]\) is a compound Poisson exponent: it has jump rates on k≥1 given by \(\sum_j c_j\mathbb P(\mathrm{Bin}(j,e^{-v})=k)\), ignoring zero jumps. Their total rate is at most μ_1. Integrating those nonnegative rates over v∈[0,t] is legitimate by Tonelli and gives finite rates of total ≤t μ_1. The corresponding exponent equals the integral in (9) by absolute integrability on real [0,1]. Hence \(Q_s(z)=\exp(H(z)-H(1-s+s z))\) is itself a compound Poisson pgf. This proves DSD and also constructs its residual explicitly. For s=0 take Q_0=P (the thinning is identically zero). At s=1 Q_1=1.

Notice \(P(Q_s\text{-variable}>0)\le\mu_1(-\log s)\), so for s→1 these innovations are rare in probability even if their expected sizes are infinite.

## 4. Attainability under every prescribed schedule (C)

Given P DSD, use independent ε_n∼Q_{\rho_n}, independent of all thinning marks. Let L_s(z)=1-s+s z. The recursion for pgfs is \(P_n(z)=P_{n-1}(L_{\rho_n}(z))Q_{\rho_n}(z)\), with P_0=1. Successive substitution using \(L_a(L_b(z))=L_{ab}(z)\) and the residual formula proves by induction exactly (2). The denominators are positive for real z∈[0,1] since p0>0. Condition (C) implies \(\rho_{1:n}\to0\): if any ρ=0 the product is already zero, else use \(\log\rho\le-(1-\rho)\). Thus denominator tends to P(1)=1 and P_n(z)→P(z) for z∈[0,1]. This implies weak convergence of the integer-valued laws. For clarity, tightness follows directly from monotone coupling with a stationary version: if an initial independent X_0^*∼π shares the same innovations and thinning marks, its marginal is π at every generation by the factorization, and it dominates the zero start. Every subsequential weak limit thus has pgf P by bounded convergence and uniqueness, proving full convergence. The innovations are compound Poisson by §3 and P(ε_n>0)→0 by the bound there. This proves Theorem A under every schedule (C), including strictly positive schedules such as ρ_n=n/(n+1) with product 1/(n+1), so no artifice of taking ρ=0 initially is required.

## 5. Exact limits when every hypothesis of source Theorem 5 is imposed

Let \(M_j=\sum_{k≥1}(k)_j\mu_k\) be the jth factorial moment of the target Lévy measure (not of the compound Poisson random variable itself). We show that the source λ_j in (3) are exactly M_j, and the series requirement imposes precisely (4) in addition to DSD.

### Necessity under source (3)

Under source (3), it is important that finitely many early immigration moments may be infinite at a specified order: a finite asymptotic limit does not impose finiteness at every earlier index. We therefore reproduce the relevant source Eq.(5.3) and Eq.(5.6) argument with explicitly discarded finite prefixes. This also verifies the source's limiting CP representation without reliance on any unstated early-moment hypothesis.

Put \(p_{k,n}=\rho_{k+1:n}\), and define the aggregate thinned immigration measure
\[
\nu_n(\ell)=\sum_{k=1}^n\mathbb P(T_{p_{k,n}}\varepsilon_k=\ell),\qquad \ell\ge1 .
\]
For each fixed k, \(p_{k,n}\to0\) by (C), and therefore \(\mathbb P(T_{p_{k,n}}\varepsilon_k>0)\to0\) by dominated convergence conditional on the almost surely finite integer ε_k. It follows that removing any fixed finite prefix changes every \(\nu_n(\ell)\), and its total mass, by o(1). This does not require finite moments of that prefix.

For every fixed order j≥1, choose K large enough that \(m_{k,j}<∞\) for k≥K, as ensured by (3). We have
\[
\sum_{k=K}^n m_{k,j} p_{k,n}^j\longrightarrow\lambda_j .
\tag{10}
\]
Indeed, let \(t_{k,n}=(1-\rho_k^j)p_{k,n}^j\). These telescope:
\(\sum_{k=K}^n t_{k,n}=1-\rho_{K:n}^j\to1\).
Every fixed k contributes \(t_{k,n}\to0\); and \(m_{k,j}/(1-\rho_k^j)\to\lambda_j\) as k→∞, since \(j(1-\rho_k)/(1-\rho_k^j)\to1\). The weighted average with weights t_{k,n} gives (10) by splitting a fixed initial part and an arbitrarily accurate eventual tail. This is the source Eq.(5.3) with prefix truncation. It applies simultaneously to any finite list of orders by choosing K sufficiently large.

To obtain pointwise limiting mass, fix \(\ell≥1\) and I≥1, choose K so the orders \(\ell,\ldots,\ell+2I\) are finite for k≥K. The elementary Bonferroni/Taylor inequalities for \((1-p)^m\) on p∈[0,1], multiplied by \(p^\ell\binom{\varepsilon_k}{\ell}\) and averaged, give
\[
\frac1{\ell!}\sum_{i=0}^{2I-1}\frac{(-1)^i}{i!}m_{k,\ell+i}p_{k,n}^{\ell+i}
\le \mathbb P(T_{p_{k,n}}\varepsilon_k=\ell)
\le \frac1{\ell!}\sum_{i=0}^{2I}\frac{(-1)^i}{i!}m_{k,\ell+i}p_{k,n}^{\ell+i}.
\]
These are finite sums with finite expectations for k≥K. When \(\varepsilon_k<\ell\), all contributions are zero, so no negative exponent interpretation is needed. Sum from K to n, use (10) at each order, and restore the discarded prefix, whose pointwise probability contribution tends to zero. The liminf and limsup of \(\nu_n(\ell)\) lie between the odd and even partial sums of the source series (5.7). Its assumed convergence lets I→∞ and proves
\[
\nu_n(\ell)\longrightarrow\mu_\ell
=\frac1{\ell!}\sum_{i=0}^\infty\frac{(-1)^i}{i!}\lambda_{\ell+i}.
\tag{10a}
\]
In particular each μ_\ell is nonnegative. This is precisely the source Eq.(5.6) with explicit finite-prefix treatment.

For completeness, (10) at j=1 also controls the total nonzero mass: beyond a suitable finite K,
\(\sum_{k=K}^n\mathbb P(T_{p_{k,n}}\varepsilon_k>0)\le\sum_{k=K}^n m_{k,1}p_{k,n}\to\lambda_1\).
The prefix is o(1), so total mass bounded. The same first-moment bound gives \(\sum_{\ell>L}\nu_n(\ell)\le o(1)+O(1/L)\); consequently (10a) defines a finite measure μ and the aggregate measures converge in total variation on positive integers by finite truncations. The triangular array is infinitesimal: for k beyond a sufficiently large fixed threshold, \(m_{k,1}/(1-\rho_k)\) is bounded and
\(\mathbb P(T_{p_{k,n}}\varepsilon_k>0)\le K'(1-\rho_k)p_{k,n}\le K'(1-\rho_k)\), uniformly small as that threshold increases. The finitely many earlier survival probabilities vanish individually. Thus \(\max_{1≤k≤n}\mathbb P(T_{p_{k,n}}\varepsilon_k>0)\to0\). The independent-cohort pgf product for X_n then satisfies, for each real z∈[0,1],
\[
\log P_n(z)=\sum_{k=1}^n\log\bigl(1+E[z^{T_{p_{k,n}}\varepsilon_k}-1]\bigr)
=\sum_{\ell\ge1}\nu_n(\ell)(z^\ell-1)+o(1).
\]
Indeed each bracket differs from one by at most its nonzero probability, eventually less than 1/2 uniformly; the sum of squared errors is bounded by maximum times total nonzero probability, tending zero. Total variation convergence of aggregate measures gives the limit exponent \(\sum_{\ell\ge1}\mu_\ell(z^\ell-1)\), proving X_n⇒CP(μ) by pgf convergence to a proper law. This verifies the target identification even in the presence of exceptional early infinite moments. In particular, whenever the source hypotheses hold the resulting law is the one whose Lévy measure is \(\mu_\ell\) above.

The source Remark 3 states ≤ rather than equality of target factorial moments and λ_j. Here equality follows using the next normalized moment, again with the correct finite-prefix truncation. Fix j and choose K so both m_{k,j},m_{k,j+1} are finite for k≥K, and put
\(\nu_n^{(K)}(\ell)=\sum_{k=K}^n\mathbb P(T_{p_{k,n}}\varepsilon_k=\ell)\).
The omitted prefix vanishes in pointwise mass, hence \(\nu_n^{(K)}(\ell)\to\mu_\ell\). Binomial factorial moments and (10) give
\(\sum_{\ell\ge1}(\ell)_j\nu_n^{(K)}(\ell)\to\lambda_j\) and the corresponding sum at j+1 tends to \(\lambda_{j+1}\). For L≥j and \(\ell>L\),
\((\ell)_j=(\ell)_{j+1}/(\ell-j)\le(\ell)_{j+1}/(L+1-j)\).
The order j+1 aggregate sums are bounded for large n, so the order-j tails of these truncated measures vanish uniformly as L→∞. Finite truncations pass to μ by pointwise convergence, and Fatou gives the same tail bound for μ. Let L→∞ to conclude
\[
M_j=\lambda_j<∞ \quad\text{for every }j≥1.
\tag{11}
\]
This treats finitely many early infinite moments at each order without assuming there is one prefix simultaneously valid for all orders.

For each j, (3) requires convergence of \(\sum_{i≥0}(-1)^i M_{j+i}/i!\). Convergence alone forces its individual terms to tend to zero. Apply this at j+2, shifting i by two: \(M_{j+i}/(i-2)!\to0\) for i→∞. Hence \(M_{j+i}/i!=o(i^{-2})\). Thus every series in (3) is in fact absolutely convergent because we have the assumptions at all j, not just at one order.

Using Tonelli and the finite binomial sum, for each j≥1
\[
\sum_{i≥0}\frac{M_{j+i}}{i!}
=\sum_{k≥1}\mu_k(k)_j\sum_{i=0}^{k-j}\frac{(k-j)_i}{i!}
=\sum_{k≥j}\mu_k (k)_j 2^{k-j}<∞.
\tag{12}
\]
This is equivalent to (4): for integer r≥1, ordinary powers k^r are finite nonnegative linear combinations of falling factorials of orders 1…r, by Stirling numbers, and for r=0 the bound at j=1 already controls Σ 2^k μ_k since k≥1. Conversely (4) bounds every sum (12). The DSD condition is independently necessary by Theorem A. Thus (1)+(4) are necessary for source Theorem 5's full regime.

### Sufficiency, verifying the actual immigration construction meets (3)

Suppose μ satisfies (1)+(4). Use Theorem A's exact residual immigration law Q_s at each s=ρ_n. Every factorial moment \(M_j<∞\), and the canonical birth rates c_k of (7) also have all factorial moments, explicitly
\[
C_j:=\sum_{k≥1}(k)_j c_k=j M_j .
\tag{13}
\]
To check, write v_k=k μ_k, c_k=v_k-v_{k+1}. Partial summation gives
\[
\sum_{k=1}^K(k)_j c_k
=\sum_{k=1}^K[(k)_j-(k-1)_j]v_k-(K)_jv_{K+1}.
\]
Here \((k)_j-(k-1)_j=j(k-1)_{j-1}\), valid also below j using zero factorial convention, so the sum is \(j\sum_{k=1}^K(k)_j\mu_k\). The discarded boundary term tends to zero by \(M_{j+1}<∞\): \((K)_j (K+1)\mu_{K+1}=(K+1)_{j+1}\mu_{K+1}\to0\). This proves (13).

For the residual Q_s in (9), its compound Poisson jump measure β_s is the integral over v∈[0,−log s] of thinned c at e^-v. Its jth factorial moment, equivalently the factorial cumulant of its compound Poisson random variable, is
\[
\kappa_j(s)
=\int_0^{-\log s} C_j e^{-jv}\,dv
=M_j(1-s^j),\quad j≥1.
\tag{14}
\]
This uses Tonelli and binomial factorial moments; all quantities finite. One can also derive (14) directly by differentiating H(z)-H(1-s+s z) at z=1 from the left. All derivatives and moments are legitimate because (4) yields dominated exponential/polynomial moment control. For s→1, every fixed κ_j(s)=O_j(1−s). For a fixed j, the ordinary factorial moment of the compound Poisson residual is the complete Bell polynomial of its first j factorial cumulants. This follows by differentiating its pgf \(\exp(\log Q_s(z))\) j times at z=1; there is precisely the one-block term κ_j and every other term is a product of at least two cumulants. Hence
\[
m_{s,j}:=E[(\varepsilon_s)_j]=\kappa_j(s)+O_j((1-s)^2).
\tag{15}
\]
For j=1 the error is exactly zero. As s→1,
\[
\frac{m_{s,j}}{j(1-s)}\longrightarrow M_j
\]
since \((1-s^j)/(j(1-s))\to1\). Formula (14) also holds at s=0 by continuity and Q_0=P, so early zero thinning steps pose no moment issue. Thus construction under any prescribed schedule (C) satisfies the source normalized factorial conditions with λ_j=M_j.

Finally absolute convergence of source inversion follows from (12), and the same sum with alternating signs gives
\[
\frac1{j!}\sum_{i≥0}\frac{(-1)^i}{i!}M_{j+i}
=\sum_{k≥j}\mu_k\binom{k}{j}(1-1)^{k-j}=\mu_j
\]
with 0^0=1. This is exactly source Eq.(5.7), including normalization. Thus every law (1)+(4) arises while satisfying all source Theorem 5 hypotheses. This proves Theorem B.

## 6. Counterexample even if cumulative deficit is summable; literal unrestricted reading

We prove the stronger adjacent-positive-masses statement in Theorem C. The proof works for any initial law on N_0. Let the proper limiting law π assign positive mass to at least one positive integer j.

If the cumulative deficit diverges, the necessity argument in §2 gives the DSD property also for every arbitrary initial probability law (the same cut factorization applies). As in §3, π(0)>0. Fix s∈(0,1). The thinned law of π assigns positive mass to both 0 and 1, because a binomial thinning of j≥1 has those two positive probabilities. Its DSD remainder Q_s must assign positive mass to 0 because the target's mass at 0 is positive. Hence π(1)>0. In this case 0 and 1 are two consecutive support points.

If the cumulative deficit is finite, let \(D_n=\sum_{\ell=1}^n(1-\rho_\ell)\to D<\infty\) and choose a sufficiently late K so \(D-D_K<1/2\). For every k≥K and n≥k, the product \(a_{k,n}=\prod_{\ell=k+1}^n\rho_\ell\) satisfies
\[
  1-\sum_{\ell=k+1}^n(1-\rho_\ell)\le a_{k,n}\le1.
\]
This elementary inequality follows by induction from \(1-xy=(1-x)+x(1-y)\le(1-x)+(1-y)\) for 0≤x,y≤1. Thus \(a_{k,n}>1/2\), and it decreases as n increases. It has a limit \(a_k\in(0,1)\), since \(a_{k,n}\le \rho_{k+1}<1\) for n>k. Because π(j)>0 and marginal point probabilities converge, there exists a fixed k≥K such that \(P(X_k=j)>0\).

Now use the cut factorization (5) at this fixed k. The later-immigration remainder \(Z_{k,n}\) is tight: it is nonnegative and its law is stochastically bounded by that of X_n, which converges to a proper law. Extract a subsequence on which \(Z_{k,n}\Rightarrow R\) for a proper probability law R. The first term \(T_{a_{k,n}}X_k\) converges to \(Y=T_{a_k}X_k\) by continuity of each binomial kernel and truncation of the fixed input law \(X_k\). Factorization of the pgfs passes to the limit, so π is the convolution of the laws of Y and R. Since \(0<a_k<1\) and \(P(X_k=j)>0\), both \(P(Y=0)>0\) and \(P(Y=1)>0\). Some h≥0 has \(P(R=h)>0\). Independence in the convolution therefore gives
\[
 \pi(h)\ge P(Y=0)P(R=h)>0,\qquad
 \pi(h+1)\ge P(Y=1)P(R=h)>0.
\]
This proves Theorem C, including finite deficits and any initial law. In particular, no law supported on a proper arithmetic progression of spacing at least two can be a nonzero proper limit under an all-strict near-critical schedule. No classification of all attainable finite-deficit limit laws is asserted.

If the source open problem is read literally with no restriction on the thinning schedule, it is a trivial yes: choose ρ_n=0 for every n and ε_n iid with any desired law. If only ρ_n→1 is required but strict inequality/deficit assumptions are dropped, one can choose ρ_n=1 for n≥2, ε_1 equal to desired law and ε_n=0 thereafter; then X_n has that law for all n≥1. Those cases obviously do not address the nontrivial source Theorem 5 setting. We explicitly distinguish them rather than attribute a false statement about unrestricted INAR to the authors.

## 7. Prior-art and source scope

- Primary journal text directly verified: Györfi–Ispány–Pap–Varga 2007 printed pp.789–790 Eq.(1.1) and definition ρ_n→1; p.806 Theorem 5(i) and (ii), Eq.(5.7); pp.807–808 Remark 3 and Example2; p.809 unnumbered Open Problem. arXiv:math/0703754. The conjecture wording itself does not repeat schedule restrictions; we interpret it in its explicit local context and separately settle the literal unrestricted and weaker strict cases.
- Steutel–van Harn 1979 DOI10.1214/aop/1176994950 classical DSD definition and characterization; our §3 proof is supplied for completeness and not a priority claim. Their thinning operator is already cited in the 2007 source. Al-Osh and Alzaid, “First-order integer-valued autoregressive (INAR(1)) process,” J. Time Series Analysis 8(1987),261–275, DOI10.1111/j.1467-9892.1987.tb00438.x, supplies prior stationary INAR framework; stationary thinning factorization and exact telescoping are standard pgf mechanisms.
- P. Kevei and K. Kubatovics, “Functional limit theorem for branching processes in nearly degenerate varying environment,” arXiv:2412.03325 (December 2024; Journal of Applied Probability 2026), directly checked Theorem 5 and the following stationarity calculation, PDF pp.7–8, https://arxiv.org/pdf/2412.03325. Their theorem gives a stationary continuous-time branching process with immigration as a functional limit under the specified offspring and immigration moment conditions (C1)–(C3) and (C4) or (C4′). In the Bernoulli-offspring ν=0 case their reproduction limit is a pure-death process with rate 1, and their transition pgf is exactly a stationary distribution pgf divided by its thinned pgf times the thinned starting-state pgf. This is a substantial prior restricted-regularity DSD mechanism and stronger functional convergence there, expressly credited. Theorem A here instead classifies every attainable proper marginal limit without immigration moment hypotheses, establishes attainability for any fixed schedule (C), and Theorem B identifies the exact extra exponential-polynomial moment subclass under all original 2007 Theorem 5 assumptions. We do not claim the restricted functional limit or transition formula as new.
- Current conventional searches using exact source title, math/0703754, author names, the quoted compound-Poisson conjecture and near-critical INAR/self-decomposition combinations retrieved primary source, later near-critical branching expositions, and adjacent stationary DSD literature, but no directly matching all-limit/Thm5 classification located. Comprehensive specialist and independent priority gate requested. Exact repository source-title search found only unrelated indexed content; no duplicate INAR packet identified. No first-priority claim.
- Theorem A is a complete general classification under (C); Theorem B is the strict subclass imposed by the source's additional all-moment/series hypotheses and does not claim that every DSD law satisfies them. Theorem C gives a robust obstruction under weaker strict near-critical assumptions; it does not classify all possible limits under summable deficits. Formalization status is documented below; no external acceptance is claimed.

## 8. Lean 4 machine-checked statements and scope

The formal packet uses the actual probability mass structure `INAR.Mass` (nonnegative real coefficients with total sum one), `INAR.thinMass` (mixture of the exact binomial probability masses), `INAR.convMass` (exact convolution), and `INAR.runMassFrom` (the actual time-inhomogeneous marginal recursion). Time is indexed at 0 rather than 1. These define the same marginal laws as the independently thinned and immigrated process. The formalization works directly with laws, not a separately constructed infinite sample space. On the discrete count space, weak convergence to a probability law is equivalent to pointwise convergence of every atom; this equivalence is elementary, and the Lean results additionally prove the total-variation convergence of the constructed/identified limits via `INAR.coefficient_limit_massL1`.

**Theorem A, entire statement.** In `INARCanonical.lean`, `INAR.exact_attainable_canonical_iff` gives attainability under every prescribed divergent-deficit near-critical schedule if and only if the actual probability mass equals a compound Poisson mass with a descending canonical Lévy sequence. `INAR.DSD_iff_canonical_compound_mass` proves the classical Steutel–van Harn characterization, not a novelty claim. In `INARConverse.lean`, `INAR.proper_INAR_limit_DSD` proves necessity without immigration moment or infinitesimal assumptions, and `INAR.exact_attainable_DSD_iff` gives both directions at the law level. In `INARCompound.lean` and `INARLimit.lean`, `INAR.canonicalResidualMass_pgf`, `INAR.canonicalINAR_pgf`, and `INAR.canonicalINAR_totalVariation_limit` prove actual nonnegative residual compound Poisson masses, exact finite-time pgf and total-variation convergence. In `INARCanonical.lean`, `INAR.DSD_immigration_rare` proves vanishing innovation nonzero probability for the constructed DSD residual. The strict schedule (C) is covered by the slightly stronger allowed interval [0,1] in Theorem A's finite-law statements, retaining divergence. In `INARCounterexample.lean`, `INAR.doublePoisson_not_attainable` is the explicit doubled-Poisson exclusion.

**Theorem B, entire exact source subclass.** In `INARArrayLimit.lean`, `INAR.source_moment_limit_necessity_complete` establishes full necessity from the source moment and series hypotheses: the inverted Lévy rate is nonnegative and summable, descending canonical, every normalized factorial-moment limit equals the corresponding Lévy factorial moment, and the complete law sequence converges in total variation. `INAR.source_full_marginal_limit` gives the actual cohort-array limit, with finite initial cohorts handled even when early moments need not exist. In `INARSufficiency.lean`, `INAR.compoundMass_factorial_error` proves the actual compound Poisson factorial-moment error bound for positive order j, using raw weighted moments and exact Poisson mixtures; `INAR.canonicalResidualMass_normalized_factorial_limit` and `INAR.source_moment_sufficiency_complete` prove that the actual canonical residual immigration masses meet every source moment and alternating-series condition and realize the prescribed limit. Finally, `INAR.source_Theorem5_exact_attainability` is the all-schedule exact iff for the class of actual probability masses.

The exact formal predicate `INAR.AllWeightedExponentialMoments` is summability of μ_k times 2^k times k^r for each nonnegative integer r with the physical index k≥1; it is **not** summability at every exponential base. Source Theorem 5(ii) requires every positive-order normalized factorial-moment limit to be finite and nonnegative; eventual finiteness of each factorial moment separately is explicit in Lean. Nonnegative finite limits follow from nonnegative actual coefficients and strict thinning denominators. The convergent alternating series in the source has a constant nonzero factor 1/j!; the formal summability assumption without that factor is equivalent. The inversion retains this factor in `INAR.sourceInvertedRate`. No extra finiteness condition on all early innovations or uniform-in-order moment bound has been introduced.

**Theorem C, entire stronger obstruction.** In `INARStrictNearCritical.lean`, `INAR.finite_deficit_tailSurvival_interior` handles finite cumulative thinning deficit, `INAR.fixed_cut_limit_decomposition` gives the actual fixed-cut limiting convolution, and `INAR.strict_nearCritical_nonzero_limit_adjacent` proves adjacent positive masses in every nonzero proper limit for every strictly subunit near-critical schedule, with arbitrary initial probability mass. `INAR.strict_nearCritical_even_only_nonzero_impossible` applies the parity obstruction, and `INAR.doublePoisson_not_attainable_strict_nearCritical` is the unconditional strict near-critical doubled-Poisson counterexample without the divergent-deficit assumption.

Verification record: the thirteen proof modules and a separate imported checker are pinned to Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a) and the recorded nine dependency revisions. Direct compilation of all listed proof modules succeeded, with only standard axioms (propext, Classical.choice, Quot.sound) in the principal theorem reports. The first twelve modules and integrated checker have separately passed root and independent-worker object replay; the exact thirteenth module also passed independent imported-object replay and root incremental replay. The independent fresh prefix and integrated thirteenth check cumulatively reported 224 standard-only axiom reports. The wrapper builds fresh proof objects using pinned existing dependency objects and separately imports the resulting declarations; it does not by itself demonstrate a from-source bootstrap of Mathlib. Refer to the distributed checker and replay receipts for the latest independent verification status.

The source conjecture itself has ambiguous wording if detached from its near-critical assumptions. Literal unrestricted attainability is elementary and is explained in §6; the certified mathematical resolution targets the nontrivial near-critical setting explicitly. Nothing in this paper claims a stochastic-process functional limit theorem, convergence of temporal paths, a complete classification for summable deficits, settled priority, or independent external peer review.
