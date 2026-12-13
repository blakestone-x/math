# Eight equal areas: the only short embedded tree incidence

**Theorem (computer-assisted topology gate).** Partition the unit square by one finite embedded tree as defined below into eight faces, each of area $1/8$. If its interior length $L$, counted once, is **strictly below $3.598109$**, then its wall tips are all on open sides, two per side, and its interior branch vertices are all trivalent. The incidence, up to square symmetries, is the following:

* At each square corner the two nearest tips on its incident walls connect to a common interior branch vertex.
* The resulting four branch vertices have one remaining link each. The two on the right connect to one middle vertex and the two on the left to the other, after rotating as necessary.
* The two middle vertices are joined by one edge.

Call this the Cox incidence, after the numerical candidate of [Cox and Flikkema (2010), Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf); see also [Cox's table, p. 4](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4). This identifies the combinatorics, **not the geometry**. No equilibrium, angle, reflection symmetry, curvature or convexity hypothesis is needed.

The separate [Cox-incidence calculation, 2443](../eight-equal-area-square-cox-tree-uniqueness-2443/theorem.md), if verified, then implies uniqueness up to square symmetries, relabeling and null changes among *pressure-balanced* embedded trees with $L\le3.598$. That is a smaller **inclusive** cutoff. Its manifest SHA-256 is **f47934f1d29ad2409ef776dce71afddc307573f5d04ecfae2e0ee7201adc5c99**. This topology proof uses no theorem or checker from that packet. Neither conclusion is an unrestricted optimality statement.

## 1. Precisely which trees

The graph in the closed square is connected and acyclic. Each edge is a simple regular piecewise smooth rectifiable arc of positive length, with distinct endpoints, and there are no unintended intersections. Its boundary contacts are distinct points of degree one, called tips. **They may be square corners.** There are no wall subarcs. The other vertices are interior, and after suppressing degree-two bends all have degree at least three. The faces are the connected open complementary regions in the open square. They, not unions of several faces of a repeated label, have the eight prescribed areas. We do not include wall vertices with multiple branches, coincident tips, interior dangling edges, cycles or disconnected interface graphs.

Let $k$ be the number of tips. Add the square boundary to the tree, subdividing at tips and corners **without counting an existing corner tip twice**. A tree has one more vertex than edge, and adding the boundary adds $k$ more edges than new vertices. The augmented graph is connected, so Euler's formula gives $k$ faces inside the square. Thus $k=8$.

Index tips $T_i$ counterclockwise modulo eight. The face on the open wall interval $T_i$ to $T_{i+1}$ has as the rest of its boundary the unique path between those tips. Indeed that path is a crosscut. A branch entering the region on the interval side would have to terminate at a leaf there, since it cannot rejoin the path or continue forever. There is no such leaf. Thus the Jordan domain on that side is a face, meeting the boundary only along that closed interval. All eight intervals therefore account for distinct faces, which we label $i$.

## 2. Edge splits, including nontrivalent vertices

Delete an edge, retaining its endpoints. The leaves of the two resulting tree components, counted here only among the original wall tips, give two nonempty sets. Each set occurs in one cyclic block of tips: otherwise two paths in the disjoint components would join alternating boundary points, impossible by Jordan separation. An arm at a tip separates that singleton; an edge between interior vertices has at least two original tips on **each** side since each endpoint has at least two other branches and each such branch contains a tip.

An edge is incident to face $i$ exactly when deleting it separates $T_i$ from $T_{i+1}$, by the unique-path description. It is therefore incident to the two faces at the transitions between its blocks. In the octagon whose vertices are the eight faces in cyclic order, the arms give the eight rim pairs $(i-1,i)$, and every edge between interior vertices gives a diagonal. The two transition indices determine the unordered leaf split.

This encoding has no repeated contacts. For two different edges, deleting both leaves two outer components and a middle component. Each outer component contains an original tip. The middle component does as well: at the common endpoint of adjacent edges there is a third branch, or at a middle endpoint of two nonadjacent edges there is a branch besides the two path directions. Such a branch leads to a tip. The two unordered splits are hence distinct. Suppression of degree-two vertices before this argument is important.

Root the tree at one tip. The tip sets on the sides of the internal cuts away from the root are nested or disjoint, by the rooted tree order. They are also intervals in the remaining linear order of tips. The corresponding diagonals are therefore noncrossing: interleaving four distinct ends would make the intervals overlap without nesting. Endpoints may be shared.

Consequently the full contact graph is the rim and a **subset** of pairwise noncrossing diagonals. Any such subset in an octagon has at most five entries: triangulate the remaining polygonal regions, or use the usual count $8-3$. We need only a safe superset, not realizability of every listed graph. The [checker](verify.py) enumerates all subsets of sizes zero through five from the 20 diagonals, rejecting precisely pairs with interleaving ends. There are **903** subsets, of which 132 are full triangulations. This tests the incomplete sets directly, including the possibility of a collapsed middle edge. It does not infer that a tree with a particular completion has every adjacency in that completion.

## 3. Wall words, including corner tips

For open-side tips, put $c_i$ equal to the number of square corners on the interval from $T_i$ to $T_{i+1}$. Normalize the side containing $T_0$ to the bottom. Starting with wall number $s=0$ and numbering walls bottom, right, top, left modulo four, give face $i$ incidence on walls
$$
 s,\ s+1,\ldots,s+c_i\pmod 4,
$$
then replace $s$ by $s+c_i$. These are exactly its positive-length wall contacts. Repeated incidences of a face on a wall need no multiplicity in the maximum support used below.

If a tip itself is a corner, assign that corner to **either** of its two neighboring intervals. This rule can be realized for bookkeeping by shifting the tip an arbitrarily small distance along one incident side: shifting forward in the positive traversal leaves the corner in the preceding interval, and shifting backward puts it in the following interval. Do this independently for all corner tips in disjoint boundary neighborhoods not containing any other tip or corner. No change of the actual tree is being made. For each original positive-length wall contact choose an interior point of its trace away from tips and corners. There are finitely many such traces, so all shifts can be small enough to keep these points in their original intervals. The word of the shifted order thus gives a **superset** of the original positive-length wall incidences under every assignment. This also specifies the starting wall when $T_0$ is a corner. The only consequence of an extra wall incidence is an enlarged wall charge, which is safe.

All words are nonnegative eight-tuples of sum four. The checker enumerates 330 such tuples. Cyclic reindexing and reflection allow the lexicographically smallest cyclic shift of a word or its reverse, giving 29 word orbits. The labeling here is by **face**, so on a word fixed by the action the permutations on its diagonals are exactly
$$
 i\longmapsto \epsilon i+r\pmod8,\qquad
 \epsilon\in\{-1,1\},\quad 0\le r<8,\quad c_{\epsilon i+r}=c_i\text{ for all }i.
$$
A shift simply chooses a first interval and rotates its starting wall to the bottom. A reversal is implemented by a square reflection, with the same choice of first interval. The transformations preserve incidences and the distances and areas of any transported body lists. For each canonical word the checker takes the lexicographically least diagonal set under this stabilizer. There are 18,917 joint types, including 2,785 triangulation types. For the alternating word alone there are 24 triangulation types.

## 4. Direct lower certificates

For a word $c$ a witness is eight nonempty integer point lists. Let $K_i$ be their convex hulls and $h_i(n)=\max_{x\in K_i}x\cdot n$. Put $D=10^6$. Mark a pair $i,j$ compatible if all points $x\in K_i,\ y\in K_j$ satisfy $|x-y|\le D$. It suffices to test all vertex pairs, by convexity. If every true contact is compatible, then
$$
 D L\ \ge\ 2\sum_{i=0}^7\sqrt{|K_i|/8}-\sum_n Z_n,
 \qquad
 Z_n=\max_{i\text{ incident to wall }n}h_i(n) .
$$
The incidence in $Z_n$ may use the supersets of §3. Indeed the anisotropic isoperimetric inequality on each face, extended by zero beyond the square, bounds its full outward support integral below by $2\sqrt{|K_i|/8}$; see [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Translating the body does not affect that integral by constant flux. For a segment or point translate to include zero to obtain the trivial nonnegative bound. On the two sides of a compatible contact the supports at opposite normals sum to at most $D$. Each unit wall costs at most $Z_n$, proving the claim by addition.

The checker computes exact hulls, all 28 pair tests, and the four wall maxima from the support coordinates $-y,x,y,-x$. For twice the signed hull areas $R_i$ by the shoelace formula the integer score is
$$
 C=\sum_i\left\lfloor\sqrt{R_i/4}\right\rfloor-\sum_n Z_n\ \le\ D L .
$$
The integer square root of $\lfloor R_i/4\rfloor$ gives each radical floor. Every witness must cover the rim. It excludes **all** noncrossing subsets of its compatible diagonal pairs, after the joint reindexing in §3. No claimed grouping of the cases is trusted.

The seven plain-text files named **polygons-0.json** through **polygons-6.json** contain 25 witnesses each in the format $[c,(K_0,\ldots,K_7)]$, with points listed before taking hulls. The [replay](verify.txt) gives minimum score 3,598,109 and 18,916 exclusions. The only joint type not excluded is
$$
 c=01010101,\qquad
 \{02,04,06,24,46\},
$$
where $ij$ denotes the unordered pair. This is written as one representative; the code compares its canonical key. The witnesses were suggested by numerical searches, including a rescaled point list for the missing central diagonal. All coverage and margins are checked from these integer points alone.

## 5. Identifying what remains

At $L<3.598109$, every corner assignment would have to give an alternating word. If there is at least one corner tip, fix the assignments of all the others and vary that one assignment, keeping the same tip numbering. This changes just two neighboring counts, by $+1,-1$. The only two alternating words on the fixed indices differ in all eight entries. The two assignments therefore cannot both be alternating. This rules out every corner tip, even with several simultaneous corner incidences.

The alternating word with open-side tips gives two tips per wall. The five distinct internal contacts give exactly five internal edges, hence 13 edges and 14 vertices in the tree. Of these vertices eight are leaves and the six interior degrees sum to $2\cdot13-8=18$, so all six are trivalent.

For each odd face the only contacts are its two rim edges. Its path thus comprises the two arms meeting at a common vertex. The resulting four vertices are distinct because all interior degrees are three. Each has one remaining link. Two of these vertices cannot attach directly to each other, since that would already be a separate component with four arms. The remaining two vertices must be joined by an edge, and each receives two of the links. The four branch links cut off successive pairs of tips and give precisely the diagonals $02,24,46,06$. The remaining diagonal $04$ separates tips $T_1,T_2,T_3,T_4$ from the other four, hence pairs the two right corner vertices and likewise the two left ones. This is exactly the incidence in the theorem. It proves only what any such short embedded tree must look like combinatorially.

## Reproduction

From this directory in Bash with Python 3 and assertions enabled:

~~~
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
~~~

No optimizer, archive or external enumeration is used by the checker. The additional pressure-balanced corollary requires the separate 2443 proof and replay; it does not follow from topology alone.
