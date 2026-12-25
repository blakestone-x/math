# Maximum matching with forcing graph: sharp P4/perfect-matching APX-completeness

**Status:** Two independent mathematical audits and separate exact regression checks passed; priority provisional; no external peer review or Lean certification.

Refines Kumar–Majumdar–Sharma's recent preprint's broader hardness result: even when the guest is a disjoint union solely of four-vertex paths and the forcing graph is a perfect matching, the optimization problem is NP- and APX-complete in its stated decision/approximation senses. The reduction gives exact optimum 10m+4n−τ from vertex cover and L-reduction constants (76,1), with sharp smaller-component tractability. Earlier general and weighted results credited.

- [Proof](manuscript.md) · [PDF](paper.pdf)
- [First audit](audit-geometry.md) · [Second audit](audit-independent.md)
- [Checker](checker.js), run `node checker.js`
- [Checksums](SHA256SUMS)
