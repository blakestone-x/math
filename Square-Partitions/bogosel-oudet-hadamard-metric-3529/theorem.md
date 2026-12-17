# Hadamard derivatives of sharp and diffuse relative isoperimetric profiles

**Author freeze v2, 17 December 2026.** Exact one-sided envelopes for nonunique minimizers, including both the fixed-diffuseness profiles in Bogosel's question and the sharp-interface problem with fixed metric tensions.

## Abstract

For any bounded connected open container in Euclidean space, any finite number of positive prescribed phase fractions, and any fixed metric of pairwise surface tensions, we compute the one-sided Hadamard derivative of the minimum relative partition perimeter under simultaneous \(C^1\) shape and fraction perturbations. It is the minimum, or the maximum on the other side, of explicit linear expressions over the entire unperturbed minimizing set. No uniqueness of the minimizer, regularity of its interfaces, or boundary regularity is required. The proof combines interior volume corrections with a compactness argument for weighted interface normals that remains valid when equality in a triangle of tensions allows changes of contact labels. We also prove the corresponding envelopes for the fixed-\(\epsilon\) diffuse scalar and affine multiphase models of Bogosel–Oudet, including their quartic potential, thus supplying the rigorous directional derivative calculation explicitly requested in Bogosel's habilitation, §4.5. The diffuse and sharp results do not require passage of derivatives through a singular \(\epsilon\to0\) limit or solve the separate maximizing-container problem.

## 1. Statement

Let \(\Omega\subset\mathbb R^d\) be nonempty, bounded, open and connected, and \(m\ge2\). Specify positive phase fractions \(c_i\) with \(\sum_i c_i=1\). Let \(\sigma_{ij}=\sigma_{ji}>0\) for \(i\ne j\), \(\sigma_{ii}=0\), and assume the triangle inequalities; the \(\sigma_{ij}\) are fixed constants, not varied. For a measurable labeled partition \(\mathcal E=(E_1,\ldots,E_m)\) of \(\Omega\) with each chamber of finite relative perimeter, use
\[
 V_i(\mathcal E)=|E_i|,\qquad
 P_\sigma(\mathcal E;\Omega)
 =\sum_{i<j}\sigma_{ij}\,\mathcal H^{d-1}
       (\partial^*E_i\cap\partial^*E_j\cap\Omega).
\]
Thus unit tensions count each interface once; the sum of chamber perimeters used in [BO, (4)–(5)] equals \(P_\sigma\) with all \(\sigma_{ij}=2\). For two phases and unit tension, this is the single relative perimeter in [BO, (1)–(2)].

Let \(\mathcal I_\sigma(\Omega,c)=\min P_\sigma\) subject to \(V_i=c_i|\Omega|\), and let \(\mathcal M\) be its full set of minimizing partitions modulo equality almost everywhere. For each \(\mathcal E\in\mathcal M\) there is a unique vector \(\Pi(\mathcal E)\) with \(\Pi_m=0\) satisfying
\[
 A_X(\mathcal E)=\sum_i\Pi_i(\mathcal E)\,B_{i,X}(\mathcal E)
 \quad\text{for all }X\in C_c^\infty(\Omega;\mathbb R^d), \tag{1}
\]
where for a \(C^1\) ambient vector field \(X\),
\[
\begin{split}
 B_{i,X}(\mathcal E)&=\int_{E_i}\operatorname{div}X,\qquad
 B_{\Omega,X}=\int_\Omega\operatorname{div}X,\\
 A_X(\mathcal E)&=\sum_{i<j}\sigma_{ij}
   \int_{\partial^*E_i\cap\partial^*E_j\cap\Omega}
    \big(\operatorname{div}X-\langle DX\,n,n\rangle\big)
                 \,d\mathcal H^{d-1}.
\end{split}
\]
Either unit normal \(n\) can be used in \(A_X\).

