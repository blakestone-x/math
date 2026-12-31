# Romanoff density for all integral linear recurrences

**Main theorem.** The sumset of the positive primes and the values of any integer-valued finite-order linear recurrence has positive lower density in the positive integers if and only if the recurrence takes infinitely many distinct values.

This extends the 2013 Ballot–Luca theorem beyond its simple characteristic-root assumption. Repeated roots, root-of-unity ratios, polynomial-only branches, and arbitrary finite prefixes are covered. No natural-density limit or unique-representation theorem is claimed.

## Further consequences
- **Uniform local density:** in any fixed arithmetic progression, a valid exponent subset of lower density `ρ` on a nonconstant branch yields represented integers of relative lower density at least `cρ`, where the constant depends only on the fixed recurrence and coefficient, not on the progression.
- **Weighted frequency convergence:** the Luca–Stănică 2014 series condition extends to nonconstant nondegenerate recurrences with arbitrary root multiplicities. Their individual sequence `2^n−n` is prior.
- **Finite arithmetic-progression classification:** for arbitrary fixed mixed signed sequences, representations using primes coprime to the progression modulus are either absent, of order `X/log X` from fixed shifts, or of positive relative lower density. A residue-state test distinguishes the cases.
- **Simple-root unrestricted classification:** permitting exceptional primes dividing the modulus changes only the empty case to at most `O(log^h X)` when every recurrence has simple nonzero roots. Repeated-root exceptions cannot generally be controlled this way; the manuscript provides dense counterexamples even for signed mixtures of exponentially growing branches with distinct indices.

The proof combines Schlickewei–Schmidt's uniform zero-multiplicity theorem with a confluent determinant estimate valid in every short index window, plus a full-row integer product that controls the large-prime contribution without discarding the additive term in a residue count. The local density argument retains the linear survival factor by estimating each row separately.

- [Manuscript](paper.pdf), [LaTeX](paper.tex)
- [Verification record](VERIFICATION.md)
- `node verify-simple.js` and `node verify-repeated.js` reproduce the accompanying exact diagnostics.

## Credit and limitations
Ballot–Luca (Acta Arith. 161 (2013), 33–46) prove the global theorem for nondegenerate simple recurrences and develop the determinant/irregular-prime method. Luca–Stănică (JCNT 6(2) (2014), 39–44) study the repeated-root extension through weighted period-frequency summability and establish the special case `2^n−n`. Schlickewei–Schmidt's Compositio Math. 120 (2000) Theorem 2.1 supplies the uniform zero bound for repeated roots. Evertse's S-unit estimate and Chen et al. (arXiv:2612.48630v1) sieve lemma are credited. The complete repeated-root generalization, local trichotomy and row-product treatment are the distinct scope here. Internally independently verified, not externally peer reviewed; originality remains provisional. The exceptional-prime counterexamples explain the restriction in the unrestricted local result. 

[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

