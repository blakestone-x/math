# Complete finite-group classification for Cohen–Macaulay normalization

**Status:** complete internally independently audited theorem. External review and priority remain provisional.

For every finite group G and every equal characteristic, the integral closure of every regular local ring in every G-Galois extension of its fraction field is Cohen–Macaulay **if and only if** either G is abelian and tame (its order is coprime to positive characteristic, or characteristic zero), or the characteristic is two and G is cyclic of order two.

**Every other group admits every prescribed positive integer Cohen–Macaulay defect**, over every algebraically closed field of the specified characteristic. The counterexamples use excellent regular local bases essentially of finite type over that field. The exact module projective dimension is the prescribed integer r. At least one maximal localization of the normalization has defect r, and none above the base closed point has greater defect.

Three principal mechanisms:
- Exact defect-preserving subgroup-to-supergroup transfer: a rescaled étale chart on a generic finite-group torsor produces a regular local base, with the entire completed normalization the induced product of the old normalization.
- Wild dihedral construction: a one-variable divisorial pencil converts the known nonfree quadratic branch ideal into every nontrivial odd Kummer eigensummand.
- Tame abelian-by-cyclic construction: a multiblock cyclic cover gives exact projective dimension for every nontrivial phase-subset divisor module. An equivariant Kummer permutation construction makes every character coefficient a phase-subset module and at least one nontrivial; cyclic enlargement recovers the nonsplit groups without changing these modules. Minimal nonabelian subgroups and exact transfer then handle every tame nonabelian group.

This completes the natural all-group generalization of [Maithani–Singh–Sridhar's Question 2.5](https://arxiv.org/html/2511.19800v3) ([DOI](https://doi.org/10.1090/proc/17803)) and [Roberts's 1980 theorem](https://doi.org/10.1090/S0002-9939-1980-0553363-8), extending the earlier exact [finite abelian classification](https://github.com/blakestone-x/math/tree/1ad69e86c5ba2cbb5ef02800b1e1fa0eb12b319c/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102/Complete-Finite-Abelian-Galois-Group-CM-Normalization-Classification-Unbounded-Defect). Roberts already exhibited degree-eight counterexamples and unbounded generator counts; those are credited, not claimed here as new. The original MSS paper asked the prime-degree question, not the whole group classification.

Read [paper.pdf](paper.pdf), [paper.tex](paper.tex), and [VERIFICATION.md](VERIFICATION.md). No mixed-characteristic classification or external peer-review claim.
