# Joint three-scale independence for high-dimensional Brownian hull optimization

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `f58522d86b1f393269343fa03279f4fe0569173ecb76cae4966e7054d23a7f30`. 


Candidate short supplement to Panzo–Socher program exact diameter/radius parent SHA d0ec0986f15b8fcea6cf325bf72a3b77f5c7768bf7123e873cf4ea7dce07ed5a, radius logarithmic excess SHA 21c85535d2a8110066b37e3da8c6b4dc10b1af948cfe8937ee69d60ab474c105, radius log CLT SHA e04d6f6abe0c01fb7bd45793b12bf63d0a90ce66e8ee70cc61e92b0741539d79. Same source DOI10.4153/S0008439525101112. No separate named problem count or new priority claim.

For standard d-dimensional Brownian path B, let Q_d=|B_1|², D_d,R_d hull diameter and circumradius, X_d=D_d²−Q_d, Y_d=R_d²−Q_d/4. Then

 ((Q_d−d)/√d, X_d, [Y_d−(1/4)log d]/√log d) ⇒ (Z,G,U),

with mutual independence, Z~N(0,2), G~Gamma(2,scale2), U~N(0,3/16). Every mixed integer moment converges. This supplements the pairwise independent limit statements and identifies all three scales jointly.

Proof. Realize the vector bridge ξ after rotating along V=B_1, and its first coordinate ξ_t^1=W_t−tW_1, with W a scalar Brownian motion independent of V (supplemented by an independent endpoint normal if necessary). Denote the sign-flipped bridge from W by b, as in radius companion. The radius CLT addendum showed [Y_d−L_d(b,1)]/√log d→0 in every L^p, where L_d(b,1) is the maximum of −∫r db−||r||² over nondecreasing r bounded by √d/2; r integrals are pathwise BV integration by parts. Its centered log-scale CLT is N(0,3/16).

Fix M≥1 and d>2M. Replace the increments of W on the intervals [0,M/d] and [1−M/d,1] by fresh independent Brownian increments, retaining middle increments, and concatenate to a continuous Brownian motion W'. It is standard and independent of both original endpoint increment processes, which are independent themselves; all independent of V. Let b' be its sign-flipped bridge, constructed with the same deterministic sign change at 1/2. The two underlying signed-motion paths have sup difference at most the sum of the absolute sup increments of the original and fresh Brownian motions over the two endpoint windows; bridge subtraction adds at most another factor two. Thus ||b−b'||∞=O_{L^p}(√(M/d)) for every fixed M and finite p by scalar Brownian sup moments. For any feasible r, whose total variation is at most √d, the endpoint-zero bridge difference gives

 |∫r d(b−b')|=|∫(b−b')dr|≤√d||b−b'||∞.

Hence |L_d(b,1)−L_d(b',1)|=O_{L^p}(√M), negligible after √log d scaling at fixed M. The latter pure objective is independent of original endpoint increments and V for each d and has the same law as L_d(b,1).

On the diameter side, parent Eq(8)–(15) established that the maximum of squared-distance excess on the triangle s=a/d, 1−t=c/d, a+c≤M is approximated, uniformly over this triangle in probability, by
 (−2√d W_{a/d}−a)+(2√d [W_{1−c/d}−W_1]−c),
up to equivalent sign convention for the second independent Brownian motion. For verification: ξ_{a/d}=W_{a/d}−(a/d)W_1, and ξ_{1−c/d}=W_{1−c/d}−W_1+(c/d)W_1; the terms involving W_1 vanish uniformly after multiplication by √d for fixed M. The centered norm² term vanishes uniformly by parent (7), conditional mean→−a−c, and |V|/√d→1. The displayed approximation is a function solely of original endpoint increments; by Brownian scaling and independent increments its law for all d>2M is the triangular maximum H_M of two independent 2W_t−t drifted motions (sign reversal leaves laws unchanged). Thus it is exactly independent of both Q_d and the pure objective L_d(b',1), themselves independent.

At fixed M we therefore obtain joint convergence of the endpoint norm variable, the truncated diameter excess, and the centered radius excess to independent (Z,H_M,U): the endpoint χ² and pure objective CLTs are known, and all approximation differences vanish in probability. Parent localization shows that the full diameter excess equals this truncated maximum except on an event of probability ≤C_p M^−p/2+o_d(1). Taking d→∞ first and then M→∞, bounded Lipschitz testing converts the truncated joint convergence into full joint convergence. H_M increases almost surely to a sum of independent exponential(mean2) maxima, hence to G, and its independence of the other two variables persists in the product limit. All higher absolute moments of the three original scaled quantities were bounded uniformly in their respective prior parent/companion theorems, so Hölder and uniform integrability give all mixed integer moment convergence.

Thus the terminal Gaussian scale, local additive diameter gain, and logarithmic radius optimization fluctuation are asymptotically mutually independent, despite arising from the same path.
