# A dimension-free mixed-integer centerpoint bound with one integer coordinate

Internally audited proof, 28 December 2026; independent peer review pending. This addresses the one-integer-coordinate case of the weaker question raised by Cheng–Kerger (arXiv:2612.36253v1), not the full weaker conjecture or Oertel's original sharp conjecture.

## Statement

Let d≥1 and C be any compact convex body in R×R^d. Let S=C∩(Z×R^d) and suppose its mixed-integer volume M=Σ_{i∈Z} vol_d(C_i) is positive, where C_i={y:(i,y)∈C}. Write Γ_d=(d/(d+1))^d, θ_d=1−Γ_d, and G(θ)=1−θ+θ log θ for 0<θ<1. There is (z,x)∈S such that every closed halfspace H containing (z,x) satisfies

  vol_mixed(H∩S) ≥ (1/2)G(θ_d) M ≥ (1/2)G(1−1/e) M.

The last constant is strictly positive and independent of d. It is approximately 0.039; no assertion that it is optimal for convex bodies. Specifically, take z any weighted median of positive-volume fibers with positive volume itself, and x the centroid of its d-dimensional fiber.

## Proof

First establish an exact one-sided clipping inequality for arbitrary finite log-concave sequences having interval support and w_0>0. For 0<θ<1,

 Σ_{j≥0}(w_j−θw_0)_+ ≥ G(θ) Σ_{j≥0}w_j.                     (1)

Normalize w_0=1. Suppose the strictly positive support ends at J≥0. If some positive term is ≤θ, interpolate log w_j piecewise linearly over [0,J]; choose the first crossing t_0>0 of log θ. If no positive term is ≤θ, append a term ε>0 sufficiently small (so its ratio to the last term is less than the previous ratio, when a previous ratio exists), then an infinite geometric tail with that same ratio. The added mass tends to zero as ε↓0, and now the first crossing exists. A term equal to θ at the terminal index is covered by the first case. Concavity of the interpolation gives w_j≥a^j for integer j≤t_0 and w_j≤a^j for j≥t_0, where a=θ^(1/t_0)∈(0,1). Zero terms beyond the support obey the latter inequality. Indeed the secant from the origin to (t_0,log θ) lies below the log function to its left, and its linear continuation above the log function to its right.

The function ψ(v)=(v−θ)_+−G(θ)v is increasing on [θ,∞), decreasing on [0,θ], because 0<G(θ)<1. Hence ψ(w_j)≥ψ(a^j) termwise. For I geometric on {0,1,...} with P(I=j)=(1−a)a^j, the geometric sequence ratio is

 (1−a) Σ(a^j−θ)_+ = E(1−θ/a^I)_+.

Represent I=floor(E/(−log a)) where E has unit exponential distribution. Since a^I≥exp(−E), this expectation is at least

 E(1−θ exp(E))_+=∫_0^{−logθ}(e^(−u)−θ)du = G(θ).

Thus Σψ(a^j)≥0, proving (1), including by the limiting argument cases without crossing. All sums absolutely converge. The constant is optimal in (1) as a↑1: the expectation tends to G(θ) by dominated convergence, and finite truncation approximates each geometric ratio. This auxiliary sharpness makes no claim about attainable convex-body depth.

Now let w_i=vol_d(C_i). Brunn–Minkowski shows that the positive support is an interval of integers and that w_i^(1/d) is concave on that support. In particular w is log-concave there (arithmetic mean at least geometric). Pick a weighted median z with w_z>0, so Σ_{i≤z}w_i≥M/2 and Σ_{i≥z}w_i≥M/2. Such a z exists by crossing half the total cumulative sum on the finite positive support. The centroid x of C_z lies in C_z.

For any closed halfspace H containing (z,x), set b_i=vol_d({y:(i,y)∈C∩H^c}), with open complementary halfspace. By Grünbaum's centroid inequality, b_z≤θ_d w_z; this also holds when the halfspace contains all of C_z. The convex (not necessarily closed) set C∩H^c has positive-volume fibers satisfying Brunn–Minkowski exactly as in the closed case (the theorem applies to bounded measurable convex sets). Suppose there were i<z<j with b_i>b_z and b_j>b_z. The convex combination of their fibers lies in the z fiber, and BM gives b_z^(1/d)≥((j−z)b_i^(1/d)+(z−i)b_j^(1/d))/(j−i)>b_z^(1/d), a contradiction. This argument also handles b_z=0. Consequently one entire integer half-line from z (including z) has b_i≤b_z. On that half-line,

 vol_d(H∩C_i) = w_i−b_i ≥ (w_i−θ_d w_z)_+.

This is an exact measure identity even when H has vertical boundary, because H and H^c form a partition. Apply (1) to the one-sided log-concave sequence starting at z. The chosen half-line carries at least M/2 by median choice, yielding the theorem. Finally Γ_d≥1/e and G′(θ)=log θ<0, so the uniform bound follows. Positive M is essential for normalization; if M=0 and S is nonempty any mixed point vacuously has the asserted zero depth.

## Primary-source alignment and priority

Cheng–Kerger, "A counterexample to Oertel’s conjecture on mixed-integer centerpoints", arXiv:2612.36253v1 (22 Dec 2026), https://arxiv.org/html/2612.36253v1, introduction, asks whether a universal c>0 gives a bound c 2^(−n) after disproving the stronger prediction. Our one-integer statement gives c=G(1−1/e) in this normalization. It does not establish the exact factor Γ_d, nor any result for n≥2. For n=1, d≤2 existing results may be stronger.

Prior Basu–Oertel, "Centerpoints: A Link between Optimization and Convex Geometry", SIAM J. Optim. 27 (2017), author PDF https://www.ams.jhu.edu/~abasu9/papers/final-centerpoints.pdf, proves general mixed Helly bound and lattice-width results; its arguments and source conjecture receive full credit. Cristi–Salas arXiv:2411.11864 and Cheng–Basu arXiv:2603.00286v1 improve width thresholds; the latter https://arxiv.org/html/2603.00286v1 also proves no sublinear total-dimensional inradius threshold can guarantee a constant absolutely uniformly when both n,d grow. This is not a counterexample to the present n=1 theorem. Cheng–Basu arXiv:2609.32953v1 proves exact original bound in n=1,d=2 for exactly three positive-volume fibers; its open discussion treats larger classes. No assumption on width or number of fibers here. Transoperability Art Center recent "Dimension Frontiers for Counterexamples to Oertel's Mixed-Integer Centerpoint Conjecture", https://www.transoperability.com/research/1203/, extends high-n counterexamples; does not settle this weak low-n question in its abstract.

Priority gates: live repository exact source IDs 2612.36253 and 2609.32953 and mixed-integer median terminology yielded no matching existing result; focused searches for single integer coordinate, dimension-free fiber depth, weighted median, log-concave clipping, Oertel concentration returned the above source family and width-threshold papers, not a direct version of this theorem. Priority remains provisional pending further independent screening. The proof uses standard prior Grünbaum and Brunn–Minkowski explicitly; the elementary clipping inequality and its median application are the candidate contribution. No first-solve claim for original Oertel conjecture.
