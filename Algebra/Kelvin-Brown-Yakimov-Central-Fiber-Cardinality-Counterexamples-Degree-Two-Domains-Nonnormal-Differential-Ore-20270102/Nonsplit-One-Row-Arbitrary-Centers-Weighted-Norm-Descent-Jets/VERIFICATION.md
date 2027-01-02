# Verification and scope

Date: January 2, 2027. Internal mathematical review; no external peer review or priority certificate.

## Frozen proof and independent checks

- Author candidate source: 11,026 UTF-8 bytes, exact weighted nonsplit one-row norm descent proof. The polished manuscript is 32,305 bytes before any layout-only changes.
- Independent Global audit: FULL PASS of the exact 11,026-byte construction, including the universal norm target, arbitrary finite-center norm arithmetic, weighted scalar equalizer, domain, conductor and exact actual residue. Global independently reconstructed the Cayley–Hamilton identity for the minimal norm from the ordinary reduced characteristic polynomial, Frobenius power and product of all separable conjugates.
- Independent Jordan cold final manuscript fidelity: FULL PASS of the semisimple ordinary and trace fibers, prescribed norm law and actual residue field without assuming that the ambient coefficient ring equals the full trace center. The at-least-two-minimal-copies restriction is unchanged. Any terminology correction is recorded separately if applied.
- Final proof strengthens the exact trace support statement: the kernel of the map from the actual trace algebra modulo its unique central point to the semisimple algebra is nilpotent, by the same characteristic-coefficient nil kernel in the universal target and the conductor-square argument. No inference from numerical evidence is used.

## Mathematical checkpoints

1. **Minimal norm arithmetic:** For simple center extension L/E of separable degree ell and inseparability power q, the minimal E-norm is Norm(Nrd^q), degree d ell q. Its characteristic polynomial is the product of the separable conjugates of the q-th power of the reduced characteristic polynomial. It is Cayley–Hamilton. The coefficient of index q can be set to -1 by surjectivity of reduced trace followed by separable field trace. This avoids a vanishing ordinary trace.
2. **Weighted jet injection:** H=E tensor_F E, relation u^alpha v^beta=epsilon, truncations u^(alpha M), v^(beta M). The monomial linear functional proves H embeds, and the grading separates positive and negative terms without asserting that its entire degree-zero part equals H.
3. **Nonsplit target:** product of the prescribed minimal norm copies, one copy with right E embedding, all others left. Norm product has correct degree; arbitrary Brauer classes retained. Scalar test follows by degree-zero comparison between two distinct copies, even with noncommuting auxiliary generators.
4. **Universal domain:** free generic norm trace algebra (Amitsur domain, Donkin coefficient ring) maps onto the finite target by Procesi's universal theorem. Its central coefficient image is finite local with residue E, though not necessarily the whole Artin jet. The kernel modulo the scalar conductor is nilpotent by CH and finite dimension.
5. **Ordinary residue and exact support:** A is the inverse image of the target F-subalgebra. Finite over its center by conductor and Artin–Tate. Scalar equalizer gives F. The conductor-square inclusion and nilpotent target kernel establish the exact ordinary and trace semisimple quotients, not merely proposed representations.
6. **Actual trace residue:** recover each generator of E in T using the coefficient of index beta of a supported auxiliary and the weighted product relation. Integral lying-over from the ambient center and its unique point above the conductor prove uniqueness and exact residue E. The center of T need not equal the entire ambient generic coefficient ring.
7. **Common-center sharpness:** when all L_i=E, coefficient field is exactly F(E^(p^a)), a=min_i v_p(b_i), with no splitting assumptions on the CSA. Reduced trace-one elements detect every required Frobenius coefficient even for nonsplit factors.

## Primary and current-repository gate

- Braun (1985), DOI 10.1016/0021-8693(85)90020-1, original trace closure setting; Brown–Yakimov (2018), DOI 10.1016/j.aim.2018.10.024, definition (2.2) trace ring.
- Chenevier arXiv:0809.0415v2, Lemma 2.17, and Procesi arXiv:2011.04909v1, Thms 3.19/3.23, are direct classical arithmetic norm prior. The latter also records sigma-algebras of summands can differ from the whole (its characteristic-p example F⊕F with norm a^p b, pp40–41), not this domain residue construction.
- Procesi arXiv:2008.02222v2, Thm2.1.7, Def2.1.8, Thm2.1.9: Amitsur generic matrix domain and Donkin invariants. Procesi arXiv:2011.04909v1, Thm2.22/Cor2.24, Prop3.9: free Cayley–Hamilton norm algebra and finite coefficient module.
- Canonical main checked at 1fb13838ee32e218c3dd31ae1ee0e4d5570feeaa. Direct PROGRAM-OVERVIEW section 15 expressly covers reducible diagonal split one-row profiles and leaves nonsplit excess residues open. Direct predecessor coefficient-generated theorem at 195c2203e166f5088c74a5b6efc19cef6e6b7950 explicitly excludes extra inseparable residues. Direct immutable split-excess manuscript blob 832d69734228d19887be934c93480f77a3c751ba confirms split scope.
- Default-branch repository searches “nonsplit residue excess norm descent jet” (2 unrelated), “minimal norm copies trace residue” (25, related earlier profile/radical results only), “arbitrary Brauer classes trace center residue excess” (3, coefficient-generated and overview only), “weighted descent jet norm coefficient” (11 unrelated), no exact nonsplit weighted norm-target construction.
- Fresh scoped 90-day searches (after 2026-10-03) and older targeted searches on PI trace ring residue vs coefficient fields, purely inseparable extensions, Brauer classes and norm-target descent found classical Procesi and generic CSA sources but no exact one-row extra-residue construction. This search is bounded and cannot establish absence from all literature.

No claim of first proof of arithmetic determinant multiplicity divisibility, novelty for generic matrix or norm-algebra tools, or a resolution of Braun's typography-uncertain 1985 page 439 remark. The proposed advance is the realization theorem with arbitrary given Brauer classes and finite centers, in the stated at-least-two-minimal-copies regime, with exact actual residue and exact ordinary and trace semisimple fibers.

## Reproduction status

Analytic proof; no numerical experiment or Lean proof is claimed. Root reviewed the complete proof and final exact TeX, made a terminology-only edit (total norm degree), compiled twice with no unresolved references or overfull boxes, and visually inspected all nine pages. Final source fidelity passed independent review. The latest split multitrace classification e101a85457889839d45ccdb91b1fc30158d849b8 expressly excludes general nonsplit necessity, and is complementary.

