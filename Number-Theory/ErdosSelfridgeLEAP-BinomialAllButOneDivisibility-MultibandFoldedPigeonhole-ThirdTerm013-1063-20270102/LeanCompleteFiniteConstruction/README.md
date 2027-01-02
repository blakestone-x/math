# Complete finite construction for Erdős–Selfridge #1063

Source: [manuscript](https://github.com/blakestone-x/math/blob/fb13df05fef8f48f79c2be5d0bc9270ed4f34416/Number-Theory/ErdosSelfridgeLEAP-BinomialAllButOneDivisibility-MultibandFoldedPigeonhole-ThirdTerm013-1063-20270102/proof.md).

This extension uses the neighboring `LeanExactMultifoldAndCertificate` package, exact source-manifest SHA256 b9eb6377b4d472295cd94aa07782fbf411f1c6aebcede7d2377d4a0398652bf4. Set BASE_DIR if stored elsewhere. Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with pinned Mathlib cache and dependencies. The build checks all 47 source reports (23 dependency, 24 new) and independently imports every module, comparing all reports.

The literal theorem `Anchor.finite_minimum_bound` gives, for all natural k,r,M with k≥2, r<k, k<r², M≥1, an actual least n≥2k with exactly one offset i<k for which n−i does not divide choose(n,k). The minimum obeys the exact explicit product bound (15) of the manuscript: n≤G*boxProd+r, where G is D² times the product of all prime powers p^floor(log_p k) for p≤r; boxProd is the maximal-fold heterogeneous box product over the actual active primes. No anchor/divisibility premise is assumed.

The new proof checks all prime cases, proves exceptional failure at an actual prime divisor of D, and combines the exact finite residue construction with this valuation proof. The strengthened finite hypotheses are sufficient, in particular for the manuscript's range and eventual scale. The asymptotic PNT/Brun–Titchmarsh estimates and the final exponential upper limit are not formalized here.
