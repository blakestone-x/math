# Five possible projections when every exchange has type (4,4)

*12 December 2026 · Blake Stone math project · Conditional structural result*

Assume the hypothetical rank-31 family satisfies the [minimum-pair hypotheses](../Erdos-616-rank-26/geometry.md) and that **every** companion quartet has type $(4,4)$. The last condition is additional. In particular the result does not exclude the type $(3,4)$ or handle a mixture of the two types.

Choose a minimum pair $A,B$ and one companion $C_i$ for each point $i$ of $P=A\cap B$. Thus $|P|=7$, $C_i\cap P=\{i\}$ and
$$
U_i=C_i\cap(A\setminus B),\qquad V_i=C_i\cap(B\setminus A)
$$
are six-sets. The parts $C_i\setminus(A\cup B)$ are disjoint sets of size 18. Our extra assumption says $|U_i\cap U_j|=|V_i\cap V_j|=4$ for different indices. The following lemma applies separately to both projections.

## Two common points and an eight-column matrix

**Lemma.** Let $x\ge4$. Suppose $U_0,\ldots,U_x$ are $x$-sets meeting pairwise in $x-2$ points. Either they form a sunflower with common part of size $x-2$, or their common intersection has size at least $x-4$ and their union has size at most $x+4$. In the second case $x\le6$.

Write $P_i=U_0\setminus U_i$ and $Q_i=U_i\setminus U_0$ for $1\le i\le x$. These are pairs satisfying
$$
|P_i\cap P_j|+|Q_i\cap Q_j|=2\qquad(i\ne j).
$$
If the $P_i$ all agree, the $Q_i$ are pairwise disjoint and we have a sunflower. The $Q_i$ cannot all agree since $x$ disjoint pairs cannot fit inside $U_0$.

In the remaining case we show that **each** collection of pairs uses at most four points. Call the two collections $R_i,S_i$ in either order.

- Suppose $R_1,R_2$ are disjoint. Then $S_1=S_2$, so each further pair meets $R_1$ and $R_2$ equally. A pair missing both would give three disjoint pairs with identical partners. Every further pair would have to meet all three equally and hence miss all three, forcing the same partner again. This is excluded since neither collection is constant. Thus every further pair joins the first two, proving the bound.
- Otherwise the $R_i$ meet pairwise. If all are distinct they meet in pairs of size one, and so do all the $P_i$. But $x$ distinct pairwise intersecting pairs on $x\ge4$ points are impossible. Such a family is a star or a triangle. Thus some $R_1=R_2$. Then $S_1,S_2$ are disjoint. For every distinct other value of $R_i$, choose one representative. The corresponding $S_i$ join $S_1$ to $S_2$ and meet one another in exactly one point. There are at most two such edges in a four-cycle. So there are at most three distinct $R_i$, which together use at most four points.

The bounds follow by subtracting the union of the $P_i$ from $U_0$ and adding the union of the $Q_i$ to it. Delete $x-4$ common points and pad to eight positions with unused points. The resulting four-sets meet pairwise in two. Use $+1$ for membership and $-1$ otherwise. The $x+1$ sign rows are pairwise orthogonal and each is orthogonal to the all-ones row. Thus $x+2\le8$ by dimension.

## Rank 31

At $x=6$ the nonsunflower projections give Hadamard matrices of order eight by adjoining the all-ones row. Conversely any seven four-subsets of eight positions meeting pairwise in two give a projection of the required sizes by adjoining two common points. In every case there are at least two common points on each side.

The [enumeration](check_projections.py) lists all 70 four-subsets in lexicographic order. It extends an increasing list only by sets meeting all previous sets in two points. The 3,840 length-seven lists are exhaustive. Sorting the membership columns identifies permutations of used points, and all $7!$ permutations of the rows account for different labelings of the same projection. Including the sunflower gives five isomorphism classes. Exponents below record multiplicities of the point degrees.

