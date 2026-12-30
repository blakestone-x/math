# Verification

Two independent internal analytical audits passed, and both independently replayed the exact finite counterexample. The source Theorem 1.3 and final open multiplicity-removal question were checked directly against arXiv:2612.46627v1. Fan–Gao–Peng–Wang–Zhong, Integers 13 (2013), A52, Theorem 1.4 already establishes the direct constant here, and is explicitly cited.

Run `node checker.js`. This author checker enumerates the 127 nonempty positional subsets of the seven-term sequence, computes each component sum modulo 2 and 6, respectively, and uses integer-scaled weights 6/order. It finds 48 subsets of scaled weight at most six and nine zero sums with weights 7,7,8,11,8,11,10,10,9. Thus no tiny zero-sum occurs. Both order-six elements occur once.

These exact checks complement the explicit analytical proof. No external peer review or formal proof assistant verification is claimed. Recent and older literature, direct problem registries and repository searches found no exact overlapping counterexample; provisional priority only.

Scope: negative answer at m=2,k=3 to universal removability of the multiplicity hypothesis. No direct t=η disproof; no claim about removing the hypothesis in other parameter regimes.

## Unique-orbit supplement
Two further independent analytic audits passed the classification of all failures of the multiplicity assumption in C₂⊕C₆ (not all extremizers). The author orbit checker enumerates exactly 5,500 eligible length-seven multisets, finding six survivors. One independent implementation considers the 19,448 length-seven multisets on the 11 nonzero elements, filters to 5,500 with no repeated order-six element, and uses minimum-weight dynamic programming: exactly six pass. The other independently enumerates the same 5,500 filtered multisets in CRT coordinates with 54,418 positional-subset tests before early stopping, finding exactly six survivors. The analytic classification and automorphism transitivity prove the result without computation.

Run `node orbit-checker.js` for the author's supplementary enumeration.