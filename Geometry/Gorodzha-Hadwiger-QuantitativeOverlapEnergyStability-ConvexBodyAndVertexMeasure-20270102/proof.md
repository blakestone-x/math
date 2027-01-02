# Power-law stability of the overlap-energy rigidity theorem in fractional illumination

## Abstract

Gorodzha's September 2026 solution of the fractional illumination conjecture used a minimum covariogram energy and proved that its trivial Cauchy–Schwarz lower bound is attained only by parallelotopes. We give a quantitative stability version of the underlying overlap-energy theorem, for every probability measure on a convex body, not just a minimizer. In each fixed dimension \(d\), if the convolution of a probability measure \(\mu\) on \(K\) with the uniform density of \(K\) is nearly uniform on \(2K\) in the normalized \(L^2\) energy deficit \(\delta\), then the body is within \(C_d\delta^{1/(3d)}\) in affine Banach–Mazur distance of a parallelotope and, in the same affine coordinates, the measure is within \(C_d\delta^{1/(3d)}\) in Wasserstein distance of the uniform measure on the parallelotope's vertices. Conversely, proximity to a parallelotope gives overlap-energy deficit at most a constant times this Banach–Mazur distance minus one. The new ingredients are robust exposed cap selection, an exact count of approximately antipodal cap clusters, an elementary linear quantitative version of maximal antipodal rigidity near the cube, and a moment-plus-cell argument for recovering the vertex measure. No assumption of symmetry, polytopality, smoothness or measure absolute continuity is made. The exponent is not claimed optimal.

## 1. Definition and statement

For \(K\subset\mathbb R^d\) a convex body, \(\mu\) a Borel probability measure supported on \(K\), and \(g_K(z)=|K\cap(K+z)|\) its covariogram, put
\[
 E_K(\mu)=\iint g_K(a-b)\,d\mu(a)\,d\mu(b).
\]
Here volume is \(d\)-dimensional Lebesgue measure. We use \(2K=K+K=\{2x:x\in K\}\) for the doubled body. Write \(m=2^d\), \(c=1/m\), \(f=\mu*\mathbf1_K\). Tonelli gives \(E_K(\mu)=\int f^2\), while \(f\) is supported in \(2K\), \(0\le f\le1\), and \(\int f=|K|\). Therefore
\[
 D_K(\mu):=\frac{E_K(\mu)}{|K|}-c
 = \frac{\int_{\mathbb R^d}|f-c\mathbf1_{2K}|^2}{|K|}\ge0. \tag{1}
\]
The normalized deficit is invariant under simultaneous invertible affine change of \(K\) and pushforward of \(\mu\): the convolution's argument transforms under twice the translation and the common linear map, so both numerator and denominator gain the same determinant factor.

Define
\[
 \beta(K)=\inf_P d_{\rm BM}(K,P)-1
\]
over all full-dimensional parallelotopes \(P\), with the standard affine Banach–Mazur containment distance: the least \(t\ge1\) admitting an invertible affine image of one body included in the other, which in turn lies in a dilation of the inner body by \(t\) about a point of that body. In stating the conclusions we will in fact construct common-origin nested dilations, avoiding any convention about centers.

