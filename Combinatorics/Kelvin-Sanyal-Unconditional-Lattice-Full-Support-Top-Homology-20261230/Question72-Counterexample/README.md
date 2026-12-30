# Counterexamples to Sanyal's unconditional-lattice Question 7.2

**The all-support assertion is false.** For every d≥4 we construct an unconditional rank-(d+1) lattice, Cohen–Macaulay over every field, with no element of support {1,2,3}. In fact its missing nonempty supports are precisely the proper subsets containing {1,2,3}.

This negatively answers Question 7.2 of Raman Sanyal's [Unconditional Lattices, arXiv:2612.45590v1](https://arxiv.org/abs/2612.45590). The source proves the assertion for d≤3, which is unchanged. The construction starts with a 32-element rank-four unconditional lattice, then uses a rank-truncated product with coordinate actions to make the ambient lattice CM without repairing the missing support in its fixed section. The proof uses classical lexicographic shellability, join homology, and cone attachments.

At d=4 the ambient lattice has 13,822 elements, with rank sizes (1,46,734,4568,8472,1). An exact finite diagnostic recomputes all fixed-section ranks and reduced homology over GF(2). The general proof is valid for all fields.

See manuscript.tex for the full construction and proof, check_d4.py for a standalone exact diagnostic, and VERIFICATION.md for independent checks.

**Scope:** The examples do not refute the cardinality inequality of Question 7.1, and no minimality or external peer-review claim is made.
