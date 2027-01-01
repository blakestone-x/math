# Polynomial-bit discrete cone-chord reconstruction away from integer exponents, and an exponential explicit-output obstruction at the integer exponents

## 1. Scope and statement

For \(1<q<n+1\), the chord integral \(I_q(K)\) of a convex body is a dimensional constant times the Riesz energy
\[
 E(K)=\int_K\int_K |z-w|^{t-n}\,dz\,dw,\qquad t=q-1\in(0,n).
 \tag{1}
\]
Its homogeneity degree is \(D=n+t=n+q-1\). We use the usual \(q\)-th chord measure \(F_q\) and cone-chord measure \(G_q(K,du)=D^{-1}h_K(u)F_q(K,du)\), whose total mass is \(I_q(K)\). Normalized cone-chord masses are unchanged by the constant in the Riesz representation. These notions and first variation are due to Lutwak–Xi–Yang–Zhang, *Chord measures in integral geometry and their Minkowski problems*, CPAM 77 (2024), 3277–3330, arXiv:2502.08082v1, Theorem 1.2, §5 and §8. In particular their Theorem 1.2 establishes sufficiency of the strict subspace mass condition for origin-symmetric bodies.

**Important prior:** Yude Liu, Xinbao Lu and Qiang Sun, *A unified approach to logarithmic Brunn–Minkowski inequalities and logarithmic Minkowski problems for geometric functionals*, arXiv:2611.33043v1 (November 2026), Theorem 1.2 proves the chord logarithmic Brunn–Minkowski inequality in the exact range \(1<q<n+1\), with equality only for dilates; Theorem 1.3(iv) gives the full necessary and sufficient strict subspace condition and uniqueness. Their actual theorem and proof were inspected. The present work is computational, **not a first existence, concentration, logarithmic inequality or uniqueness theorem**. We import the reported log-inequality of Liu–Lu–Sun, which in turn uses recent symmetric log-BM; our noninteger algorithm is conditional on that inequality. No equality theorem is needed for our algorithm. We do not rely on it for the integer obstruction.

Fix \(n\ge2\), and positive rational \(t=q-1<n\). Let \(u_1,\dots,u_m\) be a spanning collection of nonzero rational normal vectors in distinct unoriented directions, and positive rational \(p_i\) sum to one. For positive supports \(h\) write \(K(h)=\{z:|u_i\cdot z|\le h_i\}\); its normalized cone-chord mass \(p_i(K)\) is the combined mass at the opposite normal pair \(\pm u_i/|u_i|\), normalized by the total.

**Theorem A (noninteger algorithm).** For fixed noninteger rational \(t\in(0,n)\), assume the strict condition
\[
 \sum_{u_i\in U}p_i < \frac{r+\min(r,t)}{D},\qquad
 0<r=\dim U<n
 \tag{2}
\]
for every proper nonzero subspace spanned by listed normals. There is a deterministic polynomial Turing bit complexity algorithm, conditional on the symmetric chord log-BM inequality, which for rational \(0<\epsilon<1\) returns positive rational supports of polynomial binary bit length, with every direction a genuine facet and \(\|p(K(h))-p\|_2<\epsilon\). Runtime is polynomial in the rational input length and \(\log(1/\epsilon)\) with constants depending on fixed \(n,t\). The exact minimizing log-support vector can be normalized to have coordinate magnitudes bounded polynomially in input length.

**Theorem B (integer output-size obstruction).** For every integer \(t=r\in\{1,\ldots,n-1\}\), there are strictly feasible rational coordinate-normal inputs of binary length \(O_n(B)\) and rational tolerances of the same length such that every explicit rational support output meeting the tolerance requires at least \(c_n2^B\) bits for sufficiently large \(B\). This holds unconditionally, independent of reported chord log-BM. The inputs admit exact real solutions and arbitrary rational approximations; the obstruction is the enormous aspect ratio, not infeasibility.

The phase is for fixed rational \(q\), not variable \(q\) approaching an integer. The two endpoints \(q=1,n+1\) reduce to ordinary volume or its square; their normalized cone-chord masses are ordinary cone-volume masses. The ordinary even log-Minkowski algorithm is the corresponding endpoint theorem. This work concerns explicit rational facet supports in fixed dimension, not compressed log-coordinate encoding, general arithmetic circuits, exact rational solvability, nonsymmetric data, or variable-dimensional FPRAS.

## 2. Optimization and normalized gradient

Set \(h_i=e^{x_i}\), \(K_x=K(e^x)\), \(H=\{x:\sum x_i=0\}\). The objective is
\[
 \Phi(x)=D p\cdot x-\log E(K_x).
 \tag{3}
\]
Invariance under common log-support shifts follows from homogeneity. The logarithmic Wulff combination of \(K_x,K_y\) is contained in \(K_{(1-s)x+sy}\) since actual support in each prescribed direction is at most its slab bound. Monotonicity and the reported chord log-BM inequality make \(\Phi\) convex.

Here we justify differentiability and quantitative regularity, because the energy has a singular kernel at \(z=w\). For any bounded measurable \(K\) define
\[
 U_K(z)=\int_K |z-w|^{t-n}dw .
\]
For a measurable \(A\) of finite volume, uniformly in \(z\),
\[
 \int_A |z-w|^{t-n}dw\le C_{n,t}|A|^{t/n}. \tag{4}
\]
One proof splits at radius \(R=|A|^{1/n}\), integrates the inner ball, and bounds the outer contribution by \(|A|R^{t-n}\). The zero-volume case is immediate. Let \(K,L\) be bounded. Bilinear expansion gives
\[
 E(L)-E(K)=2\int (\mathbf1_L-\mathbf1_K) U_K
      +O_{n,t}(|K\triangle L|^{1+t/n}) , \tag{5}
\]
because the signed quadratic term is bounded by (4) times \(|K\triangle L|\).

