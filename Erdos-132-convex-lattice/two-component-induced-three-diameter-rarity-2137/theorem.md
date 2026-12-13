# Two nontrivial diameter trees with induced matching number three

Let $S$ be $n\ge5$ distinct planar sites with the three largest distinct distances $D>1$, $1$, $d$ in decreasing order after scaling. Put
\[
    p=D^2-1,\qquad \delta=1-d^2,\qquad N=\mu(1),
\]
where $\mu$ counts unordered pairs at the indicated length. Call a realized length **rare** when its multiplicity is at most $n$.

**Theorem.** Assume $\delta\ge p$ and that the diameter graph is a forest with exactly two nontrivial components and induced matching number $\rho=3$. Then there are at least two different rare lengths. Arbitrary isolated sites and arbitrary unit pairs between them are allowed.

The witnesses need not be the top three lengths: we use the minimum in one branch and a length-count argument in another. The proof consists of this reduction and its three branches: the selected case with full support below, the [saturated path estimates](paths.md), and the [one unsupported site](pin.md). No unrestricted statement about odd cycles or low deficit is made.

The diameter is rare, so we may assume $N>n$. Use [2101](https://github.com/blakestone-x/math/blob/e9123b68d19f9dfb5bf0d502dd8354751122d693/Erdos-132-convex-lattice/high-deficit-forest-induced-budget-2101/theorem.md), including [its consequences I](../high-deficit-forest-induced-budget-2101/consequences.md), with the following notation.

* $\mathcal A$ consists of the active sites (diameter endpoints); $\mathcal B$ of the inactive sites having a unit partner; $I$ of all remaining sites. A **cut** is a unit pair between inactive sites. Let $C$ be their participants, $E=\mathcal B\setminus C$, $\mathcal H=\mathcal A\cup C$. Lowercase letters denote sizes.
* Strip each component to a path $v_0,\ldots,v_t$ by suppressing intermediate leaves of the pivots as in 2101, §1. Let $k$ count those leaves, so the component has $a_j=t+1+k$ active sites. Nothing is deleted in counting distances. A **selection** at a pivot means a junction site in $E$ supported at unit distance by the pivot's two extreme mates. By 2101, only degree-two pivots can be selected. Write $L$ for the number of interior selection paths without loose ends from 2101, §3.

## 1. Exhausting the component types

Here is the **exhaustive branch table**, retaining necessary profiles only, not claiming realizability. An entry $t+j$ in the large column denotes stripped length $t$ with **one suppressed leaf at pivot $j$**, up to reversing that path. Otherwise there is no suppressed leaf. A digit string in the selection columns lists selected pivot indices; $-$ denotes none.

| Small | Large | Small selections | Large selections | $i$ | Branch |
|---|---|---|---|---|---|
| 1 | 4, 5 or 6 | $-$ | $-$ | 0 | 1 |
| 1 | 4 | $-$ | 2 | 0 or 1 | 2 or 3 |
| 1 | $4+1$ | $-$ | 2 | 0 | 2 |
| 1 | 5 | $-$ | 2 or 3 | 0 | 2 |
| 1 | $5+2$ | $-$ | 3 or 13 | 0 | 2 |
| 1 | 6 | $-$ | 2, 4, 14, 24 or 25 | 0 | 2 |
| 2 | 4 | $-$ | 2 | 0 | 2 |
| 3 | 4 | $-$, 1 or 2 | 2 | 0 | 2 |

The component induced matching numbers sum to three and are positive, so they are one and two. Call the components small and large in that order. A component of induced number $r$ has $t\le3r$ by taking every third path edge. For $t\le3$ the induced number is one even with the suppressed leaves: all edges meet a single center or two adjacent centers (or there is just one edge). Thus the small component has $t=1,2,3$ and the large one $t=4,5,6$.

The allowances $R_j$ of 2101 give
\[
 i+1\le N-b-a\le (R_{\rm small}-a_{\rm small})+(R_{\rm large}-a_{\rm large}).
\]
The small excess is $1$ for a single edge, $-k$ otherwise. The large excess is $L-k$, with $0\le L\le1$ by the $L+1$ induced edges in 2101. If this excess is one, the large component is necessarily a plain four-edge path with its central pivot selected: indeed $k=0,\ L=1$, and 2101 consequences I gives $t=2+2L+3m$ and $L+1+m\le2$ in its positive-excess case. Here $m$ counts selection links, hence $m=0$ and the sole interior selection is index 2. Neither adjacent index can be selected.

It follows that the following tests cover every possibility, with no need to assume that the surviving profiles have Euclidean realizations:

1. **No selections.** The small component is a single edge, the large one a plain path of length $4,5$ or $6$. We have $i=0$ and all unit allowances are tight.
2. **Selections, $i=0$.** If the small component is not a single edge, it has no suppressed leaf and the large component has excess one. If the small component is a single edge, the large one has at most one suppressed leaf, and any such leaf forces $L=k=1$ and tight allowances. We treat all admissible selections here simultaneously, including terminal selections; we need not assume that every turn is unit in this case.
3. **$i>0$.** Necessarily $i=1$, the components are a single edge and the selected four-edge path just described, and all unit allowances are tight.

In cases 1 and 3 there is no terminal selection and no blocked turn: the central index 2 of a four-edge path is not an endpoint of either turn diagonal. Hence **all** turn diagonals are unit and each of the two ordinary jumps has its full allowance from 2101, §2. In particular $N=n+1$ in these two cases. Their detailed common estimates are given in [paths.md](paths.md).


For clarity, the finite refinement to the displayed selection strings can be reproduced as follows. The preceding bounds leave no suppressed leaf in the small component, and at most one in the large. On each path of length $t$ and extra-pivot set $K$ (empty or a singleton) take all subsets $J\subseteq\{1,\ldots,t-1\}\setminus K$ without consecutive indices. Exclude a large graph containing three induced edges, tested simply by all triples of edges of that path with its possible leaf. For a choice $J$ count
\[
 M=\#\{1\le j\le t-2:\ (j\notin K,\ j-1\in J)\ \text{or}\ 
                         (j+1\notin K,\ j+2\in J)\}.
\]
These are precisely the blocked turns of 2101 §1, counted once even if both diagonal endpoints are selected. Put
\[
     z=\mathbf1_{t=1}-|K|+|J|-\mathbf1_{1\in J}-\mathbf1_{t-1\in J}-M .
\]
This is the component excess in 2101 (3), including two arm debits for $t=2$ if selected. Keep $0\le i\le z_{\rm small}+z_{\rm large}-1$. This gives exactly the displayed rows (see [diagnostics](checks.md)). The arguments below use only the coarser three-way split above; all omitted combinations violate the indicated necessary tests.

