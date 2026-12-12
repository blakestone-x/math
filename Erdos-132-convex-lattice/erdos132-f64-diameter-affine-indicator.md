# Diameter hue with nonzero affine intercept forces a diameter-supported binary parallelogram

Work in the split all-root residue setting on 17 distinct real planar points. The distinct digit sites \(p_i\) lie in \(E^2\), where \(E=\mathbb F_{64}\), and the normalized residue hue of the actual squared distance between sites \(i,j\) is \(q(p_i+p_j)\) for \(q(x,y)=xy\). Let \(G\) be the real diameter graph and assume \(|E(G)|\le10\). In the 17-point Erdős #132 counterexample branch this cap follows from the eight actual colors, the other seven each occurring at least 18 times, and the total of 136 pairs.

Assume the diameter hue \(d\) is **mono**, so its hue graph is exactly \(G\), and assume that the indicator of \(d\) on the active palette extends to a binary-affine function \(f:E\to\mathbb F_2\) with \(f(0)=1\). Then \(G\) is a forest of caterpillars, at least five of which are nontrivial and singular for \(I+A_G\) on their own vertex sets. More strongly, **two different components that are single diameter edges have the same binary pair sum**. Thus this scoped diameter case is impossible in any of the [previously established binary-Sidon branches](erdos132-f64-eight-mono-hues-sidon.md).

For a full-affine-span palette of seven hues, the indicator hypothesis holds precisely when \(d\) belongs to the unique odd zero-sum relation. For a full-affine-span palette of eight hues, it holds precisely when \(d\) is outside the unique nonempty even relation and belongs to an odd relation (therefore to both odd relations).

## The alternating rank constraint

Let \(H=\{u\in\mathbb F_2^{17}:\sum u_i=0\}\). The image of \(\phi:H\to E^2,\ \phi(u)=\sum u_i p_i\) is the binary affine direction span \(W\) of the sites. Write \(f(z)=1+\operatorname{Tr}(\lambda z)\), with the absolute trace. The coefficient \(\lambda\ne0\) because the indicator is not constant on the palette. Polarization gives the nondegenerate alternating form
\[
 b_\lambda((x,y),(x',y'))=\operatorname{Tr}(\lambda(xy'+x'y))
\]
on the 12-dimensional binary space \(E^2\). Indeed, for any nonzero \((x,y)\) one coordinate is nonzero, and nondegeneracy of the trace pairing gives a second vector with form value 1.

With \(A=A_G\), the symmetric matrix with \((i,j)\) entry \(\operatorname{Tr}(\lambda q(p_i+p_j))\) and zero diagonal is \(A+J+I\), where \(J\) is all ones. Both arguments in \(H\) kill \(J\); expanding the polarized product also cancels the pure \(q(p_i)\) and \(q(p_j)\) terms. Therefore the restriction of \(B=I+A\) to \(H\) is the pullback by \(\phi\) of \(b_\lambda\) on \(W\). Its rank \(r\) is even and at most 12.

Let \(k\) be the nullity of \(B\) on the entire vertex space. Since \(A\) is symmetric with zero diagonal, \(u^T B u=\sum_i u_i\), so \(\ker B\subset H\). The radical of the restriction \(B|_H\) is \(\{u\in H: Bu\in\langle\mathbf1\rangle\}\). The map \(u\mapsto Bu\) on that radical has image of dimension at most one and kernel \(\ker B\). Thus its dimension is \(k\) or \(k+1\), and is even, so
\[
                             r=16-2\lceil k/2\rceil .
\]
Hence \(k\ge3\). The rank of the pullback equals the rank of the form on \(W\) because \(\phi:H\to W\) is surjective.

## The possible diameter components

Every diameter endpoint is a strict convex-hull vertex: the line through it perpendicular to the diameter isolates it as a unique supporting point, since another point on that line or farther out would be at greater distance from the opposite diameter endpoint. Two disjoint diameter edges cross, because otherwise they are opposite sides of the strictly convex quadrilateral of their endpoints. Its diagonals have sum strictly larger than the sum of those opposite sides, contradicting the diameter bound.

