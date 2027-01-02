# Exact equality in the mixed polar Schneider inequality

Haddad–Langharst–Livshyts–Putterman (HLLP) leave an explicit equality-case question in their mixed polar Schneider inequality: in the equal-polar-volume case, can distinct centered ellipsoids attain equality? We settle this negatively, determine equality in their weighted extension, and prove the corresponding sharp comparison with unequal prescribed polar volumes and independent product weights. The argument uses equality across all independent radial level sets, not an unproved rigidity assertion for general Brascamp–Lieb–Luttinger data.

## 1. Statements

Let n,m≥1. Let K_0,...,K_m be convex bodies in R^n with 0 in their interiors, A_i=K_i^∘, v_i=|A_i|, and B_i be the centered Euclidean ball whose polar has volume v_i. Write

\[
D(\mathbf K)=\{(x_1,\ldots,x_m):K_0\cap(K_1+x_1)\cap\cdots\cap(K_m+x_m)\ne\varnothing\}.
\]

For independent 0≤q_i<n (i=1,...,m), define the locally finite measure

\[
d\mu_{\mathbf q}(x)=\prod_{i=1}^m |x_i|^{-q_i}\,dx_1\cdots dx_m,\qquad
M_{\mathbf q}(\mathbf K)=\mu_{\mathbf q}(D(\mathbf K)^\circ).
\]

As usual a factor with q_i=0 is the constant one, including at zero. The comparison is

\[
M_{\mathbf q}(\mathbf K)\le M_{\mathbf q}(\mathbf B).                 \tag{1}
\]

**Theorem A (complete comparison equality).**
* If all q_i=0 and m=1, equality holds precisely when K_0 and -K_1 are positive dilates of one another. No central symmetry or centering is required.
* If all q_i=0 and m≥2, equality holds precisely when every K_i is a positive dilate of a single origin-centered ellipsoid.
* If at least one q_i>0, equality holds precisely when every K_i=B_i, i.e. all K_i are centered Euclidean balls. Their radii need not agree.

Now assume the barycenter of K_i is zero for all i≥1 (the barycenter of K_0 is not needed in the proof). Put a_i=1-q_i/n. Then

\[
M_{\mathbf q}(\mathbf K)\prod_{i=1}^m |K_i|^{a_i}
\le M_{\mathbf q}(\mathbf B)\prod_{i=1}^m |B_i|^{a_i}.               \tag{2}
\]

**Theorem B (complete mixed polar Schneider equality).**
If all q_i=0, equality in (2) holds precisely when all K_i are positive dilates of one common origin-centered ellipsoid (including when m=1). If at least one q_i>0, equality holds precisely when K_i=B_i for every i. In particular, if all v_i agree and q_i=0, equality requires all the K_i to be the very same centered ellipsoid. For equal v_i and equal positive q_i, equality requires all K_i to be the very same centered Euclidean ball.

This supplies the missing equality direction of HLLP Theorem 11 and their Lemma 14 in the latest public version arXiv:2503.06191v4. The inequality itself for equal v_i and equal q_i is their theorem, not a new claim. Theorem A has no centroid constraint and includes the exceptional nonsymmetric m=1 equality class. Unequal polar volumes in (1)–(2) are prescribed individually, so the right-hand side is the corresponding tuple of balls, not the unit ball constant unless the volumes are equal.

## 2. Radial layer sets and their continuity

We use the standard Rogers–Brascamp–Lieb–Luttinger (RBLL) rearrangement inequality for nonnegative functions of linear forms, in the form stated in HLLP v4 Proposition 12. It applies equally to the radial factors |x_i|^{-q_i}, which are their own symmetric decreasing rearrangements; truncation and monotone convergence remove any concern about their integrability on all of R^n.

The support function of D(\mathbf K) is

\[
h_D(t_1,\ldots,t_m)= h_{K_0}\left(\sum_{i=1}^m t_i\right)
+\sum_{i=1}^m h_{-K_i}(t_i).                                      \tag{3}
\]

Indeed the possible x_i are y_0-y_i with y_i∈K_i; maximizing a linear functional over this product gives (3). After simultaneously replacing all t_i by -x_i, set x_0=-\sum_{i=1}^m x_i; the support expression becomes \sum_{i=0}^m h_{K_i}(x_i). The change of variables preserves the weight.

Let N=\sum_{i=1}^m(n-q_i)>0. By homogeneity, the integral of e^{-h_D} against the product weight equals Γ(N+1)M_{\mathbf q}; this follows directly by integrating e^{-r} times the measure of \{h_D≤r\}=rD^\circ. Thus

\[
\Gamma(N+1) M_{\mathbf q}(\mathbf K)=
\int_{(\mathbb R^n)^m}\prod_{i=0}^m e^{-h_{K_i}(x_i)}
\prod_{i=1}^m|x_i|^{-q_i}\,dx_1\cdots dx_m.                       \tag{4}
\]

