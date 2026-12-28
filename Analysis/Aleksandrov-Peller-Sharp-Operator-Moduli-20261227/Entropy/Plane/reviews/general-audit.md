# Adversarial audit of the extension to fixed dimension

## Finding

I found no mathematical gap in the proposed fixed-dimensional lower bound. The tested statement concerns a finite set of \(n\) distinct points in \(\mathbb R^d\), \(d\ge1\). There is a real skew-symmetric matrix \(K\) with \(\max_\ell\|[X_\ell,K]\|\le1\) and a real 1-Lipschitz function \(f\) with \(\|[M_f,K]\|\ge c_d\log n\), where \(c_d>0\) may depend on the dimension. I checked the new moment construction, the matrix recursion, all three terms of the connector, the point-dependent synthesis and the extension of the binary argument. I also checked the proposed passage to compact joint spectra subject to the stated weak trace theorem. This is a paper audit. It makes no claim of formal verification, novelty or dimension-free constants.

The main danger is the dependence of a propagated input on the terminal leaf. Estimating its energy at all nodes directly from conditional success would be unjustified. The proposed proof first estimates energy on successful transitions, controls oscillation independently, and only then applies conditional success to a constant on the entire band. That ordering is sound.

## Geometry, bounded cuts and small singular values

Let \(m_B=\nu(B)\), \(E_B\) denote conditional averaging on a band, \(A_B,F_B\) its early and late groups, and \(r(a)=D_i\) the scale of a point in group \(S_i\). Write \({\cal C}_B\) for the possible moments \(E_B[(a-o_B)\beta]\) with \(\beta\) supported in \(A_B\), of zero mean and bounded by \(1/r(a)\) there. This body is contained in the Euclidean unit ball by the scale inequality.

For rank \(r>0\), let \(V\) have as columns \(r\) points of the body with maximal absolute determinant in an orthonormal basis of its span. The determinant is positive in absolute value. Symmetry, convexity and single-column replacements give \(V\mathbb B_1^r\subset {\cal C}_B\subset V\mathbb B_\infty^r\). By singular value decomposition \(M_B=(VV^\top/r)^{1/2}\) maps the unit Euclidean ball onto \(V\mathbb B_2^r/\sqrt r\). Consequently
\[
 M_B\mathbb B_2^d\subset {\cal C}_B\subset r M_B\mathbb B_2^d,
 \qquad 0\le M_B\le I .
\]
Each column \(M_Be_j\) is feasible separately, producing \(\eta_B\) with \(E_B\eta_B=0\) and \(E_B[(a-o_B)\eta_B^\top]=M_B\). At a vertex of the feasible polytope for one column, at most \(d+1\) entries **in \(A_B\)** are off the endpoints. Outside \(A_B\) all entries vanish. The resulting sign and exception cuts cost a bounded number per group for fixed \(d\).

For any unit eigenvector \(u_j\) of \(M_B\), with eigenvalue \(\sigma_j\), put \(t_j=u_j\cdot(a-o_B)\). A median \(b_j\) for weights \(\nu(a)/r(a)\) on \(A_B\) gives
\[
 E_B[1_{A_B}|t_j-b_j|/r(a)]
     =\sup_{v\in{\cal C}_B}u_j\cdot v\le d\sigma_j .
\]
Indeed, subtracting the intercept gives the upper bound on every feasible functional, and the signs off the median can be completed at ties to give zero weighted mean. A zero eigenvalue therefore makes \(t_j\) constant on all of \(A_B\), so singular directions contribute exactly zero to the relevant commutators. For positive eigenvalues a union bound loses at most \(d^2/C_d\) of the band probability in obtaining \(|t_j-b_j|\le C_d\sigma_jD_i\) simultaneously. Choose \(C_d\) large compared with \(d^2\) and the lower bound for \(m_{A_B}/m_B\).

