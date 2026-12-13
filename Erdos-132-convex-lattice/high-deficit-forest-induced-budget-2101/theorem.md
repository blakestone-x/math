# A second-distance budget in terms of an induced diameter matching

Let $S$ be a finite set of distinct planar sites whose largest three distinct distances in decreasing order are $D>1$, $1$, $d$. Write
\[
  p=D^2-1,\qquad \delta=1-d^2,\qquad N=\mu(1)
\]
where $\mu$ counts unordered pairs. A site is **active** if incident to a diameter. Write $A$ for the active sites, $B$ for the nonactive sites with at least one unit neighbor anywhere, and $I$ for the remaining sites. Put $a=|A|$, $b=|B|$, $i=|I|$, $n=a+b+i$. Let $\rho$ be the **induced matching number** of the diameter graph: the maximum number of disjoint diameter edges whose endpoints span no further diameter edges.

**Theorem.** If the diameter graph is a forest and $\delta\ge p$, then
\[
                        \boxed{N-b\le4\rho}.                     \tag{1}
\]
In particular, if $N>n$ then $W=a+i\le4\rho-1$.

This bounds the second-rank **population**, not the number of different lengths. It applies to any number of nontrivial tree components, in particular to one tree, and arbitrary isolated sites. There is no restriction on the number of unit pairs not touching $A$ (cuts). The [unrestricted matching budget, 1964](https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md) gives $N-b\le5\nu$ with the **ordinary** matching number $\nu$, without the forest or deficit assumptions. We make no claim of optimality of (1). In particular the equality $\delta=p$ is included, but we make no claim for $\delta<p$ or for cycles.

The proof uses an [elementary geometric lemma](geometry.md). The [consequences](consequences.md) concerning rare distances are separate; no two- or three-rank rarity theorem is an input to (1).

## 1. The stripped paths

Use the active staircase of [1964, §§1,3](../diameter-matching-support-budget-1964/theorem.md); we recall the needed details. The active sites are strictly exposed by diameter disks and disjoint diameters cross by the strict diagonal-sum inequality. For $a\ge3$ label the active vertices in cyclic order and list all directed diameters as $(x,y)$, $x<y<x+a$, with simultaneous translates, in lexicographic order. The second coordinate cannot fall, by crossing. Since every integer occurs in both coordinates, the steps are
\[
                      X=(1,0),\quad Y=(0,1),\quad Z=(1,1).
\]
The shift $(x,y)\mapsto(y,x+a)$ preserves order and squares to a full period, so exchanges the two halves of the period and interchanges $X,Y$. Count steps in a half-period. There are $h$ steps $Z$, where $h$ is the number of nontrivial components: the sum of the coordinate increments is $a$, while the number of entries is $a-h$. Begin just after a $Z$ step at $(x_0,y_0)$; the last entry is $(y_0-1,x_0+a-1)$. Thus the two coordinate rows are disjoint. Every single step attaches a new vertex to its predecessor's opposite site, and every $Z$ begins a new component. We call a $Z$ an **ordinary jump**; it carries two opposed gaps in the active order. A single step carries one gap, between consecutive diameter mates of a common pivot.

Suppress all **intermediate** mates strictly between the two extreme mates of each pivot of degree at least two. Every such site is a leaf: the cell of its changing coordinate is surrounded by two identical single steps and has no further entry. The opposite extreme mates survive. Each component becomes a path
\[
                             v_0,\ldots,v_t
\]
on the retained vertices, with $t\ge1$ its stripped length in edges. When $t\ge2$ its pivots are precisely $v_1,\ldots,v_{t-1}$; its original extra sites are leaves at these pivots. Each run of identical single steps in the full list is one pivot, and the runs occur in path order. At a change between runs (a **turn**) the three cells are
\[
                       (P,U),(Q,U),(Q,V)
\]
up to transpose. The only candidate active unit contributed by this turn is its **diagonal** $PV$. At the turn from $v_j$ to $v_{j+1}$, $1\le j\le t-2$, this has endpoints
* $v_{j-1}$ if $v_j$ has degree two, and an intermediate leaf there otherwise;
* $v_{j+2}$ if $v_{j+1}$ has degree two, and an intermediate leaf there otherwise.

