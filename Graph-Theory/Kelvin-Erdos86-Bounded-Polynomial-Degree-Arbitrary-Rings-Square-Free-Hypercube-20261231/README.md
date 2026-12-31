# Erdős #86 for every fixed polynomial degree: a robust density barrier

**Result:** Every square-free subgraph of the binary hypercube whose directional edge rules have bounded algebraic degree has asymptotic edge density at most one half. The degree bound is fixed, but the coefficient rings may be arbitrary and may vary with dimension or direction. More generally, arbitrary Boolean functions of a bounded number of bounded-degree polynomial evaluations over a fixed finite commutative ring obey the same bound.

The proof also gives quantitative supersaturation and stability under a vanishing fraction of edits. If any such polynomial-test class has density at least 1/2 + ε in sufficiently large dimension, it contains a positive constant times the number of coordinate squares of the ambient cube. Thus any hypothetical constant-surplus construction for the unrestricted Erdős problem must have unbounded algebraic description complexity, even under vanishing edit approximations.

## Mechanism
Ramsey-homogenize only the highest residual polynomial degree. Store it in direction-specific periodic tables of ordered prefix and suffix Hamming counts. Those tables remain valid under arbitrary coordinate fixing, unlike the previously homogenized coefficients themselves. Select heavy directions before Ramsey so an outside assignment preserves density up to a controlled loss. Descend to degree zero, where a cyclic-row square exclusion forces every sufficiently repeated table to have uniform mean at most one half. A uniform random-subcube incidence argument gives supersaturation.

* [Paper](paper.pdf) and [TeX](paper.tex)
* [Verification](VERIFICATION.md)
* [Supplementary exact checker](check.py) and [expected output](check.out)

## Scope and prior
This is a structural partial resolution, **not** a solution of unrestricted Erdős #86, and it does not improve the sharp finite-dimensional quadratic rate. The recent quadratic, approximate-quadratic, affine/parity-junta/Fourier/Hamming-block work of [Blair, PR #293](https://github.com/derekblair/math-proofs/pull/293) and the sharp quadratic manuscript of [Peng, December 14, 2026](https://gist.github.com/Magicalliuning/cc02be5724b10086e3223bc87fa4ef23/03a23f55b55dbd1358fc505838175ecc038bc3d1) are direct priors. Peng's cubic counterexample to the pairwise correlation method motivates but does not contradict our general fixed-degree bound. The unrestricted best general bound reported by [Zhou et al., arXiv:2611.27284v3](https://arxiv.org/abs/2611.27284v3) is below 0.59088405; the exact current formal-conjectures problem remains open. No external acceptance or Lean formalization is claimed.

