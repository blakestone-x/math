# Perfect pebblability of rectangular rook graphs

Supplement to the [square case](rook.md) · 26 December 2026

Write $R_{m,n}=K_m\square K_n$ with $1\le m\le n$. With the non-bipartite convention of Csernák and Soukup's [Definition 2.1](https://arxiv.org/abs/2610.09650v1), the clearing number is defined here exactly when $n\ge3$.

**Theorem.** Among these graphs all are perfectly pebblable except the triangular prism $R_{2,3}$. The prism has both stacking and clearing number eight. The proof is by hand. The prism also has a short exhaustive check below.

Use $S$, $P$ and $z=2P-1$ as in the [main argument](rook.md), now on $m$ rows of length $n$. Here $z=mn-|S|$. We need to clear every configuration of $mn+1$ pebbles. For a single row this is the complete graph case. Sweep the set of odd cells as a single path if nonempty, starting directly when possible and otherwise merging two pairs at a neighbor of the unique odd cell. In this last case all pairs are there, and there are at least two since the row length is at least three. The remaining pairs clear by mergers. We prove the remaining assertions.

## At least three rows

We can take $3\le m<n$ by the [square case](rook.md). Call a cell outside $S$ a hole. Every two distinct vertices have a common neighbor. As before a sweep returns a pair, costing at most one pair net, and a nonempty collection of pairs alone always clears. With at least $q\ge2$ pairs, a path through a part of $S$ can be started if the possible starts hit more than $m-q$ rows or more than $n-q$ columns. Indeed two pairs on the same line allow any start. Otherwise at least $q$ different rows and $q$ different columns contain sources, so some available start lies on a source line. Even a pair at the start itself works by merging with a second pair. In particular $m$ pairs permit any start, $m-1$ pairs guarantee at least one orientation on a path with ends in **different rows**, and a row of size at least $n-q+1$ suffices.

### Fewer than $m$ pairs

Since $n>m$, choose $m$ columns excluding at least one column with a missing cell. The resulting square has at most $z-1\le2m-4$ holes. Apply the bipartite closure procedure of §3 of [the main argument](rook.md). If it succeeds, every cell of $S$ touches a cycle row, so insert all remaining cells into the cyclic ordering as there. Any source has an adjacent cycle cell and can start a sweep.

If closure stalls, the two endpoint deficits of some missing edge in the final graph sum to at least $m$. Omit a row and a column of maximum deficits in the **original** square. Their deficits also sum to at least $m$, so at least $m-1$ holes are removed. The square of side $m-1$ now has at most $m-3$ holes. This is too few to stall closure, so we have a bipartite Hamiltonian cycle on the surviving lines. This works even for $m=3$, when the surviving square is full.

In the case with omissions, let $u$ be the omitted row. All exceptional cells of $S$ are in row $u$, outside the cycle columns. They lie on a single row path. All ordinary cells, including those outside the chosen square which touch a cycle row, have the flexible cyclic ordering of §3. There are at least two pairs. An empty exceptional set leaves just the ordinary sweep, accessible since two distinct source rows cannot both be omitted. If a source touches an exceptional cell or is there, or two sources share a line, sweep the exceptional row path first. Its last cell has an ordinary neighbor. Otherwise all $m-1$ cycle columns in row $u$ and the $m-1$ other rows in its column would be missing, costing $2m-2$ holes. The returned pair can therefore start the ordinary sweep.

It remains to handle distinct source rows and columns, none on the exceptional row or in a column of an exceptional cell. We will start the ordinary sweep at $x$ and end at a cell $y$ adjacent to an exceptional cell, then continue along the exceptional row. If there is an odd cell $y$ on row $u$ in a cycle column $p$, use it. This column misses at most $P-1$ cells globally, since the omitted column in the chosen square has at least as many holes and $z=2P-1$. If there is no such $y$, row $u$ already costs $m-1$ holes. Choose $y$ on the column of an exceptional cell in a cycle row $p$. Such a cell exists by the neighbor count above. Now row $p$ misses at most $z-(m-1)\le P-1$ cells globally.

In both cases $p$ contains at least two cycle cells in addition to $y$. If there is a source on $p$, at least one cycle cell $x$ differs from it and is accessible. Otherwise the $P$ perpendicular source lines supply at least one odd cell on $p$ since there are at most $P-1$ holes. This accessible cell $x$ differs from $y$, whose other line is source-free. The flexible ordering through the ordinary cells from $x$ to $y$ gives the desired sweep.

### Exactly $m$ pairs

Sort the row sizes $r_1\le\cdots\le r_m$ in $S$. The first $j+1$ rows would cost $(j+1)(m-j+1)\ge2m$ holes if $r_{j+1}<n-m+j$. Thus $r_{j+1}\ge n-m+j$ for $1\le j\le m-1$. If $r_1=0$, sweep the remaining rows in order. A row in position $j\le m-1$ only needs $n-m+j$ cells.

