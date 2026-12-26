# Dominant edges and the hidden unbiased phase in geometric-median closure: exact total-variation formula beyond Lindeberg

**Review status:** Independently internally mathematically audited; original frozen source SHA256 `2b7ede43e14b2a8fed4ba0f02bcef50d7b6e65c38304bbf6031be57c86f67a41`. No external peer review or settled priority.

December 26, 2026. Companion to Cantarella–Chapman–Reiter–Shonkwiler, *Open and closed random walks with fixed edgelengths in R^d*, arXiv:1806.00079, J. Phys. A 51 (2018), no.43, 434002, DOI 10.1088/1751-8121/aade0a, source Conj22 §6. Main exact internally audited bounded-length theorem SHA51c70f85..., all-Lindeberg companion 14927B (geometry author) establishes original median TV formula and corrected sampler without dominant lengths. Here we drop the no-dominant-edge assumption entirely in the positive effective-count regime. This produces an exact new phase: a single macroscopic edge together with asymptotically uniform diffuse lengths can yield unbiased original geometric-median closure even when the effective-count ratio is strictly below one.

Direct source https://arxiv.org/pdf/1806.00079 Defs3–4, Conj22, author-hosted published text https://jasoncantarella.com/downloads/open-closed-polymer-chains.pdf ; exact weighted direction metric as before. Conventional current source-author searches for geometric median polygon closure with dominant/heterogeneous single giant edges and total variation surfaced original paper and distinct CoBarS importance-weighted Möbius closure arXiv2310.19134 (SIAM J. Appl. Algebra Geom. 2024 DOI10.1137/23M1620740), already credited, no exact dominant-edge phase theorem found. Prior exact coarea ray chart credited to our earlier manuscript and adjacent literature, no new independent problem count or externally established priority.

## 1. Statement

Fix spatial dimension d≥2. For each n choose arbitrary positive lengths w_i, set
\[
V_n=\sum_iw_i^2,\quad S_n=\sum_iw_i,\quad
a_{ni}=w_i/\sqrt{V_n},\quad c_n=\frac{S_n^2}{nV_n}.
\]
Sort the a_{ni} decreasingly (relabeling coordinates); put \(a_{nj}=0\) for j>n. Assume
\[
\liminf_n c_n>0.
\tag{1}
\]
There is no bound on max a_{ni} and no length-comparability assumption. Let P_n be the source original geometric-median closure pushforward restricted to unique median away from sample points, with mass at most 1, and Q_n the normalized induced Riemannian volume on the actual weighted edge-vector closed manifold, as in the main theorem.

Along any subsequence such that \(c_n\to c>0\) and \(a_{nj}\to\alpha_j\) for each j≥1, let
\[
A_*=\sum_{j\ge1}\alpha_j^2,\qquad
\tau^2=1-A_*-c\ge0.
\]
Let \(U_j\) be independent uniform directions on \(S^{d-1}\), and let \(Z_\tau\) be an independent centered Gaussian with covariance \((\tau^2/d)I\) (zero if \(\tau=0\)). Define the independent-sum residual
\[
R=\sum_{j\ge1}\alpha_j U_j+Z_\tau,\qquad
L=E\exp\left(-\frac{d|R|^2}{2c}\right)>0 .
\tag{2}
\]
The series converges in L² and almost surely. Then \(P_n(M_n)\to1\) and
\[
d_{\rm TV}\big(P_n/P_n(M_n),Q_n\big)
\ \longrightarrow\
d_{\rm TV}\left(\mathcal L(R),\ \frac{e^{-d|r|^2/(2c)}}{L}\,\mathcal L(R)(dr)\right).
\tag{3}
\]
The right side is well-defined even if R has a singular law (no residual density assumed).

