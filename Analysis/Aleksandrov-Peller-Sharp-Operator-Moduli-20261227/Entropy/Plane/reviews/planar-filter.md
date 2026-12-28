# Operator filters replacing scalar stopping, and the full fixed-dimensional lower test

This supplements the current Plane/paths.tex argument. It is an independent replacement for the spreads and stopping part, retaining the compressed Hilbert tests, inherited cuts, entropy accounting and random signs there. The matrix-valued transfer removes any need for compatible principal axes between successive clusters. Constants below may depend on the fixed dimension \(d\).

## Scope and retained material

Let \(F\subset\mathbb R^d\), \(n=|F|\ge2\), \(d\ge1\). The construction gives a real skew \(K\) and real \(1\)-Lipschitz \(f\) on \(F\) with
\[
 \max_\ell\|[X_\ell,K]\|\le1,\qquad \|[M_f,K]\|\ge c_d\log n.
\]
The reduction by an ultrametric skeleton is identical, using bounded packing in \(\mathbb R^d\) at a fixed scale ratio. For the binary lemma in planar-allbinary.tex take \(d\) generators, a \(d\times d\) ancestor matrix and use all \(d-1\) orthogonal rows as \(b\). Thus \(b\) is a \((d-1)\times d\) matrix, choose \(A\in\ker b\) unit, and \(Z=16|\xi|^2-|b\xi|^2\) dominates \(16|A\cdot\xi|^2\). The same invariant and Haar proof work. One output column captures \(L/d\).

For the long paths retain the bands \(B\), masses \(m_B\), early groups \(A_B\), later groups \(F_B\), endpoint \(o_B\), scales \(D_i=d(a)\) and filtration \(\mathcal P_t\) of Plane/paths.tex. In this note the uppercase \(d\)-dependent constants are dimension dependent and \(d(a)\) always denotes scale. Small and terminal bands have zero operators and matrices. Retain the entropy bound (1) there, since the new cuts are still polynomial in \(R_B=\log(ek)\).

## Moment body and simultaneous normalized axes

At each large band use the symmetric compact convex body
\[
 C_B=\{ E_B[(a-o_B)\beta(a)] : \operatorname{supp}\beta\subset A_B,\
                       E_B\beta=0,\ |\beta(a)|\le1/d(a)\}.
\]
It lies in the Euclidean unit ball by the scale bound. Use John's theorem in its linear span to choose a symmetric positive semidefinite \(M_B\) with
\[
 M_B\mathbb B_2\subset C_B\subset\sqrt d\,M_B\mathbb B_2,\qquad
                   0\le M_B\le I.
\]
Use zero on the orthogonal complement and \(M_B=0\) if the body is zero. For a self-contained alternative, take independent maximizing-volume vectors \(b_1,\ldots,b_r\) from the body in its span, \(r\le d\). These give
\(\{\sum t_i b_i:\sum |t_i|\le1\}\subset C_B\subset\{\sum t_i b_i:|t_i|\le1\}\)
by Cramer's rule. Thus \(M_B=(\sum b_i b_i^\top/r)^{1/2}\) works replacing \(\sqrt d\) by \(d\), which is harmless throughout.

Choose a vector of real functions \(\eta_B\) whose components are feasible for the body and satisfy
\[
 E_B\eta_B=0,\qquad E_B[(a-o_B)\eta_B(a)^\top]=M_B.
\]
Use vertices of the constrained boxes, so each component is \(\pm 1/D_i\) except on at most \(d+1\) points. This implements the same bounded number of anchor cuts per group as before.

