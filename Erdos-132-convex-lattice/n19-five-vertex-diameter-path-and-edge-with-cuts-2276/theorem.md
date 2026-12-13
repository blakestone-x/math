# A five-vertex diameter path, an edge and unit cuts at order nineteen

**Theorem.** Let a set of nineteen distinct planar sites have diameter graph consisting of a five-vertex path, a disjoint single edge and twelve isolates. Normalize the second-largest distinct distance to one. Suppose at least one pair of the twelve isolates is at unit distance. Then two distinct positive distances each occur on at most nineteen unordered pairs.

The path and edge are the original components. There is no hull-size hypothesis, and no prescribed number or arrangement of unit pairs between isolates beyond the one required. Neither the no-cut case nor arbitrary nineteen-point sets are asserted here.

## 1. Ledger on the original sites

Suppose the conclusion fails. The diameter $D$ occurs five times, so every other distance occurs at least twenty times. By [1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md) there are exactly nine distances. Write $m$ for the minimum and $d$ for the third-largest, and set
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w .
$$
The seven lengths below one (the **low** lengths), followed by one, have successive ratios less than two by [1319](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md).

The active sites are $A=\{1,\ldots,7\}$ with diameter pairs
$$
                    12,\ 23,\ 34,\ 45,\ 67.
$$
Use a pair name also for its length. Every inactive site (diameter isolate) is within one of every site. A unit pair of inactive sites is a **cut**. Write $C$ for the cut endpoints and $E$ for the other inactive sites having a unit partner. Put
$$
 B=C\cup E,\quad I=\text{the remaining inactive sites},
 \quad c=|C|,\quad i=|I|,\quad b=|B|=12-i.
$$
A **support** of a site in $B$ is any unit partner; supports of an $E$ site must be active. Let $j$ count the $E$ sites with two supports.

We apply the cut ledger [1960](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md). In cyclic order, with orientation and path direction chosen appropriately, the actives read
$$
                          1,\ 3,\ 5,\ 6,\ 2,\ 4,\ 7.
$$
Indeed the opposite color blocks of the path are separated by the disjoint diameter $67$, and monotonicity of the crossing diameter cells puts the two blocks in their respective path orders. Cuts cross all diameters and all disjoint unit pairs, and their endpoints are strict hull vertices, as are the actives. There are two possible jumps for cuts. Write a jump as $(r,s;l,v)$, with lists $X,Y$ of cut endpoints in the forward gaps $r\to s,\ l\to v$. The jumps are
$$
                    (6,2;7,1),\qquad(5,6;4,7).
$$
Both lists are nonempty at an occupied jump. By reversal of the path and of the polygon order if necessary (interchanging 6 and 7), the first jump is occupied. Let $q=1$ or $2$ be the number occupied.

At each such jump the cut cells go from first-first to last-last, increasing the two indices by $(1,0),(0,1)$ or $(1,1)$ each time. The only possible unit arms from actives to cut sites are
$$
                    rY_f,\ lX_f,\ sY_e,\ vX_e ,
$$
where $f,e$ denote first and last. Let $f_0$ be the total number of missing arms. If $g$ is the number of components of the cut graph on $C$, the number of simultaneous steps is $g-q$, and the number of cuts is $c-g$. The possible active units, called **marks**, are
$$
                 14,\ 25;\qquad 46,\ 57\quad\text{only if }q=1
                 \text{ for this last pair of slots}.
$$
These are the two switches of the alternating three single steps of the path and the two legs of the vacant jump, when present. Write $M$ for the actual set of marks and $e_A=|M|$.

