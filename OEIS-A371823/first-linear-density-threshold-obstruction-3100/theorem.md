# A linear two-deletion defect can improve even the best parent density: first order 12 (3100)

For a permutation word $w$, let $D(w)$ count distinct standardized subsequences **including the empty one**, and call $D(w)/2^{|w|}$ its density. Let $P$ be an oriented permutation circle of order $n\ge2$. Write $D_*(P)$ for the largest $D$ among all cuts of $P$. A child inserts $n+1$ in any circular gap and then takes any linear cut. Linear breadth is the minimum of position distance plus absolute value difference over distinct pairs. Circular breadth uses shorter circular distance in positions only. Call a child defective if its **linear** breadth is below four.

**Theorem.** The smallest parent order at which a circle of circular breadth at least four has a defective child $q$ satisfying
$$
                    D(q)\ \ge\ 2D_*(P)
$$
is **12**. At that order strict inequality is possible, even when deleting the new maximum from $q$ gives a best parent cut, $q$ is the unique best cut of its chosen insertion gap, and $q$ is the unique best defective child over all addresses.

This rules out the shortcut that even matching the best parent density suffices to exclude a linear defect. **It does not give a defective global maximizer.** For the example a different gap gives a strictly higher score and no defect.

## Exact witness and the source of the gain

Take the parent cut and child
```
p = 10 1 8 5 12 3 6 11    4 9 2 7
q = 10 1 8 5 12 3 6 11 13 4 9 2 7
```
The parent circle has breadth four. The 11 and 13 are adjacent in the linear child, at Manhattan distance three. Deleting 12 and either one of these two adjacent letters gives the same standardized pattern. The parent cut has all 66 two-deletion patterns; the child has 77 of 78.

Number insertion gaps by $g=1,\ldots,12$ after the indicated number of letters of $p$, and cuts by the left rotation $c=0,\ldots,12$ after inserting. Direct enumeration gives:

* $D(p)=D_*(P)=1589$. The other maximizing parent cut is the rotation by six.
* $(8,0)$ gives $D(q)=3181=2D_*(P)+3$. The next best cut of gap 8 gives 3117; its only cut of linear breadth at least four is $(8,8)$, scoring 3092.
* Every other defective child scores strictly less than 3181.
* The unique **global** maximum is 3431 at $(11,6)$, attained by $(6,11,4,9,2,13,7,10,1,8,5,12,3)$ of linear breadth four with all 78 two-deletion patterns. Even $(9,0)$ scores 3291. The example does not defeat an adjacent-gap comparison.

Why can the density go up? For each parent pattern $a$ let $R_g(a)$ collect the numbers of chosen letters before the insertion gap, over all occurrences of $a$ in $p$. Set $F_g=\sum_a|R_g(a)|$. Each pair $(a,r)$ corresponds to a distinct child pattern using the new maximum, since removing that maximum recovers $a$ and its location recovers $r$. Let $I_g$ count how many of these patterns are already present in $p$. Then
$$
                 D(q)-2D(p)=(F_g-D(p))-I_g.
$$
At gap 8 there are 2127 marked patterns: the 538 extra rank choices outnumber the 535 overlaps by three. A genuine two-deletion collision does not determine the balance over all lengths.

## Minimality

Among all qualifying parent circles of order $n$, and **all** their defective linear children, the maximum of $D(q)-2D_*(P)$ is:

| $n$ | Oriented circles | Child addresses | Defective addresses | Maximum excess |
|---:|---:|---:|---:|---:|
| 8 | 2 | 144 | 92 | -5 |
| 9 | 4 | 360 | 208 | -5 |
| 10 | 62 | 6820 | 3596 | -23 |
| 11 | 816 | 107712 | 52224 | -25 |

No circle of order 2 through 7 qualifies. Thus the minimum is also 12 with strict inequality, or using nonempty scores on both sides, since omitting the empty pattern increases each displayed excess by exactly one.

