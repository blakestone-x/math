# The small-area law of the Palm-typical Ginibre–Voronoi cell: ninth-power repulsion and a uniform Poisson crossover

Blake Stone — January 1, 2027

## Abstract

We compute the exact leading small-area asymptotic of the typical planar Ginibre–Voronoi cell, including an explicit finite positive integral for its coefficient and a limiting triangular shape distribution. At fixed Ginibre intensity \(1/\pi\), the probability of area at most \(v\) is asymptotic to a constant times \(v^9\), in contrast to the cubic law for Poisson–Voronoi cells. More generally we prove a single asymptotic valid uniformly for the independently thinned, intensity-restored Ginibre family, including arbitrary simultaneous variation of the area threshold and the thinning parameter. The coefficient is a strictly increasing function of their ratio and joins the repulsive and Poisson regimes. Quantitative total-variation estimates hold for the scaled triangular cell and its defining nuclei. The essential geometric estimate controls cells whose small area is achieved by an anomalously large circumradius: two neighboring nuclei must be close and nearly antiparallel, and the resulting angular penalty combines with the Ginibre Vandermonde repulsion to give an integrable tail. Goldman's exact Palm and cell formulas and the classical Poisson small-cell theory are the antecedents.

## 1. Model and theorem

Write \(\mathbb C=\mathbb R^2\) with Lebesgue area measure and real scalar product \(\langle z,w\rangle=\Re(z\bar w)\). The standard infinite Ginibre determinantal process \(X\) has intensity \(1/\pi\) and kernel
\[
 K(z,w)=\pi^{-1}\exp\{z\bar w-(|z|^2+|w|^2)/2\}.
\]
Its reduced Palm process at the origin has kernel
\(K^0(z,w)=\pi^{-1}e^{-(|z|^2+|w|^2)/2}(e^{z\bar w}-1)\). This is explicitly the kernel (2) of Goldman [G10], who also derived exact integral formulas for the typical cell (his §5, in particular (55) and (58)). In this note the typical cell means the cell of the origin under the Palm law, not the area-biased cell covering a uniformly chosen location.

For \(0<\beta\le1\), independently retain each point of \(X\) with probability \(\beta\), and multiply all retained coordinates by \(\sqrt\beta\). Denote the new stationary determinantal process by \(X_\beta\); its intensity remains \(1/\pi\). This is the usual thinned-and-rescaled Ginibre family, with the convention explicitly fixed here. Its reduced Palm kernel is
\[
 K_\beta^0(z,w)=\frac1\pi
 e^{-(|z|^2+|w|^2)/(2\beta)}(e^{z\bar w/\beta}-1).
 \tag{1}
\]
Indeed thinning multiplies correlation intensities by \(\beta^m\), and the linear change of area coordinates contributes the inverse factor \(\beta^{-m}\). The reduced Palm identity is obtained by taking the Schur complement at the distinguished point zero in the determinant for \(m+1\) points. These are standard determinantal process facts. In particular, if \(Y_\beta\) denotes the reduced Palm process, its factorial intensities are determinants of (1). Put
\[
 Z_\beta=\bigcap_{p\in Y_\beta}H(p),
 \qquad H(p)=\{x:\langle x,p\rangle\le |p|^2/2\},
 \qquad A_\beta=|Z_\beta|,\quad R_\beta=\sup_{x\in Z_\beta}|x|.
\]
We will prove below that these are a.s. bounded convex polygons containing a neighborhood of the origin.

For ordered triples \(\mathbf u=(u_1,u_2,u_3)\in\mathbb C^3\), define
\[
 T(\mathbf u)=\bigcap_{i=1}^3 H(u_i),\qquad
 \mathcal T=\{\mathbf u:T(\mathbf u)\text{ is a bounded triangle of positive area at most }1,
                    \ 0\in\operatorname{int}T(\mathbf u)\}.
\]
Triangles are regarded as closed convex sets. All three halfspaces are then active except for null degeneracies (which can be excluded from the definition). Define
\[
 \mathcal K_t(u,w)=\pi^{-1}e^{-t(|u|^2+|w|^2)/2}(e^{t u\bar w}-1),\quad t>0,
 \qquad D_t(\mathbf u)=\det[\mathcal K_t(u_i,u_j)]_{i,j=1}^3,
\]
\[
 c(t)=\frac16\int_{\mathcal T}D_t(\mathbf u)\,d\mathbf u,\qquad
 \Delta_0(\mathbf u)=\prod_{i=1}^3u_i\prod_{1\le i<j\le3}(u_j-u_i),
\quad
 c_G=\frac1{72\pi^3}\int_{\mathcal T}|\Delta_0(\mathbf u)|^2\,d\mathbf u,
\quad c_P=\frac1{6\pi^3}\int_{\mathcal T}d\mathbf u .
 \tag{2}
\]
Here \(d\mathbf u\) is six-dimensional Lebesgue measure. The first coefficient has the \(3!\) unordered-triple normalization; \(72=3!\,1!\,2!\,3!\).

