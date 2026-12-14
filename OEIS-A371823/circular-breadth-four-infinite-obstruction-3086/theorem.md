# Circular breadth four can be lost under globally maximizing insertion (3086)

**Theorem.** For every integer \(t\ge16\) there is an explicit oriented parent circle of size \(16t^2+9\) and circular breadth exactly four such that the unique maximizing gap/cut address for insertion of the new maximum has child circular breadth exactly three. Scores count the distinct standardized subsequences (including or excluding the empty one, with the same maximizer). This refutes the universal arbitrary-parent circular-breadth-four preservation conjecture. It does not assert a loss of linear breadth, or anything about the canonical OEIS history.

## 1. Exact high-word census

For a linear word \(W\) of distinct letters let \(F(W,c)\) count distinct pairs (standardized subsequence pattern, number selected among the first \(c\) entries), including the empty subsequence. Put
```
P = 4 7 2 5 9 3 6 1 8 .
```
Its linear breadth is four. For \(g=0,\ldots,9\), let \(Q_g\) insert 10 after the first \(g\) letters of \(P\). Enumerating every subset gives \(\max_c F(P,c)=292\). Over all ten \(Q_g\) and all eleven marks \(c\), the largest marked count is 590, uniquely at \((g,c)=(3,5)\); the second largest is 581. The full 10-by-11 table, and all ten parent mark counts, are the deterministic `replay.txt`. For each row, the checker directly enumerates value subsets via position masks, standardizes by sorting their selected values, and unions (rank tuple, mark) pairs in sets; it does not use just the top deletion levels or a local best gap. The same computation shows that 581 is the largest marked count among the \(Q_g\) with linear breadth at least four.

## 2. Padding and injectivity

Use the explicit padding of [1359, §2][1359]. For completeness, let \(b=4t^2\), \(N=4b\), and let \(U\) be the length-\(b\) permutation read in columns \(c=0,\ldots,2t-1\), with entries \(2tr-c\) for \(r=1,\ldots,2t\). Set \(A=2413[U,U,U,U]\), that is, concatenate four copies shifted by \(b,3b,0,2b\). Our parent circle is \(A\) followed by \(P\) with each of its entries increased by \(N\).

In a copy of \(U\), a subset is ample if in each of the four \(t\)-by-\(t\) corner squares no row or column is empty. At most a fraction \(8t/2^t\) of subsets fail by the union bound on empty rows and columns. The selected column boundaries in position order are precisely descents of the pattern, since each column meets both row halves. The selected row boundaries in increasing-value order are precisely ascents of the selected positions, since within each row the columns run backward and each row meets both column halves. The two sets of boundaries recover every selected row and column and hence the subset. In a good subset of \(A\) all four blocks are ample; there are at least \(2^N\rho_t\) of them, \(\rho_t=(1-8t/2^t)^4\). Their four selected blocks are the maximal proper intervals of the pattern (interval in positions and value ranks). An interval meeting two or three consecutive blocks must miss a block whose values are between two it meets, by the order 2413. An interval meeting all four contains both middle blocks, including both value extremes, so it is the whole pattern. Thus the four selected patterns recover the good subset. The first and last selected letters of \(A\) are not among its ten highest selected values, since the selected second block lies higher and contains at least \(2t\) letters.

## 3. Comparison of every address

For a high word \(W=P\) or \(Q_g\), cutting after \(c\) high letters produces the order high suffix, \(A\), high prefix. The score for this address is bounded between
\[
             2^N\rho_t F(W,c)\qquad\text{and}\qquad 2^N F(W,c).
\]
Indeed a low subset and a marked high pattern determine the full pattern. Conversely, for a good low subset, the initial and terminal runs among the ten highest selected values of the full pattern are exactly the two selected high pieces: they stop at the first and last selected low values, which are outside those top ten even if some high pieces are empty. Hence the marked high pattern and the low pattern can both be recovered. This includes boundary marks. Other cuts with the insertion in the high block are strictly inside \(A\); the high block is then unsplit, giving upper bound \(2^N F(W,0)\) from the same specification with an unmarked high word.

Every gap outside those forming one of the \(Q_g\) lies strictly within \(A\). For any fixed outside gap and cut, specify the subset of \(A\), whether the inserted maximum is selected, and the marked high pattern of \(P\) when the high word is split (otherwise its unmarked pattern). These determine the resulting pattern: the chosen cut and gap fix the position relative to the low subset, and the high marks determine the two high pieces. Thus every outside address scores at most \(2^N\cdot584\). All high words and cuts except the designated \((3,5)\) score at most \(2^N\cdot581\); for cuts in \(A\) use the first column of the table. The designated address scores at least \(2^N\cdot590\rho_t>2^N\cdot584\), since the inequality holds rationally at \(t=16\) and \(8t/2^t\) decreases thereafter. Every score is for the entire original child; the marked table plus quantified padding bounds certify strict dominance over all addresses rather than comparing only preserving parts.

## 4. Breadth and scope

Circular breadth is the minimum over distinct sites of their shorter circular position distance plus their ordinary absolute value difference. In each copy of \(U\), entries one or two positions apart differ by at least \(2t\) inside a column; across consecutive columns they lie among the final two of one and first two of the next, whose values differ by more than two. Adjacent blocks of \(A\) have ranks differing by at least two, and each of the outer blocks is separated in value from the high word by at least \(b+1\). A positional span of length at most two cannot traverse a whole block, including the nine-letter high block. Within the high block the requirement is just the original linear breadth-four test, which holds; the adjacent 4 and 7 witness equality. All other pairs have positional distance at least three or sufficient value separation. The maximum is inserted at \(g=3\), giving high word
```
4 7 2 10 5 9 3 6 1 8 .
```
The 10 and 9 have circular position distance two and value difference one. They straddle the winning cut, so this is not a linear-distance-three witness. The new maximum is not adjacent to 9, and inserting a letter cannot shorten the circular distances between old letters; hence the child breadth is exactly three. At \(t=16\) the parent has 4,105 sites.

[1359] gives this padding technique with a linear-distance-three winning child but starts at parent breadth three. [3068] establishes the finite positive census through eleven for circular-breadth-four parents and separately gives a smaller obstruction with only a linear-breadth-four parent. The present obstruction concerns the arbitrary circular parent hypothesis at larger sizes; neither the actual greedy starting history nor historical priority is claimed.

Exact reproduction: `sha256sum -c 3086.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The companion exhausts the finite high-word scores and verifies the exact rational padding margin, not the analytic embedding and pattern recovery.

[1359]: https://github.com/blakestone-x/math/blob/8ca104bd8ca49bfa0a7a82a8f4ee5e539bc247ae/OEIS/A371823-breadth-three-global-obstruction-1359/theorem.md
[3068]: https://github.com/blakestone-x/math/blob/b5d86e8faa85601a28a54ae74516255c6732760c/OEIS-A371823/circular-breadth-four-finite-census-3068/theorem.md
