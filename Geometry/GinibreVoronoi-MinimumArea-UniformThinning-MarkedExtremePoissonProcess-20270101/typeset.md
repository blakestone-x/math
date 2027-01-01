# The minimum area and marked extreme-cell process for the Ginibre–Voronoi tessellation across all thinning regimes

Blake Stone — January 1, 2027

## Abstract

We derive the smallest-cell law in a growing planar observation window for the entire independently thinned, intensity-restored Ginibre family, allowing the thinning parameter to vary arbitrarily with the window. The limiting small-cell process is Poisson, with location, rescaled area and unit-area shape marks. In the repulsive regime the survival exponent of the minimum is nine; in the Poisson regime it is three; at the transition an explicit continuous coefficient function from the Palm small-area law determines the entire limit. The rare-cell process is Poisson even when the underlying nuclei are unthinned Ginibre, not independent Poisson points. The proof reduces true whole-plane cells to local four-nucleus triangular patterns. Shared-nucleus patterns are negligible by planar geometry and the exact determinant repulsion exponents; disjoint patterns factorize uniformly via the Gaussian decay of the Ginibre kernel. We prove weighted factorial-moment convergence directly, including the changing correlation length and endpoint shape laws.

## 1. Model and local input

We use the convention and previously established local theorem in the author's companion [S27], *The small-area law of the Palm-typical Ginibre–Voronoi cell: ninth-power repulsion and a uniform Poisson crossover*, immutable manuscript:
https://github.com/blakestone-x/math/blob/0bdb4c43a50a8b7e8fdc19a174669861fb36b126/Geometry/Goldman-Xia-GinibreVoronoi-SmallAreaExactExponent-UniformThinningCrossover-20270101/paper.md .

Let \(X_\beta\), \(0<\beta\le1\), be the standard Ginibre process of intensity \(1/\pi\) independently thinned with retention probability \(\beta\), then all coordinates multiplied by \(\sqrt\beta\) to restore that intensity. It is a stationary simple determinantal point process with full kernel
\[
 K_\beta(z,w)=\pi^{-1}e^{z\bar w/\beta-(|z|^2+|w|^2)/(2\beta)},\qquad
 |K_\beta(z,w)|=\pi^{-1}e^{-|z-w|^2/(2\beta)}.
 \tag{1}
\]
The reduced Palm kernel at zero is
\[
 K_\beta^0(z,w)=\pi^{-1}e^{-(|z|^2+|w|^2)/(2\beta)}
                           (e^{z\bar w/\beta}-1).
 \tag{2}
\]
These are Goldman's classical Palm formulas and thinning convention. In particular the full \(m\)-point factorial intensity is \(\rho_{m,\beta}=\det[K_\beta(z_i,z_j)]\). Under the reduced Palm law its counterpart is \(\rho_{m,\beta}^0=\det[K_\beta^0(z_i,z_j)]\). For each nucleus \(x\) write \(P_x\) for its full-plane Voronoi cell translated by \(-x\), \(V_x=|P_x|\) for its area, \(S_x=V_x^{-1/2}P_x\) for its unit-area shape. The origin and orientation are retained. These cells are almost surely compact convex polygons with interior (as proved in [S27] under the Palm law, hence also for all nuclei by Campbell's formula and countably many bounded observation windows).

Write \(\mathcal T\subset\mathbb C^3\) for ordered triples of nonzero distinct relative nuclei whose three Voronoi halfspaces \(H(u)=\{y:\langle y,u\rangle\le|u|^2/2\}\) intersect in a bounded triangle \(T(\mathbf u)=\bigcap_{i=1}^3H(u_i)\) containing zero in its interior, of positive area at most one. Relabeling the triple does not alter its cell. Let \(R(T)=\max_{y\in T}|y|\), \(\mathcal T_L=\{\mathbf u\in\mathcal T:R(T)\le L\}\). All defining nuclei in \(\mathcal T_L\) lie in the disk of radius \(2L\), because each is effective and its bisector touches the triangle. Put
\[
 D_t(\mathbf u)=\det[\mathcal K_t(u_i,u_j)]_{i,j=1}^3,\quad
 \mathcal K_t(u,w)=\pi^{-1}e^{-t(|u|^2+|w|^2)/2}(e^{t u\bar w}-1),
 \quad
 c(t)=\frac16\int_{\mathcal T}D_t(\mathbf u)\,d\mathbf u .
 \tag{3}
\]
Write \(\Delta_0(\mathbf u)=\prod_i u_i\prod_{i<j}(u_j-u_i)\), and
\[
 c_G=\frac1{72\pi^3}\int_{\mathcal T}|\Delta_0(\mathbf u)|^2\,d\mathbf u,
 \qquad c_P=\frac1{6\pi^3}\int_{\mathcal T}d\mathbf u.
 \tag{4}
\]
The probability measure \(Q_t\) on ordered triangle triples has density \(D_t/(6c(t))\) on \(\mathcal T\). For \(t\in\{0,\infty\}\) define \(Q_0=Q_G\) to have density \(|\Delta_0|^2/(72\pi^3 c_G)\), and \(Q_\infty=Q_P\) to have density \(1/(6\pi^3 c_P)\) on \(\mathcal T\). These are probability distributions of the defining relative nuclei, not the distribution of an independently sampled triangle. Let \(\nu_t\) be their pushforward to marks \((a,S)=(|T|,|T|^{-1/2}T)\) in \((0,1]\times\mathcal S\), where \(\mathcal S\) denotes the set of unit-area compact convex shapes containing the origin, with the usual Hausdorff Borel structure.