**Theorem 1.** All integrals in (2) are finite and strictly positive. Uniformly for every \(0<\beta\le1\), as \(v\downarrow0\),
\[
 \Pr(A_\beta\le v)=v^3 c(v/\beta)\bigl(1+O(v^{1/8})\bigr).
 \tag{3}
\]
The implied constant is absolute. The crossover coefficient is strictly increasing in \(t\), with
\[
 c(t)\asymp\min(t^6,1),\qquad
 c(t)=c_Gt^6(1+O(t^{2/3}))\quad(t\downarrow0),\qquad
 c(t)=c_P+O(t^{-1/2})\quad(t\to\infty).
 \tag{4}
\]
In particular, for any fixed \(\beta>0\),
\[
 \Pr(A_\beta\le v)=c_G\beta^{-6}v^9(1+O_\beta(v^{5/8})).
 \tag{5}
\]

Let \(Q_t\) be the probability law on ordered triples with density
\[
 \frac{D_t(\mathbf u)1_{\mathcal T}}{6c(t)}.
 \tag{6}
\]
Conditional on \(A_\beta\le v\), the probability that the cell is not a triangle is \(O(v^{1/8})\), uniformly over \(\beta\). If the cell is a triangle, order its three effective neighboring nuclei by an independent uniform permutation, and rescale their positions by \(v^{-1/2}\). On the exceptional nontriangle outcome put a cemetery mark instead. The joint law of this marked ordered triple and the rescaled closed cell \(v^{-1/2}Z_\beta\), conditional on \(A_\beta\le v\), differs in total variation by \(O(v^{1/8})\) from the law of \((\mathbf u,T(\mathbf u))\) for \(\mathbf u\sim Q_{v/\beta}\). No weak-convergence-only restriction is needed for this shape statement.

As \(t\downarrow0\), \(Q_t\) converges in total variation to \(Q_G\), with density \(|\Delta_0|^2/(72\pi^3c_G)\) on \(\mathcal T\); the rate is \(O(t^{2/3})\). As \(t\to\infty\), it converges in total variation to \(Q_P\), uniform with density \(1/(6\pi^3c_P)\) on \(\mathcal T\), with rate \(O(t^{-1/2})\). For fixed \(\beta>0\) the full marked conditional cell law converges to the \(Q_G\) law with rate \(O_\beta(v^{5/8})\). Hence the three regimes in (3) include \(v/\beta\to0\) (ninth-power small-volume law with the factor \(\beta^{-6}\)), \(v/\beta\to t_0\in(0,\infty)\) (nontrivial intermediate coefficient and shape law \(Q_{t_0}\)), and \(v/\beta\to\infty\) (Poisson cubic law and shape law).

Under \(Q_G\), the area \(S=|T|\) has distribution \(\Pr(S\le s)=s^9\) on \(0\le s\le1\), and is independent of the unit-area shape \(S^{-1/2}T\). Under \(Q_P\), the exponent is 3 instead of 9, with the analogous independence. For fixed \(\beta>0\), these give in particular the limiting law of \(A_\beta/v\) conditioned on \(A_\beta\le v\) and of the unit-area cell shape. An arbitrary fixed physical intensity \(\mu>0\) is obtained from the convention \(1/\pi\) by a common spatial dilation, replacing \(v\) throughout the probability formulas by \(\pi\mu v\).

## 2. Local factorial-intensity estimates