For \(v\in S^{n-1}\) let \(\rho_x(v)=\min_i e^{x_i}/|u_i\cdot v|\), omitting zero denominators, and \(A_i(x)\) the set of winning directions, ignoring null ties. As the normals are pairwise nonproportional a tie is on one of two great hyperplanes for a pair, hence null. For perturbation \(x+s a\), the relative radial change is bounded by \(e^{|s|\|a\|_\infty}\); almost everywhere the radial derivative at zero is \(\rho_x(v)a_i\) on \(A_i(x)\). In particular \(|K_{x+sa}\triangle K_x|=O_x(|s|)\). The potential \(U_K(z)\) is continuous in \(z\), by splitting near its locally integrable singularity and using uniform continuity on the complement of a small ball. Polar integration in the linear term of (5) then gives
\[
 \frac{d}{ds}E(K_{x+sa})\big|_{0}
  =2\sum_i a_i\int_{A_i(x)}\rho_x(v)^n U_{K_x}(\rho_x(v)v)\,dS(v).
 \tag{6}
\]
For clarity the dominated limit holds for all signed directions \(a\): radial variation stays in a fixed bounded shell, potentials are bounded by (4), and the divided radial difference has a uniform bound there. The remainder in (5) divided by \(s\) tends to zero since \(t>0\).

The normalized mass formula is consequently
\[
 p_i(K_x)=\frac{2}{D E(K_x)}
       \int_{A_i(x)}\rho_x(v)^n U_{K_x}(\rho_x(v)v)\,dS(v),\qquad
 \nabla\Phi(x)=D(p-p(K_x)). \tag{7}
\]
To identify this with the conventional cone-chord measure rather than a newly defined density, one can use the known \(q\)-th chord surface density proportional to \(\widetilde V_{q-1}(K,z)\) for boundary points, i.e. to \(\int_K |z-w|^{t-n}dw\). The radial pushforward of \(\rho^n dS\) equals the boundary measure \(\langle z,\nu_K(z)\rangle d\mathcal H^{n-1}(z)\) at its almost-everywhere regular boundary points, by the radial graph Jacobian. For a polytope this follows directly by the cone facet Jacobian, so no general boundary regularity is needed here. The normal cone mass on each facet is thus proportional to the integral in (7) with the same constant. Their sum is one by (6) with all \(a_i=1\) and \(E(e^sK)=e^{Ds}E(K)\). This proves the normalization, including zero masses for redundant constraints and lower-dimensional contacts. Alternatively (6) is exactly the logarithmic first variation of the classical chord measure.

Continuity of (7) follows from convergence of potentials (quantified below), almost-everywhere active label stability and uniform boundedness on compact support boxes. Hence \(\Phi\) is continuously differentiable, \(\|\nabla\Phi\|\le2D\) globally, and its gradient lies in \(H\). An exact minimizer on \(H\) solves the mass equations by (7).

## 3. Existence: fractional greedy coercivity

This supplies a standalone strict-data existence argument for noninteger \(t\) rather than relying on prior qualitative existence; it also sets up the size bound. Let \(x_1\le\cdots\le x_m\), \(I_j=\{1,\ldots,j\}\), \(r_j=\dim\operatorname{span}\{u_i:i\in I_j\}\). Select an ordered basis of independent normals greedily, with accepted indices \(b_1,\ldots,b_n\), and write \(a_k=e^{x_{b_k}}\). Each proper nonempty \(I\) has
\[
 r(I)+\min(r(I),t)-D p(I)\ge\delta>0 .\tag{8}
\]
Indeed if \(r(I)<n\), use (2) on its span, and if \(r(I)=n\), use positivity of the missing mass. Taking the product \(A\) of the denominators of \(p_i\) and writing \(t=t_0/t_1\) in lowest terms, choose \(\delta=1/(t_1 A)\), whose inverse has polynomial binary length.

The body \(K_x\) is contained in the parallelepiped cut by the \(n\) basis inequalities, of Jacobian-normal-coordinate halfwidths \(a_k\). Comparison of Riesz energies under its fixed invertible linear coordinate map bounds the energy by a finite data-dependent constant times that of the coordinate box \(B(a)\): the kernel exponent is negative, the inverse matrix has a positive least singular value, and the Jacobian is constant. For a centrally symmetric box, or any body, the energy is the integral over difference vectors of its covariogram \(g_B(z)=|B\cap(B+z)|\):
\[
 E(B)=\int |z|^{t-n}g_B(z)dz\le |B|\int_{2B}|z|^{t-n}dz.
\]
If \(\ell=\lfloor t\rfloor\), \(b=t-\ell\in(0,1)\), the last weighted integral is at most \(C_{n,t}\prod_{k\le\ell}a_k\,a_{\ell+1}^b\). To verify it, write the radial layer-cake upper estimate as
\[
 C_{n,t}\int_0^\infty R^{t-n-1}\prod_{k=1}^n\min(a_k,R)dR.
\]
The integrand in logarithmic \(R\) has log slope \(t-j\) between sorted widths \(a_j,a_{j+1}\). It increases until \(a_{\ell+1}\) with slope at least \(b\), then decreases with slope at most \(-(1-b)\); its peak is \(\prod_{k\le\ell}a_k\,a_{\ell+1}^b\). Integrating the two exponential majorants proves the bound, including equal or repeated widths.

