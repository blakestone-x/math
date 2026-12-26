# The first repeated mark

Use the [notation and first discrepancy formula](onset.md). The
couplings are strictly positive, the finite base is a connected
loopless multigraph, and the cover is arbitrary and finite. Write
$a=\pi x$ and $R=R_x$.

**Theorem 6.** If $R<\infty$, then
$$
 q_{R+1}(H,x)>q_{R+1}(G,a).
$$
Thus Watanabe's Conjecture 12.11 holds through the first **two**
strict orders at every lift. If $R=\infty$, its component is a
copy of the base and all coefficients agree.

The first discrepancy uses distinct projected vertices. At the next
order one vertex may occur twice, and the sign of its contribution
opposes the comparison. We will count the possible ways to separate
the two occurrences. One particular bound fails for parallel edges,
even on a two-vertex graph. Summing over subsets of those edges
restores the inequality.

## 1. Exact formula

For a connected base edge set $F$ with vertex set $U$ containing
$a$, use
$$
 p_v=e^{-2\sum_{e\ni v}J_e},\quad c_e=e^{4J_e}-1,\quad
 W(F)=\prod_{v\in U}p_v\prod_{e\in F}c_e .
$$
Here $p_v$ is $b_v$ in the preceding note. Use $\mathcal F_j$ for
these sets with $|U|=j$ that are nontrivial at $x$. Equivalently
there is no assignment of one lift to each vertex taking $a$ to $x$
and respecting all edges of $F$. Call such an assignment a section
through $x$. All edges, including parallel ones, keep their labels.

For $F\in\mathcal F_R$ split a vertex $b$ into two labeled copies and
assign each incidence at $b$ to one copy. Let $s_b$ be the number
of splits for which the split graph is connected and admits a lift
respecting all its edges, with root prescribed to be $x$. If $b=a$
the first copy is the root. By connectedness this lift is unique
when it exists, and the two copies must have distinct images since
$F$ has no section through $x$. Let $k_b$ be the number of components
of $F-b$, counting isolated vertices. Set
$$
 C(F)=\sum_{b\in U} p_b\,(1+\mathbf1_{b=a})
                       \frac{2^{k_b}+s_b}{2}.
$$
Then
$$
 \frac{4^{R+1}}2\big(q_{R+1}(H,x)-q_{R+1}(G,a)\big)
 =\sum_{F\in\mathcal F_{R+1}}W(F)
  +\sum_{F\in\mathcal F_R}W(F)(2R+2-C(F)).             \tag{12}
$$

**Derivation.** As in Theorem 4, compare the rooted logarithmic
derivatives $z_a\partial_{z_a}\log A_G-z_x\partial_{z_x}\log A_H$
and then specialize all activities to $z$. A projected support
of size below $R$ gives zero difference. Distinct projected
marks at orders $R,R+1$ give the sums of $W(F)$ by Theorem 4's
argument. It remains to subtract the cost with exactly one repeated
projected mark $b$ on a support of size $R$.

Here are details of the connected expansion in this case.
Use distinct labels on the two occurrences. Between different sites
of the actual graph we may select any of their edges with factors
$c_e$. If the two labels occupy the same actual site, allow a
special edge of weight $-1$ between them. The weight at each mark
is $p_v$. In the unrestricted graph sum the extra factor
$1+(-1)=0$ excludes repeated actual sites, recovering the coefficients
of $A$ in the exponential generating convention. More explicitly,
give the marks separate square-zero variables and substitute at each
site the sum of the variables assigned there. The coefficient of
their product is zero for a repeated site and otherwise the usual
product of vertex and edge factors. Decomposition into connected
components therefore identifies the corresponding coefficient in
$\log A$ with the connected graph sum. Sum over assignments in the
fibers and divide by $2!$ for the two labels. The rooted derivative
counts occurrences at the prescribed actual root. If $b=a$ we may
fix copy one at $x$ and multiply by two by symmetry. This explains
the factor $(1+\mathbf1_{b=a})/2$.

When the copies coincide, connected choices of ordinary edges cancel
between presence and absence of the special edge. The remaining
choices have exactly two components, separating the copies, and
weight sign $-1$. An ordinary edge label cannot be used twice since
the shared other endpoint would connect the copies. Identifying the
copies produces a connected $F$. Each component of $F-b$ chooses
one side independently, including the possibility that one copy
is isolated. There are $2^{k_b}$ choices. In the lift the coincident
assignment exists exactly when $F$ has a section through $x$.

When the copies have distinct images, only the lift contributes.
An edge label still cannot be used twice since at the other endpoint
the cover is locally bijective. A connected split of a graph admitting
a section through $x$ already has a coincident lift and so cannot
have a distinct one. Thus the only remaining terms are the $s_b$
choices for graphs without a section. They enter the base-minus-cover
difference negatively as well. The extra vertex weight is $p_b$.
This proves the contribution $-W(F)C(F)$ after summing over $b$.

Finally write $u=w/4$, so $z=u+2u^2+O(u^3)$ and
$1/\tanh h=1+2u+O(u^2)$. Passing to the magnetization difference
multiplies the logarithmic derivative difference by two. The first
order $z^R$ therefore supplies the correction $2R+2$ inside (12).

