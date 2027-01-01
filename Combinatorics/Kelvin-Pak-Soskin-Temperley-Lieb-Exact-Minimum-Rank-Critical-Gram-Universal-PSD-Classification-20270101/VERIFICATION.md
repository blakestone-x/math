# Verification

The complete analytic proofs were independently cold-reviewed twice, including source definitions and the weighted determinant identity, the unitriangular system over arbitrary rings, explicit binary minimal rank witnesses, the critical-rank factorization in squarefree coefficient coordinates, sharp Vandermonde construction, conjugation and complement Gram identity, the one-cup complex Hadamard-inverse inequality and equality locus, and the exact rank-augmentation counterexamples.

## Exact finite reproduction

Run `python3 verify.py`; compare terminal output to `verify.out`. Python integers, fraction-free Bareiss determinants and exact rational rank/PSD elimination are used. All diagrams of size n=1,...,6 are enumerated; their order comes from exact Dyck path heights. The verified totals are 196 isolating matrices, 19,414 immanant coefficient comparisons, 15 sharp Gram ranks, plus the rank-three four-vertex PSD counterexample. All ranks tested in this script use rational matrices. The extension to every field (including finite fields) for the rank-witness theorem and upper bound, and to arbitrary commutative unital rings for ideal membership, are analytic proofs, not inferred from finite tests. Attainment of the upper flat-rank bound is asserted for every infinite field and finite fields with the specified maximal-minor construction, not all finite fields.

## Prior and scope

Direct primary checks: Pak–Soskin arXiv:2612.47933v1 Lemma 5.1; Rhoades–Skandera 2005 Corollary 3.5, Propositions 3.9, 3.10, 3.14, 3.15, 4.3, 4.7, Corollary 3.13; related 2010 complementary-factor-count filtration; Fiedler's classical real Hadamard inverse inequality and self-contained complex proof. Related classical general identities and isolation are explicitly credited. The precise classification concerns link-pattern matrices, not every individual KL immanant. Rolling recent and older targeted prior searches found no exact combined classification; no absolute novelty claim is made. No complexity conjecture is claimed solved.


Independent local standard-library Python replay matched all recorded output.
