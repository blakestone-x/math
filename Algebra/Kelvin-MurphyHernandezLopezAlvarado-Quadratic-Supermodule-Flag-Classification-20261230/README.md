# Split flags classify finite projective quadratic supermodules over arbitrary bases

**Result.** For a commutative unital ring R and invertible odd module L, with multiplication q:L⊗L→R and I=im q, finite projective graded modules over R⊕L are classified by an ordinary finite projective R-module E and a specified direct summand F⊂E/IE. The intrinsic flag functor is full and essentially surjective, with square-zero kernel ideal; when q induces an injective map L→L*, it is an equivalence of categories. This accommodates zero divisors, nontrivial invertible odd modules and disconnected/non-Noetherian bases.

For a central finite projective odd part of arbitrary local rank, decompose by its constant-rank clopen strata. Rank one uses split flags, and all other strata use pairs of finite projectives because odd multiplication then vanishes.

An explicit application is R=C[x1,x2,x3,x4], f=Σx_i²−1. Both spectra R and R/(f) are connected, every finite projective R-module is free, and yet there are infinitely many pairwise nonisomorphic finite projective quadratic supermodules with the same even rank two and both free residual parity modules of rank one. They are indexed by integers via the powers of an SU(2) polynomial matrix on the real sphere, whose first-column lines have distinct Hopf homotopy classes. Only index zero is superfree.

**Prior and exact scope.** The source is [Murphy-Hernandez–Lopez-Alvarado, arXiv:2612.45679v1](https://arxiv.org/abs/2612.45679v1), Theorem 8.2, Corollary 8.2 and Section 9. Its semilocal rank classification and rank-at-least-two central odd-product argument are prior; the source theorem itself is not contradicted. The proof uses classical [Milnor patching, Weibel's K-book I.2.6–2.7](https://sites.math.rutgers.edu/~weibel/Kbook/Kbook.I.pdf), elementary square-zero lifting, Morita equivalence, Quillen–Suslin and classical Hopf topology. The new scoped argument concerns the arbitrary-base intrinsic flag description and its explicit obstruction application, not originality of these classical tools. Priority searches are provisional. No infinite-rank classification or claim that the displayed family exhausts all flags.

**Verification.** Analytic review of the classification, categorical strengthening and Hopf obstruction was completed independently twice. The infinite-family argument was separately independently checked. No numerical experiment is required. See VERIFICATION.md.

Build the manuscript with `pdflatex manuscript.tex` (twice for references) in a standard LaTeX distribution.

**Higher cyclic semilocal companion:** [all-cardinal common-support classification, rank-one differing-support labels and rank-two obstruction](Multicyclic-Semilocal-Common-Support-Rank-Classification/README.md).