Take an orthonormal eigenbasis \(u_j\) of \(M_B\) with eigenvalues \(\sigma_j\). Write \(X_j=u_j\cdot(a-o_B)\). Choose weighted medians \(b_j\) of \(X_j\) on \(A_B\) with weights \(\nu(a)/d(a)\). Then
\[
 E_B \mathbf1_{A_B}|X_j-b_j|/d(a)
       = \sup_{v\in C_B} u_j\cdot v \le d\,\sigma_j .
\]
The equality follows by taking \(\beta=\operatorname{sgn}(X_j-b_j)/d(a)\) on \(A_B\), choosing admissible signs in \([-1,1]\) at ties to secure zero mean. By Markov and a union bound there is a fixed positive fraction \(G\) of \(A_B\) on which
\[
                 |X_j-b_j|\le C_d\sigma_j D_i\quad\text{for all }j.
\]
For zero axes this is exact. Let \(i_*\) be the latest group containing a point of \(G\). All \(|b_j|\le C'_d D_{i_*}\). Removing that group and a fixed number of predecessors costs \(O_d(m_B/k)\) in mass, after which \(|b_j|\le \delta D_i/(2\sqrt d)\) for all remaining groups of \(G\). Assign each retained point a coordinate \(p\) such that
\[
             |X_p|\ge\delta D_i/\sqrt d .
\]
Then \(\sigma_p\ge c_d>0\) automatically. In particular a zero moment body cannot occur on a large band.

Use the pivot \(p\), its sign, the same large modulus of group indices, and intervals of width \(1/R_B\) for each bounded ratio
\[
                (X_j-b_j)/(\sigma_j X_p)\quad(\sigma_j>0)
\]
to form families. There are \(O_d(R_B^d)\) families. The same two mass discards as in Plane/paths.tex cost \(o_d(m_B)\). Take representatives \(\gamma_j\) for these intervals. On pairs from distinct active cells of the same family, \(X=X_p\) has difference comparable to the larger scale and
\[
 \frac{X_j(a)-X_j(a')}{X(a)-X(a')}
           =\sigma_j(\gamma_j+O_d(1/R_B)).
\]
For zero axes the numerator vanishes. For the inherited cuts use the maximum of the Euclidean norm divided by \(D_i\) and the seminorms
\[
     \frac{R_B}{\sigma_j D_i}
             |(u_j-\sigma_j\gamma_j u_p)\cdot(a-a')|
\]
over positive axes on active pieces. All initial diameters are bounded. As in the planar proof, simultaneous halving at each generation costs a bounded number of cuts in the maximum rescaled norm in dimension \(d\).

Keep the Hilbert construction (6), (7) with this \(X\), including exact centering and diagonal removal. For the resulting original-coordinate commutators \(Y_B^\ell\) define \(r_B^\ell=Y_B^\ell\mathbf1_B\), and group these as \(r_B\in\mathbb R^d\). The normalized remainder estimates just established give
\[
 r_B=M_B q_B,\qquad
  |q_B|\le C_d,\qquad
 \operatorname{osc}_{B'}q_B\le C_d2^{-h}
\]
on descendant bands \(B'\) at depth \(h\ge1\). Indeed take \(q_B=M_B^\dagger r_B\) by inverting on the range.
In direction \(u_j\), after dividing by \(\sigma_j\), the term \(\gamma_j Z\) has row mean zero. Its remainder has pointwise kernel factor \(O_d(1/R_B)\) and oscillation \(O_d(2^{-h}/R_B)\), so (7) suffices. For the oscillation the numerator after subtracting \(\sigma_j\gamma_j(X-X')\) has the required variation by the inherited seminorm, and the denominator is controlled by the Euclidean part exactly as for (9). The estimates (8), (9) for the operator terms persist, with the row statement now as displayed above.

Impose (10) in all original coordinates, so each component of \(q_B\) has zero mean and all first moments zero on \(B\). The total number of constraints is at most \(d+d^2\). The same orthogonal projection of the sign vector and discard argument works with constants depending on \(d\). Thus (11) holds, and (12) applies to \(q_B\). The double-centered parts have bounded sum by (9) and (13) as before.

## A passive propagation estimate

Call a transition from band \(R\) to a child a success if \(R\) is large and the child lies in \(F_R\). Write \(a_R\in\{0,1\}\) for this event along a sampled branch. The latter half has conditional probability at least \(c>0\) on each large \(R\). Thus \(a_R\) is known one generation after \(R\). Put
\[
       P_R=M_R M_R^\top,\qquad C_R=I-a_R P_R .
\]
The letter \(C_R\) now denotes a transition matrix, no longer the moment body. For strict ancestor \(R\supsetneq B\) denote by \(C_{B:R}\) the ordered product of the \(C_J\) over strict intermediates on the path to \(B\), with later matrices on the left. Empty products are identities.

Two elementary estimates suffice even for arbitrarily varying, singular matrices.

* At each band \(R\) prescribe a vector \(v_R\) constant on \(R\). Start with state \(x=0\) on generation zero. At a child set \(x'=C_R x+a_R M_R v_R\). Then
\[
 \sum_B m_B |M_B^\top x_B|^2\le C\sum_R m_R |v_R|^2,\qquad
 x_B=\sum_{R\supsetneq B} a_R C_{B:R}M_R v_R.
 \tag{A}
\]
On every branch, even with inputs depending on the final leaf,
\[
 |x'|^2\le |x|^2-\tfrac12 a_R |M_R^\top x|^2+3a_R |v_R|^2 .
 \tag{B}
\]
Indeed \(\|(I-P_R)x\|^2\le\|x\|^2-\|M_R^\top x\|^2\) and
\(\|M_R^\top(I-P_R)x\|\le\|M_R^\top x\|\). Use Young on the cross term. Sum over generations and take expectation. When inputs are adapted, \(x_B\) is constant on \(B\), so conditional success gives (A). The same works when \(v_R\) is constant on the success event in \(R\), which is all that matters.

* For \(g\in L^2(\nu)\) take \(y_B=e_\ell E_Bg\), and use \(v_R=M_R^\top y_R\) in the state recursion. Then
\[
               \sum_B m_B|M_B^\top(y_B-x_B)|^2\le C\|g\|_2^2 .
 \tag{C}
\]
Indeed with \(z=y-x\), \(\Delta=y'-y\), one has \(z'=z-a_RP_Rz+\Delta\).
Thus
\[
 |z'|^2\le|z|^2-\tfrac12 a_R |M_R^\top z|^2
       +2\operatorname{Re}\langle z,\Delta\rangle+3|\Delta|^2 .
\]
Here the cross term involving \(a_RP_R z\) was estimated by Young. The sole remaining cross term has mean zero by conditional expectation at the previous generation. Sum over generations, using conditional success and orthogonality of the ordinary martingale increments, including its initial value. This proves (C). The proof allows complex \(g\).

## Connector formula

For \(B\) a strict descendant of a large \(R\), connected only if \(B\subset F_R\), put
\[
 K_{B,R}(x,a)
   =m_R^{-1} q_B(x)^\top M_B^\top C_{B:R}M_R\eta_R(a),
                \qquad x\in B,\ a\in A_R ,
\]
with the negative transpose on the reverse rectangle and zero elsewhere. It has zero scalar score for any \(f\) by the two zero means. No use of conditioning on random signs is needed for this statement.

Put \(d_R^+=D_i\) for the last group of \(A_R\) and use
\[
    g_R^0(a)=d_R^+\eta_R(a),\qquad
    g_R^\ell(a)=(a_\ell-o_{R,\ell})\eta_R(a)-M_R^\top e_\ell
\]
on \(R\), extended by zero elsewhere. These are admissible in (12) by the moment equation, the scale estimates and the inherited cuts. In particular on \(F_R\) the first is zero and the second is the constant \(-M_R^\top e_\ell\). Let
\[
      v_R^j=E_R(g_R^j g),\qquad t_R(x)=(x_\ell-o_{R,\ell})/d_R^+ .
\]
Then \(\sum_R m_R |v_R^j|^2\le C_d\|g\|_2^2\).
Expanding \(x_\ell-a_\ell\) about \(o_R\), the output on \(B\) from this rectangle in the coordinate commutator is
\[
 q_B(x)^\top M_B^\top C_{B:R}M_R
     \big(t_R(x)v_R^0-v_R^\ell-M_R^\top y_R\big).
 \tag{D}
\]
The reverse rectangle gives the adjoint. Thus the prediction term together with \(r_B^\ell E_B g\) in (13) gives \(q_B(x)^\top M_B^\top(y_B-x_B)\), controlled in sum by (12) and (C). The \(v_R^\ell\) term is controlled by (12) and (A).

## Variable-input synthesis

For the sole remaining term use a terminal leaf \(x\) and, at each band \(B\) containing \(x\), the state
\[
    H_B(x)=\sum_{R\supsetneq B} a_R C_{B:R}M_R\, t_R(x)v_R^0 .
\]
On a successful transition at \(R\), the points \(x\in F_R\) satisfy \(|t_R(x)|\le C\). Otherwise the input can be taken as zero. The pathwise estimate (B) therefore yields
\[
 \mathbb E_\nu\sum_{B\ni x} a_B |M_B^\top H_B(x)|^2
      \le C\sum_R m_R |v_R^0|^2 .
\]
Although \(H_B\) is anticipative, its oscillation is small. For \(R\) a successful ancestor at generation distance \(h\ge1\), inherited cuts give
\[
 \operatorname{osc}_B t_R\le C2^{-h},\qquad
 \operatorname{osc}_{B'}t_R\le C2^{-h-j}
\]
for descendants \(B'\) further \(j\) generations down. Indeed all points in \(B\) belong to a fixed original group of \(F_R\) of scale at most \(C d_R^+\).
Put
\[
      b_B=\sum_{R\supsetneq B}2^{-\operatorname{dist}(R,B)}|v_R^0|.
\]
Then \(\operatorname{osc}_B H_B\le C b_B\) and
\(\operatorname{osc}_{B'}H_B\le C 2^{-j}b_B\), since the propagation matrices are contractions and are constant on \(B\). Squaring and summing gives \(\sum_B m_B b_B^2\le \sum_R m_R |v_R^0|^2\) by the \(\ell^1\)-norm-one geometric convolution along each branch.

Let \(\overline H_B=E_B H_B\). The successful-node estimate, oscillation bound and conditional success imply
\[
 \sum_B m_B |M_B^\top\overline H_B|^2\le C\sum_Rm_R |v_R^0|^2.
\]
Indeed replace \(H_B\) by its mean inside the successful-node estimate at a cost bounded by \(C\sum_B m_B b_B^2\), then use conditional success only for these means. Thus (12) applies to the sum of the terms \(q_B^\top M_B^\top\overline H_B\).

The remainder is the synthesis \(\sum_B b_B u_B(x)\) with
\[
     u_B(x)= b_B^{-1} q_B(x)^\top M_B^\top
                         (H_B(x)-\overline H_B)
\]
and \(u_B=0\) when \(b_B=0\). This family is admissible in (12). The size and oscillations follow from the estimates above. The mean is zero because \(H_B\) is affine on \(B\) and \(q_B\) has vanishing means and first moments. Although \(u_B\) depends on \(g\), (12) is uniform for families with those fixed constants. This proves the variable-input estimate. Summing the adjoints presents no further issue.

## Quantitative transfer to commuting tuples

For fixed \(d\), all statements with operator distance measured by the maximum over coordinates survive for commuting bounded selfadjoint tuples. The CSZ proof uses
\[
 f(S)X-Xf(T)=\sum_{\ell=1}^d M_{\psi_\ell}(S_\ell X-XT_\ell),\qquad
 \psi_\ell(z,w)= (f(z)-f(w))(z_\ell-w_\ell)/|z-w|^2,
\]
where the right side uses the finite joint spectral resolutions. Each symbol is separately covered by CSZ, including its adjoint, and the finite-rank truncation and net proof in planar-upper.tex are unchanged apart from summing \(d\) bounds. For \(d=2\) the max coordinate norm and complex normal norm are comparable by \(1,2\).

The generator \(K\) for a finite set at separation \(h\) satisfies \(\|K\|\le C_d/h\) automatically when all coordinate commutators are bounded and \(K\) has zero diagonal. Take a smooth dyadic partition of unity in \(|z|\) using \(\chi\in C_c^\infty((1/2,2))\) with \(\sum_{j\ge0}\chi(2^{-j}t)=1\) for \(t\ge1\). The inverse symbols \(z_\ell/|z|^2\) restricted to \(|z|\ge h\) are sums over \(j\ge0\) of
\[
 (2^j h)^{-1}\phi_\ell(z/(2^j h)),\qquad
 \phi_\ell(z)=\chi(|z|) z_\ell/|z|^2 .
\]
Each symbol applied to \(z=x-y\) has Schur norm at most its Fourier \(L^1\)-norm with the corresponding normalization, by integrating rank-one phases. Sum geometrically and apply to \([X_\ell,K]\), then sum in \(\ell\) to recover exactly \(K\).

To select one \(f\), use the same \(n_j=2^{2^j}\), maximal separation \(h_j\), \(m=n_{j-1}\) as in the real paper. Packing gives \(h_j/h_{j-1}\le C_d m^{-1/d}\). For large \(j\) choose \(\eta_j=j^{-2}\). Cover the set by fewer than \(m\) balls of radius \(h_{j-1}\) centered in the set, using maximality at separation strictly greater than \(h_{j-1}\). Subdivide those into \(O_d(m\eta_j^{-2d})\) balls of radius \(\eta_j^2 h_{j-1}\), so one ball of center \(z\) contains \(\gtrsim_d m\eta_j^{2d}\) of the \(n_j\) points at separation \(h_j\). The old prescribed points are \(h_{j-1}\)-separated by induction. At most one is within \(h_j\) of this small cluster, and the number of points to discard to keep the combined set \(h_j\)-separated is \(O_d(1)\). Thus the remaining cluster has logarithmic size comparable to \(\log n_j\).

Initialize with a diametral pair assigned scalar difference \(D\). At each large stage take a local test on the remaining cluster extended to the plane or \(\mathbb R^d\) with Lip 1, and shift it additively. If an old point within \(\eta_j h_{j-1}\) of \(z\) exists, shift to agree there. Other old points are at distance \(\ge h_{j-1}/2\) from this cluster. If there is no such point, match at \(z\) to an extension of the old values of current Lipschitz bound \(L\ge1\). All old distances from the cluster are then \(\ge \eta_j h_{j-1}/2\).
In either case, for the cross pairs requiring a check, the distance to the matching point from the new point is at most \(4\eta_j\) times the pair distance. The new bound \(L(1+8\eta_j)\) follows from the triangle inequality. This costs a bounded factor over all stages. Extend and rescale once. All old values are unchanged, giving the same rotation and joint spectral transfer as in the one-dimensional proof.

## Checks against likely failures

* For singular \(M_B\), equality at each zero-width axis holds for **every** point of \(A_B\), since the weighted median objective is zero. Consequently no error leaks into the missing directions. No inverse norm enters the constant. A common intercept in each coordinate is necessary since the centered slope estimate is on differences.
* The products \(C_{B:R}\) need not commute. They act in chronological order on the input vector. The spatial axes in \(M_B\) are chosen in a fixed global basis, and only the local Hilbert tests work in the local eigenframes. The anchor moment matrix and every propagated component use original coordinates.
* The successful indicator depends on the child. Replacing it by its conditional lower bound directly in (C) without expanding the martingale cross term would be invalid. In (B) the input can depend on the branch arbitrarily. Conditional lower bounds are used only after centering the state at the node.
* A branch may miss every success. The estimates are integrated and use no pointwise geometric tail for the waiting times.
* The residual \(u_B\) above is not independent of the tested data. Its cancellation uses the full first moment conditions. It would fail to follow from the size and oscillation estimates alone.
* Signs are reused at repeated cuts of the same original splitting node. The low-rank projection argument operates separately on a band of a single restricted path, where original node labels never repeat. No cross-band independence is used.
