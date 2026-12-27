# Independent audit and extensions of the finite polydisk obstruction

I checked contacts.tex, SHA-256 8ba9c386bd4d8166aeb83323941dd26c0775e9908f8ae0781a760c7422e245d5, in the context of the complex subquotient paper. I did this independently of the other reviews.

**Verdict.** There is a missing order-two term in the upper-bound lift. A one-line correction fixes it and leaves the theorem and corollary intact. Below I give sharp refinements in terms of the number of ambient coordinates, both for a ray and for a complex subspace of directions. These yield lower bounds in the remaining power-of-two cases of \(\ell_p^n\). They do not settle eventual finite representability.

## Correction and proof audit

In lines 109–114 replace the expansion by
\[
  1+c_k\tau^{h_k}d_{k,j}
      +c_{k-1}\tau^{2h_k}(d_{k-1,j}-d_{L,j})+o(\tau^{2h_k}).
\]
For \(k<L\) the subtracted term vanishes. For \(k=L\) the chosen lift contains the additional term \(-c_{L-1}\tau^2 d_{L,j}\). It can be nonzero and is purely imaginary, so its real part contributes nothing to the displayed strict inequality for the squared modulus. Equivalently skip the expansion of the coordinate itself and expand its squared modulus directly. For \(L=1\) the expansion is unused.

* Lines 30–48. The metric quotient is finite dimensional, so each nonempty fiber has a norm minimizer. Coordinate rotations preserve the ambient norm and complex linearity. The projected sets of scalar violations are polyhedra by real elimination even if the sets of directions are unbounded. This handles the possibility that a norm-minimizing lift of a nearby point stays far from the chosen lift of \(u\). If \(\mathcal D(\varnothing)\) is empty, the infimum over violations gives a positive linear lower bound. The triangle inequality gives the reverse order.
* Lines 50–65. Averaging finitely many witnesses makes every inequality outside the forced set strict simultaneously. Equality of consecutive sets gives a literal first-order lift of norm at most one. The one-sided hypothesis then gives equality. Each other step enlarges a finite set, so a nonconstant case must reach infeasibility.
* Lines 67–99. The real Farkas implication is valid on the affine space \(Qd=v\). A constant of nonpositive sign left after affine elimination can be discarded. Complex equalities are two real equalities. Writing \(e=\|u+\tau v\|-1\), one has \(2\tau\Re d_j+\tau^2|d_j|^2\le 2e+e^2\). If \(e=o(\tau^{2^L})\), the positive real parts after multiplication by \(\tau\) have this same little-oh bound. At stage \(k\) the Farkas inequality bounds negative real parts on \(I_k\) after multiplication by \(\tau\) by \(o(\tau^{2^{L-k+1}})\). Hence \(\tau|d_j|=o(\tau^{2^{L-k}})\) there. In the final step \(d_j=o(1)\) for \(j\in I_L\) and the closed projection contradicts infeasibility. A failure of a uniform positive lower coefficient would have produced precisely such a sequence.
* Lines 101–122. All correction vectors are in the kernel. On \(I_k\setminus I_{k-1}\), \(d_{i,j}=0\) for \(i>k\), and \(d_{k,j}\) is purely imaginary. With the correction above the order-\(2h_k\) coefficient of the squared modulus is exactly \(c_k^2|d_{k,j}|^2+2c_{k-1}\Re d_{k-1,j}\). Choosing constants from high to low indices works since later choices enter at higher orders. The formula on \(I_1\) is exact. Outside \(A\) there is strict slack by finiteness.
* Lines 124–142. Taking half sums and differences recovers all the variables. The last pair has half sum \(s\). Its squared maximum is at least \(|s|^2+|z_{L-1}|^2\), so the lift at \((1,0)\) is extremal and the norm along the ray is at least one. For the trial real values, the earlier squared moduli are \(1-z_j^2+z_j^4\le1\). The lower recurrence even holds for complex variables by averaging the squares of the two moduli. Repeated square roots give the indicated lower bound.
* Lines 144–155. For a nonempty compact Hausdorff space, having first derivative empty means being discrete and finite. The contact of the specific ray has order \(p\) with a nonzero coefficient. Thus the obstruction gives the claimed lower bound. The finite case of the block theorem applies with scalar summands and \(c_0\) embeds isometrically as the functions vanishing at the limit point of \([0,\omega]\). This verifies the corollary conditional on the finite part of that theorem. This audit does not independently certify the long reconstruction and phase proofs.

