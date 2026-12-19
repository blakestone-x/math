# Seven-mark maximal tails with a tightly clustered interior triple

Consider seven ordered uniform marks (endpoints fixed at 0 and 1), Haar relation lattice in dimension five, and the normalized charts of [3880](https://github.com/blakestone-x/math/blob/main/Additive-Sumsets/higher-mark-finite-haar-generator-mean-3880/theorem.md). Let the split be \(A\sqcup B\) with \(|A|=3,|B|=4\). Fix positive constants \(t_0,\eta,C_0,c_0\) and a compact set of unimodular first-dual hyperplane lattice shapes. The event below is in a first-dual shell \(\|u\|\asymp R^{-1}\):
- the chart has \(t\ge t_0\);
- the weight span \(\Delta=\max_{i\in A}w_i-\min_{i\in A}w_i\) is at most \(C_0R^{-5/4}\);
- some two \(B\)-marks flank the entire \(A\)-interval by at least \(\eta\) on each side;
- the normalized hyperplane shape belongs to the fixed compact set;
- \(G_{\mathrm{chart},A,B}\ge c_0R^5\).

Its joint measure is \(O(R^{-25/2})\). This is faster decay than \(R^{-35/3}\), the balanced-maximal lower construction for separated marks. In count units \(R^5\) the restricted upper exponent is \(5/2\). This does not address endpoint clusters, unbounded shapes, submacroscopic chart scales, larger cluster widths, or submaximal counts. It is not a lower bound or a determination of the actual global critical moment.

## Approximate supported plane independent of the small minor
In native coordinates in \(\mathbb R^7\), the relation space is the common kernel of \(\sum x_i\) and \(\sum w_i x_i\). The positive diagonal scaling defining the chart has both norms bounded uniformly because \(t\ge t_0\), and carries this space onto the normalized Euclidean space \(E\) of dimension five. All geometric objects below are transported by the chart scaling, with uniform constants. The Haar lattice in the chart is unimodular, as in 3880.

For a zero-sum vector supported in \(A\), its weighted sum is bounded by \(C\Delta\) times its norm. Correct it using equal and opposite coordinates at two fixed flanking \(B\)-marks. Their gap is at least \(2\eta\), so the correction has norm at most \(C_\eta\Delta\) times the original norm. This maps the full two-dimensional zero-sum space on \(A\) injectively into \(E\); write \(V\) for this plane after diagonal scaling. Every unit vector of \(V\) has all \(B\)-coordinates \(O_{t_0,\eta}(\Delta)\). Meanwhile the true supported subspace \(W_B\subset E\) on \(B\) has dimension two. Consequently the cross-projection norm between \(V\) and \(W_B\) is \(O(\Delta)\), ensuring their four-dimensional sum and uniformly transverse coordinates when \(\Delta\) is small.

There exists \(z_B\in E\) of bounded norm with every \(B\)-coordinate at least a fixed positive constant. In native space, place \(-1\) at one fixed \(A\)-anchor and put a positive mass-one mixture of all \(B\)-marks with mean equal to the anchor on \(B\). This can be done with a uniform positive lower bound on every \(B\) mass: assign a sufficiently small common mass \(\epsilon=\epsilon(\eta)>0\) to each \(B\)-mark, and distribute the remaining mass on the two flanking marks. The residual required mean remains inside that interval, since the original mean has distance at least \(\eta\) from its endpoints. The bounded chart scaling preserves these lower bounds. Also there exists \(z_A\in E\) of bounded norm with all \(A\)-coordinates uniformly positive: choose a uniform mass-one mixture on \(A\) and subtract a \(B\)-mixture with matching mean. No claim is needed about the signs of the other coordinates of either vector.

## A maximal count forces two independent small angles
Let \(H=\nu^\perp\) for \(\nu=u/\|u\|\), and let \(Q\) be the covering radius of the primal hyperplane lattice \(L_0=L\cap H\). Compact normalized hyperplane shape gives \(Q\ll R^{-1/4}\). By [3991](https://github.com/blakestone-x/math/blob/main/Additive-Sumsets/fixed-weight-haar-moments-above-two-3991/theorem.md), all counted vectors have radius \(O(R)\) in \(O(1)\) affine layers, each of determinant \(\asymp R^{-1}\). In a layer the union of finitely many row-relative strips of width \(m\) has at most \(O(R^4(m+Q))\) vectors after Voronoi padding. Set \(m=\epsilon' R\) for a suitably small constant depending on the event threshold. There is a contributing vector with each absolute coordinate greater than \(m\) times that row's norm restricted to \(H\). Zero restricted rows are unaffected by displacements; generic candidate coordinates are nonzero. Thus a lattice displacement in \(H\) of length \(<m\) positive on all \(B\)-coordinates (respectively on all \(A\)-coordinates) would connect the corresponding fiber by adding it to the endpoint supported on \(A\) (respectively \(B\)).

Put \(q=\|P_V\nu\|\). If \(q>0\), take a unit \(v\in V\) with \(\nu\cdot v=q\). The vector
\[
qz_B-(\nu\cdot z_B)v
\]
belongs to \(H\), has bounded norm, and all its \(B\)-coordinates are at least \(c q-C\Delta\). Scaling by a sufficiently small fixed multiple of \(m\) and rounding in \(L_0\) within \(Q\) gives the prohibited displacement whenever \(q>C'(\Delta+Q/m)\). In particular \(q\ll R^{-5/4}\) on the event. If \(q=0\) the bound is immediate. Applying the same construction with \(z_A\) and the *exact* supported plane \(W_B\) (so its \(A\)-coordinates vanish) gives \(\|P_{W_B}\nu\|\ll Q/m\ll R^{-5/4}\). Unlike a bound using the least outside singular value, this proof does not divide by the small weight span.

## Integration
Fix the marks/chart and use positive unfolding over primitive first dual vectors in the shell. Their radial mass is \(O(R^{-5})\); conditional selection of a shortest vector is not assumed independent. Both necessary angle conditions hold before this unfolding, so one may forget shortest/shape restrictions in the upper bound. The two planes have uniformly transverse coordinates, and the joint projection from the uniform sphere in dimension five onto their four-dimensional sum has bounded density near the origin. Indeed the orthogonal projection onto any four-plane has the usual \((1-\|x\|^2)^{-1/2}\) density on the unit ball, bounded for \(\|x\|<1/2\); the pair of projections is a uniformly invertible change of coordinates there. Thus the joint angular cost is \(O((R^{-5/4})^4)=O(R^{-5})\). The minimum span of any three of the ordered weights is at most \(C_0R^{-5/4}\) with probability \(O(R^{-5/2})\), by the small-ball law of the sum of two consecutive simplex gaps and a finite union. There are uniformly finitely many charts of scale at least \(t_0\). Multiplication gives \(R^{-5}R^{-5}R^{-5/2}=R^{-25/2}\).

This is a fixed maximal-count sector, not a priority claim.

## Stronger all-shape, continuous-window version

The same proof yields, with no compactness assumption and for any sufficiently small \(\varepsilon>0\) in place of the stated bound on \(\Delta\),
\[
   \Pr(\text{specified maximal interior-cluster event})
   \ll R^{-10}\varepsilon^{2}\log(2R)+R^{-15/2}\varepsilon^{4}.
\]
As before keep \(t\ge t_0\), fixed flanking margin, and a fixed maximal count fraction. This implies \(O(R^{-25/2}\log R)\) at \(\varepsilon=O(R^{-5/4})\), and \(O(R^{-35/3})\) at \(\varepsilon=O(R^{-25/24})\).

For the proof write \(M\) for the reciprocal shortest projected dual in the first-dual hyperplane \(H\). Deterministically \(Q\ll M\) by transference and \(M\gtrsim R^{-1/4}\) by Minkowski in the projected dimension four of determinant \(\asymp R\). For \(M\le c_1R\) with \(c_1\) a sufficiently small fixed constant, depth \(m=\epsilon'R\) still works because \(Q\le C M\) and the row-relative strip count is \(O(R^4(m+Q))\). The two inequalities are now \(\|P_V\nu\|\ll \varepsilon+M/R\) and \(\|P_{W_B}\nu\|\ll M/R\). For \(\varepsilon\) and \(c_1\) small, they take place in the bounded-density part of the sphere. Hence angular cost \(O((\varepsilon+M/R)^2(M/R)^2)\).

Only after deriving these necessary conditions, unfold over the marked primitive first vector. Its radial mass costs \(O(R^{-5})\); conditional on its actual radius and direction in this unfolded integral, the normalized shape in \(H\) is ordinary Haar. This permits multiplication by the projected-dual Siegel bound \(O(R^{-1}M^{-4})\) per shell before orientation integration. For \(M\ge c_1R\) the same Siegel bound at threshold \(c_1R\) suffices with no angles, giving \(O(R^{-10})\). For \(M/R\ge\varepsilon\) below that threshold, the angular factor \(O((M/R)^4)\) gives \(O(R^{-10})\) per dyadic shell, and there are \(O(\log R)\) shells by the lower end \(M\gtrsim R^{-1/4}\). For \(M/R<\varepsilon\), the shell cost is \(O(R^{-8}\varepsilon^{2}M^{-2})\), summing to \(O(R^{-15/2}\varepsilon^{2})\) by the same lower end. Finally multiply by \(O(\varepsilon^2)\) for the weights. At \(\varepsilon=R^{-25/24}\) the second term is \(R^{-35/3}\) and the first has strictly faster polynomial power. No angular or conditional shape assumption is made for a lattice after choosing its actual shortest direction.


### Use the exact line inside the approximate plane

The correction used to make \(V\) vanishes on the exact one-dimensional supported space \(W_A\), so \(W_A\subset V\). Apply the same \(z_B\)-displacement first with \(W_A\) instead of \(V\); its \(B\)-leakage is zero and it forces \(\|P_{W_A}\nu\|\ll M/R\). The component along the orthogonal line in \(V\) is still bounded by \(O(\varepsilon+M/R)\), and the two coordinates of \(W_B\) by \(O(M/R)\). The independent four near-zero linear constraints in the *same* spherical projection therefore cost \(O((M/R)^3(\varepsilon+M/R))\). The large-angle branch \(M/R\ge\varepsilon\) is unchanged. In \(M/R<\varepsilon\), the angular cost improves the shell to \(O(\varepsilon R^{-9}M^{-1})\) after primitive unfolding, summing to \(O(\varepsilon R^{-35/4})\) using \(M\gtrsim R^{-1/4}\). The improved continuous-window estimate is
\[
  O(R^{-10}\varepsilon^2\log(2R)+R^{-35/4}\varepsilon^3).
\]
In particular its decay is at least \(R^{-35/3}\) as soon as \(\varepsilon=O(R^{-35/36})\). This improvement uses the exact support line, not independence of endpoint angles.

An independent cold reconstruction checked the exact supported line inside the corrected plane, the positive candidate displacements, the four-coordinate spherical projection, and the projected-dual shell sum. Neither this sector estimate nor the balanced lower construction determines the full cutoff.
