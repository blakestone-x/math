# Fathom proof batch · 2026-12-08 · 25 UTC label

These scoped results continue [batch 24](Fathom-proof-batch-2026-12-08-24utc.md).

| Result | Proof and verification |
| --- | --- |
| No A245212 solution with exactly three distinct odd primes and dyadic exponent four or five | [Exponent four, p=5](../A245212/v2-four-p5.md), [remaining exponent-four cases](../A245212/v2-four-other.md), [exponent five](../A245212/v2-five-three-odd-prime.md). Four independently replayed exact Node certificates, covering all odd primes and exponents. |
| Uniform logarithmic bound at a fixed cofactor for two free odd-prime exponents | [Analytic proof](../A245212/uniform-last-two.md). Its assumption is that the largest remaining prime does not divide twice the cofactor's divisor-weighted term U. The finite exceptional prime choices can be handled separately. |
| Exact Lean identification of the completed weighted odd-block correction with its finite product | [Proof map and replay](../Franel-dyadic-transfer/weighted-odd-block-product.md), [power/log approximation](../Franel-dyadic-transfer/ScalarBlockPower.lean), [scalar inverse and weighted product](../Franel-dyadic-transfer/ScalarBlockIdentity.lean). Includes q=2; 330 independent precision diagnostics. The mixed-kernel comparison and full all-row arithmetic theorem still need formal proof. |

For A245212 exactly-three-odd-prime support, the dyadic exponent must now be at least six. No restriction on larger dyadic exponents is implied by these finite-exponent exclusions.