## Sharp number of coordinates for a single ray

When \(L\ge1\), the smallest possible ambient dimension for a ray of order \(2^L\) is
\[
                           N_{\min}=2L-1.
\]
This allows one-dimensional targets when \(L=1\). For \(L\ge2\) it is attained already in complex dimension two.

For the lower bound put \(J_k=I_k\setminus I_{k-1}\). For \(k<L\), \(d_k\) cannot vanish on all of \(J_k\). Otherwise it belongs to \(\mathcal D(I_k)\) and is strictly inward on \(A\setminus I_k\), causing stabilization at the next stage. Thus \(d_k-d_{k+1}\in\ker Q\) has a nonzero coordinate in \(J_k\) and vanishes on \(I_{k-1}\). If \(J_k\) were a singleton, a suitable complex multiple of that kernel vector, added in small amount to \(d_k\), would make the supposedly forced real part negative without spoiling any other constraint. Therefore \(|J_k|\ge2\) for \(k<L\). The final group has at least one coordinate. The same triangular argument shows \(\dim_{\mathbb C}\ker Q\ge L-1\), since these \(L-1\) differences are linearly independent.

For sharpness use the construction in contacts.tex, omitting just the minus sign in the \(j=0\) pair. For \(L\ge2\) the other pairs recover \(s,z_1,\ldots,z_{L-1}\), and the remaining first form recovers \(t\). The upper lift is unchanged. If the maximum is \(1+\epsilon\) at \(s=1,t=\tau\), the complete pairs for \(j\ge1\) give \(|z_1|\le C_L\epsilon^{1/2^{L-1}}\). The one remaining first coordinate gives
\[
 \sqrt{1+\tau^2}-1\le |z_1|+\epsilon .
\]
Thus the order is exactly \(2^L\). For \(L=1\) take \(Y=\mathbb C,\ u=1,\ v=i\).

## Sharp number for a complex subspace of directions

Let \(V\subset Y\) have complex dimension \(d\ge1\). Suppose at a fixed unit \(u\) every nonzero \(v\in V\) has excess comparable to \(\tau^{2^L}\) as \(\tau\downarrow0\), with \(L\ge1\) independent of \(v\). Constants and neighborhoods may depend on \(v\). Then every minimizing lift of \(u\) has at least
\[
                         2(L-1)+2d+1
\]
unit coordinates. This bound is attained for some norm on \(\mathbb C^{d+1}\).

### Lower bound

Use the same fixed lift \(a\) and active coordinates \(A\) as the paper, and write \(\mathcal D_v(I)\) to display the direction parameter. Through stage \(L\) the sets \(I_k\) are independent of the chosen nonzero \(v\in V\) and agree with the sets computed using \(v=0\). Indeed at each step \(\mathcal D_v(I_{k-1})\) and \(\mathcal D_{-v}(I_{k-1})\) are nonempty by the contact theorem and the common order. Adding one direction of each sign shows that a strict inequality for \(v\) also occurs for zero. Conversely adding a homogeneous witness to any feasible direction for \(v\) carries strict inequalities over from zero. Induction gives the assertion. At stage \(L\), \(\mathcal D_v(I_L)\) is empty for each nonzero \(v\in V\).

Put \(B=A\setminus I_{L-1}\), \(J=I_L\setminus I_{L-1}\), and
\[
 W=\{z\in E:Qz\in V,\ z_{I_{L-1}}=0\},\qquad
 W_0=\{z\in W:\Re z_J=0\}.
\]
The first space is complex linear and the second is real linear. The image \(QW_0=V\) by the feasible directions at stage \(L-1\). There is a nonzero vector \(p\ge0\) on \(B\) with
\[
                  \sum_{j\in B}p_j z_j=0\quad (z\in W).
\]
Indeed the real subspace \(\Re W_B\) is disjoint from the open strictly negative orthant. Any intersection would contradict a forced member of \(J\), both for zero and nonzero directions. Finite-dimensional separation gives \(p\), and testing \(iz\) gives the imaginary equation. In particular the map \(T:W_0\to\mathbb R^B,\ Tz=\Im z_B\), has rank at most \(|B|-1\).

