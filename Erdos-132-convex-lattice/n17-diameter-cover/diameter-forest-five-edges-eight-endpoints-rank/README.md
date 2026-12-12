# Five diameter edges on eight endpoints: palette dimension and strict long labels

**Proposition.** Suppose a seventeen-point Erdős–Pach #132 counterexample has a forest of diameter edges, exactly five such edges and exactly eight diameter endpoints. Up to similarities, the family with seven distinct endpoint distances has semialgebraic dimension at most three; the family with eight has dimension at most four. A specified eight-distance subfamily, in which no three of the pair-of-diameter label supports successively introduce a label, also has dimension at most three. Every candidate in the scope has at least 47 nondiameter pairs of length at least \(1/2\), and at least 43 strictly greater than \(1/2\), after normalizing the diameter to one. At least three common lengths exceed \(1/2\), and the smallest length is strictly larger than \(1/32\). These are necessary geometric restrictions, not an exclusion of the five-edge case.

The [eight-endpoint spectrum theorem](../diameter-forest-eight-endpoint-spectrum/README.md) already forces at least seven endpoint distances, and recovers finitely many isolated-point extensions over each endpoint geometry. The [diameter cover obstruction](../README.md) gives cover number at least four. By König's theorem the diameter forest therefore contains a matching of four edges, using all eight endpoints. The fifth edge joins two matching edges, so the nonisolated graph is \(P_4+K_2+K_2\). In particular the four-edge perfect matching is unique.

## 1. A strict cross-square bound

Consider any two disjoint unit diameter segments, with midpoints differing by \(p\), and unit directions \(u,v\). Put \(q=(u+v)/2,\ r=(u-v)/2\). The four cross differences are \(p\pm q,p\pm r\), while \(q,r\) are orthogonal, with squared norms \(A,B\) satisfying \(A+B=1\). In their unit axes write \(p=(x,y)\), \(s=|p|^2\). The constraints \(|p\pm q|,|p\pm r|\le1\) imply
\[
s\le\min(A,B),\qquad
|x|\le (B-s)/(2\sqrt A),\quad |y|\le (A-s)/(2\sqrt B).
\]
If one axis is zero, the first inequality already gives \(s=0\). Otherwise square the two coordinate bounds and add, obtaining
\[
4AB\,s\le B(B-s)^2+A(A-s)^2=(1-s)^2+AB(4s-3).
\]
Thus \(3AB\le(1-s)^2\). Since \(s\le A,B\), the identity \((A-s)(B-s)=AB-s(1-s)\) gives \(AB\ge s(1-s)\), so \(s\le1/4\). Equality requires \(\{A,B\}=\{1/4,3/4\}\) and \(p\) to equal the shorter vector up to sign, so one cross distance is zero. The endpoints are distinct. Thus \(s<1/4\) and the sum of the four cross squares is \(2+4s<3\). This argument does not require that the four cross pairs be non-diameters.

## 2. Exact label constraints with one additional diameter

Write the squared cross distances of a pair of matching edges \(AB,PQ\) as \((a,b,c,d)=(AP^2,BP^2,AQ^2,BQ^2)\). The twice-Gram determinant of \(B-A,P-A,Q-A\) vanishes:
\[
F=-\tfrac12\det
\begin{pmatrix}
2&1+a-b&1+c-d\\
1+a-b&2a&a+c-1\\
1+c-d&a+c-1&2c
\end{pmatrix}=0.
\]
The shorter angle of their projected directions has cosine \(|J|/2\), \(J=a+d-b-c\). The [ordinary four-dimer factor audit](../four-disjoint-diameters-four-parameter/README.md) applies to a pair whose four squares are strictly between zero and one. For any equality assignment, \(F\) has exactly one monic irreducible factor not excluded by a strict sign on the open box; its variables are exactly the labels used. Its leading coefficient in each variable never vanishes in the open box. Equal factors in the same labels give the same shorter angle. When all four labels differ, \(J\) is nonconstant and the gradients of that factor and \(J\) are not identically dependent. The companion script rechecks the needed portions of this audit.