We use three exact inputs from [S27]. They are uniform over the entire thinning family.

(i) Theorem 1: \(c(t)\) is finite, positive, continuous, strictly increasing, and \(c(t)\asymp\min(t^6,1)\). At the two endpoints \(c(t)/t^6\to c_G\) as \(t\downarrow0\), and \(c(t)\to c_P\) as \(t\to\infty\). The normalized densities \(Q_t\) converge in total variation to \(Q_0\) or \(Q_\infty\) at the respective endpoints (and are total-variation continuous at any finite positive \(t\) by compact convergence and the tail bound). The limiting triangle area mark has CDF \(a^9\) or \(a^3\), respectively, and is independent of the unit-area shape at each endpoint. The fixed-\(t\) cumulative law also follows by scaling: \(\nu_t\{a\le s\}=s^3c(st)/c(t)\) for \(0<s\le1\), which is continuous. Indeed scaling triples by \(\sqrt s\) multiplies triangle area by \(s\), Lebesgue measure by \(s^3\), and \(D_t(\sqrt s\,\mathbf u)=D_{st}(\mathbf u)\).

(ii) Eqs. (18), (19), (22) of [S27]: if \(t=v/\beta,\ v>0\) small, and \(Y_\beta\) denotes the reduced Palm process, with its typical cell \(Z_\beta\), \(A_\beta=|Z_\beta|\), \(R_\beta=R(Z_\beta)\), then for every \(L\ge1\),
\[
 \Pr(A_\beta\le v,\ R_\beta>L\sqrt v)
       \le Cv^3\min(t^6,1)L^{-4},
 \tag{5}
\]
\[
 \int_{\mathcal T\setminus\mathcal T_L}D_t\,d\mathbf u
       \le C\min(t^6,1)L^{-4},\qquad
 \mathbb E\binom{Y_\beta(B(0,2L\sqrt v))}{4}
       \le Cv^3\min(t^6,1)\,vL^{28}.
 \tag{6}
\]
For the ratio \(t=0\) or \(\infty\), the latter integral-tail result in normalized measure form follows by the endpoint convergence. The long-thin cell bound (5), obtained by the two-near-opposite blocker argument and the Vandermonde-weighted determinant estimates, is the essential geometric input here.

(iii) The local determinant bound (8) in [S27]: for each fixed \(m,B<\infty\), the standard reduced Palm Ginibre intensity \(\rho_m^0\) is bounded on \(\max|z_i|\le B\) by a constant times
\[
 \left|\prod_i z_i\prod_{i<j}(z_j-z_i)\right|^2 .
 \tag{7}
\]
It follows directly by Cauchy–Binet and Schur-polynomial factorization and holds uniformly even near coinciding arguments. The thinned intensity satisfies \(\rho_{m,\beta}^0(\mathbf z)=\rho_m^0(\mathbf z/\sqrt\beta)\); arbitrary bounded-coordinate scales have the corresponding constants. Hadamard's determinant bound gives the global bound \(\pi^{-m}\). No independence of neighboring nuclei is assumed.

The prior single-cell law \(\Pr(A_\beta\le v)\sim v^3c(v/\beta)\) uniformly in \(\beta\) is the starting point for the extreme-value scale below; the global Poisson limit does not follow from that law alone.

## 2. General rare-area Poisson theorem

