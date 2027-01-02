# All cyclic prime-degree Galois normalizations over unramified mixed-characteristic regular local rings are free

**Theorem.** Let C be an excellent regular local domain of mixed characteristic (0,p), with p part of a regular system of parameters. If L/Frac(C) is genuinely cyclic Galois of prime degree p, its normalization is a finite free C-module of rank p, hence Cohen–Macaulay in every dimension. There is no residue perfection or branch restriction.

For odd p, the proof derives a full cyclotomic valuation orbit from the true Galois eigenclass, proves an exact local dichotomy of the cyclotomic DVR, and computes a floor-moment polynomial which annihilates every required higher jet via finite differences. The resulting integral basis is for the actual normalization, followed by tame invariant descent. Characteristic two uses the established direct-summand theorem and the rank-one reflexive complement.

This does **not** assert freeness for non-Galois pth-root fields, degree-p extensions only cyclic after adjoining a primitive pth root, ramified regular bases, cyclic higher p-powers, or noncyclic wild groups. It is distinct from the negative equal-characteristic and ramified mixed-characteristic results in the parent program.

- [Complete six-page proof](paper.pdf) and [LaTeX source](paper.tex).
- [Verification record](VERIFICATION.md).
- Exact finite diagnostics: run `node check_jets.js`; [retained output](diagnostic.log).

Primary context: [Maithani–Singh–Sridhar, Question 2.5](https://arxiv.org/pdf/2511.19800v3); [Katz–Sridhar, Theorems 4.1 and 5.1; Example 5.2](https://arxiv.org/pdf/2403.04972v2); [Dutta–Griffith, Theorems 2.2–2.4](https://doi.org/10.1307/mmj/1220879406), whose theorem builds a free subalgebra and establishes splitting, rather than declaring the entire normalization free. Classical tame integral bases are credited to [Tan–Zhang](https://arxiv.org/pdf/math/0310467v2). Independently audited mathematical manuscript; external review/priority provisional.
