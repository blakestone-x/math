# Nearly halving the approximation factor for Euclidean exact k-matching

For planar points, variable k dividing n, a deterministic polynomial-time algorithm for every fixed ε>0 obtains **2−2/k+ε** approximation simultaneously for exact k-tree and k-path partitioning. For k=3 this is 4/3+ε, including path cost measured against the smaller optimal tree cost. The method first solves a geometric modular Steiner forest relaxation to factor 1+ε by a boundary-residue DP, then applies classical tour-and-offset rounding.

The modular relaxation PTAS also extends to **any explicitly represented finite commutative monoid** with admissible labels forming a submonoid (in particular finite abelian zero-sum labels). This is not a PTAS for the original exact k-group partition problem, nor a succinct-group complexity claim.

Mandatory prior: [Goemans–Williamson 1995](https://doi.org/10.1137/S0097539793242618) already proves the 4(1−1/k)(1−1/n) general-metric guarantee for the exact same tree/path problems; [Borradaile–Klein–Mathieu 2015](https://doi.org/10.1145/2629654) boundary augmentation and classical rounding are essential inputs. The contribution is the modular geometric PTAS and improved Euclidean ratio, not the first approximation guarantee in [Díaz-Báñez et al. §6](https://arxiv.org/abs/2502.15660).

[Proof](Proof.md) · [Finite monoid generalization](Finite-Monoids.md) · [Geometry audit](Audit-Geometry.md) · [Energy audit](Audit-Energy.md). Both independent internal mathematical/source audits passed; coordinate and boundary-charging clarifications incorporated. Direct WRS/Diderot searches found no exact theorem; historical priority provisional, no external peer review or Lean claim.