Let ambient diffeomorphisms \(\Phi_t\) be defined on a neighborhood of \(\overline\Omega\) and satisfy
\(\Phi_t=\mathrm{Id}+tX+o(t)\) in \(C^1\) there for the times in question. Put
\(\Omega_t=\Phi_t(\Omega)\) and \(c(t)=c+t\dot c+o(t)\) in the positive simplex, with \(\sum_i\dot c_i=0\). Define
\[
 \mathscr H_{\mathcal E}(X,\dot c)
   = A_X(\mathcal E)
     +\sum_i\Pi_i(\mathcal E)
       \big(|\Omega|\dot c_i+c_i B_{\Omega,X}-B_{i,X}(\mathcal E)\big).
   \tag{2}
\]

**Theorem A (sharp interfaces).** With the above notation,
\[
\begin{split}
 \lim_{t\downarrow0}
 \frac{\mathcal I_\sigma(\Omega_t,c(t))-\mathcal I_\sigma(\Omega,c)}{t}
 &=\min_{\mathcal E\in\mathcal M}\mathscr H_{\mathcal E}(X,\dot c),\\
 \lim_{t\uparrow0}
 \frac{\mathcal I_\sigma(\Omega_t,c(t))-\mathcal I_\sigma(\Omega,c)}{t}
 &=\max_{\mathcal E\in\mathcal M}\mathscr H_{\mathcal E}(X,\dot c).
\end{split} \tag{3}
\]
These are Hadamard directional limits: the same formulas hold along arbitrary sequences \(t_j\to0\) of the appropriate sign, whenever \((\Phi_{t_j}-\mathrm{Id})/t_j\to X\) in \(C^1\) and \((c(t_j)-c)/t_j\to\dot c\). Compactness is in \(L^1(\Omega)\) on partition labels. Any subsequential limit of pulled-back perturbed minimizers attains the corresponding minimum or maximum in (3). In particular, differentiability along a two-sided direction holds exactly when all minimizers give the same value in (2).

## 2. Weighted interface compactness, including triangle equality

We first prove the particular stress continuity needed below. Bounded \(P_\sigma\) bounds \(\sum_i P(E_i;\Omega)\), since all off-diagonal tensions are bounded below by a positive constant and every relative interface of a finite Caccioppoli partition is between two chambers almost everywhere. Local BV compactness and exhaustion of the finite-volume open set give \(L^1(\Omega)\) compactness for the indicator functions: their values lie in \([0,1]\) and the measure outside a compact exhaustion tends to zero. This does not use an extension across the wall. The limit is a partition after passing to a subsequence converging almost everywhere.

For a partition write \(U=(1_{E_1},\ldots,1_{E_m})\). At an \(i/j\) interface, \(i<j\), choose \(n\) so that the corresponding matrix-valued measure \(DU\) has density \((e_i-e_j)\otimes n\) with respect to \(\mathcal H^{d-1}\). This is just the opposite-normal property of the two chambers at a reduced interface. Let \(\mu_\mathcal E\) be the positive weighted interface measure, of total mass \(P_\sigma\). Lift it to \(\overline\Omega\times\mathcal S\), where \(\mathcal S\) is the finite disjoint union of unit spheres indexed by the unordered pairs \(i<j\), by associating the atom \((ij,n)\) to each interface point. Associate to the atom the matrix
\[
 \mathsf a(ij,n)=\frac{(e_i-e_j)\otimes n}{\sigma_{ij}} .
\]
The lifted measure \(\Lambda_\mathcal E\) records the weighted interface, pair and normal, with first matrix moment \(DU\) inside \(\Omega\).

Consider \(\mathcal E_j\to\mathcal E\) in \(L^1(\Omega)\) with bounded energies. On the compact product, take a weakly convergent subsequence of lifts with limit \(\Lambda\), write \(\mu\) for its projection onto \(\overline\Omega\), and disintegrate over \(x\) with conditional probabilities \(\Lambda_x\). Testing against compactly supported interior functions, the convergence of indicator distributions gives
\[
 DU=\left(\int \mathsf a\,d\Lambda_x\right)\mu
 \quad\text{in }\Omega.
\]
In particular \(\mu_\mathcal E\ll\mu\) in \(\Omega\), because the Frobenius norm of the polar interface matrix weighted by \(\mu_\mathcal E\) is \(\sqrt2/\sigma_{ij}\), bounded below there. Let \(r=d\mu_\mathcal E/d\mu\). At a point with \(r>0\) let \(ij,n\) be the interface data of the limit partition.

