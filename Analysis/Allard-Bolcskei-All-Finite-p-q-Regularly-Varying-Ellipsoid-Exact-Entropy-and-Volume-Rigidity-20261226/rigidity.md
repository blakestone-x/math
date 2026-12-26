# Optimized projected-volume constant and exact rigidity of its attainability for all finite-p,q regularly varying ellipsoids

26 December 2026. Exact candidate addendum to the all-finite-p,q entropy theorem, 28701 bytes SHA256 17a8ae437c62793016a6edc6d20be8e935f5688a165454bd43d3e23b17e1f941. No separate discovery count, no priority, peer review or formal verification claim. Parent's same-norm endpoints and scalar foundations are retained. This theorem identifies the volume lower constant exactly and proves a strict gap in every other finite-norm case, not merely p=q.

## 1. Statements

Use the parent notation: nonincreasing positive regularly varying semiaxes μ_j of index −m, input exponent 1≤p<∞, ambient exponent 1≤q<∞, m_*=m+1/p−1/q>0. With n_ε=max{j:μ_j j^{1/q−1/p}≥ε}, the exact limiting entropy is H_nat(ε)/n_ε→K (parent theorem). Put
$$G=\Gamma(1+1/p)/\Gamma(1+1/q),\qquad
W=G p^{1/p}q^{-1/q}.$$
Here Γ is Euler's gamma function. Then
$$K_{\rm vol}:=m_* W^{1/m_*}$$
is precisely the leading maximum obtainable from the standard consecutive-coordinate projection volume lower bound. In particular
$$\boxed{K\ge K_{\rm vol},\quad K=K_{\rm vol}\ \Longleftrightarrow\ (p,q)\in\{(1,1),(2,2)\}.}$$
This is a full equality/non-equality classification for this optimized volume constant, not a claim that K is given in elementary closed form in other cases.

The same parent scalar integral has the universal explicit pointwise lower bound
$$J_{p,q}(s)\ge [\log G-(1/p)\log s]_+,\quad s>0,$$
whose integral C_0=mG^{1/m} leads exactly to K_vol. Unless (p,q)=(1,1) or (2,2), the inequality is strict on some nonempty open s-interval where its right side is positive. It follows that the actual scalar integral is strictly larger. Explicit computable upper envelopes are supplied in §5.

## 2. Exact source comparison and optimized projected volume

Primary Allard–Bölcskei, JFA 2026 DOI10.1016/j.jfa.2026.111400, latest arXiv2504.18321v2 https://arxiv.org/html/2504.18321v2, Eq(2)–(3) (directly checked), gives
$$\left(\frac{\mathrm{vol}(B_p^d)}{\mathrm{vol}(B_q^d)}\right)^{1/d}
=\Gamma_{p,q}\,d^{1/q-1/p}(1+o(1)),\quad
\Gamma_{p,q}=W e^{1/p-1/q}.$$
This follows independently from Stirling and vol(B_p^d)=(2Γ(1+1/p))^d/Γ(1+d/p), obtained from the product exponential-integral formula. The source's Cor14(ii)–(iii) natural-log lower constant for polynomial axes μ_j∼c j^{-m} is m Γ_{p,q}^{1/m_*} times (c/ε)^{1/m_*}. Theorem13(iii),(iv) give the corresponding regular variation ratio. Their exact p=q=2 and distinct hyperrectangle case are prior; no claim for finite q≠p leading upper beyond what's explicitly in that paper.

For any d≥1 projection onto first d coordinates and volume subadditivity give the independent lower bound
$$H(\varepsilon)\ge \sum_{j=1}^d\log\mu_j-d\log\varepsilon+\log\frac{\mathrm{vol}(B_p^d)}{\mathrm{vol}(B_q^d)}.\tag{1}$$
Taking max against 0 is allowed. Regular variation gives
$$d^{-1}\sum_{j\le d}\log(\mu_j/\mu_d)\longrightarrow m.$$
One proof uses monotone uniform convergence on [δ,1] and the Riemann integral −m∫_0^1 log t dt=m. For j≥j_0, dyadic Potter bounds from the parent theorem give 0≤log(μ_j/μ_d)≤C+(m+ρ)\log(d/j); the contribution of j≤δd is at most O(δ(1+|\log δ|)), by the finite integral bound (or factorial/Stirling). Finitely many j<j_0 contribute O(log d)/d because log μ_d=O(log d) by the same dyadic bounds. This justifies the full normalized sum.

