# Direct check on the ordinal dual ball

Take \(L=[0,\omega_1]\) and \(B=B_{C(L)^*}\) with the weak-star topology. Evaluation embeds \(C(L)\) isometrically in \(C(B)\). In fact every positive bounded map \(T:C(L)\to C(B)\) has separable range. For this it suffices to show that no decreasing \(\omega_1\)-sequence of functions on \(B\) can be uniformly separated. The functions \(T1_{(\alpha,\omega_1]}\) must then eventually be constant. A monotone sequence that fails to stabilize admits a uniformly separated subsequence of length \(\omega_1\), by recursively choosing successive nonequal pairs and thinning to a fixed nonzero difference bound. The span of the clopen tails and the constant function is dense.

Here is an elementary independent proof with no general subspace matching. Use the total mass and finitely many clopen tail coordinates of a signed measure. Consecutive values \(a_0,\ldots,a_k\), in that order with total mass first, occur in the norm-one ball exactly when
\[
              \sum_{j=1}^k |a_j-a_{j-1}|+|a_k|\le1.
\]
Indeed the consecutive differences are the masses of the clopen intervals in the associated partition. Placing these signed masses on one point in each interval realizes the values. The criterion scales linearly with the radius.

Suppose \((g_\alpha)_{\alpha<\omega_1}\) is pointwise decreasing with pairwise norm distances at least \(\delta>0\). By continuity on the compact ball and thinning, fix \(r\in(0,1)\) such that each selected function changes uniformly by less than \(\delta/8\) under scaling by \(1-r\). Fix \(N=\lceil4/r\rceil\) and \(\eta=\delta/(16N)\). Approximate the functions uniformly within \(\eta\) by rational polynomials in the total mass and finitely many tail coordinates, using Stone–Weierstrass. The finite \(\Delta\)-system lemma, countability of rational polynomials and further thinning give the same polynomial on a fixed common initial list of coordinates and disjoint moving blocks, all of the same length and ordered increasingly with the indices. Indeed the common coordinates are countable ordinals and the remaining finite blocks can be chosen successively above every coordinate chosen earlier. A zero moving length contradicts separation at once.

Fix any common head data \(a\), ending in the value \(b\), with variation \(V\) up to the end of the head. Evaluate the shared polynomial with those data and the constant \(z\) in every moving coordinate, writing the result as \(h_a(z)\). Feasibility for the scaled ball requires
\[
                        V+|z-b|+|z|\le1-r.
\]
On this interval the oscillation of \(h_a\) is at most \(2N\eta\). In fact for two such values \(z,z'\) with \(|z-z'|\le r/2\), both placements into any two successive moving blocks are feasible in the full ball, since variation increases by at most \(2|z-z'|\). Comparing the ordered functions on both placements gives \(|h_a(z)-h_a(z')|\le2\eta\). Use \(N\) equal steps.

Now choose two indices with infinitely many selected blocks preceding the earlier and infinitely many following the later. At some scaled measure the gap between these two functions is at least \(3\delta/4\). All earlier versus later values have at least this gap too. Within either infinite group of disjoint blocks the total variation on a single block tends to zero. Along subsequences the coordinates converge to constant lists with feasible constants \(z,z'\) and the same fixed head. Thus \(|h_a(z)-h_a(z')|\ge3\delta/4-2\eta\), a contradiction. This directly disproves Rondoš–Sobota Question 4.6.
