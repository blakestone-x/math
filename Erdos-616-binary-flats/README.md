# Local transversals of projective flats over finite fields

**Further results, 12 December 2026.** [Sharp binary packing cutoffs](packing-cutoffs/README.md) for dimensions 7 through 10 and a [four-member incidence restriction](packing-cutoffs/capped.md) extend the ranges where the projective maxima are attained. In dimensions 9 and 10, the value 31 persists through cutoffs 1,693 and 3,557. The exact transition for unrestricted projective families is still unknown.

12 December 2026 · Blake Stone math project · AI-assisted proof for review

[Ten-page manuscript](proof.pdf) · [Editable TeX](proof.tex) · [Binary dimension five](five/README.md) · [Subspace packing lemma](packing.md) · [Ternary dimension five](ternary.md)

Consider the projective specialization of [Erdős problem 616](https://erdosproblems.ai/problems/616). An edge consists of the projective points of an $m$-dimensional vector subspace over $\mathbb F_q$. Its size is $r=[m]_q$, where $[j]_q=(q^j-1)/(q-1)$. Every nonempty subfamily whose union contains at most $3r-3$ points must have a common point. Over all finite ambient dimensions, how many points can be needed to meet every edge?

**Proposed classification.** For every prime power $q$ and $m\ge3$, the sharp maximum is $[\lceil m/2\rceil]_q$ with two exceptions. It is one when $m=3$ and $q\le4$, and three when $m=5$ and $q=2$.

## The three missing binary cases

[Yi Yu's December preprint](https://aixiv.online/abs/2612.01467) expressly excludes these three dimensions. The [other indexed projective results](https://aixiv.online/problems/erdos-616) and the preprint account for the remaining ranges. We give a self-contained proof. These comparisons use the published abstracts and carry no priority claim.

| Vector dimension over $\mathbb F_2$ | Points in one edge | Sharp transversal number | Ambient dimension of example |
|---:|---:|---:|---:|
| 5 | 31 | **3** | 8 |
| 7 | 127 | **15** | 10 |
| 9 | 511 | **31** | 13 |

In dimension five the general formula predicts seven. Counting the triple intersections of four edges forces the better upper bound three. The [short examples and refinements](five/README.md) include the exact dependence on ambient dimension at the original cutoff and the transition from three to one at cutoff 110 when the ambient dimension is unrestricted.

For seven and nine we select subspaces in the dual space whose annihilators avoid every proposed small transversal. The [packing proof](packing.md) counts flags and bounds the failure probability of a random greedy construction. In the tightest case it is below $1/60000$, even after accounting for all sets of fourteen points. A separate inclusion-exclusion argument in the manuscript proves the local union condition. The proof is existential and requires no sampled packing.

## Verification and limits

Run from this directory with Python 3.10 or later and assertions enabled.

```sh
python3 -B check_packing.py | diff -u packing-checks.txt -
python3 -B check_ternary.py | diff -u ternary-checks.txt -
python3 -B five/verify.py | diff -u five/verification.txt -
```

The [packing check](check_packing.py) uses integer and rational arithmetic for the [probability inequalities](packing-checks.txt). The [ternary check](check_ternary.py) verifies [finite counts](ternary-checks.txt). The [binary enumeration](five/verify.py) checks [every subfamily of five explicit examples](five/verification.txt). The general arguments require mathematical review. There is no proof-assistant verification here.

The [dimension-eight refinement](cutoff/README.md) gives the transition from three to two at cutoff 98. At cutoff 97 the [nine-edge example is minimal](cutoff/minimum.md) even with unrestricted ambient dimension.

For a further question, can one explicitly construct a packing in ten binary dimensions with the stated avoidance property? The unrestricted hypergraph problem is separate. See the [rank 21 certificate](../Erdos-616-rank-21/README.md) and [rank 26 certificate](../Erdos-616-rank-26/README.md).
