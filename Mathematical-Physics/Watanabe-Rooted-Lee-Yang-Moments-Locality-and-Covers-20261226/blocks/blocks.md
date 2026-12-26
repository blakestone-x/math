# When a spin detects a change of sheets

*26 December 2026. Proposed proofs for review.*

## Results and conventions

For a finite loopless graph $X$ with edge couplings $J_e\ge0$ put
$$
 Z_X(h)=\sum_\sigma e^{\sum_{uv}J_{uv}\sigma_u\sigma_v+\sum_v h_v\sigma_v},
 \qquad m_{X,x}=\partial_{h_x}\log Z_X ,
$$
where spins take values $\pm1$ and parallel edges are counted.
For a uniform positive real field $h$ take $w=\operatorname{sech}^2 h$
and $g_{X,x}=m_{X,x}/\tanh h=\sum_{k\ge0} q_k(X,x)w^k$.
In imaginary fields $i y$ write
$$
 L_X(y)=-\log(Z_X(i y)/Z_X(0)),\qquad M_{X,x}=\partial_{y_x}L_X.
$$
The logarithm is taken near zero or in the first region, that is,
at nonnegative $y$ with $Z_X(i s y)>0$ on $0\le s\le1$.
Order series coefficient by coefficient, denoting nonnegativity by
$\succeq0$. Use zero for the magnetization at an absent site.

