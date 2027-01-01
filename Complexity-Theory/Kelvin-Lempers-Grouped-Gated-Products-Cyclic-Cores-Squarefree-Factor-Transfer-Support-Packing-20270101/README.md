# Exact border determinantal complexity beyond disjoint products

**New scope:** grouped products with repeated gates; explicit depth-four families using cyclic determinant cores; a squarefree-monomial transfer for balanced-support lower bounds; and an exact support-packing dynamic program.

For an algebraically closed characteristic-zero field, let all variables be independent and put

$$F=\left(\prod_{\ell=1}^{c}z_\ell\right)\sum_{g=1}^{q}a_g
\sum_{i=1}^{r_g}\prod_{j=1}^{d-1}x_{gij},\qquad r=\sum_g r_g,\ d\ge2.$$

The ordinary and border determinantal complexities are equal, with exact size:
- $d+c$ if $r\le2$;
- $r(d-2)+2+c$ if $r\ge3$ and $q=1,2$;
- $r(d-2)+q+1+c$ if $q\ge3$.

Nonzero coefficients are allowed independently. The paper also treats the sum of two products of $s\ge2$ factors, each factor a sum of $r_g$ disjoint monomials with independent variables, for group $g=1,2$, equal total degrees $d$, and $R=r_1+r_2>2$. Its exact ordinary and border size is $R(d-s)+s$, even though there are $r_1^s+r_2^s$ monomials. The analogous $q\ge3$, two-factor-per-group formula is $R(d-2)+q+1$. Independent squarefree gate factors add their number.

The lower-bound engine is credited to [Lempers, arXiv:2612.39306v2](https://arxiv.org/abs/2612.39306v2). Our component adaptation preserves a weighted residue on the simple irreducible component selected by a product of independent gates. This transfers lower bounds certified by total balanced-set pivot costs, not arbitrary lower bounds or arbitrary multiplication. The manuscript includes sufficient sharpness conditions for longer gate products, heterogeneous depth-four counts and read-once formula trees; it makes no claim of complete classification outside those regimes.

The disjoint-product ordinary and border theorems themselves are prior Xu and Lempers results. Two nonauthor analytical reviews verified the core and the depth-four addition independently. No Lean compilation, external peer review or definitive priority claim. See [paper.tex](paper.tex) and [VERIFICATION.md](VERIFICATION.md).

