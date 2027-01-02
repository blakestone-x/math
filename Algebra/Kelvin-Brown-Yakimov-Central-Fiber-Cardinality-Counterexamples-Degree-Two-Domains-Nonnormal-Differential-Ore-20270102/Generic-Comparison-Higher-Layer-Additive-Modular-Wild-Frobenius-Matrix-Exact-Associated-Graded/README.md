# Higher wild layers in modular binomial schemes

This companion computes the complete graded algebra of pure binomial local schemes with independent modular residue coordinates, arbitrary unequal extra thicknesses, and additive-polynomial coefficient functions over a perfect subfield.

- The original binomial scheme is free over an explicitly extracted finite nil algebra, and its entire maximal-ideal graded ring is the scalar extension of that nil algebra's graded ring to the modular residue field.
- Ordinary Smith form of the full Frobenius matrix (prime-field coefficients), or two-sided diagonalization over a truncated skew polynomial ring (perfect coefficient subfield), gives exact split truncated exponents, the Hilbert series and the nilpotence index.
- A family with identical first differential vectors, original binomial exponents, individual heights and residue degree has different graded algebras and nilpotence indices at higher layers.

The prior one-layer weighted differential criterion remains exact for its regime, with arbitrary coefficient functions. Here more layers are allowed but coefficients have an explicit additive-polynomial restriction. Ordinary Smith reduction, additive subgroup scheme kernels and semilinear Frobenius are classical; novelty is scoped to the extraction of the original binomial scheme's graded ring and the differential obstruction. No claim concerning arbitrary higher-layer nonlinear functions, imperfect additive coefficient subfields, nonmodular residue extensions or actual PI-order fibers.

Run `python check.py` (SymPy required) for the seven exact direct nil-algebra filtration comparisons. The successful output is recorded in `check.json`; the complete proof handles the skew and residual extension beyond these diagnostics.
