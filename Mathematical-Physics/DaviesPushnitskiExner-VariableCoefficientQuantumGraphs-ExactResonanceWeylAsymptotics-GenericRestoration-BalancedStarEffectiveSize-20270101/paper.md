# Resonance Weyl asymptotics for variable-coefficient quantum graphs, generic restoration of the full optical length, and exact non-Weyl star phases

## Abstract

Davies's 2010 ESF problem asks for variable-coefficient graph resonance Weyl asymptotics. He [7] proves the weighted-unbalanced case and leaves the weighted-balanced density open. We establish the linear count for arbitrary weighted delta-flux graphs in the stated positive C² Sturm--Liouville and bounded real effective-potential class, with exact effective length given by a negative imaginary-axis Dirichlet-to-Neumann determinant indicator or compact Fourier support endpoint. The matching determinant is Cartwright and its zero orders equal outgoing resonance multiplicities, including internal Dirichlet poles. Full optical length is restored under broad endpoint conditions and for almost every arbitrarily small common bounded-potential shift, by monotonicity and summable exceptional measures. For nonnegative balanced Kirchhoff stars with Neumann leaves we give an explicit exact effective length, including flat endpoint potentials. No general bounded counting remainder is claimed.

## 1. Setting and statement of the main theorem

Let a finite connected metric graph consist of finitely many compact edges \(e\in E\), of positive physical lengths \(l_e\), and finitely many free half-line leads attached to its vertices \(v\in{\cal V}\). A loop has two separate incidences at the same vertex and parallel edges are allowed. Assume that there is at least one compact edge, and every vertex is incident to a compact edge. Pure isolated lead-only stars, if present as separate components, contribute only finitely many poles and can be removed. Let \(\nu_v\) be the number of leads at \(v\). The proof includes the compact case without leads.