If \(Tz=0\), then \(z_J=0\), \(z_B\) is real and \(iz\in\mathcal D_{iQz}(I_L)\). The latter implies \(Qz=0\). Thus \(\ker T\subset\ker(Q|_{W_0})\), so \(2d\le\operatorname{rank}T\le |B|-1\). Counting the first \(L-1\) groups as above proves the bound.

A useful equality condition is that if the bound is attained in \(|A|\), then \(I_L=A\). Indeed \(T(W_0)=p^\perp\) in the real coordinate space and \(\ker T=\ker(Q|_{W_0})\) by equality of ranks. A homogeneous witness with strict real parts throughout \(B\setminus J\) shows \(p_j=0\) there. If \(j\in B\setminus J\), take \(z\in W_0\) with \(Tz=e_j\). Then \(z_J=0\) and \(iz\) has all active real parts nonpositive, so \(iz\in\mathcal D_{iQz}(I_L)\), forcing \(Qz=0\). This contradicts \(Tz\ne0\).

### Matching construction

Set \(r=2d+1\), \(P=\{w\in\mathbb C^r:\sum w_j=0\}\). Choose a complex-linear map \(D:P\to\mathbb C^d\) restricting to a real-linear isomorphism on the purely imaginary part of \(P\). This exists by extending from a real basis of that part, which is also a complex basis of \(P\). Put \(z_L=0\). Take as ambient coordinates
\[
 \big(s-z_1+w_j\big)_{j=1}^r,\qquad
 \big(s-z_{k+1}\pm i z_k\big)_{1\le k<L},
\]
with \(w\in P\) and \(s,z_1,\ldots,z_{L-1}\) arbitrary complex scalars. Map this subspace onto \((s,Dw)\) and give the target the quotient norm. The coordinates recover the variables by the complete pairs and the zero mean of \(w\), including when \(L=1\). The unit point is \((1,0)\).

At \((1,t)\) choose \(w\) purely imaginary with \(Dw=t\), set \(z_1=\max_j|w_j|^2\) if \(L\ge2\), and square successively until \(z_{L-1}\). For small \(t\), the first group and the nonterminal pairs all have modulus at most one. The last pair gives excess \(O(\|t\|^{2^L})\). If \(L=1\) use the first group alone for the order-two upper bound. Conversely the first group has mean squared modulus
\[
           |1-z_1|^2+\|w\|_2^2/r\ge 1-2|z_1|+c\|t\|^2 .
\]
For maximum \(1+\epsilon\), the later pairs give \(|z_1|\le C\epsilon^{1/2^{L-1}}\), with \(z_1=0\) at \(L=1\). This proves the reverse bound, simultaneously in all directions. The constructed norm need not be an \(\ell_p\) norm.

## Necessary conditions for the unresolved powers of two

For a complex \(\ell_{2^L}^n\) target with \(n\ge2,\ L\ge2\) the bound just proved can be increased by one:
\[
                           N\ge 2L+2n-2.
\]
Indeed at each coordinate vector \(e_i\), take \(V_i=\ker e_i^*\), which has dimension \(n-1\). If equality held in the previous lower bound \(N=2L+2n-3\), every coordinate of any chosen lift at each axis would have modulus one and \(I_L=A\). Also \(|I_1|=2\) since \(L>1\). Extend the norm-one functional \(e_1^*Q\) from \(E\) to \(\ell_\infty^N\) by Hahn–Banach. In coordinates rotated at a lift of \(e_1\), its coefficients are nonnegative of sum one. The support lies in \(I_1\), because any homogeneous feasible direction has real parts nonpositive there and its weighted sum is zero. Undoing the rotations leaves a functional supported on at most two coordinates.

