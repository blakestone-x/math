# Structure of every optimal fixed-order switch profile

**Proposed theorem.** Use the scalar class of the switch order proof. For each integer $n\ge2$, let $R_n$ be the supremum of
$$
 R(W)=\frac{M}{2\sqrt3\,\sigma},\qquad
 M=\int_{\mathbb R} W(x)\,dx,
$$
where $W$ is a real rational function of numerator and denominator degrees at most $2n$, $0\le W\le1$, $0<M<\infty$, and $W/M$ has finite variance $\sigma^2$. Then $R_n$ is attained, $0<R_n<R_{n+1}<1$, and every maximizing profile, with its mean translated to zero, has the form
$$
 W(x)=\frac{Q(x)^2}{P(x)^2+Q(x)^2}.
$$
The polynomials $P,Q$ are real and coprime. Write $a=\sqrt3\,\sigma$. Then

* $\deg P=n$, and $P$ has $n$ simple real roots, all in $(-a,a)$.
* $\deg Q\le n-2$, and all roots of $Q$ are simple, real, and outside $[-a,a]$. In fact $\deg Q$ is either $n-2$ or $n-3$.

Consequently **the exact fixed-order switch optimum requires only the commuting two-permutation construction**. More general complex numerator phases cannot raise it. This is a statement about optimal profiles and the limiting power coefficient. It is independent of whether the optimizer is even or unique.

## Compactness

Translation and positive horizontal rescaling preserve $R$. Normalize the mean to zero and $M=2$. Then $R=1/(\sqrt3\,\sigma)$. Comparing with $\mathbf 1_{[-1,1]}$ by integrating $(x^2-1)(W-\mathbf 1_{[-1,1]})\ge0$ proves $R\le1$, with equality requiring the indicator almost everywhere. A rational function cannot give that equality. The example $1/(1+x^4)$ shows that the supremum is positive at every order considered.

In a maximizing sequence, second moments are bounded. Write $W=N/D$ with $D>0$ on the line and normalize its coefficient vector to Euclidean norm one. Values at $2n+1$ distinct fixed points bound the coefficients of $N$ by interpolation since $0\le N\le D$. Take a coefficientwise convergent subsequence. The limiting denominator is nonzero as a polynomial, hence convergence is pointwise except at finitely many points. After removal of common factors the limiting rational function is bounded between zero and one, with no real pole. A uniform second-moment bound makes the mass and first absolute moment tails uniformly small. Thus the limiting mass is two and the mean zero. By Fatou the second moment can only decrease, which establishes attainment. In particular $R_n<1$.

## A strictly improving direction

