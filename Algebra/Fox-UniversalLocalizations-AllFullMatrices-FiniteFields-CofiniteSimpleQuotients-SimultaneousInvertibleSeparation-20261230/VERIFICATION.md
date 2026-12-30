# Verification record

## Exact mathematical scope

The core theorem is over every finite field, at least two free generators, finitely many full square polynomial matrices. It gives every sufficiently large dimension, not every small dimension. The affine-size threshold is a sufficient order bound, not a claim of optimality. Simultaneous invertible separation is for elements with nonzero image in the free skew field; stable finiteness makes that condition equivalent to nonzero in the localization by Fox Theorem 2.8. The result does not settle general module approximation.

## Independent mathematical checks

- Core frozen proof: 13,398-byte note. Root and independent prior worker both reconstructed and HARD-passed the proof, including unconditional initial full evaluation; all-large blow-ups over an infinite extension; irreducible-matrix conjugacy-class counting; two distinct block dimensions; CRT block fields; rank-one perturbation and off-diagonal composition; Schur-complement separation and exact common kernel.
- Quantitative refinement: 6,525-byte note. Root and independent prior worker both HARD-passed the variable block sizes with consecutive extension degrees, uniform probability bounds, determinant lemma, sequential Chevalley–Warning selection with nonzero functionals on both blocks, and near-linear dimension threshold.
- The earlier scalar-specializable construction was independently cold-audited before this extension.

## Primary sources and priority

- [Daniel J. F. Fox, arXiv:2612.46277v1](https://arxiv.org/html/2612.46277v1), submitted 29 December 2026. Theorem 2.8 lines 166–202, especially lines 185–199: unconditional full-matrix evaluation and rational realizations; Theorem 6.1 lines 463–474: infinite-field surjective conclusions. Theorems 5.6, 6.2 and 6.3 give the configuration consequence.
- [H. Derksen and V. Makam, arXiv:1512.03393](https://arxiv.org/pdf/1512.03393), Theorem 1.8 and Proposition 2.10, PDF pp. 3, 6–7: all sufficiently large blow-up dimensions over an infinite field, arbitrary characteristic. Applied only over the algebraic closure, not over a small finite ground field.
- Classical finite-field conjugacy counts, Schwartz–Zippel, Higman linearization, Sylvester identity, and Chevalley–Warning are credited.
- Direct current/historical focused searches and the live WRS 14,045-record registry did not yield a matching cofinite surjective finite-field theorem or dimension bound. The earlier own scalar-qualified result is explicitly linked; Kelvin's own module approximation theorem does not assert cofinite simple quotients. Priority screen is provisional, not a proof of universal literature absence.

## Reproducibility

Run `python verify.py` with ordinary Python 3. The script works entirely over F2 and uses the full non-scalar-admissible family x1, x2, and the commutator [x1,x2]. It deterministically finds irreducible polynomials, checks the unperturbed and perturbed matrices by exact bit-vector rank, selects the two nonzero functional coordinates sequentially, and independently computes the dimension of the generated matrix algebra by linear closure. Six pairs of field degrees 6–9 (total dimensions 13–17) pass; all three inverted elements have full rank and every generated algebra has dimension N². This is an illustrative exact diagnostic, not the proof for arbitrary matrices or dimensions.

The manuscript was compiled twice by pdfLaTeX with no final warnings and all five pages visually inspected.
