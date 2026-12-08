# Exact greedy row 27 by two scoring decompositions

Starting from the [verified row 26](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Golden-permutation-patterns/row-26.md), rotate the parent in all 26 ways and insert the new maximum in all 27 slots of each rotation. Among these 702 candidates the unique winner scores **92,138,355**, compared with **91,951,945** for the runner-up. Here and below the score counts distinct nonempty standardized subsequences.

The winner is obtained at zero-based parent cut 0 and insertion slot 8. The runner-up has the same circular child but uses parent cut 4 and insertion slot 4. The winning word and its counts by length are:

~~~text
12 25 4 17 9 22 14 1 27 6 19 11 24 16 3 8 21 13 26 5 18 10 23 2 15 7 20
1 2 6 24 120 720 5038 39762 302135 1582560 4911326 9859282 14436305 16626393 15676029 12352368 8218233 4633346 2210384 886821 295919 80727 17550 2925 351 27 1
~~~

The winner has both linear and circular breadth 6. Every deletion of exactly one, two, three or four letters produces a distinct pattern for that deletion size. The five-deletion layer falls three short of the unrestricted binomial count. This extends the exact finite verification of [A371823](https://lefttosolve.com/p/oeis-a371823) through 27; it is not a general solution.

The best linear-breadth-below-four candidate scores 81,613,697, and the best circular-breadth-below-four candidate scores 89,139,248. There are 154 bad slots of linear breadth below four. Each loses to a cyclic neighboring slot in its fixed parent rotation; the minimum improvement is **4,717,451**, with witness at parent cut 15, slot 1.

## Count all cuts of a circle from circular-pattern support

This is a different grouping from the [row-26 scorer](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Golden-permutation-patterns/verify_greedy_26.js), which counts every insertion slot at a fixed parent cut. Here the insertion edge is fixed and all cuts of the child circle are counted together.

For a fixed circle \(q\) and a selected subset \(U\) of \(k\) labels, start the selected subword at its minimum, read it in the oriented direction, and standardize. Call this canonical cyclic pattern \(\tau(U)\). Each distinct pair \((\tau,j)\), with \(j\) a start index in the anchored canonical word, gives a distinct ordinary linear pattern. Indeed standardizing the linear pattern and rotating back to its minimum recovers both \(\tau\) and \(j\).

Index the cuts by the first position they would give in the whole word. For an occurrence \(U\) of \(\tau\), let \(x\) be its selected position \(j\) and \(y\) its previous selected position on the circle. The cuts that realize that linear representative from \(U\) are precisely the positions in the oriented arc \((y,x]\): none of the other selected points appear on that arc. For a singleton the arc is the whole circle. Hence, with arc endpoints determined by \(U,j\), the exact length-\(k\) score at cut \(c\) is
\[
 |P_k(q_c)|=\sum_{\tau}\sum_{j=0}^{k-1}
   \mathbf 1\!\left\{c\in\bigcup_{U:\,\tau(U)=\tau}(y_{U,j},x_{U,j}]\right\}.
\]
This applies to every cut at once. In particular if a cyclic pattern has only one occurrence, its \(k\) arcs partition the cut positions and it contributes exactly one to every cut. Therefore only repeated cyclic patterns can affect a rotation comparison. For a cyclic type occurring twice its contribution is one plus the indicator that the two occurrences start at different canonical indices at the tested cut.

To implement this without retaining tuples, assign exact integer IDs to each anchored cyclic pattern. When growing a chosen subset by adding its maximum, its smallest label stays fixed. The smaller pattern ID and the gap after one of its \(k-1\) elements recover the new anchored cyclic pattern; this gives an injective key and does not rely on hashing. For each length, the checker builds those IDs and unions arc masks per \((\tau,j)\) using integer OR. Bit-sliced addition turns the masks into the counts by cut. The word has been fixed throughout the arc pass, so all circular types have a common indexing convention. The work per circle is \(O(n2^n)\) and calculates all of its \(n\) cuts together.

Finally every candidate is identified uniquely by the circular insertion edge and the choice of its first position. There are 26 edges and 27 cuts of the corresponding child circle. Removing the newly inserted 27 reconstructs the specified parent rotation; a cut starting with 27 is insertion slot 0. This certifies that comparing the 26 cut profiles covers the same 702 candidates as the original search, including the two slot choices at either end of a linear parent.

## Reproduction

Use [verify_greedy_27.js](verify_greedy_27.js) with Node. The recorded score matrix was computed by the row-26 simultaneous insertion method, using the new parent. The independent circular support scorer reproduced all 702 matrix entries from scratch and checked every coefficient of the winning profile. Selective modes are also provided. Example commands:

~~~sh
node verify_greedy_27.js audit
node verify_greedy_27.js winner
node --expose-gc verify_greedy_27.js full
~~~

The literal audit compares 5,039 small rotation profiles from all permutations of sizes at most six. The winner mode independently checks all 27 cuts of the winning circle. To distribute the full 26-circle comparison, run `node --expose-gc verify_greedy_27.js shard INDEX COUNT` once for each shard index from 0 through `COUNT-1`. Runtime depends on hardware and big cases use substantial memory. The checker uses deterministic integer keys and bitwise masks, with no probabilistic duplicate test or pruning.

Related exact result: [circular one-deletion classes and the Farey boundary](circular-deletions.md).