There is one special pair of matching edges, with exactly one unit cross. Swap endpoint names to make \(a=1\). Apply the same factorization to the five equality partitions of \((b,c,d)\), testing all 13 surjections onto the fixed name sets of sizes one through three. There is again one retained irreducible factor with exactly the used variables and nonzero leading coefficient in every variable. None associates to an ordinary factor using that same set of labels. For example the all-distinct boundary factor, when \((b,c,d)=(x,y,z)\), is
\[
x^2y+xy^2-xyz-3xy+(z-1)^2.
\]
In the other representative placements \((x,x,y),(x,y,x),(y,x,x),(x,x,x)\), the retained factors up to scalar are, respectively, \((x-1)^2-y,\ x^2+xy^2-3xy-2x+1,\ x^2+xy^2-3xy-2x+1,\ x^2-3x+1\). The discarded affine factors have strict sign throughout the open box: their corner values have one weak sign, with at least one strict value, and every interior point is a convex combination with all weights positive. The exact checks use factorization and division over the rationals, not numerical samples.

There is also a geometric improvement over the ordinary audit for fixed four-label support. The three all-distinct cubic placements have pairwise differences of the form \(\pm(x-y)(z-w)(x+y+z+w-3)\), with the label pairs permuted. Both of the first factors are nonzero at distinct labels, and the last factor is strictly negative by Section 1. Consequently two ordinary pairs with the same four-label support always use the **same** factor and have the same shorter projective angle. This uses the cross-square bound rather than only matching the polynomials formally.

## 3. Dimension count

Fix an endpoint equality assignment, and let \(k\in\{6,7\}\) be its number of nonunit squared labels. There are six factors, one for each unordered pair of matching edges. The union of their label supports is all \(k\) labels. Each ordinary support has size at most four and the special one size at most three.

A successively introducing list of \(t\) supports gives dimension at most \(k-t\): select one new variable from each support in order and fix all other variables. No earlier equation uses a later selected variable. The nonvanishing leading coefficients then give a finite choice for each selected variable in order. A three-term list gives the claimed bounds for both \(k=6,7\). A four-term list also gives dimension at most three for \(k=7\).

If there is no three-term list, every two distinct supports together cover all \(k\) labels. Indeed one can order two distinct supports so that the second introduces a variable; if their union is not full then a support covering an absent label can be appended. There must be at least two supports since \(k>4\). Their complements are pairwise disjoint; for \(k=6\) the special complement has size at least three and each other complement at least two, and for \(k=7\) the bounds are four and three. In either case there are exactly two distinct supports \(S,T\), with the special row on \(S\).

For \(k=6\), if an ordinary row also occurs on \(S\), its factor is nonassociated to the special factor. Otherwise all five ordinary rows are on \(T\). They cannot have the same factor: their angle would then be identical on all five edges of \(K_4\) minus one edge, but a direction on the projective circle (circumference \(\pi\)) has at most two other directions at any given shorter angle. All four directions are distinct because an unoriented diameter direction determines its two unique support endpoints. Thus there are two nonassociated factors on at least one of \(S,T\). Their common algebraic zero set has codimension at least two on that support, by coprimality. An equation on the other support gives a third dimensional reduction by solving for any variable private to it. This proves dimension at most three.

