# Rank-one cheap pairs improve the seven-mark arithmetic variance sector

In the seven-mark primitive nonzero distinct residue ensemble of [4017](../arithmetic-two-dual-shell-census-4017/theorem.md), let \(G_b\) be the minimal homogeneous generator count. On a dyadic shell \(R\asymp T,\ M\asymp S\) for the first reciprocal dual length and reciprocal quotient-dual length, suppose \(T,S\ge1\) and \(T^2S\gtrsim b^{2/5}\). Then at every degree \(b\)
\[
 \mathbb E[G_b^2;\mathrm{shell}]
 \ll \frac{b^{8/5}}{T^2S^5}
     +\frac{b^{4/5}\log^3(2b)}{T^{1/2}S^3}.
\]
In particular the comparable shell cutoff is now any exponent greater than \(8/35\), compared with \(14/55\) in [4089](../two-gap-variance-sector-4089/theorem.md). The two terms give separate anisotropic thresholds. Strict negative savings in both terms yield a vanishing \(2+\sigma\) moment for some \(\sigma>0\). This does not settle variance on all shapes and shells.

## Rank-one projection and cheap pairs

Treat the left subtotal \(G_L\) of [4078](../endpoint-circuits-and-arithmetic-shells-4078/theorem.md), and reflect for the other subtotal. Write \(w_2,w_3\) for the second and third interior gaps from this endpoint; choose the corresponding indices and the first interior index (there are only constantly many choices). Put \(Y=TS\), \(B\asymp b^{1/5}T\), \(z_0=\sqrt{B/b}\). The shell supplies, for some \(e\mid b\), a saturated native integer plane of height \(H\le H_e\ll e b^{-2/5}/Y\) and the relaxed membership \(p\bmod e\) in that plane. Its membership cost is \(e^{-3}\). The assumed range gives \(H_e=O(B)\) and hence \(H_e/b=O(z_0)\) on nonempty shells, where \(B=O(b)\).

For the two nearest coordinate positions, use the exact lattice-projection framework of 4089. Rank two has conditional two-gap cost \(O(z^2+zH_e/b)=O(z^2)\) for \(z\ge z_0\), up to fixed constants. Rank zero has both residues multiples of \(e\) and quadratic cost (exclude zeros). In rank one choose a primitive integer \(u\) in the projected kernel, extend by \(v\), and write the coordinate projection of \(v\) as \(a\,d\), \(a\ge1\), with \(d\) primitive integer and \(D=\|d\|\). The projected membership lattice is \(K=\mathbb Z(ad)+e\mathbb Z^2\), of index \(e\,\gcd(a,e)\). Its projected residues are uniform on \(K/b\mathbb Z^2\). The integral representatives in \([1,zb]^2\) lie on lines \(\det(d,p_{\mathrm{pair}})\in e\mathbb Z\); on each line their step is \(\gcd(a,e)d\). Since \(\gcd(a,e)D\le aD\le H_e\), there are \(O(zb/(\gcd(a,e)D))\) points per line for \(z\ge z_0\). The number of nonzero lines present is \(O(zbD/e)\) (no additive \(1\) is needed because the zero line is separated). Dividing by \(b^2/[e\gcd(a,e)]\), the nonzero lines cost \(O(z^2)\), while the zero line costs \(O(ze/(bD))\).

On that zero line, the reduced larger cheap weight \((bw_2)/\gcd(bw_1,bw_2)\le D\le H_e=O(B)\). Thus the deterministic bound in 4078 gives \(G_L\ll B^2/w_3^2\) there. This is the crucial swap from the second gap (the [4059 bound](../isolated-endpoint-collision-4059/theorem.md) everywhere) to the third gap on the exceptional line.

## Third-gap census on the zero line

If \(u_j\ne0\) at the third coordinate, its conditional marginal given the two fixed residues is uniform on a coset with spacing at most \(\gcd(e,u_j)\le H_e\): the allowed subgroup shifts by \(e\) in that position and by the entire kernel vector \(u\), without changing the pair. Consequently \(w_3\le z\) costs an additional \(O(z+H_e/b)\), so the origin-line contribution is also \(O(z^2)\) at \(z\ge z_0\). If \(u_j=0\), use instead a weighted count of these rank-one planes.

Now \(u\) is confined to the integer two-dimensional subspace where both pair coordinates and the third coordinate vanish. Fix such primitive \(u\), put \(r_0=H_e/\|u\|\ge1\), and fix the nonzero pair image \(a\,d\) of the extension, with norm at most \(r_0\). In the three-coordinate pair kernel, integral lifts of this pair project to a two-dimensional lattice modulo \(u\) of determinant \(1/\|u\|\) and bounded covering radius, as in the projection argument of 4089. Hence there are \(O(\|u\|r_0^2)\) projected lifts. The sum of weights \(1/\|d\|\) over nonzero pair images \(a\,d\) of norm at most \(r_0\) is \(O(r_0\log(2r_0))\), by the disk count of primitive \(d\) and the \(O(r_0/\|d\|)\) choices of its multiplier. Each projected lift with \(u\) determines its plane. The weighted plane count is therefore \(O(H_e^3\log^2(2H_e))\), summing \(\|u\|^{-2}\) over the two-dimensional integer subspace.

For all earlier quadratic costs use the \(O(H_e^5)\) plane count and sum memberships, obtaining \(O(z^2/Y^5)\) for the relevant gap. For the last exceptional count use conditional cost \(O(ze/(bD))\) even without tracking the third residue. Multiplying by memberships and summing gives
\[
 \sum_{e\mid b} e^{-3} O\!\left(\frac{ze}{b} H_e^3\log^2(2H_e)\right)
 \ll z b^{-6/5}Y^{-3}\log^3(2b),
\]
using \(\sum_{e\mid b}e\le b(1+\log b)\). The actual primitive distinct nonzero sample is bounded by the relaxed count up to absolute constants, as in 4089.

For each part use its own appropriate gap \(w_2\) or \(w_3\). Below \(z_0\), use the deterministic cap \(G_L=O(Bb)\) and the census at \(z_0\); above \(z_0\), sum on dyadic gap bands using \(G_L=O(B^2/z^2)\). The two terms use geometric exponents \(-2\) and \(-3\) on the upper bands and yield the stated powers at \(z_0\). When \(z_0\) is bounded below by a constant only the global cap is needed, with the same estimate up to constants. Reflect for \(G_R\) and use \((G_L+G_R)^2\le2(G_L^2+G_R^2)\). For the moment consequence the cap \(G_b=O(b^2)\) absorbs a small additional \(\sigma\), and the number of shells grows at most logarithmically in each variable. The auxiliary lower bound \(T^2S\gtrsim b^{2/5}\) is automatic in the vanishing sector because \(S=O(T)\) and \(T^2S^5=O((T^2S)^{7/3})\).

**Scope.** The new ingredients are the zero-line cheap-ratio bound and the weighted kernel exception count, not a new generic lattice limit theorem. Dependencies, prior context, and basic definitions are in 4017, 4059, 4078 and 4089. Independent internal reconstruction checked the projected membership index, degenerate weighted count and moment powers. No external review or unrestricted variance claim.
