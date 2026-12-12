# Greedy maximum insertion: rigid gaps and a common cut for old short arcs

## Results and scope

[OEIS A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq)
inserts the next maximum on an oriented permutation circle and cuts
anywhere, maximizing the total number of distinct standardized
subsequences. [A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq)
asks if the canonical row always has all $\binom n2$ distinct
two-deletion patterns for $n>6$. By
[Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931)
this is equivalent to having **no** pair of letters at *linear*
position-plus-value distance at most three.

Start at any finite nonempty seed; allow any maximizing tie choices.
Write $D(p)$ for the total pattern count **including empty**,
$d_m=2^{-m}D(p_m)$ along the path. We also treat the variant
maximizing over insertions into the current word **without** recutting.
By [1346](../A371823-summable-greedy-pattern-growth-1346/theorem.md)
and [1350](../A371823-positive-greedy-density-1350/theorem.md),
$d_m\to d_\infty>0$ for either variant.

**Unconditional gap rigidity.** At a gap g of the current word, call
a pattern ambiguous if two of its occurrences select different numbers
of positions before g. Along any subsequence of steps where the gap's
distance from the largest b letters tends to infinity for every fixed
b, only $o(2^m)$ **pattern types** are ambiguous. This is not a bound
on the total number of their occurrences. We give a finite inequality
in §1; no density threshold is needed.

**Conditional short-arc theorem.** Fix an integer $M\ge2$. Suppose

    d_∞ > 1 − 2^(1−M).                                           (A)

An oriented arc from x to y is short if its number of clockwise edges
plus $|x-y|$ is at most M. In rows of size $>2M$ only one orientation
can be short. It is **hidden** if the actual cut is one of its edges;
otherwise it is **visible**, i.e. the pair is linearly short.
All constants below can depend on the path and M.

1. At all sufficiently late steps no new short pair is born visible.
   Every gap between the endpoints of a visible short pair is within
   bounded position distance of one of a bounded number of top letters.
2. For any fixed pair of existing labels, the number of rows where
   it is linearly short in **any** interval of T consecutive late rows
   is $O(T/\log(2+T))$, uniformly in the pair and interval.
3. There is a fixed H such that in every sufficiently late circle
   **all** short arcs with both endpoints at most $m-H$ have a common
   edge, if there are any. One cut thus hides all of them simultaneously.
   This cut is not asserted to maximize the score.
4. In the no-recutting variant, eventually **no** linearly short pair
   remains. For $M=3$ this gives eventual full two-deletion counts
   under $d_\infty>3/4$, as opposed to the direct $7/8$ collision
   threshold.

Part 1's assertion about birth for $M=3$ is the limiting form of
1346 §5, not a new insertion comparison.
[1356](../A371823-eventual-max-nonadjacency-1356/theorem.md)
unconditionally excludes a new *linear distance-two* pair eventually.
[1359](../A371823-breadth-three-global-obstruction-1359/theorem.md)
shows that positive density alone in a single parent is insufficient
to exclude a maximizing new distance-three pair. Here we use the
whole path. We do not prove (A) at $M=3$ for the canonical path,
rule out transient exposures in the rotating version or settle the
all-row conjecture.

## 1. A local bound on ambiguous pattern types

Let p be the current word of length m. Number positions $1,\ldots,m$
and gaps $0,\ldots,m$ by the number of positions before them. As in
1350 §1, for an old pattern a let $a+r$ mean insertion of a new maximum
after r positions in a, and define

    B_g(X) = |X ∩ [1,g]|,
    R_g(a) = {B_g(X): X is an occurrence of a in p},
    S_a = {r: a+r occurs in p},    n_a = |S_a|,
    e_g(a) = |R_g(a) \ S_a|.

Deleting the maximum gives $\sum_a n_a=D(p)-1$. The unrotated
child at g has score exactly $D(p)+\sum_a e_g(a)$, since the new
patterns arising from different a are distinct. Thus for every g,

    Σ_a (e_g(a)−1) ≤ 2^m ε_m,
    ε_m = 2 max(0,d_{m+1}−d_m) → 0.                             (1)

