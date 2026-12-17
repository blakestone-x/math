# Corollary: uniform separation from every axial half-support template

Let \(J\) be any closed interval contained in \([.543,.544]\). There is a \(\delta_J>0\) with the following property. Let \(\mathcal F=(A,B,E)\) be a finite-perimeter partition of the unit cubic three-torus with volumes \((u,u,1-2u)\), \(2u\in J\), and
\[
             P(\mathcal F)\le m(u):=\min\{3,\,4u+\pi/3+\sqrt3/2\}.
\]
Then \(\mathcal F\) is a coordinate Double Slab or a coordinate Cylinder String, or else
\[
          |A\setminus H|+|B\cap H|\ \ge\ \delta_J                    \tag{1}
\]
for **every** coordinate half-period \(H\), including every translation and every coordinate direction. In particular the conclusion applies to global minimizers. The constant is existential, not an explicit numerical estimate.

**Proof.** Assuming no such positive constant exists, choose nonmodel partitions \(\mathcal F_j=(A_j,B_j,E_j)\) satisfying the area bound and half-periods \(H_j\) with misplaced volume tending to zero. After subsequences, \(u_j\to u_\infty\) with \(2u_\infty\in J\), the \(H_j\) have a fixed axis and converge in measure to some half-period \(H\), and the labeled partitions converge in \(L^1\) by BV compactness. Call the limit \(\mathcal F_\infty\). The misplaced volume is zero in the limit: the error in testing by \(H_j\) instead of \(H\) is bounded by the mismatch of the half-periods, and the labels converge in \(L^1\). It follows that \(\mathcal F_\infty\) satisfies the exact half-support condition. Its volumes are the limiting volumes and lower semicontinuity gives
\[
          P(\mathcal F_\infty)\le\liminf_j P(\mathcal F_j)\le m(u_\infty).
\]
The sharp comparison and equality classification in the accompanying half-support theorem therefore make it a coordinate Double Slab or Cylinder String.

In the Double Slab case its minimum width is positive. The basin in [3409, §2] applies directly to the sufficiently near \(\mathcal F_j\), since \(P(\mathcal F_j)\le3\) and that basin does not require the comparison volumes to match the reference volumes. It makes them Double Slabs, a contradiction. In the Cylinder String case let \(C_j\) be the coordinate Cylinder Strings at fractions \((u_j,u_j,1-2u_j)\) with the limiting orientation and location. Their embedded widths are \(x_j=2u_j-(\pi/3-\sqrt3/2)/2\), in a compact subinterval of the embedded widths \(0<x<\sqrt3/2\), and their axial period is 1, strictly below the critical period at each width. They converge to the limit in mismatch. The uniform basin in [3475, (2)] thus gives
\[
       P(\mathcal F_j)\ge P(C_j)+c\,d(\mathcal F_j,\mathcal O_j)^2.
\]
But the assumed upper bound is \(m(u_j)\le P(C_j)\), so \(\mathcal F_j\) must be in the translation orbit \(\mathcal O_j\). This is the other contradiction. The compactness argument proves (1) uniformly over \(J\) and over all templates. \(\square\)

This separates any genuinely new competitor at or below the two model scores from the entire class of axial half-support templates, not merely from the two model orbits. It does not show such an interleaving competitor exists, or exclude one.

**Exact dependencies.** Accompanying half-support theorem SHA-256 `f98d02cd40e3d16c5f6dc2df492b71e8046aef3f7f99f09ab336f568d982bd0d`, comparison and equality only. [3409](https://github.com/blakestone-x/math/blob/a164ad28b801cb4a02a254321af95ccfebba8655/Square-Partitions/cubic-double-slab-coexistence-3409/theorem.md), §2. [3475](https://github.com/blakestone-x/math/blob/8f67b4041cd18d8e50c080a82ae706f99de94a4d/Square-Partitions/cylinder-string-critical-period-and-morse-index-3475/theorem.md), (1)–(2), SHA-256 `88c0265a2eed8a62f2d9e809148fcdbad030b3f03dc7807b0a6871ef219298ef`.
