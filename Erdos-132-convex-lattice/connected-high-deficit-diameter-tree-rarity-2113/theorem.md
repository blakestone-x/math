# Third-rank rarity for a connected active diameter tree at high deficit

Let $S$ be a finite set of $n$ distinct points in the Euclidean plane with largest three distinct distances $D>1$, $1$, $d$ in decreasing order, after scaling. Write $\mu$ for the unordered multiplicities, $N=\mu(1)$,
\[
              p=D^2-1,\qquad \delta=1-d^2.
\]
The **active** sites are the endpoints of diameter pairs. Assume their diameter graph is **one tree**; all other sites are isolated in the diameter graph, with no restriction on unit pairs. Write $\rho$ for the maximum number of disjoint diameter edges whose endpoints span just those edges.

**Theorem A.** Suppose the tree has at least two edges, $\rho\le3$, $\delta\ge p$ and $N>n$. Then
\[
                     N=n+1,\qquad \mu(d)\le n .
\]
The proof is this file and [the geometric and slot estimates](slots.md). Neither the case of just one edge nor the case $\rho\ge4$ is an input. A separate [one-edge proof](single.md) gives the same conclusion with exactly one diameter. The [corollaries](corollary.md) distinguish the resulting all-$\rho$ statement from the independent two-rare-length route.

This is a fixed class of diameter graphs and lengths, not the unrestricted Erdős–Pach problem. In particular a connected active tree does not include two nontrivial components, or an odd cycle. No Euclidean existence claim is made for the necessary profiles below.

## 1. Three surviving profiles

