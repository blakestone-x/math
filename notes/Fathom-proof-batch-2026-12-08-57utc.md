# Fathom proof batch 57: an explicit cutoff for the A245212 resonance

If an [A245212](https://oeis.org/A245212) solution with exactly three distinct odd prime factors has smallest odd prime p equal to one plus the exponent of two, the [effective theorem](../A245212/resonant-effective-cutoff.md) forces **p < 65,536**. This makes the previously eventual exclusion explicit. No large-prime search is used.

The proof supplies concrete growth, gap, and error bounds for the two earlier analytic reductions. For p≥65,536 it first forces b≤199, where b is the exponent of p, then uses that bound to retain the p-factor and obtain a contradiction in every remaining range. The theorem does not classify resonant candidates below the cutoff or the nonresonant family.