Consequently throughout (1) there is an exact scalar criterion:
\[
d_{\rm TV}\big(P_n/P_n(M_n),Q_n\big)\to0
\quad\Longleftrightarrow\quad
c_n+\max_i\frac{w_i^2}{V_n}\to1.
\tag{4}
\]
The ordinary Lindeberg regime has max squared fraction tending zero, thus reducing (4) to the previous iff c_n→1. But with dominant edges this criterion is strictly different. For example \(w_1=\lambda\sqrt n\), \(w_2=\cdots=w_n=1\), fixed \(\lambda>0\), has \(c_n\to1/(1+\lambda^2)<1\), one dominant square fraction \(\lambda^2/(1+\lambda^2)\), and asymptotically unbiased original closure. Two nonzero dominant edge fractions, even with asymptotically uniform diffuse remainder, give positive limiting TV. The underlying residual radial law exactly determines the bias.

No assertion for c_n→0 in the non-Lindeberg regime, no corrected sampler extension beyond the earlier Lindeberg assumption, no increasing d or finite-n exact equality.

## 2. Compact subsequences and diffuse mass

Every sequence satisfying (1) has a further subsequence as in the theorem by compactness and diagonal extraction, since \(0\le a_{nj}\le1/\sqrt j\). Fatou gives \(A_*\le1\). For every fixed K, Cauchy–Schwarz on the tail gives
\[
\left(\frac1{\sqrt n}\sum_{j>K}a_{nj}\right)^2
\le \sum_{j>K}a_{nj}^2.
\]
The omitted sum of K leading coefficients divided by √n tends zero, while the left full sum equals \(\sqrt{c_n}\). Sending n→∞ gives \(c\le1-\sum_{j\le K}\alpha_j^2\), and K→∞ gives \(\tau^2\ge0\). This specifically ensures positive diffuse square mass \(1-A_*\ge c\), despite possible individual dominant coefficients. The residual series converges by the independent mean-zero square-summable martingale (bounded L²). Its Gaussian component is interpreted as an independent vector, so no issue if \(\tau=0\).

For later exact block arguments, pick a fixed large K so the remaining coefficients each have squared size≤1/(K+1), and choose K large enough compared to the positive lower bound in (1). For all large n, their variance sum is at least c/2 (in fact by the above limit it is at least c-o(1)). Split this tail greedily into two subsets each having variance at least c/8, possible because each increment ≤1/(K+1)≪c. Assign the first K coefficients to either block. Each block then contains a positive-variance slice with uniformly small maximal coefficient; by taking K arbitrarily large fixed as needed, each tail-slice cardinality can be guaranteed larger than any fixed threshold required for dimension/coarea. For concentration we also need both blocks cardinalities→∞, which follows by optionally partitioning by a growing cutoff K_n with K_n=o(n) and \(\sum_{j>K_n}a_{nj}/\sqrt n\to\sqrt c\); indeed \(\sum_{j\le K_n}a_{nj}\le\sqrt{K_n}\). Then tail variance at least c-o(1), max tail weight≤1/\sqrt{K_n+1}\to0 and both greedily-sized tail slices have cardinality→∞. Assign the omitted leading indices arbitrarily. Each slice satisfies the earlier Lindeberg LLT at its own variance scale, hence has continuous density supremum O(1) in normalized total-variance coordinates. Convolution with the remaining independent coefficients never increases that bound. Thus both full blocks have continuous densities uniformly bounded at normalized scale, even though the full array is not Lindeberg.

## 3. Mixed characteristic function and exact conditional law, allowing singular residue

Let \(G_n^0=n^{-1/2}\sum U_i\), \(W_n=\sum a_{ni}U_i\) under independent directions. The joint characteristic function is
\[
\Phi_n(\theta,z)=\prod_i \phi(\theta/\sqrt n+a_{ni}z),
\]
where \(\phi\) is the uniform sphere characteristic function. For each fixed \(\theta,z\), its limit is
\[
\Phi(\theta,z)=
\exp\left[-\frac{|\theta+\sqrt c\,z|^2}{2d}\right]
\exp\left[-\frac{\tau^2|z|^2}{2d}\right]\prod_{j\ge1}\phi(\alpha_j z).
\tag{5}
\]
Proof: hold K leading terms separate; each converges to \(\phi(\alpha_j z)\). The tail has largest argument bounded by \(|\theta|/\sqrt n+|z|/\sqrt{K+1}\), so for K sufficiently large all lie in the small neighborhood where \(\log\phi(u)=-|u|^2/(2d)+O_d(|u|^4)\). Its sum of squares converges to \(|\theta|^2+2\sqrt c\,\theta\cdot z+(1-\sum_{j\le K}\alpha_j^2)|z|^2\): omitted K unweighted contribution tends zero and omitted cross sum divided by √n tends zero. Total fourth powers are bounded by maximum squared argument times the bounded total squared norm, uniformly small as K→∞. Thus the tail-log error tends zero in the iterated limit; infinite characteristic product converges by L² convergence of the residual series. This proves (5), even if a leading characteristic factor vanishes, since no leading-term log was taken. It is the joint law of \((G,\sqrt c\,G+R)\) with \(G\sim N(0,I/d)\) independent of R.

