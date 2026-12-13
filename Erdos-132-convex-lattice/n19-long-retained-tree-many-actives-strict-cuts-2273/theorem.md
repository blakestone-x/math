# A cut in a long connected diameter tree with many active sites

**Theorem.** Let $S$ be nineteen distinct planar sites. Apart from
isolates let its diameter graph be one tree with at least ten vertices
and graph diameter $t\ge5$ (edges in a longest path). Suppose some
pair of diameter isolates realizes the second-largest distinct
distance. Then either that distance or the minimum occurs on at most
nineteen unordered pairs.

Thus the diameter and at least one further length are rare. No hull
size or number of distinct distances is prescribed. We do not assume
a minimum-gap inequality: richness of the second distance forces the
strict inequality below, and forces at least seven retained vertices.
This argument requires a cut; it does not address trees without cuts.

Normalize the second distance to one. Write
$$
 D=\operatorname{diam}S,\quad p=D^2-1,\quad \sigma=D-1,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\quad m=\min_{X\ne Y\in S}XY .
$$
So $p=w^2+\sqrt3 w$ and $\sigma<w<2\sigma/\sqrt3$. Denote
unordered multiplicity by $\mu$ and assume $\mu(1)\ge20$.

## 1. Counting at the cut

Use $A$ for the active sites (diameter endpoints), $B$ for the
inactive sites with a unit neighbor, $I$ for the remaining sites.
A **support** of $X\in B$ is any unit neighbor, active or inactive.
A **cut** is a unit pair of inactive sites. Let $C\subset B$ be
the sites in cuts. Use lowercase letters for cardinalities, and
$g\ge1$ for the number of components of the cut graph on $C$.
Thus $a+b+i=19$, $c\ge2$; the $a-1$ diameters are rare.

We use the active order and disk arguments of
[2265 §§1–2](../connected-diameter-trees-weak-minimum-gap-2265/theorem.md)
through its junction displacement formula, **before** applying its
weak-gap hypothesis. Omit the strictly intermediate mates of each
active pivot in its ordered diameter fan, retaining the extremes.
Those omitted are leaves. This gives a retained induced path
$P_1,\ldots,P_r$ in path order, $r=t+1\ge6$, $u=a-r$ omissions.
The cyclic order up to reflection has the increasing odd row
followed by the increasing even row. The original rows also include
the intermediate leaves. The retained polygon has $r-2$ seams
$P_{l-1}P_{l+1}$ with common mate $P_l$ and span $z_l<1$,
and two ordinary gaps between rows. All active unit pairs of the
**original** set occur among $r-3$ turn candidates and two
ordinary legs (one within each row).

The active unit disks have intersection $\mathcal K$ containing
all inactive sites. Just the retained disks have positive boundary
arcs, in center order. The omitted constraints hold strictly and
there are no triple junctions. Hence inactive sites have at most
two active supports, and each double of this kind occupies a
different gap junction. At a seam the junction is at distance
$$
        f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}<w
$$
from $P_l$.

By the crossing and extreme-contact arguments in
[2265, cuts](../connected-diameter-trees-weak-minimum-gap-2265/cuts.md)
through the four displayed contacts there, a cut crosses every
disjoint unit or diameter. It separates the two rows, so neither
ordinary leg is a unit. Its ends lie in opposite ordinary gaps
of the cyclic hull order. There are at most four unit pairs from
$C$ to $A$ in total. The cuts form a forest: in increasing
cyclic index within each of the two gaps their pairs of indices
are ordered coordinatewise by crossing. In a cycle, take the
largest first index on it and the larger of its two second
neighbors; this second neighbor must have a smaller first
neighbor, contradicting the order. Thus there are $c-g$ cuts.

Write $j$ for the number of doubles in $B\setminus C$. These
doubles can only occupy seams: the two supports must be opposite
their site across every cut, hence in the same row. Consequently
$$
 \begin{aligned}
 20\le\mu(1)&\le(r-3)+4+(c-g)+(b-c)+j,\\
 u+i+g&\le j\le\min(r-2,b-c).
 \end{aligned}                                               \tag{1}
