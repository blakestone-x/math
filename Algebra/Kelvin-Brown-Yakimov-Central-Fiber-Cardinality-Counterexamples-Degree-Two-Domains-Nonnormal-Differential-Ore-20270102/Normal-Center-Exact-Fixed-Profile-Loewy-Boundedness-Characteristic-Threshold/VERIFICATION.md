# Verification record

## Claim scope

Exact threshold for uniform boundedness of central-fiber Loewy lengths at a fixed one-row Braun profile over a normal affine center, with prime algebras and affine domains both covered. Upper bound uses classical Nagata–Higman; not an exact best finite constant. Unbounded domain realizations in characteristic p≤max a_i, including n prime to p. Normality required; smoothness not asserted. No claim of first degree-p example.

## Proof audit

- Author's first exact proof: 11,998-byte frozen mathematical note. Sections 1–4 give primitive-corner Cayley–Hamilton and the Peirce path bound, singular degree-p commutative quotient, explicit differential Ore domain, and arbitrary-profile prime realization.
- Root independently reconstructed the normal-corner characteristic law, conormal ideal, purely inseparable degree, Ore center, endomorphism insertion and radical-power argument: full PASS.
- Domain upgrade exact frozen mathematical note: 5,961 bytes. Independently audited by root, Matroid and Jordan: full PASS. They checked w³t deformation error after two denominators, identity-sending basis lift, nonreduced split quotient, domain after inverting wt, flat reduction of the order, square-zero kernel, and descent of the characteristic polynomial identity mod t even at marked points with w=0.
- Jordan independently found the exact internal degree-p star-family prior; manuscript explicitly credits it. The contribution is the general fixed-profile threshold and all-domain realization, not degree-p unboundedness alone.
- No numerical method is needed for the theorem. Full proof uses algebraic identities; no Lean claim.

## Primary and adjacent prior

Braun 1985, Proposition 4 Eq. (9) and Prop. 5; Brown–Yakimov Prop. 3.5 Eq. (3.13) and their normal trace-ring setting. Higman 1956 direct primary extract confirms p>n and 2^n−1 bound. Classical height-one foliation correspondence and truncated-polynomial nil examples are prior. Older and rolling recent searches (after Oct 3, 2026) in PI/order radical lengths, fixed multiplicities, singular inseparable fibers, and Nagata–Higman constructions did not identify the exact threshold. Prior internal pins: profile 08674333abe251d44ce4bc552b3de0641374766e; nonnormal Loewy 90a6f4b0c2233e820fd0b70f6db7b364b0a8640c; earlier star family 77b28d4aaee37adc79f6a52bfef42e1105919141. The star-family source is Algebra/Kelvin-Ait-Mohamed-Arbitrary-Differential-Ore-Extensions-Azumaya-Rank-Nonnormal-Semisimple-Central-Fibers-20270102/Two-Step-Lie-Derived-Locus-Exact-Arithmetic-And-Geometric-Fibers/paper.tex.

Final mathematical source fidelity passed integrating root: original source 26,551 B, SHA-256 c9652190b3604aa5321c8afbbb6d6ec68ed2321f28cc4757052d14e37c2277e9; final changes are citation and notation/scope edits only. Final TeX SHA-256 1c3f4d75c9f06df3818fb2d517f6e15b51df4fd6b894c7dd711b872eca2229ac and PDF SHA-256 63ab730f5b9ed203392aabfbd7095149480f871bf4c6e6656560b4d66d0794db. Eight-page PDF compiled twice with no warnings or overfull boxes; all pages visually inspected. Posva's primary Theorem 2.39 and Higman's original theorem rechecked. The exact normal-center square-zero companion now has immutable pin 35334e3910e647bfd305ba0cd90996fa2cff3f45; the multiplicity-free exact spectrum at 0dd56c3d3e5b34cdf6c2249c23901bcf7795fd34 is consistent and distinct, giving the sharp finite values only when every a_i=1. Internal audit is not external acceptance; priority remains provisional.
