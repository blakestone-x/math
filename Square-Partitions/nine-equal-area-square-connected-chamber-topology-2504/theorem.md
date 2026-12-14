# Nine connected chambers in a square: a three-incidence threshold

## Statement

Take a finite interface network in the unit square. The only wall contacts are distinct degree-one tips on open sides. Interior vertices are trivalent after suppressing degree-two bends. The edges are regular piecewise $C^1$ rectifiable arcs of positive length, embedded without unintended contacts; harmless degree-two marks may subdivide them. Isolated simple closed curves are allowed. There are exactly nine connected open complementary faces, one per label, with distinct labels across each interface. **The interface graph itself need not be connected.** Write

$$
 a=1/9,\qquad e=\tfrac12\sum_{i=1}^9\big||F_i|-a\big|.
$$

Count the interior interface length $L$ once, excluding the walls.

**Theorem (computer-assisted).** If $e\le .04$, then $L+6e\ge3.883298$. Moreover, if

$$
 e\le .04,\qquad L+6e<3.9011,
$$

the interface graph is connected and has one of the following incidences, up to relabeling and square symmetries.

* **Two adjacent forks.** Two adjacent corners have a fork each, with stems to a six-edge central cycle.
* **Two opposite forks.** The same with opposite corners.
* **Three forks.** Three corners have forks with stems to a five-edge central cycle.

In each case there are two tips on each open side. At each listed fork the two nearest tips around that corner have arms to a common vertex; a single stem joins that vertex to the cycle. Each other tip has a single arm to the cycle. All attachments occur in cyclic order and there are no further vertices apart from bends. On each of the three incidences the sharper estimate $L+1.6e\ge3.883298$ holds for $e\le.04$.

