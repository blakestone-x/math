# Independent internal referee report: batch 2358

**PASS**, 2026-12-13. At most two of the specified five orthonormal columns in nine real coordinates are singletons. This implies at least eight antipodal frequency pairs in total and applies by padding to smaller dimensions. It does not give an unrestricted ten-coordinate lower bound or an existence result. This is internal reconstruction and computational checking, not formal verification, historical priority or external peer review.

**Exact input.** Recomputed SHA-256 on the original UTF-8 file contents concatenated in sorted bare filename order:
~~~
c07891bd944dcbe857f854ff84413040e278685e498950fb37ab5ecaa6ed8c58  combined
071be7767c32d86e9515cef56aa20b6b99ca6dd9b2f345f1769e11a7e099dcbd  replay.txt
58f01cbb9fa57b06026bdf844d487685dcb496cc5107780c97e7159c94c15951  theorem.md
4ccf64c60518f6b6abaa209576444a924352c28cecc981eac00e4cb3a5619ba3  verify.py
~~~
The original verifier reproduced the supplied output byte for byte.

## Mathematical reconstruction

1. Distinct singleton motions have perpendicular real planes by the distinct signed sums. Differentiating a projected term g JP gives shell t−s and derivative zero along p when its original field has shell t. No norm condition on that projected field is needed. Four planes leave a line. The fifth field would give a sum of real scalar squares on distinct positive shells, deleting negative shifts; the largest occupied doubled frequency contradicts this. The same reasoning works whether or not the fifth is itself singleton.

2. For the descent, use the additive ordering by the pair of linear functionals: first the given height, then one generic tie breaker. This is a strict order on the finite support with a unique top a. At a+q for any other q of primary height strictly above −h, the coefficient in the squared norm vanishes by invariance. Any alternative containing a point later than q would force the other earlier than a, and equality with q gives only the original pair. Thus both alternate terms use earlier coefficients, even with ties of the primary height. Their products vanish by induction. The nondegenerate complex bilinear form in dimension three has totally isotropic subspaces of dimension at most one, so each such coefficient is on the same isotropic line as the leading one. An interior height would put a coefficient and its conjugate on that line, impossible. The complex orientation of the remaining real plane can be chosen to retain exactly the top layer. Generic height for a unit pure-shell field yields a single antipodal pair. This forces shell 32 among any exactly three singletons.

3. In each of the six remaining rows only the indicated s can project onto the chosen nonsingleton t. If the scalar g vanishes, the residual is a unit three-vector on a positive shell, so the column itself is singleton. If the residual vanishes, g alone cannot have unit square. Neither case is used to infer an occupied chord. With g nonzero choose an occupied v. At 2v the scalar square has nonzero coefficient, so a contributing pair in the residual exists with integral half-difference b, |b|²=s and b perpendicular to v. All allowed g frequencies are perpendicular to every such b; b need not be parallel to p. The coefficient squares of the residual vanish because t exceeds the scalar shell. The two forced heights ±s imply h=s **after** descent: if h were larger, those frequencies would be interior. In the top complex coordinate both b+v and b−v occur by reality of the original field. Removing b gives a unit real triple with g on the positive shell t−s. It is a singleton on ±v; both signs of the rotated complex scalar and of g are present.

4. Take a fixed signed projection l perpendicular to v, not the union of l and −l. The conjugated scalar at l uses the original group at −l. Writing the remaining coordinate as a rational degree along v, the two shifted spheres for Z and its conjugate and the unshifted sphere for H give squared degrees times |v|² equal to m−s−|l|² plus, respectively, −2b·l, +2b·l and 0. Each nonempty factor therefore has a single absolute degree. The two nonzero end coefficients of each multiplier raise its maximum absolute degree by exactly one, including degree zero. At nonzero b·l the greatest of the present degrees belongs to just one factor and has a surviving outer term; this remains true if only some groups occur. The identity rules all of them out there. When b·l is zero the original sphere equations already put every frequency on the required transverse shell. No collision on that shell has to be resolved.

5. In the second projection the rotated three-vector W lies on m−s, orthogonal to the unit singleton V on t−s. If m<s then W vanishes directly. Otherwise its multiplier on the plane of V has shell m−t, and its fixed normal coordinate R remains on m−s. These belong to the rotated block; the separate fixed residual axis K lies on the original shell m. Together with the two untouched singleton-plane multipliers this gives exactly the five distinct nonzero shell indices stated in the proof. Negative shifts are zero fields. A doubled coefficient on the largest positive occupied shell is impossible; the zero-field alternative also cannot have norm one.

## Independent exact test

I generated signed shells from a table of sums of two squares, then found all candidate b directly by reflecting shell-t lattice points about v. Across the six rows this checks 1,056 signed axis instances, including 432 where b differs from both signs of p. The diagnostic records possible primary ties and higher *lattice* modes separately; lattice availability is not occupancy. For every axis I grouped the three full input supports by the integer projection vector |v|²q−(q·v)v and used signed integer degrees q·v. For all 759,456 off-axis groups, every nonempty subset of the available tagged frequencies has a unique contribution to an extreme signed output (1,241,952 subset tests, counting repeated shapes). For the 1,920 on-axis groups I checked the claimed shell directly, keeping all 4,608 colliding outputs. The final integer lists are ordered K,R,f,then the two other singleton projections.

~~~bash
set -eo pipefail
python3 -IB referee-check.py | cmp - referee-replay.txt
~~~

Internal nonauthor audit signed by the independent permutation-dynamics lane.