The following bound localizes the two-occurrence surplus argument
of 1350 §3. Take an integer $b\ge4$, $L=b^2$, $m\ge L$. Suppose

    |g − (i−1)| ≥ 4 b³     for every position i of a top-b letter. (2)

Let $A_g$ be the number of a with $|R_g(a)|\ge2$. Then

    2^(−m) A_g ≤ 5 ε_m + 6 E_b,
    E_b = 4/b + (1+10b³) 2^(−b).                                (3)

To prove this, choose any L consecutive gaps I containing g. Call a
exceptional if at least one of the following occurs:

* $n_a>b/4$;
* some occurrence of some $a+r$ misses **all** top b letters;
* some occurrence of a omits an entire block of b consecutive
  positions with both bounding gaps within $5b^3$ of g.

There are at most $2^m E_b$ exceptional types. Use the sum of the
$n_a$ for the first test. Each subset missing the top letters gives
at most one type a when its maximum is deleted. For the third test
there are at most $10b^3$ possible blocks; each subset omitting a
fixed block has just one type. The tests concern *any* occurrence,
not a preselected representative.

For a nonexceptional a suppose $r\in R_h(a)\cap S_a$ somewhere in I.
Take an occurrence X of a with $B_h(X)=r$. In an occurrence of $a+r$
erase its maximum at position i to obtain another occurrence Y of a,
with $B_{i-1}(Y)=r$. Necessarily i carries a top-b letter.
By (2), $|h-(i-1)|\ge3b^3$. In the direction of $i-1$ from h the
first $3b^3$ positions between these gaps are within the local
region and contain at least $3b^2$ selected positions of Y, by
partitioning them into b-blocks. Hence

    |B_h(Y)−B_h(X)| ≥ 3L.

The difference changes by at most one per gap step, so the two
ranks stay distinct throughout I. For either occurrence each rank
is visited at most b times on I: more visits would require b
successive omitted positions there. Consequently

    Σ_{j∈I} e_j(a) ≥ 2L − 2b n_a ≥ 3L/2.                       (4)

Every other nonexceptional a has $e_j(a)=|R_j(a)|\ge1$ throughout
I. Let B be the number of nonexceptional types meeting the hypothesis
of (4), and C the number of exceptional types. Sum (1) over I,
charging each exceptional type at worst $-L$. This gives
$B\le2(2^m\epsilon_m+C)$. Now at g each ambiguous type outside
these two groups contributes at least one to the left of (1), and
each type inside them at least minus one. Thus
$A_g\le 2^m\epsilon_m+2(B+C)$, giving (3).
Taking m large and then b large proves the unconditional assertion.

## 2. The density threshold and recent letters

For a linearly short pair at positions $i<j$ take its support: both
endpoints and all letters strictly between them in either position
or value. The support has size $s\le M$. There are $2^{m-s+1}$
subsets selecting just one endpoint and nothing else on the support.
For each exterior choice the two alternatives have identical patterns,
since neither their position nor their value relative to the selected
exterior can be distinguished. But their ranks $B_g$ differ at
**every** gap $i\le g<j$. Thus all these subsets together give at
most $A_g$ types. Counting all other subsets separately,

    d_m ≤ 1 − 2^(1−M) + 2^(−m) A_g.                             (5)

Under (A) choose a fixed b large enough that $6 E_b$ is smaller than
half the excess in (A). For all sufficiently large m, (1), (3), (5)
force (2) to fail at every such g. In particular at the gap just
after the first endpoint, one of the top b letters is within
circular position distance $R=4b^3+1$ of that endpoint.

For completeness, if a child of length $m+1$ has a linearly short
pair involving the new maximum, its patterns not using the maximum
come from a rotation of the parent. This rotation scores at most
$D(p_m)$ because the parent was itself a maximizing cut; without
recutting it is precisely $p_m$. At least $2^{m+1-M}$ of the $2^m$
subsets using the new maximum yield an old pattern by switching
endpoints on the support above. Therefore

    d_{m+1} ≤ (d_m + 1 − 2^(1−M))/2.

This contradicts (A) eventually and proves part 1. It does not
exclude the creation of a short *circular* arc across the cut.

## 3. A fixed label cannot have frequent recent neighbors

