# Fathom proof batch 883: the ordinary A376466 supercongruence

[Full proof and independent exact replays](../OEIS/A376466-ordinary-cubic-tower/README.md). For every prime p ≥ 5 and every positive multiple N of p, the OEIS A376466 value at N agrees with the value at N/p modulo p^(3 v_p(N)). In particular this proves Peter Bala's ordinary conjecture for every prime, multiplier, and depth in its stated range. It does not assert the shifted conjecture, which R. Bajaj previously refuted.

We use Bajaj's negative-coordinate row and two-moment framework. A uniform all-digit quadratic congruence supplies the missing Cartier step. A stronger scaled-row argument gives both the additional p-adic precision needed at low-valuation indices and all the endpoint cases. The ordinary unit shell vanishes at cubic precision and each scaled term agrees at that precision. No assumption of a second factor of N/k in an individual lower ordinary summand is used.

The Python replay evaluates the signed and positive rows, with 24 full towers, 412 termwise scaled comparisons and 3,172 quadratic row checks. An independent Node replay evaluates the Newton-basis row, with 2,117 quadratic rows, 351 strengthened rows, 335 scaled terms and 16 additional complete checks (with a different test box). These finite checks corroborate the all-index proof. Posted for GitHub review only.
