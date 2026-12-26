# Sharp equality criterion for the insertion theorem

Use the notation of [the insertion theorem](general.md).
Let $T=\{i:y_i>0\}$. If $T$ has a single vertex, take $L$ to
consist of that vertex. Otherwise take $L$ to be the union of
the simple paths joining distinct vertices of $T$. Every connected
component outside $L$ attaches at a single vertex of $L$. Indeed,
the block decomposition with bridges as blocks shows that $L$
consists of the blocks and vertices on the connecting paths
between the marked vertices in the block-cut tree. Within a block,
any vertex lies on a simple path between any two distinct terminals,
by two-connectivity or directly for a bridge. Here the block-cut
tree can include all original vertices as nodes, with one incidence
edge for every membership in a block, so non-cut vertices are leaves.

Project $S$ to $L$, sending vertices of an outside component
to its attachment vertex, and retain odd multiplicities only.
Write $S_L$ for the resulting even set.

**Theorem.** Equality of the two first positive zeros holds if
and only if $S_L=\varnothing$. In particular, for a strictly
positive direction and any nonempty even insertion the new zero
is strictly earlier.

First, outside components have no field. Given the spin at the
attachment vertex, summing such a component with its insertions
gives a positive constant times the attachment spin to the number
of insertions there, by spin reversal and positivity of the even
spin sums at zero field on the component with the attachment restored.
The uninserted sum merely gives a positive constant. Thus both
first zeros are preserved on passing to $L$ with $S_L$. This proves
the equality implication when $S_L=\varnothing$. We can assume
$G=L$ and $|T|\ge2$ in proving strictness.

Normalize the ordinary first zero to one. In the joint parameter
space of nonzero angles $y\ge0$ and positive finite couplings,
let $\mathcal M$ be this normalized locus. Near every equality
point on $\mathcal M$ the inserted sum at time one is nonpositive.
Indeed the inserted zero at one is simple and downward, since
the sum started positive. Simplicity follows by the Lee–Yang
angle shift, or the same pinning proof as for the ordinary sum.
For clarity, at any such zero all one-site derivatives are
nonzero by strict Lee–Yang after pinning one spin. They have
one common sign. To see this, any two-terminals matrix at real
angles has entries $A,B,\overline B,\overline A$ with $|A|>|B|$
by [W, Lemma 3.4], after absorbing their angles. At a zero,
$\operatorname{Re} A=-\operatorname{Re} B$, so
$|\operatorname{Im}A|>|\operatorname{Im}B|$ and the two derivatives
$-2\operatorname{Im}(A\pm B)$ have the same strict sign.
The insertion shift changes the overall sign at most.
The derivative in every nonzero nonnegative direction is therefore nonzero. This also follows directly from [W, Lemma 2.14].
The first inserted zero continues locally as a simple zero,
and the weak theorem places it at or before one. The sum stays
negative immediately after this zero, giving the asserted local
sign. Locally, its vanishing at one is equivalent to equality.

At an equality point choose an edge $ij$ with $y_i>0$ such that
$j$ can reach a different positive mark avoiding $i$. The
notation $K,A,B,A',B',U,V,p,c,d$ and the strict derivative in
[the insertion theorem](general.md) apply. In particular, varying
$y_i,y_j$ a little while compensating $p$ keeps the ordinary
zero at one, still the first by continuity and simplicity.
The inserted normalized sum $g$ has a local maximum zero on
these motions.

If $y_i,y_j>0$, the variables $U,V$ vary freely nearby, and
$$
 \frac{g}{K(U)}
 = \frac{\operatorname{Re}(B'e^{iV})}{\operatorname{Re}(Be^{iV})}
    -\frac{\operatorname{Re}(A'e^{iU})}{\operatorname{Re}(Ae^{iU})}.
$$
Each fraction is constant or strictly monotone in its variable.
A local maximum requires both to be constant. Thus both endpoint
angles can be varied freely and independently in a neighborhood,
compensating only the edge and preserving equality.

If $y_j=0$, varying $V$ slightly downward at fixed $U$ is feasible,
so the maximum at the original point forces $d\le0$. Now vary
$x=y_i$ with $y_j=0$ in both directions. The convexity proof
in Section 3 there applies, with $\sin(a-b)>0$. The convex
function $g(x)/\cos(x-\pi/4)$ has a local maximum zero at an
interior point. Thus it is locally constant and $d=0$.
Consequently the fraction containing $B$ above is constant,
and the one containing $A$ is constant too since $g=0$
for varying $x$. This again allows both angles to vary freely
nearby, subject to nonnegativity, preserving equality. In
particular $j$ can become positive.

If any vertex has zero angle, it lies on a simple path between
two positive marks. Proceed along that path to its first zero
angle and apply the preceding argument to the preceding edge.
Repeating creates a full-support equality, for the same graph
and the same insertion.

Finally, the full-support subset of $\mathcal M$ is connected,
since it is the continuous image of all strictly positive
directions and positive finite couplings under normalization
by the ordinary first zero. Equality is closed there by continuity.
It is also open. Indeed, use coordinates $p_e=e^{-2J_e}$ and
let $f$ now be the ordinary sum at time one, normalized by
$\exp(-\sum_e J_e)$. At every full-support point of $\mathcal M$
each $f_{y_i}$ and every $f_{p_e}$ is nonzero. The local motions
proved above have tangent vectors
$$
 \partial_{y_i}-\frac{f_{y_i}}{f_{p_e}}\partial_{p_e}
 \qquad (i\in e).
$$
They span the tangent space of $\mathcal M$. A covector annihilating
them must have coordinates proportional to those of $df$,
because the ratios agree across every incidence $i\in e$
and the incidence graph is connected. Choose a basis of these
motions and compose them with small independent increments,
each time solving for the compensating edge by the implicit
function theorem. All intermediate points preserve equality.
More explicitly, at each equality point the two fractions above
are constant as identities wherever defined. Thus sufficiently
small compositions in a common neighborhood with the required
strict signs and nonzero denominators all preserve equality.
By the inverse function theorem their images contain a relative
neighborhood. This proves openness.

An equality would therefore imply equality for every full-support
choice, hence also for every two-coordinate direction by continuity.
For nonempty $S$ this is impossible. With all couplings increasing
together from zero, the positive spin correlation
$\langle\sigma_S\rangle$ begins at zero and is positive at each
positive coupling. At some positive assignment its partial derivative
in an edge $ij$ is positive by the mean value theorem. Thus
$$
 \langle\sigma_i\sigma_j\rangle_S
 =\frac{\langle\sigma_S\sigma_i\sigma_j\rangle}
             {\langle\sigma_S\rangle} >
 \langle\sigma_i\sigma_j\rangle .
$$
For the direction with coordinates one at $i,j$ and zero elsewhere,
the normalized sums take the form
$\cos^2 t-\rho\sin^2 t$ with the corresponding pair correlation
$\rho$. The larger $\rho$ gives a strictly earlier first positive
zero, a contradiction. $\square$
