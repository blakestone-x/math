# Sharp central-fiber Loewy maximum at any bounded Braun profile

Fix an algebraically closed field k, and a Braun multiplicity profile (a_i,d_i), where d_i are simple-module dimensions and a_i their multiplicities in the specialized reduced characteristic polynomial, with n=Σ a_i d_i. For prime affine PI algebras finite over normal centers, define the Loewy length of A/mA as the least L≥1 with Jac(A/mA)^L=0.

**Exact theorem:** In characteristic zero or p>max_i a_i, the sharp maximum at that fixed profile is Σ_i N_k(a_i), where N_k(a) is the classical Nagata–Higman nilpotence index for the identity x^a=0. The maximum is attained even by affine domains of degree n. Together with the prior characteristic-threshold result, which gives unbounded lengths in the complementary range, this determines the finite maximum in terms of the classical constants.

**Smooth special case:** When a_i∈{1,2} and characteristic is not two, the maximum is s+2r, where r counts multiplicities equal to two. This is attained by domains over smooth centers using explicit split exterior corners and independent adjacent-matrix paths.

Proof mechanism:
1. The previous primitive-corner reduced Cayley–Hamilton + Nagata–Higman path bound gives the upper sum.
2. Generic free norm Cayley–Hamilton algebra null fibers have local radical attaining the single-factor Nagata–Higman index: the universal norm map onto the unitized relatively free nil algebra preserves a nonzero longest word.
3. A normal eigenvalue cover splits the generic matrix corner and leaves the null fiber unchanged. Its invariant-ring identification is characteristic-free because the eigenvalue polynomial is monic, not an application of exactness of reductive invariants.
4. Independent generic matrices joining blocks give an injective multilinear tensor map; the multidegree component ensures top radical words survive modulo the central maximal ideal even for nonfree orders.
5. A denominator-controlled order deformation realizes the same long radical product inside a generic division algebra, while retaining the exact profile.

Prior work explicitly credited: Braun (1985), Brown–Yakimov (2018), Higman (1956), Procesi's free norm theorem (arXiv2011.04909v1 Theorem 2.22 and Corollary 2.24), Donkin/Zubkov matrix invariants, Chenevier's full-degree CH radical estimate, and our internal boundedness threshold and domain transfer. This is a sharp fixed-profile realization theorem, not a new numerical evaluation of Nagata–Higman constants or a proof of the general Kuzmin conjecture.

Normal centers in the general maximum construction need not be smooth; the rank≤2 section separately proves smooth-center attainment. No claim is made about every intermediate length. Internal independent audits passed; external priority and peer review remain provisional. [Full proof (PDF)](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md).
