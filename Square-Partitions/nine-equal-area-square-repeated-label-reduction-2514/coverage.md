# Finite coverage and exact replay

These claims concern discrete data and scalar inequalities. In particular, **the numerical floors are not lower bounds for arbitrary square partitions**. See the [repair proof](repair.md) for where each comparison applies, the [concentration proof](concentration.md) for the hypotheses on discarded masses, and the [variational argument](theorem.md) for passage to finite-perimeter minimizers.

## 1. Checker and data

Run `python3 -B verify.py` with Python 3.10 or later, assertions enabled, and compare stdout byte for byte with [verify.txt](verify.txt). All inputs for this arithmetic are local readable JSON or Python. The 32 files `tests-00.json` through `tests-31.json` contain lists, each record occupying one line. The search, any floating-point optimization used to propose polygons and the order of trying proposals are **not** proof inputs. A proposed record is accepted only by the following exact tests.

* For $m<9$ the record is `[m,word,W]`, where `W` gives $m$ nonempty point lists with integral coordinate pairs. Each body is the convex hull of one list, divided by $D=10^6$.
* For $m=9$ it is `[9,word,start,[[end1,W1],...]]`. The start and successive ends are integers in units of $10^{-4}$. The intervals share endpoints and must strictly increase to 670, with start 10 or 32. Different intervals may use different bodies. A point, a segment and lower-dimensional cases are allowed.
* A word gives the square-corner counts of the wall intervals in cyclic order. There are $k$ digits, followed implicitly by $m-k$ off-wall vertices. Their sum is 4. The actual wall normals of interval $i$ have indices $\sum_{j<i} c_j+v\bmod4$ for $0\le v\le c_i$, starting with bottom and proceeding counterclockwise, so the support test on integral points uses $-y,x,y,-x$. This convention fixes the starting wall by a square symmetry.

## 2. Scalar guards

[scalars.py](scalars.py) uses `Fraction` and integer square roots. For nonnegative rational $x$, `lo(x)` and `hi(x)` are
$$
 \frac{\lfloor\sqrt{\lfloor10^{28}x\rfloor}\rfloor}{10^{14}}
 \quad\text{and}\quad {\rm lo}(x)+10^{-14}.
$$
It verifies $3.14159265<\pi<3.141592654$ by Machin's identity
$\pi=16\arctan(1/5)-4\arctan(1/239)$, with 14 alternating terms per arctangent and total error $<20/5^{29}$. For the clipped-disk guard it uses 32 terms of
$$
 \arcsin t=\sum_{j\ge0}\frac{\binom{2j}{j}}{4^j(2j+1)}t^{2j+1},
 \qquad t=.59,
$$
with omitted positive tail bounded by $t^{65}/(1-t^2)$. In addition to the wall-charge, normalization and concentration guards it checks the many-component floor, the derivative losses, the trigger and the small-range saving.

For several components the check in `components()` uses every tuple $2\le m_1\le\cdots\le m_t\le8$, $\sum m_i=8+t$, for $2\le t\le5$. Each possible stressed size is checked against its own loss allowance at $z=0,.0573,.067$. For $m=2$ the stressed term is the rounded square profile $q(z)$, not a zero endpoint from the placeholder second slot in `TABLE[2]`. For $m\ge3$, $k\le2$, all $m-2\le h\le\min(3,m-1)$ are checked directly against the same table. The remaining $k\ge3$ cases use `component` below.

## 3. Body tests and directions of rounding

[network.py](network.py) computes the convex hull by monotone chains, then integer twice-areas $H_i$ by shoelace, and $Z_0=D W$ as the sum of the four maximal wall supports on the integral scale. Compatibility of $i,j$ means **every** cross-distance squared between their hull vertices is at most $D^2$, sufficient on the entire bodies by convexity. The accepted edge set is precisely the compatible pairs, or their intersection over all intervals. Repeated arcs between the same pair require no additional distance conditions.

For $3\le m\le8$, sort $H_i$ decreasingly in the dot product alone. For $\sigma=0,67$ use
$$
 (b_i)=(1000-9\sigma,\ 1000,\ldots,1000,\ 1000(10-m)+9\sigma).
$$
These are $9000v_i(\sigma/1000)$ in the [component argument](repair.md). The checker demands the integer floors
$$
 \sum_i \big\lfloor\sqrt{\lfloor 2H_i b_i/9000\rfloor}\big\rfloor-Z_0
$$
at least the two table entries in millionths. The wall maxima and compatibility are always computed **before** sorting.

For $m=9$ there is no sorting. The certificate checker `single` computes
$$
 u_i^-={\rm lo}\big(H_i/(2D^2)\big),\quad
 U^+={\rm hi}\big(\max_i H_i/(2D^2)\big)\le1,\quad
 V^-=\tfrac23\sum_i u_i^--Z_0/D.
$$
If $M_i$ is the largest squared distance within a hull on the integer scale, it requires $M_i\le D^2$ and takes $\delta_i^+=\min(1,{\rm hi}(M_i/D^2))$. For a proposed degree bound $d$ on receiver $i$ let
$$
 \alpha_i^-=\frac{{\rm lo}(3.14159265\,\beta_i)}{1+d}.
