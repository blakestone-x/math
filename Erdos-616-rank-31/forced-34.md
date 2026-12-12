# A (3,4) quartet is compulsory in every component

12 December 2026 · Proposed computer-assisted strengthening of the [rank-31 result](README.md)

Assume the hypotheses of the rank-31 theorem, in particular that no six vertices meet every edge. For a fixed edge $A$ form the collection

$$
\mathcal L_A=\{A\cap B: |A\cap B|=7\}.
$$

Call its members lines. They pairwise intersect since every triple meets. Join two lines when they meet in one point. For any line $P=A\cap B$ and any $i\in P$, some edge avoids $P\setminus\{i\}$. By the minimum-pair argument it yields a neighboring line meeting $P$ precisely at $i$. This applies to every representative $B$.

**Claim.** In each nonempty connected component there is a line $P=A\cap B$ with two companions of $A,B$ of type $(3,4)$ up to order. Consequently eliminating this one type would suffice for $t(31)=6$. We do not exclude individual occurrences of $(4,4)$.

## 1. The extra projection test

At $P$ choose one neighboring line $Q_i$ at each $i$. Call the seven choices a star and write $U_i=Q_i\setminus P$. Fix $Q=Q_i$ and take another star at $Q$, using $P$ at $i$. Denote the other six lines by $X_w$, for $w\in Q\setminus P$. Take $j\in P\setminus Q$. We have

$$
 w\notin Q_j\quad\Longrightarrow\quad
 j\in X_w\quad\text{and}\quad X_w\cap(Q_j\setminus(P\cup Q))\ne\varnothing. \tag{1}
$$

Indeed use labels $A,B,C,D$ with $P=A\cap B$, $Q=A\cap C$ and $Q_j=A\cap D$. Let $X_w=A\cap F$. In the notation of the [verifier](check.cpp) the hypothesis says $f_5=1,f_7=f_{13}=0$. The conclusions say $f_{11}=1,f_9\ge1$. The [additional test](pivots.cpp) takes all surviving traces with the indicated hypothesis and individually refutes the exceptions. It calls the recursive test after fixing that particular $F$, since every six-point request must remain answerable. An inconclusive trial is retried with larger lists. The program requires zero survivors. No further exclusions are inserted between tests.

This argument allows both types throughout. For instance every point used among the seven $U_i$ occurs at least three times. For a point $w\in U_i$ each missing row forces its label into $P\cap X_w$, of size at most four. Thus there are at most eleven used points. Indeed the degrees sum to 42 and the sum of their binomial coefficients of order two is at least $3\binom72=63$. On twelve points the maximum subject to degrees between three and seven is attained by $7,5,3,\ldots,3$, giving only 61. Larger supports give still smaller maxima by concentrating the surplus above three.

## 2. Two intersecting stars force a Fano plane in the uniform case

Now suppose the entire component avoids the asserted configuration. By the [rank-31 certificate](README.md), all its companion quartets have type $(4,4)$. The $U_i$ are six-sets meeting pairwise in four. This holds for every choice of the seven lines.

For the two stars make a six-by-six array indexed by $j,w$. Mark a row omission when $w\notin Q_j$ and a column omission when $j\notin X_w$. Each row omits two positions and each column omits two positions in its own direction. By (1) the marks do not overlap.

Let $r$ be the number of rows with any column omission and $s$ the number of columns with any row omission. Both are at most four by the [pair lemma](projections.md) applied to the six missing pairs relative to the seventh row. This also holds for sunflowers, with only two positions used. In the rectangle of these rows and columns there are $2r+2s$ marks. Thus $2r+2s\le rs$. With $2\le r,s\le4$ this forces $r=s=4$ and every position in the rectangle has exactly one mark.

Precisely two points of $U_i$ belong to every $U_j$. Each other point of $U_i$ is omitted twice in the rectangle and at most twice more outside it. The index $i$ was arbitrary, so every point used outside the common pair has degree between three and five. Removing the common pair leaves four-sets meeting pairwise in two. Their positive column degrees satisfy

$$
\sum d=28,\qquad \sum d^2=28+2\cdot2\binom72=112.
$$