For \(k=7\) in this chamber, \(|S|=3,|T|=4\) with \(S,T\) disjoint. All ordinary rows on \(T\) have the same factor, by the cross-square bound and the cubic difference identities. At least one ordinary row is on \(S\), since five equal-angle edges are impossible as just noted. Hence \(S\) has dimension at most one. Fix its label values. The shorter angles of all direction pairs of type \(S\) are then fixed. If the graph of edges of type \(S\) is connected, fix its first direction and walk along a spanning tree. Each step with a known shorter angle has at most two choices, so the unnamed angle on \(T\) has only finitely many values. If the graph is disconnected, every component has size at least two; otherwise a vertex of the complete graph would have three equal-angle \(T\) neighbors. Hence the component sizes are two and two. The four \(T\)-edges trace a cycle of equal shorter angles. The angle must be \(\pi/4\): it is strictly less than \(\pi/2\) since each direction has two such neighbors, and the four steps proceed with a consistent sign (otherwise a direction repeats), so four steps make one circuit of circumference \(\pi\).

For any of the finitely many \(T\)-angles thus allowed, its ordinary four-label factor and a signed value of \(J\) impose codimension at least two on \(T\). To verify this, change rational linear coordinates to use \(J\) as one variable. If the irreducible factor vanished identically at \(J=c\), all its coefficient polynomials in \(J\) would vanish at \(c\). At least one is nonzero, so \(c\) would be algebraic, and its minimal polynomial would divide them all. Irreducibility over the rationals would then force the factor to depend on \(J\) alone, contradicting the checked nonzero gradient minor. Thus every such fiber has dimension at most two, and the combined dimension is at most three.

For each fixed label assignment and values, place one matching edge at \((0,0),(1,0)\). Each other endpoint is one of at most two intersections of circles with the two specified radii about these centers. So endpoint coordinates contribute no extra dimension. Nor do the isolated points: since at most one common label is hidden on \(E\), each isolate either has three equal distances to distinct anchors (a circumcenter), or at least six known distances to \(E\), any three of which fix it by subtracting the circle equations. The anchors are noncollinear since all diameter endpoints are strict hull vertices. There are finitely many equality assignments and choices of these reconstructions. Thus the same dimension upper bounds hold for the full configurations up to similarity.

## 4. Portable long-distance count and ratio improvement

For any size-17 residual with a matching of \(r\) diameter edges and \(m\) diameter edges in all, a further point has a distance at least \(1/2\) to a member of each matched pair. Equality in the triangle inequality identifies that pair's midpoint as the only point with neither distance strictly greater. For a pair of matched edges, each of the four endpoints is a strict hull vertex and hence cannot be the other edge's midpoint. In the two-by-two array of cross distances every row and column therefore has some entry strictly greater than \(1/2\), giving at least two such entries. Count first the \(17-2r\) unmatched points against the matched edges, then the pairs between matching blocks; subtract at most \(m-r\) other diameters. This gives at least
\[
r(17-r)-m
\]
nondiameter pairs of length at least \(1/2\). At most \(r\) unmatched-point/matched-edge incidences are midpoint exceptions, so at least \(r(16-r)-m\) pairs are strictly longer than \(1/2\).

As there are seven common labels, each occurring at least 18 times, any two account for at most \(136-m-5\cdot18=46-m\) pairs, and any three at most \(64-m\). For \(r\ge4\), \(r(16-r)>46\), so at least three common labels are strictly above \(1/2\). For \(r\ge6\), \(r(17-r)>64\), so at least four are at least \(1/2\). By the [seventeen-point ratio theorem](../c7-five-deficit-ratio-complete/README.md#a-universal-distance-ratio-obstruction-at-seventeen-points) the smallest common length is accordingly \(>1/32\) for \(r\ge4\), or \(\ge1/16\) for \(r\ge6\). These conclusions are portable beyond forests, provided the matching hypothesis is met. In the present case \(r=4,m=5\), the weak and strict pair bounds are 47 and 43, and exactly three weakly long labels, if present, permit at most 59 such pairs.

## Replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The checker reproduces 75 ordinary assignments, 13 boundary assignments, all finite-fiber and same-support factor gates used above, the three determinant differences, and the exact midpoint and long-count arithmetic. No endpoint orientations or complete geometries are enumerated. In particular the positive-dimensional charts that remain are not claimed unrealizable.
