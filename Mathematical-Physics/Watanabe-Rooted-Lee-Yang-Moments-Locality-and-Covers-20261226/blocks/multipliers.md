# Comparison under arbitrary Lee–Yang multipliers

The edge proof in [general.md](general.md) applies much more widely.
No planarity, sign restriction on the multiplier, or pairwise form
of the multiplier is needed.

Use the following definition. A **Lee–Yang weight** on a finite
vertex set $V$ is a real spin function $M$ invariant under global
spin reversal for which
$$
 \Xi_M(z)=\sum_\sigma M(\sigma)\prod_{v:\sigma_v=+1}z_v
$$
is nonzero for $|z_v|<1$ at every vertex. A sign change of the
whole weight is immaterial. Normalize $M(-\mathbf1)>0$.

Let $G$ be a finite connected graph with finite positive ferromagnetic
couplings, and put $w_G(\sigma)=\exp(\sum_{ij}J_{ij}\sigma_i\sigma_j)$.
For $y\ge0$, $y\ne0$, compare the first positive zeros of
$$
 F(t)=\sum_\sigma w_G(\sigma)e^{it\langle y,\sigma\rangle},
 \qquad H(t)=\sum_\sigma w_G(\sigma)M(\sigma)e^{it\langle y,\sigma\rangle}.
$$

**Theorem.** $H(0)>0$, and the first positive zero of $H$ is
no later than that of $F$. If $y>0$ it is strictly earlier unless
$M$ is constant.

More generally define the marked-path subgraph $L$ and the parity
projection $S\mapsto S_L$ as in [strict.md](strict.md).
For $y\ge0$ nonzero, equality holds exactly when every nonzero
Fourier coefficient of $M$ is indexed by a set $S$ with
$S_L=\varnothing$.

Even spin products are Lee–Yang weights, by their factored activity
polynomials. Ordinary ferromagnetic interactions, perfect equality
constraints on spins, and products of any of the above are other
examples. An additional ferromagnetic graph with its own auxiliary
vertices summed out at zero field also gives such a weight.
This last example permits many-spin factors on the original sites.

## 1. Preliminary facts on the weights

The elementary Asano contraction rule preserves nonvanishing on the
open polydisc. For a multiaffine polynomial collect two variables
as $A+Bu+Cv+Duv$ and replace this expression by $A+Dz$.
Indeed at fixed remaining variables in the open disc, $A\ne0$
and $A+(B+C)u+Du^2$ has no root inside the unit disc. Hence
$|D|\le|A|$. This proves the rule. Repeated contraction of
corresponding variables in two separate activity polynomials
proves that pointwise products of Lee–Yang weights are Lee–Yang.
Contraction within one polynomial also allows identifying vertices.
Summing out sites at zero field is specialization there to $1$,
and gives nonvanishing or the zero polynomial by Hurwitz's theorem.
For an additional ordinary ferromagnetic graph the zero polynomial
is excluded by positivity.

Write $\chi_S(\sigma)=\prod_{i\in S}\sigma_i$ and
$M=\sum_S m_S\chi_S$. All $m_S$ are nonnegative and the odd ones
vanish. Indeed for $x_v>0$ the polynomial
$$
 \sum_S m_S x_S=2^{-|V|}\sum_\sigma M(\sigma)\prod_v(1-x_v\sigma_v)
$$
is positive by factoring out $\prod_v(1+x_v)$ and evaluating
$\Xi_M$ at $z_v=(1-x_v)/(1+x_v)$. The equality uses spin symmetry,
and positivity follows by continuity from $x=\mathbf1$. To extract
each coefficient, set the variables outside $S$ to zero by a
limit and take all remaining variables equal and tending to
infinity. Thus the highest possible coefficient on that restriction
is nonnegative. At least one $m_S>0$. The ordinary zero-field spin
sums with any even insertion are strictly positive on a connected
graph, proving $H(0)>0$.