All integrals are finite because h_{K_i}(x)≥c_i|x| for positive c_i and q_i<n. The elementary independent layer identity

\[
e^{-h_{K_i}(x)}=\int_0^\infty e^{-r_i}\mathbf 1_{r_i A_i}(x)\,dr_i
\]

transforms the right side of (4) into the integral of

\[
I_{\mathbf q}(\mathbf r;\mathbf A)=
\int\prod_{i=0}^m\mathbf 1_{r_i A_i}(x_i)
\prod_{i=1}^m |x_i|^{-q_i}\,dx_1\cdots dx_m                         \tag{5}
\]

against \prod e^{-r_i}dr_i on (0,∞)^{m+1}. The same formula holds with A_i replaced by A_i^*=B_i^\circ. For every positive tuple \mathbf r, RBLL applied to the indicator functions and radial weights gives

\[
I_{\mathbf q}(\mathbf r;\mathbf A)\le
I_{\mathbf q}(\mathbf r;\mathbf A^*).                              \tag{6}
\]

This proves (1).

The critical point is that each side of (6) is continuous on the whole positive orthant of radii. At any fixed positive tuple, the x_i for i≥1 lie in one common bounded box for all nearby tuples. The integrable product \prod |x_i|^{-q_i} on this box dominates. Except on a Lebesgue null set of inputs, none of x_i lies on the boundary of its limiting scaled body. For i=0 this follows since x_0 is a surjective linear map of the independent coordinates and the preimage of a Lebesgue null set under a surjective linear map is null (use a linear splitting and Fubini). The other cases are immediate. Convex body boundaries are Lebesgue null, and membership away from them is stable under nearby positive dilations. Dominated convergence proves continuity. In particular, any equality in (1) implies

\[
I_{\mathbf q}(\mathbf r;\mathbf A)=I_{\mathbf q}(\mathbf r;\mathbf A^*)
\quad\text{for every positive tuple }\mathbf r.                     \tag{7}
\]

If the nonnegative continuous gap were positive anywhere, it would be positive on an open set of strictly positive layer measure, contradicting equality in (4). This simultaneous equality across levels is much stronger than rigidity at one prescribed tuple.

## 3. Unweighted rigidity: keep two or three levels

Suppose first all q_i=0. Then I is the value at zero of the convolution of the (m+1) indicator functions. The expression is symmetric in all indices: equivalently one may solve the relation \sum_{i=0}^{m}x_i=0 for any one of its coordinates, with the same ordinary product Lebesgue Jacobian one. For m=1 it is simply |r_0 A_0∩(-r_1 A_1)|.

Fix distinct indices i,j. Choose their two positive radii s,t so that the two scaled bodies s A_i and t A_j have equal volume. If there are any other indices, set their radii equal to ε>0, and divide (7) by the product of the corresponding small volumes \prod_{k\ne i,j}|\epsilon A_k|. Since balls have identical volumes, the dividing factors on both sides are the same. On the left, the quotient is

\[
\mathbb E\, |s A_i\cap(-t A_j-S_\epsilon)|,                       \tag{8}
\]

where S_\epsilon is the sum of independent uniform vectors in the other scaled bodies. The sign is immaterial to its limit. Compactness of the bodies gives S_\epsilon→0 uniformly in the random choices. The overlap function of two fixed measurable bounded sets is continuous under translation, because indicator functions are continuous in L^1 under translations. Thus (8) tends to |s A_i∩(-t A_j)|. The ball counterpart tends to the common volume, as the equal-volume balls coincide and are symmetric. Consequently

\[
s A_i=-t A_j.                                                      \tag{9}
\]

In deducing equality of sets from full-volume overlap, we use that these sets are closed convex bodies: their interiors are dense in them, and any strict inclusion or difference contains an interior neighborhood on one side outside the other of positive volume.

Normalize A_i to a common volume, writing \widehat A_i=v_i^{-1/n} A_i. Then (9) says \widehat A_i=-\widehat A_j for every distinct pair. For m=1 this is the exact necessary condition and is sufficient: one has two reflected homothetic bodies, and for every pair of radii the scaled reflected bodies are nested, since they contain zero. Thus overlap equals the smaller volume, exactly the ball overlap, and layer integration gives equality. Equivalently K_0 and -K_1 are positive dilates.

If m≥2, there are three distinct indices, and (9) for their three pairs implies every \widehat A_i equals a common origin-symmetric convex body A. For example \widehat A_0=-\widehat A_1=-\widehat A_2 gives \widehat A_1=\widehat A_2, while the remaining pair gives \widehat A_1=-\widehat A_2.

