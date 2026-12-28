# High-dimensional lattice absorption — KVZ 2017 Problem 7.2

The [2017 problem](https://arxiv.org/html/1510.04073v4#S7) asks for lattice counterparts of the general-position critical CLT and large deviations. In the logarithmic-dimensional regime d≈u log n, with u=1/2 walk, u=1 bridge, we prove a corrected three-regime phase diagram.

- Critical: both closed and ambient-interior nonabsorption converge to Φ(a) at d=u log n+a√(u log n)+o(√log n).
- Below threshold d/(u log n)→x∈(0,1): both are asymptotic to the exact general-position probability, with sharp gamma and parity prefactors independently derived.
- Above threshold d/(u log n)→x>1: the **closed** absorption probability instead is asymptotic to 1/(2d) for the walk and 3/(2d) for the bridge. Lattice degeneracy changes the general-position power law to logarithmic order. Sharp upper-branch interior asymptotic is not claimed.

[Full proof](proof.md) · [Two independent mathematical audits and prior comparison](audit.md) · [Exact fixed-dimensional computation (Problem 7.1)](../Kabluchko-Vysotsky-Zaporozhets-Problem7-1-Exact-Lattice-Walk-Bridge-Absorption-20261228/README.md)

The proof uses Kabluchko's 2026 rank representation, the exact bridge version derived in our companion, classical cycle count and hypergeometric concentration. The rare rank-defect analysis is essential in the upper branch. No external peer review or confirmed priority.


## Standalone manuscript

[Eight-page PDF](manuscript.pdf) · [LaTeX](manuscript.tex). SHA-256 PDF `5d3729e736573878f33eb0c8fbe568faf7f20681070e95d644e5bf29b171fd96`, TeX `4523f1694ae7c2903ee4a4551796caa08b670def1080f2383630e054eba2bc12`.