For a fixed integer \(m\ge1\), put
\[
 V_m(z_1,\ldots,z_m)=\prod_i z_i\prod_{i<j}(z_j-z_i).
\]
In standard Ginibre coordinates, by expanding the Gram determinant (Cauchy–Binet),
\[
 \rho_m^0(\mathbf z)
 =\pi^{-m}e^{-\sum_i |z_i|^2}
   \sum_{1\le k_1<\cdots<k_m}
   \frac{|\det(z_i^{k_j})_{i,j=1}^m|^2}{\prod_{j=1}^m k_j!}.
 \tag{7}
\]
For completeness, finite truncations converge entrywise to the kernel matrix; their determinants converge, and their Cauchy–Binet sums increase to the displayed series because every term is nonnegative.

We use two uniform consequences. For each \(A<\infty\), with a constant depending only on \(A,m\),
\[
 \rho_m^0(\mathbf z)\le C_{A,m}|V_m(\mathbf z)|^2,\qquad \max_i |z_i|\le A.
 \tag{8}
\]
Also, uniformly as \(a=\max_i|z_i|\downarrow0\),
\[
 \rho_m^0(\mathbf z)=\frac{|V_m(\mathbf z)|^2}{\pi^m\prod_{j=1}^m j!}\bigl(1+O_m(a^2)\bigr).
 \tag{9}
\]
These estimates include arbitrarily nearly coincident points. Indeed every monomial alternant in (7), after factoring \(\prod_i z_i\) and the Vandermonde determinant, has a homogeneous Schur-polynomial quotient \(s_\lambda\), where its degree is \(q=\sum_j k_j-m(m+1)/2\ge0\). The coefficients of Schur polynomials are nonnegative integers, and \(|s_\lambda(\mathbf z)|\le a^q s_\lambda(1,\ldots,1)\). The Weyl dimension formula gives
\[
 s_\lambda(1,\ldots,1)=\prod_{i<j}\frac{k_j-k_i}{j-i}
 \le (1+k_m)^{m(m-1)/2}.
\]
For fixed \(A\), the resulting squared bounds times \(A^{2q}/\prod k_j!\) are summable: grouping by \(k_m=M\) leaves at most \(M^{m-1}\) choices, and factorial \(M!\) dominates the polynomial and exponential factors (when \(A<1\) use \(\max(1,A)\)). This proves (8). The unique zero-degree quotient is 1 for \(k_j=j\); all other terms, after the common factor, are \(O_m(a^2)\) in sum for \(a\le1\). The common exponential equals \(1+O_m(a^2)\). This proves (9), understood as the exact factored identity even when \(V_m=0\). In particular no division by a vanishing difference is necessary.

For the thinned process (1), the intensity determinant is exactly
\[
 \rho_{m,\beta}^0(\mathbf z)=\rho_m^0(\mathbf z/\sqrt\beta).
 \tag{10}
\]
There is no prefactor because thinning and rescaling cancel. Hadamard's determinant inequality gives \(\rho_{m,\beta}^0\le\pi^{-m}\) everywhere, since the diagonal is at most \(1/\pi\). For three points a useful stronger bound is
\[
 \rho_{3,\beta}^0(p,q,r)\le\pi^{-1}\rho_{2,\beta}^0(p,q).
 \tag{11}
\]
Indeed the matrix is positive semidefinite; the block determinant inequality bounds its determinant by the determinant of the first two-coordinate principal block times the remaining diagonal. Singular blocks follow by positive regularization. Combining (8), (10) and (11), when \(|p|,|q|\le Cw\) and \(w/\sqrt\beta\) is bounded,
\[
 \rho_{3,\beta}^0(p,q,r)\le C'\beta^{-3}w^6
 \quad\text{for all }r.
 \tag{12}
\]
If also \(|r|\le C R\), \(w\le R\) and \(R/\sqrt\beta\) is bounded, use the full three-point Vandermonde:
\[
 \rho_{3,\beta}^0(p,q,r)\le C'\beta^{-6}w^6 R^6.
 \tag{13}
\]
The origin and two nearby points have the three small difference factors, of total squared degree six; the remaining point contributes three differences of total squared degree six bounded by \(O(R^6)\). All constants here are uniform when the stated geometric bounds are fixed.

