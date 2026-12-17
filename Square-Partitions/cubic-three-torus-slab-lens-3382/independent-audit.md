# Independent internal audit: cubic three-torus slab lens

**Date:** 2026-12-17 UTC  
**Text audited:** *The slab lens for one small chamber on the cubic three-torus*  
**SHA-256 (UTF-8):** `2ef93c9e030f41c61f3f05e6290cee30637f4bfe5943252923cef689df109473`  
**Verdict:** PASS for the stated strict slab window, conditional on the cited single-chamber theorem. This is a separate AI mathematical check, not external peer review, verification in a proof assistant, or a claim of priority.

## Reconstruction

1. **Wulff constant.** The two unit-radius spherical caps have height \(1/2\), giving \(|K|=5\pi/12\). At scale \(r\) the excess interface is \(2\pi r^2-3\pi r^2/4=3|K|r^2\). Both support bounds follow from the defining balls. [Neumayer, §1.1](https://www.math.cmu.edu/~rneumaye/StrongFormWulff%20final.pdf) gives the Euclidean inequality and equality for the general convex, positive, homogeneous surface tension used here; no strict smoothness of the lens is needed.
2. **Torus localization, (2)–(3).** Each of the three plane families cuts expected trace area \(Nw\); regular translations with total trace at most \(6Nw\) exist, so doubling the cuts costs at most \(12Nw\). In the low-energy case and with \(N=8\), (3) implies
   \[
    \max_i w_i/w\ \ge\ (1+96w^{1/3}/\sigma)^{-3}.
   \]
   The selected cube has circumradius \(\sqrt3/16<1/8\). The inner-ball Euclidean inequality and outer one-cube bound yield
   \[
    2(-z')\ge \sigma z^{2/3}
    [1-(z/w)^{1/3}-12 z^{1/3}/\sigma].
   \]
   The bracket is uniformly at least \(1/2\) for small \(w\). If \(z\) stays positive throughout, \(z^{1/3}\) drops at speed at least \(\sigma/12\), impossible over an interval of length \(1/8\) since its initial value tends to zero. Thus the equality analysis really reduces to Euclidean Wulff, not an asymptotic estimate.
3. **Trace estimate (4).** At zero essential infimum the variation via points tending to zero suffices. For \(m>0\) the signed remainders \(\lambda_\epsilon+f_\epsilon'\) to the left and \(\lambda_\epsilon-f_\epsilon'\) to the right are nonnegative. The derivative contribution after division by \(\sqrt{f_\epsilon}\) is an exact difference of doubled square roots. The convolution lower bound is \(c(\sqrt f)_\epsilon\), not necessarily \(c\sqrt{f_\epsilon}\); Fatou at Lebesgue points suffices. If \(\lambda(I)\le f(p)+f(q)\), endpoint continuity, no endpoint atoms, and \(f(s)\to m\) give
   \[
       c|I|\le 2\sqrt{f(p)}+2\sqrt{f(q)}-2\sqrt m\le4\sqrt M,
   \]
   the required contradiction.
4. **Projection and cancellation, (5)–(7).** The limiting slab input matches the pinned [single-chamber theorem](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/build/paper.tex), including the complement convention and strict lower endpoint. Localized semicontinuity and equality of total masses force vanishing interior variation. The \(1/2\) jump on either small-chamber face gives the horizontal coefficient \(2-\sqrt3\). Thus both fixed interior intervals satisfy (4) eventually. Each endpoint error is charged once positively by (4) and subtracted once on the arcs between the intervals. At equality, strictness in (4) forces both extreme essential values, hence variation at least two on the circle.
5. **Rigidity.** Equality in vertical variation forces the ordinary interface normal to be vertical. Connectedness of a two-torus minus an embedded disk makes each exterior section single-labeled almost everywhere. For a lens section of area \(s(t)\), the sign of \(u\) is two-valued BV because \(1-s\) is Lipschitz and bounded away from zero. Jumps cost more than \(1/2\) each, and their count is positive and even, so precisely two occur. If both were strictly inside the lens-height interval, one sign could not attain its essential extremum. Hence one jump has \(s=0\); the smooth variation \(\frac12\int |s'|=\max s\) forces the other to the unique maximum. This fixes the widths and geometry.

The result addresses [Carrión-Álvarez, Corneli, Walsh and Beheshti, Conjecture 3.4](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf) on compact subsets of the strict slab regime. The argument neither classifies the tube–slab boundary at \(1/\pi\) nor supplies an explicit \(v_0(\eta)\). The underlying single-volume classification was checked for applicability, not re-proved here.
