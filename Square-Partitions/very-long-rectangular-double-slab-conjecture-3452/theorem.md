# The very-long-three-torus Double Slab conjecture, with sharp order of the exception set

## Theorem

Let \(T=(\mathbb R/\ell_1\mathbb Z)\times(\mathbb R/\ell_2\mathbb Z)\times(\mathbb R/h\mathbb Z)\) be an orthogonal rectangular three-torus, with \(0<\ell_1\le\ell_2\le h\). Set \(B=\ell_1\ell_2\), \(V=Bh\). Count each interface once. Write \(I(a,b,c)\) for the least total area of a three-label partition with positive volumes \(a+b+c=V\). The Double Slab consists of three consecutive axial slabs perpendicular to a longest coordinate axis, and has area \(3B\).

Put
\[
          b_0=\frac{\ell_1\ell_2^2}{\pi},\qquad
          D=\frac{2\pi}{3}-\frac{\sqrt3}{2},\qquad
          a_0=\frac{\ell_1\ell_2^2}{4D}.
\]
If \(\min(a,b,c)\ge b_0\), then \(I=3B\), and every minimizer is a Double Slab perpendicular to one of the longest coordinate directions. This includes transition volumes and all ties among longest periods.

Let \(\theta_h\) be the fraction, in normalized Lebesgue area on the volume-fraction simplex, where the Double Slab is strictly suboptimal. Then
\[
 \boxed{\quad
 \frac{6a_0}{V}-\frac{15a_0^2}{V^2}
       \ \le\ \theta_h\
       \le\ \frac{6b_0}{V}-\frac{9b_0^2}{V^2}.
 \quad}                                                               \tag{1}
\]
In particular the order \(\ell_2/h\) is sharp; the two displayed constants need not coincide. The guaranteed closed triangle of unique slab geometry has relative simplex area \((1-3\ell_2/(\pi h))^2\), and the same order bound applies if the exceptional set also counts coexistence with another geometry.

For the periods \((\epsilon,\epsilon,\epsilon^{-2})\) in Carrión Álvarez–Corneli–Walsh–Beheshti [C, Conjecture 5.1], this proves that the Double Slab is optimal for most volumes, in the precise sense that the normalized area fraction tends to one. The exceptional fraction is of order \(\epsilon^3\). In particular every fixed interior fraction triple eventually has only Double Slab minimizers. No claim is made for skew tori or for the exact infinite-product equal-mass cutoff.

## 1. Scalar rectangular perimeter bound and strict plateau rigidity

For a set \(F\subset T\) of finite perimeter, put \(w=\min(|F|,V-|F|)\). The relative rectangular-box profile [DLL, Theorem 1.2] gives
\[
  P(F)\ \ge\
   \min\{(36\pi)^{1/3}w^{2/3},\ 2\sqrt{\pi\ell_1 w},\ 2B\}.            \tag{2}
\]
For clarity, complement \(F\) first if needed, then in each successive coordinate bisect its current mass by a pair of opposite coordinate planes. Such a translation exists by continuity of the mass in a moving half-period and the complementary position obtained by translating a half-period. Retain the open half of no larger relative perimeter; the relative perimeters of the two open halves sum to at most the previous perimeter since the cuts themselves are discarded. This works even when a chosen cut carries perimeter; no genericity of the exact bisection is needed. After three cuts the retained set is in a rectangular box of half-period lengths, of mass \(w/8\) and relative perimeter at most the original one divided by eight. Multiplying the lower profile of [DLL] by eight gives (2), without assuming its equality cases transfer through bisection.

When \(w\ge b_0\), the tube term is at least \(2B\); the ball term is strictly larger even at \(b_0\), since the cube of its ratio to \(2B\) is \((9/(2\pi))(\ell_2/\ell_1)>1\). Thus the scalar profile equals \(2B\) there by the slab competitor. If \(w>b_0\), every scalar equality set is a coordinate slab perpendicular to a longest period. Here is a proof independent of equality in the bisection. The scalar isoperimetric boundary is smooth in dimension three by usual finite-perimeter isoperimetric regularity. Since the minimum is locally constant in the volume, this equality set locally minimizes area also under unconstrained small ambient variations. Its mean curvature vanishes and the constant-normal-speed second variation in the flat metric is \(-\int|\mathrm{II}|^2\). Thus every compact boundary component is totally geodesic.

Each such embedded flat torus is a fiber of a primitive integral character with normal
\[
              q=(k_1/\ell_1,k_2/\ell_2,k_3/h),\qquad
                    k\in\mathbb Z^3,\quad \gcd(k_1,k_2,k_3)=1.
\]
Indeed a lift is a complete affine plane, and compactness makes its stabilizing lattice have rank two; the primitive character gives its connected embedded image. Its area is \(V|q|\), by the coarea formula for that character, so at least \(B\), with equality only for signed coordinate directions of period \(h\). Distinct nonparallel character fibers intersect (the two-character torus homomorphism is onto), so the boundary tori are parallel. A single primitive fiber cannot bound a nontrivial region, as its complement is connected. Total perimeter \(2B\) therefore forces exactly two parallel fibers of a longest coordinate direction; the region is the slab between them on one of the two sides. This proves scalar strict-plateau rigidity.