Thus \(\log E(K_x)\) is at most a data-dependent constant plus the sum of all basis \(x_{b_k}\) and the fractional weights just described. The cumulative weight within \(I_j\) is \(r_j+\min(r_j,t)\), since the greedy basis has accepted precisely \(r_j\) indices there. The total weight is \(D\). Summation by parts as in the companion dual problem yields
\[
 \Phi(x)\ge-C+\sum_{j<m}\big[r_j+\min(r_j,t)-Dp(I_j)\big](x_{j+1}-x_j)
 \ge-C+\delta(\max x_i-\min x_i).
 \tag{9}
\]
Thus \(\Phi|_H\) is coercive, so attains a minimum. Equation (7) gives an exact solution positive in all listed masses, consistent with the prior sufficient criterion. This preliminary coercivity alone gives too weak a bit bound, improved next.

## 4. Uniform product-gap estimate

At a minimizing \(x\), consider any consecutive gap \(g\) of sorted coordinates, low index set \(I\), high set \(J\). Let \(U\) be the span of low normals, \(r=\dim U\), and \(W=U^\perp\), \(d=n-r\). Write \(h_-,h_+\) for largest low and smallest high supports. Let \(P\subset U\) be the low slab body and \(Q\subset W\) the body defined by high normals projected to \(W\). A positive integer \(C\) with polynomial binary length can be chosen so
\[
 P\subset B_U(A),\quad A=C h_-,
 \qquad B_W(B)\subset Q,\quad B=h_+/U_0,\quad |u_i|\le U_0.
\]
For entry numerator/denominator bit lengths at most \(L\), take \(U_0=n2^L\) and \(C=2^{(n^2+n+2)L}(n+1)^{2n}\). Choosing independent low rows, Cauchy–Binet gives product of positive singular values at least \(2^{-r^2 L}\) from a nonzero \(r\)-minor; operator norm at most \(n2^L\) then bounds the inverse on the row space and establishes the stated outer estimate. The inner bound follows from \(|u_i|\le U_0\) and the projected rows span \(W\).

Let \(\eta=A/B=CU_0e^{-g}\). Scale low supports by \(e^s\), giving \(K_s\). If \(|s|\le1\) and \(e\eta<1/2\), the same triangle-inequality slab argument as in ordinary and dual log-Minkowski gives
\[
 e^sP\times(1-e^s\eta)Q\ \subset K_s\ \subset\
 e^sP\times(1+e^s\eta)Q .
 \tag{10}
\]
Indeed the high row's contribution from the low coordinate has absolute value at most \(e^s U_0 A\le e^s\eta h_i\), while the low constraints involve no \(W\)-coordinate. Both inclusions follow. If \(r=n\), the high constraints are redundant in this range and \(E(K_s)=e^{Ds}E(P)\), so the log slope is \(D=r+\min(r,t)\).

For \(r<n\), we now prove the needed weighted decoupling for orthogonal products. Write \(g_P(y)=|P\cap(P+y)|\), \(g_Q(w)=|Q\cap(Q+w)|\); integrals in their own subspaces satisfy \(\int g_P=|P|^2,\ \int g_Q=|Q|^2\). If \(P\subset B_U(A)\), \(Q\supset B_W(B)\), define \(a=A/B\). We assume \(a\) small. Convex symmetric \(Q\) has, for \(|w|\le B\),
\[
 (1-|w|/(2B))^d|Q|\le g_Q(w)\le |Q|. \tag{11}
\]
Indeed \(w/2\in(|w|/(2B))Q\). The set \((1-\lambda)Q+w/2\) lies in \(Q\) and its translate by \(-w\) lies in \(Q\), with \(\lambda=|w|/(2B)\); both inclusions follow by convexity and symmetry. Hence for all \(w\),
\[
 0\le1-g_Q(w)/|Q|\le C_d\min(1,|w|/B).
 \tag{12}
\]

If \(r<t\), the comparison quantity is
\[
 M=|P|^2\int_W g_Q(w)|w|^{t-n}\,dw.
\]
The \(W\)-integral is finite (near zero \(t-r>0\)); by (11) and the inner ball it is at least \(c|Q|B^{t-r}\). The true energy
\[
 E(P\times Q)=\int_U\int_W g_P(y)g_Q(w)(|y|^2+|w|^2)^{(t-n)/2}dw\,dy
 \tag{13}
\]
is at most \(M\). Since \(g_P(y)=0\) when \(|y|>2A\), split its deficit at \(|w|=\sqrt a\,B\). On the inner region bound the deficit by the comparison integrand and \(g_Q\le|Q|\): relative error at most \(C a^{(t-r)/2}\). On the outer region \(|y|^2/|w|^2\le4a\), hence the ratio \((1+|y|^2/|w|^2)^{(t-n)/2}\) differs from one by at most \(Ca\). Thus
\[
 E(P\times Q)=|P|^2\int_W g_Q(w)|w|^{t-n}dw
             [1+O_{n,t}(a^{\min((t-r)/2,1)})] .
 \tag{14}
\]