Continue with a centered candidate of arbitrary mass $M$, with second moment $B=\int x^2W=M\sigma^2$ and $A(x)=a^2-x^2=3B/M-x^2$. If a competing profile $W'$ satisfies
$$
 \int A(x)(W'(x)-W(x))\,dx>0,
 \tag{1}
$$
then $R(W')>R(W)$. Indeed, writing $M',B'$ for its mass and uncentered second moment gives
$$
 B'/B < 3M'/M-2 \le (M'/M)^3.
$$
Centering $W'$ can only decrease its second moment. This proves the claim by squaring $R$.

Write the reduced profile as $W=N/(N+C)$ for coprime nonnegative real polynomials $N,C$. The finite second moment forces $\deg N\le\deg C-4$ since both degrees are even. Replace $(N,C)$ by $((1+\eta a^2)N,(1+\eta x^2)C)$ for any $\eta>0$. The difference in the profiles has the strict sign of $A$ almost everywhere and the degrees are at most $2n+2$. Applying this to an optimizer gives $R_{n+1}>R_n$. Thus at any optimizer of order $n$ the degree of $C$ must equal $2n$, since a candidate of smaller degree would admit this same improvement within order $n$.

If $C$ contains a positive quadratic factor $q(x)$, replace that factor by $q-\eta A$ for sufficiently small $\eta>0$. The new quadratic is still strictly positive, and the profile increases where $A>0$ and decreases where $A<0$, almost everywhere. Similarly, for a positive quadratic factor of $N$ use $q+\eta A$. Both changes preserve the degree constraints, giving the contradiction (1). Every pair of nonreal conjugate roots supplies such a positive quadratic factor. Therefore both polynomials have only real roots. Nonnegativity gives $N=Q^2$ and $C=P^2$ for real polynomials $P,Q$.

## Locations and multiplicities

Write $d\mu=W(1-W)\,dx$. For the rest of the proof assume the candidate maximizes $R$. Then
$$
 \int A\,d\mu=0,\qquad
 \int\frac{A}{x-r}\,d\mu=0
 \tag{2}
$$
for any root $r$ of $P$ or $Q$. The first identity follows by varying the positive prefactor of $N$ about one. The second follows by moving one linear factor $x-r$ of $P$ or $Q$ in either direction before squaring. In each case the first variation of the linear objective in (1) must vanish. The variation density is a nonzero constant times $d\mu$ or $d\mu/(x-r)$ respectively. Differentiation under the integral is valid since on compacts the denominator stays bounded away from zero for small perturbations. Off a fixed compact the coefficients and the positive leading denominator coefficient give a common $O(|x|^{-4})$ bound on the differentiated profile. Multiplication by $A$ preserves integrability. All displayed quotients against $d\mu$ have removable singularities at $r$ because $W(1-W)$ vanishes at least quadratically there.

Put $J_r=\int A\,d\mu/(x-r)^2$. By (2),
$$
 0<\int\frac{A^2}{(x-r)^2}\,d\mu
  =(a^2-r^2)J_r-\int \frac{x+r}{x-r}A\,d\mu
  =(a^2-r^2)J_r .
 \tag{3}
$$
A real factor $(x-r)^2$ of $C$ can be perturbed to $(x-r)^2+\eta$ with $\eta\ge0$, keeping the profile admissible. The right derivative in (1) is $-J_r$, hence $J_r\ge0$. For a root of $N$ the same variation gives $J_r\le0$. Equation (3) makes these signs strict and locates the roots on the claimed sides of $\pm a$.

If $P$ or $Q$ had a multiple root $r$, replace a quadratic factor $(x-r)^2$ of that polynomial by $(x-r)^2+\eta$ **before squaring**, now with either sign of small $\eta$. Neither sign violates nonnegativity. The first derivative in (1) is $\pm2J_r$ and must vanish, contradicting (3). The roots of $P,Q$ are therefore simple.

Finally if $\deg Q\le n-4$, replace $Q$ by $(1+\eta A)Q$ before squaring. This respects the degree bound. The derivative in (1) is $2\int A^2\,d\mu>0$. Indeed $W=O(|x|^{-8})$ initially and the differentiated numerator has degree at most $2n-4$ throughout a small parameter interval, providing the same integrable differentiated bound as above. This contradiction proves the remaining degree assertion.

## Consequence for the switch

Use real symmetric commuting permutation matrices $U_1=(HA)(CB)$ and $U_2=(HC)(AB)$. Choose a degree-$n$ spectral factor $D$ of $P^2+Q^2$ with roots below the real axis and positive leading coefficient. Then
$$
 S(x)=\frac{P(x)U_1+iQ(x)U_2}{D(x)}
$$
is symmetric and unitary on the real line, analytic and contractive above it, with through powers $W$ on $HC,AB$. Its determinant is $(D^\#/D)^2$, where $D^\#(z)=\overline{D(\bar z)}$, so it has exactly $2n$ determinant poles counting multiplicity. The positive affine scaling in the exact switch transfer needs only the mean and variance of the maximizing profile. Thus the optimal scaled coefficient $2K_*R_n$ at determinant budget $2n$ or $2n+1$ is obtained in the limiting sense with this restricted architecture. The step from $2n$ to $2n+1$ changes no coefficient, while the step to $2n+2$ strictly increases it.