On a compact edge use the Hilbert space \(L^2([0,l_e],w_e(x)dx)\) and differential expression
\[
       H_e u = w_e^{-1}[-(p_e u')'+q_e u],
 \tag{1}
\]
where \(p_e,w_e\) are real \(C^2\), strictly positive including the endpoints, and \(q_e/w_e\) is real bounded measurable. On a lead use the free operator \(-d^2/dx^2\) in ordinary \(L^2\). Impose continuity of the original field \(u\) at every vertex, with common value \(u_v\), and the weighted delta condition
\[
                 \sum_{e\sim v} p_e(v)\partial_{{\rm out},e}u(v)
                      +\sum_{\text{leads }\ell\sim v}\partial_{{\rm out},\ell}u(v)
                    =\alpha_v u_v,\qquad \alpha_v\in\mathbb R .
 \tag{2}
\]
Here the outgoing derivative points from the vertex into its incident edge, so it is positive at the initial endpoint of an oriented compact edge and negative at the terminal endpoint. In particular \(\alpha_v=0\) is weighted Kirchhoff. The compact-edge smoothness in (1) is a concrete sufficient setting for the following exact Liouville reduction:
\[
 s_e(x)=\int_0^x\sqrt{w_e(t)/p_e(t)}\,dt,\quad
 \ell_e=s_e(l_e),\quad a_e(s)=(p_e w_e)^{1/4}(x(s)),\quad
 \psi_e(s)=a_e(s)u_e(x(s)).
\]
The transformation is unitary onto \(L^2([0,\ell_e],ds)\), and the expression becomes
\[
                     -\psi_e''+V_e(s)\psi_e,\qquad
                 V_e=q_e/w_e+a_e''/a_e\in L^\infty(0,\ell_e;\mathbb R).
 \tag{3}
\]
The total optical length is \(L=\sum_e\ell_e\). At an incidence \(i=(e,v)\), write \(a_i=a_e(v)>0\) and \(a_i'=\partial_{{\rm out},s}a_e(v)\). The identity \(p_e\partial_{{\rm out},x}u=a_i\partial_{{\rm out},s}\psi-a_i'\psi\) gives the transformed vertex conditions
\[
 \psi_i(v)=a_i u_v,\quad u_{\ell}(v)=u_v,\quad
 \sum_{i\sim v} a_i\partial_{{\rm out},s}\psi_i(v)
       +\sum_{\ell\sim v}\partial_{{\rm out}}u_\ell(v)=\beta_v u_v,\qquad
 \beta_v=\alpha_v+\sum_{i\sim v}a_i a_i'.
 \tag{4}
\]
It is enough to work directly with (3),(4), allowing any fixed positive incidence weights \(a_i\), real \(\beta_v\), and real \(V_e\in L^\infty\). This includes cases beyond the stated principal-coefficient realization. The standard edge \(H^1\) form with trace relations (4) and the real vertex terms \(\beta_v|u_v|^2\) is closed and bounded below by the trace inequality on intervals/half-lines. Integration by parts gives the operator with edge \(H^2\) regularity and weighted conditions (4), so it is self-adjoint. In particular the analytic boundary problem used below is the actual graph Hamiltonian.

For complex momentum \(k\ne0\), require the compact-edge equation \(-\psi''+V\psi=k^2\psi\) and the outgoing lead equation \(u_\ell(x)=u_v e^{ikx}\), together with (4). Resonances are counted with their algebraic multiplicity, equivalently the algebraic eigenvalue multiplicity under exterior complex scaling of the leads. Include real embedded compactly supported eigenfunctions, as in Davies--Pushnitski [2]. Upper-half-plane outgoing eigenvalues are physical bound states; our determinant count includes them, but there are only finitely many and their inclusion has no effect on the asymptotic. Excluding \(k=0\) likewise changes the count by a finite number. We count both signs of \(\operatorname{Re}k\), the convention of [2].

At a vertex define the total internal incidence weight and the weighted-balance condition by
\[
                    b_v=\sum_{i\sim v}a_i^2,\qquad
                            \nu_v=b_v .
 \tag{5}
\]
All incidences of a loop occur in the sum. Without principal variation, \(a_i=1\), this is the usual equal number of leads and compact incidences. Weighted balance can of course fail even at a combinatorially balanced vertex.

For oriented compact edge \(e\), let \(c_e(s,k),s_e(s,k)\) denote solutions of the equation in (3) with Cauchy data \(c_e(0,k)=1,\ c_e'(0,k)=0\) and \(s_e(0,k)=0,\ s_e'(0,k)=1\). In these symbols \(s_e(s,k)\) is a solution, while \(s\) is the optical coordinate (the optical coordinate change is always understood when \(p,w\) are variable). At the terminal point abbreviate \(C_e(k)=c_e(\ell_e,k)\), \(S_e(k)=s_e(\ell_e,k)\), \(C'_e(k)=c'_e(\ell_e,k)\), \(S'_e(k)=s'_e(\ell_e,k)\). They are even entire functions of \(k\), and \(C_e S'_e-C'_e S_e=1\).

Define the finite meromorphic matrix \(M(k)\), indexed by vertices, as the weighted compact-edge outgoing DtN matrix plus the outgoing-lead and vertex terms. It is specified edgewise as follows for an edge whose initial incidence is \(i=(e,v)\) and terminal incidence \(j=(e,w)\):
\[
 \begin{array}{ll}
 M_{vv}\ \text{gets }-a_i^2 C_e/S_e,&
 M_{ww}\ \text{gets }-a_j^2 S'_e/S_e,\\
 M_{vw}\ \text{gets }a_i a_j/S_e,&
 M_{wv}\ \text{gets }a_i a_j/S_e .
 \end{array}
 \tag{6}
\]
For a loop add all four terms to the same vertex entry. Add \(ik\nu_v-\beta_v\) to \(M_{vv}\). There is no ambiguity even when multiple edges connect the same vertices. For \(k=\pm iy\) with \(y\) sufficiently large all \(S_e(k)\) are strictly positive, so (6) is an ordinary real finite matrix.

**Theorem 1 (all bounded effective potentials).** With the above conventions, let
\[
                     d_*=-\frac12\limsup_{y\to\infty}
                                    \frac{\log|\det M(-iy)|}{y},
 \tag{7}
\]
where \(\log0=-\infty\). Then \(0\le d_*\le L\), and the resonance counting function satisfies
\[
                  N(R)=\frac{2}{\pi}(L-d_*)R+o(R),\qquad R\to\infty.
 \tag{8}
\]
The coefficient is independent of arbitrary edge orientations. Equivalently let \(F(k)\) be the entire matching determinant in Section 2; it is, up to a fixed nonzero constant, \(\prod_e S_e(k)\det M(k)\) wherever the latter is nonsingular. It is the Fourier--Laplace transform \(F(k)=\langle{\cal D}(t),e^{ikt}\rangle\) of an explicitly determined distribution \({\cal D}\) supported in \([-L,L]\), with
\[
       \inf\operatorname{supp}{\cal D}=-L,\qquad
       \sup\operatorname{supp}{\cal D}=L-2d_* .
 \tag{9}
\]
Thus the width of the support of a finite determinant of convolution distributions determined by the edge equations gives the exact leading resonance coefficient divided by \(\pi\). Equations (7) or (9) give an exact coefficient formula for every real bounded potential family in this setting; evaluating (7) in terms of elementary graph invariants alone is not claimed for arbitrary signed potentials. This proves existence of the variable-coefficient linear Weyl-type asymptotic with the indicated effective length, without requiring the matching determinant to be an exponential polynomial.

**Theorem 2 (explicit full-length criteria and generic restoration).** Under Theorem 1, if every vertex is unbalanced in the sense of (5), the full optical coefficient \(N(R)\sim 2LR/\pi\) holds for arbitrary real bounded edge potentials. More generally the same coefficient holds if every weighted-balanced vertex satisfies at least one of the following conditions, which may differ among the vertices:
- \(\beta_v\ne0\).
- The effective potentials have one-sided endpoint limits at all compact incidences at \(v\) and \(\sum_{i\sim v}a_i^2 V_i(v)\ne0\).
- All effective potentials incident at \(v\) are nonnegative almost everywhere on their respective neighborhoods of that endpoint, and at least one of those potentials has positive integral in every sufficiently small endpoint neighborhood. No nonnegativity away from these neighborhoods is required.

For every fixed graph, weights and vertex constants, and every fixed bounded real effective potential family \(V_e\), replace \(V_e\) by \(V_e+t\) on all compact edges while retaining the same vertex constants. Then for Lebesgue-almost every real \(t\) the full optical coefficient holds. In particular the full-length property is dense in the real bounded-potential space with its supremum norm, even at families with arbitrary oscillatory endpoints and no endpoint traces. For continuous effective potentials there is an explicitly described open dense sufficient subset (the nonzero weighted endpoint-sum condition at all balanced vertices with \(\beta_v=0\)). Physically the common shift is obtained by \(q_e\mapsto q_e+t w_e\) in (1). No statement about genericity of finite resonance positions or a uniform counting remainder is asserted.

**Theorem 3 (exact non-Weyl star phase).** For a balanced Kirchhoff star with \(p\ge1\) compact arms of lengths \(\ell_e\), \(p\) free leads attached to the common center, Neumann conditions at the compact outer leaves, unit incidence weights and \(\beta_v=0\), take any bounded nonnegative real potential on each arm. Let \(\delta_e\) be the essential distance of its support from the center: \(\delta_e=+\infty\) for a vanishing potential, otherwise the infimum of the essential support in the coordinate from the center, belonging to \([0,\ell_e)\). Set
\[
                   \delta=\min\{\min_e\ell_e,\ \min_e\delta_e\}.
 \tag{10}
\]
Then
\[
                           N(R)=\frac2\pi(L-\delta)R+o(R).
 \tag{11}
\]
In the free case this is the known length loss \(\min_e\ell_e\); if a potential begins before the end of the shortest arm, its first essential support point determines exactly how much length is restored. A potential of arbitrarily small nonzero size reaching the central vertex, including a smooth one flat to all orders there, gives the full optical coefficient. For equal-length free arms, \(\delta=\ell\) and the effective length is \((p-1)\ell\). For \(p\ge2\), adding an arbitrary small nonnegative smooth potential reaching the vertex changes it to \(p\ell\), so the asymptotic coefficient is discontinuous at the free family even in smooth potential topologies. The \(p=1\) half-line special case is consistent with classical one-dimensional compact-support resonance theory; novelty is not claimed for that classical special case.

## 2. Entire matching determinant and multiplicities

Orient all compact edges. For edge \(e\) from incidence \(i=(e,v)\) to \(j=(e,w)\), write a general homogeneous compact-edge solution as
\[
                    \psi_e(s)=a_i u_v c_e(s,k)+h_e s_e(s,k)
\]
with unknown initial derivative \(h_e\). The endpoint condition at \(w\) is
\[
                    a_i u_v C_e(k)+h_e S_e(k)-a_j u_w=0 .
 \tag{12}
\]
The initial weighted outward derivative contributes \(a_i h_e\) to its vertex row. The terminal derivative contributes
\[
                         -a_j[a_i u_v C'_e(k)+h_e S'_e(k)]
 \tag{13}
\]
to the terminal vertex row. The outgoing leads contribute \(ik\nu_v u_v\). Each vertex row also has \(-\beta_v u_v\), and the sum of all contributions is required to be zero. This is a square linear system in the \(|E|+|{\cal V}|\) unknowns \(h_e,u_v\); let its determinant be \(F(k)\). This exactly encodes the outgoing problem, including when one or several \(S_e(k)\) vanish. In particular an internal mode with \(u_v=0\) is not lost: the variables \(h_e\) remain in (12),(13).

The Cauchy solutions are entire in \(k\) by Volterra integral iteration (Section 3), so \(F\) is entire. Wherever all \(S_e(k)\ne0\), eliminating \(h_e\) from (12) and using the Wronskian in (13) gives exactly (6); hence
\[
                     F(k)=\pm\left(\prod_e S_e(k)\right)\det M(k).
 \tag{14}
\]
The fixed sign depends on row and column ordering and is immaterial. This derivation also shows that all singularities of the right side in (14) cancel. A zero at an internal Dirichlet eigenfrequency must be examined through \(F\), not by cancelling independent terms of (14) before evaluating. The proof below establishes its correct algebraic multiplicity.

We give a direct analytic boundary-pencil argument for multiplicity, valid for bounded \(V_e\), rather than assuming multiplicity from the existence of a homogeneous matching vector. This distinction is essential for non-self-adjoint resonance problems [2, Theorem 3.1].

Exterior scale the free leads by the usual real scale \(U_\kappa f(x)=e^{\kappa/2}f(e^\kappa x)\) for real \(\kappa\); extend the differential expression and boundary conditions analytically to \(\kappa=i\theta\). On the compact edges nothing is changed. The scaled lead expression is \(-e^{-2i\theta}d^2/dx^2\); its continuity condition becomes \(u_\ell(0)=e^{i\theta/2}u_v\) and its original flux is represented by \(e^{-3i\theta/2}u_\ell'(0)\). In particular the decaying scaled homogeneous wave \(e^{i k e^{i\theta}x}e^{i\theta/2}u_v\) gives exactly \(ik u_v\) in (12),(13)'s vertex equation. The scaled operator \(H_\theta\) is closed on the corresponding edgewise \(H^2\) domain: the differential operator plus the vertex trace conditions is closed by the elementary one-dimensional graph-norm \(H^2\) estimates. Its essential spectrum is the lead ray \(e^{-2i\theta}[0,\infty)\) by a finite-rank resolvent difference with the all-Dirichlet separation, as also follows directly from the boundary coordinate construction below. No analyticity of an interior potential is required since the scaling only acts on free leads.

For a fixed nonzero \(k_0\) with \(\operatorname{Re}k_0\ge0\) and \(\operatorname{Im}k_0\le0\), choose \(0<\theta<\pi\) with \(\operatorname{Im}(k_0e^{i\theta})>0\). This is possible also for a purely negative imaginary \(k_0\) by choosing \(\theta>\pi/2\). The same inequality holds on a small complex neighborhood of \(k_0\), and \(k^2\) lies off the essential ray there. Upper-half-plane zeros with \(\operatorname{Re}k\ge0\) can instead use \(\theta=0\) since \(\operatorname{Im}k>0\). The other half-plane in real part follows by reflection \(k\mapsto-\overline k\), since the data are real and \(F(-\overline k)=\overline{F(k)}\). In particular it suffices to verify multiplicity in the indicated neighborhoods.

Here is the analytic factorization in full detail. Let \(\mathcal H\) be the edgewise sum of \(L^2\) spaces after Liouville transformation, and \(\mathcal D_{\max}\) the edgewise direct sum of \(H^2\) intervals and half-lines with its usual Sobolev norm. Introduce the vertex unknowns \(u_v\) as additional independent coordinates in \(\mathcal D_{\max}\times\mathbb C^{|{\cal V}|}\). Define \(\mathcal B\) on that space to be all \(2|E|+n_{\rm lead}\) continuity residuals (weighted endpoint traces minus the prescribed incidence times \(u_v\)) and the \(|{\cal V}|\) weighted flux residuals (including the complex scaling lead factors). This is a fixed bounded map to a finite-dimensional space. It is surjective: set the auxiliary \(u_v=0\), prescribe independently every edge or lead endpoint value to produce the requested continuity residuals, and prescribe outgoing derivatives at the endpoints to meet each flux residual, using one incidence with its nonzero coefficient at each vertex; endpoint value and derivative traces may be prescribed independently by smooth edge functions, and on a lead by compactly supported smooth functions near zero. A loop has two independent endpoint traces. Therefore \(\mathcal D_{\max}\times\mathbb C^{|{\cal V}|}\) splits as its closed kernel plus a fixed finite-dimensional complement. Its kernel identifies with \(\operatorname{Dom}H_\theta\) by dropping the uniquely determined \(u_v\), with equivalent graph norm.

Consider the analytic bounded operator pencil between these fixed Banach spaces
\[
 (\psi,u)\ \longmapsto\
               \big((H_{\max,\theta}-k^2)\psi,\ \mathcal B(\psi,u)\big)
         \quad \text{into }\mathcal H\times\mathbb C^{2|E|+n_{\rm lead}+|{\cal V}|}.
 \tag{15}
\]
Using the above splitting and subtracting the analytic upper off-diagonal block associated with the finite complement, (15) is analytically equivalent, by invertible operator factors, to \((H_\theta-k^2)\oplus I\) on its domain and the finite complement. On the other hand an inhomogeneous compact-edge solution of \((-\partial_s^2+V_e-k^2)\psi=f_e\) is specified uniquely by its two initial traces and \(f_e\), by an analytic Volterra solution map \(L^2\to H^2\) plus the two homogeneous Cauchy solutions. The map and its inverse (forcing and initial traces) are bounded between the stated Sobolev spaces locally uniformly in \(k\); analytic dependence follows from the Volterra equation. On each lead, the analogous data are \(f_\ell\) and the value at zero: the half-line Dirichlet resolvent for \(-e^{-2i\theta}d^2/dx^2-k^2\), analytic in this neighborhood off the lead ray, gives the homogeneous-boundary solution, and the prescribed value multiplies the decaying wave \(e^{ike^{i\theta}x}\). Thus these data, together with \(u_v\), are another analytic coordinate isomorphism identifying the domain of (15) with \(\mathcal H\) times the finite-dimensional space of all edge/lead data and vertex variables.

In these coordinates (15) is block triangular with first block the identity on \(\mathcal H\); subtracting the analytic forcing-dependent boundary traces leaves a finite square matrix on the homogeneous initial/lead values and \(u_v\). Its initial-edge and lead-continuity equations eliminate the compact initial values and the lead values by a fixed invertible diagonal or identity block, leaving exactly the matrix of (12),(13). In particular its determinant is a fixed nonzero multiple of \(F(k)\). These analytic equivalences are valid through all zero values of \(S_e(k)\), since no division by such values is used.

It follows that wherever \(F(k)\ne0\), \(H_\theta-k^2\) has a bounded inverse; and all singularities off the lead ray are isolated finite-multiplicity eigenvalues, provided the entire \(F\) is not identically zero (this will also follow from the positive imaginary-axis asymptotics below, or from self-adjoint resolvent existence before continuation). The finite-dimensional reduction moreover gives algebraic multiplicity. To justify this last step precisely, at an isolated eigenvalue \(k_0^2\ne0\) use the Riesz spectral decomposition of \(H_\theta\): on the complementary spectral space \(H_\theta-k^2\) is analytically invertible, and on its finite generalized eigenspace the determinant of \(H_\theta-k^2\) vanishes to order equal to its dimension, since \(k^2-k_0^2\) has a simple zero at \(k_0\). Analytic invertible factors and addition of identity summands do not change this order: locally a finite matrix analytic germ can be diagonalized by holomorphic invertible row/column factors into its elementary zero powers (the elementary Smith form over convergent power-series germs); the orders are equally the local root-chain multiplicities of the analytic pencil and invariant under precisely these equivalences. Equivalently use the ordinary analytic Fredholm multiplicity index and its additivity under products of locally invertible analytic factors. Applying this to the two reductions of (15) shows that \(\operatorname{ord}_{k_0}F\) is exactly this algebraic multiplicity, not merely geometric multiplicity. It is independent of the exposing angle since \(F(k)\) is independent of \(\theta\).

This establishes the required resonance interpretation. The finitely many upper-half-plane bound states do not affect (8). For completeness their finiteness follows by the quadratic-form min--max comparison to the all-edge Dirichlet separation: requiring all vertex values zero costs at most \(|{\cal V}|\) linear conditions on the graph form domain. On that subspace the operator is a finite union of compact Dirichlet edges, each with finitely many negative eigenvalues since \(V_e\) is bounded, and nonnegative free Dirichlet leads. The negative index of the full form is at most the sum of these indices plus \(|{\cal V}|\). Any outgoing zero in the strict upper half-plane is an \(L^2\) eigenfunction of the self-adjoint unscaled operator, hence has \(k^2\) real and negative and is one of these finitely many bound states. The zero at the origin has finite order and is ignored.

## 3. Cartwright class, support formula, and unconditional linear count

For every compact edge, the Cauchy solutions satisfy
\[
 \begin{aligned}
 c_e(s,k)&=\cos ks+\int_0^s\frac{\sin k(s-t)}k V_e(t)c_e(t,k)\,dt,\\
 s_e(s,k)&=\frac{\sin ks}k+\int_0^s\frac{\sin k(s-t)}k V_e(t)s_e(t,k)\,dt .
 \end{aligned}
 \tag{16}
\]
The removable singularity at \(k=0\) is interpreted in the usual way. Differentiation in \(s\) gives the analogous equations with differentiated free terms and cosine kernels. Entire dependence follows by uniform convergence of the Volterra series on compact sets of \(k\); bounded \(V\) suffices. For \(|k|\ge1\), write \(\xi=|\operatorname{Im}k|\). From \(|\cos kt|,|\sin kt|\le e^{\xi t}\), rescale each equation by \(e^{-\xi s}\) and apply the elementary Volterra/Gronwall bound. At the terminal endpoint this gives constants depending only on the fixed coefficients and edge:
\[
 |C_e|+|S'_e|\le C e^{\ell_e\xi},\quad
 |S_e|\le C |k|^{-1} e^{\ell_e\xi},\quad
 |C'_e|\le C |k| e^{\ell_e\xi}.
 \tag{17}
\]
By enlarging constants, polynomial times these exponential bounds hold for all \(k\).

It is important that the matching determinant grows like a single exponential length contribution per edge, not twice that length. We justify the sharp bound despite the transfer coefficients occurring in both (12) and (13). In the row of (12), separate its transfer part (supported in the two variable columns \(u_v,h_e\), with coefficients \(a_i C_e,S_e\)) from its remaining constant part. In each vertex row separate its constant/linear-in-\(k\) contributions (initial derivatives, lead and vertex terms) and the sum of terminal edge transfer rows (supported for terminal edge \(e\) in the same two columns, with coefficients \(-a_j a_i C'_e,-a_j S'_e\)). Multilinear expansion of the determinant over these finite row choices produces terms where the transfer part of any edge can occur at most twice: once in its own endpoint row, and once as its terminal-edge contribution to a vertex row. When both appear for the same edge, their exterior product in these two columns is the constant
\[
                    -a_i a_j(C_e S'_e-C'_e S_e)=-a_i a_j .
 \tag{18}
\]
If those columns are unavailable because of other row selections, the term is zero. Equation (18) is exact independent of \(V_e\). Thus every surviving multilinear term contains exponential growth (17) from at most one transfer row of each edge; double occurrences reduce to a constant. This remains true for loops: the vertex and endpoint rows are distinct and the same two columns govern the transfer part even if \(v=w\). Therefore
\[
                         |F(k)|\le C(1+|k|)^N e^{L|\operatorname{Im}k|}
 \tag{19}
\]
for fixed finite \(C,N\), using only the finite number of rows. On the real axis the bound is polynomial. In particular \(F\) is of Cartwright class once shown nonzero, since \(\int_{\mathbb R}\log^+|F(x)|/(1+x^2)\,dx<\infty\).

For real \(y\to+\infty\), the edge hyperbolic values satisfy
\[
 \begin{aligned}
 S_e(iy)=S_e(-iy)&=\frac{e^{y\ell_e}}{2y}(1+O(y^{-1})),\\
 \frac{C_e(iy)}{S_e(iy)}&=y+O(y^{-1})+O(y e^{-2y\ell_e}),\\
 \frac{S'_e(iy)}{S_e(iy)}&=y+O(y^{-1})+O(y e^{-2y\ell_e}),\\
 S_e(iy)^{-1}&=O(y e^{-y\ell_e}).
 \end{aligned}
 \tag{20}
\]
The first and fourth follow directly from (16),(17): the difference from \(\sinh(y\ell_e)/y\) is bounded in absolute value by \(C e^{y\ell_e}/y^2\), via the Volterra integral and (17). For the diagonal ratios, use the Dirichlet-to-Neumann variational interpretation and comparison below, which gives the sharper \(O(1/y)\) instead of a mere relative \(O(1/y)\) leading bound. Namely for \(|V|\le M\), set \(y_\pm=\sqrt{y^2\pm M}\) for \(y>\sqrt M\). The solution with boundary values 1 at an endpoint and 0 at the other is positive, and the Dirichlet energy \(\int(|u'|^2+(y^2+V)|u|^2)\) is minimized by it. Its minimum equals the negative outgoing derivative (by integration by parts). Monotonicity with respect to the potential yields
\[
                y_-\coth(y_-\ell_e)\le C_e/S_e
                   \le y_+\coth(y_+\ell_e),
 \tag{21}
\]
and the same for \(S'_e/S_e\) by reversing the edge, using the real self-adjoint equation. Since \(y_\pm=y+O(y^{-1})\), (20) follows; the first line also proves \(S_e>0\) for large \(y\).

At \(k=iy\), the matrix \(M\) has diagonal \(-y(\nu_v+b_v)-\beta_v+O(y^{-1})+O(y e^{-c y})\) and off-diagonal \(O(y e^{-c y})\), with \(c>0\) the shortest optical edge length. Loops contribute only exponentially small off-diagonal addends to the diagonal. Every \(\nu_v+b_v>0\). Thus \(y^{-1}M(iy)\) converges to an invertible diagonal matrix, and
\[
        \lim_{y\to\infty}y^{-1}\log|\det M(iy)|=0,\qquad
        \lim_{y\to\infty}y^{-1}\log|F(iy)|=L .
 \tag{22}
\]
This also proves that \(F\) is not identically zero and has the exact upper indicator \(L\).

The lower indicator is, by (14),(20),
\[
                 h_F(-\pi/2)=L+
                     \limsup_{y\to\infty}y^{-1}\log|\det M(-iy)|.
 \tag{23}
\]
Now apply the classical Cartwright--Levinson theorem: for a nonzero entire Cartwright function, the total number of its zeros in \(|k|\le R\), counted with multiplicity, equals \(R/\pi\) times the width of its vertical indicator diagram, i.e.,
\((h_F(\pi/2)+h_F(-\pi/2))R/\pi+o(R)\). A zero at the origin does not affect this asymptotic. This is the standard theorem on the distribution of zeros of exponential-type Cartwright functions, e.g. [5, Lecture 17, Theorem 1]; it does not require an exponential polynomial. Equations (22),(23) yield (7),(8). The upper bound \(h_F(-\pi/2)\le L\) follows from (19), so \(d_*\ge0\); the nonnegative indicator width gives \(h_F(-\pi/2)\ge-L\), so \(d_*\le L\). The multiplicity proof in Section 2 and the possible finite bound-state correction finish the resonance count.

The Fourier-support formula can also be made precise. The Paley--Wiener--Schwartz theorem applied to (17),(19) gives unique compactly supported distributions for every terminal Cauchy coefficient with support in \([-\ell_e,\ell_e]\), and for \(F\) with support in \([-L,L]\) in the convention \(F(k)=\langle{\cal D},e^{ikt}\rangle\). One obtains \({\cal D}\) explicitly as a finite determinant expansion of convolutions of those edge distributions and the point-supported distributions for the constant and \(ik\) coefficients. The edge distributions themselves are uniquely specified by the convergent Volterra equations (16) (cosine corresponds to the two endpoint point masses, sine divided by \(k\) to half the indicator of the interval; products of their transforms are convolutions). Thus this formula uses a finite determinant, the prescribed one-dimensional edge equations, and known distribution operations, without finding any complex zeros.

For a nonzero distribution of compact support the endpoint of its support equals the corresponding extreme Fourier--Laplace indicator. In one dimension this follows from the usual support theorem, or directly by combining Paley--Wiener--Schwartz and Phragmen--Lindelof in the upper/lower quadrants. To see the nontrivial reverse bound in the lower half-plane, suppose the indicator along \(-iy\) is \(h\). For every \(b>h\), \(F(-iy)e^{-by}\) is bounded for \(y\ge0\). The function \(F(k)e^{-ibk}/(k-i)^{N+1}\) is analytic in the lower half-plane, has bounded values on both its imaginary and real boundary rays by (19) with increased \(N\) if necessary, and has order at most one, strictly smaller than the critical order two for a quadrant. Phragmen--Lindelof bounds it in each lower quadrant. This gives the polynomial bound with lower-half-plane exponential coefficient \(b\); the corresponding upper estimate from (19) and the asymmetric interval version of Paley--Wiener--Schwartz give \(\operatorname{supp}{\cal D}\subset[-L,b]\) whenever \(b>-L\). Let \(b\downarrow h\), and use the obvious forward support bound for equality. The upper endpoint argument with signs reversed is identical. Here \(h\ge-L\) from the Cartwright width, so the intervals are nonempty. In particular (22) forces \(\inf \operatorname{supp}{\cal D}=-L\), and (23) gives (9). Thus the asymptotic coefficient equals the width of this compact support divided by \(\pi\), as claimed.

## 4. Full Weyl from endpoint data

We analyze the matrix \(M(-iy)\) at negative imaginary momentum. For an incidence \(i=(e,v)\) use the coordinate \(t\in[0,\ell_e]\) directed from \(v\). Let \(u_{i,V}(t,y)\) be the positive real solution
\[
       -u''+(y^2+V_i(t))u=0,\qquad u(0)=1,\quad u(\ell_e)=0 .
\]
For \(y^2>\|V_i\|_\infty\) this exists uniquely by the positive Dirichlet form (or by the Cauchy solution). The maximum principle gives positivity in the interior; weak comparison gives
\[
                 u_{+,D}(t)\le u_{i,V}(t,y)\le u_{-,D}(t),
 \quad
 u_{\pm,D}(t)=\frac{\sinh(y_\pm(\ell_e-t))}{\sinh(y_\pm\ell_e)}.
 \tag{24}
\]
For example the difference solves the one-dimensional positive-coefficient Dirichlet problem with source of sign dictated by \(V\mp M\); testing its negative part proves the claim for bounded measurable potentials. On \(0\le t\le a<\ell_e\), for all sufficiently large \(y\), these comparison functions are bounded below by \(c_a e^{-y_+t}\) and above by \(C_a e^{-y_-t}\). In fact an upper bound \(C e^{-y_-t}\) holds on the whole interval. Let \(d_i(y)=-u'_{i,V}(0,y)\). This equals \(C_e/S_e\) or \(S'_e/S_e\) according to the orientation; the Wronskian comparison identity with the free edge solution \(u_{i,0}\) is
\[
 d_i(y)-y\coth(y\ell_e)
                      =\int_0^{\ell_e} V_i(t)u_{i,V}(t,y)u_{i,0}(t,y)\,dt .
 \tag{25}
\]
It follows by integrating \(u_{i,V}''u_{i,0}-u_{i,V}u_{i,0}'' =V_i u_{i,V}u_{i,0}\): at the far endpoint both solutions vanish, and at zero their values are one. This formula and (24) also yield (20),(21) and will measure the small reflection at balanced vertices.

If \(V_i(t)\to V_i(0)\) essentially as \(t\downarrow0\), substitute \(t=x/y\) into (25). The rescaled comparison functions for each fixed \(x\ge0\) tend to \(e^{-x}\) as \(y\to\infty\); the integrand is dominated by \(C\|V_i\|_\infty e^{-x}\) for all large \(y\), extending by zero for \(x>y\ell_e\). Dominated convergence gives
\[
                     y(d_i(y)-y)\ \longrightarrow\ \tfrac12 V_i(0).
 \tag{26}
\]
The free correction \(y\coth(y\ell_e)-y=O(y e^{-2y\ell_e})\) is negligible here. This argument is valid for continuous endpoint limits, and actually more generally whenever the essential one-sided limit exists. No differentiability of the potential is needed.

Now suppose that \(V_i\ge0\) almost everywhere on \([0,\eta_i]\) at every incidence \(i\) of a fixed vertex \(v\), and for one incidence \(i_0\) the integral of \(V_{i_0}\) on every sufficiently small such interval \([0,\varepsilon]\) is strictly positive. Choose \(0<\eta<\min_i(\eta_i,\ell_e/2)\). The possibly negative contributions to (25) from \(t>\eta\) are bounded in magnitude by \(C y^{-1}e^{-2y_-\eta}\) using (24). For any fixed \(0<\varepsilon<\eta\) on that distinguished incidence, its local positive integral in (25) is at least \(c_\varepsilon e^{-(y+y_+)\varepsilon}\int_0^\varepsilon V_{i_0}(t)dt\); both factors in the product of solutions have positive exponential lower bounds on this interval. All other local integrals are nonnegative, and all free corrections \(y\coth(y\ell_e)-y\) are nonnegative. It follows for all sufficiently large \(y\) that
\[
       R_v(y):=\sum_{i\sim v}a_i^2(d_i(y)-y)>0,\qquad
                  \lim_{y\to\infty}y^{-1}\log R_v(y)=0 .
 \tag{27}
\]
Indeed the upper bound is \(O(1/y)+O(y e^{-2cy})\) from (20), and for every arbitrarily small fixed \(\varepsilon\) the lower exponential estimate with exponent arbitrarily close to \(-2\varepsilon\) survives the exponentially smaller negative tail. Positivity near the endpoint is sufficient; no sign condition in the rest of the graph is hidden in this conclusion.

Write
\[
        M(-iy)=\operatorname{diag}(D_v(y))+E(y),\qquad
        D_v(y)=y(\nu_v-b_v)-\beta_v-\sum_{i\sim v}a_i^2(d_i(y)-y),
 \quad \|E(y)\|\le C y e^{-cy}.
 \tag{28}
\]
Here \(E\) contains all cross-endpoint terms from (6), including a loop's cross terms at the same vertex. The norm estimate follows from (20) and \(c=\min_e\ell_e>0\). At an unbalanced vertex \(D_v(y)\sim(\nu_v-b_v)y\). At a balanced vertex with \(\beta_v\ne0\), it tends to \(-\beta_v\). At a balanced vertex with \(\beta_v=0\) and nonzero endpoint weighted sum, (26) gives
\(D_v(y)\sim -(2y)^{-1}\sum_i a_i^2V_i(v)\).
Lastly if both previous tests are unavailable but the endpoint sign condition holds, (27) gives \(D_v(y)=-R_v(y)\ne0\) and logarithmic rate zero. Thus in each of the asserted cases, \(\lim_{y\to\infty} y^{-1}\log|D_v(y)|=0\) and the diagonal coefficient is nonzero eventually. As there are finitely many vertices and \(E(y)\) is exponentially small, \(\|\operatorname{diag}(D)^{-1}E(y)\|\to0\). Taking determinants in (28),
\[
              \det M(-iy)=\left(\prod_v D_v(y)\right)(1+o(1)),
 \quad
                 \lim_{y\to\infty}y^{-1}\log|\det M(-iy)|=0 .
\]
Hence \(d_*=0\) in (7), proving the first part of Theorem 2. In particular nonnegative smooth potentials that are flat at a weighted-balanced endpoint may still restore the full coefficient, as long as some positive potential reaches the endpoint. Checking only a finite jet would miss this phenomenon.

## 5. Generic restoration for every bounded signed potential family

We now remove all endpoint hypotheses for a generic one-dimensional perturbation, including bounded potentials with no endpoint limits. Fix \(T>0\) and consider the shifts \(t\in[-T,T]\). On compact edges replace \(V_e\) by \(V_e+t\). All constants in the comparison and high-imaginary-frequency estimates of Sections 3--4 can be chosen uniformly for this compact shift interval, since the effective \(L^\infty\) bound is then uniform.

Let \(d_i(y,t)\) denote the negative outgoing derivative in Section 4 for \(V_i+t\). It is differentiable in real \(t\) for all sufficiently large \(y\), with
\[
                            \partial_t d_i(y,t)
                                  =\int_0^{\ell_e} u_{i,V+t}(s,y)^2\,ds .
 \tag{29}
\]
For a direct proof subtract the two homogeneous equations at \(t+h,t\), integrate their Wronskian as in (25), and divide by \(h\); the derivative follows by continuous dependence of the Dirichlet solution on \(t\) (uniform invertibility of the strictly positive Dirichlet problem, or the formulas in terms of Cauchy solutions). Formula (29) is also the usual variational derivative of the minimal energy from (21). Uniform comparison (24) shows that
\[
                              \partial_t d_i(y,t)\ge c_i/y
 \tag{30}
\]
for all large \(y\) and all \(t\in[-T,T]\): integrate on \(0\le s\le1/y\), where the lower comparison is bounded below by a positive constant independent of the shift. This interval lies in the edge for all large \(y\).

For every vertex let \(D_v(y,t)\) be the diagonal part of (28) with all shifted potentials. Then it is strictly decreasing as a function of \(t\), with derivative \(\partial_t D_v(y,t)\le-c_v/y\) for every sufficiently large \(y\), uniformly on the interval, since each vertex has an internal incidence with \(a_i>0\). This estimate holds independent of balance; the unbalanced vertices in fact already have a large leading diagonal.

For a fixed \(\varepsilon>0\) and integer \(j\) sufficiently large, monotonicity and (30) imply
\[
 \left|\{t\in[-T,T]: |D_v(j,t)|< e^{-\varepsilon j}\}\right|
                          \le \frac{2}{c_v}j e^{-\varepsilon j}.
 \tag{31}
\]
The sets are measurable by continuity. Their measures are summable over integers \(j\). By Borel--Cantelli, for almost every \(t\) all sufficiently large \(j\) satisfy \(|D_v(j,t)|\ge e^{-\varepsilon j}\). Intersect these full-measure sets over all finitely many vertices and all positive rational \(\varepsilon\); then for that same almost every \(t\),
\[
            \lim_{j\to\infty,\ j\in\mathbb N}
                        j^{-1}\log |D_v(j,t)|=0
                         \qquad\text{for every }v.
\]
The upper bound follows directly from (20),(28), where all diagonal entries are \(O(j)\). Choose \(\varepsilon<c/2\) in the lower bound (with \(c\) from (28)). The uniform off-diagonal estimate shows that diagonal normalization yields \(I+o(1)\) along these integers; hence \(\lim_{j\to\infty}j^{-1}\log|\det M(-ij,t)|=0\). The general bound \(M(-iy,t)=O(y)\) on all large real \(y\) gives limsup at most zero; along the integers the rate is zero. Therefore (7) gives \(d_*=0\) for almost every \(t\in[-T,T]\). Taking \(T\) through the positive integers proves the all-real shift assertion. There is no uniformity-in-\(t\) claim outside the stated measure result; exceptionally resonant cancellations may persist on a null set of shifts.

In particular full optical length can be restored by arbitrarily small common constant shifts from every bounded real coefficient family. If the effective potentials are continuous, the endpoint sums at balanced vertices with \(\beta_v=0\) define finitely many nontrivial continuous real affine functionals of the family. Their simultaneous nonzero locus is open dense in the supremum topology of continuous potentials: along a common constant shift, each such functional has positive slope \(b_v\), so only finitely many shifts are excluded. This subset is contained in the full Weyl-length region by Section 4. This last assertion is about an explicitly open dense sufficient subset, not an assertion that the entire full Weyl set is open.

## 6. Exact effective size for a balanced star with arbitrary nonnegative potentials

Consider the star of Theorem 3, orienting all compact arms from the center \(v\) toward their respective Neumann leaves \(w_e\). All incidence weights equal one. The matrix \(M(-iy)\) of (6) has leaf diagonal \(-S'_e/S_e\), no off-diagonal interactions between leaves, and center diagonal \(p y-\sum C_e/S_e\). For large \(y\), each leaf block is nonzero and asymptotic to \(-y\). Eliminating the leaves by the Schur complement gives
\[
        \det M(-iy)=
               \left(\prod_e -\frac{S'_e(-iy)}{S_e(-iy)}\right)
                                  \left[\sum_e (y-d_e^N(y))\right],
 \tag{32}
\]
where \(d_e^N(y)\) is the negative initial derivative of the solution of
\[
       -u''+(y^2+V_e)u=0,\qquad u(0)=1,\quad u'(\ell_e)=0.
\]
This identity can be checked directly using the Wronskian, giving \(d_e^N=C'_e/S'_e\), or interpreted as the effective center flux after solving the physical Neumann condition on each leaf. Since \(S'_e/S_e\sim y\), these leaf factors contribute no exponential type.

The Neumann analogues of (24),(25) hold:
\[
 \begin{aligned}
  \frac{\cosh(y_+(\ell_e-s))}{\cosh(y_+\ell_e)}
     &\le u_{e,V,N}(s,y)
       \le\frac{\cosh(y_-(\ell_e-s))}{\cosh(y_-\ell_e)},\\
   d_e^N(y)&=y\tanh(y\ell_e)+I_e(y),\\
   I_e(y)&=\int_0^{\ell_e} V_e(s)u_{e,V,N}(s,y)u_{e,0,N}(s,y)\,ds .
 \end{aligned}
 \tag{33}
\]
The positivity and comparison follow by the same positive Dirichlet-at-zero, Neumann-at-leaf energy inequality (test the negative part, with Neumann boundary terms zero); integrating the Wronskian at the endpoints gives the identity because both terminal derivatives vanish. With bounded potentials and \(y\) large, the cosh ratio is comparable to \(e^{-y_\pm s}\) uniformly on the entire arm, with fixed constants \(1/2\) and 2, including at the terminal endpoint. All \(I_e(y)\ge0\). If \(V_e=0\), \(I_e=0\). Otherwise with \(\delta_e\) as in (10), the upper bound
\[
             I_e(y)\le C y^{-1}e^{-(y+y_-)\delta_e}
 \tag{34}
\]
follows by integrating over \(s\ge\delta_e\). For every \(\varepsilon>0\) with \(\delta_e+\varepsilon<\ell_e\), the integral of \(V_e\) over \([\delta_e,\delta_e+\varepsilon]\) is strictly positive by the definition of essential support, so the lower bound
\[
 I_e(y)\ge c_\varepsilon
                    e^{-(y+y_+)(\delta_e+\varepsilon)}
 \tag{35}
\]
holds. Consequently \(\lim y^{-1}\log I_e(y)=-2\delta_e\) for every nonzero arm potential, with the extended interpretation \(-\infty\) for zero potentials.

The remaining bracket in (32) is
\[
      H(y)=P(y)-Q(y),\quad
      P(y)=\sum_e y[1-\tanh(y\ell_e)],\qquad Q(y)=\sum_e I_e(y).
 \tag{36}
\]
Write \(\ell_{\min}=\min_e\ell_e\), \(a=\min_e\delta_e\). By explicit positivity and \(1-\tanh x=2/(e^{2x}+1)\),
\[
                  P(y)\sim 2 m_{\min} y e^{-2y\ell_{\min}},
 \tag{37}
\]
where \(m_{\min}\) is the number of shortest arms. If \(a<\ell_{\min}\), (34),(35) give the rate \(-2a\) for \(Q\), and the negative \(Q\) term dominates the positive \(P\) exponentially. Thus \(H\ne0\) eventually with logarithmic rate \(-2a\). If \(a\ge\ell_{\min}\), (34) and \(y-y_-=O(1/y)\) show that
\(Q(y)\le C y^{-1}e^{-2y\ell_{\min}}\), or \(Q=0\) if all potentials vanish. The positive \(P\) term dominates even at equal support and leaf distances, by the two missing polynomial powers of \(y\). Hence \(H\ne0\) eventually with logarithmic rate \(-2\ell_{\min}\). In both cases
\[
                  \lim_{y\to\infty}y^{-1}\log|\det M(-iy)|
                      =-2\min(\ell_{\min},a).
\]
Equations (7)--(8) prove exactly (10)--(11). This proof covers arbitrary bounded nonnegative potentials, not just piecewise constant examples or a nonzero endpoint jet.

The free star gives \(L-\ell_{\min}\), consistent with the constant-coefficient non-Weyl theorem of Davies--Pushnitski [2] and the effective-length methods in [3,4]. With equal arms and \(p\ge2\), combining (11) with the free graph makes the change of coefficient explicit. For instance take on one arm \(V_\epsilon(s)=\epsilon e^{-1/s^2}\) for \(s>0\), extended by zero at \(s=0\); this is smooth and flat at the center, nonnegative, and its essential support reaches the center. For every \(\epsilon>0\) (11) gives the full coefficient; as \(\epsilon\to0\) it tends to the free potential in every fixed smooth norm, whose coefficient is strictly smaller. One may also choose a smooth potential supported in \([\delta,\ell)\) to obtain a prescribed partial restoration for every \(0<\delta<\ell_{\min}\). The exact dependence on support distance, rather than amplitude or any endpoint jet, is the new mechanism in this class.

## 7. Relation to the historical problem and literature

The source [1] is the actual 2010 ESF question “The Weyl law for resonances of operators with variable coefficients on graphs,” which states that constant-coefficient assumptions were then used and asks to extend to self-adjoint second-order elliptic operators with variable coefficients. It precisely notes the obstacle of counting zeros of an entire function not expressible in closed form. Theorem 1 gives the linear asymptotic for general real bounded effective potentials after a concrete \(C^2\) Liouville reduction of positive principal and weight coefficients; its effective length is given exactly by a finite real-axis DtN indicator or Fourier support. He [7] already proves the weighted-unbalanced case for variable principal coefficients. Theorem 2 identifies broad classes of full-length graphs and an almost-every-shift restoration result even in signed bounded-potential families without endpoint traces. Theorem 3 gives an explicit non-Weyl phase on a broad graph family. This addresses the stated variable-coefficient asymptotic problem in the described elliptic class; it does not assert an explicit combinatorial expression for every effective size, the strongest \(O(1)\) counting remainder in arbitrary variable coefficients, or arbitrary nonlocal vertex conditions.

The prior [2] (Davies--Pushnitski, Analysis & PDE 2011) established \(N(R)=2WR/\pi+O(1)\) and the exact balanced-vertex criterion for free Kirchhoff edges. Their Theorem 3.1 proves the algebraic multiplicity equality for the free matching determinant via a trace formula. Our matching idea and non-Weyl terminology are inherited from [2]; the present extensions concern the exact all-weighted-balance Cartwright/support and hyperbolic DtN formula, a local analytic factorization proof of multiplicity not dividing through Dirichlet poles, and the restoration mechanisms. He [7] already establishes the variable-coefficient weighted-unbalanced Weyl law with Liouville transformation, matching determinant and Cartwright analysis, and gives a weighted-balanced zero-density example. That paper explicitly leaves the general density under weighted balance open. We credit those results and method, not claim the first variable-coefficient unbalanced law. Exner's collaborators and Lipovský [3,4] established constant-coefficient general-coupling, magnetic and effective-size refinements; in particular a nonzero delta strength at a formerly free balanced vertex can already remove its cancellation in the free theory. We credit that effect and do not claim it first. Classical one-dimensional compact-support resonance Weyl laws [6], including the half-line/line mechanisms when the graph reduces to one dimension, are likewise antecedents. Cartwright--Levinson and Paley--Wiener--Schwartz are classical analytic tools; they are applied, not established, here.

The direct primary Davies problem, Davies--Pushnitski and He [7] were inspected. Scoped current, raw registry and own-tree queries identified [7] as the exact unbalanced antecedent, not a matching all-balanced indicator, generic shift and star theorem.

[1] E. B. Davies, *The Weyl law for resonances of operators with variable coefficients on graphs*, 2010 ESF, actual problem sheet: https://nsa.fjfi.cvut.cz/problems/01_ESF_2010/2010-02/2010-02_ESF_Davies.pdf .

[2] E. B. Davies and A. Pushnitski, *Non-Weyl resonance asymptotics for quantum graphs*, Analysis & PDE 4 (2011), 729--756, arXiv:1003.0051. https://arxiv.org/abs/1003.0051 . Actual §1 definition of resonance and Theorem 1.2, §2.3 exterior scaling, Theorem 3.1 zero multiplicity and §§4--5 trace proof. Their constant-coefficient result and stronger free remainder are explicitly credited.

[3] E. B. Davies, P. Exner and J. Lipovský, *Non-Weyl asymptotics for quantum graphs with general coupling conditions*, Journal of Physics A: Mathematical and Theoretical 43 (2010), 474013; arXiv:1004.0856. General-coupling balanced-vertex exceptions for constant-coefficient edges; actual §8 Lemma 8.2 and Theorem 8.3 include weighted constant-speed edges.

[4] J. Lipovský, *On the effective size of a non-Weyl graph*, Journal of Physics A: Mathematical and Theoretical 49 (2016), 375202; arXiv:1507.04176. https://arxiv.org/abs/1507.04176 . Free-edge effective size and pseudo-orbit method.

[5] B. Ya. Levin, *Lectures on Entire Functions*, Translations of Mathematical Monographs 150, American Mathematical Society, 1996, Lecture 17, Theorem 1 (Cartwright--Levinson); standard Paley--Wiener--Schwartz support theorem.

[6] M. Zworski, *Distribution of poles for scattering on the real line*, Journal of Functional Analysis 73 (1987), 277--296. Classical compact-support one-dimensional resonance Weyl law; the star \(p=1\) is not claimed as a novelty.

[7] Z. He, *A variable-coefficient resonance Weyl law on weighted-unbalanced quantum graphs*, December 2026, [WRS-P001236, version 1](https://worldresearchstate.com/research/papers/WRS-P001236/v/1/paper.pdf). The paper's theorem gives the full optical coefficient for weighted-unbalanced graphs with positive C² principal coefficients, bounded real lower-order potential, weighted Kirchhoff matching and free leads. Its conclusion explicitly leaves the general weighted-balanced resonance density open. The Liouville, Wronskian matching determinant and Cartwright method are credited.

Proof status: complete analytical proof. Independent cold reconstruction checked the Liouville and form signs, matching determinant multiplicity through internal Dirichlet poles, exterior-power/Wronskian estimate, Cartwright support indicator, common-shift restoration and balanced-star law. A separate exact algebra diagnostic is supplied in `diagnostic.py` with saved output `diagnostic.txt`; it checks finite determinant and Schur identities, not the full analytic theorem.