A point in the latest surviving group bounds all \(|b_j|\) by \(C'_d D_{i_*}\). Removing a fixed number of final groups ending there guarantees \(|b_j|\le\delta D_i/(2\sqrt d)\) on retained earlier groups at cost \(O_d(m_B/k)\). At every retained point some coordinate \(p\) satisfies \(|t_p|\ge\delta D_i/\sqrt d\), forcing \(\sigma_p\ge\delta/(2\sqrt d C_d)\). This excludes rank zero in large bands. It also verifies the pivot step when \(d=1\) or all points lie on an affine line.

In each family take \(X=t_p\). The ratio bin for any \(\sigma_j>0\) gives
\[
 |t_j-b_j-\sigma_j\gamma_j X|\le \sigma_j D_i/R_B,
 \qquad R_B=\log(ek).
\]
Subtracting for a separated pair cancels the intercept. The denominator dominates the earlier scale. The resulting normalized error is \(O_d(1/R_B)\) after dividing by \(\sigma_j\). The inherited norm on each active piece has diameter bounded uniformly even for arbitrarily small \(\sigma_j>0\), by subtracting this same inequality within the piece. The maximum of all rescaled inherited norms is a norm on \(\mathbb R^d\). The halving argument needs at most \(9^d\) balls by volume comparison. The Euclidean part of this norm must be retained on every piece, including inactive pieces in \(F_B\). This is needed below.

The number of families is \(O_d(R_B^d)\), and the two mass discards lose \(O_d(R_B^d(k^{-1}+k^{-1/2}))m_B\). For each fixed \(d\) this is a vanishing proportion. The logarithm of the number of cuts still costs \(O_d(1+\log(1+\log k))\) per unit mass. The entropy and score arguments thus allow a cutoff \(k_0\) depending on \(d\) and the hierarchy constants.

On one active family the centered Hilbert matrix \(Z\) kills the normalized constant and has absolute weighted row bound \(O_d(R_B)\). In positive eigendirection \(j\) the commutator divided by \(\sigma_j\) has principal kernel \(\gamma_j Z\) on normalized indicators and the error just estimated times the kernel for \(Z\). The principal term has zero row mean. The absolute row and column integrals of the error are bounded. When the row point varies inside a descendant \(h\) generations down, the inherited norm bounds the normalized numerator change by \(O_d(2^{-h}D_i/R_B)\) and the denominator change by \(O_d(2^{-h}D_i)\). Both denominators dominate the earlier scale, giving an error change \(O_d(2^{-h}/R_B)\). This proves the uniform estimates for \(q_B=M_B^\dagger r_B\), including oscillation. There is no loss of \(\|M_B^\dagger\|\) in this argument. The zero-axis observation proves \(r_B=M_B q_B\) even for singular \(M_B\).

The \(d+d^2\) vanishing moments on \(r_B\) give those of \(q_B\) by a fixed linear transformation on each band. The sign projection has expected squared norm at most \(d+d^2\), since only distinct original split signs appear along one restricted path. A fixed projection cutoff chosen for \(d\), followed by a sufficiently large \(k_0\), preserves the local entropy gain. The centered operator sum uses the same two-sided geometric projection estimate as before.

## Matrix recursion with varying axes

Along a sampled branch, let \(a_R\) indicate the successful transition into \(F_R\) from a large band. On any large \(R\) its conditional expectation is at least \(c>0\). It is determined by the next-generation band. Write \(W_R=M_RM_R^\top\), \(C_R=I-a_RW_R\). Use zero matrices \(M_R\) and zero inputs on small or terminal bands. All products use the global coordinates. The recursion
\[
 x'=C_R x+a_R M_Rv_R,\qquad x_{\mathrm{initial}}=0
\]
unrolls with the strict intermediate factors in chronological order, latest on the left. Neither endpoint contributes a transition factor to \(C_{B:R}\).

For a contraction \(M\), setting \(W=MM^\top\) gives
\[
 |(I-W)x|^2\le |x|^2-|M^\top x|^2,\qquad
 M^\top(I-W)=(I-M^\top M)M^\top .
\]
Young's inequality therefore gives (B), including for complex inputs,
\[
 |x'|^2\le |x|^2-\tfrac12a_R|M_R^\top x|^2+3a_R|v_R|^2 .
\]
This is a deterministic inequality along each branch. There is no assumption that different matrices commute. Summing in generation proves the successful-time estimate even for inputs that depend on the final leaf. For band-constant inputs the state at \(B\) is constant on \(B\). Taking conditional success then proves (A) with constant \(6/c\).

For (C) put \(y_B=e_\ell E_Bg\), \(v_R=M_R^\top y_R\), \(z=y-x\), \(\Delta=y'-y\). Then \(z'=(I-a_RW_R)z+\Delta\). In expanding its square the term with \(a_RW_Rz\) against \(\Delta\) is bounded by \(\frac12a_R|M_R^\top z|^2+2|\Delta|^2\). The surviving mixed term is \(2\operatorname{Re}\langle z,\Delta\rangle\), with expectation zero conditional on the present band since \(z\) is adapted. Summing and using orthogonality of the increments together with the initial conditional mean proves
\[
 c\sum_Bm_B|M_B^\top(y_B-x_B)|^2\le 6\|g\|_2^2.
\]
Conditioning the indicator against \(\Delta\) itself would be invalid. The expansion avoids that error.

## Checking the connectors

A connector from a later band \(B\subset F_R\) into the early groups \(A_R\) has kernel
\[
 m_R^{-1} q_B(x)^\top M_B^\top C_{B:R}M_R\eta_R(a)
\]
on \(B\times A_R\) and the negative transpose on \(A_R\times B\). The product is fixed on \(B\), since each strict intermediate success is already decided by the child containing \(B\). The zero means of \(q_B\) and \(\eta_R\) therefore kill the two terms of the scalar constant-vector score separately. Overlap between different connectors does not affect this argument.

Writing \(d_R^+\) for the last scale of \(A_R\), let \(g_R^0=d_R^+\eta_R\) and \(g_R^\ell=(a_\ell-o_{R,\ell})\eta_R-M_R^\top e_\ell\) on **all of \(R\)**, extended by zero outside. Both are bounded and have zero mean by the moment identities and \(d_R^+\le C r(a)\) on \(A_R\). The coefficient cuts fix \(\eta_R\) on each strict descendant, and the inherited Euclidean norm controls the variation of \(a_\ell\) there. Hence (12) bounds \(\sum_R m_R |v_R^j|^2\) by \(C_d\|g\|_2^2\) for \(v_R^j=E_R(g_R^jg)\).

In the commutator the integral in \(a\) contributes
\[
 E_R[(x_\ell-a_\ell)\eta_R(a)g(a)]
    =t_R(x)v_R^0-v_R^\ell-M_R^\top e_\ell E_R g,
 \qquad t_R(x)=(x_\ell-o_{R,\ell})/d_R^+ .
\]
This checks both the sign and order of multiplication in (D). The last term of (D), summed over successful ancestors, combines with \(r_B^\ell E_Bg\) to give \(q_B^\top M_B^\top(y_B-x_B)\). The sum is controlled by (C) and the synthesis estimate (12). The terms in \(v_R^\ell\) use (A) and (12). Taking adjoints of the bounded sums handles the reverse rectangles.

## The terminal-leaf term

For a terminal point \(x\) in \(B\) put
\[
 H_B(x)=\sum_{R\succ B}a_R C_{B:R}M_R\,t_R(x)v_R^0,\qquad
 b_B=\sum_{R\succ B}2^{-\operatorname{dist}(R,B)}|v_R^0|.
\]
Only successful transitions enter \(H_B\). This ensures \(|t_R(x)|\le C\) because \(x\) belongs to a group in \(F_R\) of scale at most \(C d_R^+\). Applying (B) on the path to the fixed terminal leaf and averaging gives
\[
 \mathbb E_\nu\sum_{B\ni x}a_B|M_B^\top H_B(x)|^2
 \le 6C^2\sum_Rm_R|v_R^0|^2 .
\]
The input need not be adapted in this estimate.

Every point in \(B\) lies in a single inherited piece at each strict ancestor. The Euclidean part of the norm there bounds \(\operatorname{osc}_{B'} t_R\le C2^{-h-j}\) for \(R\) successful at distance \(h\) above \(B\), and \(B'\) another \(j\ge0\) levels below. All propagation matrices are contractions fixed on \(B\). Consequently \(\operatorname{osc}_{B'}H_B\le C2^{-j}b_B\). Jensen on each branch with weights \(2^{-h}\), \(h\ge1\), followed by summation in the generation and averaging, gives \(\sum_Bm_B b_B^2\le\sum_Rm_R|v_R^0|^2\).

For \(\overline H_B=E_BH_B\), the exact step from successful times to all nodes is
\[
 \begin{aligned}
 c\sum_Bm_B|M_B^\top\overline H_B|^2
 &\le\mathbb E_\nu\sum_{B\ni x}a_B |M_B^\top\overline H_B|^2\\
 &\le 2\mathbb E_\nu\sum_{B\ni x}a_B |M_B^\top H_B(x)|^2
          +2C^2\sum_Bm_B b_B^2 .
 \end{aligned}
\]
The first line uses conditional success only on a band-constant vector. The second follows from \(|H_B-\overline H_B|\le C b_B\). The mean part is therefore controlled by (12).

On \(B\), all coefficients of \(H_B(x)\) other than the affine \(t_R(x)\) are fixed. Thus \(H_B\) is affine on \(B\) even when the matrices at successive ancestors have unrelated eigenspaces. The residual family
\[
 u_B=1_B b_B^{-1}q_B^\top M_B^\top(H_B-\overline H_B)
\]
has zero mean by **all** the first moments and zero means of \(q_B\). Set it to zero when \(b_B=0\). The product estimate gives \(\|u_B\|_\infty\le C_d\) and \(\operatorname{osc}_{B'}u_B\le C_d2^{-j}\). For fixed input \(g\) these are uniform admissibility conditions, which suffice for (12) even though \(u_B\) can depend on \(g\). This controls \(\sum_B b_Bu_B\) and completes the check. No uniform pointwise control of the times between successes is needed.

## Binary reduction and invariant

The elementary dyadic construction uses radii \(5r/8,7r/8\) with independent random orderings at each scale. The fixed-point survival bound \(\sqrt{|B(x,r/2)|/|B(x,r)|}\) telescopes to at least \(n^{-1/2}\) in any dimension. The first differing label uses the common history of all coarser labels, so \(4r\) at that split is an ultrametric even if labels agree again later. Distances across the split are in \((r/8,4r]\). Euclidean packing in dimension \(d\) bounds the arity by \(65^d\). A balanced binary refinement costs at most \(a=\lceil d\log_2 65\rceil\) levels at each scale. Keeping one original depth residue modulo \(25a\) suffices for the child-to-parent diameter ratio since \(32\cdot2^{-25}<10^{-6}\). The fair path after the first random pruning chooses the lighter child with its original conditional probability. At excluded split levels in the second pruning a fair single child preserves this path law for each fixed residue, so counting retained splits and averaging over the residue divides the expectation by its modulus.

In the equal-weight version used in the manuscript let \(a=D^\top u\), \(b=VD\) for an orthonormal set of rows spanning \(u^\perp\), and choose unit \(A\in\ker b\) with \(A\cdot a\le0\). This includes \(d=1\) with zero rows in \(b\). Assume \(|Dt|^2+|R\cdot t|^2\le16|t|^2\), with \(R=4d_vr_v=8e_v\), and set \(Z=16|t|^2-|bt|^2\). Since \(bA=0\) and \(\|b\|\le4\), one has \(|bt|^2\le16(|t|^2-|A\cdot t|^2)\). Hence \(|A\cdot t|\le\sqrt Z/4\) and \(|a\cdot t|^2+|R\cdot t|^2\le Z\). The new split row and error row have absolute inner products with \(t\) at most \(3\sqrt Z/8\) and \(6\delta\sqrt Z\), respectively, by the stated update with \(k=A-a\). Their squared sum is at most \(Z\) for \(\delta=10^{-3}\). This closes the invariant independently of future directions. The bounds \(1\le|k|\le5\) justify the cross-kernel slope bound \(10/(\mu(v)d_v)\) and allow a single column to capture at least \(1/d\) of the expected depth. The Haar estimates are scalar estimates for each entry and require no change in dimension.

The alternative arbitrary-weight lemma also works. Its kernel has half the equal-weight normalization. With sibling mass fraction \(\theta\), the split row becomes \((1-\theta)a+\theta(A+\epsilon R/4)\) and the error row \(R_w=(d_w/d_v)(R+4\epsilon\theta k)\). Their squared inner products sum to at most \(((1-\theta)+\theta(1/4+52\delta^2))Z\le Z\). The off-diagonal Haar error uses \(\sqrt{\mu(w)/\mu(c)}\), with \(c\) the child containing \(w\). For each fixed-depth column the sum of these squared ratios is at most two. The scalar increments have conditional mean zero and a difference of conditional child means equal to \(d_v\operatorname{sgn}(k_{v,j})/2\), yielding the claimed weighted score. This separate version is unnecessary for the equal-weight proof.

## Transfer to commuting selfadjoint tuples

I checked the transfer with the maximum norm over coordinates, conditional on the stated Caspers–Sukochev–Zanin weak trace estimate for each individual coordinate symbol. In the finite joint resolutions the identity follows from \(\sum_\ell(z_\ell-w_\ell)^2=|z-w|^2\) off the diagonal, with the diagonal difference zero. On a rank-one test \(uv^*\), each transformed matrix has rank at most the smaller joint spectral cardinality since its range and adjoint range are contained in the spans of \(P_zu\) and \(Q_wv\). These reducing spans suffice for the stated weak trace input. Each \(D_\ell=S_\ell X-XT_\ell\) has rank at most \(2N\) under the rank hypothesis. The trace pairing uses at most the minimum of these ranks, giving a harmonic sum. A nearest-point map to a maximal \(h\)-separated net costs at most \(h\) on each coordinate and on the function, so \(\|X\|\le2\) gives the stated \(5h\) and \(4h\) estimates.

For a separated finite test the dyadic sum of the smooth annular symbols in the manuscript telescopes to \(z_\ell/|z|^2\) on \(|z|\ge1\). Dilation preserves the Fourier \(L^1\) norm up to the explicit coefficient \(2^{-k}\), so the corresponding Schur multiplier norm is bounded. Applying the multipliers at scale \(r\) to the coordinate commutators and dividing their sum by \(r\) recovers \(K\) on off-diagonal entries and also on the zero diagonal. Hence \(\|K\|\le C_d/r\).

With \(n_j=2^{2^j}\), \(m=n_{j-1}\) and maximal separation \(h_j\), the packing estimate \(m^2\le(m-1)(1+2h_{j-1}/h_j)^d\) gives \(h_j/h_{j-1}=O_d(m^{-1/d})\). A ball of radius \(h_{j-1}\) contains at least \(m\) of the new points. After matching one value, the two 1-Lipschitz functions differ on this cluster by at most \(4h_{j-1}\). Clamping by the upper and lower Lipschitz extensions moves the old function everywhere by at most the same amount. The total movement can be made at most a quarter of the diameter by choosing the initial stage large. Later movement on each cluster is \(O_d(h_j)\), which costs only \(O_d(1)\) on its scalar commutator by the preceding generator bound. The lower gain is of order \(\log n_j\), so the loss can be absorbed uniformly beyond a fixed stage.

For \(h\le h_j\), the unitary orbit Taylor error is at most \(t^2\|K_j\|\|[K_j,B]\|\), by integrating twice and bounding the double commutator by \(2\|K_j\|\|[K_j,B]\|\). Thus \(t=c_d h\) with a sufficiently small constant gives the claimed output and an input margin. The diametral pair handles smaller \(j\). For a fixed tuple with joint spectrum \(E\), disjoint neighborhoods of the test points have nonzero joint projections by the support property of the joint spectral measure. Replacing each neighborhood by its center changes both the tuple and its scalar image by at most the radius. A rotation on one selected vector in each projection then realizes the finite test, with rank bounded by the number of test points and an approximation error at most twice the radius. The radius can be chosen after the finite test is fixed.

In the normal case each real coordinate difference is bounded in norm by the complex difference and the reverse comparison costs at most two. Using tuple budget \(h/2\) for the lower bound is sufficient by monotonicity of the packing number. These checks address the transfer assuming the stated weak trace input, without an independent literature audit.
