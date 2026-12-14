# Ten distances at a binary residue place: two rare distances (2785)

**Theorem.** Let $P$ be a set of $n\ge21$ distinct Euclidean plane points realizing exactly ten positive distances. Let $F$ be the field generated over $\mathbb Q$ by all ratios of nonzero **squared** distances. Suppose $F$ embeds into a complete discretely valued field $K$ of characteristic zero with residue field $\mathbb F_2$. Then two distinct distances each occur on at most $n$ unordered pairs.

No bound on the absolute ramification index, no number-field hypothesis and no restriction on the rational rank of the squared palette are imposed. In particular the conclusion holds if a number field containing the squared ratios has a prime of residue degree one above two. This is a sufficient arithmetic condition, not a statement that an arbitrary configuration has such a place.

**Corollary.** With the same field condition, at $n=21$ or $22$ there is no restriction on the number of distances. In fact for every $n\ge21$ the theorem holds with **at most** ten distances.

Indeed at most eight distances give at most twenty points by [2649], and exactly nine distances are covered by the all-rank corollary of [2764]. Under a failure, the diameter is rare by [2199]; eleven or more lengths would therefore cost at least $1+10(n+1)$ pairs. At 21 this is too many, and at 22 equality requires only one diameter pair, impossible by [2244, item 1][2244].