For any Lee–Yang weight, a nonidentically zero directional sum in
a nonnegative direction has only real zeros. This follows from
the definition for strictly positive directions by spin reversal,
then by Hurwitz with directions $y+\epsilon\mathbf1$ as in
[W, Corollary 2.7]. Here [W] is
[Watanabe](https://arxiv.org/abs/2612.02542v1).

Moreover $w_G M$ is nonvanishing on the *closed* polydisc whenever
at least one coordinate has modulus strictly below one. To prove
this, first set $z_i=0$. By [W, Lemma 2.5] the corresponding
specialization of $\Xi_{w_G}$ is nonzero on the full closed
polydisc of the remaining variables, hence even on a disc of
radius $R>1$ by compactness. Its coefficientwise product with
$\Xi_M|_{z_i=0}$ therefore has the same nonvanishing property on
the open polydisc of radius $R$, by applying the contraction rule
after rescaling the ordinary polynomial's remaining variables
by $R$. This is precisely the specialization of $\Xi_{w_G M}$.
Writing $\Xi_{w_G M}=A+Bz_i$ we now have $A\ne0$ and $|B|\le|A|$
when all other variables are in the closed polydisc, by taking limits
from within the open polydisc. This proves the claim.

Consequently every real zero of $H$ is simple. The proof of
[W, Lemma 2.14] uses precisely global spin symmetry, reality and
this closed polydisc property. It gives nonzero site angle
derivatives of one common sign at a torus zero.

## 2. A one-coordinate bound without connectivity

For any Lee–Yang weight $N$ with $\sum_\sigma N(\sigma)\ne0$, the
first positive zero in a nonnegative direction $y$ is no later than
$\pi/(2y_i)$ whenever $y_i>0$. Suppose instead its sum is nonzero
through that time. Choose the overall sign to make the value at
zero positive. Pinning $i$ to $+1$ gives a partial sum $P(t)$ with
the angle at $i$ omitted. By spin reversal the total sum is
$2\operatorname{Re}(e^{ity_i}P(t))$, so $P$ is nonzero on this
interval and $P(0)>0$.

The continuous argument of $P$ from zero is nondecreasing.
To see this, give all other sites an additional real field
$\epsilon>0$. The pinned sum is nonzero by the open polydisc
property after spin reversal and pinning. At any site its phase
derivative with respect to its angle is
$(|U_+|^2-|U_-|^2)/|U_++U_-|^2\ge0$, where $U_\pm$ are the two
partial sums including that field. Indeed, as a function of
the negative spin activity, with common prefactors removed,
the sum is affine and has no zero in the open unit disc, while the
activity has modulus strictly below one. Hence $|U_-|\le |U_+|$.
Sum the derivatives with weights $y_j\ge0$ and let $\epsilon$
decrease to zero. The phases converge uniformly on the interval
by nonvanishing of the limiting $P$. Thus the argument including
$ty_i$ reaches $\pi/2$ by the stated time, a contradiction.

## 3. The edge proof with a general multiplier

For the weak inequality allow even disconnected ordinary graphs,
assuming only $H(0)\ne0$. Take a counterexample with fewest edges
and then fewest positive angles, normalizing the ordinary first
zero to one. Choose a connected component $C$ attaining this
ordinary first zero. If it carries a single positive angle, that
angle is $\pi/2$, contradicting Section 2 applied to the full
weight $w_G M$. Otherwise choose $ij$ on a simple marked path
in $C$ as in [general.md](general.md).

In Sections 2 and 3 there, use the ordinary sum of **just $C$**
as $f$, and the full modified sum as $g$, each with the indicated
positive bond normalization and division by two. The two expansions
are identical in form. The primed terminal coefficients now include
all remaining sites and the factor $M(\sigma)$, independently of
the chosen bond and terminal angles. Reality and spin symmetry
still give the real parts. If necessary change the global sign of
$g$ once to make $g(1)>0$. Thus the monotone two-angle step and
the [quadratic one-angle step](endpoint.md) apply verbatim.

During these deformations all other ordinary components remain
fixed, while $C$ keeps its ordinary first zero at one by simplicity.
The modified sum cannot gain a zero on $[-1,1]$ along the path
or at its endpoint. Indeed its endpoint values at $t=\pm1$ stay
bounded away from zero, it is even, and all its zeros are real
by Section 1. Counts inside the interval are locally constant by
Hurwitz or Rouché, including at a putative zero at $t=0$.
It starts without any zero on the interval. Thus $H(0)$ stays
nonzero even at a disconnection. At contraction the multiplier
restricts to the identified spins, still a Lee–Yang weight by
Section 1. Deletion or contraction therefore contradicts the
minimal edge count, and setting an angle to zero contradicts
the minimal support size. Reaching $\pi/2$ is impossible by
Section 2. This proves the weak inequality in the asserted
generality.

## 4. Equality

For connected graphs with full support, the local propagation
and incidence-graph proof in [strict.md](strict.md) applies
unchanged. The modified first zero is simple by Section 1,
so the weak theorem again makes $g$ locally nonpositive at
an equality point on the ordinary normalized first-zero locus.
An equality for one strictly positive assignment would imply
equality for every positive direction and coupling choice, then
also for each two-coordinate direction by continuity.

With the direction supported equally at endpoints $i,j$ of an
edge, this means that the normalized pair correlations of the
ordinary and modified systems agree, by the explicit
$\cos^2 t-\rho\sin^2 t$ formula. Consequently for every edge
$$
 \partial_{J_{ij}}\log\frac{\sum_\sigma w_G(\sigma) M(\sigma)}
                           {\sum_\sigma w_G(\sigma)}=0 .
$$
The quotient is a positive constant $c$ on the connected
positive coupling domain. After removing the common exponential
factor this gives a polynomial identity
$$
 \sum_\sigma (M(\sigma)-c)\prod_{e=ij:\sigma_i\ne\sigma_j}p_e=0
 \qquad(0<p_e<1).
$$
The set of disagreeing edges determines a spin configuration
up to global reversal in a connected graph. Thus each coefficient
is twice $M(\sigma)-c$, so $M$ must be constant.

For sparse support, sum out all components outside $L$. The ordinary
sum reduces up to positive constants to the ordinary model on $L$.
The effective multiplier on $L$ is obtained from the product of $M$
with all ordinary interactions outside $L$, including those at the
attachment vertices, by summing the extra spins at zero field.
It is a Lee–Yang weight by Section 1. In fact the Fourier expansion
there shows explicitly that this multiplier is a sum over $S$
of $m_S$ times a strictly positive constant times $\chi_{S_L}$,
by the outside-component calculation of [strict.md](strict.md).
Thus it is nonzero and is constant exactly in the claimed case.
On $L$ each remaining site lies on a path between positive marks
or $L$ is a singleton. In the former case the zero-angle propagation
of [strict.md](strict.md) gives a full-support equality on $L$
if equality holds at the original direction. The multiplier on
$L$ is fixed during this propagation. The full-support result
forces it to be constant, proving the criterion. $\square$
