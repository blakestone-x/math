# Optimal continuous nonmonotone energy profiles for admissible Euler flows

**Status:** complete proof using published/preprint source theorems, independently analytically checked twice; external review and priority remain provisional. No formalization or numerical validation is claimed.

For every finite-energy solenoidal initial velocity on a closed flat torus of dimension at least two, and every continuous nonnegative loss shape (g) on ([0,T]) with (g(0)=0), (g\not\equiv0), we give an exact dual formula for the supremal amplitude (c) such that an admissible Euler trajectory loses at least (cg(t)) at all times. The shape need not be monotone or of bounded variation; its final value may be zero.

Every strictly suboptimal amplitude is realized with exactly that energy profile except possibly at one first-loss time where the weak trace can have lower energy. If the shape is positive arbitrarily near zero, the full exact profile is realized by a globally strongly continuous solution. The proof modifies the source's isotropic refill to leave both positive Reynolds stress and trace slack, then chooses a forward smoothing radius adapted to the envelope's uniform continuity.

Primary reference: [Victor Armegioiu, arXiv:2612.45491v1](https://arxiv.org/abs/2612.45491), Proposition 3.3 (monotone shapes), Eq. (3.10) (general cap duality), Theorem 2.1 (fixed initial datum recovery), Appendix A (forward regularization and periodic prescribed energy). These ingredients are prior and credited, as are Demmel–Wiedemann's fixed-datum existence and De Lellis–Székelyhidi's convex-integration energy prescription.

The admissibility convention is energy bounded by initial energy, **not** nonincreasing energy. No claim of endpoint attainment, general uniqueness, Navier–Stokes, physical energy monotonicity, or inevitability of the exceptional trace.

See manuscript.tex and VERIFICATION.md.

[Proof PDF](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md).