For clarity use the observation square \(W_A=\sqrt A\,W\), \(W=[0,1]^2\), where \(A\to\infty\) is the window area. Only nuclei in \(W_A\) are counted; the Voronoi cells are always computed from the full-plane process \(X_{\beta_A}\). Let \(\beta=\beta_A\in(0,1]\) vary arbitrarily with \(A\), and \(v=v_A\downarrow0\). Suppose
\[
 \frac A\pi v^3 c(v/\beta)\longrightarrow\lambda\in(0,\infty).
 \tag{8}
\]
Let
\[
 \Xi_A=\sum_{x\in X_{\beta}\cap W_A}
       \boldsymbol1_{\{V_x\le v\}}\delta_{(x/\sqrt A,V_x/v,S_x)}.
 \tag{9}
\]

**Theorem 1.** Along every sequence satisfying (8), the number \(\Xi_A(W\times(0,1]\times\mathcal S)\) converges to \(\operatorname{Poisson}(\lambda)\). If along the sequence \(t_A=v/\beta\to t_*\) in the compactified interval \([0,\infty]\), the entire marked point process (9) converges to the Poisson random measure of finite intensity
\[
 \lambda\,d\xi\,\nu_{t_*}(da,dS),\qquad \xi\in W.
 \tag{10}
\]
In particular the probability of at least one nontriangular cell among the retained points tends to zero. The counting conclusion requires no convergence of \(t_A\). Convergence of the marked process is in distribution (indeed the Laplace functionals converge for all bounded nonnegative measurable test functions on the fixed mark and location space); no claim of a finite-window total-variation rate is made.

**Proof.** We first replace actual cells by local triangular configurations, then prove the marked Poisson law using their factorial moments.

### Step 1: True cells versus triangle patterns

Fix \(L\ge1\), to be taken to infinity after the window limit. A pattern consists of a nucleus \(x\in W_A\) as root, and an unordered triple \(\{y_1,y_2,y_3\}\) of distinct other nuclei of \(X_\beta\) such that \(\mathbf u=((y_i-x)/\sqrt v)_{i=1}^3\in\mathcal T_L\) (order is immaterial). It has the mark
\[
 \left(x/\sqrt A,\ |T(\mathbf u)|,\ |T(\mathbf u)|^{-1/2}T(\mathbf u)\right).
\]
Let \(\Upsilon_{A,L}\) be the finite counting measure of all patterns, allowing multiple if there is more than one valid unordered triple at a root. It is almost surely finite: its nuclei are all in a bounded enlargement of \(W_A\) by radius \(2L\sqrt v\), and the process is locally finite. The mark map is measurable on the triangle configurations, for example by the explicit line-intersection formulas outside null degeneracies, as in [S27].

If an actual cell has \(V_x\le v\), radius \(R(P_x)\le L\sqrt v\), and exactly three other nuclei in \(B(x,2L\sqrt v)\), then precisely that unordered triple defines it and there is exactly one pattern at \(x\), with the same mark. This is the finite-determination equivalence already used in [S27]: any effective facet has its nucleus within twice the radius, and any outside nucleus is redundant for such a bounded cell. Conversely if a triangle pattern exists at \(x\) and there are exactly three nuclei in that disk, the triangle is the true cell, because no outside point can cut the candidate of radius at most \(L\sqrt v\). More generally any triangle pattern implies the actual cell is contained in its candidate triangle, so the actual area is at most \(v\); if the two marks differ, \(x\) must have at least four neighbors in this disk. It follows that the coupled measures \(\Xi_A,\Upsilon_{A,L}\) can differ only if some window nucleus has a small but long-radius cell, or some window nucleus has at least four other nuclei in \(B(x,2L\sqrt v)\). Boundary coincidences at the disk radius have probability zero by the factorial density.

The Campbell–Palm identity and (5)–(6) bound the probability of either exception by
\[
 \Pr(\Xi_A\ne\Upsilon_{A,L})
 \le C\frac A\pi v^3\min(t^6,1)(L^{-4}+vL^{28}).
 \tag{11}
\]
The same event excludes all nontriangular retained cells, as every good actual cell is represented by one triangle pattern. For the high-neighbor exception use \(\Pr(N\ge4)\le\mathbb E\binom N4\). No approximation in this geometric equivalence depends on the point process outside the window, since those nuclei are included when forming the cells. By (8) and \(c(t)\asymp\min(t^6,1)\), \(A v^3\min(t^6,1)\) is bounded. Thus at each fixed \(L\) the second term tends to zero, and the remaining error is \(O(L^{-4})\) uniformly.

### Step 2: Single-pattern weighted intensities

