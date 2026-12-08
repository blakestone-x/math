# Math proof batch for review · 2026-12-08, 16 UTC

## Erdős–Pach with rational squared-distance ratios

[The ramified-prime theorem](../Erdos-132-grid/rare-distance-rational-unbounded.md) proves that at every size, a planar set with rational squared-distance ratios has two rare distances unless its Gram square class is 3. [The exact 17-point argument](../Erdos-132-grid/rare-distance-inert-17.md) excludes that remaining class at size 17, using a small hierarchy certificate and the Erdős–Fishburn three-distance classification. Thus any 17-point counterexample must have an irrational ratio of squared distances. This still permits general real configurations.

[Previous batch](https://github.com/blakestone-x/math/blob/f8c589af8662d9ba89c93996252c8b92b839ca90/notes/Fathom-proof-batch-2026-12-08-15utc.md): rare distances for every rational-coordinate planar set, 17-point core exclusions, and the complete Krizek search through 1,024 odd divisors.

## Krizek: exactly two distinct odd prime divisors are completely excluded

[The complete proof and replay](../A245212/all-two-primes.md) exclude every \(2^a p^b q^c\) with distinct odd primes \(p<q\) and \(b,c\ge1\), across all exponents and prime bases. The complementary proved cases and a new per-exponent finite reduction cover the whole domain. The independently replayed remainder tested 1,352 exact candidate identities after necessary arithmetic filters; none held. This is a complete answer for exactly two odd prime bases, not for arbitrary odd support.

## Weighted averaging in Lean

[The weighted odd-polynomial averaging theorem](../Franel-dyadic-transfer/weighted-averaging.md) proves the precise filtration gain, derivative formula, fixed linear section and finite-prefix precision estimate in stock Lean. It does not assume truncations converge in the weighted supremum norm. The complete 2-adic module, kernel estimates and end-to-end all-row valuation are not yet Lean theorems.