The same determinant bounds hold for \(\mathcal K_t\) with \(1/\sqrt\beta\) replaced by \(\sqrt t\), even when considered simply as a positive Gram kernel rather than a process kernel. For \(m=3\), (9) gives
\[
 D_t(\mathbf u)=\frac{t^6}{12\pi^3}|\Delta_0(\mathbf u)|^2
                  (1+O(t a^2)),\quad a=\max_i|u_i|,\quad \sqrt t\,a\le c
 \tag{14}
\]
with, for example, the bound valid uniformly for \(\sqrt t\,a\le1\).

## 3. Long, thin cells: the decisive geometric bound

First the typical cell is a.s. a bounded polygon. Every angular sector of fixed positive opening contains points of \(Y_\beta\) a.s. Indeed the expected count of its points in a disk of radius \(r\) diverges as \(r\to\infty\), since \(K_\beta^0(z,z)=\pi^{-1}(1-e^{-|z|^2/\beta})\). The variance of the count in a bounded set is at most its mean: expansion of the first and second factorial moments gives variance equal to the mean minus the integral of \(|K_\beta^0(z,w)|^2\) over that set squared. Thus the probability of no point in the growing sector tends to zero by Chebyshev. A finite collection of sufficiently narrow sectors centered at evenly spaced angles covers all directions, and selecting one point from each gives a set of normals positively spanning the plane; its halfspace intersection is bounded. Local finiteness and simplicity ensure a positive distance from the origin to the nearest nucleus. Therefore the origin is interior to \(Z_\beta\). If a cell is bounded with circumradius \(S\), every defining halfspace with \(|p|>2S\) is strict on the whole cell. To see finite determination without presupposing the facets, start with a finite bounded intersection as just constructed; all outside a sufficiently large ball are redundant relative to it, and then refine to the full finite intersection. Every effective facet has a supporting nucleus of norm at most \(2S\), since at the facet \(p\cdot x=|p|^2/2\) with \(|x|\le S\). A bounded planar polygon with interior has at least three effective facet nuclei, and distinct nuclei cannot define the same halfspace. General position follows from the absolutely continuous finite factorial moment measures; equality configurations involving polynomial degeneracies on finitely many distinct nuclei are null, by countable localization. Our estimates do not otherwise require nondegenerate vertices.

We now establish a deterministic implication for any such cell \(Z\) of area at most \(v\) with circumradius \(S\in[R,2R]\), where \(R\ge\sqrt v\). Rotate coordinates so some farthest point is \((S,0)\). Since \(0,(S,0),x\in Z\) imply their triangle is contained in \(Z\), its area bound gives
\[
 |x_2|\le 2v/S,\qquad x\in Z.
 \tag{15}
\]
Write \(w=v/R\), so \(w\le R\). The two test points \(y_\pm=(S/2,\pm3w)\) are outside \(Z\). Consequently there are nuclei \(p,q\) whose respective halfspaces are violated by \(y_+,y_-\). Because \((S,0)\in Z\), \(S p_1\le |p|^2/2\). Since \(y_+\) violates the halfspace of \(p\),
\[
 (S/2)p_1+3w p_2>|p|^2/2,\qquad
 3w p_2>|p|^2/4.
\]
In particular \(p_2>0,\ |p|\le12w\). The same inequalities sandwich
\[
 -72w^2/R\le p_1\le72w^2/R
\]
(by the lower bound from the violation and the upper bound from \((S,0)\)). Similarly \(q_2<0,\ |q|\le12w,\ |q_1|\le72w^2/R\). The nuclei are distinct. They satisfy the rotation-invariant bound
\[
 |\det_{\mathbb R^2}(p,q)|\le Cw^3/R .
 \tag{16}
\]
There is also a third distinct nucleus \(r\) of norm at most \(4R\), since there are at least three effective facet nuclei and each has norm at most \(2S\). The two blockers need not themselves be effective facets; that causes no difficulty when selecting a third distinct nucleus. Thus every such long, thin small cell implies existence of an ordered triple of nuclei satisfying the displayed magnitude and determinant bounds. This argument handles arbitrarily eccentric cells without a lower inradius restriction.

The Lebesgue measure of ordered pairs with
\(|p|,|q|\le12w\) and (16) is at most \(Cw^5/R\). To verify this, write \(r_1=|p|,r_2=|q|\) and integrate their relative angle. For positive radii, the allowed angular fraction is at most \(C\min(1,w^3/(Rr_1r_2))\). Upper bound the minimum by its second argument. The polar area weights \(r_1r_2\,dr_1dr_2\) cancel the denominator, leaving the factor \(Cw^3/R\) times two intervals of length \(12w\). Radii zero have zero Lebesgue measure. This bound elegantly incorporates the configurations with one nucleus very close to the origin, where an angle-only assertion would be invalid.

