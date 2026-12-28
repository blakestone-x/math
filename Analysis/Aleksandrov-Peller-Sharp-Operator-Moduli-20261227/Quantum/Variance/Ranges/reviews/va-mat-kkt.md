# Two tests and support functions

Here is the precise stationary calculation conditional on not finding an isometry. The argument needs a constraint qualification at support maximizers. The final paragraph discusses it.

Use $C=\sqrt t Q$ a strict endpoint and $P$ a zero frame with $K=2d-1$ and $[P,C]$ injective. The ambient metric in these coordinates is $G>0$ with bottom corner strictly below $I_d$. Write $E=\binom I0$, $R(Y)=\binom YI$, $G_Y=E^*G R(Y)$. Assume $F_i=P^* A_i C$, $B_i=C^* A_i C$, with $[F_1,F_2]$ full row rank and kernel spanned by the stacked blocks $u_i$ which are linearly independent over $\mathbb C$. The feasible set is
$$
 J^*J-R(Y)^* G R(Y)=D\succeq0,\qquad
 F_i^*Y+Y^*F_i=J^* B_i J-B_i .
$$
All $J$ have singular values bounded away from zero. At $D=0$ we have the isometry $(C+PY)J^{-1}$ with the prescribed readings. The point $(I,0)$ is strictly feasible. The real-linear map $Y\mapsto (F_i^*Y+Y^*F_i)_i$ is onto since an adjoint relation $\sum F_i C_i=0$ gives $C_i=u_i z^*$ and Hermiticity forces $z=0$. If a definite combination of the $B_i$ exists, $J$ is bounded from the two estimates $\|J\|^2=O(1+\|Y\|)$ and $\|Y\|=O(\|J\|)$. Without a definite combination the support function need not be finite.

Consider the maximum of $2\Re\operatorname{Tr} Z^*J$ on this compact set. With equality multipliers $C_i$ and nonnegative multiplier $W$ for $D$ the equations are
$$
 \sum F_i C_i=G_Y W,\qquad
 Z=\sum B_i J C_i-J W,\qquad
 W\succeq0,\quad WD=0.
$$
For every $x\in\ker W$ we have
$$
 C_i x=\gamma u_i,\qquad
 Zx=\gamma h,\qquad h=B_1 J u_1+B_2 J u_2 .
$$
Assume $D\ne0$. If $Z$ is invertible, $\dim\ker W=1$ and we can normalize $C_i x=u_i$, $x=Z^{-1}h$, so $u_i^*Z^{-1}h$ are both real. If $\operatorname{rank}Z=d-1$ with null vector $r$ such that the two complex numbers $u_i^*r$ are real-linearly independent, it follows that $h\in\operatorname{ran}Z$ unless both $C_i$ annihilate $r$ and $\ker W=\mathbb C r$. This latter alternative is excluded by taking invertible $Z'$ tending to $Z$ and using the realness of $u_i^*{Z'}^{-1}h'$ for their maximizing $J'$. Indeed $u_i^*\operatorname{adj}(Z)h$ are then both real up to a common phase (take a limiting argument of the determinants), forcing $\operatorname{adj}(Z)h=0$. This gives the identity at every exposed maximizing $J$ and by directional perturbation at every maximizing $J$, since the vector equation in $h$ is linear.

The support function is locally Lipschitz and constant along each integral curve
$$
 \dot Z=\mathrm i\sum_i B_i Z^{-*}U\alpha\,u_i^*,
 \qquad U=[u_1,u_2],\quad\alpha\in\mathbb R^2
$$
in $\mathrm{GL}_d$. Indeed the derivative pairs to zero with every maximizer. For fixed $Z$ the curve lies in
$$
 Z'=Z+\sum B_i w u_i^*,\quad Z^*w=-U a,\quad
 2\Re a_i=w^*B_i w .
$$
The regular part is a two-real-dimensional surface. For $w$ satisfying these relations, one can write explicit companion points
$$
 J'=J+w x^*,\quad Y'=Y+y x^*,\qquad
 F_i^* y=J^* B_i w+a_i x .
$$
The equation for $y$ is solvable because $\sum u_i^* (J^*B_i w+a_i x)=x^*(Z^*w+Ua)=0$. The compression identities follow by direct expansion. Moreover
$$
 W G_Y^*y=\sum C_i F_i^*y=(Z^*+WJ^*)w+Ua=WJ^*w .
$$
The updated Gram defect thus has support on $\mathbb C x$. On any connected part of the surface containing $w=0$ it must stay positive on $x$ unless an isometry is attained. In the same way $J'$ must stay nonsingular. These observations use only stationarity at the original pair.

When the metric derivative of the support function exists, its representative is $-R(Y) W R(Y)^*$ by envelope differentiation. This determines $W,YW$ and hence the $C_i$ by the injectivity proved above. Since the support is constant along the same curves for all nearby $G$, the multipliers are the same along a curve. This does not imply invertibility of the real Hessian or of the operator $X\mapsto\sum B_i X C_i-XW$. The explicit formula above avoids that issue.

A constraint qualification can plausibly be imposed by varying the ambient metric $G$. In fact fix $F_i,B_i$ and vary $G$ in its open set. The equality set in $(J,Y)$ is a smooth manifold by the surjectivity proved above. On that manifold times the metric space the map to $D$ is a submersion because $R(Y)$ is injective and $G$ varies freely. Parametric transversality to all rank strata of Hermitian matrices therefore gives the finite family of transversalities for a dense full measure subset of metrics. At each feasible point transversality means that the equality-tangent derivative of $D$ compresses onto all Hermitians on $\ker D$. In particular the semidefinite KKT qualification holds. Once this genericity has been fixed, the multipliers are unique by the same argument.
