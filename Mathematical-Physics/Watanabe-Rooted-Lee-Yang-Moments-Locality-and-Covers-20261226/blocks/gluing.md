# Two attachment vertices and the pinned phase

Use the notation of [the main proof](../manuscript.md) and the [branch
criterion](../components.md). All couplings are strictly positive.
We work at a time $0<T<t_C$ on a connected base branch $C$ with
incoming real fields $r\ge0$ nonzero. Write $\beta(t)$ and $\gamma(t)$
for the continuous phases of $Z_C(r+it\mathbf1)$ and its double
cover $Z_D(\pi^*r+it\mathbf1)$, starting at zero. A branch comparison
means $\gamma(T)\ge2\beta(T)$ with strict inequality for a connected
cover. In the application $\beta(T)<\pi/2$.

**Gluing theorem.** Suppose $C$ has a nonempty connected induced
subgraph $X$ containing the support of $r$ such that the cover over
$X$ is trivial. Each component $E$ of $C-X$ is adjacent to exactly
one vertex $j(E)$ of $X$, and at most two distinct attachment vertices
occur. For each $E$ give it the incoming field strengths of the
edges from $j(E)$ and assume the branch comparison at time $T$
on $E$ with the restricted cover. Then the branch comparison holds
on $C$.

An attachment can have arbitrarily many edges. A negative cycle
passing through $j(E)$ can make the two terminals interact even
when the cover restricted to $E$ is trivial. This is why comparing
the phases of the branches alone would be insufficient.

## Terminal reduction

For each $E$ define $a_E$ as the partition sum on $E$ with the spin
at the attachment vertex fixed to $+1$, omitting the field of that
vertex and retaining all incident interactions from $E$. Write
$\alpha_E=\arg a_E$. On the corresponding lifted piece with the two
terminal spins fixed, let $A_E$ denote the sum for $(+,+)$ and
$B_E$ that for $(+,-)$. By sheet exchange and spin reversal the
other two entries are $B_E$ and $\overline{A_E}$, with $B_E$ real.
With $\delta_E=\arg A_E$, the assumption is
$\delta_E(T)\ge2\alpha_E(T)$. The hypotheses of the earlier branch
criterion hold at these pieces apart from the particular structural
test for applying it. Indeed $T<t_E$ by deletion. The times
$0\le t\le T$ remain in the first region of the graph on $E$ with
its terminal restored (even with that field set to zero), so
$0\le\alpha_E(t)<\pi/2$ by [W, Lemma 2.27] and pinning.

If the piece including its terminal has connected lift, the strict
two-terminal determinant inequality [W, Lemma 3.4] gives
$|B_E|<|A_E|$ at every time, including beyond the first zero of
the lifted interior. Otherwise $B_E=|A_E|$ by factorization into
two copies. Set
$$
 \alpha_j=\sum_{E:\,j(E)=j}\alpha_E,\qquad
 \theta_j=\frac12\sum_{E:\,j(E)=j}\delta_E,\qquad
 \lambda_j=\prod_{E:\,j(E)=j} B_E/|A_E|.
$$
Thus $-1<\lambda_j\le1$ with strict upper inequality at any
attachment carrying a nontrivial piece. At $T$ we have
$\theta_j\ge\alpha_j$. Write $J$ for the set of attachment vertices.
All these quantities are continuous in time, using arguments lifted
from zero.

Write $Z_X(\zeta)$ for the partition sum with field $r|_X+i\zeta$.
Up to positive factors from the removed pieces the base partition
function becomes $Z_X(y)$, where
$y=t\mathbf1+\sum_{j\in J}\alpha_j e_j$.
Moreover $y$ belongs to the first region of $X$. To see this,
repeat the base elimination with $r=0$. The full base sum remains
positive and factors into positive moduli times the real host sum
at $iy$. The path $y(t)$ starts at zero and stays nonnegative,
so the path lemma [W, Lemma 7.2] applies.
In particular $y$ is strictly positive for $t>0$.

In the lift, up to a positive factor, the partition sum becomes
$$
 Q(\eta,\lambda)=
 \sum_{\sigma,\tau}
 w_X(\sigma) w_X(\tau)
 e^{\sum_a (r_a+i\eta_a)(\sigma_a+\tau_a)}
 \prod_{j\in J}\lambda_j^{\mathbf1_{\sigma_j\ne\tau_j}},
 \qquad \eta=t\mathbf1+\sum_{j\in J}\theta_j e_j .
$$
Here $w_X$ uses the internal edge interactions, and the exponent-zero
factor equals one even for $\lambda_j=0$. Choose separate sheet labels
on the two copies of $X$. The terminal tensor is symmetric under sheet
exchange, so any relabeling at an attachment has no effect.

## The corner argument

For every real $\eta$ and every $\lambda\in[-1,1]^J$ the sum $Q$
is nonzero. Indeed a positive $\lambda_j$ inserts a ferromagnetic
bond of strength $-\frac12\log\lambda_j$ between the two lifts,
up to a positive factor. A negative $\lambda_j$ uses its absolute
value and an extra factor $\sigma_j\tau_j$, which shifts both angles
by $\pi/2$ up to a constant sign. At zero the two spins are identified.
Each resulting connected component has a strictly positive real field
somewhere, because both copies of $X$ do. Strict Lee–Yang applies.
At $\eta=0$ the sum is positive throughout the cube by continuity
from the all-positive corner. Hence there is a continuous argument
$\Phi(\eta,\lambda)$ on the full product, equal to zero there.