We need local Fourier inversion at a conditioning level, not just joint weak convergence. Use the earlier all-Lindeberg envelope
\[
|\phi(u)|\le(1+C_1|u|^2)^{-\gamma}
\]
for fixed d and some \(\gamma,C_1>0\), already proved. Fix K large with tail variance≥c/2 for large n and max tail coefficient≤m_0=(K+1)^{-1/2}. As before
\[
1+C_1|\theta/\sqrt n+a_i z|^2
\ge (1-y)(1+(C_1/2)a_i^2|z|^2),\qquad y=C_1|\theta|^2/n,
\]
for large n with y<1/2. Drop the leading K modulus factors ≤1. The product over the tail is at most \((1-y)^{-\gamma n}\) times
\[
(1+(C_1/2)m_0^2|z|^2)^{-\gamma(c/2)/m_0^2},
\]
by the earlier concavity-of-log chord inequality using \(\sum_{i>K}a_i^2\ge c/2\). This is integrable for K sufficiently large; prefactor uniformly bounded for fixed θ. It gives dominated L¹ convergence in z in (5). In particular the density p_{W_n} tends uniformly to p_W (Fourier inversion), where \(W=\sqrt c\,G+R\) has a continuous strictly positive density by Gaussian convolution. At zero,
\[
p_W(0)=\left(\frac d{2\pi c}\right)^{d/2}L.
\tag{6}
\]

Let B_n denote the exact zero weighted-sum probability bridge (unit-sphere coarea density divided by p_{[n]}(0)), as in earlier papers. For all large n its normalization is positive since \(V_n^{d/2}p_{[n]}(0)=p_{W_n}(0)\to p_W(0)>0\). The exact bridge coarea marginal and mixed Fourier formula at level zero follow by the same block Fubini proof as main: the variance-balanced arrangement in §2 gives two blocks with continuous sum density and sufficiently large cardinalities; exceptional critical block values lie in finitely many signed-sum spheres and hence are null against the opposite block's density. Block-collinear parts of the global regular fiber have lower dimension; all-collinear singular part also lower dimension. For the mixed exponential test \(e^{i\theta\cdot G_n^0}\), block pushforwards likewise have continuous densities, using the same integrable product estimate on each diffuse slice with fixed positive variance and uniformly vanishing maximal coefficient. Coarea at regular levels then exact Fubini at level zero, exactly as in main. Consequently for \(G_n=n^{-1/2}\sum v_i\) on the closed bridge,
\[
E_{B_n} e^{i\theta\cdot G_n}
=\frac{\int_{\mathbb R^d}\Phi_n(\theta,z)\,dz}{\int_{\mathbb R^d}\Phi_n(0,z)\,dz}.
\tag{7}
\]

Dominated convergence in §3 proves convergence of (7). To identify its limit without assuming R has a density, condition on R=r in the Gaussian factor of (5); Gaussian inversion in z, or a direct completion of square, yields
\[
(2\pi)^{-d}\int e^{-(|\theta+\sqrt c z|^2)/(2d)}
 e^{iz\cdot r}\,dz
=\left(\frac d{2\pi c}\right)^{d/2}
 e^{-d|r|^2/(2c)}e^{-i\theta\cdot r/\sqrt c}.
\]
The modulus of the integrand is Gaussian in z independently of r, so Fubini with the probability law of R is valid. Divide by (6). Thus
\[
G_n\Rightarrow G_*=-R_*/\sqrt c,\qquad
\mathcal L(R_*)(dr)=L^{-1}e^{-d|r|^2/(2c)}\mathcal L(R)(dr).
\tag{8}
\]
This also covers a residual supported on one sphere: the limit of G_n may then be a singular spherical law even though the conditioning variable W has an everywhere positive density.

