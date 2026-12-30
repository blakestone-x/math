# The uniform sublogarithmic diameter threshold for Frattini-class-two groups

This note answers the density-threshold question raised in [Bayasgalan, arXiv:2612.47020v1, Section 4](https://arxiv.org/html/2612.47020v1).

For a fixed prime p, let G be a finite p-group whose Frattini subgroup Φ(G) is central elementary abelian, and write d=dim(G/Φ(G)), n=dim Φ(G) over the field with p elements. We establish an upper bound on the maximum undirected Cayley diameter over **every** generating set:

```
diam(G) = O_p(d + n/log(2+n/d)).
```

Consequently, for every sequence of such groups with d tending to infinity,

```
diam(G) = o(log |G|)  if and only if  n/d → ∞.
```

The necessity was in the source; the new sufficiency is uniform over all groups, not merely existence for each feasible parameter pair. We also prove the matching parameterwise worst-case order:

```
max_{G in H_p(d,n)} diam(G) = Θ_p(d + n/log(2+n/d)).
```

The proof combines a sparse random Fourier dictionary that covers every target in most quotient-rank mass, exact correction of exceptional ranks, and alternating greedy star-span reduction. It uses no assumptions on generator basis or commutator sparsity, and works for p=2.

- [Manuscript (PDF)](manuscript.pdf) and [TeX source](manuscript.tex).
- [Verification record](VERIFICATION.md).
- [Exact finite rectangular peeling diagnostic](checker.py).

## Relation to earlier results

The [canonical free-group and optimal existence note](../README.md) already determined the exact free-family leading coefficient and the **minimum** diameter order over groups with given parameters. The [earlier uniform density companion](../Kelvin-Uniform-Density-Threshold/README.md) proved sufficiency above d^(3/2). Both are credited. The present result fills the remaining uniform threshold gap and determines the **maximum** order, not the minimum.

All estimates are for fixed p. The proof is an existence/word-length argument, not a polynomial-time synthesis algorithm; no claim is made about a best universal leading coefficient for all finite groups, higher Frattini classes, external specialist acceptance or absolute priority.

[Higher-class extension](../Kelvin-All-Fixed-Class-Uniform-Threshold/README.md): the same exact rank/order separation criterion now holds in every fixed Frattini class and fixed-class/fixed-exponent finite nilpotent groups, though the higher-class quantitative rate need not be optimal.
