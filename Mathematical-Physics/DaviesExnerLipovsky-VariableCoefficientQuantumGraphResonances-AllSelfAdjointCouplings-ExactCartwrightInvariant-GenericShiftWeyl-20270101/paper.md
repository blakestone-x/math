# Variable-coefficient graph resonance asymptotics for all self-adjoint endpoint couplings, and generic full Weyl restoration

## Abstract

We extend the variable-coefficient resonance theorem of [1] from weighted delta-flux couplings to arbitrary self-adjoint finite endpoint conditions, even if they mix geographically distinct vertices or carry complex phases. Each finite compact edge may have an arbitrary bounded real effective potential after Liouville transformation; leads are free. For all these couplings the resonance count is asymptotically linear, with the exact coefficient given by a compressed finite Dirichlet-to-Neumann determinant on the negative imaginary momentum axis and equivalently by an explicit compactly supported Fourier distribution. The upper indicator is always the total optical length. Remarkably, for every graph, every self-adjoint endpoint relation and every real bounded initial edge-potential family, almost every arbitrarily small common constant shift on the compact edges restores the full optical coefficient. The proof uses a positive edge Gram bound for the derivative of the hyperbolic Dirichlet-to-Neumann map, together with the exact observation that any near-zero eigenvector of the large negative-axis boundary matrix must have a substantial internal endpoint component. This handles arbitrary mixtures of resonant and nonresonant boundary subspaces, including decoupled lead-only channels. We also give explicit deterministic sufficient tests through the compressed leading, constant, and first inverse-frequency block, and prove openness and density of one directly testable sufficient subset for continuous effective potentials. The prior general self-adjoint coupling criterion of Davies--Exner--Lipovský pertains to constant-coefficient edges; He [6] established the variable-coefficient full Weyl law for weighted-unbalanced Kirchhoff graphs. Both are credited.

## 1. General endpoint model

