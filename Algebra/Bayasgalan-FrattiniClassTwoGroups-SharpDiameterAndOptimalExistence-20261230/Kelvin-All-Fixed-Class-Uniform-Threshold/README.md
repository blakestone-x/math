# The uniform sublogarithmic diameter threshold in every fixed Frattini class

For fixed prime p and Frattini class c, write L=log_p|G| and d=d(G) for a finite p-group. Define ℓ₀(t)=t and ℓᵢ₊₁(t)=log(2+ℓᵢ(t)). We prove

```
diam(G) ≤ C_(p,c) L / ℓ_(c−1)(L/d).
```

The diameter is the maximum over **all** generating sets with undirected word metrics. Therefore, for every fixed p,c and sequence with |G| tending to infinity,

```
diam(G) = o(log|G|)  if and only if  d(G)/log|G| → 0.
```

The same criterion holds for every family of finite nilpotent groups with both nilpotency class and exponent bounded by fixed constants.

The new proof uses low-rank spanning dictionaries and cheap synthesis in the preceding layer, combined with the previously established rectangular bilinear word-synthesis theorem. Unlike the earlier higher-class bound O(d^c/log(d+1)), it implies sublogarithmic diameter for **every** family satisfying the necessary rank/order separation, not only dense free families.

- [Manuscript (PDF)](manuscript.pdf); [TeX source](manuscript.tex).
- [Verification record](VERIFICATION.md).
- [Exact finite layer-identity diagnostic](checker.py).

## Relation to prior results

[Bayasgalan's primary source](https://arxiv.org/html/2612.47020v1) poses the rank/dimension threshold question in class two. The [full class-two threshold and parameterwise maximum theorem](../Kelvin-Full-Uniform-Threshold/README.md) and [earlier higher-class rank-order bounds and sharp dense families](../Kelvin-Higher-Class-Diameter/README.md) are credited. This is a same-source companion extending the exact uniform threshold to higher classes.

Constants depend on the fixed parameters p,c (or fixed nilpotency class and exponent bound). No optimal iterated-logarithm rate, varying-class or varying-exponent result, efficient synthesis algorithm, external peer review, or absolute priority claim is made.

[Quantitatively stronger single-log upper and matching maximum](../Kelvin-All-Fixed-Class-Sharp-Single-Log/README.md) supersedes the iterated-log rate, retaining the exact threshold and prior layer argument.