Let \(g\) be a bounded measurable function of a location and the two marks, \(0\le g\le1\). The factorial moment formula for the four distinct nuclei and the Schur complement at root \(x\) give
\[
 \begin{aligned}
 m_{A,L}(g)&=\mathbb E\int g\,d\Upsilon_{A,L}\\
 &=\frac{A v^3}{6\pi}
 \int_W\int_{\mathcal T_L}
 g\bigl(\xi,|T(\mathbf u)|,|T(\mathbf u)|^{-1/2}T(\mathbf u)\bigr)
 D_t(\mathbf u)\,d\mathbf u\,d\xi .
 \end{aligned}
 \tag{12}
\]
Indeed the four-point full intensity evaluated at the root and the three relative positions equals \(1/\pi\) times their reduced Palm intensity (translation of the kernel changes its gauge only). After relative coordinates \(y_i=x+\sqrt v u_i\), the latter determinant is exactly \(D_t\) by (2), with Jacobian \(v^3\). The unordered triple contributes the divisor \(3!=6\), while the distinguished root is not divided out. Thus if \(t\to t_*\), (8) and the total-variation convergence of \(Q_t\) give
\[
 m_{A,L}(g)\longrightarrow
 m_L(g):=\lambda\int_W
 \mathbb E_{Q_{t_*}}\!\left[g(\xi,|T|,|T|^{-1/2}T)\,
                   \boldsymbol1_{\{R(T)\le L\}}\right]d\xi .
 \tag{13}
\]
This is valid for any such measurable \(g\); no continuity of a selected normalization at degenerate triangles is needed since the normalized density convergence controls all bounded measurable tests. Both \(m_{A,L}(1)\) and the corresponding untruncated means are bounded.

### Step 3: Uniform factorial density bound on local clusters

For any fixed \(h\ge2\) and \(B<\infty\), when \(h\) positions lie within distance \(B\sqrt v\) of one of them,
\[
 \rho_{h,\beta}(z_1,\ldots,z_h)
       \le C_{h,B}\min\{t^{h(h-1)/2},1\}.
 \tag{14}
\]
For \(t\ge1\), Hadamard gives the assertion. If \(t\le1\), translate the distinguished point to zero and take the Schur complement there. The remaining \(h-1\) standard reduced Palm scaled coordinates \( (z_i-z_1)/\sqrt\beta\) have norm at most \(B\sqrt t\le B\). In (7) the origin-inclusive Vandermonde has degree \((h-1)+\binom{h-1}{2}=h(h-1)/2\). Its squared modulus on these coordinates is bounded by a constant times \(t^{h(h-1)/2}\), proving (14) after multiplying by the root intensity \(1/\pi\). Additionally, for any partition of a collection of distinct nuclei into disjoint blocks, Fischer's determinant inequality gives
\[
 \rho_{h,\beta}(\mathbf z)\le\prod_{\text{blocks }B}
                      \rho_{|B|,\beta}(\mathbf z_B).
 \tag{15}
\]
The matrices are positive semidefinite. This is a bound, not an assertion of independence of the blocks.

### Step 4: Overlapping triangle patterns are negligible

For fixed \(k\ge1\), write the weighted factorial sum
\[
 M_{A,L}^{(k)}(g)=
 \mathbb E\!\sum_{p_1,\ldots,p_k\text{ distinct patterns}}
           \prod_{i=1}^k g(\operatorname{mark}(p_i)).
 \tag{16}
\]
Expand each pattern as one distinguished root plus three ordered neighbor slots, dividing each by \(3!\). Distinctness means distinct root-and-unordered-triple configurations, not distinct temporary permutations of the same pattern. The finite collection of possible identifications among the \(4k\) slots partitions each contributing tuple into finitely many distinct nuclei. The factorial density formula applies for exactly that many distinct nuclei. Constants for the finitely many combinatorial identification types need not be optimized.

For an identification with shared nuclei, form a graph on the \(k\) patterns, joining two if they share a nucleus. The vertices of a connected component of this graph are the patterns, and let \(h\) be the number of distinct nuclei in that component. A lone pattern has \(h=4\). Any component containing two or more *distinct* patterns must have \(h\ge5\). To prove this, a bounded triangular Voronoi candidate at a root implies that the three relative normals positively span the plane, so zero belongs to the interior of their convex hull. Conversely this is the familiar bounded-halfspace condition: if the origin were not interior to the hull, a separating direction would make their halfspace intersection unbounded along a ray. Thus the absolute root is strictly interior to the triangle of the other three nuclei. A set of four planar points admits at most one such root: if one point lies strictly inside the triangle of the others, those three are the three vertices of the convex hull of all four, and none of them lies strictly inside the hull of the other three. Consequently two distinct valid patterns on the same four nuclei could not have different roots, and with the same root the unordered triple would coincide, contrary to distinctness. This proves \(h\ge5\). Degenerate configurations cannot create extra strict interior roots.

