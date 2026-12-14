# Independent referee check of 2493, frozen V1

**Verdict: PASS.** I did not supply the new rank-eight proof or checker.
This is an internal computational and analytic referee test, not external peer review.
The scope is the rational dimension of squared distances in a hypothetical
failure at 19 points. It does not exclude lower dimensions.

I checked the following exact SHA-256 digests and ran the original verifier
unchanged in a clean Python process, matching its transcript byte for byte.

~~~text
pins {'theorem.md': '7ef051ddb15a22badf1de46c8eea5cf7b5e1fff1351ba25772043447de848053', 'verify.py': 'ed9c0cf7272dd28dfd5f4e435e98353ceb919b9e1ec2e76d66b189e4119c41ca', 'replay.txt': 'b94b6badc34fd4c1a9ea01e0c91a04c73d1eeb96addbc24c456ff575519c7db4'}
sorted payload 50f983b3cb99e4fe56185652bc6f0a9d8594fab49f984af3df63d868ea583a8d
~~~

## Mathematical reconstruction

* The diameter-forest implication of 2199 and the failure of (A) of
  2488 hold for this population. Counting gives nine labels at
  dimension eight, with a single relation of nonzero sum. Comparison
  at equal coefficient sum is then an identity in nine coordinates.
  In particular (2) is an identity on rational affine dependencies,
  before extending to the real span; the coordinate sums are $-w$.
* For any dependency on at most five sites, a nonzero external list
  forces two circles from opposite weight classes, hence at most
  $2\lfloor 25/4\rfloor=12$ outsiders. A zero list requires triples
  for odd support. On four sites at most two isolated intersections
  plus one line would still require thirteen collinear outsiders.
  Two reflection pairings have product a nontrivial half-turn
  (a direct isometry whose square fixes distinct points). The two
  axes are perpendicular, giving a rectangle. On those axes, the
  four-label sum identity checks directly; each opposite-corner pair
  contributes distinct values for a fixed noncentral axis point.
  Hence each occupied axis has at most four noncentral sites if both
  are used, much too few.
* For radial power $j$, the lower moments kill every term except the
  terms of degrees $j,j$, with coefficients $(-1)^j\binom ju^2$.
  The first nonzero weighted power gives injectivity on the real
  span of $W$. At order two this pins the leading quadratic by the
  injective trace map $B\mapsto2\operatorname{tr}(B)I+4B$. At order
  $h\ge3$, centering the preceding power removes only a constant;
  the degree $h-2$ top coefficients record all mixed moments of
  order $h$, leaving at most two real pure parameters. Multiplication
  by the two coordinates gives strictly increasing dimension of
  leading relations once positive, by distinct exponents. Thus
  $q\ge4$ would require $h\ge7$ and at least 26 evaluations.
* A nonzero vector of $W$ orthogonal to $A\mathbf1$ is an ordinary
  diameter eigenvector, so the rational eigenvalue is integral.
  Bipartiteness and the squared trace bound give $t^2\le m$. The
  weights $\mathbf1_{i=9}+t$ annihilate the relation, and the
  compressed kernel is the pullback of the radical of the resulting
  scalar pairing, not a simultaneous spectral decomposition.
  For a nonzero radical vector the perpendicular rational section
  has dimension at most eight and its image dimension at most seven.
  At dimension sixteen this is impossible. At dimension fifteen both
  are exact; two real-independent radical vectors would give an
  injection into dimension fourteen. The perpendicular section
  parametrizes the eight-dimensional field $L/|u|^2$ by its scalar
  coefficients along $u$. An irrational ratio for a rationally
  independent parallel pair in the radical would stabilize the
  seven-dimensional kernel of the functional while lying in that
  field, forcing its degree to divide both seven and eight.
* At $q=3,e=4$ the two-vector subspace supported on at most six
  active sites meets $W$ nontrivially. Interpolation by at most
  three lines works since no three active sites are collinear.
  At $h=2$, four common zeros already contradict free choice of
  three independent leading quadratics: three collinear zeros
  prevent that freedom and four in general position leave only
  two quadratics. For the two exceptional double stars the vector
  $(t,-t,1,1,-1,-1)$ is a sum-zero eigenvector since $t^2+t=2$.
  At $-2$ the projected sum is at least two. At $1$ the order-two
  zero test uses independent quadratics neither of which can contain
  a line because it vanishes at six other exposed sites. Otherwise
  the equal-centroid triangles have the same covariance sum. The
  altitude eigenvalue exceeds the base eigenvalue by
  $2(D^2-l^2)/3>0$, fixing the altitude direction and length;
  distinct apexes would be more than a diameter apart.

## Independent enumeration

Run **python3 -B independent.py** and compare with
**independent-replay.txt**. I grew all unlabeled trees from one vertex
by attaching one new leaf everywhere and deduplicating by the least
rooted parenthesis encoding. Every tree occurs by leaf deletion; a
rooted encoding recovers the rooted tree by parsing its child strings.
Only then did I select those whose nonleaf induced degree is at most
two. Disjoint diameter crossing gives this caterpillar restriction:
a middle neighbor on a three-neighbor fork cannot have its own
outgoing edge crossing both extremes. Forests are multisets in
descending index order, cut off at eleven edges and nineteen vertices.

Instead of the author's bordered system I restricted the symmetric
form $A-tI$ by congruence to the basis $e_i-e_{19}$ of the zero-sum
space, retaining all isolates. I used the prime $2^{127}-1$ (the
Lucas-Lehmer test is in the script; 127 is prime). Every minor of
the resulting matrix is smaller in absolute value than this prime
by Hadamard: entries have absolute value at most 12, dimension at
most 18. This bound also covers appended coordinate constraints
(entry $0,\pm1$), so nullities and all row-dependence tests on the
kernel are exact over the rationals. Indeed the rank of any coordinate
restriction on the kernel equals the appended rank minus the
original rank. For each $e=2,3,4$ I selected $q-1$ independent
coordinate rows on the kernel, making those coordinates zero and
testing all other coordinate rows in their span. This exhibits
subspaces of dimension $e-q+1$ on the recorded remaining support,
independently of any basis choice in the author check. The isolate
shortcut runs first here, so its count differs, but the combined
small-support count is 1,014 in both methods. The 2,377 forest
counts by edge number, 16,087 nullities by dimension and both
terminal classes of sizes 41 and 4 agree exactly. The original
integer elimination and pivot rescalings also check independently
by inspection.
