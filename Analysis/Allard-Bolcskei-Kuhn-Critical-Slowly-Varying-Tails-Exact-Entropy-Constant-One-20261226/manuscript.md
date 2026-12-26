# Exact entropy numbers in the critical and slowly varying tail regimes for diagonal operators

26 December 2026. Candidate for independent mathematical and priority review. No expert or formal verification claim.

## 1. Statements and literature scope

Let 1≤q<p≤∞, use 1/∞=0, and define r>0 by 1/r=1/q−1/p. Suppose the positive diagonal sequence μ_j is nonincreasing and satisfies Σ_{j≥1} μ_j^r<∞. The ellipsoid is
\[
\mathcal E_p=D_\mu(B_{\ell^p})=\{x=(\mu_j u_j):\|u\|_p\le1\}.
\]
For p=∞ the constraint is coordinatewise |x_j|≤μ_j. Let
\[
S_n=\sum_{j>n}\mu_j^r,\quad T_n=S_n^{1/r}\quad(n\ge0).
\]
For n≥1 define e_n as the infimum of radii ε for which 2^{n−1} closed ℓ^q balls with arbitrary ambient centers cover the ellipsoid. Our assumption is only that S_n is slowly varying: S_{⌊tn⌋}/S_n→1 for each fixed t>0. In particular this is true for every nonincreasing μ_j regularly varying with index −1/r for which the r-th powers are summable.

**Theorem.**
\[
\boxed{e_n(D_\mu:\ell^p\to\ell^q)\sim T_n.}
\]
Equivalently, if H_2(ε)=log₂ N(ε;\mathcal E_p,\|\cdot\|_q), then
\[
\boxed{\lim_{\varepsilon\downarrow0}\frac{\varepsilon}{T_{\lfloor H_2(\varepsilon)\rfloor}}=1.}
\]
The second quotient is the exact normalized metric-entropy relation through the tail function, not an assertion that H_2(ε) is asymptotic to a particular inverse of the slowly varying T. Even a small relative error in a slowly varying function can cause large relative inverse error.

This theorem includes p=∞, q finite, and all regularly varying critical compact cases. No p or q below 1; convexity of t↦|t|^q is essential to the lower-bound mechanism.

**Primary prior and comparison.** T. Allard and H. Bölcskei, *Metric entropy of ellipsoids in Banach spaces: Techniques and precise asymptotics*, JFA 2026 DOI10.1016/j.jfa.2026.111400, latest arXiv:2504.18321v2 (March 5 2026), https://arxiv.org/html/2504.18321v2, Theorem13(ii), lines361–367, assumes μ_j RV index −b with q=p/(pb+1), Σ μ_j^{1/b}<∞, and defines ψ(x)=(Σ_{j≥floor(x)+1} μ_j^{1/b})^b. They give an upper limiting bound ε/ψ(H_2(ε))≤1 and a different lower ratio bound involving Γ_{p,q} and φ(H). In their critical case b=1/r, ψ(x)=T_floor(x); our theorem supplies matching lower bound and exact limit 1, and in fact ε H_2^{-1/r}/φ(H_2)→∞ (see §6). The paragraph after Theorem13 identifies the critical divergent-sum corner as not covered; the classical diagonal boundedness criterion shows that noncompactness there is immediate (§6), not new. The strict regime b+1/p−1/q>0 is excluded from the present theorem's slowly varying tail assumption and has been treated separately.

The entropy-number *order* is prior. Thomas Kühn, *Entropy numbers of general diagonal operators*, Rev. Mat. Complut.18 (2005), 479–491, Theorem2.2, covers polynomial decay with margin strictly bigger than 1/r in p>q; it does not establish exact critical constants. Kühn, *Entropy numbers in sequence spaces with an application to weighted function spaces*, J. Approx. Theory153 (2008), 40–52, DOI10.1016/j.jat.2008.01.002, Theorem1 gives the more general p>q order under doubling tail (AMP) as directly quoted in Simon Fischer, *Some new bounds on the entropy numbers of diagonal operators*, J. Approx. Theory251 (2020), 105343, arXiv:1903.00541, §1 Theorem1.2(ii), proof p11 and Appendix Lemma A.3(ii), https://arxiv.org/pdf/1903.00541. Fischer explicitly writes ε_N(D_μ)≍τ_{floor(log₂N)+1} under AMP, τ_n=(Σ_{j≥n} μ_j^r)^{1/r}; and AMP iff τ_n≍τ_{2n}. Slow variation implies this condition. His convention ≍ denotes upper/lower multiplicative constants, not ratio1. Direct full text of Kühn 2008 was unavailable, so its precise wording and any sharper statements remain to be checked; we attribute the prior order using Fischer's explicit primary citation and theorem rather than claim no overlap based on the title. Classical Carl 1981 and Bingham–Goldie–Teugels *Regular Variation* (1987) also credited. The geometric covering by volume nets and Hoeffding concentration are standard. The contribution here is exact constant1 for the entire slowly varying tail family and its matching source ratio, not the classical order or boundedness criterion.