In a connected component pick any one of its roots as anchor. Every nucleus of each pattern lies within \(2L\sqrt v\) of its root. Each step linking patterns by a shared nucleus therefore has spatial length at most \(4L\sqrt v\) between the roots. All \(h\) positions in the component are within \(B_{k,L}\sqrt v\) of the anchor for a fixed finite \(B_{k,L}\). The anchor is constrained to \(W_A\); integrate it over area \(A\). Each remaining nucleus lies in a disk of area \(O_{k,L}(v)\) about it; dropping other constraints only increases the bound. By (14) this component's contribution as a block integral is at most
\[
 C_{k,L} A v^{h-1}\min\{t^{h(h-1)/2},1\}.
 \tag{17}
\]
For separate components (15) bounds the joint density by the product of their block densities, and dropping cross-block exclusions yields the product of these integral bounds. From (8) and the comparability of \(c(t)\), (17) is \(O_{k,L}(1)\) when \(h=4\), and \(O_{k,L}(v^{h-4})\) when \(h\ge5\): for \(t\le1\) the ratio of the small-\(t\) factor to \(t^6\) is at most one, and for \(t\ge1\) the ratio is one. Thus any shared-nucleus configuration with distinct patterns has at least one vanishing factor. There are finitely many identification types, so their total contribution to (16) is \(o(1)\), uniformly along the sequences under (8). This proves the absence of clusters of extreme triangle cells caused by shared nuclei, including the most delicate regime of strong Ginibre repulsion.

### Step 5: Disjoint patterns factorize

We now restrict (16) to disjoint four-nucleus patterns, so the factorial density has order \(4k\). If \(k=1\) the result is (12). Otherwise set \(R_A=\sqrt{8(k+3)\log A}\) for large \(A\), and split into root configurations with two roots at distance at most \(R_A\), and their complement.

The near-root region has anchor-coordinate volume at most \(C_k A^{k-1}R_A^2\): choose a pair, integrate one root over \(W_A\), the other over its disk of radius \(R_A\), and all other roots over \(W_A\). All relative-neighbor coordinate volumes are bounded by \(C_{k,L}v^{3k}\). By (15) using each four-point pattern as a block and (14), the joint density is at most \(C_{k,L}\min(t^6,1)^k\). Hence the integral over near roots is
\[
 O_{k,L}(A^{k-1}R_A^2 v^{3k}\min(t^6,1)^k)
       =O_{k,L}(\log A/A)=o(1).
 \tag{18}
\]
The same bound applies to the integral of the product of the \(k\) individual four-point block densities on that region.

For far roots, any cross-pattern pair of nuclei is separated by at least \(R_A-4L\sqrt v\ge R_A/2\) for sufficiently large \(A\) at fixed \(L\). By (1) and \(\beta\le1\) the cross-block entries of the full kernel matrix have modulus at most \(\pi^{-1}e^{-R_A^2/8}\le\pi^{-1}A^{-(k+3)}\). The determinant permutation expansion differs from the block-diagonal product only through terms containing at least one cross-block entry. All its other entries have modulus at most \(1/\pi\), and the number of terms depends only on \(k\). Thus the absolute error between the joint determinant and the product of the \(k\) block determinants is at most \(C_k A^{-(k+3)}\). The total coordinate volume of the far-root region (with the neighbor disks) is at most \(C_{k,L}A^k v^{3k}\), and all weights are at most one. Therefore the integrated error tends to zero. No division by a possibly very small within-block determinant is needed; in particular this absolute error estimate also works when \(t_A\to0\) extremely rapidly.

The product of block determinants integrates on the full product region to \(m_{A,L}(g)^k\), with the same \(1/(3!)^k\) factors. The restriction to distinct nuclei has no effect there except on Lebesgue-null coincidences; root-near configurations of that product have already been discarded at cost (18). Combining Steps 4–5 yields, for every fixed \(k\),
\[
 M_{A,L}^{(k)}(g)=m_{A,L}(g)^k+o(1).
 \tag{19}
\]
All bounds hold for every measurable \(g\) valued in \([0,1]\), with constants independent of \(g\).

### Step 6: Laplace functional and removal of the cutoff

