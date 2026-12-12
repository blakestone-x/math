# Uncountable Sidon perturbations

[Three-page proof](proof.pdf) · [LaTeX](proof.tex)

**12 December 2026. AI-assisted proof proposal for review.** This is an affirmative answer to [Problem 15 in Nathanson's *Extremal problems and the combinatorics of sumsets*](https://arxiv.org/pdf/2310.18277#page=12), under the characteristic-zero and nontrivial absolute value assumptions of the preceding theorem. No priority claim is intended.

## Result

Give each member of an uncountable subset of the field its own positive tolerance. One can move each point by less than that tolerance, retaining distinctness, so that the new points are algebraically independent over the rationals. All orders $h$ therefore work at once. In an $h$-Sidon set, different multisets of $h$ elements have different sums.

The key facts are that every ball has the cardinality of the field and that fewer than that many choices, taken in initial ordinal order, generate too few algebraic elements to fill the next ball. This uses choice and does not require continuity, a uniform tolerance, a separation hypothesis, or a regular cardinal.

The second page gives a Borel rule for complete separable fields by a Cantor construction. The third gives a fixed-order theorem over normed spaces and a sharp dimension criterion for simultaneous orders in characteristic zero.

## Prior work and proof checks

- [Nathanson, *Sidon sets and perturbations*](https://arxiv.org/abs/1707.04522) treats the countable perturbation problem. His [2026 note on normed vector spaces](https://arxiv.org/abs/2609.09249) is related. The comparison here is limited to its indexed description, which uses separation of the original sumset.
- The Borel construction is an application of the method of [Mycielski, *Independent sets in topological algebras*](https://doi.org/10.4064/fm-55-2-139-147). The proof is included.
- A point needed in the normed-space extension is that a ball has full **affine dimension** over the rationals. Its affine span can still be proper in infinite dimension, for example with the $t$-adic absolute value on $\mathbb Q((t))$. The proof only avoids a span of smaller dimension.
- Characteristic $p\le h$ obstructs distinct images for any two requests. In characteristic zero the finite-dimensional case for all orders is sharp because rational affine dependence is precisely the obstruction. These arguments need no finite computation. No proof-assistant verification is claimed.

**Next question.** For complete nonseparable valued fields, which topological conditions suffice for a single Borel rule valid simultaneously for all center and radius pairs?