We use the [induced budget, 2101](https://github.com/blakestone-x/math/blob/e9123b68d19f9dfb5bf0d502dd8354751122d693/Erdos-132-convex-lattice/high-deficit-forest-induced-budget-2101/theorem.md), its [geometric lemma](../high-deficit-forest-induced-budget-2101/geometry.md) and [consequences, part I](../high-deficit-forest-induced-budget-2101/consequences.md). Briefly, $A$ is the active set. Let $B$ consist of inactive sites with a unit partner; $C\subset B$ consists of those in unit pairs of two inactive sites (**cuts**); $E=B\setminus C$; $I=S\setminus(A\cup B)$. Use lower-case letters for sizes. The active tree strips to a path $v_0,\ldots,v_t$ by suppressing each intermediate leaf between the extreme diameter mates of a pivot. There are $k$ suppressed leaves; $a=t+1+k$. This describes the geometry, not a deletion from the set being counted. A pivot is **selected** when the junction supported at unit distance by its two extreme mates is an actual $E$ site. It must have degree two; consecutive pivots cannot both be selected.

For $t=2$ the bound $N-b\le3\le a$ is impossible. For $t\ge3$, 2101 gives $N-b\le t+1+L\le a+1$, where $L$ counts the interior selection paths with no loose end in its §3. Thus $i=0$, $N=n+1$ and $L=k+1$. The equality argument in part I of its consequences shows that
\[
            L\ge1,\quad t=2+2L+3m,\quad L+1+m\le\rho\le3.
\]
Here the $L$ selection paths begin at index 2 and finish at $t-2$ overall. Within a path successive selections differ by three, with $m$ links in total; between paths they differ by two, with one intermediate leaf at the intervening pivot. The only possibilities are therefore:
   
| Name | $(L,m)$ | Stripped path in diameter order | Extra edge | Selected indices |
|---|---|---|---|---|
| 4 | $(1,0)$ | $P,U,Q,T,R$ | none | $2$ |
| 6 | $(2,0)$ | $P,U,Q,V,Z,T,R$ | $VW$ | $2,4$ |
| 7 | $(1,1)$ | $P,U,Q,V,W,Z,R,T$ | none | $2,5$ |

In profile 6 the suppressed leaf is $W$, between $Q,Z$ on the diameter circle of $V$. In profile 7 the two selections block the **same** turn $QZ$. In every row the other pivots are excluded by degree or adjacency to a selection. Equality holds in every unit allowance in 2101 (3). Thus **all unblocked turn diagonals are unit**: $PT,UR$ in 4; $PV,UW,VR,TW$ in 6 and 7. The diagonal $QZ$ in 7 has length at most $d$; allow one extra pair $\chi=\mathbf1_{QZ=d}$ there, and put $\chi=0$ elsewhere.

## 2. The ordinary pair of gaps

Up to orientation, the cyclic orders of the strictly exposed polygon $\mathcal H=A\cup C$ are
\[
\begin{array}{c|l}
4 & P,Q,R,\ X,\ U,T,\ Y\\
6 & P,Q,W,Z,R,\ X,\ U,V,T,\ Y\\
7 & P,Q,W,R,\ X,\ U,V,Z,T,\ Y .
\end{array}
\]
These are the even-index row followed by the odd-index row, with $W$ reinserted in 6. The two lists $X,Y$ occur only in the ordinary gaps, since each cut must cross every diameter. Denote the opposed closed lists by
\[
                        R,X,U;\qquad T,Y,P .
\]
The facing diameters are $RT,PU$. A pair across the two closed lists is called **internal** below.

* If the jump is **occupied**, $X=X_1,\ldots,X_s$, $Y=Y_1,\ldots,Y_r$, $s,r\ge1$, $c=s+r$. Saturating 2101 §2 requires a connected monotone unit staircase of cut cells from $(1,1)$ to $(s,r)$ with only steps $(1,0),(0,1)$, and all four contacts
\[
                         TX_1,\ PX_s,\ RY_1,\ UY_r                 \tag{1}
\]
are unit. Both legs $PR,UT$ are subunit. There is no ordinary $E$ junction.
* If it is **vacant**, both lists are empty and equality requires both $PR,UT$ unit and one ordinary $E$ junction. There is no internal $d$-pair.

In both cases there are no other units within $\mathcal H$ besides those specified. All sides of $\mathcal H$ have length $\le d$ once profile 4's vacancy is excluded in [the scale argument](slots.md#1-scale). Indeed no side in the displayed orders is an allowed unit or diameter in those cases. The same is true after suppressing $W$ in profile 6.

## 3. The count

By [the slot estimates](slots.md), internal $d$-pairs number at most $c-\varepsilon$, where $\varepsilon=1$ for an occupied jump with $c\ge3$, otherwise zero. Profile 4 always has $\varepsilon=1$.

Each active site has two directed slots toward its two neighbors on $\mathcal H$. A slot $L\to M$ can count $MY=d$ if $LY=1$. Each slot is used at most once. The following rules are proved in the companion file.

* Noninternal $\mathcal H$ pairs at $d$ other than the reserved $\chi$ use one or two slots. Every $E$-to-$\mathcal H$ pair at $d$ uses one slot.
* Give weight $+1$ to a one-slot polygon use or an $E$-to-active use, $-1$ to an unused slot, zero otherwise. The sum of weights satisfies
\[
                    \sum\tau\le
       \begin{cases}
          2 & (4),\\
          0 & (6),\\
         -2 & (7).
       \end{cases}                                                \tag{2}
\]
* Each site in $E$ has at most two $d$-neighbors in $B=C\cup E$.

Hence, counting half for each used slot and each incidence at $E$ into $B$, and restoring half for each use of weight $+1$,
\[
                 \mu(d)\le c-\varepsilon+\chi+
                               a+e+\tfrac12\sum\tau
                          \le n .
\]
Here $\varepsilon=1$ pays the possible additional unit in profile 4; $\chi\le1$ is absorbed by the negative allowance in 7. The suppressed leaf has been included throughout. This proves Theorem A. $\square$

The [finite checks](checks.md) exhaust necessary short profiles and replay the flank tables on sample staircases. The argument for arbitrary staircase lengths is analytic.
