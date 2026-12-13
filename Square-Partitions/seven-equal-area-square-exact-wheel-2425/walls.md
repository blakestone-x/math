# The wall words of a short hexagonal wheel

**Wall lemma.** Suppose an embedded hexagonal wheel partitions the unit square into seven equal areas. If its interior interface length, counted once, is at most $T=3.2808=4101/1250$, two opposite sides have two tips each and the other two sides have one each. In fact every other wall pattern costs at least $3.280917$. Equilibrium is not required.

An embedded hexagonal wheel consists of an interior simple cycle with six specified successive vertices, and a single arm from each vertex to a distinct tip on an open side. Except for these tips everything is in the open square; all twelve edges are simple, regular piecewise smooth arcs without unintended contacts. The seven faces are the chambers. In particular we do not allow identifications of boundary tips, arms of length zero or a cycle meeting the wall. These would not be embedded wheels. The unrestricted minimizer reduction is a separate theorem.

## 1. The 16 orbits

The arms in the annulus between the inner cycle and the outer square cannot permute the cyclic order. For instance cutting the annulus along one arm gives a disk in which two remaining disjoint arms cannot have alternating ends. Number tips $T_i$ counterclockwise, $i$ modulo 6. Let exterior chamber $i$ contain the wall interval from $T_i$ to $T_{i+1}$ and let chamber 6 be the center. The twelve contacts in order are
$$
 (i-1,i)\quad(0\le i<6),\qquad (i,6)\quad(0\le i<6).
$$

Let $c_i$ be the number of square corners strictly between those tips along that interval. Distinct tips on open sides imply $c_i\ge0$ and $\sum c_i=4$. This counts *all* corners, including when one interval contains several. Conversely every such word describes a possible tip order: start on the bottom side and step forward $c_i$ wall transitions before placing the next tip. For repeated visits to the bottom after all four transitions, place those last tips before the starting tip along that side. Finite strings of tips can always be spaced in the necessary open intervals. This makes no assertion of equal-area feasibility.

Normalize the wall of the starting tip to the bottom by a square rotation. Changing the starting tip cyclically shifts the word, and reversing the traversal by a square reflection reverses the word up to shift. We therefore use the lexicographic minimum over all shifts of the word and its reverse. This only reindexes drawings or applies square symmetries, not arbitrary rotations of the actual square. The [checker](walls.py) enumerates all six entries in $\{0,1,2,3,4\}$ with sum four and finds 16 orbits. The word $011011$ has exactly the tip counts asserted. All other orbits are covered below.

## 2. The support inequality and the witnesses

Give each chamber $j$ a nonempty compact convex polygon $P_j$, allowing a point or a segment, and let $h_{P_j}(n)=\max_{v\in P_j} v\cdot n$. For each contact $e$ of $i,j$ assign capacity $b_e\ge0$ so $|v-w|\le b_e$ for all $v\in P_i,w\in P_j$. For each of the four outward wall normals $n$, let $Z_n$ be the maximum support at $n$ among chambers meeting that wall in an interval. For the edge lengths $x_e$ we have
$$
 \sum_e b_e x_e\ \ge\ 2\sum_j\sqrt{|P_j|/7}-\sum_n Z_n. \tag{W}
$$

Indeed use the planar anisotropic isoperimetric inequality on each chamber extended by zero outside the square, see [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Its outward support integral is at least $2\sqrt{|P_j|/7}$. Translating a polygon changes the integral by zero, by constant-vector flux; degenerate polygons give the nonnegative bound by translation to include zero. Across an edge the two supports in opposite normals sum to at most $b_e$, while each unit wall costs at most $Z_n$. Summation proves (W).

[The data](walls.json) contain one row per excluded orbit: the word and seven lists of integer points whose convex hulls are the $P_j$. Use $b_e=D=10^6$ for every edge. The checker takes exact hulls and verifies the squared distance constraints on every relevant pair of vertices, sufficient by convexity. Starting at wall 0 (bottom), each exterior chamber at current wall $s$ contributes to walls $s,\ldots,s+c_i$ modulo 4, then replace $s$ by $s+c_i$. The corresponding supports in order are maxima of $-y,x,y,-x$. Repeated incidences do not change a maximum.

For twice the integer polygon areas $R_j$ from the signed shoelace sum, (W) gives $D L\ge C$ with
$$
 C=\sum_j\left\lfloor\sqrt{2R_j/7}\right\rfloor-\sum_n Z_n.
$$
The [integer replay](walls.txt) gives the following scores in millionths of unit length:

| Word | Score | Word | Score | Word | Score |
|:--|--:|:--|--:|:--|--:|
|000004|3813930|000121|3527528|001102|3349952|
|000013|3739887|000202|3723190|001111|3328757|
|000022|3915751|001003|3681032|002002|3645096|
|000103|3695935|001012|3402597|010102|3282993|
|000112|3519078|001021|3408008|010111|3280917|

All exceed $3280800$, proving the lemma including at the cutoff. These 15 lists of points were extracted from the larger 2406 search and are included here in full. No graph enumeration, numerical optimization, area-error or other certificate assumption from 2406 is used: the complete wall check here needs only [walls.py](walls.py) and [walls.json](walls.json).