For any bounded nonnegative measurable test function \(f\) on the marked location space put \(g=1-e^{-f}\). For a finite pattern configuration,
\(\exp(-\int f\,d\Upsilon)=\prod_{p}(1-g(\operatorname{mark}(p)))\).
The finite elementary symmetric expansion of this product is bounded above and below by its successive even and odd truncations (ordinary Bonferroni bounds, or inclusion–exclusion after introducing independent Bernoulli indicators with probabilities \(g\)). Taking expectations, the term of degree \(k\) is \((-1)^k M_{A,L}^{(k)}(g)/k!\), since (16) orders distinct patterns. For each fixed truncation order, (13) and (19) give convergence to the corresponding truncation of \(\sum_{k\ge0}(-1)^k m_L(g)^k/k!\). The series converges. Sending the truncation order to infinity proves
\[
 \mathbb E e^{-\int f\,d\Upsilon_{A,L}}\ \longrightarrow\ e^{-m_L(1-e^{-f})}.
 \tag{20}
\]
This is the Laplace functional of the Poisson random measure with intensity \(\lambda\) times Lebesgue location and the \(Q_{t_*}\) triangle mark restricted to \(R(T)\le L\). The argument controls the finitely many truncation moments, without assuming a priori exponential moments for the entire pattern count.

By (11), the difference between the Laplace functionals of \(\Xi_A\) and \(\Upsilon_{A,L}\) is at most \(C(L^{-4}+vL^{28})\) under (8). Send \(A\to\infty\) first and \(L\to\infty\) second. Formula (13) gives \(m_L(g)\uparrow\lambda\int_W\int g\,d\nu_{t_*}\,d\xi\), by monotone convergence. This proves (20) for \(\Xi_A\) with the full intensity (10). The mark shape space with Hausdorff Borel structure is a standard separable metric space (the space of nonempty compact convex sets in the plane is separable in Hausdorff distance; the volume-one constraint is closed). Convergence of the finite point-process Laplace functionals for bounded nonnegative continuous functions, including constants, yields convergence in distribution to the displayed finite Poisson random measure. Here we have actually shown convergence for all bounded measurable nonnegative tests. In particular finite combinations of count indicators give the joint count laws directly. The probability of any nontriangular retained cell tends to zero by (11) and the two-limit argument.

Finally if \(t_A\) does not converge, every subsequence admits a further subsequence converging in \([0,\infty]\). Applying the marked result just proved with a constant test gives the same \(\operatorname{Poisson}(\lambda)\) total-count law on every such further subsequence. Thus the total counts converge along the original sequence without further assumptions. This completes the proof. \(\square\)

## 3. Extreme scales and the entire marked extreme process

Set \(M_A=\inf\{V_x:x\in X_{\beta_A}\cap W_A\}\), with \(M_A=+\infty\) if the window is empty. Define \(b_A=\beta_A A^{1/3}\). The following regimes exhaust every convergent subsequence of \(b_A\) in \([0,\infty]\).

**Corollary 2 (minimum survival laws).**

(a) If \(b_A\to\infty\), let \(s_A=(\beta_A^6/A)^{1/9}\). For every \(x>0\),
\[
 \Pr(M_A>x s_A)\longrightarrow \exp(-c_G x^9/\pi).
 \tag{21}
\]
(b) If \(b_A\to b\in(0,\infty)\), let \(s_A=A^{-1/3}\). Then
\[
 \Pr(M_A>x s_A)\longrightarrow \exp(-x^3 c(x/b)/\pi).
 \tag{22}
\]
(c) If \(b_A\to0\), again let \(s_A=A^{-1/3}\). Then
\[
 \Pr(M_A>x s_A)\longrightarrow \exp(-c_P x^3/\pi).
 \tag{23}
\]
In all three cases the limits are proper nondegenerate continuous survival functions. The cell attaining the minimum is asymptotically triangular in probability (if tied, choose any minimizer; the assertion that all minima are triangles also follows from the argument below).

**Proof.** The minimum exceeds a threshold \(v\) exactly when there are no retained nuclei in (9); the zero-count limiting probability in Theorem 1 is \(e^{-\lambda}\). In (a) take \(v=xs_A\), so \(t=v/\beta_A=x(\beta_A A^{1/3})^{-1/3}\to0\); then by (3)–(4) the left side of (8) tends to \(c_G x^9/\pi\) because \(A s_A^9\beta_A^{-6}=1\). In (b),(c), \(v=x A^{-1/3}\) gives \(t=x/b_A\to x/b\) or infinity, respectively, and \(Av^3=x^3\). Equations (22),(23) follow. Positivity, continuity and monotonicity of the coefficients show that these functions tend to 1 as \(x\downarrow0\) and to zero as \(x\to\infty\). In particular for large fixed \(T\) the minimum is at most \(T s_A\) with probability arbitrarily close to one for large \(A\). On that event it is among the retained cells at that threshold, all of which are triangular with probability tending to one by Theorem 1. Finally let \(T\to\infty\). \(\square\)