Consider a finite collection of compact intervals \([0,\ell_e]\), with real bounded measurable \(V_e\), and a finite collection of half-line leads. The expression on an interval is \(-d^2/ds^2+V_e\) and on a lead is \(-d^2/dx^2\), in the direct-sum ordinary \(L^2\) space. We permit no leads or no compact edges, and any finite number of graph components. Put \(L=\sum_e\ell_e\). The finite endpoint trace vector \(\phi\in\mathbb C^D\), \(D=2|E|+n_{\rm lead}\), includes both endpoints of each compact edge and the origin of each lead. Let \(\phi'\) be the corresponding vector of derivatives directed from an endpoint into its edge.

Every self-adjoint finite endpoint boundary relation for these second-order expressions can be written in the form
\[
                    \phi=Uu,\qquad U^*\phi'=\Lambda u,
 \tag{1}
\]
where \(U:\mathbb C^r\to\mathbb C^D\) is an isometry onto the allowed trace subspace, \(0\le r\le D\), and \(\Lambda\) is a Hermitian \(r\times r\) matrix. Indeed the Green boundary form is the standard finite symplectic form on the pair \((\phi,\phi')\); a self-adjoint relation has a maximal isotropic subspace in it. Project the relation onto its first trace coordinate to obtain the allowed subspace \(V=\operatorname{im}U\); the differences of allowed second traces at fixed \(\phi=0\) are exactly \(V^\perp\) by isotropy and dimension. The projected second trace on \(V\) is therefore a single-valued self-adjoint map of \(\phi\) on \(V\), giving \(\Lambda\) in its orthonormal basis. Conversely (1) is such a maximal self-adjoint relation. This is the standard equivalent description of the \(A\phi+B\phi'=0\) matrix conditions. Vertex-local couplings correspond to direct-sum subspaces and \(\Lambda\)'s across the vertices; no such locality restriction is made in (1). Complex entries are allowed.

The usual closed form on the edgewise \(H^1\) functions with trace \(\phi\in\operatorname{im}U\), with vertex term \(\langle u,\Lambda u\rangle\), is lower bounded and closed by the finite endpoint trace inequality. By integration by parts its operator is the expression above with edgewise \(H^2\) domain satisfying (1). Thus (1) defines a legitimate self-adjoint Schrödinger graph Hamiltonian; exterior complex scaling is performed only on the free leads.

Variable principal/weight coefficients as in [1] are included. For \(-w^{-1}(p u')'+w^{-1}q u\) with positive \(C^2\) coefficients \(p,w\) on each compact edge and real bounded \(q/w\), the Liouville transform \(s=\int\sqrt{w/p}\), \(\psi=(pw)^{1/4}u\) gives optical length \(\ell_e\) and bounded effective potential \(V=q/w+a''/a\) with \(a=(pw)^{1/4}\). The physical trace pairs \((u,p\partial_{\rm out}u)\) transform at each incidence into \((a^{-1}\psi,a\partial_{\rm out}\psi-a'\psi)\). This real invertible transformation preserves the Green boundary form. Thus any self-adjoint relation among the physical weighted trace pairs becomes a relation of the form (1) for the transformed trace pairs. It does not have to remain weighted delta-coupling. No regularity weaker than that required by this stated bounded effective-potential transformation is asserted for the variable principal coefficients.

Split \(U=(U_c,U_l)^T\) into compact-endpoint and lead-endpoint blocks. For each compact edge use the even entire solutions \(c_e(s,k),s_e(s,k)\) of \(-\psi''+V_e\psi=k^2\psi\) with initial data \(c(0)=1,c'(0)=0\) and \(s(0)=0,s'(0)=1\). Abbreviate their terminal values as \(C_e,S_e,C'_e,S'_e\). The weighted variant of [1] is now replaced by the ordinary compact-endpoint DtN matrix
\[
        D_c(k)=\bigoplus_e
          \begin{pmatrix}
                -C_e(k)/S_e(k)&1/S_e(k)\\
                 1/S_e(k)&-S'_e(k)/S_e(k)
          \end{pmatrix},
 \tag{2}
\]
in an ordering of endpoint pairs. This is a meromorphic matrix; off its Dirichlet poles, its action maps the compact endpoint values to outward derivatives. Define
\[
               M(k)=U_c^*D_c(k)U_c+ik\,U_l^*U_l-\Lambda .
 \tag{3}
\]
When \(r=0\), interpret \(M\) as the empty matrix with determinant one. On the outgoing wave \(e^{ikx}\) on a lead, \(ik\) is its derivative-to-value ratio.

**Theorem 1 (all self-adjoint endpoint relations).** Let \(F(k)\) be the entire matching determinant constructed below, with
\[
                               F(k)=\pm\prod_e S_e(k)\det M(k)
 \tag{4}
\]
where the right side is initially interpreted away from Dirichlet poles and then analytically continued. It is not identically zero. It has polynomial growth on the real axis and exponential type bounded by \(L\) with a polynomial prefactor, and
\[
                  \lim_{y\to\infty}y^{-1}\log|F(iy)|=L.
 \tag{5}
\]
Its nonzero zeros, counting orders, are exactly the algebraic outgoing resonances (including real embedded eigenvalues and the finitely many upper-half-plane bound states). Therefore, under the two-sided momentum convention of Davies--Pushnitski [2],
\[
 N(R)=\frac{2W}{\pi}R+o(R),\qquad
 W=L+\frac12\limsup_{y\to\infty}y^{-1}\log|\det M(-iy)|,\qquad
                    0\le W\le L .
 \tag{6}
\]
Here one may omit the finitely many upper-half-plane bound states from \(N(R)\). Equivalently the coefficient in (6) is \(1/\pi\) times the support width of the compactly supported Fourier distribution of (4), whose support is in \([-L,L]\) and whose left endpoint is exactly \(-L\). The case \(L=0\) is included and gives \(W=0\) (in fact \(F(k)\) is then a polynomial and the resonance count bounded). The coefficient formula is exact even when the compact graph is not locally coupled and \(\Lambda,U\) are complex. It does not require a closed-form exponential polynomial, nor assert an elementary combinatorial value of \(W\) for every potential.

**Theorem 2 (generic full Weyl restoration for all couplings).** Keep \(U,\Lambda\) and all compact lengths fixed. For any initial bounded real potential family, replace \(V_e\) by \(V_e+t\) on every compact edge, leaving the leads free. For Lebesgue-almost every \(t\in\mathbb R\), the coefficient in (6) is the full optical length \(W=L\). In particular the full-length property is dense in the supremum norm of bounded real potential families along this single common-shift direction. The statement holds for arbitrary self-adjoint endpoint relations, including any number of pure-lead decoupled boundary channels. If \(L=0\), it is trivial.

One can also state deterministic sufficient tests. Set
\[
                H=U_l^*U_l-U_c^*U_c,\qquad
 P=\text{orthogonal projection onto }\ker H,\quad Q=I-P .
 \tag{7}
\]
The full coefficient holds for every bounded potential if \(H\) is invertible, or if the compression \(P\Lambda P\) on \(\ker H\) is invertible (the latter includes the empty kernel case by convention). More generally suppose the effective potentials have finite one-sided endpoint limits and let \(V_b\) be the diagonal matrix of those compact endpoint values in the ordering of (2). On \(P\mathbb C^r\) let \(R_0\) be the orthogonal projection onto the nullspace of \(P\Lambda P\). Write \(H_Q=QHQ|_{Q\mathbb C^r}\), invertible on its space. If the Hermitian matrix
\[
 R_0\left[
        \frac12 U_c^* V_b U_c
          +\Lambda Q H_Q^{-1}Q\Lambda
       \right]R_0
 \quad\text{is invertible on }R_0\mathbb C^r ,
 \tag{8}
\]
then \(W=L\). If \(Q=0\), interpret the second term as zero. If \(R_0=0\) the criterion is vacuous. For continuous effective potentials (8) defines an open dense sufficient subset for full length for each fixed coupling, since a common shift \(t\) adds \((t/4)I\) to the compressed matrix in (8). This is not a claim that the full-length property itself is open in every topology.

The preceding results cover the general variable-coefficient extension asked by Davies in the concrete regular elliptic setting specified above, even for arbitrary global self-adjoint endpoint relations. They complement the more explicit star formula and local endpoint support tests in [1]. General free-edge self-adjoint couplings and their effective-size classification were established by Davies--Exner--Lipovský [3]; we claim neither their free-edge criterion nor a general constant-coefficient result as new. The new claims involve bounded variable potentials, arbitrary coupling endpoint compression, the Cartwright indicator formula and generic restoration under a common potential shift.

## 2. Entire matching determinant for arbitrary relations

The proof adapts the edge transfer argument from [1], with the only new issue being the large coupling subspace \(U\); we give the factors explicitly. Order the compact endpoints as initial and terminal incidence pairs, and split the corresponding rows of \(U\) into row functionals \(\rho_i,\rho_j:\mathbb C^r\to\mathbb C\). They are not assumed to be distinct, nonzero or associated with a local vertex. For edge \(e\) from incidence \(i\) to \(j\) set its initial trace to \(\rho_i u\) and its initial derivative to the additional scalar variable \(h_e\); write the solution
\[
                       \psi_e(s)=(\rho_i u)c_e(s,k)+h_e s_e(s,k).
\]
The terminal value requirement is the single row
\[
                   C_e(k)\rho_i u+S_e(k)h_e-\rho_j u=0 .
 \tag{9}
\]
The two compact outward derivative contributions to the \(r\)-dimensional vector of projected fluxes are
\[
             \rho_i^* h_e
                  -\rho_j^*\big(C'_e(k)\rho_i u+S'_e(k)h_e\big).
 \tag{10}
\]
Here \(\rho_j^*\) is the adjoint column, so the terminal term is a rank-one linear map of the unknown pair \((u,h_e)\). Leads with endpoint values \(U_lu\) give projected flux \(ik U_l^*U_l u\). Summing (10) over edges, adding the lead flux and subtracting \(\Lambda u\), gives the required \(r\) flux rows. Together with (9) this is a square \((|E|+r)\)-dimensional homogeneous system; its determinant \(F(k)\) is entire. If \(r=0\), the system just says \(S_e h_e=0\), and \(F=\prod_e S_e\), corresponding to all endpoint Dirichlet conditions. If \(|E|=0\), it says \((ik I-\Lambda)u=0\) since \(U_l^*U_l=I\); its determinant is a polynomial. Empty products/determinants are interpreted as one.

Eliminating \(h_e\) from (9) wherever \(S_e\ne0\) and using \(C_e S'_e-C'_eS_e=1\) gives exactly (2)--(4). A homogeneous solution gives a genuine outgoing eigenfunction, and vice versa; the \(h_e\) variables ensure internal Dirichlet frequencies are not lost.

We record the algebraic multiplicity argument, without dividing through any vanishing \(S_e\). For nonzero \(k_0\) in the right lower half-plane including the negative imaginary boundary, choose \(0<\theta<\pi\) with \(\operatorname{Im}(k_0 e^{i\theta})>0\), possible also on that negative imaginary boundary. On the leads scale the expression by \(-e^{-2i\theta}d^2/dx^2\) and the traces by \(u_{\ell,\rm phys}(0)=e^{-i\theta/2}u_\ell(0)\), \(u'_{\ell,\rm phys}(0)=e^{-3i\theta/2}u_\ell'(0)\). On the compact endpoints leave the traces unchanged. The allowed physical trace vector is still \(Uu\) with projected physical flux \(\Lambda u\). These conditions are fixed at the chosen angle and the scaled lead homogeneous solution with prescribed physical value decays as \(e^{ike^{i\theta}x}\). Its physical derivative equals \(ik\) times its physical value. The same construction at \(\theta=0\) handles strict upper-half-plane zeros, where they are self-adjoint bound states.

The boundary residual map from the maximal edgewise \(H^2\) domain augmented by \(\mathbb C^r\) to \(\mathbb C^{D+r}\), mapping \((\psi,u)\) to \((\phi_{\rm phys}-Uu,U^*\phi'_{\rm phys}-\Lambda u)\), is bounded and onto: take \(u=0\) and prescribe all endpoint values arbitrarily; derivative trace vectors are independent of the value traces and can be chosen, since \(U^*\) is onto, to meet the requested projected derivatives. This remains true if there are isolated pure-lead channels or \(r=0\). Edgewise trace assignments are realized by smooth interval functions or compactly supported smooth half-line functions. Hence the augmented maximal domain splits into the kernel, naturally \(\operatorname{Dom}H_\theta\), and a fixed finite-dimensional complement. The bounded analytic augmented operator pencil consisting of \(H_{\max,\theta}-k^2\) and the boundary residuals is analytically equivalent to \((H_\theta-k^2)\oplus I\) by eliminating that complement. The graph-norm and Sobolev-norm topologies on the kernel are equivalent by one-dimensional elliptic \(H^2\) estimates, so this reduction is between fixed Banach spaces.

On any neighborhood of \(k_0\) where \(\operatorname{Im}(ke^{i\theta})>0\), replace the maximal-domain coordinates by inhomogeneous forcing on each edge plus two compact initial traces and one scaled lead value. This is an analytic isomorphism: on a compact edge use the Volterra inhomogeneous solution with its initial data and bounded \(V_e\); on a lead use the analytic Dirichlet resolvent off its essential ray and the decaying homogeneous wave. Its inverse is just the expression and the indicated traces. Adjoin the unchanged variable \(u\). In these coordinates the augmented pencil is equivalent to the identity on the forcing Hilbert space plus a finite homogeneous boundary matrix. The continuity rows eliminate all initial compact values and lead values by invertible fixed diagonal blocks, leaving precisely (9),(10), hence \(F(k)\). This elimination never divides by an edge \(S_e(k)\).

For clarity on multiplicity, these analytic equivalences preserve the local elementary zero powers of the singular finite matrix. One way to see it is the local analytic Fredholm multiplicity index: multiplication by locally analytic invertible factors and addition of an identity block do not alter it. Alternatively reduce the finite part to Smith form over convergent power-series germs at \(k_0\) and count its elementary powers; analytic equivalence preserves root-function chains and their partial multiplicities. For \(H_\theta-k^2\), the local Riesz spectral decomposition at the isolated eigenvalue \(k_0^2\) splits off its finite generalized eigenspace; the complementary pencil is analytic invertible, and the finite determinant has order equal to the dimension of that generalized eigenspace because \(k^2-k_0^2\) vanishes simply. Thus \(\operatorname{ord}_{k_0}F\) is the actual algebraic eigenvalue multiplicity of the scaled problem. The isolated finite-type nature follows from the same finite-dimensional factorization (or from the finite-rank resolvent difference with all-Dirichlet leads/edges); the graph operator has a resolvent point since the nonzero determinant on the upper imaginary axis will be explicit below. This reproduces the role of the trace-formula multiplicity proof of [2], without restricting the potential or coupling.

For complex \(U,\Lambda\), compact DtN has the relation \(D_c(-\overline k)=D_c(k)^*\) because the edge potentials are real, its two endpoint matrix is symmetric, and its Cauchy coefficients are even. Equation (3) then gives \(M(-\overline k)=M(k)^*\), since \(\Lambda\) is Hermitian and \(-i\overline k\) is the conjugate of \(ik\). The determinant identity (4) yields \(F(-\overline k)=\overline{F(k)}\) away from the Dirichlet poles and hence everywhere by holomorphic reflection. This accounts for the second real half-plane. Finitely many strict upper-half-plane zeros are bound states as before: all endpoint Dirichlet traces set to zero have codimension at most \(r\) in the form domain, and on that subspace there are finitely many negative compact-edge eigenvalues and no negative free-lead eigenvalues. Thus the full self-adjoint negative index is finite. Real embedded eigenvalues and purely negative imaginary resonances are included by the above exposing angles. This proves the claimed multiplicity interpretation.

## 3. Sharp Cartwright type and exact effective length

For each edge the Volterra equations of [1, §3] are, explicitly,
\[
 c(s,k)=\cos ks+\int_0^s\frac{\sin k(s-t)}k V(t)c(t,k)\,dt,\quad
 s(s,k)=\frac{\sin ks}k+\int_0^s\frac{\sin k(s-t)}k V(t)s(t,k)\,dt .
\]
They give \(C_e,S'_e=O(e^{\ell_e|\operatorname{Im}k|})\),
\(S_e=O(|k|^{-1}e^{\ell_e|\operatorname{Im}k|})\), and
\(C'_e=O(|k|e^{\ell_e|\operatorname{Im}k|})\) for \(|k|\ge1\), with uniform constants for bounded families of potentials. The proof is by Gronwall after multiplication by \(e^{-s|\operatorname{Im}k|}\); the differentiated equations use cosine kernels. Near \(k=0\) all Cauchy coefficients are bounded and entire.

We verify that the coupling compression has not enlarged the determinant type. Expand each compact endpoint row (9) into its transfer part \(C_e\rho_i u+S_e h_e\) and its remaining \(-\rho_j u\). Expand each flux row into its polynomial terms and its terminal transfer contributions from the different edges in (10). For a fixed edge \(e\), its terminal transfer contribution to any of the \(r\) flux rows is a scalar multiple (the corresponding component of \(-\rho_j^*\)) of the **same** row functional \(C'_e\rho_i u+S'_e h_e\). Therefore every determinant term selecting terminal transfer contributions from this same edge in two different flux rows vanishes: those rows are proportional. In a surviving term that edge's transfer data occurs at most once in a flux row and once in its own endpoint row. If both occurrences are selected, their exterior product reduces to the Wronskian:
\[
      (C_e\,\rho_i+S_e\,h_e^*)\wedge
      (C'_e\,\rho_i+S'_e\,h_e^*)
             =(C_eS'_e-C'_eS_e)\rho_i\wedge h_e^*
             =\rho_i\wedge h_e^* .
 \tag{11}
\]
Here the row \(\rho_i\) is extended by zero to the initial-derivative coordinates and \(h_e^*\) denotes their \(e\)-th coordinate row. The identity holds even if \(\rho_i=0\), in which case the wedge is simply zero. Since neither then carries an exponential factor, each nonzero term in the finite expansion grows by at most \(e^{\ell_e|\operatorname{Im}k|}\) per edge, not twice that value. The remaining factors are fixed or polynomial in \(k\). Hence
\[
                          |F(k)|\le C(1+|k|)^N e^{L|\operatorname{Im}k|}.
 \tag{12}
\]
In particular the real-axis logarithmic positive part has finite Cartwright integral.

For large real \(y>0\), all edge Dirichlet determinants \(S_e(\pm iy)\) are real positive, and the estimates from [1, §3] give
\[
 S_e(\pm iy)=\frac{e^{y\ell_e}}{2y}(1+O(y^{-1})),\qquad
                         D_c(\pm iy)=-y I_c+O(y^{-1}) .
 \tag{13}
\]
Here the off-diagonal entries of each \(D_c\) block are \(O(y e^{-y\ell_e})\), and the diagonal estimate follows by variational comparison to the potentials \(\pm\|V_e\|_\infty\):
\(d_{e,\pm}\) lies between \(y_-\coth(y_-\ell_e)\) and \(y_+\coth(y_+\ell_e)\), with \(y_\pm=\sqrt{y^2\pm\|V_e\|_\infty}\). The estimate is uniform over bounded real potentials.

Because \(U\) is an isometry, \(U_c^*U_c+U_l^*U_l=I\). Thus (3) at the upper axis gives
\[
                 M(iy)=-y I_r-\Lambda+O(y^{-1}).
 \tag{14}
\]
No allowed trace vector can evade the leading term by mixing pure-lead and pure-internal coordinates on this axis. In particular \(\det M(iy)\sim(-y)^r\) as \(y\to\infty\), interpreted as one when \(r=0\). Combining (4),(13) proves (5) and nontriviality of \(F\). The exact lower indicator is \(L+\limsup_{y\to\infty}y^{-1}\log|\det M(-iy)|\). Apply the Cartwright--Levinson zero-counting theorem as in [1, §3], giving (6), since the upper indicator equals \(L\). The bound \(W\le L\) follows from (12) and \(W\ge0\) from the nonnegative indicator width. Paley--Wiener--Schwartz likewise gives the stated compactly supported distribution in \([-L,L]\), defined by the finite convolution determinant of the Cauchy coefficients, and the exact support endpoints follow by the indicator endpoint theorem (or the direct quadrant Phragmen--Lindelof argument in [1]). These results use actual algebraic resonance multiplicities by Section 2. This proves Theorem 1.

## 4. Negative-axis matrix and deterministic tests

Set \(G_c=U_c^*U_c\), \(G_l=U_l^*U_l\). Thus \(G_c,G_l\ge0\), \(G_c+G_l=I\), \(H=G_l-G_c=I-2G_c\), with eigenvalues in \([-1,1]\). At \(k=-iy\), (3),(13) give the Hermitian matrix
\[
                         M_y=yH-\Lambda+E_y,\qquad
                              \|E_y\|=O(y^{-1}).
 \tag{15}
\]
Here \(H\) is independent of the compact potentials. Pure-lead allowed directions have \(G_c=0\) and \(H=+1\) on the corresponding vector; pure-internal ones have \(H=-1\). The potentially cancelling directions are exactly \(P=\ker H\), on which \(G_c=G_l=I/2\). They are the general-coupling version of weighted-balanced traces.

If \(H\) invertible, (15) gives \(\det M_y=y^r\det H(1+o(1))\). If \(H\) has a kernel, decompose \(P,Q=I-P\). The \(Q\)-block \(QM_yQ\) is invertible for large \(y\) with inverse \(y^{-1}H_Q^{-1}+O(y^{-2})\) (the \(Q=0\) case is empty). Eliminate it by Schur complement. The effective \(P\)-block is
\[
                 K_y=PM_yP-PM_yQ(QM_yQ)^{-1}QM_yP
                           =-P\Lambda P+O(y^{-1}).
 \tag{16}
\]
If \(P\Lambda P\) invertible on \(P\mathbb C^r\), this block has nonzero limiting determinant. Hence in each of these cases \(\lim y^{-1}\log|\det M_y|=0\) and \(W=L\).

When \(V_e\) have finite one-sided endpoint limits, the scaled-integral argument (25)--(26) in [1] gives
\[
                         E_y=-\frac1{2y} U_c^* V_b U_c+o(y^{-1}),
 \tag{17}
\]
since cross-endpoint DtN entries are exponentially small. Substitute (17) into the Schur expansion (16):
\[
    K_y=-P\Lambda P
         -\frac1y P\left[\tfrac12 U_c^*V_b U_c
                              +\Lambda QH_Q^{-1}Q\Lambda\right]P
          +o(y^{-1}).
 \tag{18}
\]
In the first term split its kernel \(R_0\) from its orthogonal complement inside \(P\) (possibly empty). On the complement the constant limiting matrix is invertible. Off-diagonal blocks relative to this split are \(O(y^{-1})\), because \(P\Lambda P\) leaves both subspaces invariant and vanishes on its kernel. The subsequent Schur complement on \(R_0\) is thus exactly minus \(y^{-1}\) times the matrix in (8), up to \(o(y^{-1})\), since the second elimination contributes \(O(y^{-2})\). If (8) invertible, all determinant factors have only polynomial growth or decay. Again \(W=L\).

For \(V_b\mapsto V_b+tI_c\), the matrix inside (8) adds
\((t/2)R_0 G_c R_0=(t/4)R_0\) because \(R_0\le P\). For real \(t\), each eigenvalue thus shifts by \(t/4\), excluding at most \(\operatorname{rank}R_0\) shifts. This criterion is continuous in the one-sided endpoint values; for continuous potential families its invertible locus is open dense in the supremum topology. This gives the deterministic assertions of Theorem 2. The term \(\Lambda QH_Q^{-1}Q\Lambda\) in (8) is crucial when the allowed balanced and unbalanced directions are coupled by the fixed boundary operator; simply inspecting the compressed potential without this term would not produce the correct first effective block.

## 5. Generic restoration without endpoint traces

We prove the almost-every-common-shift statement for all bounded signed effective potentials, whether or not they have endpoint limits. Fix a shift interval \([-T,T]\). Write \(V_e+t\) for the perturbed potentials, \(M_y(t)=M(-iy;t)\) and \(D_c(-iy;t)\) for the corresponding DtN matrix. All estimates (13),(15) are uniform in \(t\) on this interval. The matrix \(M_y(t)\) is Hermitian for all sufficiently large \(y\) and all real \(t\) in the interval. It is analytic in \(t\) there by the invertible positive Dirichlet form on each edge.

We need a uniform bound on its derivative. Let \(w=(w_0,w_\ell)\in\mathbb C^2\) be any boundary trace vector on a single compact interval, and let \(\psi_{t,w}\) solve
\[
                 -\psi''+(y^2+V+t)\psi=0,\quad
                            \psi(0)=w_0,\quad\psi(\ell)=w_\ell .
\]
This Dirichlet problem is uniquely solvable for large \(y\). Its outgoing-DtN quadratic form is the negative minimum of the positive edge energy with boundary trace \(w\), as follows by integration by parts. Differentiating the minimum (or subtracting the two equations as a Green identity) gives
\[
           -\frac{d}{dt}\langle w,D_e(-iy;t) w\rangle
                                      =\int_0^\ell|\psi_{t,w}(s)|^2 ds .
 \tag{19}
\]
Here \(D_e\) is the \(2\times2\) block in (2). The derivative in (19) is well-defined for bounded potentials by analytic dependence of the invertible Dirichlet problem; the identity can be obtained by comparing \(t,t+h\) and passing to the limit. There is a constant \(c>0\), uniform in the bounded shift interval and for all large \(y\), such that
\[
                         \int_0^\ell|\psi_{t,w}(s)|^2 ds
                                      \ge \frac{c}{y}(|w_0|^2+|w_\ell|^2).
 \tag{20}
\]
To prove (20), let \(p_0,p_\ell\) be the real positive solutions with endpoint values \((1,0),(0,1)\); then \(\psi=w_0p_0+w_\ell p_\ell\). The uniform Dirichlet comparison with hyperbolic sinh ratios for \(y_\pm=\sqrt{y^2\pm M}\), \(M\) a fixed upper bound for \(\|V+t\|_\infty\), gives
\[
    \|p_0\|_2^2,\|p_\ell\|_2^2\ge c_0/y,\qquad
    |\langle p_0,p_\ell\rangle|\le C\ell\, e^{-y_-\ell}.
\]
For the lower diagonal bounds integrate near the respective endpoint on an interval of length \(1/y\), where the lower comparison is uniformly positive; for the cross term use the pointwise bounds \(p_0(s)\le C e^{-y_-s}\), \(p_\ell(s)\le C e^{-y_-(\ell-s)}\). The resulting \(2\times2\) Gram matrix is bounded below by \(c/y\) times identity for all sufficiently large \(y\). This proves (20) for arbitrary complex trace coefficients, including destructive interference phases. Taking the minimum constant over finitely many edges and compressing by \(U_c\), (19),(20) yield the operator inequality
\[
                       -\partial_t M_y(t)\ \succeq\ (c/y)G_c .
 \tag{21}
\]
Pure-lead boundary vectors may make \(G_c\) singular; it would be incorrect to use a strictly negative derivative on the whole allowed trace space. We now isolate the small eigenvalues, which is the key.

Let \(u\) be any unit vector of an eigenspace of \(M_y(t)\) with eigenvalue \(|\lambda|\le1\). From (15),
\[
               y H u=(\lambda I+\Lambda-E_y)u,\qquad
                       \|H u\|\le C/y,
\]
where \(C\) is uniform in the shift interval. Since \(G_c=(I-H)/2\),
\[
                   \langle u,G_c u\rangle\ge \tfrac12(1-C/y)\ge\tfrac14
 \tag{22}
\]
for all sufficiently large \(y\). This works for every vector of the eigenspace, not just a chosen eigenvector or a basis; the entire near-zero spectral eigenspace has the same lower bound on the norm of its compact part. More generally if a unit vector is in the spectral subspace of all eigenvalues in \([-1,1]\), then \(\|M_y(t)u\|\le1\), so the same proof of (22) applies. Thus degeneracies and near-degeneracies cause no gap in the derivative estimate.

Let \(\lambda_1(t)\le\cdots\le\lambda_r(t)\) be the ordered real eigenvalues of \(M_y(t)\) at fixed \(y\). They are Lipschitz on the compact shift interval by the finite-dimensional Weyl inequality and analytic matrix dependence; they are nonincreasing by (21) and the min--max principle. For almost every \(t\) they have a derivative, and whenever \(|\lambda_j(t)|\le1\),
\[
                              \lambda'_j(t)\le -c/(4y).
 \tag{23}
\]
Indeed at simple eigenvalues this is the normalized eigenvector derivative/Hellmann--Feynman identity, using (21),(22). At a multiple eigenvalue, the directional first-order eigenvalue variations are the eigenvalues of the derivative compressed to its eigenspace, by elementary Hermitian perturbation theory (or analytic Hermitian eigenvalue branches). The entire relevant eigenspace obeys (22), and (21) bounds every such compressed Rayleigh quotient. The ordered branches therefore obey (23) at every differentiability point, including multiple eigenvalues. This proof does not require an eigenvalue to remain simple or a choice of branches over the whole shift interval.

For \(0<\delta<1\), the set \(\{t:|\lambda_j(t)|<\delta\}\) is an interval (possibly empty) by continuity and monotonicity; on the interval (23) holds almost everywhere. Absolute continuity then bounds its length by \(8y\delta/c\). In particular for fixed \(\varepsilon>0\) and sufficiently large integer \(y=s\),
\[
 \left|\left\{t\in[-T,T]:
    \min_{1\le j\le r}|\lambda_j(t)|<e^{-\varepsilon s}\right\}\right|
                   \le (8r/c)s e^{-\varepsilon s}.
 \tag{24}
\]
If \(r=0\), there is no bad set and the conclusion below holds automatically. If a channel has zero internal compression on the whole allowed eigenspace, then \(H=I\) there; its eigenvalues are far from zero for large \(y\), as reflected in (22). Thus decoupled lead-only modes or singular internal compressions do not invalidate (24).

The right side of (24) is summable over positive integers \(s\). For each positive rational \(\varepsilon\), Borel--Cantelli implies that for almost every shift \(t\) all large integers \(s\) have \(|\lambda_j(t)|\ge e^{-\varepsilon s}\) for all \(j\). Intersect these full-measure sets over positive rational \(\varepsilon\). At each such \(t\),
\[
             \lim_{s\to\infty,\ s\in\mathbb N}
                            s^{-1}\log|\det M_s(t)|=0,
\]
because \(\|M_s(t)\|=O(s)\) from (15) gives the upper bound and the simultaneous eigenvalue lower bounds give the matching limiting lower logarithmic rate. The same norm estimate gives upper limsup at most zero on all sufficiently large real \(y\), so the limsup in (6) equals zero for this \(t\). This proves \(W=L\) for almost every shift in \([-T,T]\), and taking positive integer \(T\) proves the result on the whole real axis. If there are no compact edges, \(L=0\) and Theorem 1 already gives \(W=L=0\).

For variable principal/weight coefficients, adding a common effective \(t\) corresponds to \(q_e\mapsto q_e+t w_e\), so it leaves the transformed endpoint relation and all optical lengths fixed. The theorem therefore restores the full optical coefficient within the same arbitrary self-adjoint coupling and the same variable principal coefficients by arbitrarily small shifts of the bounded lower-order potential.

## 6. Relation to the historical and free-edge problems

The 2010 ESF problem of Davies [4] asks for resonance Weyl asymptotics of self-adjoint second-order elliptic graph operators with variable coefficients, pointing to the need to handle entire matching functions beyond closed-form exponential polynomials. The present result gives the linear asymptotic and exact indicator/support expression for all graph Hamiltonians in the stated positive \(C^2\) principal/weight, bounded effective-potential class and all finite self-adjoint endpoint relations. The explicit full-length tests and the generic common-shift theorem show that exact free-edge non-Weyl cancellations are unstable under almost every arbitrarily small bounded potential shift, even at the most general coupling. We do not claim a bounded counting remainder for arbitrary potentials or an elementary formula for the effective size when the lower indicator is smaller than \(L\).

Davies--Pushnitski [2] established the sharp free Kirchhoff resonance law and the balanced-vertex criterion, with \(O(1)\) remainder. Davies--Exner--Lipovský [3] extended the free theory to general self-adjoint couplings, including a criterion in terms of the energy-dependent vertex effective scattering eigenvalues, and considered weighted edges. In their setting the matching determinant is a generalized exponential polynomial; the present edge transfer functions are not in general exponential polynomials. Their free coupling and weighted-balance results, including the weighted model in §8 Lemma 8.2 and Theorem 8.3, are explicitly credited. He [6] established the variable-principal-coefficient weighted-unbalanced Weyl law with the Liouville, matching determinant and Cartwright approach, and explicitly left general weighted-balanced density open. That exact antecedent is credited; the present theorem treats arbitrary finite self-adjoint endpoint conditions and all bounded signed effective potentials. The new conclusions here are the unconditional variable-potential Cartwright formula in the full finite endpoint coupling class, and the generic common potential shift restoration, plus the exact compressed endpoint test (8) in that variable coefficient setting. This proof also supplies a direct analytic-boundary-pencil multiplicity argument at all Dirichlet frequencies, continuing [1].

[1] Companion, *Resonance Weyl asymptotics for variable-coefficient quantum graphs, generic restoration of the full optical length, and exact non-Weyl star phases* (2027), Sections 2--6. [Companion paper](../DaviesPushnitskiExner-VariableCoefficientQuantumGraphs-ExactResonanceWeylAsymptotics-GenericRestoration-BalancedStarEffectiveSize-20270101/paper.md). Contains the weighted delta-flux theorem, local signed/flat endpoint tests, and exact nonnegative balanced-star effective length. Its elementary Cartwright and endpoint comparison arguments are used as detailed antecedents here.

[2] E. B. Davies and A. Pushnitski, *Non-Weyl resonance asymptotics for quantum graphs*, Analysis & PDE 4 (2011), 729--756, arXiv:1003.0051, https://arxiv.org/abs/1003.0051 . Theorem 1.2, Theorem 3.1 and exterior scaling.

[3] E. B. Davies, P. Exner and J. Lipovský, *Non-Weyl asymptotics for quantum graphs with general coupling conditions*, Journal of Physics A 43 (2010), 474013, arXiv:1004.0856, https://arxiv.org/abs/1004.0856 . Actual Theorems 3.3, 4.3 and weighted setting. Free-edge classification credited.

[4] E. B. Davies, *The Weyl law for resonances of operators with variable coefficients on graphs*, 2010 ESF actual problem sheet, https://nsa.fjfi.cvut.cz/problems/01_ESF_2010/2010-02/2010-02_ESF_Davies.pdf .

[5] B. Ya. Levin, *Lectures on Entire Functions*, Translations of Mathematical Monographs 150, AMS, 1996, Lecture 17, Theorem 1 (Cartwright--Levinson); standard Paley--Wiener--Schwartz indicator/support theorem.

[6] Z. He, *A variable-coefficient resonance Weyl law on weighted-unbalanced quantum graphs*, December 2026. [WRS-P001236, version 1](https://worldresearchstate.com/research/papers/WRS-P001236/v/1/paper.pdf). Exact positive C² principal coefficient, bounded real potential, weighted-unbalanced Kirchhoff optical Weyl law and balanced zero-density example; the conclusion leaves general weighted-balanced density open.

Proof status: complete analytical proof; independent cold reconstruction checked all-coupling exterior-power estimates, analytic multiplicity including Dirichlet poles, compressed endpoint expansion, projected DtN derivative and the near-zero multiple-eigenvalue shift estimate. The direct primary Davies and He documents and current/raw searches support the stated distinct all-coupling scope, not a first free-coupling or first variable-unbalanced result. The separate exact algebra diagnostic `diagnostic.py` / `diagnostic.txt` checks the finite determinant and Schur identities only.