## 4. Actual Riemannian volume and weighted covariance with giant lengths

With the exact bridge block form, the law of either block constructed in §2 is bounded in density relative to its original independent product by an absolute-in-n constant: opposite block density at normalized scale uniformly bounded and p_{W_n}(0) uniformly bounded below. Thus the main bridge empirical concentration continues to hold for all arrays under (1). Explicitly the unweighted covariance sum divided by n has sum of squared coefficients 1/n, and the w-weighted covariance sum divided by S_n has sum of squared coefficients \(V_n/S_n^2=1/(nc_n)\to0\). Independent entrywise Chebyshev on each block, then transfer using bounded density ratio, gives
\[
\frac1n\sum_i v_iv_i^\top\to I/d,\qquad
\frac1{S_n}\sum_i w_iv_iv_i^\top\to I/d
\tag{9}
\]
in B_n probability. No squared-weight covariance concentration is asserted: indeed it can fail with a giant edge. The coarea Jacobian for actual weighted edge coordinates is the same \(J_w=\sqrt{\det\sum(I-v_iv_i^\top)}\) as in main. Since \(0\le J_w/n^{d/2}\le1\), (9) implies it converges in L¹ to \(((d-1)/d)^{d/2}>0\), hence Q_n and B_n have TV tending zero. In particular (8) also holds under Q_n.

## 5. Original inverse chart and limiting TV mass saturation

The exact original common-shift geometric-median ray chart is independent of weight comparability; it holds for each finite n and arbitrary positive weights. Recall from main:
\[
f_n(v)=\frac{dP_n}{dB_n}(v)
=p_{[n]}(0)\int_{|x|<1}\det H(x,v)\prod_iJ_i(x,v_i)\,dx,\quad
E_{B_n}f_n=P_n(M_n)\le1 ,
\]
with
\[
r_i=\sqrt{1-|x|^2+(x\cdot v_i)^2}-x\cdot v_i,\quad
H=\sum_i (w_i/r_i)(I-v_iv_i^\top),\quad
J_i=r_i^{d-1}/\sqrt{1-|x|^2+(x\cdot v_i)^2}.
\]
Reason without hidden bounded-weights assumption: fixed-x inverse chart normalizes the ray to a unit u_i; weighted constraint gives differentiable zero gradient and unique minimizer by noncollinearity, H positive; forward regular median not at sample point lies in open unit ball; local determinant identity from (x,v)→(x,u) and (x,u)→(F(v),u) via coarea unchanged. Collinear directions are null. All weights finite positive for given n.

Restrict x=t/√n, |t|≤M fixed, denote restricted density f_n^M. Exact same Taylor expansion as main gives uniformly compact t
\[
\sum_i\log J_i=-(d-1)t\cdot G_n-\frac{(d-1)^2}{2d}|t|^2+o_{\mathbb P}(1),
\qquad
H/S_n\to \frac{d-1}{d}I
\]
in bridge probability by (9), since all r_i=1+O_M(n^{-1/2}) deterministically and weights merely positive. In particular no dominant squared-weight matrix needed for original common-shift. With \(S_n^d n^{-d/2}V_n^{-d/2}=c_n^{d/2}\), (6), (8) and uniform local expansion give joint convergence
\[
(G_n,f_n^M)\Rightarrow(G_*,D_M(G_*)),
\quad
D_M(g)=p_W(0)c^{d/2}\left(\frac{d-1}{d}\right)^d
\int_{|t|\le M}e^{-(d-1)t\cdot g-(d-1)^2|t|^2/(2d)}dt .
\]
Gaussian integration over all t yields monotone \(D_M\uparrow D\), where
\[
D(g)=p_W(0)(2\pi c/d)^{d/2}e^{d|g|^2/2}
=L e^{d|g|^2/2}.
\]
By (8), \(E D(G_*)=1\) exactly, even when G_* is singular: D(-r/√c) cancels Radon–Nikodym factor of the tilted R law. Thus the earlier nonnegative local mass saturation argument applies: \(f_n\ge f_n^M\), \(Ef_n\le1\), \(\liminf E f_n^M\ge ED_M\), and \(ED_M\uparrow1\). It follows acceptance mass→1; contributions beyond any large fixed M vanish in limsup expected mass as M→∞. Using bounded min(1,y) and \(E(f_n-f_n^M)\) then gives \(E\min(1,f_n)\to E\min(1,D(G_*))\). Normalizing mass changes min expectation by o(1); Q_n vs B_n also negligible. Because \(D(-r/\sqrt c)=L e^{d|r|^2/(2c)}\) is exactly the reciprocal density of R_* relative to R, the TV overlap formula is exactly (3). This establishes the whole law, not merely an observable lower bound.