| Degrees among seven sets | Patterns with set labels fixed, up to point permutations |
|---|---:|
| $1^{14},7^4$ | 1 |
| $3^7,7^3$ | 30 |
| $2^3,4^4,6,7^2$ | 210 |
| $1,3^4,5^3,7^2$ | 210 |
| $4^7,7^2$ | 30 |

Run `python3 check_projections.py` with Python 3.10 or later and compare with the [expected output](projections.txt). The lemma and matrix reduction require no enumeration.

## What the nine edges can show

All five patterns pass the local condition on these nine edges, in every pairing of the two sides. To see this, use any two projections on disjoint sets and fill $A\setminus P,B\setminus P$ to 24 points each. Construct $C_i$ from $\{i\},U_i,V_i$ and 18 fresh points. The seven companions have common points in $A$ and in $B$. Thus an empty-intersection subfamily must contain both $A,B$ and at least two companions. Already these four span $55+2\cdot18=91$ points, above the cutoff 90.

This nine-edge configuration has a transversal of size two. The additional edges needed to avoid every six-set impose further constraints.

## The sunflower is impossible

The avoidance hypothesis eliminates the first row of the table, even if the other side has a different form. Suppose $V_i$ form a sunflower with four-point common part $T$. The triples $G_i=(B\cap C_i)\setminus T$ are pairwise disjoint.

Take any edge $F$ avoiding $T$ and write $|B\cap F|=7+e$. The triple $B,C_i,F$ has common size at most three. Hence the small-triple bound gives $|F\cap G_i|\ge1+e$. Summing over $i$ gives $7+e\ge7(1+e)$. Thus $e=0$ and $B\cap F$ selects one letter in each $G_i$, with no other points.

Two different selections are at Hamming distance three. Indeed they differ in some coordinate $i$, making the corresponding edges $F,F'$ companions at distinct points of $B\cap C_i$. Our type assumption gives $|B\cap F\cap F'|=4$.

Use $A$ as the reference selection. Avoiding $T$ and any two prescribed letters of $A$ gives a selection differing at both specified coordinates. So the triples of changed coordinates must cover every pair of indices. Yet any two distinct such triples must meet in at least two places. Otherwise their symmetric difference would have size at least four, forcing distance at least four between the two selections. A pair outside any one triple is therefore uncovered. This contradiction excludes the sunflower on either side.

## An additional restriction on singletons

Consider two minimum intersections $B\cap D$ and $B\cap D'$ meeting in four points. There cannot be a third minimum intersection $B\cap L$ meeting both in the **same singleton** $q$. Otherwise $D,D'$ are alternative companions at $q$ for the pair $B,L$. Choose an arbitrary companion at each of the other six points. In the $B$-projection we have two possible seventh rows $X,Y$ meeting in three points after removing $q$.

Here is why that is impossible. Write $K$ for the intersection and $M$ for the union of the six fixed rows. In any completion use the eight-column matrix above. The six fixed sign rows, with the all-ones row, are seven rows of a Hadamard matrix. No two columns can agree in all these seven entries, nor can two agree in the top entry and disagree in all six others. Otherwise the eighth row could not make the complete columns orthogonal. Thus after removing two common points there is at most one position used by all six fixed rows or by none of them, counting both possibilities together. Equivalently
$$
(|K|-2)+(10-|M|)\le1.
$$

If $|K|=3$ and the two completions contain different two-subsets of $K$ but not all of it, transpose the two differing points of $K$ in $Y$ to align the common pair. If $|M|=9$ and the two completions add different outside points, rename the outside point of $Y$ to match that of $X$. At most one adjustment is necessary. Each such adjustment increases $|X\cap Y|$ by one, leaving the six fixed rows unchanged.

Now use the same two common points and the same ten positions for both completions, padding as necessary. Once the common pair is removed, the two possible sign rows lie in the one-dimensional orthogonal complement of the seven fixed sign rows, counting the all-ones row. They are equal or negatives. The adjusted intersection therefore has size six or two. It cannot have size three or four, as an initial intersection of three would require.
