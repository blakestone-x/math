# From sharp Petty stability to Nguyen's full affine BV stability conjecture

Blake Stone — January 1, 2027

## Abstract

We prove an exact convex-body reduction for the quantitative affine \(L^1\) Sobolev inequality. For every nonzero real \(BV(\mathbb R^n)\) function there is a canonical origin-symmetric LYZ body, namely the construction of Lutwak–Yang–Zhang and its BV extension by Wang, for which the affine Sobolev deficit factors exactly into an anisotropic Sobolev deficit and a Petty projection deficit. The sharp quantitative anisotropic Sobolev theorem of Figalli, Maggi and Pratelli then transfers any uniform convex Petty stability modulus to the full functional problem, including signed functions and a localized variation remainder. In particular, using the sharp convex-body Petty estimate stated as Theorem 1.1 in Lin and Wu's December 27, 2026 preprint, we derive the full square-root estimate conjectured by Nguyen in 2016, with the exponent sharp. We identify the precise recent input rather than claiming an independent new proof of sharp convex Petty stability.

## 1. Statement and primary antecedents

Put \(n\ge2\), \(q=n/(n-1)\), and let \(\omega_j\) be the volume of the Euclidean unit ball in dimension \(j\). For a nonzero \(f\in BV(\mathbb R^n)\), write
\[
D_f(u)=|u\cdot Df|(\mathbb R^n),\qquad u\in S^{n-1}.
\]
The normalized affine energy has the form
\[
{\cal E}_1(f)=c_n\left(\int_{S^{n-1}}D_f(u)^{-n}\,du\right)^{-1/n}
\tag{1}
\]
with dimensional normalization chosen so that \({\cal E}_1(\mathbf1_B)=n\omega_n\); the choice of normalized or unnormalized spherical measure is absorbed in \(c_n\). This is the symmetric affine \(L^1\) energy in Nguyen's Theorem 1.2. At \(p=1\) the positive and negative directional variations are equal for an integrable BV function (the signed mass of each directional derivative is zero, by testing against cutoffs tending to one with uniformly vanishing gradients), so the potential distinction between asymmetric and symmetric definitions at other orders causes no change here. Let
\[
 \delta_a(f)=\frac{{\cal E}_1(f)}{n\omega_n^{1/n}\|f\|_q}-1,\qquad
 d_a(f)=\inf_{\substack{a\ne0,\ E\ {\rm ellipsoid}\\ |a||E|^{1/q}=\|f\|_q}}
            \frac{\|f-a\mathbf1_E\|_q^q}{\|f\|_q^q}.
\tag{2}
\]
The family includes ellipsoids with arbitrary center and all nondegenerate axes. The distance is the \(q\)-th power of the normalized \(L^q\) norm, not the norm itself.

For a convex body \(K\), write \(\Pi K\) for its projection body and \(\Pi^*K=(\Pi K)^*\) for the polar; the support function satisfies
\[
 h_{\Pi K}(u)=\frac12\int_{S^{n-1}}|u\cdot v|\,dS_K(v).
\]
Its Petty deficit and equal-volume ellipsoid asymmetry are
\[
 \Delta(K)=\frac{\omega_n|\Pi^*K|^{-1/n}}{\omega_{n-1}|K|^{1/q}}-1,
 \quad A(K)=\inf_{|E|=|K|}\frac{|K\triangle E|}{|K|},
\tag{3}
\]
where \(E\) ranges over ellipsoids. These are exactly the normalizations (1.3)–(1.4) in Lin–Wu [LW].

