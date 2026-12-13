# A component identity for unit cuts and diameter forests

Let $S$ be $n$ distinct planar sites of diameter $D>1$, with second-largest distinct distance one. Let $N$ count unordered unit pairs. The **active** sites $A$ are the $a\ge3$ diameter endpoints. The other sites $F=S\setminus A$ are partitioned as follows:

* $C$ consists of the endpoints of **cuts**, meaning unit pairs within $F$;
* $E$ consists of the remaining sites of $F$ with a unit neighbor;
* $I$ consists of the sites with neither a diameter nor a unit neighbor.

Assume there is at least one cut. Write $c=|C|$, $i=|I|$. Let $g$ be the number of connected components of the cut graph on $C$, and $j$ the number of sites of $E$ with two active unit neighbors.

We refine the [second-distance occupancy deficit](../second-distance-occupancy-defect-1867/theorem.md) by retaining the actual cut components and boundary contacts. In particular the inactive count here includes **every** site unsupported by either of the top two lengths, whether a hull vertex or not. Shared diameter endpoints are allowed.

## Parameters and result

Use the cyclic diameter word of the linked proof. Briefly, in the lifted cyclic order on $A$ take the list of all oriented diameters $(x,y)$ with $x<y<x+a$, in lexicographic order. Coordinates are indices of sites, read modulo $a$ when naming a site. Translation by $(a,a)$ gives a full period. The half-period sends $(x,y)$ to $(y,x+a)$. The steps are
$$
 X=(1,0),\qquad Y=(0,1),\qquad B=(1,1).
$$
At a half-period seam the two single-step symbols interchange. All incidence counts below use the actual lifted list, not an unmodified repetition of half the word.

* Let $s$ count $B$-steps per half-period. These are the separators of the diameter components. Let $b$ count the components containing at least two diameter edges. Let $u$ count single steps immediately preceded by the **same** single step, per half-period. These are the straight-step defects.
* A $B$-step gives two open gaps between its consecutive active first coordinates and its consecutive active second coordinates. It is *occupied* if a cut joins these gaps. Let $q$ count occupied steps per half-period.
* Define $k_A$ as the number of unused active slots: two cross legs at every unoccupied $B$-step, and one candidate corner at every switch between unlike consecutive single steps per half-period. At a $B$-step $(x,y)\to(x+1,y+1)$ the legs are $(x,y+1),(x+1,y)$. At a switch the corner is the fourth cell of the unit grid square containing the three consecutive diameter cells. The formal slot count is used: a coincident end, nonunit pair or other ineligible corner spends no unit pair and leaves its slot unused. Equivalently, with $e$ actual active unit pairs,
$$
              k_A=a-b-u-2q-e.
$$
* At each occupied step list the cut endpoints in its two gaps in forward order. There are four outer slots: the first on either list with the start of the **other** gap, the last on either list with the end of the **other** gap. Count each such pair missing at length one in $k_C$. A singleton list supplies both extremes. Put $k=k_A+k_C$.

**Theorem.** The diameter graph on $A$ is a forest with $s$ components. Every cut belongs to an occupied step, and $g\ge q\ge1$. We have $k_A,k_C\ge0$ and
$$
 \begin{split}
 j&\le a-u-2q,\\
 N-n&=j+2q-g-i-b-u-k.                                   \tag{1}
 \end{split}
$$
In particular, if $N>n$ then
$$
                 g+i+k\le a-1-b-2u.                     \tag{2}
$$
For a matching on four active sites this gives $g+i+k\le3$, so there are at most **two** unsupported sites and at most $2-i$ missing slots. A connected graph on four active sites allows at most **one** unsupported site, and only a path, not a star, can give $N>n$.

## 1. Coordinates and components

Active sites are strictly exposed by tangents to diameter disks at their partners. Likewise each cut endpoint is strictly exposed by the unit disk about a cut partner, since every site is within one of that partner. Thus the cyclic order on $A\cup C$ is strictly convex.

A cut crosses every diameter and every disjoint unit pair in relative interiors. In fact, put its ends at $(\pm1/2,0)$. Every other site is inside both closed unit disks with first coordinate strictly between $-1/2$ and $1/2$. For two other sites $X,Y$ on the same closed side, $|X_2|\ge |Y_2|$ gives
$$
             |X-Y|^2<(|X_1|+1/2)^2+X_2^2\le1.
$$
The line therefore strictly separates the tested ends, and the crossing lies inside the cut.

Choose one cut and give the two open hull chains between its ends their two respective forward orders on $A$. Every diameter goes between the two lists. Their index cells are ordered coordinatewise, since disjoint diameters cross by the strict diagonal-sum inequality. Every active index occurs; hence successive steps in this finite list are $X,Y$ or $B$. The first cell uses both first indices and the last both last indices. In the lift this is a half-period of diameter cells: take the first chain as the first-coordinate rows and the second as the second-coordinate columns. Continuing to the first reversed cell of the next half gives step $B$. This proves the stated convention, with a $B$ at the chosen seam. In particular no component is split by the seam.

At a single step the new edge shares one endpoint with the preceding edge and introduces one new endpoint. A $B$-step starts a component with two new endpoints, interpreting the seam as the start of the list. Thus the diameter graph is a forest, $s$ counts its components, and $b$ counts single steps immediately after a $B$. If $r$ is the number of single steps per half-period, $2s+r=a$ and $r-b-u$ counts switches between unlike singles.

