# Exact maximum rook mobility on every rectangular board

Let M(h,w) be the largest number of legal **origin–destination moves** available to same-color rooks on an h-by-w board, with any number of rooks and no other pieces. Rooks can block each other but do not capture. Assume 1≤h≤w. The complete answer for Peter Kagey's square sequence [OEIS A278211](https://oeis.org/A278211) is
$$
M(n,n)=(0,4,12,28,48,76)\quad(n=1,\ldots,6),\qquad M(n,n)=4(n-2)^2+8\quad(n\ge7).
$$
The border construction giving this lower bound is due to Chai Wah Wu. The proof below establishes optimality, extends the result to rectangles and describes equality.

If h≥8, then M(h,w)=4(h-2)(w-2)+8. Exactly **4096** board subsets attain this, counted in fixed coordinates, without quotienting by symmetry or distinguishing the individual rooks. For h≤7 use the following table, with M=(4h-g)w−2C whenever w≥2L. The last three columns also give the exact number of maximizing subsets as N² m^(w−2K) when w≥2K.

| h | g | L | C | K | N | m |
|---|---|---|---|---|---|---|
|1|2|2|2|3|1|1|
|2|4|2|3|3|2|1|
|3|6|2|3|3|10|4|
|4|7|3|4|3|2|4|
|5|8|3|6|4|30|6|
|6|8|4|11|5|16|1|
|7|8|4|16|5|76|1|

For widths h≤w<2L: the square values for n=1,...,7 are 0,4,12,28,48,76,108, and the nonsquare exceptions are M(1,2)=1, M(1,3)=2, M(2,3)=7, M(4,5)=37, M(6,7)=91. These and the table cover every nonempty rectangle.

## A boundary-prefix identity

From each end of each row and each column consider all nonempty prefixes, including the whole line; the two directions are distinct even if the two full prefixes are identical as cell sets. Write q for the number of rooks, P for the number of empty directed prefixes and V for the number of moves. Then
$$
4hw-V=4q+P.
$$
Indeed, in each of the four directions one potential move to a target square is counted exactly when the target is empty and a rook lies earlier on that directed line. If yes, the nearest preceding rook gives precisely one move. An occupied target accounts for four lost moves; empty targets with no earlier rook are exactly the empty prefixes, one per missing direction.

Consequently any selected family of directed prefixes in which each square belongs to at most four selected members gives 4hw−V≥the size of the family: a selected prefix is either empty or contains at least one rook; the number of incidences with rooks is at most 4q. For equality, every unselected prefix must contain a rook, each selected nonempty prefix must contain exactly one, and every rook must lie in exactly four selected prefixes.

## Boards with both dimensions at least eight

Along a side, at any line endpoint at least four squares away from either corner (distance measured along the side, in grid steps), select the prefixes of lengths 1,2,3,4. Within each four-line corner, at distance i=0,1,2,3 from its corner along the side, instead select lengths W_0={1,2}, W_1={1,2,4}, W_2=W_3={1,2,3,4}. Apply the rule to every side. The four corner neighborhoods are disjoint. At corner coordinates (x,y)∈{0,1,2,3}² oriented inward, the number of selected prefixes containing a cell is #{k∈W_y:k>x}+#{k∈W_x:k>y}, with array (rows y):
$$
\begin{pmatrix}4&4&4&4\\4&4&4&4\\4&4&4&3\\4&4&3&2\end{pmatrix}.
$$
On a noncorner side strip that number is 4−i at depth i=0,1,2,3; in the interior outside all side strips it is zero. Every cell thus has capacity at most four. The family size is 4·26+8(h−8)+8(w−8)=8(h+w)−24. The perimeter excluding its four corners attains the resulting upper bound: it has 2(h+w)−8 rooks, and the four corners each supply two empty prefixes, with no others. The move count is 4(h−2)(w−2)+8.

For equality, no rook is allowed in the center or in the inner layers of a noncorner side strip. All noncorner perimeter cells are then occupied: in a central side line the fifth prefix is unselected and its four cells beyond the endpoint cannot contain rooks. If the perpendicular dimension is exactly eight, that fifth cell has depth three from the opposite side, still unsaturated. In each 4-by-4 corner neighborhood every local row and local column must contain a rook. At depth 0 or 1 the length-three prefix is unselected; at depth 2 or 3 the length-five prefix is unselected. The fifth cell in this latter case cannot hold a rook: if the board dimension is at least 9 it belongs to the nonsaturated portion of a noncorner side strip; at dimension exactly 8 it lies in the opposite corner at local coordinate (3,i), i=2 or 3, also unsaturated. The same argument after exchanging axes handles columns.

