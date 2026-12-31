# Finite multiplicity criteria for polynomial-coefficient formal roots

Let A be a UFD, k≥2 invertible in A, and F(t)∈A[t] with prescribed nonzero initial kth root g0.

The unique formal root with initial g0 has all coefficients in A exactly when every positive-degree primitive irreducible factor with nonunit constant has multiplicity divisible by k. Equivalently F=Q^k U with Q(0)=g0, U(0)=1 and Q,U polynomials. The structural theorem includes imperfect fields of characteristic prime to k. In characteristic zero, squarefree multiplicity groups and content gcds provide the finite test without full irreducible factorization. A local valuation version holds for Krull coefficient domains.

For degree(F)≤k the exact test is the coefficient dichotomy: F/F(0) is polynomial over A or F=(g0+ct)^k with c∈A. For homogeneous scalar-leading n×n matrix pencils and k=n it gives:

- either h^i divides every elementary characteristic coefficient e_i(B);
- or e_i(B)=binomial(n,i)(e_1(B)/n)^i for every i.

The paper also covers arbitrary invertible root exponents, with the necessary initial root test.

**Prior.** Mokatren [arXiv:2612.18716v1](https://arxiv.org/html/2612.18716v1) Proposition 4.2 is a finite completed-local-ring polynomial factorization criterion; Theorem 6.1 is the infinite characteristic-coefficient criterion, and Section 8 asks for finite criteria. Brown 1965/1967 (especially Theorem 2.1(b)), Bousquet–Mélou–Jehanne, and Elliott are explicitly credited for close polynomial/power-series factorization and catalytic-variable lineage. No absolute historical priority is asserted.

See paper.tex, checker.py, checker.out and VERIFICATION.md.
