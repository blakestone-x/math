# Independent check: planar carry probabilities for convex tiles

**Date:** December 17, 2026. **Result:** PASS for Theorems 1 and 2 and the attainment example.  
**Text audited:** *The sharp planar no-carry bound for convex tiles and almost lattice-convex digits*, SHA-256  
`458e82b10c41c0fb60dd342a904853f2f020d05d61f669a552d52176e4fc5098`.

This is an internal mathematical check, not outside peer review, a formal proof or a claim of priority.

## 1. Tile shape and translation

I checked [Klain's statement of Brunn–Minkowski equality](https://faculty.uml.edu/dklain/Klain-BMI.pdf#page=1). The packing of the half-difference body uses only disjoint interiors: an interior difference can be lengthened slightly and its endpoints then contracted toward a common interior point. Equality of the two areas therefore forces central symmetry. The argument with edge neighbors does not require a face-to-face tiling. A positive-length overlap of two edges of tiles with disjoint interiors puts their supporting interiors on opposite sides; after centering, the neighbor translation belongs to the relative interior of the doubled edge. Half that translation cannot be a lattice point. Two edge pairs giving the same parity class would give a nonzero lattice midpoint in the interior of the doubled polygon. Distinct relative-interior edges cannot both lie in a common proper supporting face. This proves the three-pair bound.

The four-dimensional midpoint argument works also when a translated overlap body is empty or lower dimensional, since that has probability zero. At a maximum both opposite overlap bodies are full dimensional, homothetic with the same volume, and hence translates. The midpoint body is a translate of either and must equal the centered body by inclusion and volume. The two coordinate projections of the latter fill the entire tile. Their translates cannot be proper subsets of it, forcing both translation components to vanish. The slices with one input zero then force the original tile center to be zero.

## 2. Independent integral check

In the notation of §3 of the theorem put \(r=2u,\ s=2v\), \(p=x+z,\ q=y+z\).
The first sector is the triangle \(r,s\ge0,\ r+s\le x+y\), clipped by \(r\le q,\ s\le p\). Direct intersection of the three pairs of translated strips gives
\[
 4g=4D-2pr-2qs+rs+(r-2y)_+^2+(s-2x)_+^2 .
\]
I integrated the positive parts **inside each translated triangle**, independently of the manuscript's correction formula. For lower limits \(A,B\) set \(L=(x+y-A-B)_+\). The quantity \(384\) times the integral in the original coordinates over this triangle is
\[
 12(4D-2pA-2qB+AB)L^2+
 4(A+B-2p-2q)L^3+L^4 +T(A-2y,L)+T(B-2x,L),
\]
where
\[
 T(c,L)=
 \begin{cases}
 12c^2L^2+8cL^3+2L^4,&c\ge0,\\
 2(L+c)_+^4,&c<0.
 \end{cases}
\]
Indeed \(T=24\int_0^L(c+h)_+^2(L-h)\,dh\); the factor 384 includes the coordinate Jacobian \(1/4\) and the factor \(1/4\) from \(4g\).
Evaluate at \((0,0)\) and subtract \((q,0),(0,p)\); the subtracted interiors are disjoint. Sum the three cycles and double. With \(x\ge y\ge z>0\) the resulting numerator, still scaled by 384, is
\[
 8\{27D^2+3z^2[6xy-2(x+y)z+z^2]\}.
\]
Omitting both \(T\)'s throughout subtracts exactly \(8(2x-y-z)(y-z)^3\) from this expression.

I checked both identities in integer arithmetic, including coincident widths. An exact short replay is to use \(z=1,\ y=1+b,\ x=1+b+a\) for all 15 pairs of nonnegative integers \(a+b\le4\). The order fixes all branches: the two corner lengths are the positive parts of \(x-z,y-z\) locally; in a nonempty first corner the shifted positive-part thresholds are \(z-y,-2x\), with the latter unreachable, and the second corner swaps \(x,y\). In the original triangle the two remaining tests are signs of \(x-y,y-x\). The formulas therefore give homogeneous quartics on the ordered cone. At \(z=1\) total degree is at most four in \(a,b\), so the triangular grid suffices by successive univariate interpolation on \(b=0,1,\ldots,4\), dividing out each vanishing line. A redundant integer replay over \(a+b\le150,\ z\in\{1,3,14\},\ y=z+b,\ x=y+a\) passed all 34,428 triples. The final deficit increases strictly with \(x+y\) at fixed \(xy,z>0\). Its equal-pair factorization has \(r^2+6r-3>0\) for \(r\ge1\), leaving equality exactly at three equal strip parameters.

## 3. Moving lattices, omitted points and limiting equality

* Every removed point costs at most \(3b^2\) triples. On any positive-limit subsequence a surviving triple forces the affine lattice through zero. Rank below two meets at most \(b\) residue classes. Congruence modulo \(b\) after lattice reduction pulls back to a difference in \(b\Lambda_b\subset b\mathbb Z^2\), the direction needed for packing. No assumption of uniformly bounded lattice index is needed.
* The area estimate follows from empty lattice triangles and planar Euler counting. A primitive integer linear functional is surjective modulo every \(b\), not just prime \(b\), so its fibers have size exactly \(b\). For the least width \(w\) and largest transverse chord \(l\), the two triangles give \(wl/2\le |P_b|\); integer shear gives \(w\le w/2+2l\). Together with \(w\ge |Y|/b-1\) these control both widths. A surviving triple controls position because the image of one retained point is the difference of two others. Translating the digits would not have preserved the objective.
* In the bounded rescaled box the perimeter and boundary-layer estimates are uniform. Missing lattice sites contribute \(o(1)\) area and \(o(b^4)\) triples even after filling. Packing passes to the limit by convergence in symmetric difference for each lattice translate. The limit has area one, hence tiles. The membership error for \(u+v\) costs \(O(1/b)\) in the bounded pair domain by fixing \(u\) and translating the boundary layer. The continuum integral is unnormalized until the limiting area one is used. Thus the rigidity statement holds for every subsequential limit, not merely for a specially selected one.

Finally, for the hexagonal attainment construction the linear form \(is-jt\) has support value \(\max(|i|,|j|,|i+j|)\) on the displayed hexagon. It is bounded by \((i^2+j^2+(i+j)^2)/2\) for integers. The coordinate determinant has absolute value three and the hexagon has area three, so the resulting cell has covolume one. Arbitrary boundary choices affect only \(O(b)\) sites.

The setting agrees with [Diaconis–Shao–Soundararajan, §7](https://arxiv.org/pdf/1309.0434v1#page=13) and [Shao, §2.3](https://arxiv.org/pdf/1308.2247#page=6). Shao's disk estimate applies without the convex-core condition. The audited improvement is not an unrestricted \(7/12\) upper bound.
