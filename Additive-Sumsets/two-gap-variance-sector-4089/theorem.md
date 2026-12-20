# A two-endpoint-gap census expands the seven-mark variance sector

For the uniform arithmetic ensemble of [4017](../arithmetic-two-dual-shell-census-4017/theorem.md), let \(G_b\) count minimal homogeneous generators for the monomial curve of seven marks with endpoints 0 and \(b\). Let \(R,M\) be the reciprocal shortest dual length and reciprocal shortest quotient-dual length. For each dyadic shell \(R\asymp T,\ M\asymp S\), \(T,S\ge1\), at every degree \(b\),
\[
 \mathbb E[G_b^2;\,\mathrm{shell}]
 \ll \frac{b^{8/5}}{T^2 S^5}+
      \frac{b^{7/5}\log^2(2b)}{T^{3/2} S^4}.
\]
This allows all supports, mark spacings and composite degrees. For each fixed \(\epsilon>0\) it gives a vanishing \(2+\sigma\) moment for some \(\sigma>0\) over shells with \(T^2 S^5\ge b^{8/5+\epsilon}\), \(T^{3/2}S^4\ge b^{7/5+\epsilon}\). In particular comparable radius exponent \(>14/55\) suffices, down from \(2/7\) in [4083](../gap-free-linear-bridge-moment-4083/theorem.md). For example \((T,S)\asymp (b^{.4},b^{.21})\) is also newly covered. This is not the full variance problem.

## Counting shapes with two close interior marks

Let \(\eta_2\) be the smaller of the second positive mark from the left and the second positive distance from the right, in normalized coordinates. Its being at most \(z\) implies that some two distinct internal coordinates lie in \([1,zb]\) as integer residues, or both in the reflection of that interval. There are finitely many choices, and reflection is handled by negating the residues in the relaxed subgroup.

As in 4083, a shell gives some saturated native integer plane \(P\subset\mathbb R^5\) of height \(H=\det(P\cap\mathbb Z^5)\le H_e\ll e b^{-2/5}/(TS)\), for a divisor \(e\mid b\), with \(p\bmod e\in P\bmod e\). The membership cost in the relaxed uniform ensemble is \(e^{-3}\) by saturation. Conditional on membership, the projection of residues modulo \(b\) onto the chosen coordinate pair is uniform on a subgroup. Write its preimage in \(\mathbb Z^2\) as \(K\). Then \(b\mathbb Z^2\subseteq K\), and \(K\) contains the integer projection of \(P\cap\mathbb Z^5\). If the corresponding coordinate minor \(\Delta\ne0\), \(I=[\mathbb Z^2:K]\le |\Delta|\le H\). In triangular lattice form the first coordinate is a multiple of \(g_1\) and the second lies in a translate of \(g_2\mathbb Z\), with \(g_1g_2=I\). The favorable proportion in the subgroup is at most
\[
 \frac{(zb/g_1)(zb/g_2+1)}{b^2/I}\le z^2+zH/b .
\]
Here the first interval excludes zero, so no \(+1\) is needed in that coordinate. The total number of planes of height at most \(H_e\) is \(O(H_e^5)\) as in 4017/4083. We use this only when \(H_e\ge1\); smaller cutoffs give no planes.

If \(\Delta=0\), the plane meets the coordinate kernel \(U\simeq\mathbb R^3\). Choose a primitive integer \(u\) on the intersection line if its dimension is one. A basis extension \(v\) in the saturated plane then has nonzero integral coordinate projection, so \(H=\|u\|\|\operatorname{proj}_{u^\perp}v\|\ge\|u\|\). If the whole plane lies inside \(U\), choose its shortest vector, which is primitive and has \(\|u\|=O(\sqrt H)\). For a fixed \(u\), its projected integer lattice \(\Gamma=\operatorname{proj}_{u^\perp}\mathbb Z^5\) has covolume \(1/\|u\|\) by extending \(u\) to a unimodular basis and computing volume. Its covering radius is at most 2, using four independent projections of coordinate vectors of norm \(\le1\) and rounding in their span. Thus there are \(O(H_e^4/\|u\|^3)\) projected choices for \(v\), by placing Voronoi cells inside a ball of radius \(H_e/\|u\|+2\); here \(H_e/\|u\|\gg1\). Each projected choice with \(u\) determines one plane. Summing over integer \(u\) in the three-dimensional kernel gives \(O(H_e^4\log(2H_e))\). On such a plane use the single-coordinate subgroup bound \(O(z)\) from 4083.

Put \(Y=TS\) and sum over \(e\mid b\). We have \(\sum e^2\ll b^2\) and \(\sum e\ll b\log(2b)\). The relaxed sample bounds the actual sample up to an absolute factor, exactly as in 4083. Consequently
\[
 \Pr(\mathrm{shell},\,\eta_2\le z)
 \ll z^2 Y^{-5} + z b^{-2/5}Y^{-6}
       + z b^{-3/5}Y^{-4}\log^2(2b).
\]

## Turning the census into a moment bound

By [4059](../isolated-endpoint-collision-4059/theorem.md), \(G_b\ll B^2/\eta_2^2\) with rounding scale \(B\asymp b^{1/5}T\). By [4078](../endpoint-circuits-and-arithmetic-shells-4078/theorem.md), \(G_b\ll Bb\) without spacing assumptions. The crossover is \(z_0=(B/b)^{1/2}\asymp b^{-2/5}T^{1/2}\). Below \(z_0\), use the latter cap and the census at \(z_0\); above it, sum \(O(B^4/z^4)\) times the census on dyadic bands \(\eta_2\in(z/2,z]\). All three powers in that sum are negative, so the bound is a constant times the crossover expression. If \(z_0\) is larger than 1, use the global cap throughout and the same upper expression (the nonempty shells have \(B=O(b)\)). Since \(b^{-2/5}/Y\ll z_0\), the spacing correction is absorbed by the quadratic term there. The two remaining terms simplify to the displayed bound. The polynomial universal cap \(G_b=O(b^2)\), with \(O(\log^2(2b))\) relevant shells, then permits a small positive \(\sigma\) in the sector with strict exponent margins. Shell ties can be counted by existence.

The split by a vanishing two-coordinate minor is the new step. Independent internal audit reconstructed triangular subgroup counting, the projected lattice covering estimate, and the crossover exponents. Dependencies 4017, 4059, 4078 and 4083 above contain prior arithmetic and deterministic bounds. No external referee or unrestricted variance claim.
