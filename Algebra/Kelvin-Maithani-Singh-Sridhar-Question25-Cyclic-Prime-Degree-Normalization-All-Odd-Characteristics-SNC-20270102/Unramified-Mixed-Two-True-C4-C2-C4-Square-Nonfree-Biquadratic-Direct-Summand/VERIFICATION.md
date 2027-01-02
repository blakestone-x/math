# Verification

## Mathematical evidence and scope

Three separate internal cold reviews (Odds, Matroid and Binary) cleared the 7,432-byte underlying proof. An additional independent final fidelity review checked the complete recovered 20,600-byte TeX against that proof, including the following substantive points:

1. The six paired horizontal primes in `W(k)[i][x,y,z]_(i-1,x,y,z)` are distinct and the conjugate pair norms are prime over the original regular local base. Their valuations provide two independent full-order quartic Kummer classes. The lifted cyclotomic involution commutes with the quartic generators.
2. For odd q ≥ 13, strong Hensel lifting gives the required root precision and the exact completely split vertical generic fiber after taking the cyclotomic fixed field.
3. The actual biquadratic bottom and all three quadratic subnormalizations are identified; the horizontal and vertical height-one bases and integral trace lattice are valid. The saturated weighted parity kernel is a free rank-one module over C/2 but not a direct summand of the ambient rank-four free module there. Its nonsplitting forces nonfreeness, and the exact short resolution gives bottom projective dimension one.
4. The two cyclotomic constant extensions are disjoint from the split extensions. The explicit quotient homomorphisms preserve the bottom and yield exactly the stated true groups. The first normalized trace is integral by its cyclotomic integral basis. At the degree-four constant factor, the involution raises valuation by at least three, and invariant valuations are even; its trace therefore has valuation at least four, which makes division by two integral. The two integral projections compose.
5. Height-one intersection and faithful completion descent are valid for the finite normalizations. Both higher normalizations have the same nonfree direct summand; no upper projective-dimension estimate follows or is asserted.

One purely editorial source change adds parentheses around a denominator in the direct identity for the invariant square root. The final TeX has the original contents with that clarification and a terminal newline; the mathematical content is unchanged.

## Prior art screen (2027-01-02)

* [Sridhar, arXiv:2103.12023v2](https://arxiv.org/pdf/2103.12023v2), 2021, Introduction and Examples 2.12, 4.8: known mixed-characteristic biquadratic obstructions, not the true quartic-product lifting and direct-summand conclusion.
* [Katz–Sridhar, arXiv:2403.04972v2](https://arxiv.org/html/2403.04972v2), 2025, Theorem 5.1 and Example 5.2: small Cohen–Macaulay algebra existence under ramification hypotheses, distinct from a free full normalization; Koh's antecedent is credited there and in this manuscript.
* [Maithani–Singh–Sridhar, arXiv:2511.19800v3](https://arxiv.org/html/2511.19800v3), 2026: equal characteristic normalization results, not the present unramified mixed-characteristic quartic-product result.
* Rolling 90-day search (since 2026-10-03) and older literature search used variants of mixed characteristic, unramified, non-Cohen–Macaulay normalization, biquadratic, cyclic quartic, degree sixteen, and abelian Galois. No matching result was found in the primary sources retrieved. This is a screening result, not an exhaustive priority certificate.
* Current canonical repository checked at 9ebcfbefc93a35c3fa775654d75e1a7145e7969c: all existing child folders in the MSS research family, including the complete mixed-characteristic classification whose wild examples explicitly require ramified bases, and the separate true-cyclic and elementary-abelian unramified companions. No matching unramified true quartic-product direct-summand construction was found.

## Build

The source compiled twice using pdfTeX 1.40.26, LaTeX2e 2024-11-01 patch level 2 and the AMS fonts/packages, with no unresolved references, errors, or overfull box warnings on the second pass. The resulting six PDF pages were rendered and inspected. A normal TeX Live installation can reproduce the manuscript with two runs of pdflatex paper.tex. Artifact hashes identify the delivered source and PDF; timestamps may change PDF bytes on rebuilding.

This is a human-readable internally audited proof, not a Lean formalization or external peer-review acceptance.