Keep any three indices at scaled volume one, and shrink every remaining radius to ε. Exactly as in (8), divide by the product of the volumes of the shrunk bodies. The convolution of the three remaining indicators is continuous at zero: the convolution of two bounded integrable indicators is bounded continuous, and convolution with the third integrable function preserves bounded continuity. Thus (7) passes to the triple rearrangement equality, now for the three copies of A:

\[
\int_{\mathbb R^n}\int_{\mathbb R^n}
\mathbf 1_A(x)\mathbf 1_A(y)\mathbf 1_A(-x-y)\,dx\,dy
=\int\int\mathbf 1_{A^*}(x)\mathbf 1_{A^*}(y)
\mathbf 1_{A^*}(-x-y)\,dx\,dy.                                    \tag{10}
\]

For m=2 no limiting step is needed. The radii of the three rearranged balls all agree and are positive; hence they are strictly admissible in the exact sense of the three triangle inequalities, each radius being strictly less than the sum of the other two. The equality theorem of A. Burchard for the Riesz rearrangement inequality (Ann. of Math. 143 (1996), 499–527, Theorem 1; DOI 10.2307/2118534) therefore implies that the three sets are, up to null sets, translates of positive dilates of a common centered ellipsoid. Here the third set is -A=A, and the three sets are equal, origin-symmetric and volume one. No translation of a bounded full-dimensional origin-centered ellipsoid can be origin-symmetric unless the translation is zero. Convex-body closure promotes the almost-everywhere conclusion to exact equality. Hence A is an origin-centered ellipsoid. In n=1 this conclusion also follows immediately because A is a symmetric interval.

Conversely, if all A_i are positive dilates of a common centered ellipsoid, there is a common volume-preserving invertible linear map taking each A_i to A_i^*. The sum-zero relation is preserved by the same map in every coordinate; its Jacobian on the independent coordinates is one in absolute value. It follows that (7) holds for every tuple, hence equality in (1). Taking polars gives exactly the m≥2 classification in Theorem A.

Note that we only invoke the classical **three-set** strictly admissible Riesz equality theorem. We do not need a characterization of equality for arbitrary RBLL configurations. In the application to Theorem B below, even this three-set theorem is unnecessary: the two-level limit plus ordinary Blaschke–Santaló equality already suffice.

## 4. Independent positive radial weights: the balls are forced

Assume some q_i>0. Continue to assume equality in (1), hence (7). Fix arbitrary positive r_i for i≥1. Take r_0 sufficiently large that the sum of all the r_i A_i is contained in -r_0 A_0, and the analogous inclusion holds for the balls. This is possible because A_0 and A_0^* contain neighborhoods of the origin. Then the zero-index indicator is identically one on the product of the other scaled bodies, and (7) factorizes into

\[
\prod_{i=1}^m\int_{r_i A_i}|x|^{-q_i}\,dx
=\prod_{i=1}^m\int_{r_i A_i^*}|x|^{-q_i}\,dx.                      \tag{11}
\]

Each factor is finite and strictly positive. For any body E of prescribed positive volume, the corresponding centered ball E^* maximizes \int_E |x|^{-q}\,dx for 0≤q<n. For q=0 the integral is the volume. For q>0, equality requires E=E^* up to null sets, indeed exactly for convex bodies. To see strictness, let R be the ball radius; the equal-volume sets E\E^* and E^*\E have the same volume. The weight is strictly less than R^{-q} almost everywhere on the former and strictly greater on the latter unless either set has zero volume. This proves strictness by subtracting the integrals. Thus every factor in (11) is at most its counterpart, and equality of their product forces equality factor by factor. In particular,

\[
A_i=A_i^*\quad\text{whenever }q_i>0.                              \tag{12}
\]

All the weighted masses needed below are therefore exactly equal to their ball counterparts, including those with q_i=0.

Fix any positive-weight index i. Keep r_i and r_0 positive, with |r_i A_i|=|r_0 A_0|. Shrink all other radii to ε, and divide (7) by the product of the small weighted masses, equal on both sides by the previous paragraph. Using the coordinate form (5), the resulting quotient on the left is

\[
\mathbb E\int_{r_i A_i}|x|^{-q_i}
 \mathbf 1_{r_0 A_0}(-x-S_\epsilon)\,dx,                          \tag{13}
\]

where the independent small vectors have probability densities proportional to |x|^{-q_k}\mathbf 1_{\epsilon A_k}(x). Their sum is uniformly O(ε), regardless of the singularity at zero. The function of the shift S in (13) is continuous at zero by dominated convergence on r_i A_i: except on the translated boundary, which is Lebesgue null, the indicator converges; the weight is integrable. For m=1 the expectation is absent. Taking the limit and recalling (12), the left side becomes the weighted mass of r_i A_i^*∩(-r_0 A_0), and the right side the full weighted mass of the ball r_i A_i^*. Positivity of the weight almost everywhere and equal ordinary volumes imply -r_0 A_0=r_i A_i^*. Therefore A_0=A_0^*.