We give a bound requiring only $d_m\ge c>0$ in all sufficiently
late rows. First, in any such linear row, a family of disjoint pairs
(no shared endpoints) at position-plus-value distance at most K has
size at most

    C_K = 2 K(K+1) · 2^K log(1/c)                               (6)

for integers $K\ge2$, using the natural logarithm. Indeed a letter
lies in at most $2(K+1)$ supports: in each coordinate the lesser
endpoint rank is within K places to its left or at the letter
itself, with no repeated endpoints. Greedy packing therefore extracts
at least the family size divided by $2K(K+1)$ disjoint supports.
On each, the singleton choices of the preceding section can be
identified regardless of the exterior. Doing this independently
bounds the density by $(1-2^{-K})$ raised to the number of packed
supports, proving (6). This is the support argument of 1356 §4.

Now fix a label x present throughout an interval of T consecutive
late rows, and constants b and R. Count rows in which some top-b
letter has circular position distance at most R from x. Ignore the
first b rows; all remaining witnesses were born strictly after the
first row of the interval, so none is x. One witness can serve in
at most b rows. Let Z be the set of distinct witnesses used.

At the birth of each $z\in Z$, it had circular distance at most R
from x: distances along either oriented arc never decrease under
insertions. Assign z to a side (clockwise or counterclockwise) with
distance at most R at birth. On that side use the final row's
distance from x along that direction as its coordinate. These
coordinates are distinct on each side and at most $R+T$.

Read the witnesses on a given side in increasing birth order.
At the instant of each birth there were at most $R-1$ earlier
letters on its open arc from x. Their relative order is unchanged
later. Hence every increasing subsequence of final coordinates has
length at most R. Coloring by the length of the longest increasing
subsequence ending at each witness splits the list into at most R
strictly decreasing chains. Along each chain both side coordinate
and label are monotone, in opposite directions.

Across at most $2R$ chains pair consecutive terms disjointly.
This yields at least $|Z|/2-R$ pairs. The total of side-coordinate
differences plus label differences is at most $2R(2T+R)$ by
telescoping, since all labels lie in an interval of length T.
In each chain at most one of the disjoint coordinate intervals
crosses the final linear cut. Discard such pairs, at most $2R$
of them; the remaining side differences are actual linear position
differences. Removing distances greater than K and using (6) gives

    |Z|/2 − 3R ≤ C_K + 2R(2T+R)/K.                              (7)

Take $K=\lfloor(\log_2 T)/2\rfloor$ for large T; then
$C_K=O(\sqrt T\log^2 T)=o(T/\log T)$. Including the initial b
rows gives at most $b+b|Z|=O_{b,R,c}(T/\log(2+T))$ witnessed rows.
Neither x nor the starting time enters the constant.

Apply this to a fixed pair. At a row where it is linearly short,
§2 places a recent letter near one of its endpoints. Sum the bound
for both endpoints to obtain part 2.

## 4. A single cut for every old short arc

There are uniformly boundedly many short arcs at any late row.
Indeed at most $M^2$ cross its cut: their initial and terminal
positions must each fall within M places of the corresponding end.
For the visible arcs the graph on labels has degree at most $2M$
by value difference. Greedily taking a pair and deleting all incident
pairs discards at most $4M$ edges per pair, so (6) bounds their count
by $4M C_M$. Write $J=M^2+4M C_M$.

Choose a fixed H large enough that J times the uniform bound from
part 2 over H rows is strictly less than H. In row m take the short
arcs with both endpoints at most $m-H$, for m so large that all
the last H rows are late. These arcs existed and were short throughout
those H rows, since an oriented arc can only lengthen. There are at
most J of them. By a union bound some row among the H hid them all:
its cut crossed every one of the tracked arcs. That edge may have
subsequently been subdivided, but any edge of its descendant interval
is still in every tracked arc in row m. This proves part 3.

In the no-recutting variant no new linearly short pair is born
eventually, by part 1. Distances of older pairs in the linear word
never decrease. Only finitely many pairs remain to consider, and
none can stay linearly short forever by part 2. This proves part 4.

Run `python3 verify.py` for the finite counting, local-surplus
and insertion-history checks. No new canonical row is claimed.
