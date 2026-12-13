# Prior art, normalization and reproduction

Source checks and targeted searches: 2026-12-13 UTC. No claim of priority.

* M. Fátima Vaz, P. I. C. Teixeira, F. Graner and S. J. Cox, [*Effect of the number of shells on the pressure and energy of two-dimensional free bubble clusters*](https://users.aber.ac.uk/sxc/WORK/revised_manuscript.pdf#page=2), equation (1), give the familiar **linear** energy–pressure relation. The network statement here concerns the **quadratic** pressure sum, tension-weighted label perimeters and force-polygon areas at junctions.
* C. Moukarzel, [*Geometrical consequences of foam equilibrium*](https://arxiv.org/abs/cond-mat/9701006), especially [the discussion of pressure and force balance and the reciprocal figure](https://arxiv.org/pdf/cond-mat/9701006#page=10), is an antecedent for dual geometry of circular foams. Reciprocal constructions and the cancellation of increments around a balanced vertex are not presented as new. Our proof needs the explicit affine jumps in (4) and sums the **signed areas** of the resulting face fields.
* D. Serre, [arXiv:2002.09157](https://arxiv.org/abs/2002.09157), [§§4.2–4.3](https://arxiv.org/pdf/2002.09157#page=11), develops determinantal masses at balanced vertices for singular divergence-free positive tensors, including planar stars. This is close prior work for the **local** part of the stress proof. For related background see [Serre, *Divergence-free positive symmetric tensors and fluid dynamics*](https://arxiv.org/abs/1705.00331). Here the positive stress $T$ generally has nonzero divergence; it is the signed tensor $T-pI$ that has zero divergence. We include an explicit computation of the resulting pressure and interface terms. The local quantity used in this note is exactly the Euclidean area of the physical force polygon, calculated also as $\int\det(T^*\! *\zeta)$ for the balanced ray stress with the specified weights. For three forces $V,W,Z$ summing to zero this convention gives $|V\times W|/2$, as the double-bubble check illustrates. We do not import a numerical normalization from a different formulation of determinantal mass.
* For the finite-partition trace framework see A. Braides, S. Conti and A. Garroni, [*Density of polyhedral partitions*, §2](https://arxiv.org/pdf/2105.14530#page=4). The finite graph identity can be read independently of any trace or singular-integral argument.

Searches included planar equilibrium foams, virial identities, squared pressures, reciprocal diagrams, force tilings, divergence-free tensors and determinantal masses. The exact global pressure–perimeter relation may also follow from earlier formulations; the search does not certify otherwise. This note proves its stated normalizations directly in two ways. It does not classify arbitrary stationary clusters or require minimization.

To reproduce the [examples](examples.md), use Python 3 and SymPy (checked with 1.14.0), with assertions enabled:

```
python3 -IB check.py
```

Compare with [replay.txt](replay.txt). The checks use exact algebra, including the free arc angle in the weighted two-lobe example. They are diagnostics, not proofs of the graph or measure-theoretic arguments.
