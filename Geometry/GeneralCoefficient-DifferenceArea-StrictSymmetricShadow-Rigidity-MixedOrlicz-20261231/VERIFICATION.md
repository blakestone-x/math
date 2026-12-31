# Scope and proof checks

The mathematical freezes checked by root and independent combinatorics, geometry and prior-art workers were:

- freeze.md, 13,887 bytes, SHA-256 89f0a5c634757f13cc62916235bd92183ffe0a8aaab34356c5cc2a7bb571a299: independent finite-p shadow rigidity proof, exact prior discovered before publication.
- general.md, 9,622 bytes, SHA-256 7e2fbae20845b68c0d68d0068ffc1b26b43bba4fad8adb2e249b13f8ebd3cd7b: general coefficient theorem and mixed strictly convex Orlicz inclusion.

The full mathematical audits independently reconstructed the common optimizer lemma, existence in a John-normalized compact family, extreme-origin translation, exposed/nonexposed coordinate choices, positive curvature tents and preservation of convexity, support-ratio rigidity and its propagation across affine exterior pieces, exact quadrant area, and mixed Orlicz positive subgradients/normal uniqueness. No gaps identified. The integrated manuscript is human-readable convex analysis, not a Lean formalization.

Literature gate (December 31, 2026):
- Actual arXiv:2607.03582v1 Corollary 29 and Conjecture 5 define the finite-p question. Remark 5 credits Orlicz bound by shadow systems.
- Exact prior theorem, immutable https://github.com/KitaKen1/lp-rogers-shephard-conjectures-lean/blob/c646c668c0568b8533bf5534abcf02aab4d2df72/lean/LpRogersShephardFC.lean#L108-L128, transported from its Mathlib development in lean4web/LpRogersShephardEquality.lean. The prior proof uses equality in parameter-fiber volumes, not the strict shadow deformation here. No first-solution claim for finite-p Conjecture 5.
- Gardner arXiv:2612.18950v1 (December 2026), actual Lemma 4.1 equation (36), gives the normalized exchange-symmetric unconditional coefficient mixed-volume bound (and strictness if K intersects −K outside 0). The rectangle/Riemann-sum proof extends directly to general downward-closed coefficient domains, including separate scale factors. The numerical bound is therefore not claimed novel. Gardner's Theorem 4.2 classifies unrestricted convex-body maximizers (simplices), not the centered-symmetric class; our shape-rigidity mechanism supplies full equality in the latter.
- Jin–Yuan (2014), DOI 10.1007/s12044-014-0204-5, publisher abstract confirms unrestricted planar Orlicz difference-body inequality; full text inaccessible in this screening. Chen–Xu–Yang (2015), DOI 10.1090/proc12720, likewise prior planar Orlicz difference-body bounds. Neither is claimed superseded.
- Targeted historical and last 90-day searches for equality in centrally symmetric M-difference/Orlicz inequalities, asymmetric coefficient domains, mixed generators, own/Kelvin repo and WRS/AIRR raw indexes found no exact general equality classification. The novelty assessment concerns strict equality across the specified coefficient class, not absolute priority and not the numerical bound. Full prior text does not permit a categorical universal priority claim.

Scope: compact planar centrally symmetric convex bodies containing 0; coefficient conditions explicitly stated. No general uniqueness for p=1, p=∞, nonstrict Orlicz generators, arbitrary coefficient domains failing the hypotheses, noncentrally symmetric bodies, or higher dimensions.
