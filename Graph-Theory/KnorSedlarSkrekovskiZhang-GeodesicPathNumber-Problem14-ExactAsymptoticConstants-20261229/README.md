# Sharp asymptotic maximum of the geodesic subpath number

Complete answer to both alternatives of Knor–Sedlar–Škrekovski–Zhang Problem 14 at the asymptotic level. The latest paper has an upper bound of order n times 3^(n/3); this paper eliminates that factor and gives exact leading coefficients by n modulo three, for all connected graphs and bipartite graphs alike.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification record](VERIFICATION.md)

Leading coefficients: 121/36, 529/(4·3^(10/3)), 253/(12·3^(5/3)). The explicit path blow-ups attain each coefficient, surpassing the source equal-triple coefficient 9/4. The error is exponentially smaller than the leading term. Exact finite-order extremizers and the full Problem 15 classification are not asserted here.

Two independent internal mathematical reviews passed both the threshold and sharp-constant proofs. Source's latest version and earlier fixed-pair bounds credited. No external review or formal Lean verification claimed.


[Actual Lean composition optimization](lean/README.md): 35 declarations, independent module/importer70 reports; arbitrary finite positive compositions and exact optimal products. Graph argument remains prose.


[Exact eventual unique maximizers](ExactEventualUniqueExtremizers/README.md): complete path blow-ups are the unique connected and bipartite maximizers for all sufficiently large n, exact value formulas; no effective n0 or classification of small orders.