In particular the strict upper threshold includes exact masses with $L\le3.901$. No angle or curvature conditions are imposed. A label occupying multiple faces is not covered, nor is a vertex at a wall corner. This is not a stationarity or optimality assertion. The first incidence is motivated by the numerical candidate of [Cox and Flikkema, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf). The proof uses a component comparison related to [the eight-chamber method](https://github.com/blakestone-x/math/blob/b463d13d58df4ed256f42d6f8cc80fb985cb3343/Square-Partitions/eight-equal-area-square-connected-chamber-topology-2459/theorem.md), with new body lists, disk coverage and endpoint estimates. No earlier numerical packet is required.

## 1. Isolating components

Let $t$ be the number of connected components of the interface graph without the square boundary. Consider each component alone; call its complementary regions in the open square its groups. Each group contains one or more original faces, up to null sets. Let $m$ be the group count, $k$ the number with a positive wall interval and $h=m-k$. Write $H$ for the sum of $h$ over the components. Then

$$
 m\ge2,\qquad \sum(m-1)=8,\qquad \sum(m+h)=8+t+H. \tag{1}
$$

Indeed a connected component with cycle rank $g$ and $b$ wall tips creates $g+\max(b-1,0)$ regions beyond one, by adjoining it to the square boundary and using Euler's formula. These increments add over components: when $b>0$ the increment in edges minus vertices is $g+b-1$, and for $b=0$ it is $g-1$ with one new graph component. An isolated circle may be marked by a degree-two vertex. A tree has at least two tips, and a nontree has at least one cycle.

Every interface edge still separates different groups when its own component is isolated. In the full graph with the square boundary added, the distinct faces on its sides imply the edge is not a bridge. Excursions in a return path through other components can be replaced by paths along the square boundary. A component with just one tip is consequently impossible. If $b\ge2$, the $b$ wall intervals between successive tips belong to distinct groups: for any two intervals choose one tip in each intervening part of the boundary circle and a simple path through the component between these tips. Its interior misses the wall, giving a separating crosscut. Thus $k=b$ when $b>0$ and $k=1$ otherwise. In both cases $h=g$. Summing the region increments gives (1).

### Many components or enclosed groups

Put $d=.04$, $p=\sqrt{\pi a}$, $q(x)=\sqrt{\pi(a-x)}$. Each group of area $A$ pays relative perimeter at least
$$
 \min(1,\sqrt{\pi A},\sqrt{\pi(1-A)})
$$
by [Brezis and Bruckstein, Theorem 1](https://comptes-rendus.academie-sciences.fr/mathematique/item/10.5802/crmath.243.pdf#page=2). A group without a wall interval pays at least $2\sqrt{\pi A}$ by plane isoperimetry.

Assign one unit of $p$ per group and an additional unit per off-wall group, in the sum $2L$ of the group relative perimeters. A union of at least two faces has area at least $2a-e>a$. A loss can therefore occur only for a singleton face in deficit, or for the relative bound when its complement is such a singleton. In the complement case $m=2$. A given singleton face can be a group of only one component: its nonempty relative boundary, apart from a length-zero set, would have to lie in that component. For a deficit $v$ at most three copies of $p-q(v)$ are lost, allowing a doubled group and its complement. The increasing convex function $p-q(v)$ vanishes at zero, so the sum over deficits is at most $p-q(e)$. Hence for $t+H\ge6$,
$$
 2L\ge14p-3(p-q(e))\ge11p+3q(d)>2\cdot3.9011 .
$$
Here $p>.5908$, $q(d)>.47265$ by $\pi>3.14159$.

It remains to consider $t+H\le5$. For a single component $m=9$ and $h\le4$. With at least two components $m\le8$ and $h\le3$ for each. For $m=2$ the component length $\ell$ is at least $q(e)$. For $m\ge3$ and $k\le2$ we have
$$
 2\ell\ge(m+h-2)p+2q(e)
$$
by the same loss argument within the component, since the complement of any one group is not a singleton. This covers all $k\le2$ cases needed below. The remaining $k$ are at least three.

## 2. A lower bound simultaneously for all group multiplicities

Assign to each of the $m$ groups a convex body $K_i$, the hull of a nonempty integer point list, possibly degenerate. Put $D=10^6$. A pair is compatible if all cross-distances between the two sets of hull vertices are at most $D$. Then the same holds for the whole bodies by convexity. For each outward unit wall normal $n$ put $Z_n=\max_i h_{K_i}(n)$ over incident groups, using support functions. Whenever all contacting pairs are compatible the component length satisfies
$$
 D\ell\ge 2\sum_i\sqrt{|K_i|A_i}-\sum_n Z_n . \tag{2}
$$
Indeed, apply planar anisotropic isoperimetry to each group extended by zero outside the square: [Figalli, Maggi and Pratelli, (1.4) and (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Translation preserves the full support integral by constant-vector flux; a degenerate body can be translated to contain zero for the trivial bound. Along every contacting arc the two outward supports sum to at most $D$, regardless of repetitions of that pair on other arcs. On a side of length one the total wall charge is at most $Z_n$, even if negative. This proves (2).

Sort the areas $A_i$ increasingly. For $j<m$ the first $j$ have sum at least $ja-e$, since their union contains at least $j$ original faces and total deficit is $e$. Equality in these relaxed prefix bounds and in the total sum is attained by the sorted vector
$$
 u(e)=(a-e,\underbrace{a,\ldots,a}_{m-2},(10-m)a+e).
$$
The analogous prefix inequalities hold for the square roots. Indeed for any sorted list $A$,
$$
 \sum_{i=1}^j\min(A_i,s)=\min_{0\le r\le j}\left(\sum_{i=1}^r A_i+(j-r)s\right)
$$
and $\sqrt v=\tfrac14\int_0^\infty\min(v,s)s^{-3/2}\,ds$.

Pairing increasing area square roots with decreasing body square roots minimizes the dot product by pairwise swaps. A nonnegative decreasing weight vector is a nonnegative combination of prefix indicators. Thus replacing the increasing areas in this dot product by $u(e)$ gives a lower bound. This sorting changes neither the assignment of bodies for the compatibility tests nor any wall maximum. The resulting expression is concave in $e$, so a single body list proving bounds at $e=0,d$ proves their linear interpolation on the whole closed interval.

For the arithmetic write $R_i=2|K_i|$ by shoelace, sorted decreasingly only for the numerical sum. At $e=s/1000$ with $s=0,40$ take
$$
 (b_i)=(1000-9s,1000,\ldots,1000,1000(10-m)+9s).
$$
These are $9000u_i(e)$. In units of $1/D$ the checker uses
$$
 \sum_i\left\lfloor\sqrt{2R_i b_i/9000}\right\rfloor-\sum_n Z_n . \tag{3}
$$
All squared distances, hull areas, wall supports $-y,x,y,-x$ and rounded radicals are computed by integer arithmetic.

## 3. Exhausting the contact graphs

Index the $k$ wall groups in cyclic order starting at zero, followed by the interior groups. The **rim** consists of every consecutive pair modulo $k$. These pairs are actual contacts because the two groups on either side of a tip share the initial edge of positive length. Let $c_i$ count square corners in the wall interval of group $i$, so $\sum c_i=4$. Rotate the starting tip's side to the bottom; the wall indices for $i$ are then
$$
 \sum_{j<i}c_j+v\pmod4,\qquad 0\le v\le c_i,
$$
in bottom, right, top, left order. All such words are tested up to cyclic shift and reversal: changing the first tip, rotating and reflecting realize these operations. At a fixed word use the permutations $i\mapsto r\pm i\bmod k$ preserving the word together with arbitrary permutations of interior labels. Under a wall symmetry, bodies rotate or reflect with the normals, preserving every comparison. This is a reduction of the tested classes, not a symmetry hypothesis on the drawing.

If a list works for the complete graph it works for the entire word. For the other words we use simple disk triangulations as **supergraphs**. Here are the details for completeness, including the case of repeated contacts.

1. Draw one edge per pair sharing at least one arc. Choose one short transverse crossing per such pair, away from vertices. Within each connected group join the ends of its crossing stubs to each other and, for a wall group, to a wall point, by a finite tree. Polygonal paths in the open group can be subdivided at crossings and trimmed; one may use the regular boundary for the short terminal stubs. A small thickening of a tree gives a disk, or a half-disk against one wall interval, in which the stubs can fan out from a single representing vertex in their cyclic order. This gives a simple drawing in a disk. Redraw rim edges along the boundary. The contact graph is connected, for paths crossing interfaces away from vertices join the groups.
2. Add noncrossing edges without new vertices until maximal. A cut vertex would have consecutive incident edges leading into different components after its deletion; their other endpoints are nonadjacent and could be joined within that sector. At a rim vertex the forbidden exterior sector is not needed, since the two rim neighbors remain connected around the rest of the rim. Thus face boundaries are simple cycles. For a nontriangular inner face, any already present chords between its boundary vertices lie on the other side of the cycle on the sphere and form a noncrossing chord family. Complete this family combinatorially to a polygon triangulation and choose an ear vertex, using a leaf in the dual tree of triangles. No existing chord of the family is incident to that vertex. A fan from it inside the original face adds edges without duplicates, contradicting maximality.
3. Generate the no-interior-vertex case recursively by the triangle at the first-last side of a polygon. For each new interior vertex $v$, insert it in every old triangle in turn, then close under flips $vab,abc\to vac,vbc$ when $vc$ is absent. In any desired triangulation delete $v$. Its distinct neighbors bound a simple polygonal hole. The complementary-chord argument above triangulates this hole without duplicating edges. In that smaller triangulation insert $v$ into one hole triangle and grow its star by flips along the dual tree of the hole. At each frontier diagonal the far third vertex has not yet been reached, since the diagonal separates the polygon, so the flip is legal. This recovers the desired triangulation. Keeping the triangular faces during generation and passing to edge sets only at the end therefore covers every simple completion.

### Exceptions and proper subgraphs

The exceptional completions all have $m=9$, $k=8$ and word $01010101$. For $J=\{1,3\},\{1,5\},\{1,3,5\}$ use the graphs
$$
 G_J=\mathrm{rim}\ \cup\ \{\{i,8\}:0\le i<8,\ i\notin J\}
       \ \cup\ \{\{j-1,j+1\}:j\in J\}
$$
with peripheral indices modulo eight. Including the word symmetries yields ten labeled exceptional graphs, all of which the checker confirms are completions. Every exceptional graph has eight nonrim edges. Delete each of these edges separately and demand an ordinary certificate for the remaining graph, not just for a chosen set of likely omissions. These 80 checks (with duplicates pooled) cover every proper subgraph retaining the rim. Missing rim contacts are impossible by the tip argument. Hence a surviving actual simple graph must equal a full exception.

The [replay](verify.txt) gives these counts where disk enumeration was needed. The last column counts tested nonexceptional labeled completions summed over the indicated words, before the separate omission tests.

| $m,h$ | Words requiring disks | Labeled disk edge sets per word | Nonexceptional checks |
|:--|--:|--:|--:|
| 8,0 | 5 | 132 | 660 |
| 8,1 | 1 | 330 | 330 |
| 9,0 | 9 | 429 | 3861 |
| 9,1 | 7 | 1287 | 8999 |
| 9,2 | 3 | 4620 | 13860 |
| 9,3 | 2 | 19152 | 38304 |

For each such word, `verify.py` forms the pool of labeled nonexceptional completions and any required single-edge deletions. A bit for each pool member records coverage. The mask for a pair has ones exactly where that pair is absent. For a compatible graph $E$ transported by permutation $p$, intersect the masks for the images of all pairs outside $E$. This is exactly the set of pool members contained in $p(E)$. Take the union over permitted permutations and verified lists, requiring all bits covered. All other tested words have complete-graph certificates.

## 4. Numerical bounds and the component sum

For each component the following are lower bounds for $\ell$ at the two endpoints in the interpolation argument. For $m=9$ this table excludes the full exceptional graphs but includes their tested proper subgraphs.

| $m$ | 0 | .04 |
|--:|--:|--:|
| 2 | .590800 | .472650 |
| 3 | 1.120000 | .990000 |
| 4 | 1.550000 | 1.440000 |
| 5 | 1.970000 | 1.890000 |
| 6 | 2.360000 | 2.290000 |
| 7 | 2.790000 | 2.716500 |
| 8 | 3.310500 | 3.200000 |
| 9 | 3.901100 | 3.661100 |

For $k\le2$ use the direct estimates in Section 1 and concavity of $q$. For $k\ge3$ the checker verifies (3) at both endpoints on the same body list for every required coverage test. With at least two components, (1) gives the following minima of the sums of the table entries, considering all sorted group-count lists with $m_j\ge2$ and $\sum m_j=8+t$.

| $t$ | Lists | 0 | .04 |
|--:|--:|--:|--:|
| 2 | 4 | 3.901300 | 3.672650 |
| 3 | 5 | 3.971600 | 3.661800 |
| 4 | 5 | 4.132400 | 3.707950 |
| 5 | 3 | 4.333200 | 3.780600 |

Allowing each component the full possible deficit $e$ only weakens a lower bound. Add $6e$ **once** after summing. Since $6d=.24$, interpolation excludes all disconnected graphs under the strict threshold, and the single-component nonexceptional bound gives $L+6e\ge3.9011$ as well.

For the three exceptions in the stated order, the endpoint scores from [the exceptional body lists](exceptional.json) are
$$
 (3.883298,3.819899),\qquad
 (3.890031,3.826062),\qquad
 (3.889515,3.838163).
$$
Adding $1.6d=.064$ at the second endpoint proves the sharper estimate in the statement.

## 5. Recovering the actual incidence

For a full exception the connected interface has eight tips and cycle rank one. Euler's relation and the degree sum give eight interior triple vertices and 16 edges after suppressing bends. These 16 edges support exactly 16 distinct contacting pairs, so no pair can be repeated on two edges.

There is a single cycle with trees attached. Every branch leaving the cycle must eventually reach a wall tip because there are no interior leaves. None lies inside the Jordan cycle, whose interior is therefore the unique off-wall face 8. Its number of cycle edges equals the degree of 8 in the simple graph, namely six or five; this also rules out a loop or two-edge cycle. Outside the cycle each tree attaches at one vertex only, as another attachment would give a second cycle. Branches preserve cyclic order in the annulus by disjointness.

For clarity, the nonwall boundary of a peripheral face between consecutive tips runs along the two routes toward the cycle up to their common branch point, if in one tree, or along both routes and the intervening cycle portion otherwise. Indeed cutting along the two routes leaves the sector by that wall interval; any further tree in its interior would have to end at another tip there. In particular each $j\in J$ has just its two rim contacts and therefore just two boundary edges away from the wall. Its arms must meet directly, at a vertex off the cycle. These forks are distinct by trivalence. They account for all $8-(8-|J|)=|J|$ vertices off the cycle. Each has just one remaining edge. Joining two of them directly would disconnect them from the cycle, so each remaining edge is a stem to the cycle. All other tips have direct arms. This establishes the asserted incidence without assigning any positive length to a merely completed edge.

## Replay

The 16 plain-text `bodies-xx.json` files contain 1,298 records $[m,c,(K_i)_i]$, where $c$ is a word string and each body is given by integer points. The exceptional file uses only the three body lists in the order above. The records are proposals: the checker uses their hulls and reconstructs all compatibility, mass, graph and endpoint comparisons itself. The computation needs Python 3.10 or later with assertions enabled, no solver or earlier files. From this directory in Bash:

```sh
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
```
