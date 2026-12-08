# Math proof batch for review · 2026-12-08, 13 UTC

## Wiesner's dyadic Franel valuation for every odd exponent

[The centered 2-adic transfer proof](../Franel-dyadic-transfer/README.md) determines the valuation of the difference between the \(r\)-th binomial power sum on row \(2^q-1\) and its first-power sum, for every \(q\ge2\) and odd \(r>1\). It equals \(3q-3+v_2(r-1)\). Thus Wiesner's proposed value holds eventually for every fixed exponent \(r=2^m+1\), with the explicit condition \(2^q>3q+m-2\). The companion Lean file checks the finite bases only. This strengthens the dyadic direction and does not address odd primes or claim the already-known refutation of a uniform cutoff.

[Odd-prime Franel residues](../Franel-prime-power-rows/deep-franel-residues.md): an exact quadratic discriminant determines the root splitting in the cancelling branches with nonzero linear anchor coefficient. The short anchor row already determines the first double-disc quadratic. The exact checker and tower argument settle three new second-double examples and six additional irregular strata at all levels. General deeper singular branches remain open.

[The fully checked A202062 recurrence and unrestricted rank-15 graph theorem](https://github.com/blakestone-x/math/blob/5672ac5fc3a4673c7f01ba52246421ad8496821b/notes/Fathom-proof-batch-2026-12-08-12utc.md) are in the preceding review batch.

[Four-run optimizer cutoff](../Golden-permutation-patterns/four-run-effective.md): the published eventual phases provably apply from the explicit conservative bound 400,000,000,000,000. The integer checker verifies the quantitative inequalities; the first onset is not known, and the result does not treat unrestricted permutations.

[Five isolated cubic Erdős–Pach fibers](https://github.com/blakestone-x/math/blob/ffd32e25472c27d8ac309bbd44f130eb46360e3e/Erdos-132-grid/symmetric-five-exceptional-cubic-fibers.md) fail exact modular completion, excluding all positive-dimensional cubic palettes and the four low-color exceptions. The [radius-only reduction](https://github.com/blakestone-x/math/blob/8bf6bb7b46bfa8b3fb1b38fa204fc2cbc8d297d7/Erdos-132-grid/symmetric-radius-only-reduction.md) separately rejected 3,434 generic low-degree fibers. These narrow the remaining cases; they do not classify all cubic, quadratic, or rational ratios.

[Rank-16 bridge and short-chain reduction](../Line-graph-signature/rank-sixteen-short-chains.md): the conjectured upper bound of 8 now holds for all cubic expansions with a non-loop bridge, and for every loop-only expansion except certain short-chain assignments at ordinary orders 14, 16, and 18. The 4,998,143 remaining-to-test short assignments at orders 8, 10, and 12 all passed an independent exact matching replay. This is a narrowed scope, not the unrestricted rank-16 maximum.

[Erdős cubic geometry with two independent sums](https://github.com/blakestone-x/math/blob/6208ef2a7fd9cf1d5839ae352714ef031f47320c/Erdos-132-grid/symmetric-cubic-two-sum-fibers.md) now rejects every originating cubic palette. The [three-sum radius list](https://github.com/blakestone-x/math/blob/6208ef2a7fd9cf1d5839ae352714ef031f47320c/Erdos-132-grid/symmetric-cubic-three-sum-projection.md) is still a necessary candidate list, not a feasibility classification.

[Rank 16 at ordinary order 14](../Line-graph-signature/rank-sixteen-ordinary-fourteen.md) now holds at every chain length in the loop-only case. The independent exact replay checked the three smaller-rank catalogs and all 12,325 reconstructed labeled parents. Only loop-only short-chain assignments at ordinary orders 16 and 18 remain outside these proofs.

[Two analytic order-18 cases](../Line-graph-signature/rank-sixteen-ordinary-eighteen-subclasses.md) also have seven-edge acyclic matchings: a unit graph with a doubled bundle of lengths (0,1) or (0,2), or a Hamiltonian unit graph of girth at least five. Other short-chain cases at orders 16 and 18 remain outside these proofs.

## Symmetric Erdős anchor ratios are rational or quadratic

[The completed degree-two proof](https://github.com/blakestone-x/math/blob/4d6666048ebcee12e82a3526b27161fbe2290f8e/Erdos-132-grid/symmetric-four-degree2.md) excludes every cubic symmetric gap ratio among configurations with at least 17 points and at most eight distances. Independently replayed exact three-sum and four-sum geometry rejected all 7,770 and 2,559 candidate fibers, respectively, completing the cubic exclusions together with the preceding cases. [Explicit coefficients](https://github.com/blakestone-x/math/blob/4d6666048ebcee12e82a3526b27161fbe2290f8e/Erdos-132-grid/symmetric-four-coefficient-height.md) bound rational numerators and denominators by 1,250 and primitive quadratic endpoint coefficients by 1,808, middle coefficient by 3,616. These are necessary bounds, not a classification of the remaining ratios. The unrestricted Erdős–Pach problem remains open.

**Literature update:** [Cora and Jeffrey Shallit's December 7 preprint](../Shallit-Hankel/eight-letter-literature-update.md) answers the finite-integer shifted Hankel existence question with an eight-letter alphabet. This is their result, not a new claim from our batch. Smaller integer alphabets are a separate target.

[Rank 16 with simple 3-edge-connected seeds](../Line-graph-signature/rank-sixteen-simple-three-edge-reduction.md): analytic reductions remove all nonsimple seeds. A fresh seed-catalog replay checked all 53,504 two-port profiles, removing every two-edge cut. Only simple 3-edge-connected cubic seeds of orders 16 and 18 with distinct once-subdivided edges remain in this reduction; the unrestricted rank 16 maximum is not proved.

[Krizek's two-odd-prime finite reduction](../A245212/single-exponent-finiteness.md): for the A245212 equality at \(n=2^a p^b q^c\) with two distinct odd prime bases, \(a+1<2^{36}\) and both odd exponents and bases have effective bounds. The last prime is recovered from a single ceiling test. This removes the need to prescribe an exponent pattern, but the resulting finite domain has not been exhausted and the general conjecture remains open.
