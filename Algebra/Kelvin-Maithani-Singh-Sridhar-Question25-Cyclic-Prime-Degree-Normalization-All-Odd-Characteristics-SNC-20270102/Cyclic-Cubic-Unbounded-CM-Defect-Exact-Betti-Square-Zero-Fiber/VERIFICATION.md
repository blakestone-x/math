# Verification

## Primary and canonical gate
- [Maithani–Singh–Sridhar, arXiv:2511.19800v3](https://arxiv.org/html/2511.19800v3), July 9, 2026, Introduction lines 33–36 and Question 2.5 lines119–127. The degree-(p^2) elementary abelian unbounded CM defect is source prior, as is the mixed-characteristic cubic example cited by the paper. This work is equal characteristic three and fixed cyclic degree three, not an invariant-ring example without a regular base.
- Parent theorem #1389 immutable commit 80cb198821644e996c2cd2f147e0f202b26404fb. That result settles the universal claim negatively for every odd prime and proves the characteristic-three one-block presentation. Here the multiblock unbounded-defect mechanism, exact Betti sequence and square-zero special fiber are new.
- Underlying local reduced-pole basis valuation arguments and tensor-resolution methods are classical, not novelty claims. Zhukov arXiv:math/0209183 Lemma 3.2 credited; the source's citations to Ellingsrud–Skjelbred on cyclic modular invariant-ring defects are distinguished from our regular-base normalization construction.
- Targeted rolling 90-day searches Oct 3, 2026–Jan 2, 2027 for MSS Q2.5, cyclic cubic equal-characteristic normalization, unbounded Cohen–Macaulay defect and Artin–Schreier normalizations, plus older exact terms, returned adjacent invariant-ring results and the original MSS paper but no exact cyclic cubic multiblock construction. Search cannot establish absolute priority. Main parent canonical gate checked full relevant Algebra and Algebraic-Geometry trees and all archived index gates; this nested companion extends #1389, not a duplicate publication.

## Independent audits
- Root: PASS multiblock local exact bases, every gluing congruence, surjection to product ideal, free kernel, tensor resolution, Tor and depth, and strengthened locality by completion. Root also independently confirmed lifted relations, exact full Betti sequence, and degree-filtration proof of square-zero fiber.
- Binary reviewer: FULL PASS 5,874-byte original multiblock proof and independently reconstructed completion locality. Binary developed the further 5,227-byte exact Betti/fiber proof; this was checked by root, Entropic and Matroid.
- Jordan reviewer: FULL PASS original 5,874-byte multiblock proof and independent completion locality.
- Matroid reviewer: FULL PASS strengthened 7,110-byte arbitrary-defect proof, and FULL PASS 5,227-byte additional Betti/fiber proof.
- Matroid final exact 18,015-byte combined TeX: FULL mathematical fidelity PASS. Final combined manuscript contains the complete proofs of all portions, strictly cyclic cubic, not general odd-prime unbounded defect. No external referee or Lean certification.

## Reproduction
check.py used Python/SymPy with exact polynomials modulo 3. Observed PASS 583 checks, symbolic congruences and lifted first relations for (r=1..4), plus integer Betti and formal-degree checks for (r=1..40). See check.log. The computation checks identities rather than proving the uniform general theorem, which is analytic/algebraic.
LaTeX compiled twice with halt-on-error in a local pdfTeX format. The second pass emitted no warning or overfull/underfull lines; all six pages rendered and visually inspected. SHA256SUMS binds the exact source, PDF and recorded checks.