If all rows meet $S$ and $m=3$, some two share a column since $3n-5>n$. Sweep the third row first and combine the two remaining rows into a single path, whose ends are in different rows. This uses at most two sweeps.

Suppose all rows meet $S$ and $m\ge4$. If $r_2=n-m+1$, the first two rows leave at most one hole elsewhere. Combine them first, directly if they share a column and otherwise using a full intervening row. All remaining rows have size at least $n-1$. If $r_2\ge n-m+2$, rows $2$ and $m-1$ share a column since their sizes sum to at least $2n-m>n$. Sweep row $1$, combine those two rows in the second sweep, then take rows $3,\ldots,m-2$ in order and finish with row $m$. For $3\le j\le m-2$, failure of $r_j\ge n-m+j$ costs at least $j(m-j+1)\ge3(m-2)$ holes. The only possible exception in this interval is $m=5$ with sizes $n-3,n-3,n-3,n,n$. Some two short rows share a column since $3(n-3)>n$. Combine them first, then take the remaining short row and the two full rows.

### More than $m$ pairs

For $m\ge4$ try the rows in order of increasing size, skipping empty rows. Before row $j$ there are at least $q=P-j+1\ge2$ pairs. If $q\ge m$, any start works. Otherwise $j\ge j_0=P-m+2$. Failure of the sufficient bound $r_j\ge n-P+j$ costs at least $j(P-j+1)$ holes. For $j_0\le j\le m-1$ the margin is
$$
 j(P-j+1)-z=(j-j_0)(m-1-j)+(m-3)(P-m)-1.
$$
For the last row the margin is
$$
 m(P-m+1)-z=(m-2)(P-m-1)-1.
$$
Thus $P\ge m+2$ is settled. When $P=m+1$, failure in the last row requires $m-1$ rows of length $n-2$ and one of length $n-3$. Combine two long rows first, take the short row second, then sweep the rest with at least three pairs. The two long rows intersect since $n\ge5$. The one other possible failure is $m=4$, $P=5$, $r_3\le n-3$, forcing sizes $n-3,n-3,n-3,n$. Sweep two short rows first and combine the other with the full row in the third sweep. For $m=3$ and $P\ge5$ all row starts are unrestricted. At $P=4$ some two rows share a column since $3n-7>n$. Combine them first, leaving at most one row to sweep.

## Two rows

Suppose $m=2$, $n\ge4$. The two cells of a column have no common neighbor. Every other pair of locations, including repeated locations, has one. Therefore a collection of one pair or two pairs away from opposite ends of a column can always clear. A collection of three or more pairs can also clear. Repeatedly merge two pairs in the same row until three remain. Merge two in the same row at a cell of that row avoiding all three source columns, possible since $n\ge4$. The remaining two pairs can merge.

**Starting a path.** With two or more pairs any prescribed start $x$ is possible at a cost of at most one pair net. Two pairs in the same row give the usual row observation. In detail, for a start in their row merge them within that row at a cell different from $x$ and both sources. For a start in the opposite row use a source in its column if available and otherwise merge in that column. If the two sources are in opposite rows, use the one in the row of $x$ directly unless it is at $x$. In that case the other pair is either adjacent or the two can merge at a common neighbor of their locations.

**One or two initial pairs.** For $P=1$, $S$ misses one cell. Pick two full columns and use them to cross between the two rows at both ends, forming a cyclic ordering of $S$. Every source has an adjacent cell of $S$, so the direct sweep works.

For $P=2$, $|S|=2n-3>n$, hence the two rows share a column in $S$. Use it to join them into a single path. If the sources are in the same row, start the path in their row. Merge them first at a neighbor of the prescribed start within that row. This leaves just the returned pair. Otherwise begin in the longer row, which has at least three odd cells. Choose its first cell different both from the joining cell and from that row's source, so that the source starts directly. Both resulting pairs lie in the second row and can merge.

**At least three initial pairs.** For $P\ge5$, sweep each nonempty row, leaving at least three pairs. If $P=4$ and $|S|=1$, one sweep leaves at least three pairs too. It remains to consider $P=3,4$ and $|S|\ge3$. Sweep the shorter row first if nonempty, preferring a direct start whenever possible. The longer row contains at least two odd cells.

If at least four pairs are available for the longer row, any start leaves at least three. With three pairs, again prefer a direct start, leaving three if possible. If no direct start is possible, all sources are in the other row and outside the columns used by the longer row. Merge two to start a sweep. The unused pair and the returned pair lie in different columns, so can merge.

