# A Dirichlet spectral characterization of critical-drift wedge exit exponents

**Status:** Candidate new discrete critical-drift exponent theorem, supported by two independent internal mathematical cold audits. No external peer review or Lean verification; priority comparison provisional.

For bounded-jump planar lattice chains with weak isotropy, asymptotic isotropic raw second moments σ²I, and leading drift (a(θ)e_r + b(θ)e_θ)/r, the strict critical exit-time moment order is p*/2. Here p* is the unique positive zero of the largest Dirichlet eigenvalue of

    (σ²/2) ψ'' + b(θ) ψ' + (σ²p²/2 + p a(θ)) ψ

on the angular interval. The theorem gives exact logarithmic survival and radius-reaching exponents from all sufficiently large wedge starts, finite lower moments from every start, and infinite higher moments from large starts. It includes all source wedge angles 0<α≤π, with α=π meaning the thickened negative half-line.

For constant radial and tangential coefficients a=c and b=d, the root is

    p* = sqrt((c/σ²)^2 + (d/σ²)^2 + (π/(2α))^2) - c/σ².

The classical continuum radial/angular root mechanisms and the subcritical MMW result are prior. This paper transfers a more general angle-dependent spectral condition to discrete critical-drift walks. It is a precise partial advance toward the multi-dimensional general-diffusion direction raised by Denisov–Zhang (2025), not a solution of all their questions. It does not settle the critical endpoint moment or an exact tail equivalent.

The proof uses the [companion wide-wedge result](https://github.com/blakestone-x/math/tree/30c4a4b3bb2797639a08c9d3d3f6e5fb4f3feaeb/Probability/MacPhee-Menshikov-Wade-Wide-Wedge-Polynomial-Exit-Tail-0901) for a uniform exit block and lattice accessibility. Its compact-restart, angular eigenfunction, and boundary clipping arguments are detailed in the paper.

- [Proof PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Final independent audit 1](AUDIT-1.md)
- [Independent audit 2, initial version](AUDIT-2-INITIAL.md)
- [Independent audit 2, final version](AUDIT-2-FINAL.md)
- [Prior-art comparison](PRIOR-ART.md)
- [SHA-256 manifest](SHA256SUMS)
