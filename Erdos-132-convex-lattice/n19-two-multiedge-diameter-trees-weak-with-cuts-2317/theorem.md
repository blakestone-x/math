# Two multiedge diameter trees with cuts: the weak gap at nineteen points

**Theorem.** Let nineteen distinct planar sites have exactly two nontrivial diameter components, both trees containing at least two edges. Normalize the second-largest distinct distance to one. Suppose there is at least one unit pair of diameter isolates (a **cut**). If
$$
                       m\ \ge\ w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
where $D$ is the diameter and $m$ is the minimum distance, then two distinct positive distances each occur on at most nineteen unordered pairs.

This includes equality, arbitrary hull size and arbitrary numbers of cuts and pendants. A component consisting of a single edge is **not** covered. We will use the **local seven-site theorem** in §1 of [2309](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md), not its forest corollary. In particular the argument below supplies the low slots when there are just two components and there are cuts.

## 1. Saturation on the original sites

Assume otherwise. The active sites $A$ are the $a$ diameter endpoints. The diameter has $a-2$ occurrences, so **every** other distance occurs on at least twenty pairs. Thus there are at most seven low distances (strictly below one), since nine nondiameter lengths would need at least 180 of the 171 pairs. The jumps to the next length from each rich low are at most a factor two by [1319](https://github.com/blakestone-x/math/blob/1571b6dc335357e692b0aa969e87805d664b5632/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md). Consequently all distances lie in a palette
$$
              0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,
             \qquad \lambda_{t+1}\le 2\lambda_t\quad(1\le t\le7).
$$
Prepend halvings if needed. Low lengths exist, for example between two mates of one pivot as seen below.

Among inactive sites, let $C$ be the endpoints of cuts, $E$ those with unit partners but no cut, and $I$ those without a unit partner. Write $c=|C|$, $i=|I|$. Each site of $E$ has one or two active supports (unit partners); write $j$ for the number with two, called doubles.

Use the original cut ledger of [1960](https://github.com/blakestone-x/math/blob/1571b6dc335357e692b0aa969e87805d664b5632/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md) §§1–2. A cut separates the active sites into two forward chains in their cyclic order. Every diameter and every disjoint unit pair crosses the cut. Thus **every pair within one active chain is low**. The diameter cells on the two chains are coordinatewise ordered by crossing; all indices occur. Each step advances the first coordinate, the second, or both by one. A simultaneous step separates the components, and another occurs at the wrap, interchanging the two coordinates. Call each such step a jump. Its two sides are gaps between successive active sites in the two advancing coordinates. Write $r\in\{1,2\}$ for the number of jumps occupied by cuts joining their opposite gaps and $g\ge r$ for the number of connected components in the cut graph on $C$.

Denote by $u$ the number of single steps repeating the previous step type within the two blocks. Let $k\ge0$ count the unused mark and arm slots in 1960: for active marks the slots are the two crossed legs per vacant jump and the opposite corner at each switch of single-step type, and for arms there are four possible first/last active-to-cut contacts per occupied jump. Both diameter components contain multiple edges. Therefore the unit multiplicity satisfies exactly
$$
                  \mu(1)-19=j+2r-g-i-2-u-k.                 \tag{1}
$$
This includes marks on any intermediate leaves and all inactive sites, whether or not they lie on the hull.

To bound $j$, intersect the closed unit disks of all actives to form $K$. It has interior by taking the midpoint of two inactive sites. By [2255](https://github.com/blakestone-x/math/blob/1571b6dc335357e692b0aa969e87805d664b5632/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2 there are no triple contacts; precisely the strict intermediate mates in diameter fans have no positive boundary arc. The remaining arcs are connected and occur in cyclic order of the centers: the reversed normal to an arc strictly exposes its center. A double must be a transition between two successive such arcs. Each pair gives at most one transition as there are more than two arcs.

For this geometric description only, set aside the intermediate mates. Each maximal run of like single steps advances through the mates of one pivot. Its strictly intermediate letters are leaves since their coordinate occurs just once, and deleting them merely shortens the run to one step. Both components still have at least three retained sites. The jump sides are unchanged, and the other gaps of the retained polygon are **seams** between two mates of the same pivot.

* For a seam the two mates are on the same side of any cut, opposite the pivot, and have span $l<1$. An actual double at the seam would be at distance
  $$
      \sqrt{D^2-l^2/4}-\sqrt{1-l^2/4}<w
  $$
  from the pivot: the other intersection on the perpendicular bisector is farther than one from it, and the displayed difference increases strictly with $l>0$ by rationalization. This contradicts $m\ge w$, including at equality.
* The two ends of any occupied jump side lie on opposite sides of a cut through that gap. The two unit edges of an $E$ double must both cross that cut; thus those ends cannot be its supports.

Only sides of vacant jumps remain, giving $j\le4-2r$. Substitution into (1) gives
$$
              1\le\mu(1)-19\le2-g-i-u-k\le1 .
$$
We conclude
$$
         g=r=1,\qquad i=u=k=0,\qquad j=2,\qquad\mu(1)=20.   \tag{2}
$$
In particular both sides of the sole vacant jump have **actual** doubles, both crossed legs and every switch are marked, and the original components are paths: with $u=0$ the single steps alternate. We have not inferred there is just one cut; an arbitrary connected cut graph was allowed.

## 2. A terminal reading with two components

If both paths have three vertices they are two stars, covered by [2215](https://github.com/blakestone-x/math/blob/1571b6dc335357e692b0aa969e87805d664b5632/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md). Otherwise choose a path with at least four vertices. Choose a cut at the occupied jump. Reverse cyclic orientation if necessary so the chosen path is first in the forward chains and ends at the vacant jump. Name the chains so the last single step of this path advances the first coordinate, exchanging the chains if needed. Since this path has at least three edges, its last two steps are unlike. Its last three cells and the next cell are
$$
                    (Z,V),\ (Z,R),\ (W,R),\ (N,S).
$$
Here $Z,W,N$ are consecutive in one forward chain and $V,R,S$ consecutive in the other. In particular the six distinct letters occur cyclically as $W,N,V,R,S,Z$ in strict convex position by the diameter disks. This description allows either orientation of the second path, even when that path has just three vertices. At the occupied wrap, reversing the chains together or exchanging the chains only changes the names of the two advancing coordinates; the displayed jump is the vacant one.

All fifteen active pairs on these letters have the following exact statuses:
$$
 \begin{array}{c|l}
 D& WR,\ RZ,\ ZV,\ NS\\
 1& WV,\ WS,\ NR\\
 \text{low}& WN,\ RS,\ WZ,\ VR,\ ZN,\ VS,\ ZS,\ VN .
 \end{array}
$$
The diameter entries are the four cells; $WV$ is the switch mark and $WS,NR$ are the two full legs. The first six low entries lie within chains of the cut at the **other** jump, so none can be a unit or diameter. For the last two, use the strict diagonal-sum inequality in the indicated quadrilaterals:
$$
 \begin{aligned}
       WR+ZS &< WS+RZ=1+D && (W,R,S,Z),\\
       WR+VN &< WV+NR=2   && (W,N,V,R).
 \end{aligned}
$$
Thus $ZS<1$ and $VN<2-D<1$. This also rules out any suspicion of extra cross-block marks at the wrap without a three-component assumption.

Take $X$ to be the double on $WN$, or instead the double on $RS$. These are the two modes of the local theorem of [2309](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md). In the first mode $XW=XN=1$, in the second $XR=XS=1$, and the other four distances from $X$ to the six letters are all low: $X$ is inactive with exactly the two specified active supports. Each mode therefore supplies the exact seven-site hypotheses. The other **twelve** sites are the $a-6$ remaining actives and $19-a-1$ remaining isolates, including the other double and all cut endpoints. Their distances need only lie in the original palette, which already includes both upper ranks. In particular there is no deletion to create a mutually low set of auxiliaries and no restriction on possible diameters among them. The local theorem excludes either mode, proving the assertion. $\square$

## 3. Reproduction

The proof above is an analytical reduction to the computer-assisted local result of 2309. [verify.py](verify.py) is an additional discrete check. It tests the original saturation inequalities, then all ordered path sizes $p\ge4,\ q\ge3,\ p+q\le15$ (two cut ends and two different doubles are required outside the active set), with both starting steps in each path. In each diagram it recovers all possible marks by testing every cross-chain pair against every disjoint noncrossing diameter. It checks the six-letter order and all fifteen statuses, including both choices of the vacant side, for 180 diagrams and 360 readings. Run **python3 -IB verify.py** with assertions and compare [replay.txt](replay.txt). The local interval computation itself is not repeated in this diagnostic.
