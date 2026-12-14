# Two rare distances at a split ternary metric place

Call a positive distance *rare* on $n$ distinct planar sites if it
occurs on at most $n$ unordered pairs. Let $F$ be the field generated
over $\mathbb Q$ by all ratios of positive squared distances. Assume
$F$ embeds in a characteristic-zero complete discretely valued field
$K$ with residue field $\mathbb F_3$. For noncollinear sites, after
normalizing one squared distance to one, let $\delta$ be the Gram
determinant of two independent differences, up to squares in $F^\times$.
The metric is **split** if $-\delta$ is a square in $K$.

**Theorem A (nineteen sites, computer-assisted).** If $n=19$ and the
metric is split, there are at least two different rare distances.

**Theorem B (twenty sites, computer-assisted).** If $n=20$ and the
metric is split, there are at least two different rare distances.

**Consequence.** At these two orders the embedding hypothesis alone
suffices, using [2540, §4][2540] in the nonsplit case. On a line
no hypothesis is needed: a point has at most one neighbor to its
right at any specified distance. No bound on the ramification at
three is required. This proves neither that arbitrary distance fields
admit the indicated embedding nor the unrestricted [Erdős–Pach
problem](https://www.erdosproblems.com/132).

The key issue is that two intersections of prescribed circles can
reduce to the same cell in characteristic three. We instead use the
**sign** of the first nonzero layer of a difference of squared
lengths. The [direction tests](directions.md) are local to a cell and
its two pairs of neighboring cells. They require no enumeration of
real point coordinates.

## 1. Labels and inherited inputs

Suppose there are fewer than two rare distances. By [2199] the diameter
graph is a forest, hence the diameter $D$ is rare and every other
realized length (label) has at least $n+1$ pairs. By [1930] there
are at least two diameter pairs. There are at most nine labels:
ten would require at least $2+9\cdot20>171$ pairs at nineteen and
$2+9\cdot21>190$ at twenty.

We will use the following bounds for any subset of a putative failure.
They pertain to the original set of order $n$, not to a new threshold
for rarity restricted to the subset.

| Number of labels in the subset at most | Size at most | Reason |
|---:|---:|---|
| $3$ | $7$ | [Erdős and Fishburn, Theorem 1][ef], also giving size at most five with two labels |
| $6$ | $8$ | [2533] followed by [2521] |
| $7$ | $13$ | [2513] |

For clarity, [2533] gives existence of a ten-site subset with at
most six labels if there is a nine-site one with at most six labels,
at these orders and with the full palette of size at most nine.
The classification in [2521] forces at least four rare lengths in the
full set. Similarly fourteen sites with at most seven labels force
at least four rare lengths by the classification in [2513].
We import these computer-assisted results with their stated catalogue
prerequisites, including the seven-distance core input of [2513].
The new computation below does not re-certify those catalogues.

## 2. The ternary board

Put the normalized pair at $(0,0),(1,0)$. Polarization puts all scalar
products of differences in $F$. Take $\delta$ to be the square of a
nonzero vertical coordinate (in $F$ by subtracting the square of the
horizontal projection from the squared norm). Scalar products with
the horizontal unit vector and the chosen nonhorizontal site show
that every point has form $(x,\sqrt\delta\,y)$ with $x,y\in F$.
Replacing the chosen independent differences changes the determinant
by a nonzero square over $F$, as does changing the squared-distance
normalization.

Suppress the embedding on elements of $F$. Choose $s^2=-\delta$ in $K$.
The two lists $x+s y$ and $x-s y$ have products of corresponding
differences equal to the normalized squared lengths, so neither list
has repetitions. Translate each list to start at zero, and multiply
it by a power of a uniformizer making the least valuation of its
differences zero. This is done separately, not assuming a common
minimizing pair. The resulting lists $U,V$ are integral, each using
at least two residues, and
$$
              (U_P-U_Q)(V_P-V_Q)=\Lambda |P-Q|^2
$$
with one common $\Lambda\in K^\times$.

Index the row and column of a cell by $X=\bar U$ and $Y=\bar V$
in $\mathbb F_3$. A pair is **deep** precisely when its scaled square
has positive valuation, i.e. it lies in a common row or column
(including a single cell). Otherwise it has **root color** $m$,
the nonzero residue of its scaled square. This is exactly the slope
between its cells: $(X_P-X_Q)^2=1$, so
$$
      m=(X_P-X_Q)(Y_P-Y_Q)=\frac{Y_P-Y_Q}{X_P-X_Q}.
$$
Equal lengths therefore have the same category: deep, slope $1$, or
slope $-1$. For fixed $m$, on each of the three lines $Y=mX+b$
all cross pairs between distinct cells have color $m$; there are no
other pairs of this color. A color is active if it occurs on some pair.

Both deep and root pairs occur. Some row has at least seven sites,
giving at least three deep labels by §1. If no root pair occurred,
all occupied cells would lie in one row or one column, impossible
since both coordinates vary. In fact the relation on sites of equality
or forming a deep pair cannot be transitive. Otherwise the equivalence
classes give a separating partition, deep labels within and root
labels across, contrary to [2540, Theorems A and B][2540]. Thus there
are three occupied cells $P,Q,R$ with $P,Q$ in a common row, $Q,R$
in a common column and $P,R$ in different rows and columns, reversing
the triple if necessary.

## 3. Every active color needs two labels

Suppose a root color has just one label. On a line of its slope, if
there are three occupied cells, any triple of representatives is an
equilateral triangle. Cell sizes can only be $1,1,1$ or $2,1,1$ up to
order. Indeed two anchors in two cells give at most two sites in
the third by circle intersection. If the third is doubled, the two
original anchors already exhaust the possible sites at the common
length from the doubled pair. If only two cells are occupied the cross
graph is a star or $K_{2,2}$ by the same intersection bound.

If that label is $D$, the forest condition leaves only stars and
isolates in the whole diameter graph. There are at most three
nontrivial components, one per parallel line. The cases of one, two
and three stars are excluded by [2244, assertion 2][2244], [2215]
and [2183, all-deficit corollary][2183] respectively, including single
edges.

Otherwise the color has at least $n+1$ pairs. On each of its three
lines subtract the site count from the number of cross pairs. Only
the $2,1,1$ line has positive surplus, namely one. A line with more
than four sites has deficit at least one, since its graph is at most
a star. Some such line is required by the total order. Thus exactly
two lines have type $2,1,1$ and the third must be a star on $n-8$
sites with cells $n-9,1,0$. In particular a cell contains at least
ten sites.

If there are at least three root labels in total, this large cell
uses at most six labels, contradicting §1. If each slope has just one
label, the argument applies to both, since neither label can be $D$.
The large cell is the same for both as $n-9>n/2$. Each slope requires
exactly one empty cell and puts it on the line through the large
cell. This is impossible since the two lines meet only at that
occupied cell.

For the remaining possibility of a single active slope, the lines
of the other slope contain at most one occupied cell each. Thus
there are exactly the three cells $P,Q,R$ from §2, and root pairs
run only between $P$ and $R$. In particular the lone label cannot
be rich by the preceding two-surplus-line argument. This completes
the single-label exclusion.

## 4. A single active slope is impossible

In this case the same three cells $P,Q,R$ are all the occupied
cells. There are at least two root labels. Since two rows contain
the set, one has size at least ten, so by §1 at most two labels
can be root. The row containing $P,Q$ and the column containing
$Q,R$ each have at most seven labels and hence at most thirteen
sites. It follows that $P$ and $R$ each contain at least $n-13\ge6$
sites. But between these two cells only two lengths are allowed,
contrary to the ordinary Euclidean cross bound of [2535, §1][2535]
(no $K_{5,5}$ with two cross lengths).

## 5. Ordered arrays with both slopes active

There remain $a,b\ge2$ root labels of slopes $1,-1$ respectively,
and $d\ge3$ deep labels, with $a+b+d\le9$. Every row and every column
uses only deep labels, at most five, so has size at most eight by §1.
At $d=3$ this improves to seven.

Here are all the initial tests. They are necessary conditions only.

* For a slope, take the largest cell of each of its three parallel
  lines. Their union misses that whole color. Thus the sum of these
  three maxima is at most thirteen for a two-label slope and at most
  eight for a slope with three or more labels, by §1.
* A line of populations $x,y,z$ contributes $xy+yz+zx$ pairs to
  its slope. Sum over its three lines to obtain that color count.
  Subtract both root counts from $\binom n2$ to obtain the deep
  count. Locate $D$ in one of the three categories. A category of
  $k$ labels requires at least $k(n+1)$ pairs if it omits $D$ and
  at least $(k-1)(n+1)+2$ if it contains $D$, by §1.

For these remaining cases apply [the direction tests](directions.md)
for **each** two-label slope $m$, with opposite label count $k$.
In a cell of size $x\ge3$ use neighboring populations $a'\ge b'$
along $m$ and $u\ge v$ along $-m$. For $a',u\ge1$ the tests are:

1. If $a'\ge3$ or $b'\ge2$ require $x\le k$. In this case mark the
   cell if $x=k=3$.
2. If $x\ge k+1$ and $a'\ge2$, require $x=k+1$, $u+v\le2$,
   and additionally $u\le1$ when $k=2$.
3. If $x\ge5$ and $k=3$, require $u\le3$.

When the opposite color has three labels including $D$, its pair count
must also be at least
$$
         2(n+1)+\sum_{L}\left(h_L(W_L-3)-3\binom{h_L}{2}\right),
$$
where $L$ ranges over its three lines, $W_L$ is their respective
population and $h_L$ the number of marked cells on the line. This
counts actual diameter pairs forced by distinct assignments, with
shared pairs subtracted, as proved in [§4 of the direction tests](directions.md#4-multiplicity-forced-by-marked-cells).
No assignment is inferred for a fourth label or from a single occupied
cell in a line of the opposite slope.

**Exhaustion.** [The checker](verify.py) takes every ordered triple
of row sums in $[0,8]$ totaling $n$, expanding each sum $r$ as every
$(i,j,r-i-j)$ with $0\le i\le r$, $0\le j\le r-i$. Reject columns
over eight. This lists every admissible nonnegative integer array,
without row sorting, column sorting or symmetry pruning. Loop over
all $a,b$ from two to four with $a+b\le6$, then $3\le d\le9-a-b$,
and all three categories for $D$. These are exhaustive since each
root color has at least two labels and the deep count is at least
three. Each retained array together with its three label counts and
diameter category is counted once after the initial tests. A case
failing several direction tests is charged only to the first one
encountered by the checker.

| Order | Arrays before the initial tests of §5 | Cases after those tests | Critical | Bisector | Parity | Diameter | Left |
|---|---:|---:|---:|---:|---:|---:|---:|
| $19$ | 149,364 | 203,796 | 167,876 | 34,588 | 1,044 | 288 | 0 |
| $20$ | 100,953 | 199,062 | 168,099 | 28,329 | 312 | 2,322 | 0 |

The first row proves Theorem A; the second proves Theorem B separately.
All calculations are integer comparisons. Run `python3 -IB verify.py`
with Python 3.10 or later and compare [replay.txt](replay.txt).
No historical priority is asserted.

[ef]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=2
[2199]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[1930]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2513]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/fourteen-site-cores-in-nine-distance-sets-2513/theorem.md
[2521]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md
[2533]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/nine-site-six-distance-core-closure-2533/theorem.md
[2535]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/nineteen-site-split-binary-residue-field-2535/theorem.md
[2540]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/nineteen-site-palette-primitivity-2540/theorem.md
