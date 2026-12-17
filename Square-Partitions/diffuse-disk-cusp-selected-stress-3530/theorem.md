# An exact diffuse disk cusp and the selected sharp limit of shape derivatives

17 December 2026. Proof manuscript. No claim of external peer review.

## Result

Let \(D=\{x\in\mathbb R^2:|x|<1\}\), \(\Phi_t(x_1,x_2)=(e^t x_1,e^{-t}x_2)\), and use the **unconstrained real** scalar phase field with its exact integral constraint:
\[
 J_\epsilon(\Omega,c)=
 \min_{\substack{u\in H^1(\Omega;\mathbb R)\\ \int_\Omega u=c|\Omega|}}
 \int_\Omega \left(\epsilon|\nabla u|^2+\epsilon^{-1}u^2(1-u)^2\right)\,dx.
\]
For every compact \(K\subset(0,1)\), there is \(\epsilon_K>0\) such that, for \(0<\epsilon<\epsilon_K\) and every \(c\in K\), the function
\( t\mapsto J_\epsilon(\Phi_tD,c)\) has a strict two-sided cusp at \(0\). More precisely there is a positive \(b_\epsilon(c)\) with
\[
 J_\epsilon(\Phi_tD,c)=J_\epsilon(D,c)-b_\epsilon(c)|t|+o(|t|),\qquad
 \sup_{c\in K}\left|b_\epsilon(c)-\frac{2}{3(1+k(c)^2)}\right|
 \longrightarrow 0 \quad(\epsilon\downarrow0).                         \tag{1}
\]
The error in \(t\) is for fixed \((\epsilon,c)\). Here \(k(c)\ge0\) is the curvature of the shorter circular arc orthogonal to the unit wall cutting off area \(\pi\min(c,1-c)\); \(k(1/2)=0\) for the diameter. In particular the right and left derivatives at half share converge respectively to \(-2/3\) and \(2/3\). For this range of \((\epsilon,c)\) there is a continuum of distinct exact global diffuse minimizers. Moreover there are \(a_K,t_K>0\) for which the deficit is at least \(a_K|t|\) for \(|t|\le t_K\), uniformly for all these \(\epsilon,c\). Thus the disk is a strict local maximizer among its area-preserving affine ellipse perturbations, modulo rotations.

The proof also gives a general result for the real scalar model and the exact affine multiphase model of Bogoşel–Oudet: on bounded connected Lipschitz domains of dimension at least two, along **every** subsequence of exact diffuse minimizers that converges to a sharp partition, the full inner stress and the pressure differences converge, with the correct factor \(1/3\). In any given simultaneous domain-and-share direction, the lower limit of the right derivatives and the upper limit of the left derivatives are the two extrema over the set of sharp partitions selected by such exact diffuse minima. The two other extremal limits are not asserted to equal these formulas in general. No radial, odd, symmetry, interface regularity, or pointwise simplex assumption is imposed on the exact diffuse minimizers.

## 1. Models and exact first derivatives at fixed diffuseness

Write \(W(s)=s^2(1-s)^2\) and \(\gamma=2\int_0^1\sqrt{W(s)}\,ds=1/3\). In the scalar model, the sharp functional is the relative perimeter \(P(E;\Omega)\), with occupied share \(0<c<1\); the pressure of the complement is the reference zero. In the affine model, for \(m\ge2\), admissible functions are \(u=(u_i)_{i=1}^m\in H^1(\Omega;\mathbb R^m)\) with \(\sum_i u_i=1\) almost everywhere and \(\int u_i=c_i|\Omega|\), where all \(c_i>0\) and \(\sum c_i=1\). There is no inequality constraint \(u_i\ge0\). The energy is the sum of the scalar energies. The sharp functional is
\[
 P(E)=\sum_{i=1}^m P(E_i;\Omega)
     =2\sum_{i<j}\mathcal H^{d-1}(S_{ij}),
 \qquad S_{ij}=\partial^*E_i\cap\partial^*E_j\cap\Omega .
\]
The sharp multiplier \(\Pi_{E,m}\) is set to zero. Thus the scalar interface has weight one, and the affine sharp interface has weight two, before multiplying either by \(\gamma\).