Indeed these endpoints are the last mate before $v_{j+1}$ and first mate after $v_j$ in the respective runs. Each ordinary jump $(P,U)\to(Q,V)$ has candidates $PV,UQ$, its **legs**. These are all active unit candidates. This is the active mark argument of [1964 §2](../diameter-matching-support-budget-1964/theorem.md): orient the nonedge with its row preceding its column; an intervening entry forces both opposite diagonals to be diameters, so there is at most one, and the step word is $Z$ or $XY$ ($YX$ after the flip). In particular there are $(t-2)_+$ turn candidates per component. No vertex is removed from any rank count.

We set aside two small connected cases. In both we will use the stronger estimate $N-b\le3$.

* If $a=2$, apply the elementary count of [1930 §1](../unique-diameter-two-rare-distances-1930/theorem.md) after discarding $I$, which does not change $N$ or the diameter. Without cuts there are at most two doubles on the two unit circles; with cuts the two ordered lists allow at most four contacts to active sites and at most $|C|-1$ cuts on their participating sites $C$, while every other $B$ site accounts for only one unit. These counts do not require a minimum number of points.
* If $h=1,t=2$, the original graph is a star with center $U$ and at least two leaves. In the ordered minor fan arc only the extreme leaf pair $P,Q$ could be a unit. Without cuts the remaining excess over $b$ consists of doubles on the three retained centers, by [geometry §1](geometry.md). If the seam double on $P,Q$ is absent there are at most two. If present, any unit contact at $U$ must be strictly between its two mate rays by (5) of that proof. A double on $U$ and one extreme leaf is impossible: its angle from the corresponding mate ray is $\arccos(D/2)$, strictly greater than $\angle PUQ\le2\arcsin(1/(2D))$ since $D^2(2-D)>1$ for $1<D<\sqrt2$. With cuts the center and all leaves lie on opposite sides of each cut by the half-lens test. There is no active unit and no double off the cuts using the center and a leaf. The unique ordinary jump has two gaps from the center to the extreme leaves. At most four unit contacts from cut sites to active sites are possible by §2, and there is at least one cut component. If a double sits on the seam, both cut contacts to $U$ are unavailable by (5) of the geometric proof. Thus the contribution is at most $\max(4-1,2-1+1)=3$.

## 2. The unit ledger

For the remaining cases each ordinary jump $(P,U)\to(Q,V)$ has four different vertices in cyclic order $P,Q,U,V$ with $PU=QV=D$. Its two legs are not diameter edges. For different components this is immediate. For a single component $t\ge3$, the facing edges are the two terminal edges. When $t=3$ the middle diameter is one **side** of this jump (not a leg), since the single steps after suppression alternate and the next copy is transposed. For $t\ge4$ there are no additional diameters on the four vertices.

Write $C$ for the participating sites of cuts and $E=B\setminus C$. All sites in $B$ have eccentricity one. A cut crosses every disjoint unit and diameter in both relative interiors: putting its ends at $(\pm1/2,0)$, all other abscissas are strictly between theirs. On the same closed side, reflected to $y\ge0$, points $(x,y),(z,w)$ with $y\ge w$ have squared distance strictly below $(|x|+1/2)^2+y^2\le1$. Consequently every cut joins the two gaps of a single ordinary jump; it cannot separate consecutive mates of one pivot, and crossing all diameters fixes the opposing gap. More explicitly, the cut ends and all active sites are strict hull vertices by the enclosing disks. An inactive hull vertex between active $P,Q$ with a jump $(P,U)\to(Q,V)$ can have a unit edge to a hull vertex only in the closed opposite interval from $U$ to $V$: an end outside would give a noncrossing disjoint diameter, forcing a diameter through the inactive site by strict diagonal sums. This argument includes single steps with $U=V$.

On an occupied ordinary jump write the cyclic order as
\[
             P,X_1,\ldots,X_s,Q,\ldots,U,Y_1,\ldots,Y_r,V,\ldots
\]
where only the participating cut sites are inserted. Cut cells $(i,j)$ increase coordinatewise by crossing and exhaust both indices. The steps are single or simultaneous, so each component on its participating sites is a tree. The numbers of cuts on all occupied jumps sum to $|C|$ minus the total number of these components. The only possible unit contacts to active sites are
\[
                         UX_1,\ VX_s,\ PY_1,\ QY_r,              \tag{2}
\]
since the hull test restricts to the two bounding sites and any contact except the indicated extreme would miss a disjoint cut. Both active legs are forbidden by the same-side test. The four-contact and tree bounds used in §1 also hold in a star: the two lists are on the sides of the center, the opposite bounding contacts are still at their respective extremes. If a bounding site occurs on both sides this is at worst an overcount.

