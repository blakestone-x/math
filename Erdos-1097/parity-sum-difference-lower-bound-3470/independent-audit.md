# Independent review: parity construction for the Katz–Tao exponent

**2026-12-17. PASS, internal mathematical review.** I reviewed the complete proof, SHA-256 `7ac25444c43964fad4a4c9442232b2b971bbc85608acd356c07f4bf272a8c827`. The conclusion is a lower bound \(C_{3b}\ge \log_2\sqrt{12}\) and a corresponding quantitative construction for three-term progressions. It is not a determination of the optimal exponent.

## 1. Source and quantifiers

I checked [Terence Tao's entry 3b](https://teorth.github.io/optimizationproblems/constants/3b.html). The definition uses a maximum of three cardinalities: the first coordinates, second coordinates, and restricted sums. One may replace the ambient sets by the two projections, and integer examples suffice for a lower bound over the reals. The entry's lower-bound table lists the Mosaic Intelligence 13-point certificate at \(1.77898884142069354980\ldots\). An exact comparison already follows from \(3^{12}>2^{19}\), which implies \(\log_2\sqrt{12}>1+19/24>1.77899\). This is a comparison to the listed lower bounds, not a priority finding or reliance on an upper-bound claim.

## 2. Conditioning and collisions

First fix the dimension and the radius. Each parity class, after rescaling, has grid mesh \(1/T\), so its count is \((\theta+o(1))p\). For the pair count the mesh is \(1/(2T)\), hence the multiplier \((2T)^{2d}=4^d p^2\). The boundary of the test region is null: the two individual sphere equations are null by slicing, as is the sum equation after the invertible change \((x,y)\mapsto(x,x+y)\). Since the dimension is fixed the parity-class errors are uniform.

The two random offsets are essential. For a given successful raw pair and **each** linear form there is exactly one allowable ordered offset pair. Thus conditioning on the first two fiber equations preserves the uniform distribution of the entire linear form, even when the inputs are zero, dependent or equal. The third equation follows from addition. For each slot independently considered, every distinct same-parity competitor has a nonzero displacement modulo \(p\): the norm is \(O(p^{1/d})<p\) eventually. Its annihilator occupies precisely a fraction \(1/p\) of all forms. Coincident or dependent collision events do not hurt the upper union bound over the three slots. The retained count therefore has precisely the stated lower expectation asymptotically. There is no exchange of limits in \(d,p\). Bounded integer counts give a finite choice attaining the limiting lower bound: otherwise all choices would lie at most at the largest integer strictly below it.

## 3. Encoding and constants

Equality of two vector differences forces parity equality of the sums, hence equality of the sums by uniqueness in the third fiber. The two ordered pairs then coincide since \(\mathbb Z^d\) has no 2-torsion. The integer code need only be injective on the difference set. Coordinate discrepancies there are strictly smaller than the base in absolute value; reduction followed by exact division strips one coordinate at a time. Additivity keeps each of the other three images bounded by \(2^d\). No claim of injectivity on the whole lattice is necessary.

The cylinder has half-length \(1/d\), orthogonal radius squared \(3/4-1/d-1/d^2\), and lies in both tested balls by the triangle bound on the axial component. The claimed lower comparison with \((3/4)(1-2/d)\) has slack \((d-2)/(2d^2)\). The Gaussian slice inequality has exponent \(-(d-1)t^2/2\). After factoring out \((\sqrt3/2)^d\), the remaining square-root adjustment relative to \(\sqrt{2/(\pi d)}\) is \(2\sqrt{(d-1)/(3d)}\ge1\). The logarithmic estimate and \(4/243\) at \(\theta=2/9\) are correct.

At \(d=2048\), \(e^{-3/2}\sqrt{2/\pi}>1/\sqrt{54}>1/8\). Thus the prefactor is greater than \(4/(243\cdot8\cdot64)=1/31104>2^{-15}\). Also \(3^{1024}=(3^{12})^{85}3^4>2^{1615+6}\), giving \(12^{1024}>2^{3669}\). The strict finite bound follows by subtraction of exponents. This is existential, not an explicit enumeration.

## 4. Progression transfer

The triple \(2v,u+v,2u\) has both steps equal to \(u-v\); reversing it handles a negative sign. There is at most one zero and each positive magnitude accounts for at most two signed values. The resulting set has size at most \(3\cdot2^d\); with the stated floor choice, \(2^d>n/6\). Padding to exactly \(n\) distinct integers and translating preserve the progressions. Thus the lower bound holds for **every sufficiently large** \(n\), not just powers of two. It advances the general extremal question in [Erdős #1097](https://www.erdosproblems.com/history/1097); the special \(O(n^{3/2})\) suggestion was already known to fail.

No formal proof, external peer review, or claim about the best possible upper exponent is implied by this review.
