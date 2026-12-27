# Quadratic domination of multilinear forms and polynomials

**27 December 2026 · proposed results for specialist scrutiny**

[Manuscript](paper.pdf) · [Editable source](paper.tex) · [Internal reviews](reviews) · [Lean scope](formal/README.md) · [Exact tests](verify.py) · [Continuation](HANDOFF.md) · [Related Little Grothendieck questions](Constants/README.md)

## The result in plain language

A polynomial on a space of continuous functions can depend on every point of the input. Can we put probability weights on those points, once for the polynomial, so that the average squared input always controls the output? For inputs of maximum size one the answer is yes. For complex scalars the price grows linearly with the degree. A signed complete graph shows one cannot do better. The same order works for complex JB*-triples. The general proof uses the order of a random sequence of projections twice, once forwards and once backwards. For real polynomials on triples, including matrix spaces, a new argument gives a quadratic upper bound up to a squared logarithm. The quadratic order is exact for polynomials invariant under coordinate sign changes on real cubes.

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
| Real JB*-triples, including complex triples viewed as real | Kₙ ≤ C n² log²(n+1). On a real C₀(K) one can take a probability measure | [Theorem 14](real-triples.tex) |
| Positive contractions in a real or complex C*-algebra | Sharp quadratic cost for a state, for polynomials vanishing at zero, even without homogeneity | [Proposition 15](real-positive.tex) |
| Even polynomials on real cubes with at most r odd exponents per monomial | Quadratic cost in n times C to the power r+1 | [Proposition 16](real-walsh.tex) |
| Scalar and Hilbert targets on infinite C(K) | Sharp power two of the input in the moment estimate | [Walsh tests](sharp.tex) |

The starting point is [Theorem 1](jb.tex) with [Proposition 3](clipping.tex). On the unit balls of complex JB*-triples, every scalar n-linear form T for n ≥ 3 admits one Hilbert contraction per variable with

$$|T(x_1,\ldots,x_n)|\le 24\|T\|\sum_j\|S_jx_j\|^2.$$

This is a weighted estimate for arbitrary jointly distributed inputs on the balls. Global products of seminorms fail in these degrees. Classical absolute summability bounds raise list norms to different powers. The polynomial result avoids the exponential loss from full polarization. Two intermediate proofs give a [cubic cost without classifying the domain](polynomial-cost.tex) and a [direct commutative argument](thin.tex).

## Sharp auxiliary estimates and the real case

The [fixed-rank theorem](real-fixed-rank.tex) determines the cost of the matching extension on Gram matrices of rank at most d, up to factors depending only on d. For even n and sign degree at most r between 2 and n, its norm has order $r^{d-1}$. The lower examples are homogeneous and the upper estimate allows arbitrary ordinary degree. [Proof audit](reviews/real-fixed-rank-cmb.md).

[Theorem 18](real-diagonal.tex) gives a sharp Markov inequality. For a multi-affine degree-m polynomial Q on the unit cube with values in a Banach right module over a unital C*-algebra and algebra elements $r_i$ with row and column norms at most one and $\max\|r_i\|\le1/m$,

$$\left\|\sum_i(\partial_i Q)\cdot r_i\right\|_\infty\le C m\|Q\|_\infty.$$

This resolves the first-derivative difficulty in a [conditional reduction](real-reduction.tex). The remaining approximation estimate depends on the actual activation functions. See the [internal review](reviews/markov-analysis.md).

The tempting scalar substitute fails. For degree n on the real cube, weight $2^j$ for variable j and evaluation at $\tfrac43 2^{-j}$, the threshold for small values is of order $n\log n$. Even polynomials can have every monomial of at least that order and value tending to one while bounded by one on the cube. Compare the [upper bound](weighted-upper.tex), [initial obstruction](real-vanishing-false.tex), [full order construction](real-vanishing-counter.tex) and [review](reviews/weighted-vanishing-audit.md). This does not settle the actual real domination constant.

The [companion paper](Composition/README.md) gives sharp laws for uniform approximation after composition, including a positive decomposition estimate and a functional calculus criterion for operator Lipschitz functions.

## Consequences and a correction to a factorization implication

* [Theorem 4](nets.tex) upgrades the 2010 sequential theorem of [Peralta, Villanueva, Wright and Ylinen](https://doi.org/10.1017/S030821050900047X) to arbitrary nets on bounded sets for maps whose Aron–Berner extensions have values in the original target. It also applies directly to separately weak-star to weak continuous multilinear maps on JBW*-triples.
* [Theorem 23](second-ac.tex) proves the exact threshold σ ≥ 1−2/n for universal diagonal dominated (p,σ)-continuity of scalar polynomials on any infinite C(K), n ≥ 3, p ≥ n finite, either field. For every 0 < σ < 1 the diagonal estimate can hold while the mixed one fails. This contradicts implications in Proposition 2.5, Corollary 2.6, Remark 3.1 and Theorem 4.5 of the [archived Achour–Dahia–Rueda–Sánchez Pérez manuscript](https://hdl.handle.net/10251/49170). The comparison is limited to that version. The publisher PDF was unavailable.
* [Theorem 24](problem43.tex) answers both parts of [Cabezas–Martín–Peralta Problem 4.3](https://arxiv.org/abs/2206.11621v1). Polynomials on a complex JB*-triple with the Daugavet property or its alternative satisfy the corresponding Daugavet equation when their extensions have values in the original triple. This works for a strictly larger class than weakly compact polynomials. The proof uses a holomorphic flow and is independent of the estimates.

## Evidence and limits

The [real upper bound](real-triples.tex) has [two](reviews/real-triples-analysis.md) [reviews](reviews/real-triples-comb.md). A [sharp obstruction](real-barrier.tex) shows that the degree condition and circle bound alone can lose both logarithmic factors. Whether the original domination problem needs them remains open. The [earlier scalar proof](real-near.tex) and its [two](reviews/real-near-analysis.md) [reviews](reviews/real-near-cmb.md) are retained separately.

The positive interval estimate comes from a polynomial in activation indicators that is always a positive contraction and is exact for a single input. For the Walsh estimate the same construction yields a Gram matrix. A signed law on signs realizes the average over perfect matchings of any fixed order. The upper estimate grows exponentially in the order. The final example of [the same section](real-walsh.tex) proves that this particular extension can amplify the norm by at least exp(c n^(2/3)) for infinitely many even degrees. See the [independent review](reviews/real-extra-analysis.md).

Two reviews of the general degree estimate are [here](reviews/ordered-analysis.md) and [here](reviews/ordered-prob.md). The [first proof](reviews/analysis-audit.md), [alternate flow](reviews/other-audit.md), [bidual argument](reviews/nets-cmb-audit.md), [Daugavet application](reviews/polynomial-prob-review.md) and [literature comparison](reviews/second-review.md) are reviewed separately. Some reports refer to earlier concatenated drafts. [Five Lean checks](formal/README.md) cover parts of the general degree proof. The other arguments remain paper proofs. No external refereeing, exhaustive priority determination or claim of a best numerical coefficient is implied.