The graph induced by vertices of degree at least two has maximum degree two. To see this, if \(v\) has three non-leaf neighbors \(a,b,c\), order those four vertices cyclically as \(v,a,b,c\). Vertex \(b\) has another neighbor \(u\). If \(u\) is neither \(a\) nor \(c\), for \(bu\) to cross \(va\) it needs \(u\) on the open arc \((v,a)\), while to cross \(vc\) it needs \(u\) on the disjoint open arc \((c,v)\). If \(u=a\) or \(c\), the edge still fails to cross the other disjoint diameter. This is impossible. Within each component, the induced subgraph of vertices of degree at least two is connected if nonempty (any path between two such vertices consists of such vertices), so it is a path, a single vertex, or a cycle. Remaining vertices are leaves; a component \(K_2\) has no non-leaf vertices.

A diameter cycle is odd. Fix an edge \(uv\) on the cycle and traverse the other path from \(u\) to \(v\). Its internal vertices alternate sides of the line \(uv\) because every path edge disjoint from \(uv\) crosses \(uv\). If the cycle were even, there would be an even number of internal vertices, so the first and last would be on opposite sides. The two terminal path edges would then be disjoint on opposite sides of \(uv\), not crossing. For an odd cycle, there cannot be an edge in any other component: every cycle edge would cross it, forcing an odd number of side changes relative to its line along the closed traversal.

To compute a component nullity, every leaf equation of \((I+A)u=0\) says its bit equals its neighbor's bit. Substitution on a path or cycle spine gives a binary second-order nearest-neighbor recurrence, with the diagonal bit at a spine vertex being 1 plus its number of attached leaves. A path solution is fixed by its first bit and the initial endpoint equation, so nullity is at most one, also for a one-vertex spine. A cycle solution is fixed by two adjacent bits, so nullity is at most two. In isolation a vertex contributes zero nullity and \(K_2\) contributes one. Thus a diameter cycle would give \(k\le2\), as there are no other nontrivial components. Therefore \(G\) is a forest of caterpillars, and \(k\) equals the number of singular nontrivial components.

## Excluding \(k=3,4\) and forcing the pair-sum collision

For \(k=3\) or \(4\), the even-space polar rank is 12. It follows that \(W=E^2\), and its trace-polar form is nondegenerate. Thus the radical on \(H\) equals \(\ker\phi\). A \(K_2\) component would give a vector of \(\ker B\) supported on its two vertices and hence two identical digit sites, impossible.

The only two-edge tree is \(P_3\), nonsingular for \(I+A\); among three-edge trees \(P_4\) is nonsingular and \(K_{1,3}\) is singular. These follow by the leaf equations above (or the path determinant recurrence \(D_n=D_{n-1}+D_{n-2}\), \(D_0=D_1=1\)). With no \(K_2\), every singular component uses at least three edges. For \(k=4\) this already exceeds ten edges. For \(k=3\) there must be a \(K_{1,3}\) component, because three singular components each with at least four edges would exceed ten. The all-four vertex indicator on a \(K_{1,3}\) component is in \(\ker B\), so now its four digit sites sum to zero. Each of its three diameter edges is opposite an edge between two leaves with identical digit difference, hence identical hue. Since this diameter hue is mono, all six lengths would equal the diameter. Four distinct equidistant real points cannot lie in the plane. This excludes \(k=3,4\).

It remains that \(5\le k\le8\); the upper bound follows because each singular component uses at least two of the 17 vertices. If \(t\) of the components are \(K_2\), the edge budget gives \(10\ge t+3(k-t)\), so \(t\ge\lceil(3k-10)/2\rceil\). For each such component, its two-vertex indicator lies in \(\ker B\); its image under \(\phi\) is nonzero by distinctness of the sites and lies in the radical on \(W\). If \(\dim W=D\), then the ambient nondegenerate form gives
\[
             \dim\operatorname{rad}(b_\lambda|_W)=D-r
             \le\dim W^\perp=12-D,
\]
so the radical dimension is at most \((12-r)/2\). For \(k=5,6\), \(r=10\), at most one nonzero radical image is available and there are at least three \(K_2\) indicators. For \(k=7,8\), \(r=8\), at most three nonzero images are available and there are at least six indicators. Therefore two disjoint single-edge diameter components have the same pair sum, proving the result.

## Palette scope

On a full-affine-span palette, specifying a binary-affine function is equivalent to specifying a linear function on its homogeneous columns \((r,1)\). Thus a singleton indicator extends precisely when its coordinate is zero in every even palette relation. If it extends, summing its values on an odd zero-sum relation evaluates \(f(0)\), and the sum is 1 precisely when that relation contains the hue. This proves the asserted seven/eight-hue conditions. The theorem excludes this diameter hue only in branches already known to be binary Sidon; in the remaining mixed seven-hue branches, the forced parallelogram is a necessary condition, not a full exclusion.