By the factorial moment formula, the probability of any such triple in \(Y_\beta\) is at most the integral of \(\rho_{3,\beta}^0\) over this ordered-triple region. The third radius restriction contributes at most \(C R^2\) in volume. Let \(t=v/\beta\), \(u=R/\sqrt v\ge1\). We claim the following dyadic shell estimate with uniform constant:
\[
 \Pr(A_\beta\le v,\ R\le R_\beta\le2R)
 \le C v^3\min(t^6,1)u^{-4}.
 \tag{17}
\]

If \(t\ge1\), the global intensity bound \(\rho_3^0\le\pi^{-3}\) gives \(Cw^5R=Cv^5R^{-4}=Cv^3u^{-4}\), as asserted. If \(t\le1\) and \(u\sqrt t=R/\sqrt\beta\le1\), use (13): the bound is
\(C\beta^{-6}w^{11}R^7=C\beta^{-6}v^{11}R^{-4}=Cv^3t^6u^{-4}\).
Finally if \(t\le1\) and \(u\sqrt t\ge1\), then \(w/\sqrt\beta=\sqrt t/u\le1\). Thus (12) and the same integration give
\(C\beta^{-3}w^{11}R=C\beta^{-3}v^{11}R^{-10}=Cv^3t^3u^{-10}\).
Since \(u\ge1/\sqrt t\), \(t^{-3}\le u^6\), which bounds this last expression by the right side of (17). All regimes are covered.

Summing (17) over \(R=2^j L\sqrt v\), \(j\ge0\), gives for every \(L\ge1\)
\[
 \Pr(A_\beta\le v,\ R_\beta>L\sqrt v)
 \le Cv^3\min(t^6,1)L^{-4}.
 \tag{18}
\]
The uniform bound includes \(\beta\) much smaller than \(v\), as well as the strongly repulsive regime.

We will also require the deterministic integral analog of (18). For each ordered triple in \(\mathcal T\) with circumradius \(S\in[R,2R]\), the same geometry picks two of its three nuclei obeying (16), and the third has norm at most \(4R\). There are only finitely many assignments, so applying the determinant bounds for \(\mathcal K_t\) directly in this region and using \(v=1,\beta=1/t\) in the preceding algebra proves
\[
 \int_{\{\mathbf u\in\mathcal T:\ \sup_{x\in T(\mathbf u)}|x|>L\}}
     D_t(\mathbf u)\,d\mathbf u
 \le C\min(t^6,1)L^{-4}.
 \tag{19}
\]
For \(t>1\) the proof uses only positive kernel determinant bounds, not any process with \(\beta>1\). Thus (19) holds as a direct integral estimate for every \(t>0\).

Equations (14), (19) and Fatou's lemma prove the corresponding \(O(L^{-4})\) tails for \(\int_{\mathcal T}|\Delta_0|^2\) and for Lebesgue measure of \(\mathcal T\). For the latter take \(t\to\infty\): for all distinct nonzero \(u_i\), the diagonal \(\mathcal K_t(u_i,u_i)\to1/\pi\), while for \(i\ne j\) its absolute value tends to zero since it is at most \(\pi^{-1}(e^{-t|u_i-u_j|^2/2}+e^{-t(|u_i|^2+|u_j|^2)/2})\). Thus \(D_t\to\pi^{-3}\) a.e. The integrals over bounded-circumradius triples are finite because all three effective nuclei have magnitude at most twice the circumradius; (19) therefore proves finiteness of (2). They are positive by considering a compact neighborhood of a small regular triple whose halfspaces enclose a triangle with interior origin and area strictly less than 1. This neighborhood can be chosen with distinct nonzero nuclei, \(|\Delta_0|\) bounded below, and strictly positive six-dimensional measure. The determinant \(D_t>0\) there for all \(t>0\), for example by its leading Vandermonde term in (7).

## 4. Uniform triple approximation

