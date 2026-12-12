# Eventual exclusion of a new distance-two pair in greedy pattern insertion

## Scope

The [A371822](https://oeis.org/A371822) operation inserts the new maximum
into an oriented permutation circle, cuts it anywhere, and maximizes the
number of distinct standardized subsequences. We include the empty
pattern in the score $D$, which does not affect comparisons. For
[A371823](https://oeis.org/A371823), full two-deletion count is equivalent
to linear position-value Manhattan distance at least four for all pairs
by [Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931).

**Theorem.** From any fixed nonempty seed, at every sufficiently late
step of exact greedy insertion, no maximizing child puts its two
largest letters next to each other **in the linear word**. This holds
for all tie choices. It also holds for the version maximizing over
unrotated insertions only. This excludes a newly created distance-two
pair, not new distance-three pairs or inherited pairs exposed by a
change of cut. In particular it does not settle the all-row conjecture.

Here is the quantitative comparison behind the result. Put
$R=2^{18}$ and
$\eta=2^{-(R+51)}$. If $m\ge2^{21}$ and an insertion into a word $p$
of length $m$ puts the two largest letters next to each other and
scores at least as well as **both endpoint insertions into the same
word**, then

$$\frac{D(\text{child})}{2^{m+1}}\le \frac{D(p)}{2^m}
\le 2^{-\eta m}.\tag{1}$$

Thus even a cut that was not itself optimal can be compared. In a
maximizing child, delete the new maximum to obtain exactly such a
parent cut $p$: both endpoints of this cut are admissible competitors.
The [positive density theorem](../A371823-positive-greedy-density-1350/theorem.md)
contradicts (1) eventually, uniformly over tie choices. Indeed even
the exponential growth estimate of
[the earlier paper](../A371823-summable-greedy-pattern-growth-1346/theorem.md)
suffices along any fixed greedy path. No density threshold such as
$3/4$ is assumed.

## 1. Endpoint comparison without charging an overlap twice

Reverse all words if necessary so the child has the adjacent letters
$w,M$ in this order, where $w=m$ and $M=m+1$. Reversal preserves
scores and interchanges the endpoint competitors; it is not assumed
to be an admissible rotation. Choose the end $E$ of $p$ with at least
$(m-1)/2$ letters strictly between $w$ and the exterior gap there,
breaking a tie arbitrarily.

For each old pattern $a$ count the **new** patterns obtainable by
inserting $M$ into an occurrence of $a$. Different $a$ give disjoint
new patterns by erasing the maximum. For the adjacent insertion:

* Occurrences not using $w$ yield no new pattern: replace $M$ by $w$.
* Occurrences using $w$ yield at most one new pattern, namely $b(a)$
  obtained by putting a new maximum immediately after the maximum
  of $a$. It need not be new. The empty pattern contributes nothing.

Write $D=D(p)$. Thus the adjacent score is $2D$ minus the number
of old $a$ contributing nothing.

Let $\mathcal E$ consist of the nonempty old patterns whose maximum
is at end $E$ of the pattern. The endpoint competitor has score
exactly $2D-|\mathcal E|$, by deleting the maximum from the overlaps.
Let $\mathcal Q$ be the old patterns admitting a realization using $w$.
The adjacent insertion loses all $a\in\mathcal E\setminus\mathcal Q$.
It **also** loses the disjoint set

$$\mathcal B=\{a\ne\emptyset\text{ old}:a\notin\mathcal E,\quad
 b(a)\text{ old}\}.$$

Hence beating or tying that endpoint forces

$$|\mathcal B|\le|\mathcal E\cap\mathcal Q|\le 2^{(m-1)/2}.\tag{2}$$

Indeed a realization of such an endpoint pattern using $w$ must
omit the whole side toward $E$ and include $w$. The restriction
$a\notin\mathcal E$ in $\mathcal B$ prevents double counting.

## 2. A short witness in the top band

Let $k=\lfloor m/64\rfloor$. Divide the position line into 256
consecutive strips of sizes differing by at most one. In each strip
read only letters among the largest $k$ of $p$. If $E$ is the left
end, look for a 123 pattern in this reading, i.e. $z,x,y$ in position
order with $z<x<y$. If $E$ is the right end look for a 231 pattern,
i.e. $x,y,z$ in position order with $z<x<y$.

Suppose a witness exists. From a fixed representative subset for
each old pattern force $x,y,z$ in, force all other top-$k$ letters
out, and exclude every position strictly between $x$ and $y$.
The resulting pattern has its largest two letters adjacent in
increasing order. Delete the largest to obtain an $a\in\mathcal B$:
the retained $z$ prevents $x$ from being at end $E$.
The output before deletion is determined by $a$ as $b(a)$.

All modified positions lie in a fixed set of size
$t\le k+\lceil m/256\rceil\le m/48$. Given $b(a)$, deleting the
three forced positions (at most $m^3$ choices of ranks in positions)
recovers the pattern outside this set, taking the set to consist
exactly of the top band and the intervening positions.
Specify the original subset inside the set in at most $2^t$ ways.
Its internal order is known from $p$. To merge $j\le t$ such letters
back into the outside pattern, specify their positions and value ranks,
at most $\binom mj^2$ possibilities. Thus at most

$$m^3 2^t \max_{0\le j\le t}\binom mj^2\le 2^{3m/8}$$

input patterns have the same output. For $j>0$ use
$\binom mj\le(em/j)^j\le(48e)^{m/48}<2^{8m/48}$ and
$3\log_2 m\le m/48$ in the stated range. Consequently (2) gives
$D\le 2^{7m/8}$, more than enough for (1).

## 3. With no witness, many disjoint pairs are close

For a strip of length $l$ containing $s$ top-band letters, we
exhibit at least $s/12-2$ disjoint pairs of these letters whose
**total** original Manhattan length is at most $5(l+k)$.

**123 avoidance.** Color each letter by the length of the longest
increasing subsequence ending there in the strip reading. There
are at most two colors, each decreasing. Within each color pair
the first with the second, the third with the fourth, and so on.
This gives at least $(s-2)/2$ pairs, with total distance at most
$2(l+k)$ by monotonicity in both coordinates.

**231 avoidance.** Work first with induced position and value ranks
among the $s$ letters. Make a binary tree with maximum at the root,
recursing on the left and right parts. Every left value is smaller
than every right value, since otherwise a left letter, the root and
a right letter give 231. Thus each subtree occupies intervals in
both induced coordinates.

For $s>0$ let $I$ count the internal nodes (nodes having at least
one child), so $I\ge(s-1)/2$. If $I=0$ nothing is needed.
In the tree restricted to these $I$ nodes let $t$ be the number
of terminals. There are $t-1$ branching nodes and $I-2t+1$ unary
nodes. A terminal has an original subtree of size two or three;
choose a pair there. Split the unary nodes into maximal chains,
at most $1+2(t-1)$ of them. In each chain take disjoint consecutive
triples, ignoring at most two leftovers. A node in a triple has
one continuing internal child and possibly one leaf on the other
side. Its maximum is therefore within one place of one end of its
subtree's position interval. Passing to the continuing subtree
cuts one or two letters off that same end and removes one or two
values including the maximum from the value interval.

For clarity, if the extra leaf is on the left then its value is
the smallest in the subtree: in that case the next
maximum drops by just one. In either configuration the next
maximum drops by at most two. Among three such nodes two have the
same end; their induced position ranks differ by at most five
and their induced value ranks by at most four. Use this pair
from the triple. All chosen pairs are disjoint. Their count is
at least $t$ and also at least

$$t+(I-2t+1-2(2t-1))/3\ge I/3-t.$$

Thus it is at least $I/6$. For disjoint pairs of span at most
five in an induced coordinate, each gap between successive ranks
is crossed at most five times (the smaller endpoint must be one
of the last five ranks and cannot repeat). Summing original gap
lengths gives the required bound $5(l+k)$.

Over the 256 strips this gives at least
$k/12-512\ge m/4096$ disjoint pairs and total length at most
$5(m+256k)\le25m$. Discard pairs of length greater than $R$;
at least $m/8192$ pairs remain.

## 4. Independent collisions force exponential loss

For each retained pair take its support: both endpoints and all
points strictly between them in either coordinate. Its size is
at most $R$. A point belongs to at most $2(R+1)$ supports:
in each coordinate the left or lower endpoint is within $R$ ranks
on the corresponding side, and endpoints are disjoint. Thus
greedily retaining one support and discarding all intersecting
supports, at most $2R(R+1)\le 2^{38}$ per choice including itself,
gives at least $m/2^{51}$ disjoint supports.

In each support the two choices taking just one endpoint and
nothing else there give identical patterns in every exterior
context. Replace one of those choices by the other in every
support, independently. Every pattern still has a representative,
and their number is at most

$$2^m(1-2^{-R})^{m/2^{51}}\le2^{m-\eta m}.$$

Together with the adjacent score bound in §1 and the witness case
this proves (1).

Run `python3 verify.py` for exact small checks. No large greedy row is enumerated.