Now rotate at a lift of \(e_2\). The same functional, in the new coordinates, annihilates the all-ones lift. Its two nonzero coefficients must be opposite. At \(e_2\) every \(v\in V_2\) has a lift in \(\mathcal D_v(I_{L-1})\) with purely imaginary entries on all \(N\) coordinates since \(I_L=A\). Applying that two-coordinate functional confines \(e_1^*(v)\) to one fixed real line in \(\mathbb C\), impossible for \(e_1,ie_1\in V_2\). This proves the improved lower bound.

### A separate bound, including \(p=2\)

For any \(1<p<\infty\) and \(n\ge2\), an isometric subquotient representation of complex \(\ell_p^n\) requires \(N\ge2n+1\). Here is a proof by dimension and real analyticity.

For every unit \(x\) choose a minimizing lift \(a\). If \(A\) is its set of active coordinates and \(z\in E\) vanishes on \(A\), then \(a\pm\tau z\) are feasible for small \(\tau>0\), hence \(Qz=0\) by strict convexity. Consequently \(Q\) factors through the coordinate restriction \(P_A E\). Write \(r=\dim_{\mathbb C}P_A E\), and choose \(r\) independent coordinates \(I\subset A\), giving an isomorphism \(P_A E\to\mathbb C^r\). There is a fixed linear \(M:\mathbb C^r\to\mathbb C^n\) with \(Q=M P_I\) on \(E\), and \(x=M a_I\) with \(a_I\in\mathbb T^r\). The choices \(A,I\) are finite. If \(r<2n-1\), such images have zero surface measure on the target sphere since \(M\) is Lipschitz.

If \(r=2n-1\) and any extra active coordinate is a linear form \(l\) on \(\mathbb C^r\) with \(|l|\) nonconstant on the torus, the constraint \(|l(a_I)|=1\) cuts out a real-analytic zero set of surface measure zero on the torus. Its image still has zero \((2n-1)\)-dimensional measure. Otherwise all such forms have constant modulus one, hence are unimodular multiples of individual coordinates, by expansion of \(|l|^2\) as a trigonometric polynomial. The latter case includes any \(r=|A|\), even when \(r>2n-1\).

For these latter coordinate patterns use a supporting functional at the given point. For any \(z\in B_{\ell_\infty^r}\), choose \(b\in E\) with \(P_I b=z\), so all its active coordinates have modulus at most one. For the given lift \(a\), \((1-\tau)a+\tau b\) is feasible for small positive \(\tau\) by slack outside \(A\). For the unique norming functional \(\xi_x\), this implies \(\Re\xi_x(Mz)\le1\). Thus
\[
                          \|M^*\xi_x\|_1=\|\xi_x\|_q=1,
             \qquad q=p/(p-1),
\]
where equality uses \(z=a_I\).

Such an equality for a fixed matrix \(M\) can occur only on a surface-null subset of the unit dual sphere. Otherwise by homogeneity it holds on a positive-measure subset of the full dual space. Delete the coordinate hyperplanes and the kernels of all nonzero coordinate forms of \(M^*\). The remaining open set is connected, being the complement of finitely many complex hyperplanes, and both norms are real analytic there. The positive-measure zero set forces identity there and hence everywhere by continuity. This is impossible since \(\ell_q^n\) is differentiable away from zero while the sum of moduli of the nonzero forms fails to be differentiable at every nonzero vector in the kernel of one of them. A kink in one convex summand cannot be canceled by the other convex summands. Such a vector exists because \(n\ge2\). The norming map \(x\mapsto\xi_x\) is a smooth diffeomorphism off the coordinate hyperplanes, so the same surface-null conclusion holds in the primal sphere. These elementary measure arguments may equivalently be done in countably many coordinate charts.

Some active pattern must therefore have \(r\ge2n\) and \(|A|>r\), proving \(N\ge2n+1\). Together the bounds give \(N\ge\max(2n+1,2L+2n-2)\) for the remaining exponents. No step above proves or assumes that such a finite representation exists for any power of two.