**Theorem 1 (exact reduction).** Each nonzero real \(f\in BV(\mathbb R^n)\) determines its unique origin-symmetric LYZ convex body \(K=K_f\), as in Wang's BV extension [W], with
\[
 S_K=\frac12\big((\sigma_f)_\#|Df|+(-\sigma_f)_\#|Df|\big),
 \qquad Df=\sigma_f|Df|.
\tag{4}
\]
It has \({\cal E}_1(f)={\cal E}_1(\mathbf1_K)\). Define the symmetric \(K\)-anisotropic variation
\[
 V_K(f)=\int h_K(\sigma_f)\,d|Df|,\qquad
 \delta_K(f)=\frac{V_K(f)}{n|K|^{1/n}\|f\|_q}-1.
\tag{5}
\]
Then both \(\delta_K(f)\) and \(\Delta(K)\) are nonnegative and
\[
 V_K(f)=n|K|,\qquad
 1+\delta_a(f)=(1+\delta_K(f))(1+\Delta(K)).
\tag{6}
\]
In particular the two nonnegative deficits cannot compensate for one another. For a dimensional constant \(C_n\),
\[
  d_a(f)\le 2^{q-1}\big(C_n\sqrt{\delta_K(f)}+A(K)\big).
\tag{7}
\]
There is also a variation-strengthened version (19) below. Conversely for every convex body \(K\), not necessarily centrally symmetric,
\[
 \Delta(K)=\delta_a(\mathbf1_K),\qquad
 c_q A(K)\le d_a(\mathbf1_K)\le A(K)
\tag{8}
\]
with a constant \(c_q>0\) depending only on \(q\).

**Corollary 2 (full square-root conjecture, using [LW, Theorem 1.1]).** If
\[
 A(K)\le C'_n\Delta(K)^{1/2}
\tag{9}
\]
for all convex bodies, or just for all origin-symmetric convex bodies, then
\[
                         d_a(f)\le C''_n\delta_a(f)^{1/2}
                \quad \text{for all nonzero real } f\in BV(\mathbb R^n).
\tag{10}
\]
More generally a bound of power \(\gamma\in(0,1/2]\) in the symmetric convex case implies the same power in (10); conversely (10) with any power implies the corresponding bound for every convex body. Thus the full functional sharp square-root estimate is equivalent to its symmetric convex-body restriction. The recent Lin–Wu preprint [LW, Theorem 1.1] states (9), and states its exponent optimal already among smooth origin-symmetric bodies of positive curvature. Taking that theorem as input, (10) follows for all signed \(BV\) functions and the exponent \(1/2\) is optimal.

Nguyen [N], Theorem 1.2, proved (10) with the much smaller exponent \(1/(1680n)\). Immediately after the theorem on the preprint's printed page 5–6 he conjectures that the exponent \(1/2\) is sharp. His proof in §5 (especially (5.8) and (5.12)) already uses the anisotropic functional theorem with a body obtained by his centroid-body construction; we explicitly credit this earlier reduction mechanism. Our exact associated surface-area body gives the factorization (6) and transfers the symmetric-difference Petty stability modulus directly, without a loss from Banach–Mazur distance or the centroid inequality. Lin–Wu [LW], §1.2 and Theorem 1.1, explicitly limit their conclusion for Nguyen's conjecture to characteristic functions of convex bodies. Theorem 1 supplies the difference between that geometric result and the full functional statement. The sharp geometric input is used as stated, not independently proved in this article.

## 2. The directional variation (LYZ) body

Since \(Df\) is a finite vector-valued measure, its polar vector \(\sigma_f\) is defined almost everywhere for \(|Df|\) and has Euclidean norm one. For every unit \(u\),
\[
|u\cdot Df|(\mathbb R^n)=\int|u\cdot\sigma_f(x)|\,d|Df|(x).
\tag{11}
\]
This is the variation of a scalar measure with density \(u\cdot\sigma_f\) relative to the positive measure \(|Df|\). It is positive for nonzero \(f\). Indeed if it vanished, \(u\cdot Df=0\) distributionally; convolving \(f\) with any compactly supported smooth mollifier gives an integrable smooth function constant along the lines in direction \(u\). Such a function is identically zero, because any nonzero value on a transverse open set would give infinite \(L^1\) mass. Mollification approximates \(f\) in \(L^1\), so the asserted vanishing of the derivative would force \(f=0\), a contradiction.

Let \(\mu\) be the even positive finite measure on the sphere on the right of (4). Its first moment is zero by evenness. For every \(u\), its integral against \(|u\cdot v|\) equals (11), so it is not concentrated on any great subsphere. The classical Minkowski existence and uniqueness theorem for surface-area measures yields a full-dimensional convex body with \(S_K=\mu\), unique up to translation. Since \(S_{-K}=S_K\), the body is centrally symmetric up to translation; placing its symmetry center at the origin makes it unique. Its volume is strictly positive and the origin lies in its interior. Its support function is even.

The distributional gradient of \(\mathbf1_K\) is minus the outer normal times the \((n-1)\)-dimensional boundary measure, and integration over its normal directions gives \(S_K\). Therefore
\[
D_{\mathbf1_K}(u)=\int |u\cdot v|\,dS_K(v)=D_f(u).
\tag{12}
\]
This is exact equality of every directional variation, not just affine energies. For the normalized energy (1), it implies \({\cal E}_1(f)={\cal E}_1(\mathbf1_K)\). All directions in (1) are positive by (11); their minimum is positive by continuity and compactness of the sphere (the function \(D_f\) is Lipschitz in \(u\), with constant \(|Df|(\mathbb R^n)\)). Thus the energy is finite and positive.

The projection-body formula (3), polar volume in radial coordinates and calibration at the unit ball give
\[
 {\cal E}_1(\mathbf1_K)
       =\frac{n\omega_n^{1+1/n}}{\omega_{n-1}}|\Pi^*K|^{-1/n},
 \quad
 \frac{{\cal E}_1(\mathbf1_K)}{n\omega_n^{1/n}|K|^{1/q}}
       =1+\Delta(K).
\tag{13}
\]
These are also precisely the equations preceding (1.8) in [LW]. The Petty projection inequality makes \(\Delta(K)\ge0\).

As \(h_K\) is even, its integral against \((\sigma_f)_\#|Df|\) equals the integral against its symmetrization, namely \(S_K\). The classical first mixed-volume identity \(\int h_K\,dS_K=n|K|\) gives
\[
 V_K(f)=\int h_K\,dS_K=n|K|.
\tag{14}
\]
No regularity beyond convexity of \(K\) is needed for this identity. By the anisotropic Sobolev inequality [FMP, (1.1)], valid for any bounded convex Wulff body containing the origin, \(V_K(f)\ge n|K|^{1/n}\|f\|_q\). Our sign convention agrees with theirs because \(K=-K\). Consequently
\[
 1+\delta_K(f)=\frac{|K|^{1/q}}{\|f\|_q}\ge1.
\tag{15}
\]
Combining (12), (13) and (15) yields the product identity (6) and completes its proof.

## 3. Transferring stability without loss

Normalize \(\|f\|_q=1\), which does not change the deficit or distance. Construct \(K=K_f\) after this normalization. For an arbitrary original normalization the body is correspondingly rescaled: (4) and surface area scaling show \(K_{cf}=|c|^{1/(n-1)}K_f\). This explains why the final assertion is invariant under multiplication of the function by a nonzero scalar.

Figalli–Maggi–Pratelli [FMP, Theorem 1.1 and Remark 1.2] prove, for an arbitrary fixed convex Wulff body and all signed normalized \(BV\) functions, a sharp anisotropic estimate with a constant depending only on dimension. In our symmetric case it supplies a real \(a\ne0\), \(r>0\), and \(x\in\mathbb R^n\) such that \(g=a\mathbf1_{x+rK}\), \(\|g\|_q=1\), with
\[
                        \|f-g\|_q^q\le C_n\sqrt{\delta_K(f)}.
\tag{16}
\]
In the nonsymmetric convention in [FMP] negative functions use a reflected Wulff body, which is immaterial here. Their theorem is stronger than (16) and is used again below.

Take any ellipsoid \(E_0\) with \(|E_0|=|K|\), and let \(w=a\mathbf1_{x+rE_0}\). It is a normalized comparison function for the same \(f\), since its amplitude and support volume agree with those of \(g\). Moreover
\[
  \|g-w\|_q^q=|a|^qr^n|K\triangle E_0|
               =\frac{|K\triangle E_0|}{|K|}.
\tag{17}
\]
The scalar inequality \(|s+t|^q\le 2^{q-1}(|s|^q+|t|^q)\) gives
\[
 \|f-w\|_q^q\le
 2^{q-1}\left(C_n\sqrt{\delta_K(f)}+\frac{|K\triangle E_0|}{|K|}\right).
\tag{18}
\]
Take the infimum over \(E_0\) to obtain (7), and renormalize the amplitude of \(w\) along with \(f\) to return to the scale-free distance (2). Nothing in the argument assumes the level sets of \(f\) convex, a sign restriction on \(f\), or boundary smoothness of \(K\).

Since (6) gives \(\delta_K(f)+\Delta(K)\le\delta_a(f)\), the assumed symmetric convex estimate (9) and (7) give (10) with a dimensional constant, using \(\sqrt x+\sqrt y\le\sqrt{2(x+y)}\). For a power \(\gamma\le1/2\), if \(\delta_a(f)\le1\), both nonnegative defects are at most \(\delta_a(f)\) and the square-root term is at most \(\delta_a(f)^\gamma\). For \(\delta_a(f)\ge1\), the trivial estimate \(d_a(f)\le2^q\) follows from any two normalized \(L^q\) functions and the triangle inequality. This proves the modulus assertion.

## 4. A localized anisotropic variation remainder

For normalized \(f\), use the actual distance in [FMP, (1.5)] with the symmetric body \(K=K_f\). For any normalized \(g\) define
\[
 \begin{split}
 d_{0,K}(f,g)=\inf_{U\ {\rm Borel}}\Bigg\{
 &\frac{V_K(f-g;\mathbb R^n\setminus U)}{n|K|^{1/n}}\\
 &+\int_U(|f|^q+|g|^q)\,dx\Bigg\},
 \end{split}
\]
where \(V_K(v;W)=\int_W h_K(\sigma_v)d|Dv|\); it is the restriction of the positive anisotropic variation measure. Theorem 1.1 of [FMP] asserts the sum of (16)'s left hand side and \(d_{0,K}(f,g)\) is at most \(C_n\sqrt{\delta_K(f)}\), for the same \(g\).

For \(w\) selected as in (17), put \(P=x+rK\), \(Q=x+rE_0\). The signed measure \(D(g-w)\) is supported on \(\partial P\cup\partial Q\), a Lebesgue-null Borel set \(N\). Given any Borel testing set \(U\) in the definition of \(d_{0,K}(f,g)\), replace it by \(U'=U\cup N\). On its complement \(D(f-w)=D(f-g)\) as vector measures. The restriction of the corresponding variation cannot increase upon deleting \(N\). The change in the mass penalty is at most
\[
 \int_{\mathbb R^n}\big||w|^q-|g|^q\big|\,dx
      =\|g-w\|_q^q=|K\triangle E_0|/|K|;
\]
adding \(N\) itself adds no Lebesgue mass. Taking infima gives
\(d_{0,K}(f,w)\le d_{0,K}(f,g)+|K\triangle E_0|/|K|\).
Combining with the same power triangle bound used in (18) gives the stronger estimate
\[
 \inf_{\substack{w=a\mathbf1_E\\ \|w\|_q=1}}
       \big(\|f-w\|_q^q+d_{0,K_f}(f,w)\big)
 \le 2^{q-1}\big(C_n\sqrt{\delta_{K_f}(f)}+A(K_f)\big).
\tag{19}
\]
Thus under (9) this stronger, localized variation-plus-function distance also has the sharp square-root upper bound. This is a variation measured by the body's own support function after unit \(L^q\) normalization; no assertion of full unweighted total-variation distance between a BV function and an optimizer is made. Such a full-gradient assertion generally fails, as [FMP, Remark 1.4] explains. The estimate (19) retains precisely the localized nature of their actual theorem.

## 5. Converse and optimality at the exact functional distance

For any convex body \(P\), (13) gives \(\delta_a(\mathbf1_P)=\Delta(P)\), without applying the construction of \(K_f\). Restricting competitors in (2) to \(a=1\) and \(|E|=|P|\) proves \(d_a(\mathbf1_P)\le A(P)\). We provide the reverse comparison because it is necessary to transfer sharpness against the full amplitude-variable family, not just the equal-volume subfamily. This also gives a direct affine version of the familiar functional/characteristic asymmetry comparison in Fusco–Maggi–Pratelli [FuMP], Lemma B.2.

For any normalized competitor \(w=a\mathbf1_E\) in (2), one has \(|a|^q|E|=|P|\). Write \(\varepsilon=\|\mathbf1_P-w\|_q^q/|P|\). Exact decomposition of the integral yields
\[
 \varepsilon=\frac{|P\setminus E|+|a|^q|E\setminus P|
                       +|1-a|^q|P\cap E|}{|P|}.
\tag{20}
\]
If \(\varepsilon\le \varepsilon_0=2^{-q-2}\), the first term gives \(|P\cap E|\ge(1-\varepsilon)|P|\ge |P|/2\). The third term then gives \(|1-a|^q\le2\varepsilon\), hence \(a\ge1/2\). Therefore
\[
 |P\triangle E|/|P|\le(1+2^q)\varepsilon.
\]
Rescale \(E\) concentrically to the unique equal-volume ellipsoid \(E'\) of volume \(|P|\). The two ellipsoids are nested, so
\[
 |E\triangle E'|=\big||E|-|P|\big|\le |P\triangle E|.
\]
The set triangle inequality gives \(A(P)\le2(1+2^q)\varepsilon\). If \(\varepsilon>\varepsilon_0\), \(A(P)\le2\le 2\varepsilon/\varepsilon_0\) suffices. Taking infima over all normalized amplitude-variable competitors proves the reverse inequality in (8), including negative competitors. This proves the exact equivalence of the symmetric convex estimate and the full functional estimate at every exponent up to \(1/2\). By the sharpness assertion of Lin–Wu [LW, Theorem 1.1 and §7], a larger power in (10) would via (8) give the same larger power for all convex bodies, contradicting their smooth symmetric counterexamples. The gradient-strengthened distance in (19) dominates the functional distance, hence its upper exponent is also sharp.

## 6. Affine logarithmic Sobolev stability

The same transfer yields Nguyen's logarithmic-Sobolev corollary with the improved exponent, and its natural entropy-order variants. Let \(0<s<q\) and suppose \(f\) is also in \(L^s\), with the entropy integral below well defined (finite or \(-\infty\)). Put \(p_s(x)=|f(x)|^s/\|f\|_s^s\). Jensen's logarithm inequality with this probability density gives
\[
 \int p_s\log p_s\le \frac{s q}{q-s}\log\frac{\|f\|_q}{\|f\|_s}.
\]
Indeed integrate \(\log p_s^{(q-s)/s}\) and bound by the logarithm of its mean under \(p_s\). The latter mean is \(\|f\|_q^q/\|f\|_s^q\). Thus the nonnegative deficit
\[
 \delta_{a,LS,s}(f)
  =\frac{{\cal E}_1(f)}{n\omega_n^{1/n}\|f\|_q}
    -\frac{\|f\|_s}{\|f\|_q}
       \exp\left(\frac{q-s}{s q}\int p_s\log p_s\right)
\tag{21}
\]
is at least \(\delta_a(f)\). The Jensen argument and this deficit normalization are the affine counterpart of [FMP, §3 and Theorem 3.1]; Nguyen [N, Corollary 5.4] already gave the case \(s=1\) with exponent \(1/(1680n)\). Applying (10) and (19) gives their square-root versions with the deficit (21). For \(\mathbf1_P\) equality holds in the Jensen step, so \(\delta_{a,LS,s}(\mathbf1_P)=\Delta(P)\), and the same sharpness argument applies. At \(s=q\) one may define the second term in (21) to be 1, giving exactly the affine Sobolev deficit; no limiting entropy interpretation is needed. This logarithmic corollary is credited as the established Jensen mechanism with the sharpened exponent furnished by the convex-body input.

## References and scope

[N] V. H. Nguyen, *New approach to the affine Pólya–Szegö principle and the stability version of the affine Sobolev inequality*, Advances in Mathematics 302 (2016), 1080–1110, DOI 10.1016/j.aim.2016.08.003, arXiv:1506.07335, https://arxiv.org/pdf/1506.07335 . Actual Theorem 1.2, equation (1.9) and the paragraph immediately following it state the full BV estimate and conjecture its optimal exponent \(1/2\); §5, equations (5.8), (5.12) use the sharp anisotropic stability and weaker centroid-body stability; Corollary 5.4 gives the logarithmic corollary.

[LW] Y. Lin and Y. Wu, *The sharp quantitative Petty projection inequality*, arXiv:2612.43526v1, December 27, 2026, https://arxiv.org/html/2612.43526v1 . Actual Theorem 1.1 equations (1.3), (1.4), (1.9) claims the uniform sharp convex-body inequality (9), with counterexamples to higher exponents among smooth symmetric bodies. Actual §1.2 and lines following Theorem 1.1 explicitly identify their conclusion for convex characteristic functions as a restricted version of Nguyen's functional conjecture. We use their theorem as a recent preprint input and do not re-derive or independently certify its geometric proof here.

[FMP] A. Figalli, F. Maggi and A. Pratelli, *Sharp stability theorems for the anisotropic Sobolev and log-Sobolev inequalities on functions of bounded variation*, Advances in Mathematics 242 (2013), 80–101, DOI 10.1016/j.aim.2013.04.007, author's manuscript https://people.math.ethz.ch/~afigalli/papers-pdf/Sharp-stability-theorems-for-the-anisotropic-Sobolev-and-log-Sobolev-inequalities-on-functions-of-bounded-variation.pdf . Actual Theorem 1.1, equations (1.5)–(1.9), printed pp.2–3, gives the signed normalized full anisotropic theorem, uniform dimensional constant and localized variation distance; §3 Theorem 3.1 gives the entropy-order corollary.

[FuMP] N. Fusco, F. Maggi and A. Pratelli, *The sharp quantitative Sobolev inequality for functions of bounded variation*, J. Funct. Anal. 244 (2007), 315–341, DOI 10.1016/j.jfa.2006.10.015, author's manuscript https://cvgmt.sns.it/media/doc/paper/1414/p1_final.pdf . Theorem 1.1 and Lemma B.2 explicitly distinguish the functional and set distances, with two-sided comparison; the direct amplitude proof (20) is included for the affine setting.

The classical Minkowski existence and uniqueness theorem and mixed-volume identity are standard convex geometry, e.g. Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, expanded second edition (2014), §§5.1 and 8.2. [W] T. Wang, *The affine Sobolev–Zhang inequality on BV(Rn)*, Advances in Mathematics (2012), https://www.sciencedirect.com/science/article/pii/S0001870812001624 . Section 3 extends the exact LYZ body construction of Lutwak–Yang–Zhang to BV using the functional even Minkowski problem; the publisher's exposition of the functional identity is precisely (4) when tested against even homogeneous functions. We explicitly use this established body, and the direct short proof in §2 recalls the needed identities. No new body construction or first nonquantitative affine Sobolev reduction is claimed. Our scope is the exact stability transfer with sharp exponent, localization, converse and entropy-order consequences. The full endpoint conclusion uses the sharp geometric theorem of Lin–Wu as its explicitly identified preprint input; the exact factorization and transfer, including the variation remainder, are the conclusions proved here.