## 2. An ordered path controls the splits

Fix $F\in\mathcal F_R$. Its vertices can be ordered as a simple
spanning path starting at $a$. Indeed, the spanning-tree proof of
(8) gives an access path from $a$ to a simple cycle that moves
the accessed lift. Its vertex set must exhaust $U$ by minimality
of $R$. Omitting the closing edge yields the claimed path, including
when the cycle has length two. Fix such an ordering $v_1=a,\ldots,v_R$.
In particular $k_a=1$ and $k_b\le2$.

If $b\ne a$ and $k_b=1$, the lift of $F-b$ is forced from $x$.
The incident edges at $b$ therefore prescribe the images of their
ends over $b$. A connected split requires exactly two such images,
and at most two labelings realize them. Thus $s_b\le2$ and this
vertex costs at most $2p_b$.

Consider the remaining possibilities $b=a$ or $k_b=2$, say $b=v_j$.
For a cut vertex the preceding and following path segments are
the two components. The preceding segment together with $b$ lifts
uniquely through $x$ by minimality, and in any successful split
all incidences from this side force the same lift $y$ of $b$.
There are two choices of the copy carrying $y$. At the root use
$y=x$ and fix the first copy. Write $K$ for the following segment.
When $K$ is empty there is no successful split of this kind.

Transport $y$ along each edge from $b$ to $K$ and then along the
fixed path inside $K$ to $v_R$. Let $d$ be the number of distinct
images obtained. For a connected split, the copy with image $y$
must meet $K$, since otherwise there is no way to join the copies.
The chosen image of $v_R$ forces the lifts of every vertex of $K$.
All edges whose transport gives that image must use the $y$ copy
and all others must use the second copy. There are at most $d$
choices after the label at $y$ is fixed. A successful split needs
$d\ge2$.

Any two different transport classes give a closed walk from $b$
moving $y$, using the two edges and the path interval between their
ends in $K$. Together with the prefix to $b$ this must cover all
of $U$. When $|K|\ge2$ those ends must therefore be the two
extremes of $K$, so $d\le2$. For any nonzero $s_b$ in the present
cases, there is an edge from $b$ to $v_R$. No later vertex can
then separate the path into two components on deletion. Hence
**at most one** index among the root and the cut vertices has
$s_b>0$.

The root costs $2p_a$ plus at most $dp_a$ if that index is the
root. A cut vertex costs $2p_b$ plus at most $dp_b$ if it is that
index. Thus the total is bounded by $2\sum_{v\in U}p_v$ plus at
most one such extra term. This gives $C(F)<2R+2$ unless the last
segment is a singleton and there are more than two transport classes.

## 3. Parallel edges

Group together graphs having a nonroot vertex $v$ with only one
distinct neighbor $b$. A spanning path starting at $a$ must end
at $v$, so these groups for distinct ordered pairs $(b,v)$ are
disjoint. They include every exception just identified, since
the last vertex is then separated from all earlier vertices other
than $b$ (or $R=2$). Within a group fix $F-v$. It is connected
and has a unique section through $x$, with the one-vertex convention
if $R=2$. Let $y$ be its image at $b$. The remaining choices
are precisely the subsets of the parallel edges $P$ between $b,v$
sending $y$ to at least two different images of $v$. Let $d$ be
the number of selected image classes. The bound
$C(F)\le2\sum p_j+p_b d$ holds throughout the group. Indeed
no earlier exceptional index can have an edge to the last vertex.

Proportional to the weights $W(F)$, this selection is independent
edge sampling with probabilities $r_e=c_e/(1+c_e)=1-e^{-4J_e}$,
conditioned on the event $D$ of at least two classes. With
$S=\sum_{e\in P}r_e$,
$$
 \mathbb E[d\mid D]\le 2+S.
$$
In a successful selection keep two edges witnessing $D$. Every
other selected edge can be removed without destroying $D$.
For each edge the probability it is selected and removable is
$r_e\Pr(D\text{ without }e)\le r_e\Pr(D)$, proving the bound by
summation. Since $p_b\le\prod_{e\in P}\sqrt{1-r_e}\le e^{-S/2}$,
the conditional mean of $p_b d$ is at most two. All $p_j<1$ on
$U$, giving a strict weighted average bound $\mathbb E[C(F)\mid D]
<2R+2$. Off these groups the pointwise bound suffices. The second
sum in (12) is therefore strictly positive, and the first is
nonnegative. $\square$

## A failed shortcut and a check

For two vertices joined by four edges take five sheets labeled
$0,1,2,3,4$, with edge permutations $(0\ j)$ for $1\le j\le4$.
Use $e^{-2J}=99/100$ on every edge and sheet zero at the root.
Here $R=2$. With all four edges selected there are four connected
splits at the root and none at its neighbor, so
$C(F)=7(99/100)^4>6$. A termwise proof using $C(F)\le2R+2$ fails.
The averaging argument handles this example. The
[exact checker](verify_next.py) compares (12) with direct spin
enumeration. At the next order, two repeated sites or a triple
occurrence require new control. No all-orders conclusion follows
from this calculation.
