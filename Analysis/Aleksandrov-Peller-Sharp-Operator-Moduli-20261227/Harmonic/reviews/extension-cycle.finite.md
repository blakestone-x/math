# Sharp global extension from n planar data sites

I obtain the following quantitative theorem. It gives the sharp logarithm for the full extension, uniformly in the geometry of the finite set. It does not by itself settle the AP extension question with the OL seminorm on the right.

**Theorem.** Every n-point subset E of the plane admits a linear extension operator W to smooth functions on the whole plane such that
\[
     \|Wf\|_{\rm Lip}\le C\|f\|_{\rm Lip(E)},\qquad
     \|Wf\|_{\rm OL}\le C\log(2+n)\|f\|_{\rm Lip(E)}.
\]
The extension can be made constant outside a large disk and locally constant at each site. By the finite lower bound in the Plane manuscript, the order of the second estimate is sharp on **each** E. The constants do not depend on the diameter divided by the smallest distance.

## 1. A multiplier lemma on finitely many labels

Let X(x),Y(y) be lists of real vectors in fixed finite dimension d≥2, each taking at most M distinct values, repetitions arbitrary. Put V=X(x)−Y(y). Let p(x),q(y) be arbitrary auxiliary parameters in fixed compact boxes. For fixed smooth Φ on the unit sphere times a neighborhood of the boxes, the Schur norm of
\[
    \Phi(V/|V|,p(x),q(y))\quad (0\text{ if }V=0)
\]
is at most C_Φ log(2+M).