## 2. Tail identities, doubling and compactness

The norm of a diagonal restricted to any index set J is exactly M_J=(Σ_{j∈J} μ_j^r)^{1/r}. For finite p, Hölder with exponents p/q and r/q gives
\[
\sum_{j\in J}\mu_j^q |u_j|^q\le
(\sum_{j\in J}|u_j|^p)^{q/p}(\sum_{j\in J}\mu_j^r)^{q/r}.
\]
Equality for nonempty J with positive finite sum A follows by u_j=μ_j^{r/p} A^{-1/p} on J and zero elsewhere, since Σ|u_j|^p=1 and q+rq/p=r. For p=∞ the bound is immediate and equality takes u_j=1 on J; r=q. Infinite J follows by the same convergent sums. Hence tail norm T_n→0, proving the ellipsoid totally bounded in ℓ^q by dropping tails and covering finite-dimensional bounded projections. The ellipsoid is closed in ℓ^q by coordinate limits and Fatou (or the coordinatewise condition for p=∞), hence compact. All covering numbers finite.

Slow variation and monotonicity of S imply the key diffuse mass condition
\[
\frac{n\mu_{n+1}^r}{S_n}\le
\frac{n}{n-\lfloor n/2\rfloor}
\frac{S_{\lfloor n/2\rfloor}-S_n}{S_n}\longrightarrow0. \tag{1}
\]
Indeed all summands from floor(n/2)+1 to n dominate μ_{n+1}^r. The same argument with μ_n instead of μ_{n+1} gives nμ_n^r/S_n→0.

We need a uniform elementary Potter bound on T. Since T_n positive nonincreasing and T_{2n}/T_n→1, for any α>0 one has for all integers 1≤d≤n
\[
T_d/T_n\le C_\alpha(n/d)^\alpha. \tag{2}
\]
Choose J such that T_j/T_{2j}≤2^α for j≥J. For d≥J, repeatedly double d until reaching or exceeding n; monotonicity gives the bound (with factor 2^α). For d<J, compare to T_J and absorb the finitely many fixed ratios (and n<J) into C_α. Consequently T_n≥c_α n^{-α} for n≥1. In particular log(1/T_n)=O(log n). This proof uses only doubling and monotonicity, not any smooth or continuous interpolation.

## 3. Matching lower bound by diffuse random signs

Fix n, write S=S_n and T=T_n. Choose positive tail magnitudes
\[
a_j=\mu_j^{1+r/p}S^{-1/p},\qquad j>n;
\]
interpret r/p=1/p=0 for p=∞. Then
\[
a_j^q=\mu_j^r S^{-q/p},\qquad
\sum_{j>n}a_j^q=T^q.
\]
Let independent fair signs σ_j on the tail, and random X with X_j=a_jσ_j on j>n and zero otherwise. Every realization belongs to \mathcal E_p by the equality construction in §2, and lies in ℓ^q with deterministic q-norm T.

Given any ambient center y∈ℓ^q, delete its first n coordinates and clip each tail coordinate to [−a_j,a_j] to obtain y'. This cannot increase distance to any X, because for any t within an interval the real distance to the clipped value is no larger than the original distance. Write V_j=|a_j σ_j−y'_j|^q. The V_j are independent, lie in [0,2^q a_j^q], and
\[
\mathbb EV_j=\tfrac12(|a_j-y'_j|^q+|a_j+y'_j|^q)\ge a_j^q
\]
by convexity of the q-power on the real line. Thus V=Σ V_j is uniformly bounded by 2^qT^q and EV≥T^q.

For fixed 0<δ<1, scalar Hoeffding's inequality (or its moment-generating exponential proof) applied to the finite partial sums, and then bounded convergence for their exponentials, gives
\[
\mathbb P(V\le (1-\delta)T^q)
\le \exp\!\left[-\frac{2\delta^2 T^{2q}}{2^{2q}\sum_{j>n}a_j^{2q}}\right]
\le \exp\!\left[-2^{1-2q}\delta^2\,\frac{S_n}{\mu_{n+1}^r}\right]. \tag{3}
\]
For the infinite extension, finite Hoeffding exponential estimate is E exp[−t(V^{(M)}−EV^{(M)})]≤exp(t² 2^{2q}Σ_{j≤M}a_j^{2q}/8); V^{(M)} and expectations converge boundedly, so let M→∞ then optimize t>0 by Markov. The last inequality in (3) uses Σ a_j^{2q}=S^{-2q/p} Σ μ_j^{2r}≤S^{1−2q/p} μ_{n+1}^r and T^{2q}=S^{2−2q/p}.

