# Exact multiband folding, prime-valuation identities and the 0.13 certificate

Source: [Erdős–Selfridge #1063 manuscript](https://github.com/blakestone-x/math/blob/fb13df05fef8f48f79c2be5d0bc9270ed4f34416/Number-Theory/ErdosSelfridgeLEAP-BinomialAllButOneDivisibility-MultibandFoldedPigeonhole-ThirdTerm013-1063-20270102/proof.md).
Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with the pinned Mathlib cache and dependencies available.

- `Multifold.lean`: Lemma 2 for arbitrary positive modulus, all admissible fold multiplicities and exact boundary residues; finite heterogeneous tuple pigeonhole with a strictly positive common difference bounded by the product of box numbers; actual maximal admissible fold selection and narrow-band widths; exact minimal ceiling count; threshold equivalence (23).
- `FoldCert.lean`: exact rational comparison (27) using all 99 fold values, all 1000 inner terms and all eight log terms. The kernel computes the integer scaled sum 565862609313227949940757 with denominator 10^24 using `decide` (not native evaluation). Additional integer downward rounding of the log terms is proved conservative; the final inequality uses the manuscript's actual rational weights and upper log correction.
- `Anchor.lean`: literal natural-number binomial factorization carry identity (3) via Mathlib, high-level carry inequality (4), truncated valuation covering criterion, and exact anchor prime factorization identity (6) in complementary-count form. The latter uses the elementary identity k*choose(k-1,r)=(r+1)*choose(k,r+1).

The main finite theorems are `Multifold.simultaneous_exact_boxes`, `FoldCert.explicit_rational_certificate`, `Anchor.valuation_cover`, and `Anchor.anchor_factor`.

Scope: these are the exact new finite folded-pigeonhole mechanism, rational certificate, and supporting valuation identities, not a formalization of the entire prime anchor-to-divisibility argument or the analytic asymptotic PNT/Brun–Titchmarsh bounds. The earlier LEAP anchor/folded-pigeonhole insight and actual subexponential bound are credited in the source.