Let d=⌊u n_ε⌋ with fixed u>0. Since ε/(μ_n n^{1/q−1/p})→1 and μ_d/μ_n→u^{-m}, the lower bound (1) divided by n_ε converges to
$$f(u)=u[m+\log\Gamma_{p,q}-m_*\log u].$$
Its maximum over u>0 is attained at u_*=(\Gamma_{p,q} e^{m-m_*})^{1/m_*}=W^{1/m_*}, with value f(u_*)=m_*W^{1/m_*}. This proves the lower constant without any assumptions of spherical tiling or random-volume control.

For completeness this is indeed the largest possible *leading* normalized lower value from consecutive-coordinate projection volumes, not merely one stationary value. For d/n staying in compact positive range, uniform convergence of μ_d/μ_n and the preceding mean-log asymptotics gives f uniformly up to o(1). For d/n→0, bound by Potter both directions at j,d,n: μ_d/μ_n≤C(n/d)^{m+ρ} for d≥j_0, so the normalized log volume expression is ≤(d/n)[C+(m_*+ρ)\log(n/d)]→0. The uniform mean-log bound used here follows from the preceding dyadic estimate. For bounded d<j_0 the expression is O(log n)/n. For d/n→∞, choose ρ<m_* and Potter bound μ_d/μ_n≤C(n/d)^{m−ρ}; then the normalized expression is ≤(d/n)[C−(m_*−ρ)\log(d/n)] and is eventually negative. Thus no escaping d changes the maximum leading nonnegative value. These estimates use standard regular variation credited in the parent. Taking d chosen as above is legitimate even when the product v_j need not be monotone.

Relative to the source's lower constant, K_vol/(m Γ_{p,q}^{1/m_*}) equals (m_*/m)exp(m/m_*−1), which is ≥1 by exp(t−1)≥t for t>0, with strict inequality unless m=m_* (i.e. p=q). Therefore this simple exact optimization alone strictly improves the displayed lower constant for p≠q, and the following rigidity shows that even this optimized bound is not attained. No claim that source authors assert optimization is impossible.

## 3. Exact scalar Shannon Lagrangian equality criterion

Let G_p have density f_p(x)=(2 p^{1/p} Γ(1+1/p))^{-1}exp(-|x|^p/p), with E|G_p|^p=1 (integration by parts). Its entropy is h(G_p)=log(2Γ(1+1/p))+(1/p)(\log p+1). For M>0 take X=M^{1/p}G_p, with h(X)=h(G_p)+(1/p)\log M. Let Z_q have density
$$g_q(z)=Z_0^{-1}e^{-|z|^q},\qquad Z_0=2\Gamma(1+1/q).$$
This is q^{-1/q}G_q and has finite q-moment 1/q.

For any joint X,Y of finite I and finite q-error, with E=X−Y, the exact KL identity is
$$D_{\rm KL}(P_{Y,E}\|P_Y\otimes \mathrm{Law}(Z_q))
= I(X;Y)-h(X)+\log Z_0+{\mathbb E}|E|^q. \tag{2}$$
Indeed relative entropy I is to P_Y⊗P_X; after the change (y,x)↦(y,x−y), its reference density conditional on y is f_X(y+e), strictly positive. The other reference density is g_q(e), also positive. The expectation of log ratio is −h(X)+log Z_0+E|E|^q, finite because X has finite p-moment and error has finite q-moment. This proves the identity without assuming Y or E has a density. Infinite I or distortion cannot lower F1. Thus
$$F_1(P_M)\ge h(X)-\log Z_0.\tag{3}$$

Equality in (3) necessitates an exact additive decomposition X=_dY+Z_q, with Y independent of Z_q. Indeed along approximate minimizing feasible joints with I+E|E|^q→h(X)−log Z_0, the left side of (2)→0. The objective is bounded, so E has bounded q-moment along the sequence; Y=X−E is tight because X's marginal is fixed and errors tight (union bound on tails). Extract weakly convergent subsequence of Y marginals. Pinsker implies actual joint (Y,E) laws approach the independent products with these Y marginals and fixed Z_q in total variation. Products converge weakly to the independent limit, so actual joints share that weak limit. The continuous sum map preserves convergence, and all sums have fixed law X. This gives the asserted decomposition. If lower bound (3) is negative equality is already impossible because F1≥0; the argument covers all possible equality cases. Converse: if such exact independent factorization exists, use Y as reconstruction; error has finite q-moment and the log density ratio integrable by fixed X and error moments. The actual pair is the product reference in (2); the inverse density ratio identity gives finite I and F1 equality. This criterion uses standard entropy/KL and self-decomposition mechanisms, not a novelty claim for that information theory.