The proof is computer-assisted. It uses the prior exact classifications of Amit and Claude for two sizes of small subsets. The new finite test here is for **cross** distances on two parts, without any assumption that either part is a catalogue entry. Nothing here resolves unrestricted [Erdős–Pach #132](https://www.erdosproblems.com/132) or asserts priority.

## 1. The split board and two geometric obstructions

Call a distance occurring at most $n$ times rare. A label will mean a squared distance, counted on exactly the same pairs as the corresponding distance. We can suppose $P$ noncollinear since collinear sets of this order have at least $n-1$ distances. Suppose there are fewer than two rare distances. Write $D$ for the actual diameter. The diameter graph is a forest by [2199], so $D$ is rare and every shorter length occurs on at least $n+1$ pairs. Ignoring isolates, it is not a forest of stars: use [2244, item 2][2244], [2215], the all-deficit corollary of [2183], and [2086] for one, two, three, or at least four stars, respectively. In particular
$$
                            \mu(D)\ge4.                              \tag{1}
$$
A forest with at most three edges that is not a star forest consists of a four-vertex path and isolates, covered by [2244, item 1][2244].

Scale one squared length to one. As in [2535, §2][2535], choose this segment as horizontal unit base from the origin. Polarization puts every dot product in $F$. Write the sites as $(x_i,\sqrt{\delta}\,y_i)$ with $x_i,y_i\in F$, taking $\sqrt{\delta}$ to be the absolute vertical coordinate of one site off the base line. This works by dotting with that site's vertical component; $\delta>0$ belongs to $F$ and is the Gram determinant on the base and the chosen site vector. If $-\delta$ is not a square in $K$, the [nonsplit local theorem of 2538][two] applies directly. We henceforth assume it **is** a square.

The given embedding extends to $F(\sqrt{-\delta})$ by sending $\sqrt{-\delta}$ to a chosen square root in $K$: the polynomial is irreducible over the real field $F$. Thus directed complex side ratios in these coordinates also embed. Put $U_i=x_i+\sqrt{-\delta}\,y_i$, $V_i=x_i-\sqrt{-\delta}\,y_i$, interpreted in $K$. Then
$$
                 (U_i-U_j)(V_i-V_j)=|P_i-P_j|^2.
$$
Translate each list by its first entry and rescale each independently so the minimum valuation of its pairwise differences is zero. All entries are integral, both residue projections are nonconstant, and products still represent actual labels times one common nonzero scalar.

The two residues give a two-by-two board of cells. A product is a unit exactly for sites in opposite cells. Call those labels **root** labels; the others are **deep**. Each label belongs wholly to one class. Root pairs exist since the occupied cells do not fit in one row or column. They are two disjoint complete bipartite blocks of sizes $(a,b)$ and $(c,d)$, where $a\ge b$, $c\ge d$, $(a,b)\ge(c,d)$ lexicographically. Zero entries are allowed. In particular $a+c$ is the maximum row or column size. The greatest root length is maximal across each block where it occurs. By [2628] such bichromatic maxima in a block have at most as many pairs as its total population. Summing over disjoint blocks shows that the greatest root length is rare, hence it is $D$.

The following two restrictions hold for **any** split configuration as above, independently of multiplicities.

* **Ten sites require at least seven distances.** An equilateral triangle is impossible since a directed side ratio would be a root of $T^2-T+1$, which cannot reduce to a root over $\mathbb F_2$. Likewise no root of unity of odd order $k>1$ can be present: it would be a unit reducing to one, and $1+T+\cdots+T^{k-1}$ would reduce to one there.
  
  For the ten-site assertion use [Amit–Claude v3, Propositions 5 and 6][ac]: the 228 ten-site patterns with at most six distances suffice, and their 282 normalized squared-length solutions are complete. This is the computer-assisted input, including the authors' algebraic solution enumeration, not a fresh proof of its completeness. Our [core checker](cores.py) uses their exact [patterns] and [solutions][sols] at commit c2b14bc8c617fbcb1ef8eea993b1185acc4d5642. As in [their code][fewdist], the 45 entries are indexed by lexicographic unordered pairs, the first color has square one, and the coordinates in a field record are coefficients in increasing powers of a root of the displayed monic polynomial.
  
  Discarding every pattern with a monochromatic triangle leaves these (zero-based pattern, field degree) records:
  $$
  (4,4),(8,2),(19,2),(20,2),(20,2),(25,6),(63,2),
  (66,6),(76,5),(139,5),(219,6).
  $$
  One record may represent several choices of real root. In each record the **normalized squared labels themselves** span the full monomial coordinate space over $\mathbb Q$, checked by rational row reduction. Thus a defining root belongs to the field of squared ratios for every choice, not merely to an auxiliary field containing it. In all six records of degree at least four the defining polynomial has dyadic-integral coefficients and its values at 0 and 1 are units. Any root would be integral by monicity (at negative valuation the leading term strictly dominates), contradicting reduction. For the five quadratic records the discriminant is five times a nonzero rational square; this gives $\sqrt5$ and an integral root of $T^2-T-1$, again impossible.
* **Fourteen sites require at least eight distances.** The [same paper, Theorem 22][ac] lists exactly the triangular-lattice types and a regular 14-gon, a regular 15-gon minus one vertex, and a centered regular 13-gon at at most seven distances. In any noncollinear triangular-lattice subset two nonparallel sides have nonreal ratio in $\mathbb Q(\sqrt{-3})$, generating that field; this gives a primitive cube root of unity. For the polygon cases use two successive directed sides of the rim to obtain a primitive root of order 14, 15 or 13. Squaring in the first case gives order seven. Each is impossible by the odd-order obstruction. Collinear subsets of fourteen already have more than seven distances.

Write $r$ for the number of root labels. A row contains at least eleven points and only deep labels, so $r\le3$. At $r=1$ the whole active diameter graph comprises at most two stars since a full $K_{2,2}$ at $D$ is a cycle. Thus $r=2$ or $3$.

## 2. Two root labels

First note a complementary-pattern obstruction also used below. Let three noncollinear sites in one cell be anchors and consider opponents in the opposite cell. Their triples of distances to those anchors cannot include two complementary triples using $D$ and any one smaller length $M$ (interchanging $D,M$ in all coordinates). Indeed the two sites would be antipodal about the circumcenter $O$ of the anchors: adding their squared distances to each anchor gives the same sum. Write the two sites as $O\pm v$ and let the circumradius be $R$. Subtracting the squared distances shows the three anchor offsets from $O$ have fixed absolute projection onto $v$, with $v\ne0$. They therefore belong to two antipodal pairs on their circle, so two anchors are antipodal. Within either cell all distances are strictly below $D$. Consequently $2R,2|v|<D$, whereas
$$
                         R^2+|v|^2=(D^2+M^2)/2 ,
$$
a contradiction.

Assume $r=2$, with lengths $D,M$. Two anchors allow at most seven opponents: each of the four ordered assignments gives at most two circle intersections and the $(D,D)$ assignment at most one, since two common diameter neighbors make a cycle. Three anchors allow at most four opponents. For collinear triples this is the collinear part of [2535, §1][2535]: the projection must be a pair midpoint and the three possible squared gaps at the midpoints are $uv,u(u+v),v(u+v)$ for successive anchor spacings $u,v>0$, hence at most two midpoints and two heights each. For noncollinear triples the four complementary pairs of binary patterns allow one site each by the preceding argument and trilateration.

There cannot be a four-by-four block. Here are the details.

* If all four anchors are collinear then at any opponent's projection the anchors occur in two symmetric pairs, since each radius fits at most two anchors. Thus the extreme anchors both have distance $D$ to every opponent, impossible.
* Every noncollinear anchor triple has one constant column among the four opponents, by saturation of the complementary pairs. If a column is constant on all four anchors they lie on a circle about that opponent. Each other column has two of each entry (no triple can have a second constant column), producing two parallel chords by equal projections on the line of centers. There are only two noncrossing pairings of four points around the circle. Each pairing occurs at most once by the complementary obstruction and trilateration. This allows only three columns overall.
* Otherwise take a nonzero affine dependence $w_i$ of the four anchors $A_i$, so $\sum w_i=\sum w_i A_i=0$. For each omission $i$ leaving a noncollinear triple, the corresponding column constant on that triple differs at $i$. These columns are distinct, and
  $$
        \sum_j w_j |A_j|^2 = \sum_j w_j |A_j-X|^2
                          = \pm (D^2-M^2)w_i
  $$
  for the corresponding opponent $X$. The eligible $i$ are exactly the nonzero coordinates of $w$, by the cofactor formula for affine dependence in the plane. Three nonzero coordinates of common absolute value cannot sum to zero. Four require two of each sign, hence two columns with three $D$ entries and two with one, giving eight diameter edges on eight vertices in a forest.

Now $b\le1$: otherwise $a\le7$, $b\le3$, $c\le7$, $d\le7$, with $d\le3$ by the same four-by-four exclusion. This totals at most twenty. Also $d\ge2$ by the root cost $ab+cd\ge n+5$ from (1). Then
$$
    ab+cd\le a+b-1+cd = n+(c-1)(d-1)-2\le n+4,
$$
since $d=2$ implies $c\le7$ and $d=3$ implies $c\le4$. This excludes $r=2$.

## 3. Three root labels: the geometric input for the finite sieve

There are now seven deep labels. Hence $a+c\le13$ by the fourteen-site obstruction, and $n\le26$. Across a block order the root squared lengths as
$$
                  m,\quad m+1,\quad m+t,\qquad t>1,                   \tag{2}
$$
by scaling the positive gap between the two smaller squared lengths to one. This scaling is real and $t$ belongs to $F$ as a ratio of differences of squared labels. Write digits 0,1,2 for the three entries; digit 2 represents $D^2$ in this scale. Either cell internally uses at most seven squared lengths, all disjoint from (2), all positive and strictly less than $m+t$.

**Claim.** No opposite cells contain a four-by-seven or a five-by-six cross configuration. The proof below and in §4 uses only necessary conditions on four-by-six restrictions; it does **not** exclude all four-by-six configurations.

Four anchors in one cell with six opponents cannot be collinear. To see this, put the extreme anchors at $\pm h$ on a line. For an opponent of projection $x$, the range of squared distances (maximum minus minimum) is
$$
     W(x)=\max_{y\in A}(x-y)^2-\min_{y\in A}(x-y)^2
$$
for the four line coordinates $A$. It is strictly increasing for $x\ge0$: the farthest can be taken at $-h$, and the maximum of $(x+h)^2-(x-y)^2$ over $y\ne-h$ is the maximum of strictly increasing affine functions. The other half is reversed. Opponents using all three labels therefore have at most two projections, each with at most two heights.

If some opponent uses only two labels, there must be two symmetric pairs of anchors around its projection, necessarily zero. The extreme and inner squared radii differ by a fixed positive amount. At most one possible ordered pair of those radii avoids the diameter, yielding at most two sites; all pairs using the diameter together give at most one further site since the extreme anchors would share any such diameter neighbors. The three-label projections are now symmetric, with the same absolute height at opposite projections because the farthest distance is $D$. At most two such positions can be used: among any three there is an antipodal pair about the line midpoint. Both that pair and the extreme anchors have separation $<D$, making the farthest cross distance between them $<D$ by the triangle inequality, impossible. Thus even in this case at most five opponents are possible.

Conversely the six opponents cannot be collinear: for every anchor their distances along a line would use all three radii twice, with the extremes symmetric about the anchor's projection. This puts all anchors on one perpendicular. Consequently distinct row sites have different full rows; noncollinear anchor triples also distinguish columns.

Use a noncollinear triple of anchors $P_1,P_2,0$, with Gram matrix $G_0$ for $P_1,P_2$ and $\ell$ its two diagonal entries as a column. A column of squared distances to them is $m+(\alpha,\beta,\gamma)$, with increments in $\{0,1,t\}$. Put
$$
  \eta=(\alpha-\gamma,\beta-\gamma)^{\mathsf T},\qquad
  G=\tfrac14 G_0^{-1}=\begin{pmatrix}u&v\\v&w\end{pmatrix},
  \quad \Delta=uw-v^2.
$$
For the opponent $X$ the entries of $\ell-\eta$ are $2P_i\cdot X$, so $|X|^2=(\ell-\eta)^{\mathsf T}G(\ell-\eta)$. Writing $\eta=(p,q)^{\mathsf T}$ this gives the linear system
$$
 up^2+2vpq+wq^2+xp+yq+z=\gamma,                                      \tag{3}
$$
where $(x,y)^{\mathsf T}=-2G\ell$, $z=\ell^{\mathsf T}G\ell-m$. Since $\ell=(w,u)^{\mathsf T}/(4\Delta)$ we also require
$$
 2(wx-vy)+w=2(uy-vx)+u=0,\qquad
 m=-\frac{wx+uy}{8\Delta}-z,\qquad u,\Delta>0.                         \tag{4}
$$
For a fourth anchor $A P_1+B P_2$ with column increment $\tau$ require
$$
 Ap+Bq+C=\tau-\gamma,\qquad
 4C\Delta=(A^2-A)w-2ABv+(B^2-B)u.                                   \tag{5}
$$
These follow by subtracting the squared distance to the origin. No division by an unknown zero determinant is made: $G_0$ is positive definite. The **linear** coefficient matrix in (3) may nevertheless be singular; the sieve retains that possibility.

## 4. Exact extension sieve

Here is the completeness argument for [extensions.py](extensions.py). Column and row permutations only rename points. The three distance digits are **never** permuted.

**Three anchors.** Enumerate all six-element subsets of the 27 ordered triples of digits. Distinctness follows from trilateration. Keep lexicographic representatives under permutation of the three anchors. Use these necessary tests:

* At most one constant triple occurs, because the circumcenter is unique. Opposite binary triples using 2 and one smaller digit are excluded by §2.
* The graph of digit 2 has no cycle. At the three-anchor stage, each column with at least two 2s joins its marked anchor indices. A pair already joined through earlier such columns cannot be joined again. Specifically, on three indices the union of earlier marked subsets of size at least two is connected whenever nonempty. A new subset of size two inside that union or a full triple meeting it in at least two gives a cycle.
* No pair of anchor rows agrees in every column: this would place all six opponents on a perpendicular bisector. Nor can any two rows give just one fixed ordered pair of radii across all columns (two circles have at most two intersections).

This leaves 24,725 triple patterns. Form the six-by-seven matrix of (3), using the six coefficients followed by the right-hand side. Its signed maximal minors give the six Cramer numerators $U,V,W,X,Y,Z$ and the coefficient determinant $d_0$. Even at a singular parameter, **if the system has a solution** the numerators equal $d_0$ times its corresponding coordinates by the adjugate identity. Thus
$$
           2(WX-VY)+Wd_0,\qquad 2(UY-VX)+Ud_0                         \tag{6}
$$
both vanish by (4). If $d_0$ is identically zero, require instead that all maximal minors vanish: consistency then forces augmented rank at most five.

For the simultaneous necessary polynomial equations in $t$ take their rational polynomial gcd, with zero denoting no restriction. Remove all factors $t$ and $t-1$, and choose positive leading coefficient when nonzero. If every coefficient after shifting $t=1+s$ is nonnegative, a nonzero polynomial cannot vanish at a positive $s$. Otherwise keep it, without assuming a root exists. There are 5,103 remaining triple patterns.

The program computes minors by exterior multiplication in increasing column order. It packs integer polynomials by evaluation at $2^{96}$ and decodes by centered remainders. The coefficient $\ell^1$ norm of any entry is at most 8 (an increment difference has norm at most 2). Each maximal minor therefore has norm at most $6!\,8^6<2^{28}$, each expression in (6) at most $5(6!\,8^6)^2<2^{58}$. The later two- and three-row difference minors below have entry norm at most 4. All decoded coefficients are thus strictly within half the base. Gcd and shifting operate on coefficient tuples, not on evaluations at a single value.

**Four anchors.** Choose the first three noncollinear, and either require all triples noncollinear, or designate the fourth anchor as strictly between two of the first three. This suffices by §3: if there is a collinear triple, put its two extremes and the off-line site first. For any pair of anchor rows, recover all possible third rows from the retained triple list by all six permutations of row roles, sorting by the pair of column digits and permitting all interchanges tied on both. Intersect the possible fourth rows from every pair that must form a noncollinear triple with it. If collinearity is designated, require its intermediate row entry strictly less than the maximum of the two extremes in every column by strict convexity of squared distance. Reject cycles of 2s on the full four-by-six array.

Intersect the polynomial conditions of the relevant triples by gcd. Also subtract the first anchor row from each other row of squared increments and then subtract each resulting row's first entry from that row. The three resulting rows are evaluations of linear functionals on the opponent differences from the first opponent. They have rank at most two. For a designated collinear triple, put the two extremes first: the second and the fourth difference rows (indexed by the original anchors) are proportional. Use all corresponding three-row or two-row minors, respectively, as additional necessary polynomial equations.

Sort columns; canonicalize over all row permutations when no collinearity is designated, or just over exchanging the two extremes with the third and fourth roles fixed otherwise. There are 620 resulting role patterns. Generating every row order and sorting columns gives 12,276 distinct ordered-row keys. This dictionary forgets the role only for extensions; the final test restores every possible role.

**Extensions.** A four-by-seven array restricted to any six columns must lie in the dictionary. Its seven columns are distinct by the noncollinear triple. Sort them, join the two six-column keys with the same first five and distinct last columns, and require every other deletion to be present. For a five-by-six array every four-row restriction must be present. Join two such keys on the first three rows, permitting all interchanges within ties of their column triples. The two added rows are distinct because the six opponents are noncollinear. Require every other row deletion to be present. Up to all permutations of rows and columns these necessary tests leave respectively 91 and 26 candidate extensions.

**Final algebra.** For each extension it suffices to exclude one four-by-six restriction in all its surviving roles. The verifier may leave a restriction undecided. It uses only these exhaustive tests for particular nonzero gcds:

* $t^2-t-1$ and $t^2-3t+1$ admit no root in $K$ by reduction, as in §1. Remember that the ratio $t$ itself is in $F$.
* For a linear polynomial use its exact rational root. For $(t-2)^2,(t-2)(t-3)$ use the displayed roots. For $t^2-2t-1,t^2-4t+2,t^2-2$ use $1\pm\sqrt2,2\pm\sqrt2,\pm\sqrt2$, respectively, retaining only $t>1$. These are real computations, independent of any choice of embedding. For all other gcds the role remains undecided.

Fix a retained $t$. Duplicate $\eta$ implies duplicate opponents. Otherwise row-reduce (3) and the linear part of (5) separately. Inconsistency gives exclusion; if $(A,B,C)$ is not unique or (3) has nullity greater than one, leave the role undecided. With a unique solution or affine line for (3), impose both equations on the left of (4) and the second equation of (5). These are at most quadratic in the one free variable, so evaluation at $0,1,-1$ gives their coefficients. A nonzero constant is impossible, a linear equation fixes a value, and two nonproportional quadratics eliminate their leading terms to give a linear or constant test. For a remaining quadratic discard a negative discriminant or try both roots when the discriminant is a rational square, including zero. Leave the role undecided if all three constraints vanish identically on a free line, or the required square root is not handled. Recheck all three equations on every candidate.

Require $u,\Delta,m>0$. Compute the distances inside each cell in the two different coordinate systems. For differences $(i,j)$ among $(1,0),(0,1),(0,0),(A,B)$ the squared distance is
$$
                  (wi^2-2vij+uj^2)/(4\Delta);
$$
for differences $(i,j)$ of opponent vectors $\eta$ it is $ui^2+2vij+wj^2$, since $\eta$ differences are minus twice the two scalar products with the anchors. The union of these two lists must contain at most seven distinct squares, all positive, strictly smaller than $m+t$ and different from $m,m+1$. Any surviving solution leaves this role undecided. All computations are rational or in $\mathbb Q(\sqrt2)$, ordering by comparing squared magnitudes for opposite-sign summands.

Each of the 91 and 26 extensions has a restriction eliminated in **every** role, so neither extension exists. This proves the claim.

## 5. The last board

Recall $21\le n\le26$, $a\ge b$, $c\ge d$, $(a,b)\ge(c,d)$ lexicographically, $a+c\le13$, and $a+b+c+d=n$. The root population satisfies
$$
         2(n+1)+4\le ab+cd\le\binom n2-7(n+1) .
$$
This counts two rich roots and the diameter, with seven rich labels off the blocks. Neither $(a,b)$ nor $(c,d)$ can dominate $(7,4)$ or $(6,5)$ coordinatewise by the claim. Looping $1\le a\le13$, $0\le b,c\le a$, $d=n-a-b-c$ with precisely these tests leaves only
$$
              (n,a,b,c,d)=(21,8,3,5,5),\qquad \mu(D)\le5,              \tag{7}
$$
as checked in [cores.py](cores.py). The last bound is $8\cdot3+5\cdot5-2\cdot22=5$.

The eight-by-three block uses at least two diameter pairs: deleting at most one site on the larger side would otherwise leave a seven-by-three block on two distances, excluded by the **geometric** bound of [2535, §1][2535]. A five-by-five block cannot use no diameter by that same bound. It cannot use exactly one either, as follows.

Remove the anchor incident to that one diameter, leaving a four-by-five block on two distances. The four-anchor proof of [2535, §1][2535] forces the anchors to form a rectangle and the assignments to be the constant pattern and the four two-and-two patterns separating opposite sides. In detail, for rectangle anchors $(\pm h,\pm k)$, $h,k>0$, the sums of squared distances on the two diagonals agree for each opponent; the nonconstant assignments therefore split along a coordinate axis. Each such assignment permits one point, and the constant ones together permit just the center. All five are necessary.

Thus one squared length is $h^2+k^2$. Every nonconstant opponent lies on a coordinate axis, and equality of one of its two squared distances to $h^2+k^2$ forces that coordinate to be $\pm2h$ or $\pm2k$. The other squared length then exceeds $h^2+k^2$ by $8h^2$ or $8k^2$, respectively. Both axes are used, so $h=k$.

Rescale this square to $h=k=1$. The removed anchor $(X,Y)$ must have squares in $\{2,10\}$ to four of $0,\pm2e_x,\pm2e_y$. If the origin is among these four, at least one opposite pair is included. The pair's mean square is $X^2+Y^2+4$, forcing $X^2+Y^2=2$ and the pair's two squares to be 2 and 10. Their difference forces one coordinate to have magnitude 1 and hence so does the other, repeating an anchor. If the origin is the omitted point, both opposite pairs are included; some pair has unequal squares or the anchor is the origin itself. Unequal squares again give the same mean and difference contradiction. This proves the two-diameter lower bound in the five-by-five block.

Every diameter lies within one of the two root blocks. Let $h$ now denote the number of nontrivial diameter components. Both blocks contain at least two diameter edges, so $h\ge2$. Because one component is not a star and hence uses at least three edges, (7) gives $h\le3$.

The case $h=3$ at this exact order is covered by the following published results on the original sites. Normalize the second-largest distance to one and let $w=\sqrt{D^2-1/4}-\sqrt3/2$ in that scale. If the minimum distance is at least $w$, use [2381] if two diameter isolates form a unit pair and [2363, item 1][2363] otherwise. If the minimum is less than $w$, use [2701] if some diameter isolate is unit to two distinct diameter mates of a common pivot, and [2686] if not. These last two do not restrict cuts. The forest, exact ten distances and order 21 required here hold in (7); no theorem on a deleted set is substituted.

Finally if $h=2$, each block contains exactly one nontrivial component. Their edge counts are two and two or two and three. A two-edge tree is a star and a three-edge tree is a star or a four-vertex path. Both stars are impossible by [2215]; the path and star are impossible by [2244, item 3][2244]. This finishes the proof. $\square$

## Reproduction

Use Python 3.10 or later with assertions enabled. Download the **raw**, byte-preserved [pattern file][patterns] and [solution file][sols] at the pinned upstream commit. The core script verifies their exact Git blob SHA-1 identifiers; no upstream code needs to be run. The second script needs no files. Run:

    python3 -IB cores.py L10.json solutions.json | diff -u cores.txt -
    python3 -IB extensions.py | diff -u extensions.txt -

For in-memory replay the first script also accepts, without command-line arguments, a JSON array of the two verbatim UTF-8 file strings on standard input. Only the Python standard library is used. The exhaustive computational portions are the exact extraction, board count and extension sieve, not a new proof of the cited catalogues or of the earlier rarity theorems.

[2199]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2363]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/ten-label-no-cut-three-and-few-edges-2363/theorem.md
[2381]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/ten-label-weak-cuts-three-or-more-diameter-components-2381/theorem.md
[2649]: https://github.com/blakestone-x/math/blob/0fb5c6b119fad4c93dedb45e303f056b3084377a/Planar-Distance-Sets/eight-distances-at-most-twenty-2649/theorem.md
[2686]: https://github.com/blakestone-x/math/blob/9344b3809c79e480128dfe8d573fdff7562aa0f0/Erdos-132-convex-lattice/twentyone-strict-no-seam-many-components-2686/theorem.md
[2701]: https://github.com/blakestone-x/math/blob/1c41c286e83c1a7e590597334f2c4f45ecbb6fd7/Erdos-132-convex-lattice/twentyone-three-component-selected-seam-2701/theorem.md
[2764]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/exact-nine-rank-four-2764/theorem.md
[2086]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2535]: https://github.com/blakestone-x/math/blob/09bdb0cb282a94dc2d9b0c34c42a108757b5018c/Erdos-132-convex-lattice/nineteen-site-split-binary-residue-field-2535/theorem.md
[two]: https://github.com/blakestone-x/math/blob/5c15a7e97226e31215e4f642384d6e882fe4d8bb/Erdos-132-convex-lattice/small-separated-clusters-and-binary-norm-residues-2538/theorem.md
[2628]: https://github.com/blakestone-x/math/blob/aa50762ab6282d7e755a55ffc46aed6c0e3403ca/Erdos-132-convex-lattice/strictly-convex-bichromatic-max-2628/theorem.md
[ac]: https://hexagonmath.org/pdf/2610.00534v3
[patterns]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/L10.json
[sols]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/data/solutions.json
[fewdist]: https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/fewdist.py
