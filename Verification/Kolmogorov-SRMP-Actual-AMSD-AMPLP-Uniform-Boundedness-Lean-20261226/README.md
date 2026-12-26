# Machine-checked boundedness of the actual basic SRMP updates

This Lean package formalizes the finite real-valued AMSD and AMPLP reparameterization updates from Vladimir Kolmogorov, [A new look at reweighted message passing](https://arxiv.org/abs/1309.5655), Proposition 3 and Remark 3. It proves that every coordinate of every reparameterized factor remains uniformly bounded for every sequence of valid basic updates, and that the dual lower-bound values converge. The Cartesian product specialization proves local-label extension and surjectivity, rather than assuming a global compatible assignment exists for each label.

- [SRMP.lean](SRMP.lean): actual minima, block update definitions, global invariant, uniform factor bound and dual convergence.
- [Check.lean](Check.lean): standalone importer and axiom inspection.
- [build-receipt.txt](build-receipt.txt): fresh pinned Lean 4.30.0-rc1 dependency build, 84 standard axiom reports; no new axioms or placeholders.
- [scope-audit.md](scope-audit.md): separate mathematical and proposition-scope audit.
- [Prose proof and original-source scope](../../Optimization/Kolmogorov-SRMP-Bounded-Reparameterized-Factors-20261226/README.md).

To reproduce after obtaining the exact dependencies listed in [build.sh](build.sh), set `SRMP_DEPS` to the directory containing their checked-out, built packages and `LEAN_BIN` to the pinned Lean executable, then run `bash build.sh`. The script checks all dependency pins and compiles into a fresh object directory. A clean public dependency bootstrap is not claimed.

Scope: the source's optimized implementation has a finite first-forward-pass exception; the bridge is addressed separately in prose. J-consistency of limit points uses the source theorem in prose; no arbitrary message-gauge boundedness, global MAP optimality, or implementation scheduling theorem is claimed. No external peer review.