First take no auxiliary parameters. Caspers–Sukochev–Zanin, *Weak type operator Lipschitz and commutator estimates for commuting tuples*, Ann. Inst. Fourier 68 (2018), [Theorem 2.3](https://arxiv.org/abs/1703.03089), yields a uniform weak (1,1) estimate for the Schur multiplication map with any smooth degree-zero homogeneous symbol, zero at 0. Explicitly apply their torus multiplier with the fixed coefficient algebra B(ℓ²) to the finite matrix conjugated by the diagonal characters of the list X ⊔ Y for integer points. Its Fourier coefficients at each difference are multiplied by the stated symbol, and the input and output have exactly their matrix singular values in the normalized torus product. Take the upper right corner. Rational lists follow by scaling, and real lists by approximating the distinct points while preserving equalities. A rank-one matrix maps to rank at most M, by grouping the rows with equal labels. Sum the weak singular value bound through M and dualize rank-one testing to get the asserted operator bound.

The resulting norm bound is uniform over Φ in a bounded set of a suitable finite C^k norm. Indeed the collection of scalar tests of the symbols, divided by log(2+M), over all finite lists, all operator contractions and unit input/output vectors, is a pointwise bounded family of continuous linear functionals on the Fréchet space C^∞ of the sphere. Apply uniform boundedness. Multiply the parameterized Φ by a smooth cutoff and periodically expand in just p,q. Its Fourier coefficients decrease rapidly in that finite C^k norm. Each phase separates and the bounds sum. This proves the lemma.

## 2. Construction

Assume n≥2 and normalize real data to be 1-Lipschitz. Complex data follow by components with the same operator. Write d(x)=dist(x,E). Declare an integer k active if some nonzero intersite distance lies between 2^{k−12} and 2^{k+12}. Also declare all intervening gaps of fewer than 8 integer levels active. The active set has O(n²) elements. The maximal remaining consecutive ranges of levels give quiet bands a≤d(x)<b, with a,b powers of two or 0,∞ at the ends. Include E in the bottom band. Finite endpoints satisfy b/a≥256. Within such a band all intersite distances are either at most a/100 or at least 100b. For the bottom this means singleton clusters, for the top just one cluster. Indeed the intervals of prohibited distances overlap across consecutive levels. The relation of having distance at most a/100 is transitive by this gap. Choose one representative c of each cluster.

Take the ordinary smooth Whitney extension, assigning a nearest site to each Whitney cube and using a smooth subordinate partition, with cube diameter less than one hundredth the distance to E. It has derivatives of order j≥1 bounded by C_j d^{1−j} and differs from the value at any nearest point by at most C d. This follows by subtracting that nearest value in the differentiated partition, where all contributing sites are within C d. On quiet bands we want the extension G to be **exactly** f(c) for the nearest cluster representative c. This can be arranged as follows. For each band and representative multiply the change from Whitney to f(c) by a radial smooth cutoff about c equal to 1 on a≤|x−c|≤2b, zero outside a/2<|x−c|<4b, omitting the irrelevant end condition when a=0 or b=∞. Distinct components of one band are disjoint. Distinct quiet bands are separated by at least 24 active levels, since each intervening active component contains a full original 25-level interval. Cutoff supports thus are disjoint across bands as well, using d(x) between |x−c|−a/100 and |x−c| there and separation from other clusters. The top cutoff has no other clusters. The changes preserve all derivative estimates, the nearest-value bound, and the values on E. The function is smooth even at E and globally Lipschitz by its bounded derivative. It depends linearly on the data.

Associate to each active point x at level k a nearest site c_x and r_x=2^k. To each quiet point use its cluster representative c_x and r_x=b, temporarily excluding the top band. Put
\[
   x=c_x+r_x u_x,\qquad G(x)=f(c_x)+r_x t_x .
\]
The parameters u,t are bounded by absolute constants. In the quiet bands t_x=0. The total number of distinct labels (c_x,r_x) is O(n³).

## 3. Local pairs

Use a smooth scalar multiplier N supported on pairs of comparable positive distance to E and with |x−y| at most a small constant times that distance. Arrange N=1 whenever |x−y|<c max(d(x),d(y)) for a sufficiently small absolute c, except if both distances vanish. For example, for 2^k≤d(x)<2^{k+1}, use η((x−y)/2^k) with η smooth, equal to 1 on the ball of radius 1/100 and supported in the ball of radius 1/50. At d(x)=0 use N=0. By the 1-Lipschitz property of d, one may insert the restriction to y-levels k−1,k,k+1. Each fixed offset is a direct sum of disjoint row and column blocks and each block is bounded by the Fourier norm of η. Thus N and 1−N have bounded Schur norms.

For N times the desired difference use the actual pair of real gradient kernels, namely the integrals of the two derivatives along the segment. They are uniformly Schur bounded after multiplication by N. Split each x-level further into cubes of side 2^k/100; y belongs to one of boundedly many neighboring cubes. For fixed offset these again form disjoint blocks. Each relevant pair of cubes has its joining segments a fixed multiple of 2^k away from E, including in a small enlargement, by the small support of η. After rescaling the Whitney derivative estimates give uniform smooth bounds for the local kernels. Smooth compact cutoffs and the absolutely summable Fourier series on an enlarged box give the asserted Schur estimate. This argument needs two coordinates near the true diagonal, so no assertion is made about a complex divided difference there.

## 4. Remaining pairs

It suffices to realize the complex quotient
\[
       (G(x)-G(y))/(x-y)
\]
by a Schur kernel of norm C log(2+n) on the support of 1−N, allowing harmless arbitrary diagonal values. Multiply by 1−N at the end. Here |x−y|≥c max(d(x),d(y)). All occurrences of a reciprocal below can be smoothly set to zero near a zero denominator using a cutoff in the ratio of its modulus to the length of the label difference V. This makes a smooth symbol on the sphere. We give lower bounds only where exact evaluation is required.

First suppose neither point belongs to the top band. Call x *outer relative to y* if x is quiet with finite a>0 and
\[
      |c_x-c_y|\le a/100,\qquad r_y\le a .
\]
This name refers to x having the larger distance to the cluster. There is a smooth angular test for the complementary cases: for quiet x with r_x=b, put
\[
      L_x=\sqrt{|c_x-c_y|^2+r_y^2}.
\]
Then L_x/b is at most 2a/b in the displayed case and at least 1 otherwise. Indeed the intersite distances avoid the gap, and there is no allowed r_y strictly between a and b. For the bottom band only the second possibility occurs. These tests are homogeneous smooth cutoffs in (c_x−c_y,r_x,r_y), on the region under consideration. They can be implemented globally as smooth functions of L_x²/(L_x²+b²), since the extra coordinate f(c_x)−f(c_y) has modulus bounded by |c_x−c_y|. Use a smooth cutoff excluding the unused region where all spatial coordinates are small relative to that extra coordinate. Split off active/quiet row and column flags, which are just rectangles. Both orientations cannot be outer simultaneously.

When neither endpoint is outer, take the high-scale formula with label difference
\[
 V=(c_x-c_y,r_x,r_y,f(c_x)-f(c_y)),\qquad
    \frac{f(c_x)-f(c_y)+r_x t_x-r_y t_y}{c_x-c_y+r_x u_x-r_y u_y}.
\]
It is a difference of two finite lists by placing the scalar r coordinates in disjoint slots, with the appropriate sign. Multiply by the two complementary angular tests within the same smooth symbol. Except when both points are quiet in the same band and cluster, the denominator has modulus at least c'|V|. To see this take the endpoint with larger r. If active, its d is at least r. If quiet and centers differ by at least 100r, the bound is immediate. Otherwise the absence of an outer endpoint forces equality of the two r's. The other endpoint either is active with d≥r or belongs to that same quiet band and cluster. In the exceptional case the numerator vanishes identically and any reciprocal cutoff gives the correct zero. Since |f(c_x)-f(c_y)|≤|c_x-c_y| and the offsets are bounded, these estimates control the full label difference. The lemma in §1 gives the desired bound.

For outer x use a **second label** with radius a in place of b. Now set λ_x=a/(x−c_x), so |λ_x|≤1. Use
\[
 V=(c_x-c_y,a,r_y,f(c_x)-f(c_y)),\qquad
   \frac{\lambda_x(f(c_x)-f(c_y)-r_y t_y)}
        {a+\lambda_x(c_x-c_y-r_y u_y)} .
\]
The outer condition is now equivalent to L_x/a≤2, with L_x/a≥100 otherwise. A smooth angular cutoff within this symbol selects it exactly. Its denominator is λ_x(x−y), of modulus at least c a/(1+1/100) since d(x)≥a and |x−c_x|≤d(x)+a/100. On the outer part |V|≤C a. The symbol lemma therefore applies. Use the reversed quotient for outer y.

Finally, points of the top band all have the same function value. When just x is in that band, apply the second-label formula without a selector. The unique cluster contains every site, and all other r_y are at most the finite lower endpoint a of the top band. The reverse orientation is identical. All symbols involve O(n³) distinct labels, with a fixed number of formulas and fixed-dimensional parameter boxes. Summing their bounds and restoring the near part proves the theorem.

This also gives the same growth for vector-valued Euclidean input in any fixed dimension by replacing the far quotient with its real components along (x−y)/|x−y|². In the low formula one can invert x−c_x in the sphere instead of using complex division. The planar result above suffices for the question at hand.
