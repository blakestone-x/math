# Exact six-sector spectral-gap reduction for Maxwell gas mixtures with arbitrary mass distributions and collision networks

Blake Stone — 1 January 2027

## Abstract

For the velocity linearization of the elastic cutoff Maxwell-molecule Boltzmann equation, we give an exact finite-degree reduction of the infinite-dimensional spectral-gap problem. For arbitrary finite, countable or continuous species spaces, arbitrary measurable positive molecular masses (without upper, lower or moment bounds), and a symmetric collision-strength network of bounded total degree, every Hermite and angular momentum sector is exactly a scalar operator on species labels, with explicit Legendre-integral entries. The smallest positive-form threshold modulo the full kernel is exactly the minimum of six such sector thresholds, with total Hermite degrees at most four; every higher sector is dominated by the radial fourth-order sector. Under uniform nondegenerate angular profiles the microscopic threshold is comparable to the essential infimum of the reduced-mass-ratio weighted collision degree. The remaining two exact thresholds are scalar momentum and energy network forms. This gives a necessary and sufficient spectral-gap criterion for arbitrary mass distributions, and in the complete uniformly comparable-strength model the gap is positive if and only if the essential mass range lies in a compact positive interval. Equal masses and isotropic scattering give a simpler exact two-operator formula. The classical Maxwell spectrum and Sonine/Hermite decomposition are prior; the contributions are the exact species-network reduction, the finite sector cutoff, and the all-mass gap criterion.

## 1. Model, scope and exact result

Briant–Daus [1, Theorem 3.3] establishes weighted velocity coercivity for finite gas mixtures with arbitrary positive molecular masses; Remark 3.7(2) explicitly leaves its infinite-species extension open. The companion [2] proves the infinite-species hard-potential result for uniformly comparable masses, and a sharp collision-network gap criterion under uniform angular conditioning. Here we sharpen the Maxwell \(\gamma=0\) case substantially, obtaining an exact spectral-sector reduction for arbitrary masses and a complete criterion without a mass moment.

The one-species Maxwell eigenvalue formula, Sonine polynomials and harmonic decomposition are classical and are credited explicitly to Wang Chang–Uhlenbeck and their successors [3]–[4]. In particular Karlin's recent arXiv:2609.00040v1, actual Proposition 7.1 and Eq. (7.19), gives the complete one-species cutoff-Maxwell spectrum in Fock form and derives it by evaluating a zonal solid harmonic. That formula is a direct antecedent for the equal-mass and single-species specializations here. The classical Bobylev Fourier formulation also extends to mixtures, as in [5]; low-degree collisional moments of Maxwell mixtures, even with inelasticity, are explicitly calculated in [6]. We do not claim first low-degree mixture formulas, first Hermite/Sonine decomposition, or first one-species Maxwell gap. We prove the all-degree scalar species-operator representation and exact six-sector reduction, as well as an all-mass infinite-species criterion, in the elastic cutoff model.

Let \((S,\pi)\) be a standard Borel probability space, \(m:S\to(0,\infty)\) measurable and finite at each active species, and \(w(s,t)=w(t,s)\ge0\) a measurable kernel of bounded total degree
\[
 d(s)=\int_S w(s,t)\,d\pi(t)\le D<\infty\quad\text{a.e.}
\tag{1}
\]
No other bound or moment on m is required. For a countable mixture \(\pi\) specifies arbitrary summable positive concentrations after normalizing their sum to one. A continuous S describes continuous species labels, not a polyatomic internal-energy coordinate. We work at fixed common temperature 1 and mean zero, using normalized velocity \(X=\sqrt{m(s)}v\), so each species has standard three-dimensional Gaussian law \(G\). The perturbation Hilbert space is \(\mathcal H=L^2(\pi\otimes G)\).

Let the elastic angular profile \(b_{s,t}(z)\), \(-1\le z\le1\), be measurable, symmetric in s,t, nonnegative and bounded above by a uniform \(B<\infty\). Assume the same angular overlap as in [2]:
\[
 \inf_{u,v\in\mathbb S^2}\int_{\mathbb S^2}
   \min\{b_{s,t}(u\cdot z), b_{s,t}(v\cdot z)\}\,d\sigma(z)\ge\kappa>0
 \quad\text{for a.e. active pair}.
\tag{2}
\]
Spherical measure \(\sigma\) is normalized to one; an essential-infimum version in u,v suffices. All exact polynomial-sector formulas below need only the upper bound and nonnegativity of b; condition (2) is used for the uniform microscopic estimates and to identify the actual kernel. In particular every isotropic profile \(b_{s,t}=1\) satisfies (2).

