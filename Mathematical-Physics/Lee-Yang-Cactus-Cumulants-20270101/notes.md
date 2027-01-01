# Scope and checks

## Why the last two edges matter

The [December block calculation](../Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/blocks/cactus.md) computes a determinant correction when one permutation orbit is activated. A four-cycle with alternating signs has four disagreements. The new correction then involves a subtraction, so the linear identity used for short orbits no longer proves the coefficient comparison. The [degree-two rule](../Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/blocks/marks.md) in the same project tracks two different ends of a path. The present argument continues that elimination when the ends coincide downstairs. That operation leaves positive interactions between potentially different lifts. Deleting them and using the previously established repeated-mark rule avoids an expansion in the number of disagreements.

There are two distinct ingredients. The coincident-end argument proves the entire cactus case. The tangent-variable argument in the attachment step also allows arbitrary blocks with trivial transport. In that step it matters that Watanabe's comparison is already in the tangent variables. A substitution of an arctangent into a series ordered by coefficients would need a separate sign argument.

## Boundary of the argument

A vertex of degree three generally has a cubic term in its conditional spin mean. For instance if all three strengths are $J>0$ the coefficient of $\sigma_1\sigma_2\sigma_3$ is $(\tanh(3J)-3\tanh J)/4<0$. Replacing a mark by this product does not yield the positive linear combination used in the proof. A change of basis would also have to account for three prescribed lifts when the eliminated mark is the root. This is why a general twisted block of minimum degree three is still a separate problem.

The proof is for signed cumulants at zero field. It does not give coefficient comparison in $w=\operatorname{sech}^2 h$ about $w=0$, the strong-field variable of [the earlier manuscript](../Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/manuscript.md). The case of an arbitrary finite cover of a connected base is open here. We make no priority claim.

## Reproduction

The [program](check.py) uses the exact edge parameter $c=\exp(2J)>1$. The weight of equal incident spins is $c$ and the weight of opposite spins is one after removing a common positive factor. It computes moments by fixing the spins above the common vertex and summing each remaining branch independently. It checks that computation directly against an all-spin sum up to order four on the first example. It uses the ordinary moment–cumulant recurrence, with the block through the root distinguished, to recover joint cumulants independently of the graph reductions. Multiplication by $Z^k$ clears all denominators in order $2k$ since every nonzero block has even size. All comparisons use exact integers.

| Cover | Sheets | Highest order | Comparisons | Result |
| --- | ---: | ---: | ---: | --- |
| Triangle and two-edge cycle | 4 | 8 | 3,200 | All strict |
| Two triangles and a two-edge cycle | 4 | 8 | 26,544 | All strict |
| Five-cycle and four-cycle permutations | 5 | 6 | 9,420 | All strict |
| Two twisted pairs and an untwisted complete block | 4 | 6 | 7,536 | All strict |
| Disjoint isomorphic copies | 4 | 6 | 1,280 | All equal |

For the four connected examples the tree edges use identity matchings. The program checks transitivity of the sheet action, noncommutation and the triviality of its centralizer, so the root-lift tests are genuinely individual. On these examples 1,312 comparisons are on distinct marks, including 78 of order six. The other comparisons exercise the recovery of repeated marks. See [checks.txt](checks.txt) for the counts by order.

## Sources

* Yusuke Watanabe, [A Covering Conjecture for the First Lee–Yang Zero of the Ferromagnetic Ising Model, version 2](https://arxiv.org/abs/2612.02542v2). See Corollary 3.9, Lemma 7.18, Theorem 11.10, Conjecture 12.5 and Remark 12.7.
* Federico Camia, Jianping Jiang and Charles M. Newman, [Monotonicity of Ursell functions in the Ising model](https://arxiv.org/abs/2207.12247) and the [erratum with replacement proof](https://arxiv.org/abs/2611.09151). We rely on the corrected argument.
* The repo's [repetition and substitution rules](../Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/blocks/marks.md) and [block analysis](../Watanabe-Rooted-Lee-Yang-Moments-Locality-and-Covers-20261226/blocks/blocks.md), 26 December 2026.