With each local line covered, missed prefixes from its corner-facing end count exactly the index of its first occupied square in that local line (zero-based). Thus corner costs are independent. The local cost of a nonempty-row, nonempty-column 4×4 pattern S is
$$
4|S|+\sum_{y=0}^3\min\{x:(x,y)\in S\}+\sum_{x=0}^3\min\{y:(x,y)\in S\}.
$$
It is at least 26 by the corner prefix certificate above. The eight patterns of cost 26, in row masks with low bit corresponding to x=0, are
$$
\begin{gathered}(14,1,1,1),\ (12,2,1,1),\ (13,2,1,1),\ (10,4,1,1),\\(12,1,2,1),\ (9,4,2,1),\ (10,1,4,1),\ (9,2,4,1).\end{gathered}
$$
The script checks all 2^16 masks; six of these contain five rooks and two contain six. Conversely, choosing any one of these at each of the four corners (oriented inward) and using the forced cells elsewhere gives equality by the cost identity. This proves the count 8^4. More precisely, for j=0,...,4 there are binomial(4,j)6^(4−j)2^j maximizing placements using 2(h+w)−12+j rooks.

## Thin rectangles

For column mask S⊆{0,...,h−1} put c(S)=4|S|+min S+(h−1−max S) when S is nonempty, and c(empty)=2h. This is its rook cost plus its two vertical prefix deficits. Put g=min c. Within a horizontal cap of length L, read columns from the near end. If the set U of rows not yet occupied changes to U'=U minus S after a column S, then exactly |U'| prefixes of that column index remain empty. Starting with all rows unseen, assign this transition excess cost c(S)−g+|U'|. The minimum excess at each state is computed by taking the minimum over all predecessor masks; this is an exact recurrence over at most 128 states and 128 column masks when h≤7.

For L as in the table the unrestricted terminal minimum is C; the terminal minimum with U empty is also C. These equalities are verified by the supplied finite recurrence. For w≥2L apply the cap bound at both ends of the board and cost ≥g for all intervening columns, ignoring any longer horizontal prefix deficits. This proves a total cost ≥gw+2C. Conversely concatenate two achieving caps that end with U empty, reversing the order of the right one, and fill the center with columns of cost g. Every horizontal prefix longer than its near cap then contains a rook, and equality holds.

For the strict lengths K in the table the same terminal minimum C is attained by N oriented caps ending at U empty; every other terminal state costs strictly more. Consequently every optimum for w≥2K has such a cap at each end, and every central column must be one of the m masks of cost g. All of these choices work independently, proving the thin-board count. The checker counts parent choices only when their exact transition sum attains the minimum; the sequence of masks fixes its full state history, so paths count board configurations once.

## Sources and replay

[OEIS A278211](https://oeis.org/A278211) defines the square problem, credits Wu's perimeter lower bound, Branicky's size-six computation and Sievers's values through size fifty. [Kagey's earlier Haskell implementation](https://github.com/peterkagey/haskellOEIS/commit/136b6ae04266797142c11d05b45b3d3a4ac81532) computes the mobility objective and tests the first three square values. The queen and bishop mobility problems are different; no assertion about them is needed. This is an exact proof for the stated rook model, not a priority claim over all literature.

Run `python3 verify.py` and `python3 thin.py` in this directory. The two small JSON files store primal rook coordinates and a list of integral dual prefix selections in the documented iteration order. The checker reconstructs every prefix from its geometric definition, checks all point loads, and directly traces rook rays; matching bounds prove the exceptional values without trusting an optimizer. It also checks all corner masks and directly replays all 4096 corner combinations on four representative square/rectangular boards. The thin-state DP uses integers and no external library.

Related method: Foundation-0/math0 previously used prefix/flow dual certificates on the **queen and bishop** mobility problems; see [the accepted A275815 proof crediting that work](https://github.com/lefttosolve2/open-math-agents/commit/cb81c1d9be627fae9e4eb5263d0f30eb849640c1). This note does not claim to introduce the dual-certificate method.


## Independent finite checks

Compile and run `c++ -O3 -std=c++20 finite-audit.cpp -o finite-audit && ./finite-audit`. This checks every exceptional board and samples both sides of each thin-board formula. It is separate from the dual and from the one-ended cap recurrence. For each successive column the state is $(A,B)$, where $A$ is the union of rook rows strictly before this column and $B$ the union of rook rows starting at this column. A choice of current mask $S$ and next suffix union $B'$ requires $B=S\cup B'$. The next prefix union is $A'=A\cup S$. The edge adds $c(S)+(h-|A'|)+(h-|B|)$, the column cost and the two horizontal prefix deficits ending at this column. Start with $A=\varnothing$ and any $B$, finish with any $A$ and $B=\varnothing$. These transitions bijectively represent all rook subsets and compute their exact costs, with no optimization library. `python3 corner-audit.py` separately finds the eight corner choices by enumerating only the geometrically saturated cells and checking their prefix conditions.