The intersection $K$ of the seven closed active unit disks has interior by taking the midpoint of two inactive sites. All active centers are fan extremes (a sole neighbor counts), so [2255](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2 gives seven positive arcs, with exactly two tight centers at each junction. The arcs occur in cyclic center order: at a tight point $Z$ for center $U$ the opposite normal $U-Z$ strictly exposes that center among the actives by the other disk inequalities. Consequently each double counted by $j$ is at the unit junction of consecutive centers. There is at most one for each pair since the two circle intersections have separation greater than one and both sites would be inactive. Its supports must be on the same side of every cut by crossing. The possible pairs are precisely the following candidate slots:
$$
 13,\ 24,\ 35 \quad\text{(seams at pivots }2,3,4\text{)},\qquad
 56,\ 47 \quad\text{(ordinary, only for }q=1\text{)} .
$$
All these support spans are low by the mark and diameter lists. Let $S$ be the occupied seam pivots and $O$ the occupied ordinary pairs, so $j=|S|+|O|$. A double here is in $E$, not an arm-bearing cut endpoint.

Counting units on the original set gives
$$
 20\le \mu(1)
   = e_A+4q-f_0+(c-g)+(12-i-c)+j .
$$
Equivalently,
$$
  e_A+j\ge 8-3q+i+f_0+(g-q),\qquad
  e_A\le6-2q,\quad j\le7-2q,\quad g\ge q .                 \tag{1}
$$

## 2. Scale and local palette rule

Put $\theta_j=\angle(j-1)\,j\,(j+1)$ for $j=2,3,4$. The low spans
$z_j=2D\sin(\theta_j/2)$ imply $0<\theta_j<\pi/3$. The successive diameter vectors
$$
        1\to2,\quad 3\to2,\quad3\to4,\quad5\to4,\quad6\to7
$$
turn through a total of $\pi$ on continuing to the reversed first vector. Here insert the cuts in each occupied jump oriented from $X$ to $Y$ in cell order. The turns are positive by the orders of starts and ends, using crossing or strict convexity at a shared endpoint. More explicitly, from an initial cut, starts and ends are ordered on its two opposite chains up to reversal of that cut. Determinants of each earlier and later vector before the reversal have the same strict sign, so the vectors sweep one semicircle. The three turns inside the path are $\theta_2,\theta_3,\theta_4$.

For consecutive path turns $x,y$ the square across three edges is $D^2-H(x,y)$, with
$$
 H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)\ge p.          \tag{2}
$$
Expand the alternating sum of the three oriented vectors; equality is a hinge mark. The function increases strictly in either argument since the derivative in $x$ has the sign of $\cos(x+y/2)$, and symmetrically. Set
$$
 \tau=\arccos((1+1/D)/2),\quad
 \gamma=\arccos((3-D^2)/(2D)),\quad \eta=\arccos(1/D).
$$
Then $xy\ge\tau^2$: $H(x,y)\le H(\sqrt{xy},\sqrt{xy})$ by AM–GM and concavity of $\log\sin u$ in $\log u$ (since $u\cot u$ decreases), and $H(\tau,\tau)=p$. Thus the three turns total at least $2\sqrt2\,\tau$, minimizing $v+2\tau^2/v$ for the middle turn $v$.

Exchanging heads bounds the norm of the sum of a terminal diameter vector and a neighboring cut vector by two. Thus that turn is at least $\gamma$. The same comparison at a vacant jump uses two diameters in different components, giving at least $2\eta$. Here $D\le2$ by comparison through an inactive site. Therefore
$$
       2\sqrt2\,\tau+2q\gamma+2(2-q)\eta\le\pi.
$$
The left side strictly increases in $D$. At $1.114$ the three angles exceed $.32127,.66080,.45635$; at $1.089$ the first two exceed $.28686,.58645$. Thus
$$
 \begin{array}{c|cc}
       &D & w\\ \hline
 q=1 & <1.114 & <.130\\
 q=2 & <1.089 & <.102 .
 \end{array}                                                \tag{3}
$$
We also use $w<2\sigma/\sqrt3$ by substitution in $w^2+\sqrt3 w=p$, and $8w<D$ by (3).

The local claim of [1838](https://github.com/blakestone-x/math/blob/91a97c1863ce179292beadb6c747f6901e001624/Erdos-132-convex-lattice/n19-h9-five-centers-strict-gap-excluded-1838/theorem.md) will be used, not its nine-hull application. For six distinct cyclic active letters $B',P',K',F',Q',O'$ in either orientation with diameter pairs $B'F',P'Q',K'O'$, take ten further mutually low sites within one of all six. If three of the ten have exact unit contacts among the letters given respectively by $B'P',F'Q',P'K'$, with all three support spans low, neither $B'Q'$ nor $P'F'$ can be a mark. Extra diameters among the six are allowed. The required diameter scale and palette follow from (3) and §1. We identify the ten sites separately at each use.

## 3. Exhaustion and reproduction

* [No occupied seam](no-seam.md). This covers any $m$, including $m=w$ and $m>w$, by an upper bound on the third rank and two local exclusions.
* [At least one occupied seam](seams.md). The occupied displacement forces $m<w$. A minimum-path count and the local palette rule leave an extremal attachment pattern, excluded by an opposite-gap product inequality.

The two cases exhaust the cut hypothesis, proving the theorem. $\square$

Run the following with Python 3.10 or later and assertions enabled; compare concatenated output to [replay.txt](replay.txt).

```
python3 -IB no_seam.py
python3 -IB seams.py
```

The two integer/rational checkers implement necessary conditions, not geometric sampling or realizability tests. The proof does not assert novelty, formal verification or external peer review.
