# Sharp parity-dependent affine rank on the quaternary nine-row Plotkin boundary

**Theorem.** For every positive integer k, let X consist of nine words of length 6k over a four-letter alphabet, with minimum Hamming distance at least 5k. Fix any identification of the alphabet with F₂². If k is odd the nine words are affinely independent over F₂ (affine rank 8). If k is even their affine rank is at least 7. Both rank bounds are sharp, for every k, in the Hamming metric. In particular the conclusions apply to any unit edit code with the same parameters because edit distance is at most Hamming distance. The sharp Hamming examples given below are not claimed to attain that edit distance.

**Equality case.** A coordinate contributes its number of unordered pairs with equal letters; with nine rows and four letters this is at least 6, uniquely for multiplicities (3,2,2,2). Every pair can agree in at most k coordinates. Summing over the 6k coordinates gives at least 36k; summing over the 36 pairs gives at most 36k. Therefore all columns have these balanced multiplicities and every pair agrees exactly k times.

**The relation space.** An affine relation among the nine points in characteristic two is an even-size subset S whose coordinatewise XOR is zero. All such relations form a binary space W with dimension 8−r, where r is the affine rank: the nine augmented row vectors (1,x_i) have rank r+1. In a given coordinate, writing the four values as 00,01,10,11, zero XOR on an even-size S forces the parities of its four letter counts to be identical. Indeed zero XOR equates the parities of the three nonzero-letter counts, and even total equates the fourth. No nonempty relation can have size 2 because rows are distinct.

A size-six relation would have counts (2,2,2,0) in even parity or (3,1,1,1) in odd parity, up to permutation, since ambient counts never exceed three. Both patterns contribute three equal pairs at each coordinate. This gives 18k agreements within those six rather than the required 15k. A size-eight relation must have counts (2,2,2,2): odd parity would require two triples (or a letter count at least five), impossible in an ambient column. This would give 24k rather than the required 28k agreements. Thus every nonzero relation has size four.

**No two distinct relations.** If A,B are distinct four-relations, their symmetric difference is another nonzero relation of size four. Consequently |A intersect B|=2. The two common row indices, the two unique to A, and the two unique to B form three disjoint pairs having the same word difference d. Its weight is exactly 5k. At any of d’s k zero coordinates each pair is constant; these three letters must be distinct, since two pairs in the same letter would give a forbidden multiplicity four. So their six rows contribute three agreeing pairs at each such coordinate. At each of the other 5k coordinates, each of the three pairs consists of the two letters in a coset of the subgroup {0,d_j} of F₂². If all three pairs occupied the same coset, two distinct letters would have multiplicity three in that column; the ambient column has only one tripled letter. The three pairs therefore split 2+1 between the two cosets. The six-row pattern is (2,2,1,1), contributing two agreeing pairs there. In total these six rows would have 3k+2(5k)=13k agreements, contradicting the required 15k. Hence W has dimension at most one, and r>=7.

**Parity of the unique possible parallelogram.** Suppose S is a four-relation. At each coordinate its four symbols are either all distinct or form two equal pairs; four equal symbols are forbidden. A two-pair coordinate contributes exactly two agreeing pairs within S, and an all-distinct coordinate contributes none. Since its six pairs agree k times apiece, there are 3k two-pair and 3k all-distinct coordinates. Each of the three pair matchings occurs exactly k times. Let b count two-pair coordinates whose unique ambient tripled symbol is outside the two letters occupied by S. The five other rows at an all-distinct coordinate have counts (2,1,1,1), contributing one agreement. At a two-pair coordinate with the triple on an occupied letter their counts are (2,2,1,0), contributing two. At one of the b other coordinates their counts are (3,2,0,0), contributing four. The ten exterior pairs therefore have 10k=3k+2(3k−b)+4b=9k+2b agreements, so b=k/2. For odd k this is impossible: W=0 and r=8. For even k the unique possible parallelogram has (5k/2,k/2) two-pair sites with the tripled letter inside and outside its occupied letters, respectively.

**Sharpness.** The two explicit witnesses are listed below and independently verified by the accompanying standard-library Python checker. The length-six example has Hamming distance 5 and affine rank 8. Repeating each coordinate k times gives rank 8 and Hamming distance 5k for every odd k, since this duplication is an injective linear map. For even k repeat each coordinate of the length-12 rank-seven, Hamming-distance-ten example k/2 times. Its only relation is rows 1,2,3,4. Direct scalar unit edit gives only 3 and 5 respectively for the base examples. These are examples for sharpness of the Hamming theorem, not solutions to E₄(6,5) or E₄(12,10) in edit distance.

**Choice of symbols.** Every permutation of four symbols is affine on F₂² (AGL(2,2) has 4·6=24 distinct permutations). Even-support affine relations are therefore intrinsic to the equality pattern: independent symbol permutations in each coordinate and coordinate permutations preserve all conclusions about rank and supports. They need not preserve unit edit distance and are not used as edit-code equivalences.

Length 6, Hamming rank 8:
```text
000000
101111
210122
221033
332103
303232
012331
122220
233310
```
Length 12, Hamming rank 7:
```text
000000000000
111111111100
222222110011
333333001111
103023122222
033012213333
302201331233
220130323123
211300232312
```