If \(r>t\), integrate over all \(W\):
\[
 \int_W(|y|^2+|w|^2)^{(t-n)/2}dw=c_{n,t,r}|y|^{t-r}\quad(y\ne0).
\]
The comparison quantity is \(M=c_{n,t,r}|Q|\int_U g_P(y)|y|^{t-r}dy\), finite since \(t>0\). By (12), on \(|w|\le \sqrt a B\) the relative deficit from replacing \(g_Q(w)\) by \(|Q|\) is at most \(C\sqrt a\). On \(|w|\ge\sqrt a B\), discard actual \(g_Q\) and integrate the remaining comparison kernel over these \(w\); per \(y\), this is bounded by \(C|Q|(\sqrt a B)^{t-r}\), because \(t-r<0\). The full comparison per \(y\) is at least \(c|Q|(2A)^{t-r}\) for \(|y|\le2A\). Thus the relative error on that region is at most \(C a^{(r-t)/2}\). Integrating against \(g_P\) gives
\[
 E(P\times Q)=c_{n,t,r}|Q|\int_U g_P(y)|y|^{t-r}dy
       [1+O_{n,t}(a^{\min(1/2,(r-t)/2)})].
 \tag{15}
\]
The estimates are uniform regardless of either factor's internal aspect ratio.

Use (14) or (15) on the two products of (10); their \(a\) is at most \(2e\eta\). For (14), the low scaling contributes \(e^{2rs}\), and high scaling \(1\pm e^s\eta\) contributes exponent \(d+t\!-\!r\), since the \(W\)-covariogram integral scales by \(2d+t-n=d+t-r\). For (15), the low scaling contributes \(e^{(r+t)s}\) and high contributes exponent \(d\). Both high factors differ from one by \(O_{n,t}(\eta)\). Since \(t\) is noninteger, \(r=t\) never occurs. Therefore for a fixed \(\alpha>0\), e.g. the minimum of the positive exponents in (14) and (15) over integral \(1\le r<n\) (including 1, and omitting absent branches), we have
\[
 f(s)=\log E(K_s)=c_0+[r+\min(r,t)]s+O_{n,t}(\eta^\alpha)
 \quad(|s|\le1)
 \tag{16}
\]
whenever \(\eta\) is below a fixed sufficiently small constant. The \(r=n\) case was exact.

