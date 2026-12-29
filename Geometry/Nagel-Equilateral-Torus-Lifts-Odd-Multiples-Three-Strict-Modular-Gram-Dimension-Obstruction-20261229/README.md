# Strict modular Gram dimension obstruction for equilateral torus lifts

For Nagel’s permutation-coordinate equilateral geodesic multiset model, every odd composite N divisible by 3 (N>3) fails to attain dimension (N−1)/2. The elementary distance count forces dimension a multiple of (N−1)/2, hence d≥N−1 in this class. This does not determine the exact minimum dimension for composite N or exclude all composite minima.

The proof works over Z/3^v, where v=v3(N), and derives a Gram matrix c(I+J) with image requiring N−2 generators. Factoring through the d coordinates would force at most d generators, a contradiction. At the counting lower bound the model is also equivalent to a sign-paired square cyclic index-one difference matrix. This is not a general obstruction to cyclic difference matrices without the sign-pairing condition.

[Nagel arXiv:2612.43624v1](https://arxiv.org/abs/2612.43624v1), §§I/III. Classical difference matrices and source upper constructions, ordinary metric vs stronger geodesic multi-set model, and the related lattice literature are credited in the paper. Two independent cold mathematical audits passed, and targeted recent/historical prior checks found no matching sign-paired obstruction; priority provisional. The exact arithmetic checker is corroborative only. [Actual Lean kernel proof of modular Gram rank, principal-ideal-ring generator bound and semilinear rank transfer](lean/README.md): eight declarations, 16 standard-or-fewer reports. The full modular algebra bridge is now also kernel-checked by 16 further declarations; the signed geodesic-distance counting and dimension divisibility step remain prose.

[Manuscript](manuscript.pdf) · [TeX](manuscript.tex) · [Optional checker](verify.py) · [Receipt](verification.txt). AI-assisted; no external peer-review claim.