## 6. Unbiased phase, classification, and examples

In (3) TV=0 iff the exponential tilt is constant almost surely, iff |R|² constant. If \(\tau>0\), independent nondegenerate Gaussian convolution has positive density everywhere in \(\mathbb R^d\), so radius cannot be constant. If \(\tau=0\), let partial residuals \(R_K=\sum_{j\le K}\alpha_j U_j\). For independent centered isotropic U, \(E(U_i\cdot U_j)=0\), \(E(U_i\cdot U_j)^2=1/d\) for i≠j; distinct unordered pair products have expectation zero even if one index overlaps (condition on its independent partner). Then
\[
|R_K|^2=\sum_{j\le K}\alpha_j^2+2\sum_{i<j\le K}\alpha_i\alpha_j U_i\cdot U_j,\qquad
\operatorname{Var}|R_K|^2=\frac4d\sum_{i<j\le K}\alpha_i^2\alpha_j^2.
\]
The centered pair series converges in L² by orthogonality and square summability, and \(|R_K|^2\to|R|^2\) in probability by L² convergence of vectors. Hence the limit is the same centered L² series and the variance formula holds for R. It is zero exactly when at most one \(\alpha_j\) is nonzero. Together with \(\tau=0\), the criterion is exactly \(c+\alpha_1^2=1\) (including the all-zero profile c=1): necessity immediate; sufficiency follows since \(c+\sum_j\alpha_j^2\le1\), forcing other \(\alpha_j=0\) and \(\tau=0\). Therefore, on any convergent subsequence, TV limit zero iff \(c+\alpha_1^2=1\).

Since every sequence under (1) has a convergent subsequence of c and all sorted coefficients, compactness proves global (4): if scalar criterion tends to1, all subsequence limits yield TV0; if TV→0 but scalar criterion fails, there is a violating subsequence and further convergent profile with c+\alpha_1²≠1, contradicting strictly positive TV. The same compactness makes acceptance mass→1 for every sequence under (1).

For single giant \(w_1=\lambda\sqrt n\), others1, \(c=1/(1+\lambda^2)\), \(\alpha_1=\lambda/\sqrt{1+\lambda^2}\), others zero, \(\tau=0\). The limiting unweighted normalized sum on closed bridge is a uniform sphere of radius \(\lambda\) (since \(R_*=R\) and \(|R|/\sqrt c=\lambda\)); original closure TV→0. The old formula c^{d/2}exp((1−c)χ²_d/2) from the Lindeberg theorem does not apply. For two giants \(w_1=\lambda\sqrt n,w_2=\mu\sqrt n\), both positive, others1, c=1/(1+\lambda²+\mu²), \(\alpha_1,\alpha_2\) both nonzero, \tau=0 and \(|R|^2=\alpha_1^2+\alpha_2^2+2\alpha_1\alpha_2 U_1\cdot U_2\) nonconstant, strictly positive bias. This example confirms the genuinely different shape of the dominant-edge phase rather than merely extending a uniform bound.

## Scope

Exact full original geometric-median total-variation classification for all positive length arrays with positive asymptotic effective-count fraction bounded away from zero, no Lindeberg assumption. The earlier all-Lindeberg result including c→0 and corrected universal Lindeberg sampler remains valid and distinct. No claim for joint c→0 and dominant-edge arrays, no non-Lindeberg corrected sampler convergence, and no finite-n exact claim. No external validation or priority settled.