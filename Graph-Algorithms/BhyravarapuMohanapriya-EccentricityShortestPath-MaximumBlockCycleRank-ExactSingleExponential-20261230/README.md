# Exact Eccentricity Shortest Path via maximum block cycle rank

For positive rational edge lengths, exact optimization, prescribed-endpoint optimization and exact threshold counting of geodesics take deterministic (2^b\operatorname{poly}(N)) time and polynomial space, with (b) the largest cyclomatic rank of any individual block. The total feedback edge number can be arbitrarily larger.

The classical binary cycle-space representation enumerates local paths without repetition. The block-cut chain decomposes the global eccentricity into a maximum of independent local offset objectives, giving exact optimization and count factorization.

This improves the feedback-edge parameter dependence from [IPEC 2026.16](https://doi.org/10.4230/LIPIcs.IPEC.2026.16), while crediting prior specialized [cactus and (K_{2,3})-minor-free algorithms](https://arxiv.org/abs/2608.13158).

- [Paper (PDF)](manuscript.pdf), [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md), [exact checker](verify.py), [output](verification.log)