A seam is the compressed gap between the two extreme mates of one pivot. By [geometry §1](geometry.md) each $E$ site has one or two active contacts, and doubles are distinct junctions of consecutive retained centers. Thus they use seams or ordinary gaps. At an occupied pair no $E$ site can be a double across either gap: its two unit partners would straddle a cut, but both must be strictly opposite to it across that line. At a vacant pair at most **one** of the two possible ordinary junctions can occur in $E$ by [geometry §2](geometry.md).

Call a pivot **selected** if its seam junction is such an $E$ double. By the geometric lemma only degree-two pivots can be selected, no consecutive pivots of a path are selected, and no selected pivot can have a unit contact to an active site or to $C$. Moreover a selected pivot cannot support an ordinary $E$ junction at its terminal arm.

Here is the resulting ordinary allowance in $N-b$. A vacant jump gives at most three units (two legs and one double). An occupied jump gives at most three as well (four contacts less at least one component); $E$ and $C$ sites have already had their basic one subtracted. From this allowance subtract **one per selected terminal arm** bordering the jump. An arm here means the facing diameter with a selected pivot endpoint. It contributes at most one such pivot, since it has a leaf endpoint. For $t=2$ the two arms of the star are counted separately.
* At an occupied jump the indicated contact in (2) is absent for each arm; these positions are distinct.
* At a vacant jump each such arm forbids the leg at its selected endpoint. If the two arms forbid the same leg, say $PV$, the junctions on both $PQ$ and $UV$ are also unavailable, since each would use one of $P,V$. Thus the lost double pays the **second** unit in this case. No loss is charged twice.

Let $\sigma$ be the number of selected pivots and $T$ the total selected-arm count. Let $M$ count turns whose diagonal has a selected endpoint. These diagonals cannot be unit. The allowances give
\[
        N-b\ \le\ 3h+\sum_j(t_j-2)_+ +\sigma-T-M .              \tag{3}
\]

## 3. Paying the interior selections by an induced matching

In one component write $\rho_j$ for its induced matching number. The path itself gives $t\le3\rho_j$, by choosing every third edge starting with the first. The contributions of $t=1,2$ to (3) are at most three, since for $t=2$ any selected pivot paid for both its arms. Assume henceforth $t\ge3$.

The selected pivots at positions $1,t-1$ already paid one arm each. On the **interior** selected positions $i=2,\ldots,t-2$, draw one link for each turn diagonal joining two of them and a loose end for each turn diagonal from them to any other site. Each link or loose end is a separate blocked turn. By §1 links join positions differing by exactly three, so the link graph is a union of paths, allowing isolated vertices. The number of interior selections minus the number of these blocked turns is at most the number $L$ of components having no loose end. This bounds the component's contribution to $\sigma-T-M$ by $L$ even if there are additional blocked turns.

Let $r,s$ be the least and greatest indices of a path without loose ends. Both $v_{r-1}$ and $v_{s+1}$ have **pendant neighbors** in the original graph. At $r=2$ use $v_0$; at $r>2$ the turn between pivots $v_{r-2},v_{r-1}$ would have a diagonal ending at $v_r$ if $v_{r-1}$ had degree two, giving a loose end or a link to an earlier selection in the same path. Its degree is therefore at least three, giving an intermediate leaf. Reflect at $s$.

If $L>0$, take the pendant edge at the predecessor of the first selection of each of these $L$ paths, and the pendant edge at the successor of the largest such selection overall. The chosen centers are distinct and pairwise nonadjacent: the first indices differ by at least two since consecutive selections are forbidden, and the last successor is at least two steps past every chosen predecessor. Their leaves have no other incident edge. This is an induced matching of size $L+1$. When $L=0$ the inequality $L+1\le\rho_j$ is automatic. Hence the contribution of this component to (3) is at most
\[
                     3+(t-2)+L \le 3\rho_j+\rho_j .
\]
Summing over independent components proves (1). $\square$

The [diagnostics](checks.md) are supplementary and not an exhaustive search for planar realizations.
