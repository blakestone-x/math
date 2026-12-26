# Permutations at a contact

Continue with case 2 of the [block theorem](blocks.md). Root the
block decomposition at $i$ and use spanning-tree labels as before.
On each cycle omit an edge at its contact $a$ from the tree. On
an untwisted block the labeling makes every transport trivial.
At the time a twisted cycle is treated, all its descendants are
still untwisted. Split the contact into two terminals so that the
omitted edge attaches at the second terminal and the other edges
there at the first. This gives a connected split branch, denoted
by $D_0$, with unsplit base $A$.

Write $T_{sr}$ for its spin sum with terminal spins $s,r$ fixed,
including **no** fields at the terminals. We change one nontrivial
orbit of the cycle permutation $\tau$ at a time. Denote the cover
before and after this change by $X,Y$. In the affected sheets
the product $\prod_j T_{s_js_j}$ changes to
$\prod_j T_{s_js_{\tau(j)}}$. Other branches and all other
orbits remain fixed. Exterior weights can include a separate field
at $x$. This is the terminal decomposition of [W, Lemma 3.6].

## Short orbits

Let $N$ be the number of disagreements around the orbit, counted
on directed steps, and put
$$
 z=T_{+-}T_{-+}/(T_{++}T_{--}).
$$
On a closed orbit the two directions of sign change occur equally
often, so the new product is the old one times $z^{N/2}$.
On an orbit of length two or three one has $N=0$ or $2$. Hence
$$
 1-z^{N/2}=\frac12\sum_j
 {\bf1}_{s_j\ne s_{\tau(j)}}\frac{\det T}{T_{++}T_{--}}. \tag{D}
$$
On a disagreement the denominator cancels exactly the two old
diagonal factors at those sheets. By [identity (14)](../rings.md)
applied to $A$ split at $a$,
$$
 \det T=\frac12\sum_{U\ni a}D(U) Z_{A-U}^2 .
$$
The contact field cancels in the determinant. Here $D(U)$ uses
the double cover given by this split. All contributing sets contain
$a$, since a twist occurs only along the omitted edge.

For each directed step $j\to l=\tau(j)$ and $U$ in this sum,
delete in copies $j,l$ the vertices of $U-\{a\}$, also removing
the remaining edges from those two contacts into their respective
copies of the branch. Write $D$ for the resulting subgraph of $X$.
After summing the exterior spins the contribution to
$Q=1-Z_Y/Z_X$ is exactly
$$
 \frac{D(U)}8 \frac{Z_D}{Z_X}
     \big(1-\langle\sigma_{a_j}\sigma_{a_l}\rangle_D\big). \tag{E}
$$
The factors of two come from (D), the determinant and the indicator.
The calculation can first be made at real fields and extended
analytically after the denominators cancel. Thus (B) gives both
comparisons. As in the double case, every nonzero contribution
to the moment difference is positive from its first positive
coefficient on. The first discrepancy theorem supplies $R_x$.

For strict cumulants on a component with multiple sheets, consider
the first orbit moving the label of $x$. It exists since otherwise
the component would be just one copy. Up to this step that label
carries a separate copy of $G$. Take a directed step involving it
and take $U=V(A)$, for which $D(U)>0$. In the deleted graph $D$
the two contacts are in separate components. Thus the last factor
in (E), at imaginary fields, is $1+M_{D,a_j}M_{D,a_l}$. Each of
these two magnetizations has strictly positive coefficients on
every odd-degree list in its connected component, by (2) as
explained in the [repeated-mark argument](marks.md). Both components
contain lifts of every exterior site. In the component containing
$x$ one can include a single separate mark at $x$.

The log of the normalized deletion ratio in (E) has nonnegative
coefficients. It has strictly positive quadratic terms pairing
any deleted interior site with any site of that original separate
copy, including $x$, by positive two-point correlations there.
For any even list with one separate mark at $x$, pair the interior
marks among themselves, pairing one with an exterior mark if their
number is odd. The exponential of the log supplies these pairs.
Any remaining even number of exterior marks is supplied by the
constant or by the two odd factors above. Thus every required
coefficient is strictly positive already in (E). It remains so in
$-\log(1-Q)$ and in the sum of all steps. This finishes case 2.

## All orbit lengths in the first region

Use $y\ge0$ with $\pi^*y$ in the first region of $Y$. The zero
direction is immediate. For $0\le t\le1$ use fields $it\pi^*y$.
By spin reversal and [W, Lemma 3.4],
$\rho(t)=|T_{+-}|/|T_{++}|\in[0,1)$ is continuous and
$z=\rho(t)^2$. For fixed $\rho$ write $\Phi_\rho(s)$ for the
partition sum on $X$ at $is\pi^*y$, with the additional weight
$\rho^N$ at the contacts. The product formula gives
$$
 Z_Y(it\pi^*y)=\Phi_{\rho(t)}(t).
$$
Crucially this equality is still true when the one angle at $x$
is varied on both sides, **keeping $\rho(t)$ fixed**, since $x$
is exterior to the interiors used in $T$.

For clarity, the fixed-parameter argument of [W, Lemma 3.6] applies
also to this direction. For $\rho>0$ the new weight represents
additional ferromagnetic edges of strength $-\frac12\log\rho$
up to a positive constant. At zero it identifies the contacts.
The first positive zero $f(\rho)$ in $s$ is finite, positive and
continuous on $[0,1]$. Indeed the direction is nonzero even after
identification, all zeros are real by Lee–Yang, the sums converge
locally uniformly and are positive at zero. Isolation of the first
positive zero and Hurwitz's theorem give continuity, including
multiple zeros. Increasing the added couplings can only decrease
the first zero [W, Theorem 2.10], so $f(\rho)\le f(1)$ also at
zero by continuity. Since $f(\rho(0))>0$ and $Z_Y$ stays positive
along the segment, the intermediate value theorem gives
$f(\rho(t))>t$ throughout. In particular $f(1)>1$ and $X$ is in
its first region at $\pi^*y$.

At $t=1$ logarithmic differentiation in the separate angle identifies
$M_{Y,x}$ with its value on the augmented $X$ at the frozen
$\rho(1)$. By [CJN] the latter dominates $M_{X,x}$. Indeed the
coefficient comparison for the magnetization may be summed along
the ray before the first zero, since Lee–Yang gives convergence
there. At $\rho(1)=0$ take the limit from positive $\rho$.
This proves the comparison step. Iterating backwards establishes
the first-region assertion for all steps.

For strictness take the first orbit moving the label of $x$ as
above. Adding even one finite positive edge between that copy and
the other component raises the linear coefficient along $y$.
The newly connected sites have strictly positive correlations to
$x$, and at least one has positive angle since each component
projects onto $G$. All other changes are nonnegative. This strict
gain persists up to the frozen coupling and through later steps.
$\square$

The first obstruction to extending the coefficient proof by exactly
(D) occurs at length four. Alternating terminal spins give
$1-z^2=2(1-z)-(1-z)^2$. The negative square prevents this direct
decomposition. It leaves the coefficient questions open by this
method for general long orbits.