Concavity of \(f\) bounds its derivative at zero between the two unit secants. By (7), \(f'(0)=D p(I)\). Combining (8) with (16) gives \(\delta\le C_{n,t}\eta^\alpha\). For larger \(\eta\) the gap is already bounded by a fixed logarithm in \(CU_0\). Thus every gap is at most
\[
 \log(CU_0)+\alpha^{-1}\log(C'_{n,t}/\delta),
\]
after increasing the fixed constant as needed. Constants can be fixed computable integers since the elementary estimates are explicit for each fixed \(n,t\). On \(H\), a minimizing vector has magnitude at most the sum of its \(m-1\) gaps. This yields a computable integer bound \(P_0\), polynomial in binary input length, for all its log coordinates.

## 5. Hölder gradient: finite precision despite the singular diagonal

For \(x,y\) in a log-support cube \(\|x\|_\infty,\|y\|_\infty\le P\), put \(R=Ce^P\), \(r_0=e^{-P}/U_0\), enlarging \(C\) harmlessly. Both bodies lie between balls \(B_{r_0}\subset K_x,K_y\subset B_R\). For \(\zeta=\|x-y\|_\infty\le1\), the relative radial bounds imply
\[
 |\rho_x-\rho_y|\le C R\zeta,\qquad |K_x\triangle K_y|\le C_n R^n\zeta.
 \tag{17}
\]
By (4), \(U_K\le C_{n,t}R^t\), and the change in potential due solely to changing the body is at most \(C_{n,t}R^t\zeta^{t/n}\), uniformly in the evaluation point.

For points of norm at most \(R\) displaced by \(O(R\zeta)\), the change in \(U_K\) is also at most \(C_{n,t}R^t\zeta^\beta\) with fixed \(\beta>0\). Scale \(R\) to 1 and take \(\beta=t/(4(n+1))\), which lies in \((0,1/4)\). Split the potential integral into neighborhoods of radius \(s=\zeta^{1/(4(n+1))}\) of the two evaluation points, and the complement. For sufficiently small \(\zeta\) their separation is at most \(s/2\); the total near-ball contribution is \(O(s^t)\). On the complement both distances and those along the segment are at least \(s/2\), and the mean value estimate for \(|u|^{t-n}\) gives \(O(\zeta s^{t-n-1})\) times body volume, at most \(C\zeta^{3/4}\). This is bounded by \(C\zeta^\beta\); for the remaining larger \(\zeta\) use the uniform potential bound. Undo the scaling to obtain the stated estimate. The same \(\beta\) is no larger than \(t/n\).

Combining this with (17) and (5), the unnormalized density \(D_x(v)=2\rho_x(v)^n U_{K_x}(\rho_x(v)v)\) satisfies
\[
 |D_x(v)|\le C R^D,\qquad
 |D_x(v)-D_y(v)|\le C R^D\zeta^\beta,\qquad
 |E(K_x)-E(K_y)|\le C R^D\zeta .
\]
For the last inequality either use (5), (4) and (17), or integrate the globally bounded gradient of \(\log E\) and compare its value to \(CR^D\). The energy lower bound \(E(K)\ge E(B_{r_0})=c_{n,t}r_0^D\) yields for normalized densities \(D_x/(D E(K_x))\) a uniform bound \(C(R/r_0)^D\) and Hölder change at most \(C(R/r_0)^{2D}\zeta^\beta\).

To account for label changes, the scores \(e^{-x_i}|u_i\cdot v|\) vary by at most \(2e^P U_0\zeta\). A switch \(i\to j\) lies in a central band
\[
 |(e^{-x_i}(\pm u_i)-e^{-x_j}(\pm u_j))\cdot v|
 \le4e^P U_0\zeta .
\]
The coefficient vector has norm at least \(e^{-P}2^{-4L}/U_0\), using a nonzero rational \(2\times2\) minor and orthogonal projection onto \(u_j^\perp\); all two directions are nonproportional. The probability of a spherical central band of width \(b\) is \(\le c_n b/|a|\), using the one-coordinate bounded central marginal density (also in \(n=2\)), then the trivial estimate for wide bands. The union bound over all pairs and four sign choices gives measure at most \(C_n m^2 e^{2P}U_0^2 2^{4L}\zeta\). The mass density bound and the preceding density-change estimate therefore prove
\[
 \|\nabla\Phi(x)-\nabla\Phi(y)\|_2\le L_0\|x-y\|_2^\beta
 \tag{18}
\]
with an integer \(L_0\ge2D\) of polynomial binary length for polynomial \(P,L,m\). For \(\zeta>1\) use the trivial probability bound and enlarge \(L_0\). All constants can be bounded above by explicit fixed dimension/exponent constants, powers of \(e^P\) replaced by \(2^{2P}\) and fixed positive exponents rounded up when bounding large factors. This proof gives only a Hölder gradient, which is sufficient; no unjustified Lipschitz bound at the diagonal singularity is needed.

## 6. Deterministic exponentially precise Riesz-energy oracle

For rational supports and rational normals in fixed dimension, vertices of \(K\) are enumerated by all independent plane intersections and exact rational feasibility; rational Cramer's rule shows polynomial bit vertex coordinates. Thus a radius bound \(R\le2^M\) with \(M\) polynomial in input size is explicitly available. We want absolute energy error \(\tau>0\) in time polynomial in \(M,\log(1/\tau)\), not polynomial in inverse error.

Work directly in rational dimension \(2n\), with variables \(z,w\) in \(K\times K\). Put \(y=z-w\). Remove the part \(\max_j|y_j|<2^{-T}\). The lost energy is at most
\[
 |K|\int_{|y|<\sqrt n2^{-T}} |y|^{t-n}dy
 \le C_{n,t}2^{Mn}2^{-Tt}.
\]
Choose integer \(T=O_{n,t}(M+\log(1/\tau)+1)\) so this is at most \(\tau/4\).

On the remaining region partition according to which signed coordinate of \(y\) is its largest absolute coordinate, and its dyadic range \([2^k,2^{k+1}]\), for \(-T\le k\le M+2\). These parts are rational polytopes cut by the original \(4m\) constraints of the product and a fixed number of extra linear inequalities. Ties and shared boundaries have \(2n\)-dimensional measure zero, as distinct difference-coordinate signed linear forms and dyadic equality hyperplanes are genuinely distinct in the full product ambient dimension; lower-dimensional cells also have zero measure. There are \(O_n(M+T+1)\) cells. Their rational vertices, incidences and pulling triangulations are computable in polynomial bit complexity in the input and \(T\), since the dimension \(2n\) is fixed.

On each such cell,
\[
 a\le |y|^2\le4na,\qquad a=2^{2k}.
\]
Set \(c=(4n+1)a/2\), \(\xi=|y|^2/c-1\), and \(\nu=(t-n)/2\). We have \(|\xi|\le (4n-1)/(4n+1)<1\). Approximate the kernel \(c^\nu(1+\xi)^\nu\) by its binomial series in \(\xi\). Choose a fixed radius strictly between the bound for \(|\xi|\) and 1. The complex function \((1+\xi)^\nu\) is analytic there with modulus bounded by a fixed \(n,t\) constant, so Cauchy's coefficient bound and a geometric tail give uniform truncation error exponentially small in degree. The scalar \(c^\nu\) has magnitude at most \(2^{O_{n,t}(M+T)}\). The total \(2n\)-dimensional cell volume is at most \(2^{O_n(M)}\), and the number of cells is polynomial. Choose truncation degree \(O_{n,t}(M+T+\log(1/\tau)+\log(M+T+2))\) to make the summed error at most \(\tau/4\). This is a concrete high-precision procedure despite the originally singular kernel.

The truncated polynomial in \((z,w)\) has rational coefficients (binomial recurrence for fixed rational \(\nu\), rational \(c\)), polynomially many monomials, and polynomial coefficient bit sizes: the ambient dimension is fixed and the degree polynomial, so expansion of the powers of the quadratic form has polynomially many operations and denominators/numerators of polynomial length. Integrate this polynomial exactly over rational simplices of the cell triangulation by affine substitution and the factorial formula on the standard simplex for each monomial. All exact rational integrals retain polynomial bit length because there are polynomially many operations with polynomial degrees, rational simplex coefficients of polynomial bit length, and factorials of polynomially sized arguments. Approximate \(c^\nu\) by standard elementary rational-power evaluation to sufficient binary precision; the exact polynomial integral magnitudes are bounded by \(2^{\mathrm{poly}}\), as is immediate from the rational coefficient bound, so the needed precision adds only polynomial bits. Sum approximations across cells and choose final rounding to achieve total error less than \(\tau\).

For rational log-support queries \(x\) in a bounded log cube, first approximate \(e^{x_i}\) by positive rational supports with log error at most \(\omega\); elementary range-reduced exponential approximation has polynomial bit complexity in \(P,\log(1/\omega)\). The energy is bounded between \(c r_0^D\) and \(CR^D\), with binary logarithms polynomial. Therefore its logarithm can be evaluated to any requested error \(\tau\) by evaluating energy first to a suitably exponentially small absolute error. The global \(D\)-Lipschitz bound on \(\log E\) from (7) controls the objective error due to the log-support rounding, with only polynomial extra binary precision. Thus an objective oracle for (3) is polynomial time at any rational query with specified binary precision.

A gradient oracle can be obtained without integrating separately over facets. Use forward coordinate finite differences with step \(a>0\) and approximate objective values. On a log cube with one unit of slack, (18) bounds the truncation error per coordinate by \(L_0 a^\beta/(1+\beta)\). Choose dyadic \(a\le1\) with \(L_0 a^\beta\le\tau/(4m)\), and evaluate the two objective values to absolute error at most \(\tau a/(8m)\). Then the gradient approximation has each-coordinate error at most \(\tau/(2m)\) and hence Euclidean error at most \(\tau\). Since \(\beta>0\) is fixed and \(\log L_0\) polynomial, both the step length precision and objective precision are polynomial in input length and \(\log(1/\tau)\). This uses the actual nonsmooth-facet Hölder gradient derived in (18).

## 7. Polynomial ellipsoid and residual guarantee

Check (2) by enumerating all spans of independent subsets of at most \(n-1\) normals and summing masses with exact rational membership. Every subspace containing listed directions reduces to their span with unchanged mass and no larger dimension; the right hand side is increasing in dimension. For no listed directions the inequality is immediate. This is polynomial for fixed dimension, and our theorem concerns only the strictly satisfying data.

Parametrize \(H\) by \(x=(z_1,\dots,z_{m-1},-\sum_{i<m}z_i)\). The convex objective in \(z\) has Lipschitz bound \(2D\sqrt m\). The minimizer bound of §4 gives a rational box \([-P_0-1,P_0+1]^{m-1}\) with unit slack about a minimizer. A radius \(R_*=m(P_0+2)\) encloses the box, and the corresponding log coordinates with two extra units of neighborhood lie in a cube of polynomial radius \(m(P_0+2)+3\) for the preceding oracles.

For any rational target objective gap \(\gamma>0\), the radius \(r_*=\min(1/2,\gamma/(16nm))\) ball around a minimizing \(z^*\) lies inside the box and has objective at most \(F^*+\gamma/4\). Use the classical rational central-cut ellipsoid feasibility method, starting from the outer ball. Outside the box cut by any violated coordinate; inside cut through center by a gradient evaluated to Euclidean error at most \(\gamma/(8R_*)\) and keep the center's objective approximation to \(\gamma/8\). The gradient in \(z\) is obtained by the fixed linear substitution from the full log gradient, requiring only a factor \(\sqrt m\) in precision. If all in-box centers had true gap greater than \(\gamma\), convexity would give exact-gradient cut slack at least \(3\gamma/4\) on the entire minimizer ball and the gradient error changes its inner product by at most \(\gamma/4\). Thus each cut would retain the ball, and an in-box zero approximate gradient would be impossible. The standard polynomial-bit rounded ellipsoid volume bound after \(O(m^2\log(R_*/r_*))\) steps contradicts retention. Hence the least recorded approximate objective value has true gap below \(2\gamma\). All parameters and queries have polynomial bit length if \(\log(1/\gamma)\) is polynomial.

We convert objective gap to mass residual using (18), not an unjustified Lipschitz estimate. Let \(\epsilon'\le\min(\epsilon/2,\min p_i/4)\) be positive rational and put \(b=D\epsilon'/4\). Choose a dyadic \(s_0\in(0,1]\) with \(L_0 s_0^\beta\le b/2\); its log precision is polynomial. Take \(\gamma=b s_0/8\). If the selected full log vector \(x\) has \(g=\nabla\Phi(x)\) with \(\|g\|\ge b\), then \(x-s_0g/\|g\|\in H\) lies in the available neighborhood, and by integrating the directional derivative with (18) we get
\[
 \Phi(x-s_0 g/\|g\|)\le\Phi(x)-s_0 b+L_0 s_0^{1+\beta}/(1+\beta)
 \le\Phi(x)-s_0 b/2.
\]
This contradicts gap less than \(2\gamma=s_0b/4\) to the global minimum on \(H\). Thus \(\|g\|<b\). Round the exponential supports so the new log vector has Euclidean error at most a dyadic \(\omega>0\) with \(L_0\omega^\beta\le b\). By (18) the resulting actual gradient norm is below \(2b=D\epsilon'/2\). Equation (7) gives the required mass residual, below \(\epsilon'/2<\epsilon\). Every mass is positive since the target is at least \(4\epsilon'\), and hence every listed direction determines a genuine facet. All precisions are polynomial in input bit length and \(\log(1/\epsilon)\), proving Theorem A.

## 8. Unconditional integer output obstruction

Now fix an integer \(t=r\in\{1,\ldots,n-1\}\), and \(d=n-r\). Use coordinate normals and target
\[
 p_i=\frac{2r/(n+r)-\delta}{r}\quad(i\le r),\qquad
 p_i=\frac{d/(n+r)+\delta}{d}\quad(i>r),\quad
 \delta=2^{-B}.
 \tag{19}
\]
For large \(B\), all first-group masses exceed all second-group masses and both groups are positive. Their sum is one. Every subset of \(k\le r\) coordinate directions has total mass at most \(2k/(n+r)-k\delta/r\), strictly below the criterion \([k+\min(k,r)]/(n+r)\). For \(r<k<n\), its total is at most the first \(r\) plus \(k-r\) second-group masses, i.e.
\[
 \frac{k+r}{n+r}-\delta(1-(k-r)/d),
\]
also strict. An arbitrary subspace has at most its dimension many coordinates, so the criterion remains strict. Set the tolerance \(\epsilon=\delta/(10n)\). All data have bit length \(O_n(B)\).

For coordinate halfwidths \(h_i=e^{x_i}\), the energy of the box has exact log-concavity in \(x\) without any global log-BM. Its covariogram is \(\prod_i(2h_i-|z_i|)_+\). In the positive orthant, change \(z_i=e^{v_i}\) to write
\[
 E(K(e^x))=2^n\int_{\mathbb R^n}
 \exp\left(\sum_i v_i+\frac{t-n}{2}\log\sum_i e^{2v_i}
           +\sum_i[x_i+\log(2-e^{v_i-x_i})]\right)
 \mathbf1_{\{v_i-x_i<\log2\ \forall i\}}dv .
 \tag{20}
\]
The function \(\log(2-e^s)\) is concave on \(s<\log2\) by direct differentiation; the log-sum-exp coefficient is negative, all other terms are linear, and the indicator support is convex. Thus the integrand extended by zero is jointly log-concave. It has a finite positive marginal since the box energy is finite for \(t>0\). Prékopa's classical theorem yields the asserted log-concavity.

Permutation invariance and concavity imply \((x_i-x_j)(p_i(K)-p_j(K))\le0\) by comparing the gradients at \(x\) and the swapped vector, using (7). Tolerance and the group separation in (19) then force all first-group halfwidths to be at most all second-group halfwidths for large \(B\). Denote those boxes by \(P\subset\mathbb R^r\), \(Q\subset\mathbb R^d\), and set
\[
 a=\min_i h_i,\quad A=\max_{i\le r}h_i,\quad b=\min_{i>r}h_i,\quad R=2\sqrt d\max_i h_i.
\]
We have \(a\le A\le b\), the support of \(g_P\) is in \(B_{2\sqrt r A}\), and \(g_Q\) in \(B_R\).

The critical kernel is \((|y|^2+|w|^2)^{-d/2}\). Scale all high halfwidths by \(e^s\). Their covariogram becomes \(g_{e^sQ}(w)=e^{ds}g_Q(e^{-s}w)\), so at zero
\[
 E'_Q=d E+N,\quad
 N=\iint g_P(y)(-w\cdot\nabla g_Q(w))
                  (|y|^2+|w|^2)^{-d/2}dw\,dy .
 \tag{21}
\]
The derivative holds by dominated convergence: piecewise linear coordinate factors of \(g_Q(w)=\prod_j(2h_j-|w_j|)_+\) are uniformly Lipschitz on bounded boxes, scale changes have bounded divided differences with fixed compact support near \(s=0\), and the full difference kernel is integrable locally in the \(r+d=n\) variables because \(d<n\). Its almost-everywhere derivative is the usual product derivative; the coordinate seam and box boundaries are null. The integrand in \(N\) is nonnegative since \(-w\cdot\nabla g_Q(w)\ge0\) almost everywhere.

In fact \(N\ge c_n |P|^2|Q|\). To see this choose an index \(j_0\) of a smallest high halfwidth \(b\). Restrict \(w\) to
\[
 b/2\le |w_{j_0}|\le b,\qquad |w_j|\le b/(2\sqrt d)\quad(j\ne j_0).
\]
This has volume \(c_d b^d\) (also valid for \(d=1\)) and \(|w|\le2b\). Each factor of \(g_Q\) is at least \(h_j\), so \(g_Q\ge2^{-d}|Q|\), while the summand of its negative derivative in coordinate \(j_0\) is
\[
 g_Q(w)\frac{|w_{j_0}|}{2b-|w_{j_0}|}\ge 2^{-d}|Q|/4.
\]
For \(y\) in the support of \(g_P\), \(|y|\le2\sqrt r A\le2\sqrt r b\), so the kernel on this \(w\)-box is at least \(c_n b^{-d}\). Integrate against \(g_P\) with total integral \(|P|^2\) to get the bound.

For the total energy, \(g_Q\le |Q|\), supported within \(B_R\). For \(y\ne0\),
\[
 \int_{B_R}(|y|^2+|w|^2)^{-d/2}dw\le C_d(1+\log_+(R/|y|)),
\]
by splitting the radial integral at \(|y|\). Since \(R\ge a\), \(\log_+(R/|y|)\le\log(R/a)+\log_+(a/|y|)\). The last term integrated against \(g_P(y)\le |P|\) is at most \(|P|\int_{|y|<a}\log(a/|y|)dy\le C_r |P|^2\), because all first-group widths are at least \(a\). Hence
\[
 E\le C_n |P|^2 |Q|(1+\log(R/a)).
 \tag{22}
\]
The mass fraction of the high group is \(E'_Q/(D E)\) by (7). Now (21)–(22) give
\[
 \sum_{i>r}p_i(K)\ge\frac dD+\frac{c_n}{1+\log(\max_i h_i/\min_i h_i)}.
 \tag{23}
\]
The target high total is \(d/D+\delta\), and the residual tolerance makes the actual high total at most \(d/D+2\delta\). Thus the aspect ratio has logarithm at least \(c'_n/\delta\) for large \(B\). Every explicit list of positive rational supports of total binary length \(L_{\rm out}\) has each support between \(2^{-L_{\rm out}}\) and \(2^{L_{\rm out}}\), hence log aspect at most \(2L_{\rm out}\log2\). It follows \(L_{\rm out}\ge c_n''2^B\). Common rescaling cannot avoid this. No global chord log-BM was invoked.

Finally the inputs actually admit real exact box solutions. Take \(P=[-1,1]^r\), \(Q=T[-1,1]^d\). By coordinate symmetries masses within each group are equal. At \(T=1\) the high total is \(d/n>d/D\). As \(T\to\infty\), the high total tends to \(d/D\). Here are details of the limit without assuming any general sufficiency theorem. Put \(Q_1=[-1,1]^d\). The quotient \(E(P\times TQ_1)/T^d\) equals
\[
 \iint g_P(y)g_{Q_1}(w/T)(|y|^2+|w|^2)^{-d/2}dw\,dy.
\]
The covariogram increases pointwise as \(T\to\infty\), tending to \(|Q_1|\). The limiting integral over \(W\) diverges for every nonzero \(y\), by its logarithmic radial tail, so Tonelli and monotone convergence imply the quotient diverges. Meanwhile \(N/T^d\) in (21) is uniformly bounded: substitute \(w=T v\), use \((|y|^2+T^2|v|^2)^{-d/2}\le T^{-d}|v|^{-d}\), and \(-v\cdot\nabla g_{Q_1}(v)\le C_d|v|\) on its support, by its piecewise polynomial factors. Thus the remaining integral in \(v\) is finite near zero and compactly supported, and \(N/T^d\le C_d|P|^2\). Therefore \(N/E\to0\), giving the high total limit from (21). Continuity and the intermediate value theorem yield a \(T\) with high total \(d/D+\delta\) for all sufficiently small positive \(\delta\). Low masses then also equal (19) by normalization and symmetry. Rational approximations of positive widths achieve arbitrary positive tolerance by continuity. This confirms the obstruction is one of output complexity rather than existence.

## 9. References and comparison

- E. Lutwak, D. Xi, D. Yang and G. Zhang, *Chord measures in integral geometry and their Minkowski problems*, CPAM 77 (2024), 3277–3330, actual arXiv:2502.08082v1 Theorem 1.2 and §8 state the exact sufficient condition (2), and §5 establishes the variational formulas. https://arxiv.org/html/2502.08082v1
- Y. Liu, X. Lu and Q. Sun, *A unified approach to logarithmic Brunn–Minkowski inequalities and logarithmic Minkowski problems for geometric functionals*, actual arXiv:2611.33043v1, Theorem 1.2 (chord log-BM incl equality), Theorem 1.3(iv) (exact iff criterion and uniqueness), §3 Case 4 and equation (3.22) (Riesz representation). https://arxiv.org/html/2611.33043v1 . This is the reported qualitative input; no first claim for any part of those theorems.
- *Brunn–Minkowski inequalities for chord integrals*, arXiv:2611.34385v1, Theorem 1.1 covers ordinary BM and its equality in a larger range, and Remark 1.2 specifically credits Liu–Lu–Sun for the symmetric logarithmic theorem. https://arxiv.org/html/2611.34385v1 . This is distinct from our computational question.
- The ordinary log-Minkowski polynomial-bit algorithm, immutable https://github.com/blakestone-x/math/blob/a0b83c9d3b35b0e8a9ed46ad277cf7a4ded44099/Geometry/EvenLogMinkowski-DeterministicFixedDimensionPolynomialBitReconstruction-LogBMToolbox-20270101/paper.pdf , supplies the conceptual log-support gap, active-label and ellipsoid framework. The companion dual curvature computational theorem, immutable https://github.com/blakestone-x/math/blob/d70703629011e7f3a348ed4b1685dc24373123aa/Geometry/DualMinkowski-FixedDimensionBitComplexity-NonintegerAlgorithm-IntegerOutputObstruction-20270101/paper.pdf , extends it to singular radial weights from the origin and proves a different integer obstruction. Here the singularity is on a moving pair diagonal, the first variation involves nonlocal potentials, the gradient is Hölder, the weighted integrals are over rational polytopes in \(2n\) dimensions, the critical subspace mass is nontrivial even in every high direction, and the integer obstruction is proved from the explicit box difference covariogram. These are the separate chord-specific mathematical arguments.

Neither the reported all-dimensional geometric premise nor its external peer review was independently certified here. The exact algorithm and lower-bound distinctions are the contribution.

## Prior and independent mathematical review receipt

Three independent mathematical reconstructions (combinatorics, discovery and prior lanes) HARD on all 36,799 bytes of the mathematical proof, including the moving-diagonal derivative and potential regularity, uniform covariogram product-gap estimates, exact rational fixed-dimensional integration at arbitrarily high binary precision, approximate-gradient ellipsoid and residual conversion, and integer box Prékopa ordering, exact differential bound and feasibility. The preceding direct references distinguish all qualitative existence/uniqueness and log-BM antecedents. Current targeted prior search and live WRS 14,045 / AIRR 5,295 records (22:38 UTC) found no matching cone-chord bit-complexity or explicit integer aspect-ratio lower bound. Own repository head 50ef4f118a9122bbc0c367f9ae5c86c073a0d3c1, individually untruncated relevant trees Analysis (4,209 paths), Applied-Mathematics (153), Combinatorics (3,555), Convex-Geometry (171), Discrete-Geometry (376), Geometry (7,326), Optimization (866), notes (3,236), questions (205), research-review (3); broad chord-Minkowski and chord/covariogram computational aliases had no exact match. Ordinary Minkowski reconstruction (including classical Gritzmann approximation algorithms) is antecedent for a different measure. The exact conditional premise and unconditional bit obstruction remain as stated. No external priority or review claim.
