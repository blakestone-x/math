# Seven retained cores: absorbing all small satellites

Use the notation of [the main theorem](theorem.md). For any finite network suppose
$$
 0\le z\le d=.045,\quad 0\le e\le E=.002,\quad
 \Phi=L+9e<T=3.2808 .
$$
Here $z$ is the total area outside one largest face per label. We include the endpoint $.045$ also treated in [the large gate](large.md). We prove that $z+e<\gamma=1/700$ and that absorption of the satellites gives the hexagonal wheel with saving at least $\sqrt{\pi z}/4$.

## 1. A saving that depends on the receiving face

Group satellites into blocks connected by shared edges, regardless of label. Each block has a neighboring core. Give an entire block the label of a core with which it shares greatest total edge length, doing this for every block. Removing redundant edges preserves the finite class, possibly creating bends instead of triple junctions. Every repaired label is connected to its core by shared edges. The seven repaired faces have mass errors of total positive part at most
$$
 x=z+e\le .047,
$$
by the triangle inequality. Call the repaired length $L'$. Put $r(s)=\sqrt{\pi s}$.

There are at most seven core neighbors per block. The perimeter of a block of area $b$ is at least $r(b)$ by the square relative bound. Therefore
$$
 \Phi\ge L'+r(z)/7+9e.
 \tag{1}
$$
Indeed the block-to-core edges saved for different blocks are disjoint, and the sum of the roots of their areas is at least $\sqrt z$. There is no guarantee that each **block**, as opposed to one original satellite, misses its original label among the core neighbors; we use seven, not six.

For a single component of the repaired interface graph with completed contact graph $G$, we may replace 7 by
$$
 M(G)=\max\big(4,\ 1+\max_{j\text{ meeting a wall}}\deg_G(j)\big).
 \tag{2}
$$
If the receiver $j$ is exterior, each other core sharing arcs with this block still shares arcs with $j$ after the reassignment. Thus at most $1+\deg_G(j)$ core choices were present. If the receiver is interior, the block has no wall interval, so its perimeter is at least $2r(b)$ by planar isoperimetry, and $2/7\ge1/4$. This proves the improvement. In the special wheel completion $M=4$.

## 2. Endpoint method for the repaired network

Use [2406](../seven-equal-area-square-bounds-and-connected-topology-2406/theorem.md), §§1–3, with the seven repaired faces. In particular $p=r(a)$ and $q(x)=r(a-x)$, $a=1/7$. Let $t$ be the interface component count, $m_C$ the number of groups of a component taken in isolation, $h_C$ its count off the walls, and $H=\sum_C h_C$. Then $\sum_C(m_C-1)=6$.

The seven face errors lie in
$$
 \operatorname{conv}\{x(\mathbf e_j-\mathbf e_i):i,j=1,\ldots,7\}.
 \tag{3}
$$
This follows by coupling the positive and negative errors, as in 2406, (6). The same inclusion holds after grouping with the corresponding number of entries. The polygon bound $B$ of 2406, (3) is a sum of nonnegative multiples of area square roots minus a fixed wall charge. Thus on any fixed graph with a fixed body list it is concave in the errors. For each directed transfer of size $x=z+e$, adding the term $r(z)/M+9e$ gives a concave bound on the rectangle
$$
 (z,e)\in[0,.045]\times[0,.002].
 \tag{4}
$$
All explicit endpoint tests below thus cover the continuum. Different components can use different body lists, but the saving and penalty are added only once. No realization of all transfer directions is claimed.

### 2.1 The coarse count when $t+H\ge4$

The perimeter sum can be charged in $6+t+H$ units of $p$ as in 2406, §2.1, now losing at most $2(p-q(x))$ rather than three times that expression. The only possible third loss there came from a two-group component with an interior group. For such a component the two relative perimeters agree, and the off-wall group pays at least $2q(x)$, so the sum is at least $4q(.047)>3p$. Thus three units are available without loss in this case. In every other component a deficit of a singleton face can affect at most two units, and a singleton occurs in only one component. Convexity of the individual losses gives the stated total. Therefore
$$
 \Phi\ge 4p+q(x)+r(z)/7+9e\ge T
$$
by the four vertices of (4), impossible.

### 2.2 Several components with $t+H\le3$, except $(2,6)$

The cases here have group counts
$$
 (3,5),\quad(4,4),\quad(2,2,5),\quad(2,3,4),\quad(3,3,3).
$$
The two-group floor is $q(x)$. The three-group case with an off-wall group has direct floor $2q(x)$. These follow just as in 2406. For all three-, four- and five-group cases the following table gives floors at $x=0$ and $x=.047$:

