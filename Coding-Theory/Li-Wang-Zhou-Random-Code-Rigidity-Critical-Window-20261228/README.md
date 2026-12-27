# Random-code automorphism rigidity: exact additive threshold and semilinear law

**Status:** internally independently audited theorem addressing Li–Wang–Zhou §V (2026), with distinct semilinear extension. Priority provisional. Leading threshold and local witnesses are prior and credited; far-supercritical regime uses their theorem. No claim about cryptanalysis, security, or decoding.

For fixed q and any deterministic dimension sequence, the probability of only scalar monomial stabilizers differs by o(1) from exp(−(q−1)n²/(2q^m)), m=min(k,n−k). In the critical window quotient is an elementary abelian 2-group with Poisson random rank; exact projective-occupancy product law for m=o(√n). All fixed prime-order windows, relative rare failure on small side, and semilinear automorphisms add no symmetries whp when m≥2. Dimensions 0 and 1 have explicit exceptions.

[Main proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Semilinear companion](Semilinear-Companion.md) · [Semilinear audit A](Semilinear-Audit-A.md) · [Semilinear audit B](Semilinear-Audit-B.md) · [Original source](https://arxiv.org/abs/2607.23936)

## Equivalence-class enumeration and expected stabilizer size

[Small-side all-three equivalence counts](All-Three-Small-Side-Equivalence-Counts.md) for m=o(√n), [Audit A](Orbit-Small-Side-Audit-A.md) · [Audit B](Orbit-Small-Side-Audit-B.md). Uniform-composition weighted Burnside gives exact relative equivalents for permutation, monomial and semilinear orbit numbers and mean quotient order, with explicit birthday-window multiplicative factors. Classical fixed-dimensional and Di Giusto–Ravagnani near-balanced results credited; [Full all-dimension relative asymptotics](All-Dimensions-Equivalence-Counts.md) now cover every deterministic prescribed dimension with fixed q, using the exact intermediate-dimensional cycle occupancy estimate and the authors’ near-balanced theorem. [Audit A](Orbit-All-Dimensions-Audit-A.md) · [Audit B](Orbit-All-Dimensions-Audit-B.md). No cryptanalysis.


[Actual finite weighted occupancy Lean package](Formal-WeightedOccupancy/) checks the coordinate stabilizer factorial product, orbit-fiber equivalence, geometric conditioning, stars-and-bars and weighted sum identities. It does not formalize the asymptotic code theorem.