The same argument gives a single explicit limiting point process on all bounded rescaled-area intervals, rather than only minimum counts. Denote by \(\mathcal T^{\rm all}\) the triangle triples in (3) with arbitrary positive area, not restricted to at most 1. Define a measure on ordered triples on this larger space by the following densities:
\[
 \gamma_{\rm rep}(d\mathbf u)
       =\frac{|\Delta_0(\mathbf u)|^2}{72\pi^4}\,d\mathbf u,\qquad
 \gamma_b(d\mathbf u)
       =\frac{D_{1/b}(\mathbf u)}{6\pi}\,d\mathbf u\quad(0<b<\infty),\qquad
 \gamma_{\rm Poi}(d\mathbf u)
       =\frac1{6\pi^4}\,d\mathbf u .
 \tag{24}
\]
All are restricted to \(\mathcal T^{\rm all}\). They are locally finite on any fixed bounded area interval because the area-one integrals above are finite and scaling triples rescales each of these densities as described next.

**Theorem 3 (complete marked extreme process on area cutoffs).** In regime (a), (b), or (c) of Corollary 2, use its prescribed \(s_A\). For every fixed \(T>0\),
\[
 \sum_{x\in X_{\beta_A}\cap W_A}
   \boldsymbol1_{\{V_x\le Ts_A\}}
   \delta_{(x/\sqrt A,V_x/s_A,S_x)}
 \ \Longrightarrow\
 \text{Poisson random measure with the intensity below on }W\times(0,T]\times\mathcal S.
 \tag{25}
\]
The intensity is the product of Lebesgue location and the pushforward of the corresponding measure from (24) under \(\mathbf u\mapsto(|T(\mathbf u)|,|T(\mathbf u)|^{-1/2}T(\mathbf u))\), restricted to areas at most \(T\). More explicitly in the repulsive and Poisson regimes, respectively, it has product form
\[
 d\xi\,\frac{9c_G}{\pi}a^8\,da\,\sigma_G(dS),
 \qquad
 d\xi\,\frac{3c_P}{\pi}a^2\,da\,\sigma_P(dS),
 \tag{26}
\]
where \(\sigma_G,\sigma_P\) are the unit-area shape laws under \(Q_G,Q_P\). The transition intensity in (24) retains the exact coupled area-shape law. In particular in the endpoint regimes the unit-area shape mark and the area mark factorize exactly in the limit on every area cutoff, and the limiting location is uniform and independent of the other marks in all three regimes.

These intensities are consistent as \(T\) varies; thus (25) determines the entire limiting marked extreme process in the sense of all finite-area restrictions. The joint laws of finitely many thresholds and the order statistics follow from the same Poisson random measure (e.g. the count below \(a\) has mean \(c_Ga^9/\pi\), \(a^3c(a/b)/\pi\), or \(c_Pa^3/\pi\) in the three regimes). Consequently after the stated scaling, the extreme process is nonclustered, with sharp extreme-value and shape laws.

**Proof.** Fix \(T>0\) and apply Theorem 1 with \(v=T s_A\). In (a) its mean \(\lambda=c_G T^9/\pi\), and its limiting triple law is \(Q_G\). The area in (9) is normalized by \(T s_A\), rather than \(s_A\); equivalently multiply a triple drawn from the unit-cutoff law by \(\sqrt T\). Its triangle area then multiplies by \(T\) and its unit-area shape is unchanged. Since \(d(\sqrt T\,\mathbf u)=T^3\,d\mathbf u\), and
\(|\Delta_0(\sqrt T\,\mathbf u)|^2=T^6|\Delta_0(\mathbf u)|^2\),
the resulting raw intensity after multiplying by the mean is exactly the first density in (24) restricted to area at most \(T\). This proves the scale consistency. By the endpoint area/shape independence and \(a^9\) cumulative law on the area-one cutoff from [S27], its pushforward is the first formula in (26).

In (b) the mean is \(T^3c(T/b)/\pi\), and the limiting density of the unit-threshold triple is \(D_{T/b}/(6c(T/b))\). Multiplication by \(\sqrt T\) transforms \(D_{T/b}(\mathbf u)=D_{1/b}(\sqrt T\,\mathbf u)\); along with the Jacobian \(T^3\) this gives exactly the transition density in (24), restricted to area at most \(T\).

In (c) the same argument with mean \(c_P T^3/\pi\) and \(Q_P\) uniform on area-one triples gives the final density in (24) and the second product formula in (26). These are precisely the stated intensity measures, proving (25). Their area marginals are continuous, including in the transition regime by continuity of \(c\), so thresholds have no limit mass and the finite-cutoff laws determine the joint laws at any finite collection of thresholds. In particular the limiting first point in area order is almost surely unique, and its location is uniform independent of the remaining mark information, since the intensity factors out Lebesgue location. \(\square\)