Recall the audited Hadamard theorem [H], Theorems A and B. For an ambient \(C^1\) deformation with velocity \(X\) on a neighborhood of \(\overline\Omega\), and a feasible share velocity \(\dot c\), put
\[
\begin{split}
 e_{\epsilon,i}(u)&=\epsilon|\nabla u_i|^2+\epsilon^{-1}W(u_i),\\
 A^\epsilon_X(u)&=\sum_i\int_\Omega
   \left(e_{\epsilon,i}(u)\operatorname{div}X
                 -2\epsilon\nabla u_i^{\mathsf T}DX\nabla u_i\right),\\
 \beta_{\epsilon,i}(u)&=\frac1{\epsilon|\Omega|}\int_\Omega W'(u_i),\\
 R_i(u)&=|\Omega|\dot c_i+c_i\int_\Omega\operatorname{div}X
                         -\int_\Omega u_i\operatorname{div}X,\qquad
 H^\epsilon(u)= A^\epsilon_X(u)+\beta_\epsilon(u)\cdot R(u).              \tag{2}
\end{split}
\]
The scalar sum here has one term; there is no diffuse complementary summand. In the affine model, \(\sum_i R_i=0\), so adding a common constant to the \(\beta_{\epsilon,i}\) does not change \(H^\epsilon\). There are exact global minimizers at each \(\epsilon>0\), and the signed right derivative \(d_\epsilon^+\) and left derivative \(d_\epsilon^-\) of the value are respectively the minimum and maximum of \(H^\epsilon\) over them, with attained extrema. The sign of the denominator on the left is the sign of \(t\), not its absolute value.

In the sharp model write \(A_X(E)\) for weighted tangential divergence on the internal interfaces, \(R_i(E)=R_i(\chi_E)\), and \(H(E)=A_X(E)+\Pi_E\cdot R(E)\). For the scalar model \(A_X(E)=\int_{\Omega\cap\partial^*E}\operatorname{div}_\tau X\,d\mathcal H^{d-1}\); in the affine model this expression is summed over all phase boundaries with each geometric interface counted twice. The same two extrema over all exact sharp minimizers give their own right and left derivatives. The pressure normalization in [H] has
\[
 A_Y(E)=\Pi_E\cdot\left(\int_{E_i}\operatorname{div}Y\right)_i
       \quad\text{for }Y\in C_c^\infty(\Omega;\mathbb R^d).             \tag{3}
\]
The cost is free-wall relative perimeter; no energy on the wall is added.

## 2. Exact compactness, normalization, and stress convergence

Here \(\Omega\) is bounded Lipschitz, of dimension \(d\ge2\). First allow diffuse shares \(c_\epsilon\to c\) with a strictly positive limiting vector, or a scalar limiting share in \((0,1)\).

**Compactness and lower bound.** For a sequence of uniformly bounded energies, quartic coercivity gives a uniform \(L^4\) bound for each component and \(\int W(u_i)=O(\epsilon)\). Define
\[
 F(s)=2\int_0^s\sqrt{W(\tau)}\,d\tau .
\]
It is strictly increasing, \(F(0)=0,\ F(1)=\gamma\), and has at most cubic growth. Truncation of \(u_i\), then passage to the limit, proves \(F(u_i)\in W^{1,1}\) with \(\nabla F(u_i)=2\sqrt{W(u_i)}\nabla u_i\): convergence of the compositions is in \(L^1\) by the growth bound, and their truncated derivatives are dominated by an integrable function by Cauchy–Schwarz. The elementary inequality
\[
 \int_\Omega|\nabla F(u_i)|\le \int_\Omega e_{\epsilon,i}(u)             \tag{4}
\]
provides BV compactness; the values \(F(u_i)\) are bounded in \(L^1\). Along a subsequence they converge in \(L^1\) and almost everywhere. Inverting the strictly increasing \(F\) and using \(\int W(u_i)\to0\) shows that the limits of \(u_i\) are \(0\) or \(1\) almost everywhere; their uniform \(L^4\) bounds promote this convergence to \(L^1\). In the affine case their pointwise sum and exact limiting volumes give a genuine Caccioppoli partition. By lower semicontinuity and (4),
\[
 \liminf_{\epsilon\to0}\sum_i\int_\Omega e_{\epsilon,i}(u)
       \ \ge\ \gamma\sum_i P(E_i;\Omega).                               \tag{5}
\]
As throughout, the scalar version of the sum has just \(\gamma P(E;\Omega)\).