In J's supremum choose M=1/(ps). Substitute into (3):
\[
F_1(P_M)-sM\ge \log G+\frac{1}{p}(\log p+1)+\frac1p\log\frac1{ps}-\frac1p
=\log G-\frac1p\log s.
\]
Together with J≥0 this gives the asserted baseline. Integrating the positive-part function at s=t^{mp} yields
$$C_0=\int_0^\infty [\log G-m\log t]_+dt=mG^{1/m},$$
by the cutoff t=G^{1/m}, and integration of log via t log t−t. Parent formula simplifies to
$$K=(mp+1-p/q)(C/(mp))^{mp/(mp+1-p/q)}
 (p/q)^{(p/q)/(mp+1-p/q)}.$$
This is strictly increasing in C>0. Setting C=C_0 gives exactly m_* W^{1/m_*}=K_vol by exponent arithmetic (mp+1−p/q=p m_*). Thus equality vs strictness reduces to equality vs strictness in C≥C_0.

## 4. Only two finite endpoint pairs attain the baseline integral

For p=q=1 and p=q=2, prior exact worst-case scalar rates are S_p(D/M)=max(0,(1/p)log(M/D)) (Laplace and Gaussian). The scaled G_p attains this by independent-noise decomposition. Therefore as in the parent exactly J(s)=−(1/p)\log s for 0<s<1 and J(s)=0 for s≥1. With G=1, C=C_0=m and K=K_vol. These endpoints are known in the Euclidean case and prior asserted Laplace shell rate / our rigorous repair for p=1; no first-priority claim.

For any other finite pair we show some s in (0,G^p) with no additive independent decomposition at source moment M=1/(ps). In this region the baseline is strictly positive; strictness in (3) makes J strictly larger there. Since J finite convex and hence continuous on positive s, the strict inequality persists on an open subinterval. The baseline lower holds for all s, so the integral C>C_0 after the continuous interval change s=t^{mp}, proving K>K_vol. We distinguish the cases.

**Case p>q.** Independent additive noise Z_q has a heavier exponential-power tail than source X=M^{1/p}G_p, at every fixed M>0. If X=_d Y+Z_q, there is a fixed C with probability P(Y≥−C)>0. Then P(X>x)≥P(Y≥−C)P(Z_q>x+C). For all sufficiently large x, the latter tail ≥c exp(−(x+C+1)^q) by integrating its density over [x+C,x+C+1]. But P(X>x)≤C' exp(−c' x^p) for all large x, e.g. integrate the f_X density using e^{−x^p/(2pM)} times its remaining integrable tail. This contradicts p>q. No scale factors cure the tail exponent. Thus any chosen s in the positive baseline interval gives strictness.

**Case 1≤p<q≤2.** The noise density g_q has a uniform second symmetric difference bound
$$|g_q(x+h)+g_q(x-h)-2g_q(x)|\le C|h|^q$$
for |h|≤1 and every x. For 1<q<2, g_q'(x) is globally Hölder of exponent q−1: locally near 0 this follows from the Hölder bound for sign(x)|x|^{q−1}, multiplied by a bounded smooth factor e^{−|x|^q}; on |x|≥1/2 the derivative is bounded and Lipschitz on each halfline since g_q'' bounded there. A pair with |x−y|≤1/4 either lies jointly in a bounded interval around zero or in one of those half-lines; pairs farther apart use bounded derivative. The signed fractional power estimate follows from concavity of t^{q−1}: for same sign its difference is ≤|x−y|^{q−1}; for opposite signs the sum ≤2^{2−q}|x−y|^{q−1}. Integrating the difference of derivatives over increments gives the displayed second-difference bound. For q=2 use bounded second derivative directly. This bound is preserved under convolution with any probability law by integration. If X decomposed independently, its density would be g_q*P_Y (everywhere, since both this convolution and f_X are continuous and a.e. equal). However at x=0 the target density f_X has second symmetric difference
$$2 f_X(0)(\exp[-|h|^p/(pM)]-1)\sim -\frac{2 f_X(0)}{pM}|h|^p,$$
whose magnitude is not O(|h|^q) since p<q. Thus no decomposition at any scale, giving strictness as before.

