# When descent fails for the quantum anticlique problem

**28 December 2026 · Proposed sharp theorem**

[12-page paper](paper.pdf) · [Source](paper.tex) · [Research handoff](HANDOFF.md) · [Related channel results](../README.md) · [Prior work](reviews/variance-prior.md) · [Proof audit](reviews/variance-audit.md) · [Second review of coexistence](reviews/coexistence-review.md)

## The result

Write $I,A_1,\ldots,A_{D-1}$ for a Hermitian basis of a complex operator system on $\mathbb C^n$. On the Grassmannian of $k$-planes take the sum of squared Frobenius norms of the traceless parts of the compressions of the $A_j$. A zero makes every observable scalar on the plane. When the system is spanned by Kraus products, those planes are exactly the codes correcting the channel.

For $D\ge9,\ k\ge3$ put $h=\lfloor\sqrt D\rfloor$ and define $b$ by this table.

| Case | $b$ |
| --- | --- |
| $k\le h$ | $\lceil(D+k^2)/(2k)\rceil$ |
| $k=h+1$ and $D\le k^2-2$ | $\min(k,\lceil D/h\rceil)$ |
| All others | $\lceil D/h\rceil$ |

* **Above $Dk-b$** every positive stationary point has a direction of negative curvature. A code exists. The negative index is at least $q=\lceil(n-Dk+b)/k\rceil$. Relative to the code space the Grassmannian can be built up to homotopy with cells of dimension at least $q$. This gives path connectivity for $q\ge2$ and simple connectivity for $q\ge3$.
* **Throughout $D(k-1)<n\le Dk-b$** some systems have both a positive local minimum and a regular zero. For $D\ge k^2$ and in the incomplete-test case of the paper the minimum can have a positive definite Hessian. In those cases both features persist under small perturbations. The paper realizes the loss, up to scale, as the sum over all ordered Kraus products of a normalized channel.
* **At or below $D(k-1)$** the familiar block obstruction can preclude codes altogether, subject to $k\le n,\ D\le n^2$.

The improvement in the sufficient dimension grows linearly with $D$ for each fixed $k$. The sharpness is for this second-order criterion. **Weaver's general conjecture** that $n>D(k-1)$ suffices for a code **remains open** in this work.

## Why the proof is different

Once all images of the frame span the ambient space, the simplest direction of descent is lost. Stationarity itself gives linear relations among those images. The [first variation and averaging argument](descent.tex) shows how to turn remaining real or complex degrees of freedom into a family of perturbations with negative average curvature. [Extreme eigenvectors](boundary.tex) handle a dimension transition.

For the [converse](obstruction.tex), the existence of a cancelling random perturbation is a convex feasibility problem. With [suitable traceless tests](constructions.tex), covariance identities force every candidate perturbation to vanish. Separation then selects the previously free blocks of the observables. When the Hessian has zero modes the proof controls the actual loss near the plane. [The coexistence proof](coexistence.tex) restricts the separator to leave room for a perfect code, and [the topology argument](topology.tex) uses the index bound above the threshold.

## An exact test case

For $D=9,k=3$, the proposed theorem guarantees descent from $n=25$. The conjectured threshold for existence is $19$. At $n=24$ the following files specify all eight observables and certify a strict positive local minimum alongside a regular exact code.

1. [example.py](example.py) fixes the Gaussian integer matrices $K_j$ and $B_j^*$. The top block is $K_j/128$. [certificate.txt](certificate.txt) consists of eight groups of 21 rows. Each row lists the 21 real parts followed by the 21 imaginary parts of a row of the bottom block multiplied by 4096.
2. [verify.py](verify.py) uses integer arithmetic for the characteristic polynomial of the scaled quadratic form on the 126-dimensional real tangent space. It also checks rank 64 modulo 65537 for the derivative at the zero. The binary64 calculations prior to integer conversion use Gaussian integers with exact small components. [Output](checks.txt)
3. [An independent check](reviews/audit-cert.py) forms the quadratic coefficient by direct contraction and tests positivity by exact leading principal minors. It uses a different positive scaling. [find.py](find.py) is an optional numerical least-squares search using SciPy. The supplied certificate is sufficient for both verifiers. Copy the files to a scratch directory before running the search to avoid overwriting it.

~~~sh
python3 -B verify.py
python3 -B reviews/audit-cert.py
python3 -B reviews/audit-integers.py
~~~

The integer case scans provide additional bounded diagnostics. The mathematical proof covers the unbounded ranges. The reviews are internal. No worldwide priority determination or external specialist evaluation is implied.
