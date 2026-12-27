# A fixed smooth complex plane generating all Euclidean balls

I obtained an affirmative answer before inspecting any proposed proof. There is one complex normed plane Y, smooth off zero and arbitrarily close to Euclidean length in the C² topology, with everywhere positive curvature. For every n the Euclidean space ℓ₂ⁿ is an isometric subquotient of a maximum of at most C(Y)ⁿ copies of Y. This is an upper bound on the size only.

## One cap

For z in ℂ² let |z| denote Euclidean length. Near the first coordinate axis put
\[
      P(z)=\frac{|z_1|+\sqrt{|z_1|^2+2|z_2|^2}}2 .
\]
On the Euclidean unit sphere, with u=|z₂|², this is
\[
      \frac{\sqrt{1-u}+\sqrt{1+u}}2=1-u^2/8+O(u^4).
\]
Take a fixed smooth cutoff χ on the nonnegative real axis, one through 1 and zero from 2 onwards. Define
\[
   N(z)=|z|+\chi\!\left(\frac{|z_2|^2}{\varepsilon |z|^2}\right)
                           (P(z)-|z|)
\]
with the perturbation zero away from its support and at zero. On a fixed annulus around the sphere the new variable u=|z₂|²/|z|² has gradient O(√u) and bounded Hessian. The perturbation is |z| times a function of u whose derivatives of orders 0,1,2 are respectively O(ε²), O(ε), O(1), supported where u≤2ε. Its C² norm on the annulus is O(ε). Choose ε sufficiently small. The Hessian of N annihilates the radius by homogeneity and is positive definite on its Euclidean orthogonal complement. This gives convexity by restriction to lines, using homogeneity on lines through zero. The unit sphere is smooth with positive definite second fundamental form by the radial derivative and this Hessian bound.

Choose a fixed 0<d≤1/10 small enough that for every complex |s|≤d
\[
      H(s)=(1-|s|^2/2,s),\qquad
      \eta(s)=\frac{(1,\bar s)}{1+|s|^2/2}
\]
are a unit vector of Y=(ℂ²,N) and its norming functional. Indeed $|H_1(s)|+|H_2(s)|^2/2=1$ is the local level $P=1$, and the supporting derivative gives η by normalization. The key identity is
\[
     \eta(t)H(s)
      =\frac{1-|s|^2/2+\bar t s}{1+|t|^2/2}.
\]
The denominator can be paid for by weights depending only on the target measurement.

## A local family of rows reading every input

Write $b_x(y)=\sum\bar x_j y_j$. Let $R_1=4$ and $R_j=4\sqrt n$ for j>1. Put $a=d/128$. Restrict the measurement directions x to
\[
  |x|=1,\quad x_1\ge0\text{ real},\qquad
         |x_j|\le a/\sqrt n\quad(j>1).
\]
Then $t_j=R_j(x_j-\delta_{1j})$ have modulus at most d/32. For the first coordinate this follows from $4(1-x_1)\le4a^2$. Define
\[
  \lambda_j=\frac{1+|t_j|^2/2}{R_j^2},\qquad
  \lambda_0=1-\sum_{j=1}^n\lambda_j=x_1-\sum_{j=1}^n R_j^{-2}
               \ge3/4.
\]
Write w=3/4. For any unit input y rotate by a phase so that $y_1\ge0$ is real. At the end, undo this rotation on each output. Define
\[
 s_j=R_j(y_j-\delta_{1j}),\quad F=\{j:|s_j|>d\},\qquad
 B=\sum_{j\in F}|s_j|^2/R_j^2\le |y-e_1|^2\le2 .
\]
For the n cap slots give output $H(s_j)$ outside F and $H(0)$ in F. Use the rows $\lambda_j\eta(t_j)$. Give one more slot the constant output $H(0)$ with row $(\lambda_0-w)\eta(0)$. Use $4^n$ additional slots indexed by strings with letters $u_j\in\{d/8,-d/8,id/8,-id/8\}$. Their outputs are
\[
  Z_u(y)H(0),\qquad
  Z_u(y)=1-\frac{B}{2w}+\frac1w\sum_{j\in F} u_j s_j/R_j^2 .
\]
These are in the closed ball, since $|u_j s_j|\le |s_j|^2/8$ on F and
\[
     |Z_u|\le |1-v|+v/4\le1,\qquad v=B/(2w)\in[0,4/3].
\]
The convex hull of the four letters contains every complex number of modulus at most d/32. Choose a product probability $\pi_x$ on the strings with $\mathbb E_{\pi_x} u_j=\bar t_j$. The row on string u is $w\pi_x(u)\eta(0)$. This row choice depends only on x. The full row has sum of dual norms one. The last slots contribute
\[
       w-B/2+\sum_{j\in F}\bar t_j s_j/R_j^2 .
\]
Exactly the terms deleted from the cap formula are restored. The resulting scalar is
\[
   1-\tfrac12|x-e_1|^2-\tfrac12|y-e_1|^2+
          \sum_j\overline{(x_j-\delta_{1j})}(y_j-\delta_{1j})
   = b_x(y)
\]
because the two first coordinates are real. When y₁ vanishes no rotation is needed. Any original phase on x is handled by rotating the row by its inverse.

## Exponential covering and the quotient

For n≥2 a uniform random unitary sends any fixed unit x to a uniform unit vector. Its squared moduli on coordinates 2 through n are uniform on the simplex of sum at most one with density $(n-1)!$, by normalizing independent exponential variables. Thus the narrower patch with bound $a/(2\sqrt n)$ has probability
\[
             p_n=(n-1)!\,(a^2/(4n))^{n-1}\ge c(a)^n.
\]
Use a Euclidean $a/(2\sqrt n)$-net of the sphere of size at most $(1+4\sqrt n/a)^{2n}$. The union bound shows that $O(p_n^{-1}n\log(2n/a))$ independent unitaries suffice with positive probability to send every net point into the narrower patch up to phase under at least one unitary. Then every point belongs up to phase to a full patch under one of these unitaries by the coordinatewise triangle inequality. Concatenate these finitely many output lists applied to the correspondingly rotated inputs. The number of slots is bounded by C(Y)ⁿ. For n=1 just use a complex line in Y.

Call the resulting map into the unit ball of the finite maximum product $A(y)$. Every scalar $b_x(y)$ with x unit is recovered by a fixed linear functional of norm at most one. Thus on the span of the outputs the prescription $Q A(y)=y$ is well defined and contractive by testing finite linear combinations against all these functionals. Every unit vector has a lift of norm at most one, proving the metric quotient assertion.
