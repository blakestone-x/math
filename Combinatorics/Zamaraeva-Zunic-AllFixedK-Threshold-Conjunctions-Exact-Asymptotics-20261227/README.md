# Exact asymptotic count for planar threshold conjunctions, every fixed k

Two independent mathematical/source audits passed. For arbitrary grid side lengths m,n tending to infinity independently, the number of Boolean functions realized by the intersection of at most k affine halfplanes is asymptotic to C_k(mn)^{2k}, with an explicit factorial/binomial coefficient C_k. The same holds for functions requiring exactly k. The known k=1,2 coefficients and Valtr's convex-position probability are credited; the general fixed-k enumeration goes beyond the upper bounds in §6 of the 2021 paper. No finite exact global bijection, external peer review or settled priority claim.

[Proof](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md)

## Convex-window and random-classifier extension

The [dual-audited general window theorem](convex-window-companion.md) extends the count to any compact convex planar observation body with nonempty interior and arbitrary translated rectangular lattice spacings tending to zero independently. The coefficient is (6/π²)^k p_K(2k)/(k(2k−1)!), with p_K the convex-position probability, relative to N^(2k). Also proves the Hausdorff limiting positive-region law for a uniform exact-k classifier, via alternating inward edges of a convex-position-conditioned polygon. For k=2 a triangular window has 24/25 of the rectangular coefficient at comparable N. No nonconvex or growing-k claim. [Audit A](convex-window-audit-a.md) · [Audit B](convex-window-audit-b.md).
