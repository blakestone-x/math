# Finite local rank certificates and quantitative rank approximation on fullerenes

A single local regular-action matrix and two elementary pivot-coordinate counts give an explicit two-sided bound for the normalized rank of a rectangular group-ring matrix in an approximate permutation model. The bound is uniform in coefficients and field. For amenable groups it gives a support-boundary error estimate and a short independent proof of the classical qualitative sofic rank theorem.

For the directed-edge representations of a fullerene with $N$ vertices and shortest balanced simple cycle $b(F)$, every fixed-size rectangular matrix of turn words of length at most $s$ satisfies

$$
\left|\frac{\operatorname{rank}_K \mathcal A_F}{3N}-\frac{r_A}{6}\right|
\le C_{p,q,s}(N^{-1/3}+b(F)^{-1}),
$$

where $r_A$ is the generic rank of its $6p\times6q$ graphene Laurent-polynomial symbol. The result covers arbitrary fields, including characteristic two for ordinary words; normalized orbit averages require characteristic different from two.

[Manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact finite diagnostic](checker.py).

Primary source: [Buchstaber, arXiv:2612.47007v1](https://arxiv.org/abs/2612.47007v1), Theorem 4.1 and §6.9. Prior qualitative arbitrary-field approximation (Jaikin-Zapirain, Theorem 7.1), earlier Lück/Elek methods, source local geometry and its stronger bounded rank on the exact kernel are explicitly credited. This does not assert a new qualitative approximation theorem, all-graph rank convergence, determinant convergence, or a sharp quantitative random circumference rate. Two independent internal analytic audits passed each of the rank and counting components, and the author finite checker corroborates the exact inequalities. No external peer review or exhaustive priority claim.


## Explicit quantitative answer to the source's final question

Characteristic patches have at most $2(k-2)^2+2$ faces in the classical restricted construction, and their count is at most $\exp(Ck\log(k+1))$. By compressing nanotubular belts, the number of fullerenes of any fixed order with a balanced cycle of length at most $2k$ is at most $Ck^{24}4^k$. Consequently uniform fullerenes eventually have $b(F_N)>2\lfloor c\log N\rfloor$ almost surely under any coupling, for every fixed $0<c<8/\log4$. This gives the requested explicit logarithmic expanding word support in source Corollary 6.24, the full weighted character error $O((\log N)^{-2})$, and fixed-support rank error $O((\log N)^{-1})$. We do not claim an optimal threshold or a count of unrestricted six-pentagon patches.

The characteristic constructions and tube classification are credited to [Buchstaber–Erokhovets (2017)](https://doi.org/10.1070/IM8665); classical enumeration to [Engel–Goedgebeur–Smillie (2025)](https://arxiv.org/abs/2304.01655v3). This refinement answers the explicit quantitative question in §7 of the same source and is not a separate research-source count.

**Companion:** [Exact cylindrical Smith-spectrum rank limits](Cylindrical-Smith-Spectrum/README.md), including characteristic-dependent multiplicities, finite exceptional directions and classification of deterministic subsequential rank limits.