For \(L\ge1\) let \(B_{2L\sqrt v}\) be the disk of radius \(2L\sqrt v\), and \(N\) the number of reduced Palm nuclei in it. Let \(\mathcal T_L\subset\mathcal T\) denote triples whose triangle circumradius is at most \(L\). These are Borel sets; for instance the three nondegenerate line intersections and their halfspace conditions are given by continuous or rational formulas off the null parallel/zero configurations. All polygon marks used below are measurable through the same finite-intersection construction, with the Hausdorff topology on compact convex sets.

On \(\{A_\beta\le v,R_\beta\le L\sqrt v,N\le3\}\), necessarily \(N=3\) and the three nuclei define exactly the cell, which is a triangle. Conversely, if there are exactly three nuclei in this disk, and their ordered rescaled triple belongs to \(\mathcal T_L\), then these three halfspaces define the whole cell: every outside nucleus has distance more than \(2L\sqrt v\), and so its halfspace contains the candidate closed triangle. Boundary equalities at the cutoff disk are null. This equivalence identifies the small compactly scaled cell with the three-neighbor event, exactly, whenever \(N\le3\).

If \(N\ge4\), the indicator of this event is at most \(\binom N4\), and even the number of unordered triple candidates is bounded by \(4\binom N4\), since \(\binom N3/\binom N4=4/(N-3)\). Thus for any bounded measurable test \(|f|\le1\) of the ordered rescaled triple and its triangle, the expectation on the compact three-nucleus event differs from the factorial-triple integral by at most \(C\mathbb E\binom N4\). The integral uses \(1/3!\) and all ordered triples, matching the independent uniform permutation of the actual three effective nuclei. With \(z_i=\sqrt v\,u_i\), (10) gives exactly \(D_t(\mathbf u)\), and the Jacobian is \(v^3\). The factorial integral is therefore
\[
 \frac{v^3}{6}\int_{\mathcal T_L} f(\mathbf u,T(\mathbf u))D_t(\mathbf u)\,d\mathbf u .
 \tag{20}
\]
The same approximation permits a test of the full cell including cemetery outcomes, because all remaining compact cells have \(N\ge4\). Their error remains bounded by the fourth factorial moment.

We estimate that moment uniformly. If \(t\le1\) and \(tL^2\le1\), the four-nucleus local determinant estimate (8)–(10) applies on the cutoff disk in standard coordinates of radius at most \(2\). The four-variable \(V_4\) has homogeneous degree \(4+6=10\), hence its squared modulus is at most \(C(tL^2)^{10}\). The eight-dimensional volume is at most \(C v^4 L^8\). Consequently
\[
 \mathbb E\binom N4\le C v^4 t^{10}L^{28}
 \quad(t\le1,\ tL^2\le1).
 \tag{21}
\]
If \(tL^2>1\) or \(t\ge1\), use the bounded intensity determinant, giving \(C v^4 L^8\). Dividing by \(v^3\min(t^6,1)\), when \(tL^2>1,t\le1\) we use \(t^{-6}\le L^{12}\); when \(t\ge1\) no loss is needed. Thus in all cases
\[
 \mathbb E\binom N4\le C v^3\min(t^6,1)\, vL^{28}.
 \tag{22}
\]
Equations (18)–(20) and (22) show that the unnormalized marked measure of the area event differs in total variation norm (equivalently supremum over tests of absolute value at most 1, up to the usual factor 2 convention) from the finite measure \(v^3D_t1_{\mathcal T}d\mathbf u/6\), pushed forward by the triangle mark, by at most
\[
 C v^3\min(t^6,1)(L^{-4}+vL^{28}).
 \tag{23}
\]
This argument explicitly controls the singular part consisting of nontriangular cells rather than claiming a density for all cell shapes.

The comparison \(c(t)\asymp\min(t^6,1)\) follows already from (19), bounded-domain determinant bounds, and a lower bound on the compact separated regular-triple neighborhood chosen above. For \(t\downarrow0\), (14) gives the uniform positive multiple of \(t^6\) there. For \(t\) in a fixed compact subinterval of \((0,\infty)\), continuity and positivity give a uniform lower bound. For \(t\to\infty\) the convergence to \(\pi^{-3}\) on that separated neighborhood is uniform. The corresponding upper bound uses (8) on a fixed bounded domain when \(t\le1\), the global diagonal bound when \(t\ge1\), and (19) outside. Taking \(L=v^{-1/32}\) in (23) gives \(L^{-4}=v^{1/8}\) and \(vL^{28}=v^{1/8}\). With \(f=1\) this proves (3). Normalizing finite measures whose masses differ by this relative error gives the claimed conditional total-variation approximation to (6), including its triangle probability.