## 4. Relation to previous extreme-value results

The prior Poisson result is essential context, not claimed anew here. Chenavier's doctoral thesis, Chapter 4, §4.1, explicitly studies smallest Poisson–Voronoi areas and their minimizing-cell shapes. Chenavier–Robert [CR] develop compound Poisson cluster limits for extreme cells of Poisson–Voronoi tessellations. Most recently the primary manuscript *Polygon integrals and the smallest Poisson-Voronoi cells*, LO-2026-0828, Theorem 1.3, gives the marked small-cell Poisson process and minimum-area law for actual Poisson nuclei, with a sharp total variation rate. That work also directly credits the author's earlier Dec. 24 small-volume density and simplex-law paper [S26], in its reference 12. Our Poisson-regime constants agree under the intensity conversion from unit intensity to \(1/\pi\); the new scope is the actual repulsive Ginibre input and the entire triangular-array thinning transition, neither requiring \(\beta_A\) to be fixed nor assuming the nuclei become independently Poisson before taking extremes. The present results are qualitative Poisson convergence for the rare marked process, not the sharp total-variation rate of the established pure-Poisson theorem.

For determinantal-process geometric statistics, Błaszczyszyn–Yogeshwaran–Yukich [BYY] establish broad limit theory under fast decay of correlation functions, including beta-Ginibre inputs. Otto [O] develops general Poisson approximation for stabilizing DPP functionals and proves a Poisson limit for *large nearest-neighbor distances* in the Ginibre model (his Theorem 2). The matrix factorization in the present proof is an elementary direct specialization to local patterns of exact four-nucleus clusters, and avoids an assumption of strong mixing of the full process. Distinct analytical ingredients necessary for the small Voronoi area problem are the local thin-cell estimates from [S27], the four-point interior-root exclusion, and the uniform repulsion-scale control of the overlapping factorial terms. The present proof uses these to verify the rare-event limit and its exact intensity, rather than claiming the general idea of Poisson approximation for determinantal processes as new.

References:
- [S27] B. Stone, *The small-area law of the Palm-typical Ginibre–Voronoi cell: ninth-power repulsion and a uniform Poisson crossover*, Jan. 2027, immutable source https://github.com/blakestone-x/math/blob/0bdb4c43a50a8b7e8fdc19a174669861fb36b126/Geometry/Goldman-Xia-GinibreVoronoi-SmallAreaExactExponent-UniformThinningCrossover-20270101/paper.md . Theorem 1 and Eqs. (8), (18), (19), (22).
- A. Goldman, *The Palm measure and the Voronoi tessellation for the Ginibre process*, Ann. Appl. Probab. 20 (2010), 90–128, DOI 10.1214/09-AAP620, https://arxiv.org/pdf/math/0610243 . Kernel (2) and standard thinning convention.
- N. Chenavier, *Valeurs extrêmes de mosaïques aléatoires*, Université de Rouen, 2013, Ch. 4, §4.1, https://www-lmpa.univ-littoral.fr/~chenavier/these.pdf .
- [CR] N. Chenavier and C. Y. Robert, *Cluster size distributions of extreme values for the Poisson–Voronoi tessellation*, arXiv:1607.04075, https://arxiv.org/abs/1607.04075 .
- [S26] B. Stone, *The unconditional small-volume density and simplex law of the typical Poisson–Voronoi cell*, Dec. 24, 2026, fixed source https://github.com/blakestone-x/math/blob/23f79f995d1650ca99dfaceeaa9ad665ff9b76a4/Probability/Shi-Xia-Poisson-Voronoi-Unconditional-Lower-Tail-Density-Simplex-Law-20261224/paper.tex .
- *Polygon integrals and the smallest Poisson–Voronoi cells*, LO-2026-0828 v1, https://research.luminaryoddities.org/LO-2026-0828/v/1/read , Theorem 1.3 and reference 12. This is the direct marked extreme-cell theorem for Poisson input.
- [BYY] B. Błaszczyszyn, D. Yogeshwaran and J. E. Yukich, *Limit theory for geometric statistics of point processes having fast decay of correlations*, Ann. Probab. 47 (2019), 835–895, DOI 10.1214/18-AOP1273, https://arxiv.org/abs/1606.03988 .
- [O] M. Otto, *Couplings and Poisson approximation for stabilising functionals of determinantal point processes*, Combin. Probab. Comput. 34 (2025), 635 ff., DOI 10.1017/S0963548325000082, https://arxiv.org/pdf/2402.08588 , Theorems 1–2 (general DPP approximation and large-nearest-neighbor Ginibre limit).

Independent exact proof and current-priority review requested.