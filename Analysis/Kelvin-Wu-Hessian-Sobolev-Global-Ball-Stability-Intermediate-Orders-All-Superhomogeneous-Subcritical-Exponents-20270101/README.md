# Global superhomogeneous Hessian–Sobolev stability on balls

**Result.** For every ball in Euclidean dimension n ≥ 3, every intermediate order 2 ≤ k < n, and every exponent k+1 < q < n(k+1)/(n−2k) when 2k < n (all finite q > k+1 otherwise), the classical sharp Hessian–Sobolev inequality has a unique normalized radial extremal w. Its deficit controls Wu's mixed Hessian distance to a multiple of w, a stronger anchored Bregman remainder, and the normalized Lq distance to the power q. Competitors need not be radial: they are arbitrary classical k-admissible functions in C²(interior) ∩ C(closed ball) with zero boundary values and finite Hessian energy.

The proof also gives a uniform elliptic, strict full H¹₀ constrained linearized gap, including every nonradial spherical-harmonic mode.

**New mechanisms.** Convex clipping followed by a real Hessian isocapacity estimate bounds deep tails of competitors in terms of their Bregman remainder. This supplies full local stability even when the ordinary H¹ embedding does not reach q. Wang's existing truncated gradient flow then gives a continuous normalized path from any near-minimizer to a radial competitor inside an arbitrarily small deficit sublevel. The local gap prevents a remote near-minimizer from crossing the boundary of that sublevel's local neighborhood. This avoids unjustified regularity of weak minimizing sequences.

**Prior and scope.** [Chenlong Wu, arXiv:2612.50596v1](https://arxiv.org/html/2612.50596v1), Theorem 1.3, covers 2 ≤ k < n only for q ≤ k+1, and Theorem 1.2 covers superhomogeneous q for k=n. This result establishes the missing superhomogeneous subcritical range **on balls**, not arbitrary domains. Wang's radial best-constant reduction and truncated flow, Wu's mixed-distance/Bregman strategy, Xiao–Zhang's isocapacity estimates, earlier radial semistability and local-to-global flow methods are credited. No claim for the critical exponent, weak viscosity/Hessian-measure energy class, or best quantitative stability constant.

- `paper.tex`: self-contained proof modulo stated classical Hessian theory, with exact cited dependencies.
- `VERIFICATION.md`: independent mathematical reviews and prior screening scope.

Status: two independent mathematical reviews and two final manuscript fidelity checks passed. The exact PDF was compiled and rendered; external review remains pending. No claim of peer review or externally established priority.

[Complete manuscript (PDF)](paper.pdf) · [Editable TeX](paper.tex) · [Verification](VERIFICATION.md).
