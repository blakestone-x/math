# Verification

## Independent mathematical reviews

The universal effective-action product bounds and nonassociative cube construction were independently reconstructed and passed by three nonauthor reviewers (root-level, cold, and a second independent referee). The associative triangular optimal-exponent construction passed root-level and second independent analytical review. The Lie triangular exact-square construction passed root-level and cold independent analytical review. All reviews completed December 30, 2026.

Checks covered the exact square-zero ideal convention, fiber-product split construction, largest ideal in the common annihilator without assuming associativity, effective quotient embedding, named-generator presentations (including the shorter associative/Lie table), cyclic ideal operation-image bound, shifted free-spectrum root limits, and zero quotient/ideal cases. The sharpness reviews checked actual products and associator tensor independence, full/quotient/split matrix-path counts, scalar-shift invariance of nonlinear Lie words coefficient-by-coefficient, and lower tensor independence after projection to the effective quotient. No external peer review or formal proof-assistant certificate is asserted.

## Exact supplementary diagnostics

The cold referee independently implemented and executed two exact Python 3 standard-library checkers.

**Nonassociative cube**: fixtures (p,n)=(2,1),(2,2),(2,3),(3,1),(3,2),(5,1). Actual ring multiplication and associator evaluated at every indicator triple and nonzero input triple, with subtraction at c=0 and varied lift fourth coordinates. PASS 384,683 coefficient-evaluation pairs and 955 tensor basis labels.

- Raw checker SHA-256: `05613ff39e26871db583d5acfe327a2e4480651847efd7e12532406c8ca35bf8`.
- Reproduce: `python3 nonassociative-cube-checker.py`.

**Lie triangular**: fixtures (p,r)=(2,2),(2,3),(2,4),(3,2),(3,3). Independently implemented sparse associative products, truncation and splitting, then complete indicator tensors for one diagonal input variable; every output was repeated with scalar identity shifts. PASS 11,358 exact tensor output evaluations and 11,358 shifted repeats.

- Raw checker SHA-256: `54bf97efaca1b153314aee178346e244f058683cf00e392981f5961c76827a5e`.
- Reproduce: `python3 lie-triangular-checker.py`.

The analytic proofs apply to all stated parameters and do not use these finite diagnostics.

## Source and priority

Olshanskii arXiv:2606.04577v3 §5 Question 5 and the source's split construction were directly checked. The parent manuscript already treats the annihilator-only situation; the present theorems allow nonzero actions. Bahturin–Olshanskii arXiv:2603.09655, Proposition 18, Theorem 20 and Remark 13(i), gives the earlier exact generic product-variety dimension formula and exponent multiplication, explicitly distinguished from splitting. Earlier upper triangular and scalar Lie examples and classical path methods are acknowledged. The Lie reviewer also identified relevant but distinct graded PI literature, including Morais–Salomão–Souza, J. Algebra (2024), DOI 10.1016/j.jalgebra.2023.10.010. Targeted current and older searches did not locate the same effective-action bounds and split sharpness results; absolute priority is not asserted.