$$
In particular $j>0$ forces $m<w$. Also
$$
 2r\ge a+2+i+g,\qquad
 2i\le19-2a+r-c-g\le16-2a+r .
$$
Thus $r\ge7,\ 10\le a\le16,\ 3\le b\le9,\ i\le3$. If $i=2$
then $r\ge8$; if $i=3$ then $a=r=10$.

## 2. A strip of directions forced by one cut

Orient the successive retained diameter vectors from the odd to
the even row. As in 2265 §3 they turn strictly in the same sense:
at each step just one end advances in its row of the strictly
convex polygon. Fix one oriented cut vector. The diameter vectors
all cross the cut in the same sense. Adding or subtracting that
cut vector to any of them gives norm at most two by exchanging
ends, since all distances from either cut endpoint are at most
one. Hence the directions fit in the interval $[\beta,\pi-\beta]$
relative to the cut, reflecting if needed, where
$$
              \beta=\arccos((3-D^2)/(2D)).
$$
In particular their successive turns total at most $\pi-2\beta$.

Put $\tau=\arccos((1+1/D)/2)$. Every pair $x,y$ of consecutive
turns satisfies $xy\ge\tau^2$, by the local hinge inequality of
[2230 §1](../n19-h9-connected-nine-active-strict-2230/mixed.md).
Indeed $x,y\in(0,\pi/3)$ by the seam spans; the three-step chord
is at most one by acyclicity, giving
$$
  p\le 8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2).
$$
Replacing both turns by $\sqrt{xy}$ increases the right side
weakly, by concavity of $\log\sin z$ in $\log z$ and AM–GM.
The equal-turn expression increases to the end of this angle
range and equals $p$ at $\tau$.

Among the first five turns the sum of the odd-indexed ones
times the sum of the even-indexed ones is at least $6\tau^2$:
four terms from adjacent pairs are at least $\tau^2$ each, and
the remaining two have product at least $\tau^4$. Hence
$2\sqrt6\,\tau+2\beta\le\pi$. At $D=1.14$, $\tau>.352$ and
$\beta>.729$, already violating this inequality. Both angles
increase with $D$. We obtain
$$
                      D<1.14,\qquad m<w<.16 .                 \tag{2}
$$

## 3. The minimum ledger

For clarity [the local contact proof](contacts.md) checks the
following assertions in this setting, **including supports that
are themselves inactive**:

1. An inactive site has at most one active minimum neighbor.
   No member of $C$ has such a neighbor.
2. The minimum graph on $B$ has at most $b-1$ edges.
3. A site of $I$ has at most three minimum neighbors in $A\cup B$.
   Those attaining three form an independent set at distance $m$.

The local active test of
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md),
before imposing sibling separation, applies since this is a forest
and $D<5/4$. Thus an active minimum pair can only join two leaves
sharing a mate. Each fan has at most one retained leaf, and a
minimum chord can only join consecutive leaves on its short arc.
Hence there are at most $u$ active minimum pairs.

Let $L$ be $3i$ minus the number of minimum edges from $I$ to
$A\cup B$. The vertices falling short of three cover the minimum
graph on $I$ and number at most $L$. Thus its edges number at
most $L+[i=3]$: for up to three vertices a nonempty graph needs
at least one cover vertex and a triangle needs two. Combining
all classes gives
$$
 \begin{aligned}
 \mu(m)&\le u+(b-c)+(b-1)+3i+[i=3]\\
       &\le 35-a-r+i+[i=3]\le19 .
 \end{aligned}
$$
For the last inequality use $a\ge10,\ r\ge7$ if $i\le1$ and
the sharper conditions after (1) otherwise. This proves the
theorem. $\square$

[verify.py](verify.py) checks the scalar margins and the finite
ledger, not the geometric arguments. Run
`python3 -IB verify.py | cmp - replay.txt` against [the transcript](replay.txt).