The same upper bound holds for P(||X−y||_q≤(1−δ)^{1/q}T) since clipping decreases distance. It is uniform over all ambient centers. A union of at most 2^{n−1} such balls therefore captures probability at most
\[
\exp[(n-1)\ln2-2^{1-2q}\delta^2 S_n/\mu_{n+1}^r]\longrightarrow0
\]
by (1). For all sufficiently large n it cannot cover the ellipsoid, which contains X surely. Consequently
\[
\liminf_{n\to\infty}e_n/T_n\ge(1-\delta)^{1/q}
\]
for every fixed δ; let δ↓0. This handles p=∞ and q=1 without strict-convexity assumptions.

## 4. Matching upper bound by inexpensive head covering

Fix distortion budget parameter 0<τ<1. Choose 0<d_0<1/2 later (write d_0 as a real fraction, not dimension); for each large n let K=2^J be the largest power of 2 at most d_0 n. Thus d_0 n/2<K≤d_0 n and K→∞. Drop coordinates j>K: by §2 their q-error power is ≤T_K^q. Slow variation and monotonicity imply T_K/T_n→1 by squeezing between T_floor(d_0 n/2) and T_floor(d_0 n), with one-index changes harmless by the same fixed-scale squeeze.

It suffices to cover all head coordinates j≤K with q-error power at most τT_n^q using at most 2^{n−1} centers. Treat j=1 separately: its interval [−μ_1,μ_1] can be covered with q-error power ≤τT_n^q/2 using at most 1+2μ_1/((τ/2)^{1/q}T_n), rounded upward. The log count is O_τ(log n) by (2). Split the rest into J disjoint consecutive blocks
\[
I_\ell=\{K2^{-\ell-1}+1,\ldots,K2^{-\ell}\},\quad
d_\ell=K2^{-\ell-1},\quad 0\le\ell<J.
\]
Each block has exact integer dimension d_\ell≥1. Its ellipsoid projection lies in the ℓ^q ball of radius R_\ell=T_{d_\ell} by §2 (the entire tail norm is an upper bound). Give it radius error
\[
u_\ell=T_n(\tau 2^{-\ell-2})^{1/q}.
\]
A finite-dimensional norm ball of radius R in dimension d admits a cover by balls of radius u with cardinality ≤(1+2R/u)^d, rounded harmlessly if necessary. To see this choose a maximal u-separated set: disjoint u/2 interiors about centers fit within radius R+u/2; compare their volumes and use maximality for the u-net. All norms q≥1, so the triangle inequality used here is valid.

