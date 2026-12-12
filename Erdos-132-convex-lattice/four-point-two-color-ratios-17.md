# Four points with two distances: exact squared-ratio necessity

**Lemma.** If four distinct points in the Euclidean plane use at most two positive distances, they in fact use exactly two. After normalizing the smaller squared distance to 1, their larger squared distance \(T>1\) lies in
\[
 \left\{2,\ 3,\ 2+\sqrt3,\ (3+\sqrt5)/2\right\}.
\]
If \(T=2\), those four points form a square. Only necessary ratios are claimed; no classification of all realizations at the other values is needed.

**Proof.** Label the points \(0,1,2,3\) and let \(D_{ij}\) be the squared distance from \(i\) to \(j\). The doubled Gram matrix of the three vectors based at point 0 has entries
\[
  G_{ij}=D_{0i}+D_{0j}-D_{ij}\quad(1\le i,j\le3).
\]
It has rank at most two, so \(\det G=0\). On each of the six unordered pairs choose its squared value 1 or \(T\); these are exactly 64 masks. The [exact checker](verify_four_point_two_color_ratios_17.js) builds all 64 determinants by integer polynomial arithmetic. The all-short and all-long masks give constant and \(T^3\) respectively, up to a nonzero scalar, so neither vanishes for \(T>1\). For the other 62 cases, primitive determinants after removing their nonzero integer factors and choosing the first nonzero coefficient positive are:

| Polynomial | Masks |
|---|---:|
| \(T(3-T)\) | 6 |
| \(1-4T+T^2\) | 12 |
| \(1-3T\) | 4 |
| \(T^2(3-T)\) | 4 |
| \(T^2(2-T)\) | 3 |
| \((T+1)(T^2-3T+1)\) | 12 |
| \(T(1-4T+T^2)\) | 12 |
| \(1-2T\) | 3 |
| \(T(1-3T)\) | 6 |

Their roots greater than 1 are precisely the displayed four candidates. At \(T=2\) the checker finds just the three masks \(12,18,33\) in bit order \(01,02,03,12,13,23\) from least to most significant. In each one the two long edges are disjoint, all four cross edges have square 1, and the long edges have square 2. This is the labeled squared-distance matrix of a unit square, which determines its realization up to a Euclidean isometry. This completes the proof.

Replay with Node.js 18 or later, no input files:

    node verify_four_point_two_color_ratios_17.js
