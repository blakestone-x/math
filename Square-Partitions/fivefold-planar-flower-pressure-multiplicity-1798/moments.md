# Angular moments and the Rolle reduction

Use $F$ from [the closure calculation](coordinates.md). For bounded real $u=(u_0,\ldots,u_5)$ write $\delta=\epsilon u$, and introduce an analytic function with independent variables $w,\epsilon$:
$$
 B(w,\epsilon,X,Y)=
 \sqrt3\left[\arccos\frac{1-w(X+Y-2\epsilon XY)}
 {2\sqrt{(1-wX(1-\epsilon X))(1-wY(1-\epsilon Y))}}
 -\frac{\pi}{3}\right].
$$
Then $F(D,\epsilon u)=\sum_j B(D\epsilon,\epsilon,u_j,u_{j+1})$. The power series in $w$ starts at degree one. Define
$$
 C_k(X,Y)=[w^k]B(w,0,X,Y),\qquad
 M_k(u)=\sum_j C_k(u_j,u_{j+1}).
$$
Each $C_k$ is homogeneous of degree $k$ in $X,Y$. With $N_k(u)=\sum_j[w^k]\partial_\epsilon B(w,0,u_j,u_{j+1})$, we have
$$
 \frac{F(D,\epsilon u)}{D}
 =\sum_{k\ge1}\epsilon^k D^{k-1}
 \big(M_k(u)+\epsilon N_k(u)+O(\epsilon^2)\big). \tag{4}
$$
Here the coefficient in parentheses is analytic in $\epsilon$ near zero. The series before truncation converges uniformly together with any fixed number of $D$ derivatives on bounded $D,u$ ranges for sufficiently small $\epsilon$, by the local analytic series in $w,\epsilon$ (all square roots and the arccosine are away from their singularities). The quotient at $D=0$ is interpreted by continuation.

For explicit arithmetic the first six $C_k$ are
$$
\begin{aligned}
 C_1&=(X+Y)/2,\\
 C_2&=(X^2+8XY+Y^2)/12,\\
 C_3&=(X+Y)(X^2+5XY+Y^2)/18,\\
 C_4&=(7X^4+64X^3Y+24X^2Y^2+64XY^3+7Y^4)/216,\\
 C_5&=(X+Y)(19X^4+181X^3Y-81X^2Y^2+181XY^3+19Y^4)/810,\\
 C_6&=(X^2-XY+Y^2)(17X^4+233X^3Y+306X^2Y^2+233XY^3+17Y^4)/972 .
\end{aligned}
$$
They follow by expanding at $w=0$ or differentiating in $w$ and integrating the series with zero constant term. For the first correction use
$$
 \partial_\epsilon B(w,0,X,Y)
 =-(X^2\partial_X+Y^2\partial_Y)B(w,0,X,Y)
 +\frac{w(X-Y)^2}{\sqrt{1-2w(X+Y)/3-w^2(X-Y)^2/3}}. \tag{5}
$$
Indeed replacing $X,Y$ by $X-\epsilon X^2,Y-\epsilon Y^2$ accounts for the denominators. Relative to that substitution the actual numerator has change $-\epsilon w(X-Y)^2$. Differentiating the arccosine gives the second term, with the positive sign displayed.

## Why six moments suffice for the upper bound

Suppose arbitrarily small nonzero $\delta$ admit at least six closure roots in $0<D<3$, counting multiplicity. Put $\epsilon=\|\delta\|_\infty$, $u=\delta/\epsilon$ and pass to a subsequence with limit $u_*$ of norm one. For each $k=1,\dots,6$, repeated Rolle gives a zero of the $(k-1)$-st $D$ derivative of $F/D$ inside that interval. This includes coincident roots with multiplicities, since each differentiation retains one less copy at a multiple root. It also covers an identically vanishing closure function. Uniformly on the interval, the derivative divided by $\epsilon^k$ is
$$
 (k-1)!\,M_k(u)+O(\epsilon).
$$
Thus all six moments would vanish at $u_*$. [The algebraic lemma](upper.md) rules this out. As $\delta=0$ means exactly that all seven pressures agree, this proves part 1 of the [theorem](theorem.md) in the coordinate neighborhoods.

For the lower construction the useful feature of (4) is that the coefficient of $\epsilon^k$ is a polynomial of degree at most $k-1$ in $D$, with leading coefficient $M_k$. This allows five closure equations to be separated even at the highly degenerate equal-pressure limit.