## 5. Coefficient monotonicity and both endpoint laws

First prove that the crossover is strictly increasing. For \(z_0=0,z_i=u_i\), define the normalized full Ginibre kernel matrix
\[
 G_t(i,j)=\exp\{t z_i\overline{z_j}
                 -t(|z_i|^2+|z_j|^2)/2\},\qquad 0\le i,j\le3.
\]
This is positive definite for distinct \(z_i\): the Gram expansion includes the first four monomials \(1,z,z^2,z^3\) and their Vandermonde determinant is nonzero. Its diagonal entries are 1. Taking the Schur complement of the \(0,0\) entry gives \(D_t=\pi^{-3}\det G_t\). Also \(G_{t+s}=G_t\circ G_s\), entrywise product. To prove strict determinant increase for \(s>0\), choose Gram unit vectors \(a_i,b_i\) for \(G_t,G_s\). The product is the Gram matrix of \(a_i\otimes b_i\). Its determinant is the product of squared distances of each vector to the span of its predecessors (Gram–Schmidt). The span of preceding tensors is contained in \(\operatorname{span}\{a_0,\ldots,a_{i-1}\}\otimes\mathcal H_b\). The distance of \(a_i\otimes b_i\) to the latter larger subspace equals the distance of \(a_i\) to its predecessor span since \(\|b_i\|=1\). Every factor is thus at least the corresponding factor for \(G_t\). The second factor is strictly larger: \(0<|\langle a_0,a_1\rangle|=e^{-t|u_1|^2/2}<1\) and \(0<|\langle b_0,b_1\rangle|=e^{-s|u_1|^2/2}<1\) for \(u_1\ne0\). All factors are positive. Thus \(D_{t+s}(\mathbf u)>D_t(\mathbf u)\) on every genuine triangle triple, giving strict monotonicity of \(c(t)\). This is also the classical determinant monotonicity under correlation-matrix Schur multiplication, with strictness explicit here.

For \(t\downarrow0\), take \(L=t^{-1/6}\). For all triangles in \(\mathcal T_L\), their effective nuclei lie in \(B_{2L}\), and \(tL^2=t^{2/3}\to0\); (14) gives a uniform relative error \(O(t^{2/3})\). The integral of the limiting squared Vandermonde on the full triangle region is finite, as proved after (19), and both tails beyond \(L\) are \(O(L^{-4})=O(t^{2/3})\), after scaling the first by \(t^{-6}\). This proves the first endpoint expansion in (4) and the \(L^1\) density convergence to \(Q_G\) with that rate, after normalization.

For \(t\to\infty\), consider \(\mathcal T_L\), with \(L\ge1\). Hadamard and the bounded kernel entries let us bound the determinant difference from \(\pi^{-3}\) by a fixed constant times the sum of entry differences from the diagonal constant matrix. Each diagonal difference is \(\pi^{-1}e^{-t|u_i|^2}\); each off-diagonal magnitude is at most
\(\pi^{-1}(e^{-t|u_i-u_j|^2/2}+e^{-t(|u_i|^2+|u_j|^2)/2})\).
On \((B_{2L})^3\) the integral of any such difference is at most \(C L^4/t\) for \(t\ge1,L\ge1\): integrate one relevant planar Gaussian over the whole plane, contributing \(C/t\), and bound the other two coordinate areas by \(CL^4\). In particular this bounds the integral over the subset \(\mathcal T_L\). Both tails beyond \(L\) are at most \(CL^{-4}\) by (19) and its Lebesgue consequence. Take \(L=t^{1/8}\) and combine to get \(O(t^{-1/2})\) in \(L^1\). This proves the second expansion in (4) and the normalized density convergence \(Q_t\to Q_P\). The same compact-and-tail argument with entrywise continuity shows \(Q_t\) and \(c(t)\) are continuous for all \(t>0\); in compact parameter intervals the tail bound is uniform.

