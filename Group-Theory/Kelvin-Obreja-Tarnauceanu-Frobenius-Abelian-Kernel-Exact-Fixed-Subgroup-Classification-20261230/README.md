# An exact fixed-subgroup classification for finite Frobenius groups with abelian kernel

**Status:** independently internally audited, with exact finite computation. External peer review and definitive priority remain pending.

[Manuscript (PDF)](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)

A group has the fixed-subgroup realization property if every subgroup is exactly the set of fixed elements of a *single* automorphism.

We completely classify finite Frobenius groups with nontrivial abelian kernel and nontrivial complement having this property. They are exactly

$$G=\mathbb F_p^2\rtimes C_r,$$

where $p,r$ are distinct odd primes and a generator acts on $\mathbb F_p^2$ by an order-$r$ matrix in $\mathrm{SL}_2(\mathbb F_p)$.

Equivalently, the action is split with inverse primitive eigenvalues if $r\mid p-1$, or irreducible via a norm-one element in $\mathbb F_{p^2}$ if $r\mid p+1$. Taking $r=3$ and any prime $p>3$ yields infinitely many nonnilpotent examples.

The proof derives a prime-order complement and rank-two kernel from the exact fixed-subgroup condition, then gives explicit automorphisms realizing every subgroup. It handles all finite abelian kernels and every finite complement, not only kernels originally assumed elementary abelian.

**Scope.** The general question goes back to Deaconescu–Walls, Problem 8.4 (2011), as cited in [Obreja–Tărnăuceanu, arXiv:2611.07224v1](https://arxiv.org/abs/2611.07224). Their abelian-group classification, Heisenberg example, and subsequent [ZM-group work](https://arxiv.org/abs/2612.10229) are prior. We do not classify all finite groups or all Frobenius groups with nonabelian kernel.

## Reproduce

    node checker.js
    pdflatex paper.tex
    pdflatex paper.tex

Compare the JSON with output.json. The finite test is supporting evidence; the result is proved for all parameters analytically.

