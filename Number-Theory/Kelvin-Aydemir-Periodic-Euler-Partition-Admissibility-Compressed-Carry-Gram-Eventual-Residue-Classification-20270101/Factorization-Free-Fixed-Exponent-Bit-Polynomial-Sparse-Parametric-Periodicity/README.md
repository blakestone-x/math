# Sparse periodic Euler identities: exact factorization-free bit-polynomial and eventual residue classification

Source: Metin Can Aydemir, arXiv:2612.49489v1, December 30, 2026. This is a distinct companion to the earlier compressed carry/Gram algorithm (immutable parent cited in the paper). At fixed total signed exponent mass, the input weights can all be independently large; no factorization or enumeration of the numerical period is needed. The new finite polynomial-tail cutoff and fixed-dimensional lattice-count moment reduction yield exact decision, least offending indices, and coefficient access. For weights varying as integer polynomials of one shared parameter, validity is eventually periodic. Classical Barvinok and Bogart–Goodrick–Woods results are used, not reproduced as novelty.

The result is restricted to fixed exponent mass and sparse signed divisibility inputs. It makes no variable-height bit-polynomial, FPT, arbitrary independent multiparameter, or explicit minimal-period claim. For composite bases only the specified grouped tables are included.

Run the small exact diagnostic:

    python3 checker.py

The tests use direct integer coefficient expansions and explicit tuple enumeration rather than a Barvinok implementation. The mathematical proof is in paper.tex.
