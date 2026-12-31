# Equilateral sets in every ℓ1 sum of two Euclidean spaces

**Theorem.** For every pair of nonnegative integers a,b, the normed space E^a ⊕₁ E^b contains an equilateral set of a+b+1 points.

This answers the exact question posed by Aaron Lin in [his 2018 preprint](https://arxiv.org/abs/1811.04783) and [2020 journal article](https://doi.org/10.1007/s13366-019-00455-w), motivated by a possible counterexample to Petty's equilateral-set conjecture. Lin's earlier constructions cover all min(a,b)≤27 and several other ranges, but not all pairs.

The proof is deterministic. A finite Fourier variational problem produces one Euclidean Gram matrix of rank a and a complementary matrix of rank b whose ordinary distances sum to one. A weighted convolution estimate gives strict support positivity at a scalar intermediate-value root; an index-two coset of C_(N/2) × C₂ accommodates every even order N. A one-point extension handles the odd orders.

This is an exact existence theorem for two Euclidean factors. It does not assert the maximum possible cardinality, solve the general Petty conjecture for arbitrary normed spaces, or depend on numerical evidence. The manuscript explicitly records the correction to a rejected preliminary Gram-sign argument. See [manuscript.pdf](manuscript.pdf) and [manuscript.tex](manuscript.tex) for the proof and VERIFICATION.md for the independent review scope.