**Case q>2.** The noise characteristic function φ_q(t)=∫e^{itx}g_q(x)dx is real even and has some nonzero real zero t_0. This standard generalized-Gaussian fact also appears in Dytso et al 2018 Theorem3; here is a direct proof. For q>2 the density is C² with g_q'' integrable, hence by integration by parts twice φ_q∈L^1; Fourier inversion holds. If φ_q were nonnegative everywhere, then
$$\frac{g_q(0)-g_q(h)}{h^2}
=\frac1{2\pi}\int_{\mathbb R}\frac{1-\cos(th)}{h^2}\phi_q(t)\,dt.$$
The left side tends zero as h→0 since q>2. Fatou on the nonnegative integrand implies ∫ t² φ_q(t)dt≤0, impossible because φ_q continuous and φ_q(0)=1. Thus it is negative somewhere, and continuity yields a positive zero t_0. For any source p≥1, the fixed unit-scale G_p characteristic function ψ_p(t) is real analytic on R: its exponential moments exist in a positive neighborhood of zero (entire for p>1, strip for p=1), giving holomorphic extension by dominated convergence on compact substrips. It is not identically zero (ψ_p(0)=1), so its real zeros are isolated and at most countable. Decomposition X=M^{1/p}G_p=_dY+Z_q forces ψ_p(M^{1/p}t_0)=0, since φ_q(t_0)=0. Only countably many positive M can satisfy this condition. Hence in the open positive-baseline s interval, pick any s outside the corresponding countable set under M=1/(ps). Decomposition is then impossible. This includes p=q>2; no assertion that it is impossible at every specific scaling ratio. The prior Dytso–Bustin–Poor–Shamai 2018 generalized factorization Theorem6 and Proposition12 also study such obstructions, credited; we do not claim original probability theory.

**Remaining diagonal 1<p=q<2.** The generalized Gaussian G_p is not self-decomposable by Dytso et al Theorem5 (not infinitely divisible; self-decomposable implies ID). Thus some r∈(0,1) has no factorization G_p=_d Y+rG_p' with independent summands. Set s=r^p∈(0,1)=positive-baseline interval. M=1/(ps) and noise Z_p=p^{-1/p}G_p', so decomposition of M^{1/p}G_p with Z_p would exactly imply the forbidden factorization after division by M^{1/p}. Hence strictness. This completes all finite p,q besides the two endpoints, with prior correct limited probability-theory attribution.

## 5. Explicit computable upper envelopes

For every h>0, use deterministic rounding toward zero on lattice hZ: q-distortion≤h^q and output integer K has E|K|^p≤M/h^p. Gibbs entropy penalty s h^p yields
$$J_{p,q}(s)\le h^q+\log Z_p(sh^p),\qquad Z_p(u)=\sum_{j\in\mathbb Z}e^{-u|j|^p}.$$
Taking infimum over h>0 improves this explicit upper. In particular h=1 gives 1+log Z_p(s), with Z_p(s)≤1+2Γ(1+1/p)s^{-1/p} by comparison to its monotone Gaussian/generalized exponential integral. This provides an explicit logarithmic small-s bound with leading 1/p.

For large s, we can combine with the independent case-specific upper envelopes:
- p=q: J≤0 for s≥1 by constant reconstruction.
- p>q: write b=q/p∈(0,1). Constant zero reconstruction gives J≤sup_M(M^b−sM)=(1−b)(b/s)^{b/(1−b)}.
- p<q: more sharply choose h=(s/2)^{1/(q-p)}. The rounding error obeys |X-Y|^q≤h^{q-p}|X|^p, while Gibbs penalty (s/2) h^p bounds output information by log Z_p((s/2) h^p)+(s/2)M. Thus J≤log Z_p((s/2)^{q/(q-p)}), decreasing rapidly to zero.
These pointwise envelopes are all explicit and, by taking their applicable minima and integrating t with s=t^{mp}, give finite computable upper bounds on C and on K by the preceding monotone formula. No numerical values, error certificates or exact J optimization outside p=q=1,2 is asserted here. The upper integrals are finite for the same compactness threshold in the p>q case and for all positive m in the p≤q cases.

## 6. Attribution and audit requirements

Source constants and exact log base were directly checked in Allard–Bölcskei latest Eq(2),(3), Cor14(ii),(iii); optimization improvement is an elementary consequence of their classical volume inequality, not an original geometric technology. The sharp nonattainment classification relies on the parent exact all finite p,q variational theorem and the above strict J criterion. Dytso et al, *Analytical properties of generalized Gaussian distributions*, J. Stat. Distrib. Appl. 5 (2018) 6, DOI10.1186/s40488-018-0088-5, Theorems3,5,6, prior exact characteristic-root and non-self-decomposability/factorization results; all distinct-shape obstructions needed here are independently supplied without relying on their parameter order or almost-all caveats. The new connection is to optimized geometric volume entropy, not first generalized Gaussian ID result. No q=∞, critical m_*=0 or all-scale noise impossibility claims. Independent reviewers should check Euler constants, regular variation optimized d escape bounds, entropy identity sign, F equality approximation tightness, Hölder difference and analytic-zero arguments, scalar integration and strict propagation to K, and strict source-lower comparison. No external edits.
