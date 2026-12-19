# Spectral identity for the optimizer

Real translation and scaling preserve the objective. For monic $P$, mean zero, $\sqrt3\sigma=1$, set $B=x^2-1$ and $|\Delta|^2=P^2+Q^2$ on the real line, $\Delta$ monic with lower zeros. Then
$$
 BPQ=c\,\operatorname{Re}(\Delta^2)+e\,\operatorname{Im}(\Delta^2).
$$
The sign convention for $B$ merely changes the two constants. In fact varying $P,Q$ by arbitrary real polynomials $p,q$ of degrees at most $n,n-2$ gives
$$
 \int_{\mathbb R}\frac{BPQ(Pq-Qp)}{(P^2+Q^2)^2}\,dx=0.
$$
The polynomial map $(p,q)\mapsto Pq-Qp$ has a one-dimensional kernel by coprimality and $\deg P=n$. It is onto all tests of degree at most $2n-2$. Within polynomials of degree at most $2n$ the annihilator of those tests has dimension two by the positive definite Gram matrix of the test space. Both $\Delta^2$ and $(\Delta^\#)^2$ annihilate the tests by cancellation and contour closure in a pole-free half-plane. Every integrand is $O(x^{-2})$ or smaller. Their real and imaginary combinations are independent since the two spectral factors have disjoint roots. This proves the identity.

In particular $BPQ/(P^2+Q^2)$ oscillates with constant height $\sqrt{c^2+e^2}$, alternating between consecutive real zeros. Its phase representation is $c\cos(2\theta)+e\sin(2\theta)$ where $\theta=\arg\Delta$ is strictly decreasing by $n\pi$ over the line. If $\deg Q=n-3$ one has $c=0$. This gives both a degree check and an oscillation test for candidate optima.

## Consequences for computation

There are two polynomial square tests. Let $h=\sqrt{c^2+e^2}>0$ and write $c=h\cos\alpha$, $e=h\sin\alpha$. If $D=P^2+Q^2$, then
$$
 hD\pm BPQ=2h\left\{
 \begin{array}{ll}
 [\operatorname{Re}(e^{-i\alpha/2}\Delta)]^2 & (+),\\
 {}[\operatorname{Im}(e^{-i\alpha/2}\Delta)]^2 & (-).
 \end{array}\right.
$$
These identities are necessary for optimality. The two real polynomials being squared have interlacing zeros by strict decrease of the phase. Their degrees can differ by one. For the cubic equality example use the original variable $y$, so $x=y/\sqrt3$. Before making $P$ monic in $x$, take $P=y^3-y$, $Q=2$, $\Delta=(y+i)(y^2+iy-2)$. Then $(y^2/3-1)PQ=\operatorname{Im}(\Delta^2)/6$.

In fact **$R_n/\pi$ is a real algebraic number at every fixed order**. Here is a finite prescription independent of the spectral identity. Keep the normalization above. For $j=0,1,2$ write
$$
 x^j Q^2=H_j\Delta^\#+H_j^\#\Delta,\qquad \deg H_j<n,
$$
where the sharp symbol conjugates coefficients. Partial fractions with coprime monic factors give existence and uniqueness, including for repeated roots, since $\deg(x^j Q^2)\le 2n-2$. Let $u_j$ be the coefficient of $x^{n-1}$ in $H_j$. Then $\operatorname{Re} u_j=0$ by comparing the leading coefficients. Closing the contour in the upper half-plane gives
$$
 \int_{\mathbb R} x^j W(x)\,dx=2\pi i\overline{u_j}=2\pi\operatorname{Im}u_j .
$$
Indeed the integrand is $O(x^{-2})$, and the sum of finite residues of $H_j^\#/\Delta^\#$ is its coefficient of $1/x$ at infinity.

Thus impose $\operatorname{Im}u_0>0$, $u_1=0$, $3u_2=u_0$ and maximize $\operatorname{Im}u_0=R(W)/\pi$. All constraints are real polynomial equations or inequalities over the rationals, representing the lower roots by their real and strictly negative imaginary parts. The [structure result](structure.md) ensures that a maximum in this class exists and equals $R_n/\pi$. By real quantifier elimination (the Tarski–Seidenberg theorem), the projection to this scalar is semialgebraic over the rationals. A finite maximum is algebraic. An optimal normalized profile can also be chosen with algebraic coefficients by the same transfer to real algebraic numbers. This establishes decidability at fixed degree. It gives no useful complexity guarantee. A direct elimination attempt at degree three proved less effective than computing the moments and bounding their quotient.