By (2) and n/K<2/d_0,
\[
R_\ell/T_n\le C_\alpha(n/d_\ell)^\alpha
\le C_\alpha (2^{\ell+2}/d_0)^\alpha,
\quad
R_\ell/u_\ell\le C_\alpha d_0^{-\alpha}\tau^{-1/q}2^{(\alpha+1/q)(\ell+2)}.
\]
Taking logarithms of the volume counts, the logarithm per block is at most
\[
d_\ell[C+\alpha\log(1/d_0)+(1/q)\log(1/\tau)+(\alpha+1/q)(\ell+2)\log2].
\]
Here C depends only on the fixed α and T, q; d_0,τ<1 and the exponential factors ≥1 absorb the leading 1 in the count. Integer counts already bounded by the real volume quantity; if separately rounded, a factor at most 2 per block adds O(log n). Since Σ d_\ell≤K and Σ (\ell+2)d_\ell≤3K by summing geometric series, total normalized logarithmic cardinality after including the first coordinate is at most
\[
d_0[C'+\alpha\log(1/d_0)+(1/q)\log(1/\tau)]+o(1).
\]
For fixed τ choose d_0>0 so small that this is eventually <ln2/2, possible because d_0 log(1/d_0)→0. Then the Cartesian product of head nets has at most 2^{n−1} centers for all sufficiently large n. Pad them by zero tail, making admissible ambient centers. The head q-error power is bounded by τT_n^q/2 + τT_n^q Σ_{\ell≥0} 2^{-\ell-2}=τT_n^q. Disjoint-coordinate q-th power errors add; the full radius is at most (τT_n^q+T_K^q)^{1/q}. Hence
\[
\limsup_{n\to\infty}e_n/T_n\le (1+\tau)^{1/q}.
\]
Let τ↓0, combine §3 and conclude e_n/T_n→1. The coding is worst-case for every point, not an average-source cover. The choice of d_0 is fixed while n→∞, so slow-variation ratio only at fixed positive constants is used.

## 5. Exact metric entropy normalization

Let H=H_2(ε). As ε↓0, H→∞ because the ellipsoid contains a nondegenerate interval in its first coordinate. Set k=floor(H). At least 2^{H} balls are required and exactly N finite centers exist by definition of least feasible integer. If k≤H<k+1, then N≤2^{k+1}, hence e_{k+2}≤ε. Also N≥2^k>2^{k-1}, hence e_k≥ε: if e_k<ε a cover with 2^{k−1} centers and radius below ε would exist by the infimum definition. No assumption of attaining the infimum required. Thus e_{k+2}≤ε≤e_k. Divide by T_k; both e_k/T_k and e_{k+2}/T_k→1, since e_n/T_n→1 and slow variation/monotonicity give T_{k+2}/T_k→1 (squeeze by T_{2k}≤T_{k+2}≤T_k). This proves the stated ratio, without illegitimate inverse-asymptotic step.

## 6. Critical regularly varying axes and exact source relation

Assume μ_j is RV index −1/r and nonincreasing as in Theorem13(ii) of Allard–Bölcskei. Put b_j=μ_j^r positive nonincreasing, RV index −1, and assume Σb_j<∞. By monotone uniform RV convergence on fixed positive compact intervals, for each fixed A>1
\[
\frac{\sum_{n<j\le An}b_j}{n b_n}\to\int_1^A t^{-1}dt=\log A.
\]
One elementary proof brackets at each finite subdivision by endpoint values, then lets mesh→0. Since the numerator ≤S_n, liminf S_n/(n b_n)≥log A for arbitrary A, hence S_n/(n b_n)→∞. For each fixed t>1, the same estimate gives S_n−S_floor(tn) asymptotic to (log t)n b_n=o(S_n), so ratio→1. For 0<t<1 the difference S_floor(tn)−S_n similarly is asymptotic to (−log t)n b_n=o(S_n). Therefore S_n slowly varying, and the theorem applies, including p=∞ using critical equality b=1/q.

The exact source normalization ψ(x)=T_floor(x) follows from b=1/r, giving ε/ψ(H_2(ε))→1, rather than just the prior upper limit. Moreover φ(x)=μ_floor(x)+1 and H_2(ε)/floor(H_2(ε))→1, so the source's other ratio satisfies
\[
\frac{\varepsilon H_2(\varepsilon)^{-1/r}}{\phi(H_2(\varepsilon))}
=\frac{\varepsilon}{T_{\lfloor H_2\rfloor}}
\left(\frac{S_{\lfloor H_2\rfloor}}{H_2\,\mu_{\lfloor H_2\rfloor+1}^r}\right)^{1/r}
\longrightarrow+\infty
\]
by (1). This holds in the wider slowly varying tail setting too.

For example μ_j=c j^{-1/r}(\log j)^{-a} for large j, ar>1, gives S_n∼c^r(\log n)^{1-ar}/(ar−1) by integral comparison, hence
\[
e_n\sim c(ar-1)^{-1/r}(\log n)^{1/r-a}.
\]
Here logs natural in the axes and this formula. Since entropy index n is base-2 log of number of balls, n may be replaced by log₂ N as above, but the assertion is not H_2 asymptotic to an exponential inverse with relative error.

Classical divergent critical corner: whenever Σ μ_j^r=∞, regardless of RV, the finite-support restriction of the ellipsoid to {1,...,M} has supremum ℓ^q norm (Σ_{j≤M} μ_j^r)^{1/r}→∞ by the equality vector in §2. Its finite-support points cannot be covered by finitely many ℓ^q balls of any finite radius, since finite unions are bounded. Thus the divergent critical case excluded in the paragraph after source Thm13 also has infinite finite-radius metric covering numbers (classical criterion, not claimed as a new theorem). For p=∞ the same finite-support extremizer and conclusion hold.

## 7. Scope and independent review

The theorem depends on real sign coordinates, positive nonincreasing diagonal, p>q≥1 and slow variation of the summed r-tail. No exact sharp constant for merely doubling tails, arbitrary sign/nonmonotone ordering without rearrangement, q<1 or complex ellipsoids asserted. In the complex case a real subset gives the same lower bound after appropriate center projection, but upper volume dimension changes; we do not need that extension here. The exact proof uses no formal verification and no peer-reviewed confirmation; the two source papers' order/upper results must be credited. Further priority checking of the 2008 original and recent literature is necessary before originality claims.
