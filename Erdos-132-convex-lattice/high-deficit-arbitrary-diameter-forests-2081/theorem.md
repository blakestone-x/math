# The high-deficit inequality for arbitrary diameter forests with at least four edge components

Let $S$ be $n$ distinct planar sites with largest two distinct distances $D>1$ and $1$. Write $\mu$ for unordered multiplicities. Suppose the diameter graph is a forest with $h\ge4$ nontrivial components and arbitrary isolated sites. No restriction on the number of leaves, spine lengths, component order or unit pairs is imposed. These are precisely the diameter forests in the stated component range; [the scan](scan.md) recalls why their nontrivial components are caterpillars. The third distinct length $d$ in decreasing order exists. Put
\[
                 p=D^2-1,\qquad \delta=1-d^2 .
\]
A site is **active** if incident to a diameter. Cuts are unit pairs with both ends inactive. Let $\ell$ be the number of connected components of cuts on their participating sites minus the number of occupied pairs of opposite ordinary gaps, as defined below. In particular $\ell\ge0$, with $\ell=0$ when there are no cuts.

**Theorem.** If $\delta\ge p$ and $\mu(1)>n$, then
\[
                 \boxed{\mu(1)+\mu(d)\le 2n-\ell.}             \tag{1}
\]
Thus at least two distinct lengths occur at most $n$ times each under the deficit and component hypotheses: the diameter is rare, the unit length suffices if it is not rich, and otherwise $\mu(d)\le n-1-\ell$. We do not assert this argument for fewer components, a cycle or the low-deficit regime.

The point of (1) is to count **all** the leaves of branched diameter trees. Deleting intermediate leaves and charging two lost pairs per leaf without further checking would overlook active unit partners and third-rank contacts at both ends of a long fan. Instead the vertices stay in the rank scan and the two-slot account. Unsupported leaves, despite lacking a unit-disk witness, provide direction-specific credits precisely where two different turns may charge the same point.

## 1. Local inputs and structure

The proof comprises this file, the [full-rank scan](scan.md), the [turn and ownership tests](turns.md), and the [ordinary-jump transfer](ends.md). Our main reference, **Paths**, is [2062](../high-deficit-diameter-path-star-forests-2062/theorem.md) with [its local tests](../high-deficit-diameter-path-star-forests-2062/local.md) and [ordinary arms](../high-deficit-diameter-path-star-forests-2062/arms.md). We use those indicated arguments on local data, not its conclusion outside its domain. Other abbreviations follow Paths: **M** [2008](../high-deficit-diameter-matching-with-cuts-2008/theorem.md), **F1** [2025](../high-deficit-single-fan-diameter-2025/theorem.md), **H1** [2054](../high-deficit-one-diameter-hinge-2054/theorem.md) with [G](../high-deficit-one-diameter-hinge-2054/geometry.md) and [E](../high-deficit-one-diameter-hinge-2054/equal.md), and [1963](../matching-junction-locality-1963/theorem.md).

Use the notation $A$ for active sites, $F$ for all other sites, $C$ for cut endpoints, $E$ for the other inactive sites with a unit neighbor and $I$ for the remaining sites. Put $B=C\cup E$, $\mathcal H=A\cup C$, and $c,e,i_0$ for the cardinalities of $C,E,I$. An inactive site is supported by an active site $W$ if their distance is one; $C_W$ denotes the supporting arc at $W$ of the unit disk intersection $K$. A single has one support; a junction has two. A selected position on an arc is a site of $F$ there. Pair names can denote distances.

By scan §1 there are $h$ pairs of opposed ordinary gaps between consecutive components in the active order; these are the ordinary jumps. Their bounding diameters are the facing edges. A jump is **occupied** when there are cuts across it, otherwise **vacant**. Independently it is **empty**, **retained**, **full** when zero, at least one, both of its active cross legs are units, respectively. An occupied jump is empty. All cuts belong to such jumps. Inside the two rows of each component the gaps between consecutive mates at a common pivot are **seams**; let $l=\sum (t_j-1)$ be their count, with $t_j$ the number of diameter edges in component $j$. Thus $|A|=2h+l$. Each change $XY$ or $YX$ of consecutive single steps in the diameter staircase gives a **turn** with three consecutive cells $(P,U),(Q,U),(Q,V)$ up to transpose. Its diagonal is $PV$. We count turns once per half-period, writing $w$ for their number and $u,\chi$ for the counts of diagonals at one and $d$. This is nonduplicative by the unique orientation of a nonedge in scan §3.

