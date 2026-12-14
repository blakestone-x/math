# Two rare distances on the split four-element residue board

Call a positive distance **rare** for $n$ distinct planar sites if at
most $n$ unordered pairs realize it. Suppose the field $F\subseteq\mathbb R$
generated over $\mathbb Q$ by ratios of nonzero squared distances embeds
in a characteristic-zero complete discretely valued field $K$ with
residue field $\mathbb F_4$. For a noncollinear set normalize a squared
distance to one, and let $\delta$ be the Gram determinant of two independent
differences, up to squares in $F^\times$. Say the metric **splits** if
$-\delta$ is a square in $K$.

**Theorem A (nineteen sites, computer-assisted).** If $n=19$ and the
metric splits, there are two distinct rare distances.

**Theorem B (twenty sites, computer-assisted).** The same conclusion
holds for $n=20$ under the same hypotheses.

**Consequence.** At either order the embedding hypothesis alone suffices:
[2540, §4][2540] handles the nonsplit case. Collinear sets require no
hypothesis since at each length every site has at most one neighbor
to the right. The consequence also applies if the residue field is
$\mathbb F_2$: adjoining a root of $X^2+X+1$ gives a complete
quadratic extension with residue field $\mathbb F_4$ by irreducibility
of the reduction and the degree formula for complete discretely valued
fields ([Stacks, Remark 15.113.6][dvr]). There is no assumption on
the absolute ramification at two.

