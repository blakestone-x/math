# Two nontrivial diameter trees with induced matching number two

Let $S$ consist of $n\ge5$ distinct points in the plane with largest three distinct distances $D>1$, $1$, $d$ after scaling. Denote their unordered multiplicities by $\mu$, put $N=\mu(1)$, and assume
\[
                      \delta=1-d^2\ \ge\ p=D^2-1 .
\]
The diameter graph has all sites as vertices and the diameter pairs as edges. Assume it is a forest with **exactly two nontrivial components** and induced matching number two. Thus no three disjoint diameter edges have just those edges on their six endpoints.

**Theorem.** At least two distinct lengths occur on at most $n$ pairs each. There is no restriction on the number of unit pairs between inactive sites.

One witness is $D$. If $N>n$ and the two components are not both single edges, the following more precise conclusions hold:

1. $N=n+1$. One component is a single edge, the other a path of length two or three. There is no site without a diameter or unit partner.
2. For the path of length two, $\mu(d)\le n$.
3. For the path of length three, the minimum is a second witness if a pivot is selected (defined below). Otherwise $\mu(d)\le n$ when a cut is present; without cuts $n=8$, and some other rank is allowed if the third is rich.

The distinction in item 3 is deliberate. We do not assert a literal third-rank theorem for every case. The two-single-edge case is covered already by [1980](https://github.com/blakestone-x/math/blob/e74b7da56784a9797d9f68046fd983fc1dde9ffc/Erdos-132-convex-lattice/two-diameters-lost-outer-contact-1980/closure.md). We therefore assume $N>n$ and at least one nonsingle-edge component from now on.

## 1. Saturation and the cyclic order

Use [2101, §§1–3](https://github.com/blakestone-x/math/blob/e9123b68d19f9dfb5bf0d502dd8354751122d693/Erdos-132-convex-lattice/high-deficit-forest-induced-budget-2101/theorem.md) and its [geometric lemma](../high-deficit-forest-induced-budget-2101/geometry.md). Denote the active sites (diameter endpoints) by $\mathcal A$, inactive sites having a unit partner by $\mathcal B$, and the remainder by $I$, with sizes $a,b,i$. A **cut** is a unit pair between inactive sites. Write $C$ for the cut participants, $E=\mathcal B\setminus C$ and $c=|C|,\ e=|E|$. The polygon $\mathcal H=\mathcal A\cup C$ is strictly convex in its hull order. An $E$ site has one or two active unit partners (its supports); the latter case is a junction on the intersection of the active unit disks. A pivot is **selected** when such an $E$ junction is supported by its two extreme diameter mates.

The two components each have induced matching number one, so their stripped path lengths $t$ are at most three. In 2101, (3), each component contributes at most $3+(t-2)_+$ to $N-b$, since there are no interior pivots. The excess over its $t+1+k$ active sites, where $k$ is the number of suppressed leaves, is at most one for $t=1$, otherwise $-k$. Since $N-b-a\ge i+1$, the only possibility is a single edge $AB$ with a path
\[
          P,U,Q \quad(t=2),\qquad\text{or}\qquad
          P,U,Q,V \quad(t=3).
\]
There are no suppressed leaves, $i=0$, $N=n+1$, and all unit allowances are tight. For $t=2$ the pivot $U$ cannot be selected: it would cost two terminal arms against its one junction. For $t=3$ the turn diagonal $PV$ must be unit (there is no loss available beyond the selected-arm debits).

**Selected case, $t=3$.** In this case the [short-seam minimum theorem, 2106, Theorem 1](https://github.com/blakestone-x/math/blob/7ae0ead15af2076c8516f727b1f456f18850e06d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md) applies: there are no two leaves with the same neighbor, $i=0$, and the selected junction supplies its short seam. We check $D<6/5$ here. Use the three unoriented diameter directions $AB,PU,QV$, cutting the angle circle of length $\pi$ into three gaps. For a gap $g$, orient the two vectors with angle $g$. Their sum has norm $2D\cos(g/2)$, at most the sum of the two cross distances obtained by exchanging heads. This is at most $2$ for a gap involving $AB$, and at most $D+1$ for the remaining gap. If $D\ge6/5$, the two former gaps are at least $2x$ each and the last is at least $2y$, with $x=\arccos(5/6), y=\arccos(11/12)$. But $\cos(2x)=7/18<\sqrt{23}/12=\sin y$ so $4x+2y>\pi$. This proves the required bound and settles the selected case.

There are now no selections. For brevity read $V=U$ when $t=2$ (a single position, not two). Up to orientation the order of $\mathcal H$ is
\[
               P,Q,\ Y,\ A,\ Z,\ U,[V],\ X,\ B,\ T,
\]
where $[V]$ is included only when $t=3$, and the letters $Y,Z,X,T$ stand for cut lists, possibly empty. This is the two-row order of 2101: the two ordinary jumps have closed opposing lists
\[
           \text{left: } A,Z,U;\ B,T,P,\qquad
           \text{right: } Q,Y,A;\ V,X,B .
\]
The complete unit description from equality in 2101 §2 is as follows. Subscripts $f,l$ denote first and last, possibly the same.

* A jump is **occupied** if the two cut lists are nonempty. They support a connected monotone cut staircase from first-first to last-last, with steps $(1,0),(0,1)$. All four bounding contacts occur: on the left $AT_f,UT_l,BZ_f,PZ_l$, on the right $QX_f,AX_l,VY_f,BY_l$. Its legs ($AP,BU$ on the left, $QB,VA$ on the right) are subunit. There is no $E$ junction across either gap.
* In a **vacancy** both lists are empty, both legs are unit, and exactly one $E$ junction occurs. Its supports are $A,U$ or $B,P$ on the left and $Q,A$ or $V,B$ on the right.

All other unit pairs apart from $PV$ in the three-edge path are $E$ singles with their one active partner. The full orders and lists above are used even when a cut list consists of just one site.

## 2. Which sites can support singles?

Let $R,S$ be diameter mates, and let $J$ be an $E$ single at $R$. If $K$ is any unit neighbor of $S$, then $JK\le d$, so $J$ and $K$ must lie strictly on the same side of $RS$. In fact for $R=(0,0), S=(D,0)$ put $J=(\cos u,\sin u)$, $K=(D-\cos v,\sin v)$. Here $|u|\le\arccos(D/2)$ by $JS\le1$, while $|v|\le\arccos(1/(2D))$ by $RK\le D$. The only property needed is $|u|,|v|<\pi/2$. If the signs were weakly opposite then
\[
 JK^2=D^2+2+2\cos(u+v)-2D(\cos u+\cos v)
      \ge (2-D)^2=1-p+2(D-1)^2>d^2 ,
\]
using $1-\cos(u+v)\le(1-\cos u)+(1-\cos v)$.

Also, if $S$ has another diameter mate $L$, the single $J$ must be on the $L$ side of $RS$. Indeed
\[
              2J\cdot L\ge |L|^2=2S\cdot L>0,
\]
and $J_x\le1<D$ forces $J_y L_y>0$.

* Neither $A$ nor $B$ supports a single, since the opposite endpoint has unit neighbors on both sides from the two ordinary jumps.
* A single at $P$ would have to lie on the $Q$ side of $PU$, whereas $U$ has the opposite-side unit neighbor $T_l$ or $B$. Reflection excludes $Q$ when $t=2$, or $V$ when $t=3$.
* When $t=3$, a single at $U$ is impossible since $P$ has unit neighbors $Z_l$ or $A$ on one side of $PU$, and $V$ on the other. Reflect to exclude a single at $Q$.

Thus the only remaining possible singles are at $U$ when $t=2$. The two estimates [with a cut](cuts.md) and [without a cut](vacant.md) complete the proof. $\square$

The [finite diagnostics](checks.md) test the two-sided flank lists and arithmetic only; they are not a Euclidean realization search.
