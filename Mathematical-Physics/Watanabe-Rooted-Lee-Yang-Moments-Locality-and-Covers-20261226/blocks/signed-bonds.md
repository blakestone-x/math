# Signed bond version and sparse-direction equality

The insertion theorem has a natural formulation in the normalized
edge variables $p_e=e^{-2J_e}\in(0,1)$. Write
$$
 \mathcal Z_q(t)=
 \sum_\sigma e^{it\langle y,\sigma\rangle}
 \prod_{e=ij} q_e^{[\sigma_i\ne\sigma_j]}.
$$
Let $q$ be real with $|q_e|\le p_e$ at every edge. In particular
$q_e=0$ is allowed, with exponent-zero factor one. Keep the
connected graph and nonnegative nonzero direction of
[general.md](general.md).

**Theorem.** The first positive zero for $q$ is no later than the
one for $p$. Let $L$ be the marked-path subgraph of [strict.md](strict.md).
Equality holds exactly when both conditions hold.

- Every edge of $L$ has $|q_e|=p_e$.
- The negative edges of $q$ within $L$ have even degrees everywhere
  in $L$.

**Proof.** Apply the [multiplier theorem](multipliers.md) with
$M$ the product over all bonds of
$$
 \frac{1+\lambda_e}{2}+\frac{1-\lambda_e}{2}\sigma_i\sigma_j,
 \qquad \lambda_e=q_e/p_e.
$$
Each two-site factor is a Lee–Yang weight. Indeed its activity
polynomial is $1+\lambda_e(u+v)+uv$, nonvanishing for $|u|,|v|<1$
by $|1+\lambda_e u|^2-|\lambda_e+u|^2=(1-\lambda_e^2)(1-|u|^2)$.
Uninvolved vertices simply contribute factors $1+z$.

All Fourier coefficients of the factors are nonnegative. Outside
$L$ the endpoint pair projects to zero modulo two. On any edge
inside $L$ with $|\lambda_e|<1$, one can choose either the constant
or the pair term with positive coefficient. Keeping every other
choice fixed gives two projected sets differing on those two
distinct vertices, so equality fails. Otherwise all choices on
$L$ are forced, giving the set of odd-degree vertices of the
negative bonds there. The criterion follows. $\square$