For any cut, its ends lie in the two gaps of a $B$-step, by using this same seam construction with that cut. Each active gap occurs in exactly one step per half-period, as one advancing coordinate; hence the pair of gaps is unique. In particular $q\ge1$. Within each occupied pair of gaps the cut cells are coordinatewise ordered for the same crossing reason, now listing just the cut endpoints in each gap. The same forest argument gives precisely $c-g$ cuts overall, with $g\ge q$.

## 2. Available marks

For active unit pairs the mark rule of [batch 1867](../second-distance-occupancy-defect-1867/theorem.md) gives at most
$$
       2(s-q)+r-b-u=a-b-u-2q
$$
marks. To recall its mechanism, the row and column blocks of a marked cell are disjoint. Choose its orientation with the row ending before the column starts. An intervening diameter would be nested in the unit edge, so both diagonals must be diameters by the strict diagonal-sum inequality. Monotonicity then forces that intervening cell to be simultaneously in the ending row's last column and the starting column's first row, allowing at most one. Thus the vacancy comes from a $B$-step or an $X,Y$ turn, the latter also represented by a $Y,X$ turn half a period later. In an occupied pair of gaps the two potential $B$ corners cannot occur since they would not cross the cut. This explains both the slot count and the nonnegativity of $k_A$. Slot accounting only requires that each actual pair uses one of its own cells; the upper bound does not assert simultaneous realizability of all slots.

For an inactive hull site in a gap, the same mark rule restricts its active unit partners to the ends of the opposite gap at a $B$-step. Indeed a partner earlier or later in the lift gives nested disjoint edges, one a diameter, forcing a diameter through the inactive site. For a site of $C$ in the first gap only the first listed cut endpoint can meet the starting active vertex of the opposite gap: a later one would give a unit pair not crossing a cut at that first site. Likewise only the last can meet the terminal active vertex. Apply the same argument to the other gap. The four candidate contacts are distinct, including when a list is a singleton or the two gaps have an active endpoint in common. Thus the number of active-to-$C$ unit pairs is exactly $4q-k_C$.

Each site of $E$ has either one or two active unit partners by the local degree bound used in 1867; its hypotheses hold because the cut supplies two sites outside $A$. A site of $E$ on the strict hull within an occupied gap cannot have both opposite active contacts, since its two unit edges would have to cross a fixed cut in that gap pair while the two opposite active ends are strictly separated by that cut. Therefore the $j$ doubles counted here are precisely the nonvertex doubles and the doubles on clean gaps in 1867. Conversely every such double is outside $C$: a cut endpoint is a strict hull vertex in an occupied gap. The block bound (1) there consequently gives $j\le a-u-2q$. It removes the $u$ internal leaves of diameter fans and counts switches of tight unit disks separately in the $2q$ surviving active blocks. No step of this identification assumes that all inactive hull vertices in an occupied gap are cut endpoints.

Finally there are exactly $|E|+j$ active-to-$E$ unit pairs, and $I$ contributes no unit pair. Summing the four disjoint classes gives
$$
 \begin{split}
  N&=(a-b-u-2q-k_A)+(4q-k_C)+(c-g)+(|E|+j),\\
  n&=a+c+|E|+i.
 \end{split}
$$
This proves (1); strict excess and integrality give (2).

## 3. Low-component consequences under strict excess

Suppose $N>n$.

* **Stars.** For a star with $r_0\ge2$ leaves, $a=r_0+1$, $s=q=1$, $b=1$, $u=r_0-2$. Inequality (2) reads $g+i+k\le3-r_0$. Thus a star with at least three leaves is impossible. For two shared diameter edges, $r_0=2$, necessarily $g=1$, $i=k=0$, and $j=1$ by (1). There is one connected cut path, all four outer contacts occur, and $N=n+1$.
* **Four endpoints, shared diameter vertex.** A forest without isolated vertices on $A$ is either two disjoint edges or a connected tree. After excluding the star the only nonmatching possibility is a four-vertex path. Here $s=q=b=1$, the two single steps are unlike, $u=0$, $g+i+k\le2$ and $j\le2$. If $i=1$, then $g=1$, $k=0$, $j=2$: the one active corner and all four outer contacts are present.
* **Two disjoint edges.** Here $s=2$, $b=u=0$. Thus $q\le g\le3-i$ and $k\le3-i-g\le2-i$. If $i=2$, then $q=g=1$, $k=0$, $j=2$, and $N=n+1$. If $i=1$, either $g=2$ and $k=0$, or $g=1$ and $k\le1$. In the former case $j=4-2q$.

A connected cut path in this description means a monotone path in the **cell grid**; the cut graph itself can branch. Nothing in (1) or (2) forces the third-largest or shortest distance to be rare in all remaining cases.

## Reproduction

The structural input is [batch 1867](../second-distance-occupancy-defect-1867/theorem.md), theorem file SHA-256 6007cd3958e9fa62030b68d9d3714ef2b439e4beb92514fdce82240fa5483e36. Run **python3 -B verify.py** and compare with [replay.txt](replay.txt). The finite checks use literal bipartite noninverting edge subsets, compare the component parameters to graph degrees, and test the exact ledger and low-order branches. They do not replace the proof. No priority claim, formal verification or external peer review is asserted.