If there are $n$ such columns, then $0\le\sum(5-d)(d-3)=112-15n$, while Cauchy gives $n\ge7$. Equality in Cauchy gives seven columns of degree four. Their omitted triples meet pairwise in one point and hence use every pair exactly once. This is the Fano plane. To see uniqueness, the three lines through a point pair the remaining six points. Each further line takes one from each pair. After naming one such line $000$, the other three have to be $011,101,110$.

Moreover each neighbor is unique at its prescribed point. Keep six of the seven rows and replace the seventh. The common points are still recognizable as the two columns of degree six, and all seven ordinary columns remain visible with degrees three or four. The missing row must contain the common pair and exactly the four ordinary columns of degree three. Thus it cannot change.

## 3. The set of sixteen points is preserved

The union of a line and its neighbors has size $7+2+7=16$. For adjacent $P,Q$ there are three of these points outside $P\cup Q$, forming the omitted triple $L$ at $Q$ in the star of $P$. We prove the star of $Q$ uses the same sixteen points.

Each $X_w$ contains $w$, four points of $P\setminus Q$ and two extra points outside $P\cup Q$. The extra pairs lie in a common three-set by the Fano description at $Q$. For each of the four ordinary $w$ in $Q\setminus P$, exactly three of the $Q_j$ miss $w$. The corresponding sets $Q_j\setminus(P\cup Q)$ are the three pairs in $L$. Indeed the three Fano lines through $w$ intersect $L$ in its three different points. By (1) the extra pair of $X_w$ meets all three pairs, hence is contained in $L$.

The four ordinary $w$ cannot all give the same extra pair. If two give the same pair, their omitted pairs in the four active positions of $P\setminus Q$ must be disjoint, since the corresponding $X_w$ meet in four points. At most two can have identical extras. Thus at least two distinct pairs occur in $L$ and determine the entire three-set. This proves preservation.

## 4. Finite contradiction on sixteen points

By uniqueness of the Fano plane and freedom to label $P$, fix the first star in standard form and take one specified neighbor $Q$. List all stars at $Q$ containing $P$. Choose the common pair in $P\setminus Q$. The other four positions there are active. The six rows $X_w$ omit all six possible pairs of active positions, in some order. In fact their extra pairs in $L$ intersect, so repeated missing pairs would force intersection at least five. Disjoint missing pairs require equal extra pairs, and missing pairs meeting once require distinct extra pairs. This leaves a permutation of the three extra pairs, after pairing complementary missing pairs. Apply the first implication in (1) to the omissions.

There are 36 possibilities. For each, the six other neighbors on each side are twelve distinct lines. No line can be a neighbor of both adjacent centers because distinct neighbors of a center meet in four points. Enumerate candidate stars at each of these twelve centers by the same transition.

Use the following necessary tests for any further line $R$ against a star at $H$.

- It meets the center and every neighbor.
- If it meets the center just once, it is the unique recorded neighbor at that point.
- If it meets a neighbor $J$ just once and $R\ne H$, then $R,H$ are different neighbors of $J$. They meet in four points and use different points of $J$.

Test both directions for pairs of stars. Discard candidates inconsistent with either fixed star. Repeatedly remove a candidate if at some other center no compatible candidate remains. An actual family would provide a surviving choice at every center throughout. In every one of the 36 cases a list empties, proving the claim.

## Verification

Run with assertions enabled in this folder. The C++ program includes the original checker and replays the entire certificate before the extra tests. The [vertex estimate](exteriors.md) uses the same pivot tests.

    c++ -O3 -std=c++17 pivots.cpp -o pivots
    gzip -dc proof.events.gz | ./pivots > actual.txt && diff -u final-results.txt actual.txt
    python3 -B fano.py | diff -u fano.txt -
    python3 -B fan_audit.py | diff -u fan_audit.txt -

The [first implementation](fano.py) uses binary dot products for the initial plane and enumerates missing pairs. The [second](fan_audit.py) uses translates of a cyclic difference set and grows stars from 45 candidate rows per point before filtering. The latter empties 24 cases in one simultaneous round and 12 in two. Both are internal calculations. [C++ record](final-results.txt) · [First output](fano.txt) · [Second output](fan_audit.txt)
