# Hamming distance-spectral rigidity for transmission-regular graphs and odd prime-power alphabets

**Status:** complete scoped rigidity theorem, two independent hard mathematical audits. Not fully Lean-formalized or independently peer-reviewed; priority provisional.

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md)

Every connected transmission-regular graph distance-cospectral with H(d,q) for q an odd prime power at least five is H(d,q), without Cayley, abelian, distance-regular or isometric embedding assumptions. The distance spectrum yields a tight Euclidean frame, orthogonal geodesic root steps, ADE lattice decomposition, parity and dual-norm exclusion of D/E components, and a prime-power arithmetic rigidity argument in A components. Hayat–Khan Problem 7.1 is therefore answered in this broad restricted class; unrestricted transmission regularity is not proved. Suil O arXiv:2611.00126v1 Theorem 1.3 gives a non-transmission-regular H(2,6) mate, already answering the all-q form of Problem 7.3 negatively; H(2,3) prior. Egawa assumes distance-regular parameters, Bang–van Dam–Koolen adjacency spectrum; classical Schoenberg, Graham–Winkler, Koolen, and ADE roots credited. q=3 E6 residual and general composite q remain open in this approach.

Four pages visually checked. SHA-256 source 9058457cfc8f3378fa2b9a4889736757cc55be6d53e258376b42c4049909b112; PDF df76065d696a075d391d564f83500178141611fdf65be79855eb99afe454e851.

**Formalization:** [actual prime-power p-adic covariance and binary simplex structure](Lean/HammingPower/README.md), nine declarations. ADE and geometric reduction remain prose.