This argument is increasing in each $\eta_j$. For any one spin,
writing its two partial sums as $U_+,U_-$ with their fields included,
the derivative is
$$
 \operatorname{Re}\frac{U_+-U_-}{U_++U_-}
 =\frac{|U_+|^2-|U_-|^2}{|U_++U_-|^2}>0 .
$$
Indeed strict Lee–Yang gives $|U_+|>|U_-|$ by varying that single
activity in the closed unit disk if the rest has positive real
field somewhere. If only that spin has positive real field, use spin
reversal on the other spins before inserting its field. The
angle derivative for a pair is the sum of the two derivatives,
or twice the one derivative after identification.
It follows that $\gamma(T)=\Phi(\eta(T),\lambda(T))\ge
\Phi(y(T),\lambda(T))$.

At fixed $y$, $Q$ is affine and nonzero in each $\lambda_j$.
The argument along a nonvanishing segment is monotone, strictly
so when its endpoint arguments differ. Indeed for $u+sv$ its
derivative is $\operatorname{Im}(v\bar u)/|u+sv|^2$.
It suffices to check the corners of the cube.

A corner with negative entries exactly at $A\subseteq J$ gives
$$
 Q(y,\lambda)=Z_X(y)^2\left\langle\prod_{j\in A}\sigma_j
                                  \right\rangle_{X,r+iy}^{\!2}.
$$
The corner with $A=\varnothing$ has phase $2\beta$.
Every inserted expectation above is nonzero by the same
Lee–Yang shift and positive at time zero by continuity or
ferromagnetic correlations. For $|A|=1$ its imaginary part is
strictly positive at positive times by [W, Lemma 2.25].
For $|A|=2$ its imaginary part is nonnegative by
[W, Lemma 7.5]. Consequently the continuous argument of
each expectation is nonnegative throughout the interval, and
strictly positive in the singleton case. Hence every corner has
phase at least $2\beta(T)$.

The inequality is strict when some $\lambda_j<1$. Indeed
$-1<\lambda_j$ at every attachment, so the smallest face containing
the specified point in its relative interior has a strict singleton
corner whenever it has positive dimension. Iterating the segment
argument shows strictness at the point. Finally a negative simple
cycle must lie in a piece including its attachment vertex because
$X$ has none and each detached piece has only one contact. Thus
such a strict coordinate occurs exactly when the cover of $C$
is connected. $\square$

## Consequences

Start with any connected graph whose double cover is trivial. At
one or two selected vertices attach any number of negative simple
cycles, each meeting the graph just at its selected vertex and
otherwise disjoint from all other pieces. Two-edge cycles are
allowed. Additional connected graphs with trivial cover can be
attached at arbitrary individual vertices, each new piece meeting
the earlier graph in one vertex only. Require at least one negative
cycle overall.

**Corollary.** On these connected double covers [W, Conjecture 12.1]
holds at every lift. Equality holds precisely over a vertex whose
deletion trivializes the cover. In particular this conclusion holds
for **every connected double cover of a base of cycle rank at most two**.

To verify the first assertion, take $T=t_G$, pin the target vertex
$i$ and inspect each branch of $G-i$. Initially ignore the additional
trivial pieces. If $i$ is in the original graph, each component
meeting that graph has the corresponding component of the original
graph minus $i$ as its host. A piece separated by deletion of its
own attachment is a path. If $i$ is in an attached cycle away from
the attachment, add the remaining path of that cycle to the original
host. In each case the host is untwisted, contains the incoming
field support, and the pieces still needing elimination are paths
attached at one or two distinct vertices. Their comparisons are
equalities. Apply the gluing theorem and the pinning argument in
[the branch criterion](../components.md).

For clarity the branch property just used is recursive and
independent of the actual time. At every vertex $i$, each component
of $G-i$ with incoming field from $i$ has the comparison at every
$0<T<t_G$ and also at $T=t_G$, because $t_{G-i}>t_G$.
Attaching an additional untwisted piece at $w$ preserves this
property. For old targets different from $w$ absorb the new piece
into the host or into the smaller comparison containing $w$,
recursing until reaching an untwisted piece. At $w$ new separated
branches are untwisted. For a new target take the component of the
new piece minus the target containing $w$ as host, with just one
attachment $w$. The pieces behind $w$ have the comparisons by the
old property at $w$ because the first zero of the enlarged graph is
strictly earlier by deletion. Any other new branch is untwisted.
This proves the claim by induction.

For cycle rank at most two, if no two negative cycles are
vertex-disjoint use Theorem 3. Otherwise a spanning subgraph
consisting of two disjoint negative cycles, a shortest joining path
and a forest extending to all remaining vertices already has cycle
rank two. No further edge is possible. The joining path is the host
above and the extra forest consists of trivial attachments.

The sign test above has a limitation at three contacts. At a corner with
three negative entries the imaginary part of the three-spin
expectation need not be nonnegative, even in the first region.
For nearly independent spins in weak positive real fields and fixed
small positive angles the expectation approaches a product of three
positive imaginary numbers. Its continuous argument can still be
positive. Extending the proof requires a bound on that continuous
argument rather than only its imaginary part.

The next argument handles this issue. The [insertion theorem](general.md)
then removes the planarity restriction in the application.