**Theorem 1.** Fix an integer \(d\ge2\). There are positive constants \(C_d,\delta_d\), depending only on \(d\), with the following property. If \(\mu\) is any probability measure on any \(d\)-dimensional convex body \(K\) and \(D_K(\mu)=\delta\le\delta_d\), there is an invertible affine map \(T\) such that, writing \(Q=[0,1]^d\) and \(\nu_Q=m^{-1}\sum_{s\in\{0,1\}^d}\delta_s\),
\[
 d_H(TK,Q)\le C_d\delta^{1/(3d)},\qquad
 W_1(T_\#\mu,\nu_Q)\le C_d\delta^{1/(3d)},\qquad
 \beta(K)\le C_d\delta^{1/(3d)}. \tag{2}
\]
The distances on the left use the usual Euclidean norm; \(W_1\) is the optimal transportation distance with cost \(|x-y|\). In particular, with
\[
 e(K,K)=\min_{\mu\in\mathcal P(K)} E_K(\mu),\qquad
 D(K)=e(K,K)/|K|-2^{-d},
\]
there exist positive \(a_d,b_d\) such that for all \(K\),
\[
 a_d\beta(K)^{3d}\le D(K)\le b_d\beta(K). \tag{3}
\]

The constants are dimension-dependent; no universal dimension rate is asserted. For \(d=1\) bodies are intervals, already parallelotopes; the rigidity question is trivial there.

### Source and precise novelty

[G] Y. Gorodzha, *Fractional illumination and the optimal exponential rate in Hadwiger's covering conjecture*, [arXiv:2609.23913v1](https://arxiv.org/html/2609.23913v1), 20 September 2026. Directly checked Proposition 1 and Equation (3) give the covariogram-energy construction and the Cauchy–Schwarz lower bound; Proposition 2 proves that \(e(K,K)=2^{-d}|K|\) forces a parallelotope, by showing that all exposed points have mass \(2^{-d}\), their translates have disjoint interiors, and there is no other mass. Theorem 1 proves fractional illumination at most \(2^d\), with equality exactly for parallelotopes. These qualitative results are prior; the present theorem is a quantitative strengthening of the overlap energy and its optimizing measure, not a first proof of the fractional Hadwiger bound.

[DG] L. Danzer and B. Grünbaum, Über zwei Probleme bezüglich konvexer Körper von P. Erdős und von V. L. Klee, Mathematische Zeitschrift 79 (1962), 95–99. We use their exact theorem: \(2^d\) distinct pairwise antipodal points spanning \(\mathbb R^d\) are the vertices of a parallelotope; points are antipodal with respect to their convex hull if for each pair there are two parallel opposite supporting hyperplanes containing those points.

[LT] G. Livshyts and K. Tikhomirov, *Cube is a strict local maximizer for the illumination number*, Discrete & Computational Geometry 63 (2020), 209–228, [arXiv:1710.05070](https://arxiv.org/abs/1710.05070). Their strict local ordinary illumination bound is used only for the separate simple fractional-gap observation at the end.

## 2. Normalize and extract a finite set of robust cap points

By John's maximal inscribed ellipsoid theorem, after an invertible affine transformation we may assume
\[
 B\subset K\subset dB, \tag{4}
\]
where \(B\) is the closed unit Euclidean ball centered at zero. The transformed probability is still denoted \(\mu\), and (1) is unchanged. In the following estimates constants written \(C_d\) may change and remain finite and positive depending only on \(d\). Set \(L=\int |f-c\mathbf1_{2K}|^2=\delta|K|\). Let \(\kappa_d=|B|\), so \(\kappa_d\le |K|\le d^d\kappa_d\).

First suppose \(\delta>0\) is sufficiently small. We will choose
\[
 \epsilon=M_d\,\delta^{1/(3d)}
\]
with \(M_d\) a sufficiently large fixed constant and \(\epsilon\) sufficiently small. All smallness requirements below are enforced by reducing the dimension-dependent \(\delta_d\) after fixing \(M_d\).

For each unit \(u\) choose a point \(v\in K\) maximizing
\[
 \langle u,x\rangle+\lambda |x|^2,\qquad \lambda=\epsilon/(4d^2).
\]
The continuous objective attains a maximum on the compact body. For every \(x\in K\), the resulting inequality, expanded at \(v\), gives
\[
 \langle n,v-x\rangle\ge\lambda |x-v|^2,\qquad n=u+2\lambda v.
\]
For small \(\epsilon\), \(\tfrac12\le|n|\le2\), and therefore \(v\) is uniquely exposed by \(n/|n|\). Also
\[
 h_K(u)-\langle u,v\rangle\le\lambda d^2=\epsilon/4. \tag{5}
\]
Indeed compare the maximization with a support point attaining \(h_K(u)\). Define the associated closed cap
\[
 C_v=\{x\in K:\langle n/|n|,v-x\rangle\le t\},\qquad t=\lambda\epsilon^2/2=\epsilon^3/(8d^2).
\]
The strong support bound ensures \(C_v\subset v+\epsilon B\). Different directions can give the same point; choose and retain one available direction when selecting a point.

**Cap mass lower bound.** For \(w=n/|n|\) and \(x\in 2K\) with \(\langle w,x\rangle>2h_K(w)-t\), whenever \(x-a\in K\) with \(a\in K\), one has \(\langle w,a\rangle>h_K(w)-t\). Thus \(f(x)\le\mu(C_v)\) throughout this open cap of \(2K\). The open cap contains a ball of radius \(t/[2(d+1)]\): take \((1-s)2v+s(2\,\operatorname{int} B)\) with \(s=t/[4(d+1)]\). By (4) its points are in \(2K\) and their support and depth satisfy
\[
 \langle w,x\rangle\ge2h_K(w)-2s(h_K(w)+1)\ge2h_K(w)-t/2>2h_K(w)-t.
\]
The ball has the stated radius \(2s\). Equation (1) now gives, for every such cap,
\[
 \mu(C_v)\ge c-\zeta,\qquad
 \zeta:=C_d \sqrt{\delta}\,\epsilon^{-3d/2}. \tag{6}
\]
Indeed if its mass were below \(c\), the squared difference from \(c\) on the positive-volume ball would be at least \((c-\mu(C_v))^2\); use \(|K|\le d^d\kappa_d\). This does not assert any pointwise closeness of the convolution in general. It is the cap's special upper bound on \(f\) and its positive volume that convert the \(L^2\) defect to (6).

With our choice of \(\epsilon\), \(\zeta\le C_d M_d^{-3d/2}\). By choosing \(M_d\) large we can make this less than any needed fixed positive threshold depending only on \(d\). In particular assume \(\zeta<c/[2(m+1)]\).

Select successively points \(v_i\) of the kind above, each at distance greater than \(2\epsilon\) from the previous points, until maximal. Their closed caps \(C_i=C_{v_i}\), each contained in \(v_i+\epsilon B\), are disjoint; by (6), \(m+1\) caps would have total mass greater than \((m+1)(c-\zeta)>1\). The process thus stops after \(N\le m\) points. Every available \(v\) is within \(2\epsilon\) of one selected point. Its convex hull \(P=\operatorname{conv}\{v_i\}\) satisfies, by (5) in each unit direction,
\[
 h_K-3\epsilon\le h_P\le h_K,\qquad
 d_H(K,P)\le3\epsilon,\qquad (1-3\epsilon)B\subset P\subset K. \tag{7}
\]
In particular \(P\) is full-dimensional for sufficiently small \(\epsilon\).

## 3. Approximate antipodality and exact cluster count

Write \(q_i=\mu(C_i)\) and let \(\sigma\) be the restriction of \(\mu\) to the complement of their union, a nonnegative finite measure. For
\[
 D_i=v_i+(1-\epsilon)K\subset 2K
\]
and any \(a\in C_i\), the translate \(a+K\) contains \(D_i\), since \(v_i-a\in\epsilon B\) and
\((1-\epsilon)K+\epsilon B\subset K\) by (4) and convexity. Thus \(f\ge q_i\) on \(D_i\). Its volume \((1-\epsilon)^d|K|\) and (1) show
\[
 c-\zeta\le q_i\le c+C_d\sqrt{\delta}. \tag{8}
\]
The upper inequality follows by integrating the squared error if \(q_i>c\). Moreover on \(D_i\),
\(f\ge q_i+(\sigma*\mathbf1_K)\), because the mass of other caps and all other contributions are nonnegative. Hence
\[
 \int_{D_i}(\sigma*\mathbf1_K)
 \le \int_{D_i}(f-q_i)
 \le |D_i|(c-q_i)+\sqrt{|D_i|L}
 \le |K|(\zeta+\sqrt\delta). \tag{9}
\]

**Almost antipodal.** Suppose for distinct \(i,j\),
\(v_i-v_j\in(1-2\epsilon)(K-K)\). Then \(v_i-v_j=(1-2\epsilon)(x-y)\) for some \(x,y\in K\). The point \(v_i+(1-2\epsilon)y=v_j+(1-2\epsilon)x\), with its entire translate by \(\epsilon B\), belongs to \(D_i\cap D_j\), by (4) and convexity. On that ball, \(f\ge q_i+q_j\ge 2(c-\zeta)\). Since \(\zeta<c/4\), (1) would imply \(L\ge \kappa_d\epsilon^d(c/2)^2\), contrary to \(L\le d^d\kappa_d\delta\) for our sufficiently small \(\delta\). Indeed \(\delta/\epsilon^d=M_d^{-d}\delta^{2/3}\to0\). Thus
\[
 v_i-v_j\notin (1-2\epsilon)(K-K). \tag{10}
\]
By separation from this compact convex body there is a unit \(u_{ij}\) with
\[
 \langle u_{ij},v_i-v_j\rangle>(1-2\epsilon)(h_K(u_{ij})+h_K(-u_{ij})).
\]
Since both vertices belong to \(K\), the two nonnegative support deficits obey
\[
 h_K(u_{ij})-\langle u_{ij},v_i\rangle+
 h_K(-u_{ij})+\langle u_{ij},v_j\rangle
 \le4d\epsilon. \tag{11}
\]
The same bound holds with \(K\) replaced by \(P\). Also \((1-2\epsilon)(K-K)\supset2(1-2\epsilon)B\), so all the selected points have mutual distance at least \(2(1-2\epsilon)>1\).

**The mass outside the selected caps is small enough to count them exactly.** For any \(a\in K\), use (7) to find \(p\in P\) with \(|a-p|\le3\epsilon\). A convex combination expressing \(p\) in the selected points has some coefficient \(s\ge1/N\ge1/m\); hence \(p=s v_i+(1-s)b\) for some \(b\in K\). If \(s=1\) choose any \(b\in K\). Put \(x=v_i+(1-s)b\). The ball \(x+(s-\epsilon)B\) lies in \(D_i\) because \((1-s)K+(s-\epsilon)B\subset(1-\epsilon)K\). Also \(x=a+(1-s)v_i+(p-a)\), so the ball \(x+(s-3\epsilon)B\) lies in \(a+K\) using \((1-s)K+sB\subset K\). If \(\epsilon<1/(6m)\), their overlap has volume at least \(\kappa_d(1/(2m))^d\). Therefore for every \(a\in K\),
\[
 \sum_{i=1}^N |(a+K)\cap D_i|\ge \kappa_d(1/(2m))^d .
\]
Integrate against \(\sigma\) and apply Tonelli and (9):
\[
 \sigma(K)\le C_d(\zeta+\sqrt{\delta}). \tag{12}
\]
Combining (8) and (12) gives
\[
 1=\sum_i q_i+\sigma(K)\le Nc+C_d(\zeta+\sqrt\delta).
\]
By fixing \(M_d\) so large that \(C_d\zeta<c/4\) and then reducing the upper bound on \(\delta\), the error is less than \(c/2\); thus \(N<m\) is impossible. We already have \(N\le m\). Consequently precisely \(m=2^d\) selected points exist. It is not necessary for \(\zeta\) to tend to zero in this counting argument, which is why we may retain the exponent \(1/(3d)\).

## 4. Linear quantitative maximal antipodal rigidity

We give an elementary finite-dimensional stability argument. Its preliminary qualitative step uses compactness and the exact Danzer–Grünbaum theorem; the quantitative local conclusion is linear rather than an unspecified compactness modulus.

**Lemma 2.** Suppose \(V=(v_1,\ldots,v_m)\) is a list of \(m=2^d\) points in \(dB\); their distances are at least one, and \(P=\operatorname{conv}V\supset(1/2)B\). Suppose for each ordered choice of two distinct labels there is a unit linear functional taking values at one and the other within total deficit \(\tau\) of the maximum and minimum, respectively, on \(P\). Then, for all sufficiently small \(\tau\), there is an invertible affine map \(T\), whose linear part and inverse linear part have norms bounded by a constant depending only on \(d\), and a cube labeling \(V=(v_s)_{s\in\{0,1\}^d}\), such that
\[
 T v_0=0,\qquad T v_{e_i}=e_i\quad(i=1,\ldots,d),\qquad
 \max_s |T v_s-s|\le C_d\tau. \tag{13}
\]
In particular \(\operatorname{conv} V\) is within that Hausdorff distance of the cube in these coordinates.

*Proof: near-cube coordinates by compactness.* If \(\tau_\ell\to0\) in a sequence of lists satisfying the hypotheses, pass to a convergent subsequence in the compact tuple space and also pass to a convergent subsequence of the finitely many unit witnessing functionals. The limit has all labels distinct, still spans the space because \(P\supset(1/2)B\), and is exactly antipodal. By [DG] its convex hull is a parallelotope and its labels are exactly the vertices; it has a labeling \(p_s=p_0+M s\), \(s\in\{0,1\}^d\), with \(M\) invertible. Such edge matrices are uniformly well conditioned for these limiting lists: the column lengths are at most \(2d\), and the width in each unit direction \(u\) is \(\sum_i|(M^T u)_i|\ge1\), hence \(|M^T u|\ge1/\sqrt d\). This bounds both \(M\) and \(M^{-1}\). From the nearby lists form the affine map sending their \(v_0,v_{e_i}\) exactly to \(0,e_i\); it is invertible for all sufficiently close lists, with bounded linear part and inverse, and yields \(\max_s|Tv_s-s|\to0\). The subsequence argument shows uniformly that for each chosen sufficiently small tolerance \(\eta_0(d)>0\), all lists with small enough \(\tau\) have some such normalized coordinates and labeling with \(\eta\le\eta_0(d)\), where \(\eta=\max_s|Tv_s-s|\). Otherwise a sequence with \(\tau\to0\) and no such coordinate choice contradicts the conclusion for its subsequence.

*Linear improvement in these coordinates.* Write \(z_s=Tv_s\); thus \(z_0=0,z_{e_i}=e_i\), and \(|z_s-s|\le\eta\). The approximate supporting deficits become at most \(\tau'=C_d\tau\) in these normalized coordinates. Explicitly, if the original affine map is \(x\mapsto A x+b\), the functional becomes \(A^{-T}u\), with additive translation irrelevant to support deficits; after unit normalization its gaps are multiplied by at most \(\|A\|\). Hence we can assume all witnessing normals are unit normals with the individual deficits at most \(\tau'\).

Fix \(i\) and a binary vector \(s\) with \(s_i=0\). Let \(n=n_{i,s}\) witness near-minimality at \(z_s\) and near-maximality at \(z_{s+e_i}\). Consequently for all binary \(r\),
\[
 n\cdot(z_r-z_s)\ge-\tau',\qquad
 n\cdot(z_r-z_{s+e_i})\le\tau'. \tag{14}
\]
For \(j\ne i\), let \(r\) be \(s\) with its \(j\)-th bit toggled, and in the second inequality use \(r+e_i\). Replacing the \(z\)'s by their nearby binary labels in both inequalities gives opposing bounds on \(n_j\), so \(|n_j|\le\tau'+2\eta\). The second inequality at \(r=s\) gives \(n_i\ge-\tau'-2\eta\). Since the normal is unit and the other components are all small, \(n_i\ge1/2\) when \(\tau',\eta\) are small enough. Rescale this normal to have its \(i\)-th component exactly one, preserving (14) with \(2\tau'\) instead of \(\tau'\). From here on write it again as \(n_{i,s}\); then
\[
 |n_{i,s}-e_i|\le C_d(\tau'+\eta). \tag{15}
\]

Put \(d_s=z_{s+e_i}-z_s\) for all \(s\) with \(s_i=0\); note \(|d_s-e_i|\le2\eta\) and \(d_0=e_i\). Subtract the lower bound in (14) for \(r=t\) from the upper bound for \(r=t+e_i\), with \(t_i=0\), to obtain
\[
 n_{i,s}\cdot(d_t-d_s)\le4\tau'.
\]
From (15) and \(|d_t-d_s|\le4\eta\),
\[
 (d_t-d_s)_i\le4\tau'+C_d(\tau'+\eta)\eta
 \le C_d(\tau'+\eta^2).
\]
Interchange \(s,t\) for the reverse bound, and then take \(s=0\). This proves
\[
 |(d_t)_i-1|\le C_d(\tau'+\eta^2).
\]
For \(n_i=n_{i,0}\) equation (15) now implies
\[
 |n_i\cdot d_t-1|\le C_d(\tau'+\eta^2),
\]
since \((n_i-e_i)\cdot e_i=0\). From (14) at \(s=0\), lower bounding \(n_i\cdot z_t\) and upper bounding \(n_i\cdot z_{t+e_i}\), and \(z_0=0,z_{e_i}=e_i\), we conclude
\[
 |n_i\cdot z_t|\le C_d(\tau'+\eta^2)\ (t_i=0),\qquad
 |n_i\cdot z_{t+e_i}-1|\le C_d(\tau'+\eta^2).
\]
The bottom layer \(t_i=0\) includes every \(z_{e_j}=e_j\), \(j\ne i\). Therefore \(|n_i-e_i|\le C_d(\tau'+\eta^2)\), a better estimate than (15). All \(z_s\) are bounded in norm by \(\sqrt d+\eta\), so the last displayed bounds yield for every \(i,s\)
\[
 |(z_s)_i-s_i|\le C_d(\tau'+\eta^2).
\]
Take the maximum of the Euclidean errors:
\(\eta\le C_d(\tau'+\eta^2)\). Choose the preliminary compactness tolerance \(\eta_0(d)\) so that \(C_d\eta\le1/2\); absorption gives \(\eta\le 2C_d\tau'\le C_d\tau\). This is (13). \(\square\)

Apply Lemma 2 to the exact \(m\) selected \(v_i\). Equations (7), (10), (11) give its hypotheses with \(\tau=4d\epsilon\), and the affine map has uniformly bounded linear norm in John coordinates. Combining (7) with (13) gives
\[
 d_H(TK,Q)\le C_d\epsilon. \tag{16}
\]
For the Banach–Mazur statement translate about \(q_0=(1/2,\ldots,1/2)\). The centered cube \(Q-q_0\) contains \((1/2)B\). If \(\omega=d_H(TK,Q)\) is small, then support inequalities imply
\((1-2\omega)(Q-q_0)\subset TK-q_0\subset(1+2\omega)(Q-q_0)\).
Indeed the support functions differ by at most \(\omega\) and that of the centered cube is at least \(1/2\) in each unit direction. Hence
\(\beta(K)\le (1+2\omega)/(1-2\omega)-1\le C_d\epsilon\).

## 5. Quantitative recovery of the probability measure

At this point we have the exact shape estimate (16), but (12) was deliberately only a fixed small residual, not an \(O(\epsilon)\) error. Recovering the measure by moments avoids losing a power of the deficit.

Replace \(K,\mu\) by their transforms under the map \(T\) in (16). Rename \(K'=TK\), \(\mu'=T_\#\mu\), write \(\omega=d_H(K',Q)\le C_d\epsilon\), and let \(U_A\) denote the uniform probability measure on a positive-volume body \(A\). All these bodies and measures lie in bounded boxes of size depending only on \(d\); for small \(\omega\), their volumes are bounded away from zero.

Let \(P_0=\mu'*U_{K'}\) (convolution of probability measures), \(P_1=U_{2K'}\). The density difference is \((f'-c\mathbf1_{2K'})/|K'|\), where \(f'=\mu'*\mathbf1_{K'}\). Cauchy–Schwarz and (1) give the \(L^1\) distance
\[
 \|P_0-P_1\|_{1}\le\frac{|2K'|^{1/2}(\delta |K'|)^{1/2}}{|K'|}
 =\sqrt{m\delta}. \tag{17}
\]
For signed measures \(\|\cdot\|_1\) denotes total variation norm (if densities exist, their \(L^1\) difference, without a factor \(1/2\)).

The uniform distributions on \(K'\) and \(Q\) also have \(L^1\) distance at most \(C_d\omega\): using the centered cube dilations just proved, the volume of their symmetric difference is at most the difference in volumes of the two bounding dilates, which is \(O_d(\omega)\), and then normalize the densities. Similarly the uniform measures on \(2K'\) and \(2Q\) differ by at most \(C_d\omega\).

Testing (17) against coordinate functions and their products, bounded uniformly on \(2K'\), controls means and covariance matrices to \(O_d(\sqrt{\delta})\). For independent random vectors \(X\sim\mu'\), \(Y\sim U_{K'}\), the law of \(X+Y\) is \(P_0\); \(P_1\) is the law of \(2Y\). Therefore
\[
 \mathbb E X=\mathbb E Y+O_d(\sqrt\delta),\qquad
 \operatorname{Cov}(X)=3\operatorname{Cov}(Y)+O_d(\sqrt\delta).
\]
The second identity uses independence and the additivity of covariance. From the uniform cube comparison, \(\mathbb E Y_i=1/2+O_d(\omega)\) and \(\operatorname{Var}(Y_i)=1/12+O_d(\omega)\). Thus
\[
 \mathbb E[X_i(1-X_i)]
 =\mathbb E X_i-\operatorname{Var}(X_i)-(\mathbb E X_i)^2
 =O_d(\omega+\sqrt\delta). \tag{18}
\]
Each coordinate \(X_i\) lies in \([-\omega,1+\omega]\) almost surely because \(\mu'\) is supported on \(K'\). Clip it to \([0,1]\), obtaining \(\widetilde X_i\) at distance at most \(\omega\); the polynomial \(x(1-x)\) changes by \(O(\omega)\) on that bounded interval. By (18) and \(x(1-x)\ge \frac12\min(x,1-x)\) for \(0\le x\le1\),
\[
 \mathbb E\,\min(|X_i|,|X_i-1|)\le C_d(\omega+\sqrt\delta).
\]
Map each coordinate of \(X\) to its nearer endpoint 0 or 1 (fix either choice at a tie). The resulting random cube vertex \(Z\) has distribution \(\eta\) supported on the \(m\) vertices. The explicit joint construction and the sum of the coordinate bounds give
\[
 W_1(\mu',\eta)\le\mathbb E|X-Z|\le C_d(\omega+\sqrt\delta). \tag{19}
\]

To recover the weights, use the density of \(U_Q\). For any \(x,z\in\mathbb R^d\), its translates satisfy
\[
 \|(U_Q+x)-(U_Q+z)\|_1
 =|(Q+x)\triangle(Q+z)|\le2\|x-z\|_1.
\]
Indeed telescope individual coordinate translations and use the elementary interval symmetric difference bound in each coordinate; the remaining coordinates have unit product volume. Integrate using the coupling \(X,Z\) to get
\(\|\mu'*U_Q-\eta*U_Q\|_1\le C_d(\omega+\sqrt\delta)\). Probability convolution is a contraction for total variation, by integrating translated signed measures; thus using the uniform-body comparison and (17),
\[
 \|\eta*U_Q-U_{2Q}\|_1\le C_d(\omega+\sqrt\delta). \tag{20}
\]
The translates \(Q+s\) over binary vertices \(s\) partition \(2Q=[0,2]^d\) up to their Lebesgue-null shared boundaries. The density of \(\eta*U_Q\) on each cell's interior is exactly \(\eta\{s\}\), while that of \(U_{2Q}\) is \(1/m\). Equation (20) is therefore exactly
\[
 \sum_s|\eta\{s\}-1/m|\le C_d(\omega+\sqrt\delta).
\]
Retain the common mass at each vertex and transfer remaining mass within the finite set; the maximum transport cost per unit mass is at most \(\sqrt d\). This gives \(W_1(\eta,\nu_Q)\le C_d(\omega+\sqrt\delta)\). Combining with (19) and (16) proves the measure bound in (2), since \(\sqrt\delta\le\delta^{1/(3d)}\) for \(d\ge2\) and \(0<\delta\le1\).

For \(\delta=0\) the same conclusion follows either from the exact rigidity proof [G, Proposition 2] (which proves that the measure attaining equality is precisely the uniform atom measure on the parallelotope's vertices), or by applying the quantitative argument with a positive upper bound \(\delta_j\downarrow0\) instead of \(\delta\). In the latter proof the maps from the fixed John coordinates have linear parts and inverses uniformly bounded by Lemma 2 and bounded translations, so a convergent subsequence yields the claimed exact affine map and measure by continuity. This completes (2).

## 6. The reverse energy bound and global form

The energy minimizer exists by weak compactness of probabilities and continuity of the covariogram, as in [G, Section 2]. To prove the lower bound in (3), apply (2) to a minimizing probability when \(D(K)\le\delta_d\) and raise the inequality to power \(3d\). For larger deficit, John's bound supplies a uniform dimension-dependent upper bound for \(\beta(K)\), so reducing \(a_d\) extends the same inequality to every \(K\).

For the upper bound, suppose \(\beta(K)\) is small. By the definition of the affine containment distance, for arbitrary \(t-1>\beta(K)\) sufficiently small we can choose affine coordinates with \(Q\subset K'\subset z+t(Q-z)\) for some \(z\in Q\) (or pass to the reciprocal containment normalization). In these coordinates \(d_H(K',Q)\le C_d(t-1)\) and \(|K'\triangle Q|\le C_d(t-1)\). The claim is affine invariant so work in these coordinates. Put \(\mu_0=m^{-1}\sum_{s\in\{0,1\}^d}\delta_s\), a probability on \(K'\) because \(Q\subset K'\). The reference convolution \(\mu_0*\mathbf1_Q=c\mathbf1_{2Q}\) almost everywhere, by the same cube partition. Convolution with a probability contracts the \(L^1\) norm and all these convolutions have values in \([0,1]\). Thus
\[
 \begin{split}
 \|\mu_0*\mathbf1_{K'}-c\mathbf1_{2K'}\|_1
 &\le \|\mu_0*(\mathbf1_{K'}-\mathbf1_Q)\|_1
       +c\|\mathbf1_{2Q}-\mathbf1_{2K'}\|_1\\
 &\le 2|K'\triangle Q|.
 \end{split}
\]
Since the absolute difference of two functions valued in \([0,1]\) is also at most one, its squared integral is bounded by the same \(L^1\) norm. Divide by \(|K'|\ge1\) and let \(t\downarrow1+\beta(K)\), to get \(D(K)\le C_d\beta(K)\). If the convention for the containment distance allows the dilation center outside \(Q\), the existence of a containment \(Q\subset z+t(Q-z)\) itself implies \(z\in Q\): in each coordinate both endpoints of \([0,1]\) must be in the dilated coordinate interval. If the original containment uses \(K\) as inner body, rescaling the outer parallelotope gives the displayed convention with possibly an arbitrary center and hence the preceding observation. For larger \(\beta(K)\), \(D(K)\le1-c\) since \(g_K\le|K|\), so enlarging \(b_d\) gives the global upper bound. This completes Theorem 1.

## 7. Consequences and distinction from the illumination number

The proof also shows that the optimal overlap-energy probability measures converge quantitatively, in normalized affine coordinates, to uniform corner measures as the normalized overlap-energy deficit tends to zero. It is stronger than simply controlling the shape of a nearly minimizing body. It supplies a quantitative converse to [G, Proposition 2] for the function \(e(K,K)\) itself.

For the fractional illumination number \(I^*(K)\), [G] proves \(I^*(K)\le|K|/e(K,K)\). Combining with (3) yields
\[
 I^*(K)\le\frac{1}{2^{-d}+a_d\beta(K)^{3d}}.
\]
As a separate, qualitative observation, there is a positive fixed-dimension gap \(I^*(K)\le2^d-g_d\) for every nonparallelotope \(K\): near parallelotopes [LT] gives the integer bound \(I(K)\le2^d-1\) on all nonparallelotopes in a dimension-dependent Banach–Mazur neighborhood, and away from that neighborhood the last inequality gives a fixed positive fractional gap. This observation is a direct combination of the cited earlier local theorem and the energy estimate, not a new ordinary illumination bound. The unrestricted integral Hadwiger conjecture, optimal stability exponents and a dimension-uniform gap are not claimed here.



## Final audit and scope record (2027-01-02 04:28 UTC)

Independent complete cold mathematical reviews by the director and three research auditors all reconstructed the frozen 26,982-byte proof, including cap extraction, exact cardinality, local linear antipodal stability, moment recovery, reverse bound, and illumination corollary. No gap was found. Fresh broad title/abstract registry screening (14,045 WRS and 5,340 AIRR records), focused current search and the repository tree at b69a7482 found no matching quantitative theorem. The one adjacent WRS complex-product fractional illumination record is unrelated to this all-measure overlap stability. The exact prior equality theorem and prior fractional gap machinery remain credited; the exponent 1/(3d) is a proved bound, not asserted optimal, and the corollary does not resolve the universal illumination conjecture.