## 2. Selections with $i=0$: the minimum witness

Use [2106, Theorem 1](https://github.com/blakestone-x/math/blob/7ae0ead15af2076c8516f727b1f456f18850e06d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md). A selection supplies the short seam in that theorem. We verify both remaining geometric conditions.

**Scale.** Take the first and third stripped path edges of the large component and any diameter from the other component. The three pairwise crossing segments give three distinct directions modulo $\pi$. For each gap $g$ between successive directions orient the two diameter vectors at angle $g$. Their sum has norm $2D\cos(g/2)$, bounded by the sum of the lengths obtained by exchanging heads. This is at most two between components, and at most $D+1$ for the two path diameters (there is at most one additional diameter among the four endpoints in a forest). For $D\ge6/5$ the gap sum would be at least
\[
               4\arccos(5/6)+2\arccos(11/12)>\pi
\]
since $7/18<\sqrt{23}/12$. Thus $D<6/5<5/4$.

**Sibling test.** Suppose leaves $X,Y$ share a mate $U$. If a site $W$ has
\[
                     WX=1,\qquad WY\le d,\qquad WU\le1 ,
\]
then
\[
                y=XY>w_*=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
Indeed $w_*<\sqrt p$ by rationalization. With $X=(-y/2,0),Y=(y/2,0),U=(0,G)$ and $G>0$, if $y\le w_*$ then $G=\sqrt{D^2-y^2/4}>1$. Subtracting distances gives
\[
                 W_x\ge p/(2y)\ge p/(2w_*)>\sqrt3/2.
\]
But then $WX=1$ requires $W_y<1/2$, while $WU\le1$ requires $W_y>1/2$.

There are only two ways to have sibling leaves in the reduction.

* The small component is a two-edge path. The large component is the plain central-selected four-edge path. The small center cannot be selected: that would lose both terminal arms for one junction, costing a unit of slack which is unavailable. Thus all arms are fully marked. At either end of the small path the extreme leaf $X$ has a unit contact $W$, the corresponding bounding cut site in an occupation or the opposite active leg endpoint in a vacancy. The other leaf $Y$ is not a unit partner of $W$: in an occupation only the facing active contacts are possible, and in a vacancy the two leaves face different terminal edges of the large component. The mate $U$ is within one of $W$ by inactivity or distinct components.
* The large component has one suppressed leaf at a terminal pivot. (One suppressed leaf at an interior pivot gives no siblings.) The small component is a single edge, and the terminal pivot in question has degree three so cannot be selected. The adjacent ordinary jump has no selected arm on either side and must realize its full allowance. The extreme leaf $X$ again has its bounding contact $W$. The suppressed leaf $Y$ cannot have that contact: it is not a facing leaf on the jump, and $W$ is a cut site or an endpoint of the other component. Again $WU\le1$.

Here “full allowance” follows from equality in the component bounds: the losses in [2101, (3)](../high-deficit-forest-induced-budget-2101/theorem.md) are charged separately on each jump and turn before the upper bound by $L$. A further loss on an uncharged jump cannot be recovered elsewhere. These arguments check $y>w_*$ for every pair of sibling leaves. Therefore 2106 gives rarity of the minimum, as required in case 2. $\square$