For fixed \(\beta>0\), the more precise (21) yields the improved relative error term \(v t^4 L^{28}=\beta^{-4}v^5 L^{28}\) instead of \(vL^{28}\) when \(tL^2\le1\). To obtain a direct approximation by \(Q_G\), choose \(L=v^{-5/32}\). Then \(tL^2=\beta^{-1}v^{11/16}\to0\); the relative factorial-truncation error is \(O_\beta(v^{5/8})\). The tail is \(L^{-4}=v^{5/8}\); the relative density error (14) on the compact region is \(O_\beta(v^{11/16})\). Combining gives (5) and the claimed fixed-\(\beta\) total variation rate.

The homogeneity assertion for the endpoint shape laws is exact. Under dilation of all \(u_i\) by \(\sqrt s\), \(T\) dilates by \(\sqrt s\), its area multiplies by \(s\), and the unit-area shape is unchanged. Lebesgue measure on the three points multiplies by \(s^3\). The squared Vandermonde including the origin has total degree twelve, hence multiplies by \(s^6\). Therefore for any Borel set of unit-area shapes, the \(Q_G\) probability of that shape event and \(|T|\le s\) is exactly \(s^9\) times the probability of the shape event itself, \(0<s\le1\); for \(Q_P\) the multiplier is \(s^3\). This proves both laws and independence without a separate Jacobian in shape coordinates. The probability and total variation results already established transfer these endpoint assertions to the stated conditional limits.

## 6. Relation to Poisson and earlier literature

The Poisson endpoint \(Q_P,c_P\) is consistent with the classical planar Poisson–Voronoi triangle small-cell result: the proof above with all reduced Palm factorial intensities equal to \(\pi^{-m}\) gives the same leading cubic coefficient directly. It is not a first proof of the Poisson cubic law. Chenavier's small-cell work and the recent all-facet integral treatment *Polygon integrals and the smallest Poisson-Voronoi cells*, Luminary Oddities LO-2026-0828, are relevant antecedents for Poisson cells; the latter explicitly studies the facet-integral and marked-small-cell questions. The July 2026 manuscript *An Exact Scale–Shape Factorization of the Typical Poisson–Voronoi Cell Volume*, arXiv:2607.20680, further formulates a conditional Poisson lower-tail expansion via normalized inverse-volume integrals. All three concern Poisson cells, rather than the Ginibre crossover in (3).

The 2010 primary source Goldman [G10], §5, already gives exact Palm-Ginibre typical-cell integral formulas for arbitrary face-resolved functionals, Eq. (55), and positive area moments, Eqs. (58)–(59). What is needed for the present negative-tail regime is a uniform integrable bound over long thin cells and a controlled higher-facet truncation; the preceding §§3–4 supply these without evaluating the full Janossy densities. Goldman's separate Problem 4 compares second area moments with Poisson, and remains outside the scope of this note. Xia et al.'s 2026 survey Remark 3(3) emphasizes extension of typical-cell volume theory to non-Poisson spatial models including repulsive processes. Our result treats one such model and its complete simultaneous thinning crossover, not arbitrary non-Poisson processes.

References:
- [G10] A. Goldman, *The Palm measure and the Voronoi tessellation for the Ginibre process*, Ann. Appl. Probab. 20(1) (2010), 90–128, DOI 10.1214/09-AAP620, https://arxiv.org/pdf/math/0610243 . Kernel (2), §5 Eq. (55) and (58)–(59) are the exact primary antecedents.
- M. Xia et al., *A Survey of Typical-Cell Volume Distributions in Poisson–Voronoi and Poisson–Delaunay Tessellations: Analytical Theory, High-Dimensional Limits, and Wireless Applications*, arXiv:2608.13615, Remark 3, especially item 3 on non-Poisson models, https://arxiv.org/pdf/2608.13615 .
- *An Exact Scale–Shape Factorization of the Typical Poisson–Voronoi Cell Volume*, arXiv:2607.20680, https://arxiv.org/abs/2607.20680 .
- *Polygon integrals and the smallest Poisson-Voronoi cells*, LO-2026-0828 v1, https://research.luminaryoddities.org/LO-2026-0828/v/1/read . Prior Poisson facet-integral theory and marked-small-cell limits; distinct from the repulsive setting herein.
- Standard Schur-polynomial alternant and Weyl dimension formulas, e.g. I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, second edition, Oxford University Press (1995).

Independent cold and exact current-priority review requested for the Ginibre/thinned-Ginibre theorem.