For this ordered pair of indices set
\[
 \ell_k=(\sigma_{kj}-\sigma_{ki})/2,\qquad
 {\cal L}(M)=\ell^\top M n .
\]
Then \(\ell_i-\ell_j=\sigma_{ij}\), and \(|\ell_k-\ell_l|\le \sigma_{kl}\) by the two triangle inequalities. Thus \({\cal L}\le1\) at every atom and \({\cal L}(\mathsf a(ij,n))=1\). Applying this test to the first moment identity yields \(r\le1\). We conclude \(\mu_\mathcal E\le\mu\restriction\Omega\), which proves lower semicontinuity even if bounded-energy interface mass escapes to the wall.

If in addition \(P_\sigma(\mathcal E_j;\Omega)\to P_\sigma(\mathcal E;\Omega)\), there is no escaping mass, \(\mu=\mu_\mathcal E\) on the closure with zero wall mass, and \(r=1\) almost everywhere. The conditional atoms must then saturate \({\cal L}=1\). For any such \((kl,n')\) we have
\[
 (\ell_k-\ell_l)(n'\cdot n)/\sigma_{kl}=1
 \quad\Longrightarrow\quad n'=\pm n.
\]
The pair could change when a triangle is an equality, but the unoriented normal does not. For strict triangle inequalities, at least one of the two distance differences used to bound \(|\ell_k-\ell_l|\) is strict unless the pair is \(ij\), so even the oriented pair-normal atom is then fixed. In either case any continuous integrand depending only on \(x\) and the **unoriented normal**, with the common weight already in the lift, passes to the limit. In particular, for all \(X\in C^1\) on a neighborhood of \(\overline\Omega\),
\[
 P_\sigma(\mathcal E_j;\Omega)\to P_\sigma(\mathcal E;\Omega)
 \ \text{and }\mathcal E_j\to\mathcal E
 \quad\Longrightarrow\quad A_X(\mathcal E_j)\to A_X(\mathcal E). \tag{4}
\]
The argument applies to every subsequence since every further lifted limit gives the same value. This argument is needed for weak metrics: we do not infer strict convergence of each separate unweighted chamber variation from total weighted convergence.

There are finite-perimeter competitors of any prescribed positive shares: slice by translated hyperplanes in one coordinate at cumulative volume levels; the sliced hyperplanes have finite relative area inside a common bounding box. Compactness and the lower semicontinuity just proved give minimizers. The full minimizer set is compact, and all convergent sequences within it satisfy the energy-equality hypothesis of (4).

## 3. Volume adjustment and pressures without regularity

For a fixed partition \(\mathcal E\) with all volumes positive, its interior volume differential
\[
 X\in C_c^\infty(\Omega;\mathbb R^d)\ \longmapsto\
 (B_{i,X}(\mathcal E))_{i=1}^m
\]
maps onto the sum-zero subspace. Indeed, if a vector \(\lambda\) annihilates that image then \(\sum_i\lambda_i1_{E_i}\) has distributional gradient zero in the connected open \(\Omega\), so is almost everywhere constant. All chambers have positive measure, so all \(\lambda_i\) are equal, exactly the annihilator of the sum-zero space.

Choose \(m-1\) smooth compact interior fields \(Y_1,\ldots,Y_{m-1}\) whose volume differential matrix \(M_\mathcal E\) is invertible on the first \(m-1\) coordinates. Let
\(\Psi_s(x)=x+\sum_j s_jY_j(x)\) for small \(s\). This is a diffeomorphism of \(\Omega\) onto itself: it is a small Lipschitz distortion of the identity on \(\mathbb R^d\), equals the identity outside a compact subset of \(\Omega\), and is globally invertible (e.g. by the contraction inverse). The map of the first \(m-1\) volumes under \(\Psi_s\) has derivative \(M_{\mathcal F}\) at zero for any nearby partition \(\mathcal F\), with \(M_{\mathcal F}\to M_\mathcal E\) by \(L^1\) convergence. Its derivatives near zero are uniformly close to \(M_\mathcal E\) in a sufficiently small neighborhood. This follows directly from the determinant polynomial for \(D\Psi_s\). Consequently one can correct any sufficiently small volume discrepancy \(\Delta\) for any such \(\mathcal F\) with a parameter \(s=O(|\Delta|)\) and
\[
 M_\mathcal E s=\Delta_{1:m-1}+o(|\Delta|)
 \quad\text{as }\mathcal F\to\mathcal E,\ \Delta\to0. \tag{5}
\]
For a uniform argument, solve by contraction using the invertible fixed matrix \(M_\mathcal E\) and the difference of this matrix from the actual differential on a fixed sufficiently small parameter ball. This formulation also applies to transported partitions on nearby domains by making the correction **after** the ambient transport. The fixed fields are supported in a common compact subset of all the nearby domains, and the transported indicators converge in \(L^1\); hence the volume matrix varies continuously. For a fixed indicator, convergence under \(C^1\)-near-identity diffeomorphisms follows by approximating it in \(L^1\) by continuous functions in an ambient bounding ball and using uniform Jacobian bounds.

For smooth interior \(X\), the area differential along its diffeomorphisms is \(B_{i,X}\); the energy differential is \(A_X\), by the volume and reduced-boundary Jacobian formulas. If its first volume differential vanishes at a minimizer, compose this variation with a correction (5) of size \(o(t)\) to restore all volumes exactly. Minimality yields \(A_X=0\), using the two signs of \(t\). Since the volume map is onto, its kernel inclusion yields a unique multiplier vector after imposing \(\Pi_m=0\). This proves (1). We also have continuity of \(\Pi\) on \(\mathcal M\): use the same fields \(Y_j\) near a fixed \(\mathcal E\in\mathcal M\), its invertible volume matrices, and (4) for their energy differentials. Thus the map (2) is continuous on the compact minimizing set for each fixed direction, and its extrema are attained.

## 4. One-sided derivatives

Pull the problem on \(\Omega_t\) back to partitions of \(\Omega\). Let \(V_i^t(\mathcal F)=|\Phi_t(F_i)|\), \(P^t_\sigma(\mathcal F)=P_\sigma(\Phi_t\mathcal F;\Omega_t)\). The expansions
\[
\begin{split}
 V_i^t(\mathcal F)&=V_i(\mathcal F)+t B_{i,X}(\mathcal F)+o(|t|),\\
 P^t_\sigma(\mathcal F)&=P_\sigma(\mathcal F;\Omega)+t A_X(\mathcal F)
                      +o(|t|)P_\sigma(\mathcal F;\Omega)
\end{split} \tag{6}
\]
are uniform over all partitions. For volume this is the determinant expansion. For relative perimeter it is the uniformly in \((x,n)\) cofactor norm expansion
\[
 |\operatorname{cof}D\Phi_t\, n|
   =1+t\big(\operatorname{div}X-\langle DX\,n,n\rangle\big)+o(|t|),
\]
on the compact spatial closure and sphere. The same formulas hold with \(tX\) replaced by \(\sum s_jY_j\) for the pure \(\Psi_s\) change, then with \(O(|s|^2)\) remainders in the relevant units. The target perturbed volume vector has derivative \(|\Omega|\dot c+c B_{\Omega,X}\). Denote its difference from the uncorrected transport derivative by
\[
 R_i(\mathcal E)=|\Omega|\dot c_i+c_i B_{\Omega,X}
                                      -B_{i,X}(\mathcal E),
 \qquad \sum_i R_i=0. \tag{7}
\]

Fix a minimizer \(\mathcal E\in\mathcal M\). Correct its transported volumes by applying \(\Psi_s\) after \(\Phi_t\), with \(s=O(|t|)\), \(M_\mathcal E s=t R_{1:m-1}(\mathcal E)+o(|t|)\). This is possible by (5) and (6), using the fixed compact interior fields on the transported domain. The expansion of \(\Psi_s\circ\Phi_t\) in spatial \(C^1\) is \(\mathrm{Id}+tX+\sum_l s_lY_l+o(|t|)\), so (6) applied to this composition gives
\[
 \mathcal I_\sigma(\Omega_t,c(t))
 \le \mathcal I_\sigma(\Omega,c)+t\mathscr H_\mathcal E(X,\dot c)+o(|t|).
 \tag{8}
\]
Indeed the composed energy differential is \(tA_X(\mathcal E)+\sum_j s_j A_{Y_j}(\mathcal E)\), and (1) turns the latter term into the pressure times the volume correction. Taking a minimizing active choice in (2) gives the right upper derivative.

Conversely let \(t_j>0\) tend to zero and pick any pulled-back minimizing partitions \(\mathcal F_j\) at these times. Their unperturbed perimeters are bounded by (6) and (8), and their unperturbed volumes tend to \(c_i|\Omega|\). Pass to an \(L^1\) subsequential limit \(\mathcal E\). Lower semicontinuity and \(\limsup P_\sigma(\mathcal F_j;\Omega)\le\mathcal I_\sigma(\Omega,c)\) show simultaneously
\[
 \mathcal E\in\mathcal M,\qquad
 P_\sigma(\mathcal F_j;\Omega)\to P_\sigma(\mathcal E;\Omega).
\]
In particular (4) applies for \(X\) and every fixed correction field \(Y_j\); when using the index \(j\) for the sequence, the correction fields belong to the independent finite set previously chosen at \(\mathcal E\).

The unperturbed volumes of \(\mathcal F_j\) differ from \(c_i|\Omega|\) by \(t_jR_i(\mathcal E)+o(t_j)\), because they have the exact perturbed volumes and converge in \(L^1\). Correct them **back on \(\Omega\)** using the fields at \(\mathcal E\). The correction has size \(O(t_j)\) and satisfies \(M_\mathcal E s=-t_j R_{1:m-1}(\mathcal E)+o(t_j)\) by (5). Its energy change is \(\sum_l s_l A_{Y_l}(\mathcal F_j)+O(t_j^2)\) by the cofactor expansion, uniformly in \(j\). Use (4), then (1) at the limiting minimizer, to conclude
\[
 \mathcal I_\sigma(\Omega,c)
 \le P_\sigma(\mathcal F_j;\Omega)-t_j\Pi(\mathcal E)\cdot
             R(\mathcal E)+o(t_j).
\]
Together with (6) and (4) this gives
\[
 \mathcal I_\sigma(\Omega_{t_j},c(t_j))-\mathcal I_\sigma(\Omega,c)
 \ge t_j\mathscr H_\mathcal E(X,\dot c)+o(t_j).
\]
This proves the right lower derivative for any sequence by compactness. Comparison with the right upper derivative also forces every possible subsequential limiting minimizer of the pulled-back perturbed problem to realize the minimum in (3). Apply the same argument with time \(-t\) and direction \((-X,-\dot c)\) for the left derivative, yielding the maximum and the analogous selection. All bounds use precisely the stated sequential \(C^1\) and fraction expansions, so prove the Hadamard assertion as well.

## 5. The exact fixed-diffuseness formulations of Bogosel–Oudet

The numbered open derivative formulas (4.12), (4.13) in [HDR] concern the *diffuse* profiles, so Theorem A alone is not an identification of those derivatives. We now resolve them directly. Fix \(\epsilon>0\), and let \(\Omega\) be a bounded connected Lipschitz domain. Assume that the nonnegative potential \(W\) is either globally Lipschitz and \(C^1\), as allowed in [BO], or the precise quartic \(W(v)=v^2(1-v)^2\) used there. Denote by \(J_\epsilon(\Omega,c)\) the minimum of
\[
 {\cal F}_{\epsilon,\Omega}(u)
  =\int_\Omega\sum_{i=1}^m
    \big(\epsilon|\nabla u_i|^2+\epsilon^{-1}W(u_i)\big)
 \tag{9}
\]
over the real-valued \(H^1\) densities of [BO, Theorems 2.7–2.8]: in the scalar case \(m=1\) the only constraint is \(\int u_1=c_1|\Omega|\) with \(0<c_1<1\); in the multiphase case \(m\ge2\) the means are \(c_i|\Omega|\), with positive fractions summing to one, and \(\sum_i u_i=1\) almost everywhere. There is no pointwise nonnegativity obstacle in these definitions. The multiphase constraints are affine, not nonlinear; in particular adding a constant sum-zero vector preserves the pointwise equality, irrespective of whether some minimizer happens to take values in \([0,1]\). Let \(\mathcal M_\epsilon\) be the full minimizing set. Use the ambient shape and fraction deformations of §1 with the corresponding scalar or multiphase convention.

Set
\[
\begin{split}
 B^\epsilon_{i,X}(u)&=\int_\Omega u_i\operatorname{div}X,\qquad
 \beta_i(u)=(\epsilon|\Omega|)^{-1}\int_\Omega W'(u_i),\\
 A^\epsilon_X(u)
 &=\int_\Omega\sum_i
    \left[(\epsilon|\nabla u_i|^2+\epsilon^{-1}W(u_i))\operatorname{div}X
              -2\epsilon\,\nabla u_i^\top DX\,\nabla u_i\right],\\
 \mathscr H^\epsilon_u(X,\dot c)
 &=A^\epsilon_X(u)
     +\sum_i\beta_i(u)\big(|\Omega|\dot c_i+c_i B_{\Omega,X}
                                      - B^\epsilon_{i,X}(u)\big).
\end{split} \tag{10}
\]
In the multiphase case the vector multiplying \(\beta\) is sum-zero, so its additive gauge is irrelevant.

**Theorem B (fixed diffuseness).** The right and left Hadamard derivatives of \(J_\epsilon(\Omega_t,c(t))\) at zero are, respectively,
\[
 \min_{u\in\mathcal M_\epsilon}\mathscr H^\epsilon_u(X,\dot c),
 \qquad
 \max_{u\in\mathcal M_\epsilon}\mathscr H^\epsilon_u(X,\dot c). \tag{11}
\]
The extrema are attained. Any subsequential limit of pulled-back perturbed minimizers in \(H^1\) attains the corresponding extremum. In particular no hypothesis of unique or differentiably varying diffuse minimizers is needed, and (11) applies to the specific fixed-\(\epsilon\) functions in (4.12) and (4.13) of [HDR].

**Proof.** Pull back a density by \(\Phi_t\). Its masses become \(\int_\Omega u_i\det D\Phi_t\), and its energy becomes
\[
 {\cal F}^t_\epsilon(u)=
 \int_\Omega\sum_i
 \left[\epsilon|(D\Phi_t)^{-\top}\nabla u_i|^2+\epsilon^{-1}W(u_i)\right]
                                 \det D\Phi_t .
 \tag{12}
\]
The \(C^1\) expansions of these coefficients are, respectively, \(V_i(u)+tB^\epsilon_{i,X}(u)+o(|t|)\|u_i\|_1\) for the mass and
\({\cal F}_{\epsilon,\Omega}(u)+tA^\epsilon_X(u)+o(|t|){\cal F}_{\epsilon,\Omega}(u)\) for the energy. The remainders are uniform on bounded mass-norm or energy classes, as appropriate. The constant-density competitor supplies finite energy. Under energy and transported mass bounds the pullbacks are bounded in \(H^1(\Omega)\): (12) bounds the gradients, and the transported means differ from the ordinary means by \(O(|t|)\|u\|_1\), which can be absorbed using Poincaré's inequality on the fixed domain. The quartic case also gives a uniform \(L^4\) bound. Rellich compactness and the direct method give minimizers, and subsequential compactness in strong \(L^2\) and almost-everywhere convergence for pulled-back perturbed minimizing sequences.

To adjust masses to any exact specified admissible vector on \(\Omega_t\), add to each pulled-back density the constant \(\delta_i=(b_i^t-\int_\Omega u_i\det D\Phi_t)/|\Omega_t|\). This is exact and preserves the pointwise affine constraint in the multiphase case. To repair a mismatch on \(\Omega\) instead, use the same formula with \(\Phi_t\) equal to the identity. Adding constants changes no gradient terms. For \(u_j\to u\) strongly in \(L^2\) and almost everywhere with the foregoing bounds, and constants \(\delta_j\to0\), the change of potential energy has first-order term
\[
 \epsilon^{-1}\sum_i\delta_{j,i}\int_\Omega W'(u_i)
              + o(|\delta_j|).
 \tag{13}
\]
In the globally Lipschitz \(C^1\) case use the fundamental theorem of calculus and dominated convergence for the continuous bounded derivative, including the intermediate constant shifts. In the quartic case interpolate strong \(L^2\) and bounded \(L^4\) to get strong \(L^3\), so the integrals of the cubic \(W'\) converge; the Taylor remainder of a constant shift is bounded by \(C|\delta_j|^2(1+\sum_i\|u_{j,i}\|_2^2)\). For a transported energy (12) the same result holds, since the Jacobian differs uniformly from one by \(O(|t|)\).

For each fixed base minimizer use the exact forward mass adjustment. The constants are \(tR^\epsilon_i(u)/|\Omega|+o(|t|)\), where \(R^\epsilon_i(u)\) is the bracket in (10), giving the upper comparison \(J_\epsilon(\Omega_t,c(t))\le J_\epsilon(\Omega,c)+t\mathscr H^\epsilon_u(X,\dot c)+o(|t|)\). In the reverse direction select arbitrary pulled-back minimizing densities \(u_j\) at \(t_j\downarrow0\) and take a strong \(L^2\) and almost-everywhere limit \(u\). The energy upper comparison, (12), lower semicontinuity of the Dirichlet term, Fatou for the nonnegative potential, and convergence of the masses prove that \(u\in\mathcal M_\epsilon\) and that the total unperturbed energies converge to its energy. Each of the two nonnegative components of the energy is lower semicontinuous, so both integrals converge separately. Weak convergence and convergence of gradient norms give strong \(H^1\); almost-everywhere convergence of the nonnegative potentials and convergence of their integrals give \(L^1\) convergence of the potentials. Thus \(A^\epsilon_X(u_j)\to A^\epsilon_X(u)\). In the same way the base minimizing set is compact in \(H^1\) and its potential terms converge in \(L^1\), so (10) is continuous on it.

Correct the pulled-back densities back to the exact base masses on \(\Omega\) by constants \(-t_j R^\epsilon_i(u)/|\Omega|+o(t_j)\). This comparison and (13) give the matching lower bound \(\mathscr H^\epsilon_u(X,\dot c)\) on the right quotient. Compactness and the upper comparison imply the right formula and selection; reversing the time direction gives the left formula and selection. The same reasoning uses precisely the sequential Hadamard expansions, completing the proof.

**Comparison with the formal wall formulas.** If the domain and a particular minimizing density are sufficiently smooth for classical traces and integration by parts, the stationary equation is
\(-2\epsilon\Delta u_i+\epsilon^{-1}W'(u_i)=\beta_i+\lambda(x)\) in the affine multiphase case, with a common \(\lambda(x)\); in the scalar case omit \(\lambda\). These equations follow by testing first variations against vectors of zero mean, with sum zero in the affine case, then subtracting the mean of any admissible test vector to identify \(\beta_i\). The normal derivatives vanish: they agree across phases by the natural boundary condition, and their sum vanishes by \(\sum_i u_i=1\); in the scalar case the usual Neumann condition holds. The divergence of the stress tensor
\(\sum_i [(\epsilon|\nabla u_i|^2+\epsilon^{-1}W(u_i))\mathrm{Id}-2\epsilon\nabla u_i\otimes\nabla u_i]\)
is then \(\sum_i\beta_i\nabla u_i\), since the common \(\lambda\) cancels. Integration by parts in (10) gives
\[
 \mathscr H^\epsilon_u(X,\dot c)=
 \int_{\partial\Omega}\sum_i
   \left(\epsilon|\nabla u_i|^2+\epsilon^{-1}W(u_i)
                   +\beta_i(c_i-u_i)\right)X\cdot\nu
       +|\Omega|\sum_i\beta_i\dot c_i .
\]
At fixed fractions this is exactly the individual formal boundary expression of [HDR, (4.12),(4.13)] with \(\mu_i=-\beta_i\). The envelope of these expressions, not an arbitrary one of them, gives the two actual derivatives. The bulk statement (10)–(11) does not require these additional smoothness hypotheses or boundary calculations.

## 6. Consequences and precise historical scope

**The two sides can differ.** Take the unit disk, two unit-tension phases each of fraction \(1/2\), and the area-preserving deformation \(\Phi_t=\operatorname{diag}(e^t,e^{-t})\). The minimizing interfaces of the disk are diameters (the classical orthogonal-cap disk model, e.g. [XZ, §3]). The relative pressure is zero, and the value in direction \(X=(x_1,-x_2)\) for a diameter of tangent angle \(\theta\) is \(2\cos(2\theta)\). Hence the right derivative of the minimum is \(-2\) and the left derivative \(+2\). This example is within the smooth strict-convexity class, and demonstrates why a derivative based on an arbitrary chosen optimizer cannot describe a nonunique case.

**Maximin condition for shape optimization.** For the scale-invariant profile \(|\Omega|^{-(d-1)/d}\mathcal I_\sigma(\Omega,c)\) at fixed fractions, subtract
\((d-1)\mathcal I_\sigma B_{\Omega,X}/(d|\Omega|)\) from every linear form (2) before applying the common scale prefactor. At a local maximum among all nearby ambient shapes, each direction has minimum of the normalized active forms \(\le0\) and maximum \(\ge0\). The same holds at a fixed-volume local maximum after homothetically normalizing each transported domain. Thus zero belongs to the weak-* closed convex hull of the normalized active forms, by Hahn–Banach separation. Equivalently there is a probability measure on the compact minimizing set whose average normalized first variation vanishes in every such direction: integration is weak-* continuous in the probability measure because each active form at any fixed \(X\) is continuous in the minimizing partition, and finite mixtures are dense in probabilities on a compact metric space. For restricted admissible shapes, the necessary condition applies after restriction to any linear space of two-sided realizable directions (for example \(C^2\) deformations when working within uniformly strictly convex \(C^2\) domains). It does not assert optimal shapes are known. If one fixes instead absolute volume targets with differentiable variations of their own, the same proof replaces \(|\Omega|\dot c_i+c_iB_{\Omega,X}\) in (2) by the derivative of the actual target \(V_i\), provided the targets sum to \(|\Omega_t|\).

**What is answered.** Bogosel–Oudet studied (1) and (4) of [BO] and treated the shape derivative in §3.4 formally through phase-field minimizers assumed unique. Bogosel's [HDR, §4.5, p. 62] explicitly asks for calculating directional derivatives in the general case. Theorem B supplies this calculation for the stated fixed-diffuseness models, including the quartic used in the computations and arbitrary minimizer multiplicity; Theorem A independently supplies the sharp-interface analogue and extends it to fixed metric tensions. Both allow joint shape and fraction directions. These results do not address other obstacles or phase-field relaxations, possible derivatives with respect to the tensions themselves, the global optimal-container conjecture, or domains changing by deformations outside the stated \(C^1\) class. In particular permitting triangle equalities here uses that the first shape stress is identical for all labels at a given unoriented normal, not that the pairwise interface measures converge individually.

## Primary references

- [BO] B. Bogosel and E. Oudet, *Longest minimal length partitions*, Interfaces Free Bound. **24** (2022), 95–135, [DOI 10.4171/IFB/468](https://ems.press/content/serial-article-files/36673?nt=1), especially (1), (4), and §3.4. Their Theorems 2.1 and 2.3 prove existence of convex maximizing containers.
- [HDR] B. Bogosel, *Shape Optimization: Theoretical, Numerical and Practical Aspects*, habilitation, École Polytechnique, 2024, HAL tel-04595474v1, [author PDF, p. 62, §4.5](https://beniamin-bogosel.github.io/pdfs/Habilitation.pdf#page=62).
- [XZ] C. Xia and J. Zheng, *Isoperimetric comparison for surfaces with nonnegative curvature and uniformly convex boundary*, [arXiv:2611.11728v1](https://arxiv.org/pdf/2611.11728v1), the classical disk model reviewed in §3.

Prior-art search through 17 December 2026 located the formal formulas and the explicit request above, but no earlier proof of the full directional envelopes (3) and (11) for the stated sharp and diffuse profiles. The general Danskin principle, Caccioppoli partition calculus, and BV compactness are classical; the point here is the uniform constraint transfer and the weighted stress continuity that make the envelope exact in this setting.