Finally keep r_0 and any index j, choosing their ordinary volumes equal; shrink every other index as in (13). Now A_0 has been proved a ball, and the limiting equality says the weighted mass of r_j A_j∩(-r_0 A_0^*) is the full weighted mass of r_0 A_0^*. The latter is the ball of equal ordinary volume. Since the weight |x|^{-q_j} is strictly positive almost everywhere, this requires the ball to be contained in r_j A_j up to null sets, and equal ordinary volumes then give exact equality of the convex bodies. This works also for q_j=0.

We conclude A_i=A_i^* for every index, which is plainly sufficient. Taking polars completes Theorem A for arbitrary independent weights.

## 5. Mixed inequality and exact equality in the author's normalization

For i≥1, the classical Blaschke–Santaló inequality with barycenter of K_i at zero gives

\[
|K_i||K_i^\circ|\le\kappa_n^2=|B_i||B_i^\circ|.                   \tag{14}
\]

Equality holds exactly for origin-centered ellipsoids. Since |K_i^\circ|=|B_i^\circ|, this is |K_i|≤|B_i|. Every exponent a_i>0, so multiplying these inequalities into (1) proves (2). Equality in (2), all factors being positive, forces equality in (1) and each (14).

If at least one weight is positive, Theorem A already forces all bodies to be centered balls. If all q_i=0 and m≥2, Theorem A already forces common homothetic centered ellipsoids, and each (14) is then automatically exact. If all q_i=0 and m=1, (14) forces K_1 to be a centered ellipsoid, and Theorem A then forces K_0 to be its reflected positive dilate, hence a centered ellipsoid of the same shape. Conversely these configurations attain equality. This proves Theorem B.

Now suppose all polar volumes agree, say v_i=v. The equal-volume primal balls are B_i=rB_2^n with r=(\kappa_n/v)^{1/n}. By homogeneity,

\[
M_{\mathbf q}(r\mathbf B_2^n)=r^{-N}M_{\mathbf q}(\mathbf B_2^n),
\qquad
\prod_{i=1}^{m}|r B_2^n|^{a_i}
=r^{N}\kappa_n^{\sum_i a_i}.
\]

Thus for equal q_i=q the right-hand side of (2) reduces to HLLP's exact formula

\[
\kappa_n^{m(1-q/n)}M_{(q,\ldots,q)}(\mathbf B_2^n).
\]

For q=0 it is their Theorem 11; for q>0 it is their Lemma 14. Common homothetic ellipsoids whose polar volumes are all equal must be identical. For positive q the common radius is required as well. The source's stated uncertainty about different centered ellipsoids is therefore resolved in the negative, and its weighted necessary condition is strengthened to an exact equality characterization.

This is an equality result for the **polar** mixed inequality; it does not assert the primal Schneider conjecture about minimizing |D^m(K)|, nor new volume-product bounds independent of the rearrangement inequality.

### Source and attribution

Julián Haddad, Dylan Langharst, Galyna V. Livshyts, Eli Putterman, *On the polar of Schneider's difference body*, arXiv:2503.06191v4 (10 September 2025), https://arxiv.org/html/2503.06191v4 . Actual latest version, §3.1, Theorem 11 and the immediately following equality question; Lemma 14 and equation (23) for weighted extension; Proposition 12 RBLL, Proposition 13 homogeneous integration. The existing equal-polar-volume bounds and sufficient common-ellipsoid direction are credited. The results here are the missing exact equality, the centroid-free rearrangement rigidity, and the independent-radius/weight comparison and equality. Classical Riesz/RBLL and Blaschke–Santaló theorems are used as established antecedents, not claimed new. Current direct source and registry checks and independent cold receipts are pending.


Independent verification and prior scope: the director and three additional cold proof reviewers independently reconstructed the exact 17,484-byte mathematical core (homogeneous support sign, level continuity, reflected two-body limit, strictly admissible three-set equality, large zero-index factorization, weighted shrinking and propagation, ordinary Santaló normalization). Every reviewer reported no mathematical gap. The classical Burchard three-set equality was checked against her primary preprint, https://www.math.utoronto.ca/almut/preprints/riesz.pdf , Theorem 1. Current direct primary arXiv:2503.06191v4 explicitly retains the distinct-ellipsoid equality question; current title/abstract searches plus live WRS (14,045 records) / AIRR (5,353 records) broad polar/higher-order difference aliases yielded no exact polar equality antecedent beyond HLLP (two AIRR entries concerned the distinct primal lower bounds/relaxation barriers). Canonical repository whole-tree alias check found no own matching direct paper at the latest screened revision. No claim concerning the primal lower-volume conjecture or a new general RBLL theorem is made.
