# Independent audit: sharp stress transfer at triple junctions

**2026-12-17.** Manuscript SHA-256
`cfa207fc655fb4239e6499c4d3c1e76c52c16692f6a51df0d667b0b355a4411b`.

**Verdict:** PASS as an internal analytic check. The estimate permits
arbitrary same-volume finite-perimeter competitors but assumes the
stated regularity and global minimality of the reference.

1. The tubular normal projection has first derivative \(Q\) for the
   displacement \(z\) at the triple locus. Taking the divergence
   row-wise in the quadratic jet gives \(3Az\) and \(Az\) in the
   two terms before subtraction: the rank is two and the normal
   matrix has trace zero. Thus \(DX=A\), with no dependence on
   choosing a global frame of the normal bundle. The skew potential
   makes the flow exactly incompressible. The two-sided cofactor
   expansion and \(P(U)\le P(B)+1\) bound the antisymmetric-in-time
   linear contribution by \(O(\sqrt\delta)\) after taking
   \(|t|\) proportional to \(\sqrt\delta\). At zero deficit the
   linear contribution vanishes by minimality.
2. The restriction of the corrected tensor to the normal two-plane
   is scalar. Hence the three unit normal derivatives \(G(x,N_l)\)
   sum to zero at the triple, even with tangential-normal mixing
   in the tensor. The quadratic Taylor estimate in unit directions
   follows from homogeneity and a bounded Hessian away from zero.
3. Two transverse signed distances control the distance to the
   triple set, so at least two of the three absolute distances are
   comparable from below to \(\rho\). For those indices the sum
   of the orthogonal projectors has a positive lower eigenvalue.
   Thus the inverse in (7) is \(O(1/\rho)\), and its product with
   the vanishing numerator is bounded, with derivative \(O(1/\rho)\)
   almost everywhere off the locus. Multiplied by \(d_l\), the
   corrections have bounded derivative and continuous zero trace
   there. The same reasoning applies to the second-family corrections.
   Orthogonality gives the required slack of order \(d_l\) in the
   first family; it controls the errors in both families. The sums
   vanish, ensuring actual pair differences. The midpoint/average
   assignment for missing labels and subsequent nonnegative smooth
   blending preserve the bounds.
4. Compactly supported Lipschitz Gauss–Green tests include the
   exterior without truncating the competitor. Its mismatch is
   bounded by the sum of the finite-label mismatches. Integrating
   the pointwise defect proves (1), since \(\delta\le\sqrt\delta\)
   on the normalized interval.
5. The trace-free linear deformation preserves all volumes.
   Differentiating the cofactor norm twice gives a strictly positive
   integral bounded below by the integral of \(|L\nu|^2\) for
   invertible \(L\). As \(p'(t)=2K_L(U_t)\) and \(K_L(gB)=0\)
   for every rigid image, one fixed constant tensor gives the
   stated limiting ratio uniformly over alignments.
6. I checked the cited [CLM, Theorem 1.1](https://arxiv.org/pdf/1211.3698#page=2)
   for arbitrary planar competitors. The fixed-volume normalizations in
   [Z, Theorem 1.1](https://arxiv.org/pdf/2612.00655v1#page=1) convert
   to (2) as stated. The higher-dimensional application remains
   conditional on that preprint, whose proof is not audited here.
   With exact agreement of volume density and the given uniform
   metric expansion, comparison against the admissible aligned
   reference gives the claimed quadratic bound by completing the
   square. The full-perimeter and support assumptions are needed.

No external review or formal verification is implied.
