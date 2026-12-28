# Independent check of the star-center threshold

28 December 2026. I find the equivalence, flow, rotation proof and isometric lower construction valid. The original separate differential proof had the codimension error identified below. It is unnecessary. I derived the rotation and flow independently before reading complex-rotation.tex and starflow.tex. I wrote the lower construction, so a second reader should check it as well. I did not review priority in this pass.

## Equivalence

For distinct readings the two code planes have trivial intersection. Their spanning frame need only be injective. After subtracting a desired intermediate reading, congruence by this frame preserves common zero compressions. The two shifted readings are opposite positive multiples. A real invertible change of test coordinates gives exactly the two block types in star.tex. A common zero plane of dimension $d$ projects injectively, hence bijectively, onto the second summand by positivity of the first form on the first summand. In graph coordinates completing the square gives $(Z+M)^*(Z+M)=H^2$ with $H^2=bI+M^*M$. The other equations conjugated by $H^{-1}$ give $\mathcal L(X)=\mathcal L(C)$ with $F_i=G_iH^{-1}$ and $C=MH^{-1}$. Since $I-C^*C=bH^{-2}>0$, this is a strict contraction. The pullback of a common zero plane can be orthonormalized in the original space even if the two frames were not mutually orthogonal.

Conversely compactness of the isometric image allows a missing value of a contraction to be moved to a nearby missing value of a strict contraction by scaling. For each such $C$, $H=(I-C^*C)^{-1/2}$ satisfies $I+H C^*C H=H^2$. Thus the proposed blocks with $M=CH,G_i=F_iH$ have no common rank-$d$ zero compression, though the two coordinate summands give opposite readings. This supplies the missing midpoint already at size $K+d$. The stated three-test threshold is $2d$, and applying the dimension-four anticlique bound at rank $2d$ gives $4(2d-1)+1=8d-3$.

## Upper bounds and the parity endpoint

When $K\ge rd$, restricting the first summand to kill all but one $G_i$ leaves at least $d$ dimensions there. Every real Hermitian pencil in the remaining two tests is nonnegative on a $d$-space by inspection of the diagonal blocks. This is exactly the two-form criterion. The independent matrix flow also works. The horizontal stack has full column rank after generic perturbation, hence the equations for $Y$ are solvable. For $T'=R$, $A=Y^*(X+YT)$ the derivative is $R'=-RA-A^*R$. The correct orientation $G'=-GA$ gives $R=G^*R(0)G$. Monotonicity and the bound from injectivity of $Y$ ensure global convergence. A nonzero limiting positive residual would force strictly positive limiting trace derivative of $T$. Compactness passes the result to any limiting list at fixed contraction.

For the second threshold the extreme-point argument gives $(r+2)a\le2((r+1)d-K)$ with $a$ the dimension of the strict part. For odd $r$ the right side is at most $r+1$, and for even $r$ it is at most $r+2$. Thus a positive $a$ forces even $r$, $a=1$ and exactly $K=(r+1)d-r/2-1$.

At that endpoint the last-column system in complex-rotation.tex is square over the reals. Its homogeneous kernel at the starting frame consists exactly of allowable variations on the strict part preserving the output. A nonzero kernel element permits sufficiently small variations of either sign, contradicting extremality. Rotation in $L$ preserves the entire fixed upper compression because $F_i(e^\perp)\subset L^\perp$. The new last-column equations include the term $-U_t^*F_i e$ with the stated sign. The choice of $y$ uses at most $r$ equations in at least $2d+r-2$ real dimensions, leaving positive dimension. Since $\dim_{\mathbb C} L\ge d$, the projected frame of rank at most $d-1$ can be rotated off $y$. The singular set of parameters is closed and nonempty, and excludes the initial time. If the unique solutions before its first time never reach norm one, they remain in the unit ball. Any subsequential limit solves the limiting affine equations. Adding a real multiple of a homogeneous kernel vector takes this solution to norm one by continuity and unboundedness of the norm along the line. The constraint $U_t^*z=0$ is preserved, giving a genuine isometry. No regularity at the singular time is required.

## Failure of the earlier differential count

Write $V=(\mathbb C^d)^{r+1}$ as a real space, $A=(i\mathbb R v)^{r+1}$, and $T(z_1,\ldots,z_r,z_0)=\sum J_i z_i-Hz_0$. The exact identity is
$$
 \operatorname{codim}_{\ker T}(A\cap\ker T)
 =\operatorname{codim}_V A-\operatorname{rank}_{\mathbb R}T
                  +\operatorname{rank}_{\mathbb R}(T|_A).
$$
The saving is the rank of $T$ minus the rank of the restriction. A lower bound on the restricted rank and an upper bound on the total rank cannot establish the needed lower bound on this difference. Hermiticity places $T(A)$ in the hyperplane $\Re(v^*z)=0$, which can save just one dimension.

For an explicit linear-algebra check take $d=r=2$, $K=4$, $v=e_1$, $J_1=\sigma_x$, $J_2=\sigma_y$, $H=\sigma_z$ with the usual Pauli matrices. Then $T$ has real rank four and $T(A)$ has real dimension three. Take $X=[I,0]^\top$ in block notation, $C=0$ and
$$
 F_1=\binom{i\sigma_y}{i\sigma_z},\qquad F_2=\binom{0}{I}.
$$
The horizontal stack is invertible, $\sum F_i J_i=XH$ and $\mathcal L(X)=\mathcal L(C)=0$. The conditions $X^*y,F_2^*y\in i\mathbb R v$ force $y=(i\alpha v,i\beta v)$ with real $\alpha,\beta$. Then $F_1^*y=i\alpha e_2+\beta e_1$ can lie in $i\mathbb R v$ only for $y=0$. Normalizing all multipliers together does not change this observation. This tests the cited linear inference, without claiming this example satisfies the separate minimizing hypotheses. The rotation argument avoids the error.

## Isometric lower examples at all sizes

The multiplier identity follows by ordinary block multiplication. Since $H$ has full column rank, the support functional fixes the first $d-1$ columns exactly, by equality in the real inner product on each unit eigenvector of $|H|$. For a contraction $[U,w]$, positivity of $I-X^*X$ with a zero top block forces $U^*w=0$. Preserving the output then gives $E_i^*w=0$ and $\Re(f_i^*w)=0$ separately. The choice of $a_i$ reduces the remaining equations to real linear independence in $\mathbb C^{d-1}$.

For $r(d-1)<K<N$, $p=K-r(d-1)$ lies between $1$ and $r-1$. With $q=r-1-p$, $p-q\le 2d-3$ for even $r$ and $p-q\le2d-2$ for odd $r$. When $p>q$ the equal norms $1/\sqrt{p-q}$ make $f_r$ unit by orthogonality of all the ranges of $E_i$. When $p\le q$ the $r-1$ slots accommodate all $2p$ real tests on the last summand. For $K\le r(d-1)$, the first and last $d-1$ coordinate frames have a combined range covering either all $K$ coordinates or $2(d-1)$ distinct coordinates. The other $r-2$ frames cover the remainder. The first coordinate is outside the final frame since $K\ge d$. The sign choice for $f_1$ makes $E_r^*H$ invertible by the determinant formula for a rank-one perturbation. In every case each test matrix is isometric, and $X_0$ is the midpoint of the two isometries obtained by adjoining opposite unit last columns perpendicular to $U$. Its image has no isometric preimage.