Here is the finite proof, implemented in `verify.py`. Start each circle with 1, without identifying reversals. At each step append any unused letter differing from its predecessor by at least three and from the preceding letter at distance two by at least two, when present. All other positive value differences already suffice at larger position distances. Test the full circular breadth at completion. For each of the $n$ cuts of such a parent, test all $n+1$ linear insertion slots, including both ends. Deleting the new maximum from any child recovers its parent cut and the position of that maximum recovers the slot. These are exactly the $n(n+1)$ addresses, equivalently indexed by first choosing the circular insertion gap and then the child cut.

No old pair can cause a linear defect, since insertion cannot shorten positions in this parent cut and its linear distances majorize circular distances. A slot is defective precisely if an adjacent old letter is $n$ or $n-1$, or an old letter at distance two is $n$. These are actual two-deletion failures: in the adjacent-$n$ case delete either maximum and a common third letter; for adjacent $n-1$ first delete $n$; for $n$ at distance two first delete the intervening letter.

For a cut $w$, enumerate subsets of **values** in increasing mask order. Code a subset's pattern recursively by the code after erasing its largest value followed by the number of selected letters to the left of that value. The empty code is 1; append each number as a base-16 digit. All digits are below 16 here. This is injective on patterns because this last number tells exactly where to reinsert the largest letter. For each code $a$ record $A(a)$, the set of positions in which a maximum can be added to it to give an already present pattern. These are exactly the final digits of nonempty codes whose predecessor code is $a$. Also collect every $R_g(a)$ as above. Then, for insertion into $w$ at each slot $g$,
$$
             D(q_g)=D(w)+\sum_a |R_g(a)\setminus A(a)|.
$$
The program packs one bit per attainable position in disjoint fields of width $n+1$, one field per slot, and subtracts occupied positions by a bit mask, not ordinary arithmetic subtraction. This counts each pattern once, whether or not it has multiple occurrences. Comparison uses twice the **maximum** score across the parent cuts, not twice an arbitrarily chosen cut.

At order 12 only the displayed circle is needed. An additional scorer visits every subset of positions of each parent cut and all 156 children, sorting the relative positions by selected value. These tuples are the inverse standardized patterns. Their distinct counts by length give the scores directly. The two methods agree at every address. The full table is in `replay.txt`.

## Scope and reproduction

[3068] compares the best preserving and failing insertions through order 11. [3086] and [3088] exhibit losses of **circular** breadth under global maximization without losing linear breadth. The [density criterion] uses a separate quantitative hypothesis; the example here does not refute it. The [two-neighbor examples] compare adjacent slots instead of the best parent density. The present result is a finite obstruction to a density-only argument, not a claim of historical priority or a statement about the canonical [A371822] trajectory or [A371823] conjecture.

Run `sha256sum -c 3100.sha256` and `python3 -IB verify.py | diff -u replay.txt -` using Python 3.10 or newer. No network or nonstandard library is needed.

[A371822]: https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq
[A371823]: https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq
[3068]: https://github.com/blakestone-x/math/blob/b5d86e8faa85601a28a54ae74516255c6732760c/OEIS-A371823/circular-breadth-four-finite-census-3068/theorem.md
[3086]: https://github.com/blakestone-x/math/blob/a9782b6bb80ec8ecc14a30971876d7747f3e234d/OEIS-A371823/circular-breadth-four-infinite-obstruction-3086/theorem.md
[3088]: https://github.com/blakestone-x/math/blob/05079921c68b868684b4b9a857c678e4c3754b71/OEIS-A371823/smallest-circular-breadth-obstruction-3088/theorem.md
[two-neighbor examples]: https://github.com/blakestone-x/math/blob/b782e9d99ba5a273b2e2b6aa509311b95820cb7b/Golden-permutation-patterns/skew-padding.md
[density criterion]: https://github.com/blakestone-x/math/blob/b782e9d99ba5a273b2e2b6aa509311b95820cb7b/Golden-permutation-patterns/insertion-density/README.md