**Matching upper bound for the exact constraint.** We verify the affine framework and the constant instead of borrowing a formula for an orthant-constrained potential. Identify the affine hyperplane \(\sum_i u_i=1\) by an affine **isometry** with \(\mathbb R^{m-1}\); in the scalar problem use \(\mathbb R\) itself. Write the resulting potential as \(V\), with wells \(\alpha_i\). In the affine case these wells are the images of the coordinate vectors \(e_i\) and \(V(u)=\sum_i W(u_i)\) when expressed in the original coordinates. A prescribed vector average lies in the convex hull of the wells; under the affine isometry the prescribed mass is precisely \(|\Omega|\) times the image of that average. Its coordinates satisfy the coordinatewise mass condition of [CG], Theorem 1.5.

For each sufficiently small \(\rho>0\) use a smooth majorant \(V_\rho\ge V\) with the same wells, identical to \(V\) off the disjoint balls of radius \(2\rho\) about the wells, and equal to \(4|z-\alpha_i|^2\) within radius \(\rho\) of a well. Such a majorant is made with smooth radial cutoffs: componentwise, for \(|u_i-\alpha_{j,i}|\le1\), the other factor in \(W(u_i)\) has magnitude at most two. In the affine coordinates the squared distance still sums its coordinate squares. These constant separated wells, locally exactly quadratic potentials, and quartic growth at infinity satisfy [CG] (H.1)–(H.4) on the full target Euclidean space. That theorem gives mass-exact recovery for \(V_\rho\), with interface costs given by the infimum of \(2\int\sqrt{V_\rho(z)}\,|z'|\) on connecting paths.

For the original affine potential the cost of the binary segment joining \(e_i\) to \(e_j\) is \(2\gamma\), because its two varying coordinates are \(s\) and \(1-s\), its speed is \(\sqrt2\), and \(W(1-s)=W(s)\). No path costs less: in the affine hyperplane Cauchy–Schwarz gives
\[
 2\sqrt{\textstyle\sum_l W(u_l)}\,|u'|
        \ \ge\ 2\sum_l\sqrt{W(u_l)}|u_l'| ,
\]
and the \(i,j\) coordinates alone contribute at least \(2\gamma\), by the absolutely continuous chain rule for \(F\). For \(V_\rho\), evaluate the same segment and let \(\rho\to0\); its costs converge to \(2\gamma\) by bounded dominated convergence along the segment. The scalar version uses the segment \(s\in[0,1]\) and cost \(\gamma\). Thus on each permissible sharp partition or set the \(\limsup\) for the original potential is at most its desired sharp energy: for each \(\rho\), the \(V_\rho\)-recovery competes for \(V\), then let \(\rho\to0\). If a single recovery sequence is wanted, take a diagonal sequence of these fixed-\(\rho\) recoveries. This proves the matching sharp value under the exact original constraint, not just a positive-simplex relaxation.

For clarity, the same upper bound for a sequence \(c_{\epsilon_j}\to c\) follows by a mass correction that does **not** require \(|c_{\epsilon_j}-c|=o(\sqrt{\epsilon_j})\). At a fixed sharp competitor with positive volumes and a mass-exact recovery at its own share \(c\), choose interior smooth flows giving an invertible first derivative of the vector of independent volumes. Such fields exist as in [H]: if a linear combination of the independent integrals \(\int_{E_i}\operatorname{div}Y\) vanishes for all compactly supported \(Y\), then the corresponding piecewise constant function (with coefficient zero for the reference phase) has distributional gradient zero, so it is constant on connected \(\Omega\); positivity of every volume forces all coefficients zero. In the scalar case the two positive volumes give one independent field. For a smooth finite family \(\psi_s\) obtained by composing these flows at small parameter \(s\), the transported recovery has integrals \(\int u_{\epsilon_j,i}\det D\psi_s\). Their derivatives in \(s\) converge uniformly near zero to the derivatives for the sharp competitor, by \(L^1\) convergence and the smooth compactly supported flows. The inverse-function argument with an invertible limiting derivative, or contraction with that derivative as the linear part, gives a solution \(s_j=O(|c_{\epsilon_j}-c|)\to0\) with the exact new means. The last component in the affine problem follows from the pointwise sum constraint. Energy increases by at most the factor \(1+O(|s_j|)\), by the Jacobian and gradient change of variables. This yields the claimed upper bound for moving shares.

Combining (5) with the competitor upper bound shows that along **any** sequence of exact diffuse minimizers, some subsequence converges to an exact sharp minimizer \(E\) at \(c\), and the optimized energies converge to \(\gamma P(E)\). The upper and lower bounds apply to every subsequence converging to a sharp minimizer, not only to the one used for compactness.

**No lost stress from any exact minimizing sequence.** Fix a subsequence with limit \(E\). Since the finite sum of the phasewise lower bounds in (5) is the limit of the sum of energies, each individual energy tends to \(\gamma P(E_i;\Omega)\). By (4) and lower semicontinuity the same holds for \(\int |\nabla F(u_i)|\). In particular, phase by phase,
\[
 \int_\Omega\left(\sqrt\epsilon|\nabla u_i|-\sqrt{W(u_i)/\epsilon}\right)^2
       =\int_\Omega e_{\epsilon,i}(u)-|\nabla F(u_i)|\longrightarrow0.     \tag{6}
\]
Put \(n_i=\nabla F(u_i)/|\nabla F(u_i)|\) where defined; any unit vector can be chosen on its zero set. At nonzero \(\nabla F(u_i)\) this is the direction of \(\nabla u_i\). If \(a=\sqrt{\epsilon}|\nabla u_i|\), \(b=\sqrt{W(u_i)/\epsilon}\), the total error replacing \(2\epsilon\nabla u_i\otimes\nabla u_i\) by \(|\nabla F(u_i)|\,n_i\otimes n_i\) is bounded by \(2\|a\|_2\|a-b\|_2\); where \(ab=0\) this accounts for the entire term. Replacing \(e_{\epsilon,i}\) by \(|\nabla F(u_i)|\) likewise gives an \(L^1\) error tending to zero by (6).

The vector measures \(D F(u_i)\) converge in the sense of distributions on \(\Omega\) to \(\gamma D\chi_{E_i}\) and their total variation masses converge. To see this also gives directional moments up to the wall, lift \(|D F(u_i)|\) to \(\overline\Omega\times S^{d-1}\) by recording its unit polar. For a weak limit of the positive lifts, the first moment on \(\Omega\) is \(\gamma D\chi_{E_i}\); its projected mass dominates \(\gamma |D\chi_{E_i}|\) there. Equality of total mass leaves zero boundary mass and forces that projection to equal \(\gamma |D\chi_{E_i}|\). Conditional averaging on a projection fiber gives the unit polar of \(D\chi_{E_i}\); a distribution on unit vectors with a unit average is concentrated at that average. Consequently the directional moments of every lift converge, including the bounded continuous quadratic forms of normals. This argument is the strict-measure continuity principle relevant here, and does not assume smooth walls or regular interfaces. The tensor errors above now give
\[
 A^\epsilon_X(u)\longrightarrow\gamma A_X(E)
       \quad\text{for every fixed ambient }C^1\text{ velocity }X.         \tag{7}
\]
This also proves convergence of the normal tensors against continuous scalar weights on \(\overline\Omega\).

## 3. Pressure convergence and which one-sided limits are selected

For any compactly supported interior smooth field \(Y\), consider its flow at fixed \(c_\epsilon\); the region itself does not change. Exact diffuse stationarity after restoring the volume means by additive constants, or the equal zero extrema in [H], gives for **each** exact minimizer
\[
 A_Y^\epsilon(u)=\sum_i\beta_{\epsilon,i}(u)
                              \int_\Omega u_i\operatorname{div}Y .      \tag{8}
\]
Choose the independent fields above at the limiting cluster \(E\). The volume-coefficient matrices in (8) converge to the corresponding invertible sharp matrix by \(L^1\) convergence. The right normalized unknowns are the scalar \(\beta_\epsilon\), or the differences \(\beta_{\epsilon,i}-\beta_{\epsilon,m}\) since \(\sum_i\int u_i\operatorname{div}Y=0\) in the affine case. Combining (7), (8), and (3), then inverting the limiting matrix, proves scalar \(\beta_\epsilon\to\gamma\Pi_E\), or affine
\[
 (\beta_{\epsilon,i}-\beta_{\epsilon,m})_{i<m}
                              \longrightarrow \gamma(\Pi_{E,i})_{i<m}. \tag{9}
\]
In particular, for fixed initial shares and any fixed direction in (2),
\[
 H^\epsilon(u)\longrightarrow\gamma H(E)                                \tag{10}
\]
along **every** subsequence \(u\to\chi_E\) of exact diffuse minimizers. A common, apparently large affine chemical multiplier is immaterial; (9) does not claim convergence of that gauge.

Fix shares now, and define the exact-selected sharp set
\[
 \mathcal S=\{E:\text{ some }\epsilon_j\downarrow0\text{ and exact
 diffuse global minimizers }u_j\text{ satisfy }u_j\to\chi_E\text{ in }L^1\}.
\]
It is a nonempty compact subset of the exact sharp optimum set. Indeed compactness of the sharp optimum set is the BV compactness of a fixed perimeter sublevel, and closedness of \(\mathcal S\) follows from a diagonal choice of realizing minimizers, with \(\epsilon_k<1/k\) and \(L^1\) distance to the \(k\)-th partition below \(1/k\) (the \(\epsilon_k\) can also be chosen strictly decreasing). The function \(H\) is continuous on the sharp optimum set by [H]; equivalently apply strict measure convergence and the same volume-matrix argument to any sequence of these optima. Then
\[
 \liminf_{\epsilon\downarrow0}d_\epsilon^+
          =\gamma\min_{E\in\mathcal S}H(E),\qquad
 \limsup_{\epsilon\downarrow0}d_\epsilon^-
          =\gamma\max_{E\in\mathcal S}H(E).                              \tag{11}
\]
For the lower bound on the first identity, along a sequence realizing the lower limit choose the diffuse optimizer attaining the right derivative and extract a sharp limit. Formula (10) places its value at or above the stated minimum. For the reverse inequality, choose an \(E\) attaining the minimum on \(\mathcal S\) and a realizing sequence of exact diffuse optimizers; on that sequence \(d_{\epsilon_j}^+\le H^{\epsilon_j}(u_j)\), with the latter converging to \(\gamma H(E)\). For the upper bound on the second identity, choose left-attaining optimizers on a sequence realizing the upper limit, and extract its sharp limit. For the reverse bound, choose a maximizing \(E\) and a realizing sequence, using \(d_{\epsilon_j}^-\ge H^{\epsilon_j}(u_j)\). Boundedness of all these derivative sequences as \(\epsilon\to0\) follows from subsequential compactness and (10), including when the optimizing \(u\) changes with \(\epsilon\). If \(H\) is constant on \(\mathcal S\), both one-sided derivatives fully converge to that common value times \(\gamma\). The formulas neither interchange the two limits automatically nor assert that every sharp optimum is selected. In particular they imply no general full convergence when the selected values differ.

## 4. The disk cusp for all interior fractions

The required sharp disk input is the classification of all relative isoperimetric regions as orthogonal circular caps and their complements, with a diameter at half share [BZ, Theorem 9.26; XZ, §3]. This is a classification of all global sharp minimizers, not an ansatz used for the diffuse minimizers. The curvature \(k(c)\) depends continuously on \(c\) on the whole open interval; this follows from the strictly decreasing cap-area parametrization in [XZ, Proposition 3.1]. For the half disk alone the compactness–energy input also follows directly without any recovery theorem: \(q(s)=(1+e^{-s})^{-1}\) has \(q'=\sqrt{W(q)}\) and \(q(s)+q(-s)=1\); thus \(q(x_1/\epsilon)\) has exactly half mean on \(D\) and energy
\[
 \int_{-1/\epsilon}^{1/\epsilon}2W(q(s))\,2\sqrt{1-\epsilon^2s^2}\,ds
          \ \longrightarrow\ 2\gamma
\]
by dominated convergence. The sharp lower bound and diameter classification give the matching limit for all exact diffuse minimizers.

For all fractions, define the complex scalar
\[
 Q_\epsilon(u)=2\epsilon\int_D(\partial_1u+i\partial_2u)^2\,dx .
\]
The affine domain deformation has determinant one, \(\operatorname{div}X=0\), \(DX=\operatorname{diag}(1,-1)\), and the prescribed share is held fixed. Consequently \(R=0\) exactly for every diffuse optimizer and its shape derivative value in (2) is \(-\operatorname{Re}Q_\epsilon(u)\). Rotation by angle \(\theta\) of an exact diffuse minimizer preserves the constraints and energy on \(D\) and multiplies \(Q_\epsilon\) by \(e^{2i\theta}\). Thus the fixed-\(\epsilon\) derivative theorem gives, for all \(\epsilon>0\),
\[
 d_\epsilon^+(c)=-b_\epsilon(c),\qquad
 d_\epsilon^-(c)= b_\epsilon(c),\qquad
 b_\epsilon(c)=\max_{\text{exact minimizers at }(\epsilon,c)}
                              |Q_\epsilon(u)|.                         \tag{12}
\]
No passage from derivative of a limiting value is used in (12).

By the tensor convergence in §2, the limit of \(Q_\epsilon\) along any converging sequence is
\(\gamma\int_{\partial^*E\cap D}(\nu_1+i\nu_2)^2\,d\mathcal H^1\).
For the sharp orthogonal cap with curvature \(k>0\), the unit normal angle spans an interval of half-width \(\phi=\arctan k\) and arclength measure is \(k^{-1}\) times angle measure. Its complex integral has orientation-independent modulus
\[
 \left|\frac1k\int_{-\phi}^{\phi}e^{2i\alpha}\,d\alpha\right|
       =\frac{\sin(2\arctan k)}{k}=\frac{2}{1+k^2}.
\]
Complementing the cap reverses the normal and leaves its square unchanged. A diameter has a constant normal and length two, giving the same limit at \(k=0\).

In fact convergence of the modulus is uniform **over all exact minimizers and all \(c\in K\)**. Otherwise there are sequences \(\epsilon_j\to0\), \(c_j\in K\), and exact minimizers \(u_j\) with a uniform positive modulus error. Extract \(c_j\to c\in K\), then an exact sharp limit at \(c\) using §2 including its moving-mean correction. Its modulus is the specified number at \(c\), contradicted by (7) and continuity of \(k\). Thus (12) yields the limit (1). The limiting coefficient has a positive minimum on \(K\), so \(b_\epsilon(c)>0\) uniformly for sufficiently small \(\epsilon>0\). The two derivative signs prove the expansion and a strict local maximum along this particular ellipse path. If an exact minimizing \(u\) has \(Q_\epsilon(u)\ne0\), rotations of it realize a continuum of \(Q_\epsilon\) values and hence a continuum of distinct functions modulo almost-everywhere equality; in this parameter range at least one such minimizer exists by (12). 

The comparison can be made uniform for a fixed nonzero \(t\) near zero, without making a uniform claim about the little-oh in (1). For a disk optimizer put \(T=\epsilon\int_D|\nabla u|^2\). The exact energy change upon transport to \(\Phi_tD\), using the unchanged mean and determinant one, is
\[
 (\cosh(2t)-1)T+\sinh(2t)\epsilon\int_D
                                  (|\partial_2u|^2-|\partial_1u|^2).
\]
Choose an optimizer attaining \(|Q_\epsilon|=b_\epsilon(c)\), and rotate it to give the second term the value \(-b_\epsilon(c)\sinh(2|t|)/2\). The disk energies, and hence \(T\), are uniformly bounded over \(c\in K\) and small \(\epsilon\): otherwise a sequence with \(c_j\to c\in K\) would contradict the moving-share upper bound of §2. Since \(\sinh(2|t|)/2\ge |t|\), \(\cosh(2t)-1\le C t^2\) for \(|t|\le1\), and \(b_\epsilon(c)\) is bounded below by a fixed positive constant, the claimed linear deficit follows by choosing \(t_K\) small. Any area-preserving affine image of the disk is a translate and rotate of \(\Phi_tD\) for some \(t\), by the singular values of the linear part; the scalar value is invariant under rigid motions. This proves precisely the indicated local ellipse comparison. No conclusion about global shape optimality or the classification of finite-\(\epsilon\) diffuse minimizers follows.

## 5. Relation to the literature and scope

Bogoşel–Oudet [BO, §3.4 Remark 3.3] discuss the possibility of nonunique inner solutions and the resulting need for directional derivatives; [BH, §4.5] explicitly lists the differentiability issue. The exact fixed-\(\epsilon\) formulas used here are those of [H]. The disk argument above gives a rigorous, explicit nondifferentiability example in the original scalar quartic model, not an identification of the numerical solutions in their Figure 9. The bulk phase-field compactness and convergence of first inner variations have classical antecedents [CG, LS]; scalar chemical-potential convergence also has the Gibbs–Thomson antecedent [LM]. The additional conclusions here are the selection formulas (11) for the optimum-value envelopes, in both stated models, and the exact disk cusp with a uniform sharp slope law. The proof does not require or assert convergence of second derivatives, a closed form for the finite-\(\epsilon\) optimum, or a disk optimum over all shapes. The source check for these comparisons was performed on 17 December 2026; no priority claim beyond these precise statements is made.

- [H] *Hadamard derivatives of sharp and diffuse relative isoperimetric profiles*, Theorems A and B, [immutable batch 3529](https://github.com/blakestone-x/math/blob/e317af2ac5de4823b909f383b698f7e41737bfe9/Square-Partitions/bogosel-oudet-hadamard-metric-3529/theorem.md), SHA-256 16acffd76ac0de6890a9a69d1566919943d27c603cb6f86f73eda2986125bef2.
- [BO] B. Bogoşel and É. Oudet, *Longest minimal length partitions*, Interfaces Free Bound. 24 (2022), 95–135, [journal PDF](https://ems.press/content/serial-article-files/36673?nt=1). The affine densities and scalar normalization are in Theorems 2.7–2.8; the factor in the present proof is evaluated directly.
- [BH] B. Bogoşel, *Shape Optimization: Theoretical, Numerical and Practical Aspects*, HDR, tel-04595474v1 (2024), [§4.5](https://beniamin-bogosel.github.io/pdfs/Habilitation.pdf#page=62).
- [CG] R. Cristoferi and G. Gravina, *Sharp interface limit of a multi-phase transitions model under nonisothermal conditions*, Calc. Var. Partial Differ. Equ. 60 (2021), 142, [Definitions 1.1–1.3 and Theorem 1.5](https://doi.org/10.1007/s00526-021-02008-3).
- [BZ] Y. Burago and V. Zalgaller, *Geometric Inequalities*, Springer (1988), Theorem 9.26, [monograph](https://doi.org/10.1007/978-3-662-07441-1), classical ball isoperimetry due to Burago and Maz'ya.
- [XZ] C. Xia and J. Zheng, *Isoperimetric comparison for surfaces with nonnegative curvature and uniformly convex boundary*, [arXiv:2611.11728v1, §3](https://arxiv.org/html/2611.11728v1#S3).
- [LS] N. Q. Le and P. Sternberg, *Asymptotic behavior of Allen–Cahn-type energies and Neumann eigenvalues via inner variations*, [arXiv:1805.02604v2, Theorem 3.4](https://arxiv.org/abs/1805.02604).
- [LM] S. Luckhaus and L. Modica, *The Gibbs–Thomson relation within the gradient theory of phase transitions*, Arch. Rational Mech. Anal. 107 (1989), 71–83.
