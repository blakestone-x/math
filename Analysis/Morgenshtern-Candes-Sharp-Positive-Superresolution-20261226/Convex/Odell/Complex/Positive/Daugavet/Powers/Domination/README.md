# Quadratic domination of multilinear forms and polynomials

**27 December 2026 · proposed results for specialist scrutiny**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Internal reviews](reviews) · [Lean scope](formal/README.md) · [Exact tests](verify.py) · [Continuation](HANDOFF.md) · [Related Little Grothendieck questions](Constants/README.md)

## The result in plain language

A polynomial on a space of continuous functions can depend on every point of the input. Can we put probability weights on those points, once for the polynomial, so that the average squared input always controls the output? For inputs of maximum size one the answer is yes. For complex scalars the price grows linearly with the degree. A signed complete graph shows one cannot do better. The same order works for complex JB*-triples. The general proof uses the order of a random sequence of projections twice, once forwards and once backwards.

## Main statements

For a space E let Kₙ(E) denote the least cost of the following domination. For every scalar continuous n-homogeneous polynomial P there is a linear contraction S from E into a Hilbert space, depending on P, with

$$|P(x)|\le K_n(E)\,\|P\|\,\|x\|^{n-2}\|Sx\|^2.$$

The orders below are uniform up to absolute factors for n ≥ 2.

| Setting | Proposed result | Argument |
| --- | --- | --- |
| Complex JB*-triples | Kₙ ≤ Cn, with matching order on every fixed infinite-rank triple | [Theorem 9](ordered.tex) and [Proposition 10](star.tex) |
| Complex C*-algebras | The same upper bound using the average of one left and one right state | [Ordered products](ordered.tex) |
| Complex r by r matrices | Kₙ has order min(n,r), also the worst order over triples of rank at most r | [Theorem 11](rank.tex) |
| Complex d-coordinate maximum norm | Kₙ has order min(n,√d), also for the probability measure version | [Theorem 12](dimension.tex) |
| Real d-coordinate maximum norm | Kₙ ≥ c min(n²,d) | [Proposition 13](real.tex) |
| Real C₀(K) | Kₙ ≤ C n² log²(n+1), including domination by a probability measure | [Theorem 14](real-near.tex) |
| Scalar and Hilbert targets on infinite C(K) | Sharp power two of the input in the moment estimate | [Walsh tests](sharp.tex) |

The starting point is [Theorem 1](jb.tex) with [Proposition 3](clipping.tex). On the unit balls of complex JB*-triples, every scalar n-linear form T for n ≥ 3 admits one Hilbert contraction per variable with

$$|T(x_1,\ldots,x_n)|\le 24\|T\|\sum_j\|S_jx_j\|^2.$$

This is a weighted estimate for arbitrary jointly distributed inputs on the balls. Global products of seminorms fail in these degrees. Classical absolute summability bounds raise list norms to different powers. The polynomial result avoids the exponential loss from full polarization. Two intermediate proofs give a [cubic cost without classifying the domain](polynomial-cost.tex) and a [direct commutative argument](thin.tex).

## Consequences and a correction to a factorization implication

* [Theorem 4](nets.tex) upgrades the 2010 sequential theorem of [Peralta, Villanueva, Wright and Ylinen](https://doi.org/10.1017/S030821050900047X) to arbitrary nets on bounded sets for maps whose Aron–Berner extensions have values in the original target. It also applies directly to separately weak-star to weak continuous multilinear maps on JBW*-triples.
* [Theorem 15](second-ac.tex) proves the exact threshold σ ≥ 1−2/n for universal diagonal dominated (p,σ)-continuity of scalar polynomials on any infinite C(K), n ≥ 3, p ≥ n finite, either field. For every 0 < σ < 1 the diagonal estimate can hold while the mixed one fails. This contradicts implications in Proposition 2.5, Corollary 2.6, Remark 3.1 and Theorem 4.5 of the [archived Achour–Dahia–Rueda–Sánchez Pérez manuscript](https://hdl.handle.net/10251/49170). The comparison is limited to that version. The publisher PDF was unavailable.
* [Theorem 16](problem43.tex) answers both parts of [Cabezas–Martín–Peralta Problem 4.3](https://arxiv.org/abs/2206.11621v1). Polynomials on a complex JB*-triple with the Daugavet property or its alternative satisfy the corresponding Daugavet equation when their extensions have values in the original triple. This works for a strictly larger class than weakly compact polynomials. The proof uses a holomorphic flow and is independent of the estimates.

## Evidence and limits

The real upper bound has [two](reviews/real-near-analysis.md) [reviews](reviews/real-near-cmb.md). Whether its logarithms can be removed remains open here. Two reviews of the general degree estimate are [here](reviews/ordered-analysis.md) and [here](reviews/ordered-prob.md). The [first proof](reviews/analysis-audit.md), [alternate flow](reviews/other-audit.md), [bidual argument](reviews/nets-cmb-audit.md), [Daugavet application](reviews/polynomial-prob-review.md) and [literature comparison](reviews/second-review.md) are reviewed separately. Some reports refer to earlier concatenated drafts. [Five Lean checks](formal/README.md) cover parts of the general degree proof. The other arguments remain paper proofs. No external refereeing, exhaustive priority determination or claim of a best numerical coefficient is implied.