Write $v$ for the number of vacant jumps, $a$ for missing outer contacts on occupied jumps (four possible per jump), $f_{\rm tot}$ for the number of unit legs, $j$ for the number of selected ordinary junctions in $E$ and $\sigma$ for the number of selected junctions at the two extreme mates of a pivot. The latter require degree two by (S2). The ordinary cut staircases, one fewer cut than vertices per cut component, and the unit classification in scan §3 give
\[
 \begin{split}
         n&=2h+l+c+e+i_0,\\
    \mu(1)&=c+e+3(h-v)-\ell-a+f_{\rm tot}+j+\sigma+u.          \tag{2}
 \end{split}
\]
Indeed the only nonlisted unit pairs inside $\mathcal H$ are outer contacts, legs and diagonal units. The unit contacts at $E$ contribute $e+j+\sigma$ since all its partners are active, ordinary junctions at occupied jumps are themselves cut sites, and no other junctions are possible.

## 2. Counting the third rank

Give each active vertex $W$ the two slots toward its neighbors on $\mathcal H$: $W\to L$ can count $LM=d$ when $WM=1$. Assign as in scan §§2–3. Each slot has capacity one. We take out the $\chi$ diagonals at $d$ and all pairs internal to an ordinary jump (across its two closed lists including bounding actives). The remaining polygon pairs at $d$ take two slots, except a single outer slot suffices in the specified one-pass cases. Each $E$-to-$\mathcal H$ pair at $d$ uses one slot. Slots pointing into jumps are ordinary. Each turn owns precisely the two inward slots $Q\to P$ and $U\to V$; these are disjoint across turns. All other seam directions are outer.

Give a slot weight $\tau=+1$ for an $E$-active assignment or one-slot polygon assignment, $-1$ if unused and zero otherwise. Write $z_X=2-\deg_{d,B}(X)$ at $X\in E$ and $z=\sum_{X\in E}z_X$. These are nonnegative by M (5) on three $B$ targets, since a middle site has a unit partner seeing both other targets within one. The count of slot pairs plus pairs within $E$ is then
\[
                   2h+l+e+\tfrac12(\textstyle\sum\tau-z).
\]
Indeed count half for each used slot and half for each incidence from $E$ into $B$, and restore the missing half for each assignment of weight $+1$.

At each $I$ pin mark all intermediate targets on the short arc of its $d$-neighbors (width $\le\pi/2$ by $D\le\sqrt2d$). Let $m_A,m_E$ count marked sites in the indicated sets and $r_0$ mutual markings within $I$. As in Paths §2 a mark cannot be tight at a different $I$ pin, no cut site is marked and the number of pairs meeting $I$ is at most $2i_0+m_A+m_E+r_0$. These facts use only M (5) and the short-arc comparison. Let $\eta$ be the number of missing outer contacts below $d$, $\beta_*$ twice the number of simultaneous cut steps carrying a reciprocal, and $b$ the number of legs at $d$ for a given vacancy. The internal count from Paths (4), justified in ends §1, gives
\[
 \begin{split}
 \mu(d)\le{}& c-(h-v)+a+2h+l+e+2i_0+\chi+\sum_{\rm vac} b\\
       &+m_A+m_E+r_0-\eta-\beta_*+\tfrac12(\textstyle\sum\tau-z).
                                                                  \tag{3}
 \end{split}
\]

## 3. The doubled account

The required upper bound on twice the second line of (3) is
\[
     2(2v-f_{\rm tot}-\sum_{\rm vac} b-j)
                          +2l-2\sigma-2(u+\chi).                 \tag{4}
\]
Here are the separate accounts.

* The [ordinary-jump transfer](ends.md) gives the first term of (4), including the reciprocal terms, $E$ marks, active half-marks of single-edge components, and any additional saving needed at a terminal inward junction. It does not debit any selection reserve.
* Spend two units from each disjoint selection reserve of [turns §1](turns.md), giving $-2\sigma$.
* The $2l-2w$ outer slots each have budget one, including the doubled mark at a terminal leaf whose outer direction is unused. No intermediate leaf is marked. In particular there is no further assessment at a leaf for the number of windows near it.
* Each turn has budget $2-2\mathbf1_{PV\ge d}$, including the pivot mark halves. The total is $2w-2(u+\chi)$. Turns §§2–4 verify the budgets and every overlap. They use only the stated home-jump savings, single deficits or specific unused outer directions of intermediate leaves, each within its own budget.

This proves (4). Adding (2) and (3) cancels the contact terms, ordinary jump terms, $u+\chi$ and the selection count, giving (1). $\square$

The [reproduction checks](checks.md) include realizable local examples of both mixed high-valence overlaps. They are not a finite reduction, and neither priority nor external or formal verification is claimed.