For a pair of masses \(m=m(s),n=m(t)\), set
\[
 a=\sqrt{\frac m{m+n}},\quad b=\sqrt{\frac n{m+n}},\quad
 x=a^2,\quad y=b^2,\quad \delta=xy=\frac{mn}{(m+n)^2},
 \quad \mu=\frac{mn}{m+n}.
\tag{3}
\]
The scalar b is distinct from the angular density. Let X,Y be independent standard Gaussians, \(Z=aX+bY,\ W=bX-aY\). The collision with new unit direction \(\omega'\) of W sends
\[
 X'=aZ+b|W|\omega',\qquad Y'=bZ-a|W|\omega',
 \quad \omega=W/|W|.
\tag{4}
\]
This is exactly the usual physical elastic collision law after mass-normalized Gaussian velocities. Unlike hard potentials, the Maxwell collision rate carries no relative-speed prefactor. The nonnegative form in the normalization of [2] is
\[
 \mathcal D(h)=\frac14\iint w(s,t)\,d\pi(s)d\pi(t)
 \int G(dX)G(dY)d\sigma(\omega')\, b_{s,t}(\omega\cdot\omega')
 |h_s(X')+h_t(Y')-h_s(X)-h_t(Y)|^2.
\tag{5}
\]
The pre/post law with angular density is reversible as in [2], since Z and the relative radius stay fixed and the angular density is symmetric in old and new directions. The form is bounded on \(\mathcal H\) by \(C B D\|h\|_0^2\), by the four-term square bound and reversibility. Its associated nonnegative self-adjoint operator is the negative of the velocity linearized collision operator; for this bounded Maxwell case the form is defined on all of \(\mathcal H\), without a separate velocity domain or mass moment requirement.

Write \(S_+=\{d>0\}\), assume \(\pi(S_+)>0\), and omit all inactive species from any gap quotient. All functions on the inactive set lie in the kernel of (5); their rows and columns are zero almost everywhere. Set \(\mathcal H_S=L^2(S_+,\pi|_{S_+})\). Functions on \(S_+\) may be extended by zero outside it without changing any collision integrals.

For a pair, abbreviate
\[
 c=\frac12\int_{-1}^1 b_{s,t}(z)\,dz,\quad
 J=\frac12\int_{-1}^1 (1-z)b_{s,t}(z)\,dz,\quad
 r(z)=\sqrt{x^2+y^2+2xy z},\quad q(z)=\frac{1-z}{2}.
\tag{6}
\]
All integrals with this pair notation are measurable in (s,t). For integers \(k\ge1\) and \(\ell\in\{k,k-2,\ldots\}\) down to 0 or 1, let \(P_\ell\) be the Legendre polynomial normalized by \(P_\ell(1)=1\). Define the exact diagonal and off-diagonal gains
\[
\begin{split}
 A_{k\ell}(x,y)&=\frac12\int_{-1}^1 b_{s,t}(z)\,r(z)^k
       P_\ell\left(\frac{x+yz}{r(z)}\right)\,dz,\\
 B_{k\ell}(x,y)&=\frac12\int_{-1}^1 b_{s,t}(z)\,(2\sqrt{\delta}\sqrt{q(z)})^k
       P_\ell(\sqrt{q(z)})\,dz.
\end{split}
\tag{7}
\]
Set the integrand to zero at vanishing radii, by continuity of its original homogeneous polynomial expression; these angular endpoints in any case have measure zero. The second is symmetric in x,y. The opposite diagonal is \(A_{k\ell}(y,x)\).

The scalar species form on \(\mathcal H_S\) is
\[
\begin{split}
 Q_{k\ell}(F)=\frac12\iint w(s,t)
 \big[ (c-A_{k\ell}(x,y))|F(s)|^2
 +(c-A_{k\ell}(y,x))|F(t)|^2
 -2 B_{k\ell}(x,y)\operatorname{Re}(\overline{F(s)}F(t))\big]
   \,d\pi(s)d\pi(t).
\end{split}
\tag{8}
\]
These nonnegative bounded forms and their operator interpretation are proved below, not assumed. For any such bounded nonnegative form Q define \(g(Q)\) as its gap modulo its own nullspace, with the convention \(+\infty\) if its nullspace is the entire scalar space. Let \(\lambda_{\rm Bol}\) denote the velocity gap of (5) modulo its full kernel in \(\mathcal H\).

**Theorem 1 (exact representation and six sectors).** The homogeneous Gaussian Hermite decomposition, with harmonic angular momentum \(\ell\) in degree k, takes the operator of (5) to the orthogonal direct sum of the scalar operators of (8), each repeated \(2\ell+1\) times. Degree zero is the full species-concentration kernel; inactive species add a zero operator. In particular its spectrum is the closure of the union of these scalar spectra and the concentration zero. Its gap is exactly
\[
 \boxed{\lambda_{\rm Bol}=
 \min\{g(Q_{11}),\,g(Q_{20}),\,g(Q_{22}),\,g(Q_{31}),\,g(Q_{33}),\,g(Q_{40})\}.}
\tag{9}
\]
Subscripts in (9) are the ordered pair \((k,\ell)\), not a product; for example \(Q_{40}\) is the radial fourth-order sector. There is no hidden truncation error: every sector of degree \(k\ge4\) is bounded below by the fourth-degree radial sector on absolute values of its species coefficient functions.

The first two forms simplify exactly:
\[
\begin{split}
 Q_{11}(F)&=\frac12\iint w(s,t)J\, \mu\,
    \left|\frac{F(s)}{\sqrt{m(s)}}-
               \frac{F(t)}{\sqrt{m(t)}}\right|^2 d\pi(s)d\pi(t),\\
 Q_{20}(F)&=\iint w(s,t)J\,\delta\, |F(s)-F(t)|^2\,d\pi(s)d\pi(t).
\end{split}
\tag{10}
\]
The associated graph gaps use precisely the scalar \(L^2(\pi|_{S_+})\) norm for F. In the physical momentum coefficient \(U=F/\sqrt m\), the first graph uses its mass-weighted \(L^2(m\,d\pi)\) norm. Even if \(U\notin L^2(d\pi)\), the form is defined by F and is bounded. All microsector kernels on active species are zero. The two nullspaces in (10), together with arbitrary concentrations and inactive species, give the full Boltzmann kernel. In particular for an irreducible collision network the common momentum coefficient yields a nonzero \(L^2\) invariant exactly if \(\int_{S_+} m\,d\pi<\infty\); the common energy coefficient is always \(L^2\). Precise irreducibility here means that any scalar ordinary \(L^2(\pi|_{S_+})\) function whose differences vanish on \(w(s,t)d\pi(s)d\pi(t)\) is constant on the active set.

Define the reduced-ratio effective degree
\[
 \widetilde d(s)=\int w(s,t)\frac{m(s)m(t)}{(m(s)+m(t))^2}\,d\pi(t),\qquad
 \widetilde d_*=\operatorname{ess\,inf}_{s\in S_+}\widetilde d(s).
\tag{11}
\]
Pointwise it is positive almost everywhere on \(S_+\) because d is positive there and masses are positive finite; it may have essential infimum zero. In fact \(0<\widetilde d(s)\le d(s)/4\).

**Theorem 2 (all-mass criterion).** There are constants \(c_*,C_*>0\) depending only on \(B,\kappa\), independent of all masses, concentrations and species graph, such that
\[
 c_* \widetilde d_*
 \le \min\{g(Q_{22}),g(Q_{31}),g(Q_{33}),g(Q_{40})\}
 \le C_* \widetilde d_*.
\tag{12}
\]
Thus the Maxwell velocity gap is positive if and only if all three quantities
\[
 \widetilde d_*,\qquad g(Q_{11}),\qquad g(Q_{20})
\tag{13}
\]
are positive. This includes arbitrary unbounded mass ratios and disconnected networks, taking each graph form modulo its actual kernel. In an infinite complete mixture with uniformly comparable strengths \(0<w_-\le w(s,t)\le w_+<\infty\) and (2), the velocity gap is positive **if and only if** there exist finite positive \(m_-,m_+\) with \(m_-\le m(s)\le m_+\) almost everywhere. This last assertion is a sharp characterization within the given uniform class, not merely a sufficient compact-mass condition.

**Theorem 3 (equal masses).** If all masses coincide and every pair angular profile is even in z, put
\[
 \alpha_4(s,t)=\frac12\int_{-1}^1 b_{s,t}(z)\left(\frac{1+z}{2}\right)^2 dz,\qquad
 c(s,t)=\frac12\int_{-1}^1 b_{s,t}(z)\,dz.
\tag{14}
\]
For a scalar symmetric kernel K write \(L_K\) for its nonnegative graph Laplacian form \(\frac12\iint K(s,t)|F(s)-F(t)|^2d\pi(s)d\pi(t)\). The exact two-operator formula is
\[
 \lambda_{\rm Bol}=
 \min\left\{\frac12 g(L_{wc}),\ 
 \inf\operatorname{spec}_{\mathcal H_S}
 \left(M_{\int w(s,t)(c(s,t)-2\alpha_4(s,t))d\pi(t)}
                 +L_{w\alpha_4}\right)\right\},
\tag{15}
\]
where \(M_f\) is multiplication by f and the same notation \(L_K\) denotes its associated bounded self-adjoint operator inside a spectral expression. In particular in isotropic unit angular profiles,
\[
 \boxed{\lambda_{\rm Bol}
       =\min\left\{\lambda_w/2,\ \frac13\inf\operatorname{spec}_{\mathcal H_S}(M_d+L_w)\right\}.}
\tag{16}
\]
Here \(\lambda_w=g(L_w)\). If the active degrees are constant d, the second term is exactly \(d/3\): \(L_w\) is nonnegative and has the constant active function in its kernel. The one-species \(d/3\) isotropic-Maxwell rate is consistent with the classical formula in the present rate convention; no novelty claim is made for it. Formula (16) is the corresponding exact network law, not a dimension-free upper estimate.

## 2. Maxwell rotations preserve exact Hermite degree

For a fixed pair s,t let the joint angular gain operator on two Gaussian variables be
\[
 (T_b F)(Z,W)=\int_{\mathbb S^2}
 b_{s,t}(\widehat W\cdot \omega')F(Z,|W|\omega')\,d\sigma(\omega')
\tag{17}
\]
in center/relative coordinates, with the same notation F transported back to X,Y as needed. It is bounded with norm at most c, by the Schur test on the angular sphere for each fixed Z and radius; each row and column integral of the angular density is c. It is self-adjoint by angular symmetry under interchanging the old and new directions. For a pair additive function \(F=h(X)+g(Y)\),
\[
 \frac12\mathbb E_{X,Y}\int b_{s,t}(\omega\cdot\omega')
       |F(X',Y')-F(X,Y)|^2d\sigma(\omega')
 =c\|F\|_0^2-\langle F,T_b F\rangle.
\tag{18}
\]
This follows by expanding the squared difference, with equality of the two diagonal terms by pre/post symmetry and constant angular total c. Equation (5) is one half of the ordered-pair integral of (18).

We prove exact polynomial-degree preservation even if the angular profile is merely bounded and measurable. On \(\mathbb R^3\), every homogeneous polynomial of degree j is a sum of
\[
 |W|^{j-\ell}Y_\ell(W),\qquad \ell=j,j-2,\ldots,
\tag{19}
\]
with homogeneous harmonic polynomial \(Y_\ell\) of degree \(\ell\). This is the classical harmonic decomposition (iteratively split off powers of the squared radius; it also follows by dimension and the Laplacian identity for \(r^{2r}Y_\ell\)). Restricting to the unit sphere gives the corresponding spherical harmonics. The zonal integral operator with kernel \(b_{s,t}(u\cdot v)\) acts on spherical harmonics of order \(\ell\) by the scalar
\[
 \frac12\int_{-1}^1 b_{s,t}(z)P_\ell(z)\,dz.
\tag{20}
\]
For clarity, the formula follows by rotational equivariance, irreducibility of each spherical harmonic space and evaluation on its zonal harmonic with value 1 at a fixed unit vector, for which the restriction is \(P_\ell\) of the cosine. This is the classical Funk–Hecke formula on \(\mathbb S^2\). It applies to bounded angular profiles.

Apply (20) term by term to a homogeneous polynomial of \(W'=|W|\omega'\). The factor \(|W|^j\) times the harmonic evaluation at \(\widehat W\) is \(|W|^{j-\ell}Y_\ell(W)\), a polynomial because \(j-\ell\) is nonnegative even. Thus angular integration maps each homogeneous polynomial of the relative variable of degree j to a homogeneous polynomial of degree j in W. Expand any joint polynomial in Z and \(W'\); since Z is unchanged, it follows that (17) maps polynomials of total degree at most k to polynomials of degree at most k. The orthogonal change between X,Y and Z,W preserves degree. Its bounded self-adjoint realization on Gaussian \(L^2\) therefore preserves the orthogonal complement of polynomials of degree \(\le k-1\) in those of degree \(\le k\), i.e. the exact k-th total Gaussian Hermite chaos. Polynomial density gives a full orthogonal direct sum. This argument does not require representing a nonuniform angular law by a fixed independent random rotation on W. Such a representation was used only for isotropic scattering in [2].

On a single velocity coordinate, the exact k-th Gaussian Hermite chaos is isomorphic to the homogeneous polynomials of degree k by taking the leading homogeneous part, with inverse the normalized Hermite correspondence. Both maps are rotationally equivariant: rotation preserves Gaussian measure and polynomial degree, hence exact chaos, and the leading part transforms by the same rotation. By the harmonic decomposition (19) this chaos has one irreducible angular subspace of each \(\ell=k,k-2,\ldots\). The subspaces are orthogonal under the Gaussian inner product because they are inequivalent irreducible real orthogonal rotation representations (or after complexification, by the usual spherical harmonics and radial Gaussian integration). Their dimensions are \(2\ell+1\). We use the same orthonormal Gaussian velocity basis in each species, irrespective of its physical mass, since the normalized X coordinate is always standard Gaussian.

For \(k\ge1\), the additive two-velocity k-th chaos \(h_k(X)+g_k(Y)\) is an orthogonal direct sum of its X and Y single-coordinate parts, each mean-zero. The compression of \(T_b\) to this additive space preserves k, by the exact total-chaos invariance just proved; it commutes with simultaneous rotations of X,Y because the collision law and angular density are invariant under this operation. Consequently its two-by-two block on each angular subspace consists of scalar multiples of the identity in a common orthonormal angular basis. We now compute those four scalars, including their signs.

## 3. Exact pair matrix from leading polynomials

Suppose \(p\) is an exact degree-k single-coordinate Hermite polynomial in angular sector \(\ell\). Its leading homogeneous polynomial is a fixed element of the span \(|v|^{k-\ell}Y_\ell(v)\). The leading homogeneous part of the compressed polynomial
\[
 \mathbb E_Y \int b_{s,t}(\omega\cdot\omega')p(X')\,d\sigma(\omega')
\]
in X is obtained by taking that leading part of p and then setting Y=0 after angular integration. Indeed §2 shows the full angular-integrated expression is a polynomial of total degree at most k in X,Y, and every monomial involving a positive degree of Y becomes a monomial of strictly smaller degree in X after integrating the independent standard Gaussian Y. All lower-degree terms of p likewise cannot contribute to the top degree. The exact Hermite-chaos compression is uniquely determined by its leading homogeneous part, so this calculation determines its scalar on the irreducible sector.

Take X to be a fixed unit vector e, Y=0, and evaluate on the zonal polynomial \(|v|^k P_\ell(e\cdot v/|v|)\). This polynomial's value at e is 1. The center and relative variables are then \(Z=ae,W=be\), so
\[
 X'=x e+y\omega',\qquad
 Y'=\sqrt{\delta}(e-\omega'),\qquad \omega=e.
\tag{21}
\]
Writing \(z=e\cdot\omega'\) gives the norm \(r(z)\) and cosine \((x+yz)/r(z)\) for X', and norm \(2\sqrt\delta\sqrt{q(z)}\) and cosine \(\sqrt{q(z)}\) for Y'. Since z has the uniform law \(dz/2\) under spherical probability, these evaluations are exactly the integrals \(A_{k\ell}(x,y)\) and \(B_{k\ell}(x,y)\) in (7). The cosine of the cross term is positive with the stated outgoing convention; no extra parity sign occurs. To compute the other diagonal or cross compression, take instead X=0,Y=e. Then W points along \(-e\) and put \(\sigma'=-\omega'\); it has angle z with e equal to the old relative angular cosine. Equations (4) give \(Y'=ye+x\sigma'\), \(X'=\sqrt\delta(e-\sigma')\). This yields \(A_{k\ell}(y,x)\) and the same \(B_{k\ell}(x,y)\). Thus all four scalars agree with (7), including for non-even profiles.

Using the orthogonality of the two coordinate chaoses for k≥1, (18) now becomes, on a fixed normalized angular basis vector with pair coefficients \(\xi,\eta\),
\[
 (c-A_{k\ell}(x,y))|\xi|^2+
 (c-A_{k\ell}(y,x))|\eta|^2
 -2 B_{k\ell}(x,y)\operatorname{Re}(\overline{\xi}\eta).
\tag{22}
\]
This form is nonnegative since it equals the collision difference integral (18). In the degree-zero sector the pair additive function is itself constant, so (18) vanishes; the coordinate orthogonality formula (22) is not used there. For any \(h\in\mathcal H\), expand the normalized velocities in the fixed Gaussian Hermite/harmonic orthonormal basis. Each species field coefficient is measurable and belongs to \(L^2(\pi)\) by Fubini, and Parseval gives the orthogonal sum of norms. For finite polynomial combinations, (22) on each sector and each angular basis vector proves (8), because (5) integrates (18) with factor \(1/2\). Finite velocity-chaos truncations converge in \(\mathcal H\), and the full form is bounded by \(C B D\|\cdot\|_0^2\). Thus the decomposition extends to the entire Hilbert space. Equivalently it decomposes the self-adjoint operator by polarization. Each angular basis of dimension \(2\ell+1\) contributes one identical copy of the scalar species form. This proves the direct sum assertion of Theorem 1, including its full spectrum statement (a bounded orthogonal direct sum has spectrum the closure of the union of the spectra of its summands, as is immediate from the uniform resolvent bound off that union).

For \((k,\ell)=(1,1)\), evaluation of (7) gives
\[
 A_{11}(x,y)=c-yJ,\quad A_{11}(y,x)=c-xJ,\quad B_{11}=\sqrt\delta\,J.
\tag{23}
\]
Then (22) equals \(J|\sqrt y\,\xi-\sqrt x\,\eta|^2\). Since \(\sqrt y =\sqrt\mu/\sqrt m\), \(\sqrt x=\sqrt\mu/\sqrt n\), this yields \(Q_{11}\) in (10) with precisely the factor \(1/2\) from (8).

For \((2,0)\), similarly
\[
 A_{20}(x,y)=A_{20}(y,x)=c-2\delta J,\qquad B_{20}=2\delta J.
\tag{24}
\]
Thus (22) equals \(2\delta J|\xi-\eta|^2\) and yields \(Q_{20}\) in (10). Under (2), each active pair has \(J>0\): its nonnegative bounded angular density has positive integral and cannot be supported on the singleton z=1. Hence the exact nullspaces are functions with the indicated zero differences on active edges. The momentum integral in (10) is meaningful without a mass moment because its original integrand is \(J|\sqrt y F(s)-\sqrt x F(t)|^2\le 2J(|F(s)|^2+|F(t)|^2)\), uniformly bounded after network integration by (1). This proves boundedness and closedness directly in scalar F. In the physical coefficient \(U=F/\sqrt m\), the relevant Hilbert space is isometric to this one using the weight m; there is no implicit extra unweighted domain claim. If the network is irreducible in the sense stated after (10), then any measurable finite \(U\) having zero edge differences is constant: apply bounded scalar truncation (real and imaginary parts separately), which belongs to ordinary \(L^2\) and still has zero differences, and then let the truncation bound increase. Thus a common constant momentum U is admissible in this Hilbert space exactly when \(\int_{S_+}m\,d\pi<\infty\), or when U=0. For disconnected networks the actual mass-weighted zero-difference space is the kernel; no regularity of a component partition is required.

## 4. Domination by radial degree four and exact finite cutoff

Both radii in (7) are at most one: by the triangle inequality \(r(z)\le x+y=1\), and \(2\sqrt\delta\sqrt q\le1\) because \(\delta\le1/4\). The Legendre polynomial satisfies \(|P_\ell(t)|\le1\) for \(|t|\le1\) (for instance by its zonal spherical harmonic reproducing kernel and Cauchy–Schwarz, with normalization \(P_\ell(1)=1\)). Therefore for all \(k\ge4\) and allowed \(\ell\),
\[
 A_{k\ell}(x,y)\le |A_{k\ell}(x,y)|\le A_{40}(x,y),\qquad
 |B_{k\ell}(x,y)|\le B_{40}(x,y),
\tag{25}
\]
and likewise for the opposite diagonal. The right sides are nonnegative since \(P_0=1\) and the angular weights are nonnegative. These bounds are literal coefficient inequalities, not a claim of matrix entrywise monotonicity for signed off-diagonal operators. In fact (22) for complex \(\xi,\eta\) is bounded below by
\[
 (c-A_{40}(x,y))|\xi|^2
 +(c-A_{40}(y,x))|\eta|^2
 -2B_{40}(x,y)|\xi|\,|\eta|,
\tag{26}
\]
using \(\left|B_{k\ell}\operatorname{Re}(\overline\xi\eta)\right|
\le |B_{k\ell}|\,|\xi|\,|\eta|\). After integration, this is exactly \(Q_{40}(|F|)\). This deterministic absolute-value step is why the high-degree comparison works for arbitrary non-even angular kernels and irregular collision graphs without any cancellation or irreducibility assumption. The norm of \(|F|\) equals that of F.

In §5 we show every microsector (all k≥2 except (2,0)) has trivial kernel on active species under (2); thus for these sectors the gap is their infimum over the entire unit sphere of \(\mathcal H_S\), regardless of whether the infimum is attained. Then (25)–(26) imply every sector of degree \(k\ge4\) has gap at least \(g(Q_{40})\). The remaining sectors are degree1 (one), degree2 (two), and degree3 (two). This is exactly the list in (9). On the direct sum, the full kernel consists of the individual sector kernels, because a sum of nonnegative sector forms vanishes iff each constituent form vanishes. Its distance squared is the sum of squared distances to those kernels. Hence the gap on its complement is the infimum of the sector gaps: the lower bound follows by summing each sector inequality and the upper bound by testing in a single sector approaching its own infimum. The concentration sector and any identically null scalar sectors are omitted automatically by the convention \(+\infty\). This proves (9) once the microsector kernel statement is established next. It does not assume any eigenstates attain the infimum for an infinite species space.

## 5. Exact low-degree coefficients and uniform mass-dependent microscopic bounds

By the angular overlap calculation in [2, Eq. (12)] (or by the elementary triangle inequality integrating through an intermediate angle), the pair form with angular profile \(b_{s,t}\) is between \(\kappa/4\) times and \(B\) times the corresponding normalized isotropic pair form. For completeness, at fixed Z,r and spherical function f,
\[
 \kappa |f(u)-f(v)|^2\le
 2\int \min\{b_{s,t}(u\cdot z),b_{s,t}(v\cdot z)\}
 [|f(u)-f(z)|^2+|f(v)-f(z)|^2]d\sigma(z).
\]
Integrate u,v uniformly, then bound each min by its own angular density. This gives the lower comparison; the upper follows from \(b_{s,t}\le B\). This estimate is mass-independent and applies to arbitrary additive h,g or a selected polynomial sector. Thus it suffices to calculate microblocks for isotropic unit angular profile and prove bounds uniform in \(x\in(0,1)\), \(y=1-x\). These calculations are not relying on the compact-mass high-chaos estimate from [2].

For unit angular profile \(c=J=1\). The exact diagonal \(A(x,y)\) and cross coefficient B for the four microsectors in (9) are:
\[
\begin{array}{c|c|c}
 (k,\ell)& A(x,y)&B(x,y)\\ \hline
 (2,2)&x^2&\delta\\
 (3,1)&x^3+\frac53 xy^2&\frac83\delta^{3/2}\\
 (3,3)&x^3&\delta^{3/2}\\
 (4,0)&1-4\delta+\frac{16}{3}\delta^2&\frac{16}{3}\delta^2 .
\end{array}
\tag{27}
\]
The opposite diagonal is obtained by exchanging x,y. To verify (27) explicitly let \(v=x+yz\) and \(r^2=x^2+y^2+2\delta z\) as in (6). The diagonal integrands for these four cases are respectively
\((3v^2-r^2)/2,\ r^2v,\ (5v^3-3vr^2)/2,\ r^4\).
Use the uniform angular moments \(E z=E z^3=0,\ E z^2=1/3\). For the cross coefficients use q uniform on [0,1] and the integrals
\[
 \int_0^1 q^{k/2}P_\ell(\sqrt q)\,dq
 =1/4,\ 1/3,\ 1/8,\ 1/3
\tag{28}
\]
in the same order, multiplied by \((2\sqrt\delta)^k\). Each value follows by \(P_1(t)=t,\ P_2(t)=(3t^2-1)/2,\ P_3(t)=(5t^3-3t)/2,\ P_0=1\). An exact symbolic integration diagnostic is supplied in the companion supporting record `Maxwell-six-sector-symbolic-diagnostic`; these polynomial identities also verify it by hand.

We show every matrix (22) in (27) is bounded below by a fixed positive constant times \(\delta I_2\), with no compact mass-ratio hypothesis. Since the matrix has diagonal \(1-A(x,y),1-A(y,x)\) and off-diagonal \(-B\), a direct bound \(2|\xi\eta|\le|\xi|^2+|\eta|^2\) gives lower matrix bound by its two row diagonal-minus-absolute-off-diagonal values. The B in (27) is nonnegative.

For \((2,2)\), the first diagonal minus B is \(1-x^2-xy=1-x=y\), and the opposite is x. Both are at least \(\delta\).

For \((3,1)\), the first row diagonal minus B is
\[
 y\left[1-\frac23x+\frac83x^2-\frac83 x^{3/2}\sqrt y\right].
\tag{29}
\]
The quadratic in brackets before the last term has minimum \(23/24\) at \(x=1/8\). The function \(x^{3/2}\sqrt{1-x}\) has maximum \(3\sqrt3/16\) at \(x=3/4\), obtained by differentiating its square. Hence \(\frac83 x^{3/2}\sqrt y\le\sqrt3/2<7/8\). The bracket is at least \(23/24-7/8=1/12\). The opposite row is the same bound with x,y exchanged. Thus the matrix is at least \((\delta/12)I_2\). This is uniform even as either mass tends to zero or infinity relative to the other.

For \((3,3)\), the first row lower value is \(1-x^3-\delta^{3/2}\ge y[1-x^{3/2}\sqrt y]\ge y(1-3\sqrt3/16)\ge (2/3)y\). The other row is analogous. For \((4,0)\), both row lower values are
\[
 4\delta-\frac{32}{3}\delta^2\ge(4/3)\delta,
\tag{30}
\]
since \(\delta\le1/4\). The same radial fourth matrix is bounded above by \(4\delta I_2\): its diagonal plus B equals \(4\delta\). All these are exact elementary pair bounds.

By direct pair comparison (26), every higher microsector of degree \(k\ge4\) has the same lower bound \((\delta/12)(|\xi|^2+|\eta|^2)\) for isotropic scattering (indeed the stronger radial fourth lower bound). Under the uniform angular overlap (2) multiply the lower bounds by \(\kappa/4\); for the radial fourth upper bound multiply by B. Integrating the ordered pair with its common \(1/2\), and using symmetry so \(\frac12\iint w\delta(|F(s)|^2+|F(t)|^2)=\int\widetilde d(s)|F(s)|^2d\pi(s)\), gives
\[
\begin{split}
 Q_{k\ell}(F)&\ge \frac{\kappa}{48}
       \int_{S_+}\widetilde d(s)|F(s)|^2\,d\pi(s)
      \quad \text{for every microsector},\\
 Q_{40}(F)&\le 4 B
       \int_{S_+}\widetilde d(s)|F(s)|^2\,d\pi(s).
\end{split}
\tag{31}
\]
The first is a direct form estimate, not merely a spectral bound for finite networks. Because \(\widetilde d(s)>0\) almost everywhere on \(S_+\), it proves that each microsector has zero kernel there. This finishes the kernel and cutoff proof in §4. Taking unit-norm coefficients in (31) proves (12) with \(c_*=\kappa/48,\ C_*=4B\). For the upper bound, select coefficient functions supported on positive-measure sets where \(\widetilde d\) is within \(\epsilon>0\) of its essential infimum; they lie in the full form domain since the Maxwell operator is bounded. This works whether or not the lower bound is attained. Combining with (9) and (10) proves the all-mass iff criterion (13).

Here the hydrodynamic momentum mode may have a different Hilbert-space geometry from the energy mode: the former is a graph form on U in \(L^2(m\,d\pi)\) coupled with conductance \(wJ\mu\), the latter a graph form on F in ordinary \(L^2(d\pi)\) coupled with \(2wJ\delta\). The exact graph expressions in (10) give both thresholds without a mass-moment hypothesis. Their domain is the entire indicated Hilbert space because the transformed normalized form is bounded, not because the separate conductance kernel \(\mu\) is bounded (it need not be). This distinction is important for very heavy species.

## 6. Complete bounded-strength mixtures: sharp necessity of a compact mass range

Assume \(0<w_-\le w(s,t)\le w_+<\infty\) a.e. on all pairs and (2), so all species are active. If m is essentially bounded above and below away from zero, \(\delta(s,t)\ge\delta_0>0\). We also have a uniform lower bound for J: apply (12) of [2], or the elementary overlap comparison above, to the linear spherical function \(f(u)=u\cdot e\). Its angular quadratic form with b is \((2/3)J\), as follows by expanding and using \(E[(u\cdot e)(v\cdot e)\mid u\cdot v=z]=z/3\); for unit isotropic it is \(2/3\). More explicitly uniform u and v distributed conditionally on their angle give \(E (u\cdot e)^2=1/3\), \(E (v\cdot e)^2=1/3\), and \(E[(u\cdot e)(v\cdot e)]=z/3\), so the square expectation is \((2/3)(1-z)\). Integrating z with density \(b(z)dz/2\) gives \((2/3)J\). Hence \(J\ge\kappa/4\) for active pairs. The network differences in (10) now dominate positive constants times complete-network differences. The ordinary complete-network Poincaré identity is
\(\frac12\iint |F(s)-F(t)|^2d\pi(s)d\pi(t)=\operatorname{Var}_\pi F\).
It gives a positive \(Q_{20}\) gap. For momentum use physical coefficient U and the finite comparable-mass norm \(L^2(m\,d\pi)\); its distance to constants is bounded above by \(m_+\) times the ordinary squared distance, while \(\mu\) is bounded below. Thus \(Q_{11}\) also has positive gap. Together with \(\widetilde d_*\ge w_-\delta_0\) this proves sufficiency, or alternatively one can use [2].

Conversely define for a scalar mass parameter \(r>0\)
\[
 \Phi(r)=\int_S\frac{r\,m(t)}{(r+m(t))^2}\,d\pi(t).
\tag{32}
\]
The integrand is positive, bounded by \(1/4\) and for each finite positive \(m(t)\) tends to zero both as \(r\downarrow0\) and \(r\to\infty\). Dominated convergence proves \(\Phi(r)\to0\) at both ends, with no mass moment assumption. The uniform upper strength yields \(\widetilde d(s)\le w_+\Phi(m(s))\). If m is not essentially bounded above, then for every sufficiently large R the set \(m(s)>R\) has positive measure, and the supremum of \(\Phi(r)\) over \(r>R\) tends to zero by the just proved limit. Thus \(\widetilde d_*=0\). The same reasoning with \(r\downarrow0\) applies when the essential lower mass bound is zero. By (12), in either case the Boltzmann spectral gap is zero, regardless of the hydrodynamic gaps. This proves the exact stated mass-range criterion in the complete uniformly comparable-strength model. The necessity in this argument even holds whenever all species are active and w has a common upper bound; the positive lower bound on w is only used for sufficiency.

For example a mixture with concentrations \(2^{-j}\), masses \(m_j=j\) or \(m_j=1/j\), all pair strengths 1 and isotropic profiles, has zero velocity spectral gap despite every finite truncation and every individual pair having a positive gap. The fourth-order radial localized perturbations of (31) are explicit witnesses. In contrast, a general network of bounded total degree but unbounded individual w may favor comparable masses at each active species; the criterion (13), not the compactness of its mass range alone, determines its gap.

## 7. Exact simplification for equal masses and symmetric angular laws

Let x=y=1/2 and assume each \(b_{s,t}\) even in angle z. In (7), \(r=\sqrt{t}\) and the corresponding cosine is \(\sqrt t\), with \(t=(1+z)/2\). The cross gain has the same expression with \(q=(1-z)/2\). By the angular symmetry they are equal:
\[
 A_{k\ell}=B_{k\ell}=\frac12\int_{-1}^1 b_{s,t}(z)
        t^{k/2}P_\ell(\sqrt t)\,dz=\alpha_{k\ell}.
\tag{33}
\]
Both diagonals coincide as well. Thus each pair (22) is
\[
 c(|\xi|^2+|\eta|^2)-\alpha_{k\ell}|\xi+\eta|^2 .
\tag{34}
\]
Here \(\alpha_{k\ell}\) need not be assumed nonnegative; the expression (34) is monotone decreasing in its real scalar gain regardless of sign. For momentum and energy,
\(\alpha_{11}=\alpha_{20}=\frac12 c\), since the integrand is t and the even angular distribution has mean t=1/2. The corresponding global forms are both exactly \((1/2)L_{wc}\).

For every microsector \(\alpha_{k\ell}\le\alpha_{40}\) pointwise in the pair. For \(k\ge4\), this follows again from \(|P_\ell|\le1\) and \(t^{k/2}\le t^2\). For the remaining microsectors, their angular integrands are
\[
 (2,2):\ t(3t-1)/2\le t^2,\quad
 (3,1):\ t^2,\quad
 (3,3):\ (5t^3-3t^2)/2\le t^2
 \qquad(0\le t\le1).
\tag{35}
\]
Nonnegative angular weighting preserves these inequalities. By (34), every microsector form dominates the radial degree-four form on the SAME F, not just on absolute values. Thus this common micro minimum is exactly the spectral infimum of the radial fourth scalar operator. Expanding its integrated form (34),
\[
 Q_{40}(F)=
 \int_{S_+}\left(\int w(s,t)(c(s,t)-2\alpha_4(s,t))\,d\pi(t)\right)|F(s)|^2d\pi(s)
 +\frac12\iint w(s,t)\alpha_4(s,t)|F(s)-F(t)|^2\,d\pi(s)d\pi(t).
\tag{36}
\]
Its multiplication coefficient is nonnegative directly: for symmetric angular profile, \(2\int b t^2\le2\int b t=c\). The sector has zero kernel on active species by (31), so its gap is its ordinary spectral infimum. The two hydrodynamic sectors have identical graph forms and are taken modulo their nullspaces. This is exactly (15).

For isotropic unit angular profile, \(c=1,\alpha_4=\int_0^1 t^2dt=1/3\), and (36) becomes \((M_d+L_w)/3\). This yields (16). For a single active species and pair strength d, the graph Laplacian is identically zero (hydrodynamic sectors are all kernel), so the velocity gap is \(d/3\). For a complete equal-mass mixture with w=1, \(d=1,\lambda_w=1\) whenever the species space has a nonconstant scalar function, so the gap again equals \(1/3\); the momentum and energy network gaps are \(1/2\). More generally for any constant active d, the constant active coefficient is in the graph Laplacian kernel and attains the micro infimum \(d/3\). These are precise normalizations of the formulas, not new assertions about the classical one-species Maxwell spectrum.

## 8. Scope and consequence

The point of the all-mass result is not a new low-degree moment calculation. Those are classical in the one-species setting and have substantial antecedents for mixtures [3]–[6]. The new reduction uses their exact sector integrals together with a form comparison at every higher degree, which makes all those degrees irrelevant to the full spectral gap even on a continuum of species labels and for irregular measurable collision networks. The microscopic uniform estimate is sharpened to the effective ratio \(\delta=mn/(m+n)^2\), rather than a constant depending on an a priori mass interval. Thus in the infinite-species problem one can isolate heavy/light obstructions sharply instead of simply assuming all masses comparable. The two hydrodynamic forms specify exactly how momentum and energy equilibration may have different species-space weighted Hilbert norms. These conclusions are specific to the elastic cutoff Maxwell velocity linearization. For hard potentials the speed dependence destroys exact Hermite-degree invariance; [2] separately handles those under uniform mass bounds. No spatial transport, nonlinear infinite-species Cauchy theory, inelastic-granular spectrum, or lab experiment is claimed.

## References

[1] M. Briant and E. S. Daus, *The Boltzmann equation for a multi-species mixture close to global equilibrium*, arXiv:1601.00326v3, 29 June 2016, https://arxiv.org/pdf/1601.00326v3 . Actual Theorem 3.3 and Remark 3.7(2), printed p.19, asking extension to infinitely many species.

[2] B. Stone, *A uniform cross-collision coercivity estimate and the exact spectral-gap criterion for infinite-species Boltzmann mixtures*, companion, 1 January 2027, immutable text https://github.com/blakestone-x/math/blob/2cc299a7f04573b5a7253f3fef2fb38e5a3fe8d5/Mathematical-Physics/BriantDaus-InfiniteSpeciesBoltzmann-ExactCollisionNetworkSpectralGapCriterion-20270101/paper.md. Angular-overlap comparison, two-species hard-potential weighted form and uniformly comparable-mass global network criterion. The present Maxwell sector reduction is proved independently of that paper's compact-mass Hermite tail argument.

[3] C. S. Wang Chang and G. E. Uhlenbeck, *On the propagation of sound in monatomic gases*, Project M999, Engineering Research Institute, University of Michigan, Ann Arbor, 1952, later reprinted as *The kinetic theory of gases*, Studies in Statistical Mechanics 5, 43–75 (1970). Classical one-species Maxwell spectral theory. Also Z. Alterman, K. Frankowski, and C. L. Pekeris, *Eigenvalues and eigenfunctions of the linearized Boltzmann collision operator for a Maxwell gas and for a gas of rigid spheres*, Astrophysical Journal Supplement Series 7, 291–331 (1962).

[4] I. Karlin, *Fock-space formulation of the Boltzmann collision operator for Maxwell molecules*, arXiv:2609.00040v1, https://arxiv.org/pdf/2609.00040v1 . Actual §7, Proposition 7.1 and Eqs. (7.18)–(7.24), give the classical single-species Hermite/harmonic eigenvalue by the zonal-polynomial evaluation. This is explicit immediate antecedent for the equal-mass scalar gain expressions; no priority for that spectral decomposition is asserted.

[5] A. V. Bobylev and I. M. Gamba, *Boltzmann equations for mixtures of Maxwell gases: exact solutions and power like tails*, arXiv:cond-mat/0608397v1, https://arxiv.org/pdf/cond-mat/0608397v1 . Actual mixture Maxwell model and nonlinear Fourier/self-similar solution antecedent.

[6] C. Sánchez Romero and V. Garzó, *High-Degree Collisional Moments of Inelastic Maxwell Mixtures—Application to the Homogeneous Cooling and Uniform Shear Flow States*, Entropy 25 (2023), 222, DOI 10.3390/e25020222, https://www.mdpi.com/1099-4300/25/2/222 . Actual Eq. (49) and Appendix B calculate low-order mixture collisional rates (including their elastic specializations); credited as antecedent to low-order matrix entries. The publisher's actual author line and Appendix B are checked.

Current broad searches of Maxwell mixture Sonine/Hermite spectra, degree-four gap reduction, massive/infinite-species gap and collision-network criteria reached the cited classical and recent primary sources, not the exact six-sector all-mass theorem above. The raw WRS/AIRR title-semantic and own broad registry checks likewise found no matching theorem. No novelty-certainty claim is made for the classical spectral block ingredients. Independent cold audit requested.