Let $\pi:H\to G$ be a finite graph cover of a connected graph with
strictly positive couplings pulled back to $H$. Fix a base site $i$
and a lift $x$. The following two comparisons are questions of
[Yusuke Watanabe, §12](https://arxiv.org/abs/2612.02542v1), denoted [W].

* **Moments (12.11).** $g_{H,x}-g_{G,i}\succeq0$. The $q_k$ are
  rooted moments of the Lee–Yang zero measure.
* **Cumulants (12.5 and Remark 12.7).**
  $M_{H,x}(\pi^* y)-M_{G,i}(y)\succeq0$.
  Differentiate at the single lift before substituting tied fields.
  In degree $2r-1$ this compares the zero-field spin cumulants
  multiplied by $(-1)^{r-1}$, summed over lifts of all marks except
  the first. Marks can repeat. Each coefficient divides the
  corresponding cumulant by the monomial factorial.

A block is a maximal two-connected piece or a bridge, with a pair
of parallel edges allowed as a cycle. A double cover determines
signs on edges by preserving or exchanging labels in the fibers.
A cycle is negative if it exchanges sheets. A block is untwisted
if its restricted cover is a disjoint union of copies of that block.

**Block theorem.** Both comparisons hold in each of these cases.

1. A double cover in which, **within each block**, any two negative
   cycles have a common vertex.
2. A cover of any degree in which every twisted block is a cycle,
   and the permutation obtained by traveling around each such cycle
   has no orbit of size greater than three.

In particular the second case includes every two- and three-sheeted
cover of a cactus. Arbitrarily many vertex-disjoint negative cycles
are allowed. On every component with more than one sheet all the
cumulant comparisons are strict. The moment comparison is strict
exactly for $k\ge R_x$, where
$$
 R_x=\min_{u\ne v,\ \pi u=\pi v} \big(d_H(x,u)+d_H(u,v)\big)
$$
with infinite distances allowed and minimum of the empty set infinite.

**Pointwise theorem.** Remove the orbit-size bound from case 2.
For $y\ge0$ with $\pi^*y$ in the first region, $y$ is in the
first region and $M_{H,x}(\pi^*y)\ge M_{G,i}(y)$. This is strict
when $y\ne0$ and the component of $x$ has more than one sheet.
For nonregular covers of cacti [W, Theorem 11.10] gives the fiber
average. Here the index $x$ is individual.

We use the [original manuscript](../manuscript.md) for numbered
identities and Theorems 1–3, the [first discrepancy theorem](../onset.md)
for $R_x$ and the corrected ferromagnetic cumulant monotonicity of
[Camia, Jiang and Newman](https://arxiv.org/abs/2611.09151v1)
[CJN, Theorem 1 and Remark 1]. In particular we rely on the
replacement proof. The second case and the pointwise theorem are
proved in the [next section](cactus.md).

## Two factors that preserve signs

Let $D$ result from $X$ by deleting vertices or edges. Put
$R=Z_D/Z_X$ and $c=\langle\sigma_u\sigma_v\rangle_D$ for distinct
surviving vertices $u,v$.

In imaginary fields $R$ and $1-c$ have nonnegative Taylor
coefficients in **all separate angles**. Indeed $R/R(0)$ is
$\exp(L_X-L_D)$. The difference has nonnegative coefficients by
[CJN], first isolating and then removing vertices. Differentiating
$L_D$ in the strength of a new $uv$ bond at zero gives $c(0)-c$,
and $1-c(0)>0$. Derivatives at strength zero are right derivatives
of analytic coefficients.

In uniform real fields $R$ is a positive constant times $w^{m/2}$
times a series with nonnegative coefficients and constant 1,
where $m$ vertices were removed. This follows by (1) and Theorem 1.
The series has every coefficient positive if a positive bond was
removed, by the linear logarithmic coefficient. Also
$1-c\succeq0$ with zero constant and positive linear coefficient,
by differentiating (1) for $D$ in a new bond $b=uv$, since
$\partial_{J_b}(-\log P_D)=1-c$ for the normalization of (1).
For an individual site $x$, differentiating before specialization gives
$$
 -\partial_{h_x} R/\tanh h=R(g_{X,x}-g_{D,x}),\qquad
 \partial_{h_x}c/\tanh h=\partial_{J_b}g_{D,x}.
$$
Both right sides are coefficientwise nonnegative by Theorem 1
and (3). Thus either $R$ or $R(1-c)$ has the needed signs both
before and after applying $-\partial_{h_x}/\tanh h$.

Suppose a step from $X$ to $Y$ satisfies
$Q=1-Z_Y/Z_X$, a positive combination of these factors with even
$m$, where each plain $R$ removes vertices. It suffices for this
identity to hold with pulled-back angles and one additional free
field at $x$. Then $Q(0)<1$ at zero angles. Expanding
$-\log(1-Q)$ about its constant term proves the cumulant comparison
for the step, by taking the coefficient linear in the extra angle.
At $w=0$, $Q$ vanishes and
$$
 g_{Y,x}-g_{X,x}=
 \frac{-\partial_{h_x}Q}{\tanh h\,(1-Q)}. \tag{B}
$$
This proves the moment comparison for the step.

## Changing a double cover across one cut vertex

Let a branch $A$ meet the rest of the base exactly at $a$, assigning
each edge to one part. Initially it lifts trivially in $X$. Turn on
a double cover of $A$ in $Y$, leaving the exterior unchanged.
Suppose the negative cycles in $A$ pairwise intersect. Write $D(U)$
for the nonnegative current weight of [W, (4.1)] on $A$, positive
precisely on connected induced sets containing a negative cycle.
By (6) the difference on this branch alone is
$$
 Z_A^2-Z_{H_A}=\sum_U D(U) Z_{A-U}^2 .
$$
As an identity in the contact field $h_a$ this determines the
coefficients for equal terminal spins separately, and determines
their sum for the two opposite assignments. The latter entries
are equal by sheet exchange. It follows that the identity can be
used with **arbitrary weights** on the two terminal spins.

If $a\notin U$, the term after including the exterior is
$D(U)Z_{X-\pi^{-1}U}$. If $a\in U$, the terminal dependence has
only the constant term in $e^{2h_a}$. Each opposite assignment
gets half. Delete both lifts of $U-\{a\}$ and remove **all** remaining
edges from the two contact vertices into the branch, calling the
result $D$. The surviving interiors are two copies of $A-U$.
The term is
$$
 \frac{D(U)}4 Z_D
   \left(1-\langle\sigma_{a_1}\sigma_{a_2}\rangle_D\right). \tag{C}
$$
Indeed the indicator of opposite spins supplies the other factor
of one half. The contact fields occur once in the exterior. Divide
by $Z_X$ and apply (B) with any root in the exterior, including a
contact itself.

Root the block decomposition at $i$. Starting with untwisted copies,
process each block before its descendants. The branch for a step
consists of the block and its still untwisted descendants, with
contact at its parent vertex or at $i$. A spanning tree chosen
block by block identifies the sheets and realizes all these steps.
Since each simple cycle lies in a block, the hypothesis on $A$
holds at every step. This proves both weak comparisons in case 1.

For strict cumulants take the first nontrivial step. It is itself
a double cover of $G$ with pairwise intersecting negative cycles,
so Theorem 3 gives strictness. For moments in (B), every summand of
the numerator after the product rule contains a ratio $R$ deleting
a positive edge. This holds even in (C) since $|U|\ge2$. Once a
coefficient is positive in such a summand it stays positive in all
higher degrees by the positive tail of $R$. Division by $1-Q$
preserves this property. The first positive order of the sum over
steps is $R_x$ by Theorem 4. This proves the stated threshold.
$\square$