Neither assertion gives a place for an arbitrary field of distance
ratios or settles the unrestricted [Erdős–Pach problem](https://www.erdosproblems.com/132).
The $19$-site proof needs only Lemma A of [the local geometry](geometry.md).
At twenty sites a further obstruction, recovering the slope of a block
from one repeated cell, is essential to the enumeration below.

## 1. Reduction to a population board

Assume fewer than two rare distances. By [2199] the diameter graph
is a forest, so the diameter $D$ is rare and each other label (actual
positive length) has at least $n+1$ pairs. At nineteen sites there are
at most nine labels since $1+9\cdot20>171$. At twenty sites [1930]
excludes a unique diameter, so again there are at most nine labels
since $2+9\cdot21>190$.

Use the [split coordinates and board](board.md). Write $X$ for the
row and $Y$ for the column in $\mathbb F_4$. Both coordinates are
nonconstant. Deep pairs are precisely those in a common row or column.
Every other pair has a nonzero root color $c$, and its two cells lie
on a line of slope $c^2$. Each type collects entire distance labels,
not portions of them. For a fixed nonzero slope the lines are disjoint
blocks, each giving the complete multipartite graph across its occupied
cells. A color is **active** if it occurs on a pair.

There is at least one root pair: otherwise the occupied cells all lie
in one row or in one column (two cells in one row force all others
into it, and likewise for columns). There are deep pairs since some
row contains at least five sites. The deep labels number at least three:
[Erdős and Fishburn, Theorem 1][ef] gives the regular pentagon as
the only five-site two-distance set, excluded by [the split embedding](board.md#1-coordinates-and-the-pentagon).
More than three equidistant planar points are impossible.

**Each active color has at least two labels.** Suppose there were just
one label in that color. In a block with at least three occupied cells,
two anchors from different cells give at most one site in each third
cell by [ordered-radius injectivity](board.md#3-why-a-third-cell-distinguishes-the-two-intersections).
Varying the anchors, all occupied cells are singletons, so the block
is an equilateral triangle (four equidistant points are impossible).
In a block with two occupied cells the graph is a star or $K_{2,2}$,
by intersection of circles about two anchors. Thus in every block
the number of pairs is at most the number of sites. The lone label
is rare and must be $D$. A forest excludes the triangles and four-cycles,
leaving the **whole** diameter graph a union of stars and isolates.
This is impossible by [2244, part 2][2244], [2215], [2183, all-deficit
corollary][2183] and [2086] for one, two, three and at least four
nontrivial star components respectively. These results allow single
edges and arbitrary isolates.

**A right-angle triple.** Declare two sites related if equal or forming
a deep pair. If this were transitive, the equivalence classes would give
a separating partition: deep labels within, root labels across, with
both categories nonempty. This contradicts [2540, Theorems A and B][2540].
Thus there are three occupied cells $P,Q,R$ with $PQ,QR$ sharing
respectively a row and a column but $PR$ a root pair, after transposing
if needed. By affine rescalings and translations of the two coordinates
we may write
$$
                 P=(0,1),\qquad Q=(0,0),\qquad R=(1,0).
$$
These changes just permute the nonzero slopes and preserve deep pairs.

Two geometric and catalogue inputs will also be used:

* For two disjoint sets with at most two cross lengths, the size
  bounds from [2535, §1][2535] are
  $$
  \begin{array}{c|rrrr}
  \text{first size at least}&2&3&4&5\\ \hline
  \text{second size at most}&8&6&5&4 .
  \end{array}                                                    \tag{1}
  $$
  We use only that Euclidean lemma, with no binary metric assumption.
* A row or column missing at least three of the possible nine labels
  has size at most nine, by [2521]: otherwise ten sites with at most
  six distances force at least four rare distances at these orders.
  With at most seven labels in a row or column its size is at most
  thirteen by [2513]. We use these computer-assisted classifications
  with their stated catalogue inputs, not a new certification of the
  underlying lists.

## 2. One or two active colors

**One.** Only slope one occurs among the nonzero slopes. The occupied
cells are contained in the two-by-two square indexed by $0,1$. Indeed a
cell outside both those rows and columns sees $P$ and $Q$ in distinct
nonzero slopes. A cell in row zero or one with a new column sees $R$
or $Q$, respectively, at a forbidden slope, and the transposed argument
applies to a new row. Each row misses all root labels. A row of size
at least ten exists, so there are precisely two root labels by §1,
and each row and column has size at most thirteen.

Write $a$ for the largest entry. If $a\ge9$ the opposite cell has
size at most one by (1); each adjacent cell has size at most $13-a$.
Then $n\le27-a\le18$. Thus every entry is at most eight. For an
opposite pair with smaller entry $u$, (1) gives $u\le4$, and for
$u=0,1,2,3,4$ the sums are bounded respectively by $8,9,10,9,9$.
At twenty sites both pairs would have to be $2,8$, putting two eights
in a common row or column. At nineteen one pair must be $2,8$ and
the remaining two entries must be $4,5$ since each is at most five.
The $36$ root pairs cannot support two non-diameter labels, so one
label is $D$. Across the $2,8$ pair, all four assignments of radii from
the two anchors must realize both possible intersections to account
for eight sites. But the two $(D,D)$ intersections at anchor separation
$h\le D$ would have mutual distance $\sqrt{4D^2-h^2}>D$.

**Two.** At least four labels are root, so every row and column has
at most nine sites. The unused nonzero slope gives at most one occupied
cell per parallel line, hence at most four occupied cells. In addition
to $P,Q,R$ we need a fourth cell $S$: two rows or columns could cover
at most eighteen sites. The same observation puts $S$ outside both
the two rows and the two columns of the triple.

The slopes from $S$ to $P,Q,R$ are nonzero. The one to $Q$ differs
from the other two because $PQ$ and $QR$ are coordinate lines.
Hence the slopes to $P,R$ agree, and $P,R,S$ are in one root block.
The population of $Q$ is at most eight since it shares a row with
$P$. Thus this three-cell block contains at least eleven sites.

If its color has **two** labels, (1) rules it out: the largest cell
has size at least four, and its complement in this block has at least
two sites. Apply (1) between the largest cell and this whole complement.
The largest size cannot exceed eight, and at sizes $4,5,6,7,8$
the complement has size at most $5,4,3,2,2$, respectively.

For the other color the only cross pairs are between $Q$ and $S$.
If this color has two labels, there are at most twenty such pairs:
both cells have size at most nine and (1) gives products at most
$9,16,18,20$ when the smaller size is $1,2,3,4$ respectively, with
larger minimum impossible. Yet these pairs carry the entire two
labels. If one is $D$, they require at least $(n+1)+1$ pairs, hence
at least $21$ at order nineteen and $22$ at order twenty. If neither
is $D$, at least $40$ and $42$ are required, respectively.

It remains possible only that **both** colors have at least three
labels. This leaves at most three deep labels. Each row and column
then has size at most seven by [Erdős–Fishburn, Theorem 1][ef].
Writing $p,q,r,s$ for the four populations, we get
$p+q\le7$, $q+r\le7$, $s\le7$. Therefore $n+q\le21$, $q\le2$,
and $qs\le14$, insufficient even for a single non-diameter label.
This finishes all cases with fewer than three active colors.

## 3. Three active colors: exact board conditions

Each color now has **exactly two** actual labels and there are **exactly
three** deep labels, by the nine-label bound and the minima in §1. In
particular each row and column has at most seven sites by [Erdős–Fishburn][ef].
We apply the following necessary tests to the array of nonnegative
integer populations of total $n$.

1. On each of the twelve nonzero-slope lines sort its four populations
   $a\ge b\ge c\ge d$. Require $b\le4$, $a\le5$ if $b=4$, and $a\le6$
   if $b=3$, by (1). For $b=2$ the bound $a\le8$ is automatic.
2. Reject $a\ge3,\ b\ge2,\ c\ge1$ on any such line: this would contain
   a $K_{3,2,1}$ selection forbidden by [Lemma A](geometry.md).
   Its hypotheses follow from [the split board, §§2–3](board.md).
3. Sum $a(b+c+d)+b(c+d)+cd$ over the four lines of each slope.
   At least two of the three sums must be at least $2(n+1)$: at least
   two colors do not include $D$, and each such color carries two
   distinct labels, both rich.

The tests deliberately ignore the distribution of labels within a
color, the count required of the third color, and any additional
restrictions from the deep labels. Survivors are not claimed realizable.

**Symmetry and completeness.** Encode $\mathbb F_4$ by $0,1,2,3$
with $2=w$, $3=1+w$, $w^2=w+1$; addition is exclusive-or. For the
board tests we may relabel the two coordinates by
$$
        (X,Y)\longmapsto (aX^\sigma+b,\ cY^\sigma+d)
        \qquad (a c\ne0,\quad \sigma=1\text{ or }2)
$$
and also transpose. Indeed the slopes are transformed by
$m\mapsto c m^\sigma/a$ or inverted by transpose. Thus lines,
parallel classes, row and column bounds and shared cells are preserved,
up to relabeling. The 24 row permutations furnished by choosing
$a,b,\sigma$ are all distinct: their values at zero and one fix
$b,a$ and the image of $w$ then distinguishes the two powers.
So sort the **row sums** in nonincreasing order, using the same power
on both coordinates. Once sorted, independent affine column changes
still allow the first row to be lexicographically greatest among its
twelve affine column images. No order of tied rows is required.

[The checker](verify.py) generates every such array: loop over all
four sorted row sums in $[0,7]$ of total $n$, loop over all rows
of those sizes with the first-row restriction, and require each
successive row to fit the remaining column capacities, initially
seven. Every valid array survives every prefix test since all entries
are nonnegative. Each block is read as the four cells
$(i,m i+b)$ in field order. The four ordered line counts per slope
are accumulated exactly. For a surviving board take the lexicographically
greatest image among the $2\cdot2\cdot12^2=576$ choices of transpose,
common power and two affine maps. This last step is only for grouping
the survivors, not for pruning the search.

## 4. Results at the two orders

**Nineteen.** Of $2,697,568$ generated arrays, none passes the three
tests. This completes Theorem A, without using the next step.

**Twenty.** Of $3,241,919$ generated arrays, eleven pass. Their
two canonical images are below. Displayed lines are indexed by
$(m,b)$ in $Y=mX+b$; the shared cell is $(X,Y)$.

| Rows of the image | Generated survivors in its orbit | First line | Second line | Shared cell |
|---|---:|---:|---:|---:|
| `2220/2102/0022/1202` | 3 | $(1,0)$ | $(2,1)$ | $(2,2)$ |
| `2220/2112/0022/0202` | 8 | $(1,0)$ | $(2,0)$ | $(0,0)$ |

In each row of the table both displayed lines have cell sizes
$2,2,2,1$ up to order. Their shared cell contains exactly two sites.
Thus the two blocks use the **same pair**, not just two pairs from
one cell. The lines have distinct slopes, hence different colors.
By [Lemma B](geometry.md) and [the decoding rule](board.md#4-decoding-a-doubled-cell),
the scaled square $\Lambda q$ of this pair has valuation $jv(2)$ for
$j=1$ or $2$, and $\Lambda q/2^j$ reduces to the color of each block.
Its valuation fixes $j$ unambiguously; its residue after this division
cannot be two different colors. The contradiction proves Theorem B.

## Reproduction

Run `python3 -IB verify.py` with Python 3.10 or later and compare
[replay.txt](replay.txt). The eight projection defects and the mixed
fixture are checked with integer arithmetic in
$\mathbb Z[t]/(t^2-4t+1)$, followed by both full population searches
and the twenty-site overlap checks. This does not rerun the cited
geometric catalogues. No priority claim is made.

[ef]: https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf#page=2
[dvr]: https://stacks.math.columbia.edu/tag/0EXQ
[2199]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[1930]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md
[2086]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2244]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md
[2513]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/fourteen-site-cores-in-nine-distance-sets-2513/theorem.md
[2521]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/ten-site-six-distance-cores-2521/theorem.md
[2535]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/nineteen-site-split-binary-residue-field-2535/theorem.md
[2540]: https://github.com/blakestone-x/math/blob/61a4a628c8b7946867a96344024d3cde7e2f3ee1/Erdos-132-convex-lattice/nineteen-site-palette-primitivity-2540/theorem.md
