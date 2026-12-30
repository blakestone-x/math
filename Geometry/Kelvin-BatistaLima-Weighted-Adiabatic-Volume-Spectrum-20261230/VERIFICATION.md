# Verification record

Status: two independent internal analytic passes of the connected-fiber theorem and component-cover factorization and strict summed-volume Weyl-ratio obstruction, December 30, 2026. Not formalized in Lean and not externally refereed. No numerical tests are required; the result is symbolic and geometric.

## Independent reviews
1. Second independent mathematical reviewer: reconstructed the divergence identity and fiber Cheeger bound; checked slicing, perimeter and volume conformal factors, interpolation extension to all n≥2, exact lift and sweepout class, fixed parameter dimension, and component-cover corollary. PASS.
2. Independent referee: separately reconstructed the same full scope, checked trace/coarea and non-atomic perimeter details, verified Lemma 3.1 and Proposition 3.2 against the primary HTML, exact cube extension bounds, the localized lift and class preservation, and connectedness of the cover. PASS.

3. Two additional nonauthor reviewers (root and independent referee) separately checked the effective-cover Weyl ratio, strict convexity bounds, continuity/equality condition, constant-volume examples, and the order of limits. Both PASS.

## Dependencies
- Batista–Lima [arXiv:2612.46783v1](https://arxiv.org/html/2612.46783v1), Theorem A, §2, §§3.1–3.3, specifically Lemma 3.1 and Proposition 3.2. Their concentration-removal and uniform path technique is credited.
- Chen–Gaspar [arXiv:2505.09548v2](https://arxiv.org/abs/2505.09548v2), Theorems A and C, prior largest-fiber upper comparison and spherical-fiber isoperimetry.
- Liokumovich–Marques–Neves, [Ann. Math. 187 (2018)](https://doi.org/10.4007/annals.2018.187.3.7), Theorems 1.1 (Weyl law) and 2.11 (arbitrary-dimensional Almgren extension).
- Marques–Neves, Ann. Math. 179 (2014), Appendix C, codimension-independent parameter-space prism construction; Zhou, JDG 105 (2017), Proposition 5.10/Lemma 5.11, concentration removal; Maggi (2012), BV approximation/compactness/coarea.
- Tongrui Wang, [J. Funct. Anal. 289 (2025)](https://doi.org/10.1016/j.jfa.2025.110979), Theorem 1.5 and its proof outline, weighted quotient metrics for equivariant widths; prior, not ordinary adiabatic limit.
- Ehresmann smooth proper submersion theorem; standard BV perimeter measure representation, coarea, mod-two constancy.

Source, rolling-90-day and older equivalent queries conducted, including "Almgren Pitts p width collapse Riemannian submersion fiber bundle higher dimension volume spectrum weighted base adiabatic", "Batista Lima width comparison collapse arbitrary fibers weighted base volume spectrum adiabatic", and "volume spectrum collapsing Riemannian submersion disconnected fibers finite covering adiabatic min max widths". Prior weighted quotient equivariant-width correspondences and source techniques credited; no exact general ordinary collapse was found by this search. This is not proof that no equivalent prior theorem exists. Canonical exact source ID and topic search returned no direct overlap before assembly; later final repository gate is required at integration.

## Falsification checks
- Nonminimal fibers: horizontal divergence defect has mean zero on each fiber and is controlled by minority volume, avoiding a false exact derivative identity for arbitrary fillings.
- Conformal factors: area multiplier v, volume multiplier v^(n/(n−1)), distinguished.
- Dimensions n≥2: coordinate-sphere boundary area tends to zero and pairwise sphere intersection has dimension ≤n−2; no minimal hypersurface regularity dimension restriction is imposed.
- Fibers disconnected: a Cheeger constant on the full disconnected fiber is not used. Factor first through the component cover.
- Summed volume is not the correct metric for multiple fiber components; the strict ratio uses the iterated fixed-index-then-high-index limit only.
- Fixed index: uniform lower bound over all indices impossible by Weyl law.
- Threshold choices need not be continuous; the double-cover interpolation preserves the sweepout topology instead.