$$
Here $\beta_i$ is 4 for an off-wall receiver, 2 for a wall interval with corner count zero, otherwise 1. Initially take the largest $d\le8$ with $\alpha_i^-\ge6\,{\rm hi}(s)$ for the start $s$. For each interval decrease that bound as necessary until at every endpoint $z$ and at $b=.0573$ if interior,
$$
 V^- - 2U^+\big(\tfrac13-{\rm lo}(a-z)\big)
 + \max\{\alpha_i^-,\,2u_i^-+(1-\delta_i^+)\alpha_i^-\}
 \big({\rm lo}(\min(z,b))+{\rm lo}((z-b)_+)\big)>3.901.
$$
A positive degree bound must be found for every receiver. Decreasing $d$ later can only increase its coefficient, so all inequalities hold with the final common caps. Taking the minimum over receivers gives (5) of the repair proof, including when different receivers prefer different copy/merge choices. The reported floor uses the possibly weaker bound in force when each interval was checked.

## 4. Why the discrete coverage suffices

We use the disk-completion lemma of [2504, §3](../nine-equal-area-square-connected-chamber-topology-2504/theorem.md). Its prerequisites here are connected **groups of a single isolated component**, not connected original labels. The groups have successive distinct wall intervals, with rim contacts of positive length between consecutive groups. Choose one transverse crossing for each contacting pair; inside each group the ends can be joined by a tree, contracted inside a small regular neighborhood. This represents the simple contact graph in the disk, with boundary rim. Complete it without new vertices to a simple disk triangulation. As in 2504, maximality precludes cut vertices by adding an edge in a sector and precludes nontriangular inner faces by a fan from an ear avoiding previously present complementary chords.

The function `diag` recursively chooses the triangle at the first-last side when $h=0$. For a new off-wall vertex $v$, `disc` inserts it into every triangle and takes closure under legal flips growing the star of $v$. To see completeness delete $v$ in any desired triangulation, triangulate its simple link polygon without duplicating complementary chords, reinsert $v$ in one link triangle and grow along the dual tree of the link triangulation. Each frontier diagonal separates the remaining polygon, so the third vertex across it is not yet adjacent to $v$. The old triangles are stored until the last step; then `graphs` retains distinct edge sets. This is only a supergraph enumeration.

The user of the certificate may choose any completion. A test valid for it remains valid for the actual graph: cross-distance requirements only disappear on deleting edges, and degrees only decrease. In particular this coverage needs **no** equalities between actual and completed nonrim contacts. For each word:

* `words` takes all weak compositions of 4 into $k$ parts up to cyclic shift and reversal. Rotations of the starting point, reversal and square symmetries realize this normalization. The remaining permutations are precisely the tested shifts and reversals preserving the word, and all permutations of the off-wall labels. Transport bodies by the corresponding wall isometry on normals. This reduces classes; it assumes no symmetry of the drawing.
* If some record works for the complete graph with full caps $m-1$, it covers every graph of this word directly. Otherwise `mask_builder` indexes the full labeled completion edge sets. Each bit represents one graph. For each edge its absence mask and for each vertex its cumulative degree-at-most masks are computed exactly. For each permuted test intersect the masks for all forbidden edges and all degree caps; union these across permutations and records and demand every bit. Every tested record also includes the rim in its compatible set.
* The loops cover $3\le m\le8$, $0\le h\le\min(3,m-3)$, and $m=9$, $0\le h\le4$. They consume all supplied records and require data for every word. Counts from [verify.txt](verify.txt) are 315 classes, 272 covered directly, 69,880 labeled graph tests across the remaining classes, and 1,905 records overall. These are coverage counts; they do not count geometrically realizable partitions.

### Alternating eight-tip example

With two tips per side, take wall intervals $0,\dots,7$ counterclockwise from the leftmost bottom tip. Word `01010101` has single-wall intervals even and corners odd. Use interior vertex 8. Record 16 (one-based) in [tests-16.json](tests-16.json) has exactly the following compatibility intersection:
$$
 \{\{i,i+1\bmod8\}:0\le i<8\}
 \ \cup\ \{\{i,8\}:i\notin\{1,3\},\ 0\le i<8\}
 \ \cup\ \{\{0,2\},\{2,4\}\}.
$$
Thus the fork corners are 1 and 3 at the level of this **completion**. Its computed caps are $(6,4,5,4,6,3,6,3,8)$. A single initial polygon choice did not furnish the needed full-range exclusion. The record uses one list on $[.0032,.025]$, another on $[.025,.067]$, including $.0573$ in the latter check. Both lists are tested at $.025$. The computed lower floor for (5) is $3.901326892$. The checker also tests the graph and caps just specified. Symmetry transports this record to all four adjacent placements and compatible subgraphs. The other alternating possibilities are covered independently by the same mask union.

For comparison, the 1,143 single-list records with start $.001$ have floor $3.901012413$; the two single-list records with start $.0032$ have floor $3.901086744$. These strictly exceed the required $T$ only **in the large-satellite comparison ranges**. For smaller discarded mass the trigger and the mathematical 2504 threshold are essential.