| groups | nominal | at $.047$ |
|--:|--:|--:|
|3|1.10|1.09|
|4|1.65|1.62|
|5|2.20|2.15|

For the cases not covered directly these are verified by the component polygons and the grouped transfers (3). Use the linear interpolation between columns. Sum the individual lower bounds for each group-count list and add $r(z)/7+9e$ once. Testing (4) gives a contradiction in each case. This use of the full error budget **as a possible loss** in each component is a relaxation: it cannot increase any lower bound, and the actual gain from absorption is credited only once.

### 2.3 The coupled $(2,6)$ estimate

The two-group component has one group containing the other component and a singleton group $S$ cut off on the other side. For precision, distinct interface components are disjoint including their wall tips, so the interior of either component lies in a single group of the other. The group of the two-group component not containing its companion is not subdivided further. Of the six groups of the companion, exactly one is a double group $D$, the rest singletons. It is $D$ that contains the two-group component, and $S$ is one of its two repaired faces: points in $S$ next to the cut lie there, and $S$ is connected. This applies also if a component is a closed curve.

At a given $x$, work first in the **seven-face** transfer hull (3). The two-group length is at least $r(|S|)$ since $|S|\in[a-.047,a+.047]\subset(0,1/\pi)$ and $|S|<1/2$. This is concave jointly with the six-group polygon bound, as a function of the seven errors. For a transfer of size $x$ write $i$ for the donor's six-group index and $j$ for the recipient's. Then the combined lower bound at this extreme point is at least
$$
 B(A^0+x(\mathbf e_j-\mathbf e_i))
  +\begin{cases}
      q(x),&i=D,\\
      p,&i\ne D.
    \end{cases}
 \tag{5}
$$
Here $A^0_D=2a$ and the other five entries are $a$. If $i\ne D$, $S$ cannot lose mass. If $i=D$, the worst possibility is that $S$ was the donor. The test includes $i=j=D$, since a transfer **inside** $D$ can change the cut while leaving all six aggregated masses unchanged. Thus the loss on $S$ is not combined with an independent full deficit elsewhere. Even zero transfers are covered.

The checker takes the minimum of (5) over all 36 ordered pairs, adds the term in (1) once, and verifies the four vertices of (4). For fixed directed transfer the displayed bound is concave in $(z,e)$. After this interpolation, concavity of the original seven-variable combined bound extends the test from transfers to (3). This excludes the last several-component case.

### 2.4 A single component

Here $m_C=7$ and $h_C\le2$. Take precisely the supergraphs, corner counts and special orbit of 2406, §3. For every nonspecial orbit the checker verifies
$$
 B(A^0+x(\mathbf e_j-\mathbf e_i))+r(z)/M(G)+9e\ge T
 \tag{6}
$$
on all directed transfers and at every vertex of (4). Only the special orbit remains: a six-vertex rim with word $(0,1,1,0,1,1)$, all six spokes and no rim diagonal. In this orbit check (6) only when $x\ge\gamma$. This region is the rectangle clipped by $z+e\ge\gamma$, with vertices
$$
 (\gamma,0),\quad(.045,0),\quad(.045,.002),\quad(0,.002),\quad(0,\gamma).
$$
It is important here that $\gamma<.002$. The same body list works at these five vertices and hence throughout the clipped region. Thus $z+e<\gamma$ is forced and the completion has no rim diagonal. The no-fork argument in 2406, §3.4, uses only this topology, not the mass values; it makes the actual repaired network a hexagonal wheel with the indicated opposite double-tip walls. By (2) the saving was at least $r(z)/4$. This proves the small-satellite gate.

## 3. Arithmetic and coverage

[small.py](small.py) reads every one of the 5,344 canonical keys with its original body list in the pinned 2406 files. Whenever the stronger test fails for those bodies, it takes the next matching line in [small.jsonl](small.jsonl); 58 such replacements suffice. It checks squared-distance constraints, convex hull areas and wall support maxima anew. As in [the large gate](large.md) use length scale $10^6$ and mass denominator 7000. In those mass units $a=1000$, $d=315$, $E=14$, $\gamma=10$. Directed transfers are tested before rounding every radical down. The rational lower bound for $\pi$ is $3.14159265$; division by a saving denominator and the possible fractional penalty at the gate are rounded down. In the comparison $4q(.047)>3p$ the upper bound for $p$ uses a further length-unit allowance as well as the lower bound for $q$. The [replay](small.txt) gives the minimum margins for all families; its rounded bounds require no estimate of a numerical solver error.