Only one case remains. Two pairs are available for the longer row. Then $P=3$ and the shorter row was swept using a merger because no direct start was available. Thus one pair is at the last cell of the shorter row. If the unused pair is also in that row, the row must have been a singleton and the two pairs now coincide. Choose any start in the longer row in a different column, and merge the two pairs at its opposite cell to start the sweep. This leaves one pair. If the unused pair is in the longer row, use the returned pair to start directly whenever its column occurs there. The final pairs will both be in the longer row. Otherwise start directly using the unused pair. The final pairs will be in different columns. In every case they clear.

## The triangular prism

On $R_{2,3}$ put five pebbles at cell $a$ and one at each of its two distinct nonneighbors $b,c$. The first two moves must both go from $a$ to the same neighbor $w$. If they use different neighbors, only singletons remain. After sending both to $w$, the only pair is at $w$ and the three singletons are at $a,b,c$. To stack from this position the pair has to visit all three singletons consecutively. But $a$ is isolated among those three. Thus seven pebbles need not stack. Together with the terminal configurations up to size six this proves that the stacking and clearing numbers are at least eight.

Now start with eight pebbles. Write the configuration as odd cells $S$ and $P$ pairs, so $|S|=8-2P$.

First, even at width three a collection of at least three pairs clears. Reduce to three pairs by merging two in the same row as often as necessary. If all three are in one row, merge within it. If two are in row $A$ and one in row $B$, and a pair in $A$ differs in column from the one in $B$, merge these two in $A$ in the column of the $B$-pair. This leaves two pairs in row $A$. If all three pairs have one column, merge the two in $A$ at a different column of $A$, leaving two pairs in distinct columns. This settles $P=4$.

At $P=1$ all six cells are odd, and a cyclic sweep works. At $P=3$ there are two odd cells. If they are adjacent, sweep them directly with one pair if possible. If no direct start is possible, they must be in the same row and all three sources must be at the opposite row's third column. Merge two at the cell opposite the first odd cell and sweep both, leaving two pairs in distinct columns. If the odd cells are nonadjacent, they are in different rows and columns. Sweep one singleton directly if possible, leaving three pairs. Sweep the second directly too if possible. If only the second direct start fails, every source is either at the second cell itself or in the opposite row outside its column. Two can therefore merge at its opposite cell and start, leaving two compatible pairs. If neither singleton was accessible initially, all sources were at the two odd cells themselves. Merge two coincident sources at a neighbor to sweep their own singleton. The returned pair and the unused one can merge at a common neighbor of the two odd cells to sweep the second.

At $P=2$ the four odd cells admit a single path with ends $x,y$ in different rows $A,B$, by joining the rows in a shared column. If the ends have the same column, both rows use the same two columns and we may exchange the roles of the end column and joining column.

* If there is a source in each row, use the source in row $A$ to start at $x$ if it is elsewhere in that row. Both resulting pairs are in row $B$. The same applies with rows exchanged. If both sources coincide with the respective ends, merge at a common neighbor and start at $x$ when the end columns differ. If the end columns agree, switch the end column as above to permit a direct start.
* If both sources are in row $A$, a source in the column of $y$ can start at $y$ directly and leave both pairs in row $A$. If neither source lies in that column and the end columns differ, merge in row $A$ in the column of $y$ and start at $x$. With equal end columns and two distinct source columns, switching the end column allows a direct start at $y$. With coincident sources, merge within row $A$ at any cell distinct from the source and $x$ to start at $x$.

This proves the upper bound of eight. [The prism check](verify_prism.py) independently enumerates all $\binom{13}{5}=1287$ configurations of size eight and verifies a legal clearing sequence for each. It also checks every size-seven configuration, finding precisely the six relabelings above as failures for both goals. Run with Python 3.10 or later.

```sh
python3 verify_prism.py
```

## Additional checks and scope

[The rectangle check](verify_rectangles.py) searches legal moves independently of the sweep proof. It enumerates configurations by sorting column vectors first by their sum and then lexicographically. If identical columns have multiplicities $a_i$, each representative covers $n!/\prod_i a_i!$ configurations by column permutations. The program checks that these counts sum to $\binom{2mn}{mn-1}$ and replays the moves on the representatives. Run with `python3 verify_rectangles.py`.

| Sides | Column classes | Labeled configurations of size $mn+1$ |
|---|---:|---:|
| $2\times4$ | 672 | 11,440 |
| $2\times5$ | 2,632 | 167,960 |
| $3\times4$ | 115,926 | 2,496,144 |

These tests concern three fixed graphs. The unbounded claims follow from the proofs above. No priority claim is made for the small graph calculations. The stacking and clearing numbers here concern gathering or consuming the entire configuration. They differ from the usual pebbling number for reaching a designated target.

[RectangularArithmetic.lean](RectangularArithmetic.lean) proves five numerical bounds used above, including the two sorted-row estimates and the hole budget after one omission. The graph arguments, the two-row analysis and the prism proof remain on paper. Run `lean -DwarningAsError=true RectangularArithmetic.lean` with Lean 4.19.0. The file uses only Std and prints the axiom dependencies.