## 2. Whole closed slab triangle, including its corners

For three positive masses at least \(b_0\), each scalar reduced mass is at least \(b_0\). Summing (2) for the three labels and dividing by two gives the sharp \(P\ge3B\). Equality requires perimeter \(2B\) for each label. At least the largest label has strict reduced mass greater than \(b_0\): indeed \(V\ge\ell_1\ell_2^2=\pi b_0>3b_0\), and its complement has mass at least \(2b_0\). This label is a scalar equality slab by the preceding argument.

Choose its axis as the axial coordinate; if there was a tie of periods, the remaining two lengths are still \(\ell_1,\ell_2\) after ordering. The complement of this slab is a product interval of width \((a+b)/B\), where \(a,b\) are the other two chamber masses. Their relative interface has area \(B\), since the largest label accounts for exactly \(2B\) of the total. Reflect chamber \(A\) across one endpoint of the interval and periodically identify the other matching endpoints to obtain a set on the rectangular torus with axial period \(L=2(a+b)/B\). All reflected traces match, so the new set has perimeter \(2B\) and volume \(2a\). Its reduced mass \(2\min(a,b)\) is at least \(2b_0>b_0\), while \(L\ge4\ell_2/\pi>\ell_2\). The scalar strict-plateau classification therefore makes it a slab perpendicular to the reflected axis. Its interval on the axial circle is invariant under reflection about the two marked ends, so its center is one of the two reflection fixed points. Restricting it to the original interval gives an end slab; the other label occupies the complementary end slab. This proves the full three-label rigidity even at simultaneous scalar ties.

The guaranteed triangle is the affine image of the whole volume simplex given by adding \(b_0/V\) to each fraction and rescaling the free fractions by \(1-3b_0/V\). Its relative area is the square of this factor. Its complement gives the upper bound in (1).

## 3. A wrapped lens gives the lower bound

Fix a designated small chamber with \(0<a<a_0\), and let \(b,c\ge a_0\). Begin with two axial slabs of widths \((b+a/2)/B,(c+a/2)/B\), whose two interfaces have total area \(2B\). Replace a strip of one interface by a symmetric two-dimensional lens extruded through the horizontal circle of length \(\ell_1\). In the \((y,z)\) plane, where \(y\) has period \(\ell_2\), the lens of radius \(r=\sqrt{a/(\ell_1D)}\) has two circular caps of central angle \(2\pi/3\), common chord length \(\sqrt3\,r\) on the interface, and axial half-height \(r/2\). Its planar area is \(D r^2\): each circular segment has area \(\frac12r^2(2\pi/3-\sin(2\pi/3))\). Each cap removes half the lens volume from a different bulk slab. Thus the final areas enclose precisely \(a,b,c\). No wrap or contact with the other initial interface occurs: \(r<\ell_2/(2D)\), where \(2D>\sqrt3\), and \(r/2<a_0/B\le\min((b+a/2)/B,(c+a/2)/B)\).

The two arcs replace the common chord and add length \(2Dr\) in the planar section. The total area is consequently
\[
                    2B+2\ell_1 D r<3B .
\]
This is an explicit competitor, not an asserted classification or a claim of its optimality. It establishes deficiency throughout each such labeled strip.

The three small-label strips are disjoint. In coordinates \((a,b)\) for one strip with \(c=V-a-b\), its ordinary area is
\[
               \int_0^{a_0}(V-2a_0-a)\,da
                     = a_0 V-\tfrac52 a_0^2 ,
\]
since \(3a_0<V\) (indeed \(4D>3\) and \(h\ge\ell_2\)). Dividing three times this area by the whole coordinate-triangle area \(V^2/2\) proves the lower bound in (1); affine normalization or the induced Euclidean area on the simplex gives the same fraction. This proves the claimed sharp order and the stated interpretation of [C, Conjecture 5.1].

## References

- [C] M. Carrión Álvarez, J. Corneli, G. Walsh and S. Beheshti, [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf), *Experimental Mathematics* 12 (2003), 79–89, published Conjecture 5.1. The original specifies periods \((\epsilon,\epsilon,\epsilon^{-2})\).
- [DLL] B. Deng, J. Li and Y. Liu, [Relative isoperimetry in three-dimensional rectangular boxes](https://arxiv.org/pdf/2610.08644v3), Theorem 1.2, exact scalar input. Standard isoperimetric regularity and the flat-torus constant-speed second variation are also used in the strict plateau equality argument.
- For the separate fixed-physical-volume problem, see [Exact long-period cluster stabilization](https://github.com/blakestone-x/math/blob/a64527e210be5aefc8cc8f0a7a156d164e070f55/Square-Partitions/exact-long-period-cluster-stabilization-3435/theorem.md), §5. The scalar bound and rigidity proof above generalize the comparison there. Its limiting symmetric cutoff is a different question from the proportion of the entire simplex treated here.

Primary problem statement and scalar reference checked December 17, 2026. The rate is an order statement, not a leading-coefficient identification. No claim of formal verification or external peer review is made.
