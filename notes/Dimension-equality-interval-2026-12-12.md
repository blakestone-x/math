# A wider interval with no dimensional advantage · 12 December 2026

[Parent dimension paper](../stochastic-wall-transport/dimension/Dimension.pdf) · [Equality proof](../stochastic-wall-transport/dimension/equality/Return.pdf) · [Exact transfer](../stochastic-wall-transport/dimension/equality/extended_interval.py) · [Fresh audit](../stochastic-wall-transport/dimension/equality/extended-audit.md)

**Status.** Internally reconstructed computer-assisted result. The new calculation transfers the existing quadratic-form certificate at $B=12$. It does not recheck those forms by itself. There has been no external mathematical review or proof-assistant verification.

For the unit-height periodic slab with conductivity $I+\frac12\sum_j u_j\otimes u_j$ and gradient budget $B^2$, write $N_d(B)$ for the maximal normalized heat flux in total dimension $d$. The existing theorem proves that the optimal value is the same in every dimension on a neighborhood of $B=12$. A second step function already present in the exact certificate yields the larger interval

$$
 \left|\frac{B^2}{2}-72\right|\le\frac1{160}.
$$

Equivalently,

$$
 \sqrt{144-1/80}\le B\le\sqrt{144+1/80},
$$

or numerically $11.99947915536\ldots\le B\le12.00052082203\ldots$. The certified half-width in the parameter $b=B^2/2$ is 3.125 times the earlier $1/500$ half-width.

## Argument

The parent certificate constructs a mean-one step function $h_0=g/I$ and proves a lower bound $L=1.670126548991$ for the radius-25 restricted optimum at $b=72$. Its second construction gives exact rational values $I,J$ with

$$
 D_{72}(h_0)\le U:=\frac{J+72}{I^2},\qquad 0<U-L<(13.95\cdot10^{-6})^2,
$$

and $M_t(g)\le0.9996$ for every positive integer squared radius $t\ne25$. Stability of the restricted dual optimizer under a change of $b$, combined with the $1/4$-Lipschitz estimate for $\sqrt{M_t}$, controls every omitted radius uniformly. The exact final comparison retains a margin of approximately $6.96\cdot10^{-8}$. Squared radii at most 20 are excluded separately by the budget-independent curvature inequality.

The conclusion is equality of the optimum in all dimensions throughout the displayed interval. It does not locate either endpoint of the maximal equality component. The known strict advantages at $B=8$ and $B=16$ remain unchanged.

## Verification

From `stochastic-wall-transport/dimension/equality`, first replay the parent certificate and then the transfer.

```sh
python3 reunion.py
python3 extended_interval.py 1200.json
```

The transfer program uses Python rational arithmetic only. A fresh reviewer independently regenerated $I,J$, reconstructed the stability inequalities, replayed the complete parent certificate and checked every rounding direction. An earlier draft wrote equality where the certificate supplies an upper bound for $D_{72}(h_0)$. The reviewed statement and program use the correct inequality.

## Next target

The most consequential dimension question remains the first departure of $N_3$ from $N_2$. Floating calculations place the radius-26 first-variation crossing of the radius-25 branch near $B=13.28458$. This is a search guide, not a theorem. A proof needs certified continuation of the nonlinear radius-25 optimizer, an interval enclosure of the radius-26 eigenvalue crossing and exclusion of all other shells and asymmetric competitors.
