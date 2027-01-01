# The shortest string around six and seven equal disks: exact optima and uniqueness

Blake Stone — January 1, 2027

## Abstract

The finite equal-disk cluster problem asks for the minimum perimeter of the convex hull of \(N\) congruent nonoverlapping disks in the plane. The exact answer was known through five disks; the six- and seven-disk cases are explicitly left open in the recent historical survey of Qin Jiushao's 1247 bamboo-bundle problem. We prove that for unit-diameter disks the exact minima are \(\pi+4+\sqrt3\) and \(\pi+6\), respectively. Both optimizers are unique up to Euclidean isometry: the regular seven-disk hexagonal cluster with one outer disk removed, and the entire seven-disk cluster. The argument treats all placements, without a lattice or contact-graph hypothesis. Its only finite computer-assisted ingredient is an exact angular inequality for two disk centers on the same side of a hull edge. A standalone rational-arithmetic interval certificate covers its entire five-dimensional bounded parameter domain with 23,609 nodes and no unresolved boxes; its sine and cosine bounds are computed from rational series, not floating-point trigonometry.

## 1. Problem and theorem

Normalize the disk diameter to one. Let \(c_1,\ldots,c_N\in\mathbb R^2\) satisfy \(|c_i-c_j|\ge1\) for distinct indices. Write
\[
 K=\operatorname{conv}\{c_1,\ldots,c_N\},\qquad P=\operatorname{per}K.
\]
The convex hull of the disks themselves is \(K+\frac12 B^2\), where \(B^2\) is the closed unit disk. Steiner's perimeter formula gives the taut-string length
\[
 L=P+\pi .
\qquad \text{(1)}
\]
Here for a segment of length \(d\) the perimeter is \(2d\), also consistent with (1).

**Theorem.** Among all unit-diameter equal-disk clusters with \(N=6\) or \(N=7\),
\[
 \min L_6=\pi+4+\sqrt3,\qquad
 \min L_7=\pi+6.
\qquad \text{(2)}
\]
For six disks the unique center arrangement up to Euclidean isometry and permutation is a center and five of the six vertices of a regular unit-radius hexagon. For seven disks it is the center and all six vertices of that hexagon.

The results concern the first two open cluster sizes from the historical survey *Forgotten open questions* (Hexagon 2612.07480, §3, PDF pp. 7–8, [historical problem and modern formulation](https://hexagonmath.org/pdf/2612.07480v1#page=8)). Qin Jiushao's *Mathematical Treatise in Nine Sections* (1247), volume 9, part 1, problem 74, counted bundled bamboo with hexagonal outer rings. The survey makes explicit the modern shortest-string problem, asks whether the six-disk regular cluster minus a corner is optimal, and includes the seven-disk regular cluster as the first hexagonal case. This is a modern formulation inspired by the ancient problem, not an assertion that Qin formulated the present six-disk problem literally.

The recent primary paper by J. Ayala Hoffmann and F. Henry Vilaxa, *Intrinsic Geometry of Hard Disk Clusters*, [arXiv:2608.06513v1](https://arxiv.org/pdf/2608.06513), Theorem 6.1, settles the five-disk case (in radius-one normalization) by a finite contact/hull analysis. Its abstract and §6 were checked directly; we credit that result, and do not claim a first solution for \(N\le5\). The present approach for the next two sizes is independent of contact graph enumeration. We also use the classical planar packing inequality of Oler (1961), as restated by Folkman and Graham (1969). No result is claimed for \(N\ge8\).

## 2. Angular inequalities and elementary geometry

Suppose \(A,B,p\in\mathbb R^2\), \(|AB|=\ell\ge1\), \(|Ap|,|Bp|\ge1\), and \(\theta=\angle ApB\in[0,\pi]\). Then
\[
 \ell\ge\max\{1,2\sin(\theta/2)\}.
\qquad \text{(3)}
\]
Indeed for \(r=|Ap|\) and \(s=|Bp|\),
\[
 \ell^2=(r-s)^2+2rs(1-\cos\theta)\ge2(1-\cos\theta).
\]
If \(\theta>0\), equality in the sine bound forces \(r=s=1\).

We also need the following two-center angular estimate. It is deliberately weaker than the numerically suggested optimal bound, to permit a small exact certificate with comfortable margins.

**Lemma 1 (Exact two-center angular bound).** Let \(A,B,p,q\in\mathbb R^2\) be four distinct points with all six mutual distances at least one. Suppose \(p,q\) lie in the same closed half-plane bounded by the line \(AB\), and their distances from the chord midpoint \((A+B)/2\) are at most three. With \(\ell=|AB|\), one has
\[
 \angle ApB+\angle AqB\le \pi(\ell-9/20).
\qquad \text{(4)}
\]
The full finite proof of this inequality is in §§4–5 and the accompanying exact checker.

In particular, if a convex polygon \(K\) of perimeter \(P\le6\) has \(h\) extreme vertices from a unit-separated packing and contains at least two additional packing centers \(p,q\) that are not extreme vertices, then (4), applied to each consecutive hull edge, gives
\[
 P\ge4+\frac9{20}h .
\qquad \text{(5)}
\]
To justify the hypotheses and summation: any two points of a convex polygon have separation at most \(P/2\). One way to see this is that the diameter is attained by two vertices, and either of the two boundary paths between those vertices is at least their distance. Thus the two distances to any chord midpoint are at most three by convexity of the norm. The hull supporting line for each edge puts \(p,q\) in the same closed half-plane. The angles subtended by the boundary edges at any non-extreme point of \(K\) sum to \(2\pi\). For an interior point this is the ordinary winding sum of the cyclic radial gaps. For a boundary nonvertex point, it belongs to the relative interior of one edge, so that edge subtends \(\pi\) and the remaining chain subtends the other \(\pi\) by convexity. All angles remain well-defined because no packing centers coincide. Summing (4) therefore gives \(4\pi\le\pi(P-9h/20)\), which is (5).

For use when the hull has very few vertices, recall Oler's packing inequality:
\[
 N\le \frac{2}{\sqrt3}|K|+\frac12P+1.
\qquad \text{(6)}
\]
It holds for unit-separated points in a compact planar convex set. See N. Oler, *An inequality in the geometry of numbers*, Acta Math. 105 (1961), 19–48, and J. H. Folkman and R. L. Graham, *A packing inequality for compact convex subsets of the plane*, Canad. Math. Bull. 12 (1969), 745–752, [DOI 10.4153/CMB-1969-096-7](https://doi.org/10.4153/CMB-1969-096-7). We will also use the elementary largest-area bounds \(|K|\le P^2/(12\sqrt3)\) for triangles and \(|K|\le P^2/16\) for quadrilaterals. The former follows from Heron's formula and AM–GM. The latter follows from Bretschneider's area formula and AM–GM on the four factors \(s-a,s-b,s-c,s-d\), where \(s=P/2\), and also bounds triangular hulls.

## 3. Proof of the exact optima

Both claimed arrangements exist: place the seven centers at the origin and the six unit vectors at multiples of \(\pi/3\), and remove one outer center for the six-center arrangement. All pair separations are at least one. The seven-center hull has six unit edges (the center is interior); for six centers the hull has four unit edges and one chord of angle \(2\pi/3\) and length \(\sqrt3\). Thus the candidate center-hull perimeters are \(6\) and \(P_6=4+\sqrt3\), respectively.

### Six centers

It is sufficient to consider configurations with \(P\le P_6<6\), because any larger perimeter cannot improve the candidate. Let \(h\) be the number of extreme vertices of \(K\).

If \(K\) is a segment then the six separated centers on that segment force \(P\ge10\), impossible. If \(h=6\), each hull edge has length at least one, so \(P\ge6>P_6\). If \(h=3\), inequality (6) and the triangular area bound give
\[
 N\le \frac{P^2}{18}+\frac P2+1
 \le \frac{73+17\sqrt3}{18}<6 .
\]
The last strict inequality follows from \(17\sqrt3<35\), since \(867<1225\). This is impossible. If \(h=4\), there are two non-extreme centers, and (5) gives
\[
 P\ge 4+4\cdot9/20=29/5>4+\sqrt3
\]
because \(9/5>\sqrt3\). This is also impossible.

It remains that \(h=5\), with one non-extreme center \(p\). If \(p\) is on the hull boundary, the edge that contains it has length at least two (its two pieces from \(p\) to the endpoints have length at least one), and the four other edges each have length at least one, giving \(P\ge6\). Thus \(p\) is interior. Write the five radial gaps between consecutive hull vertices about \(p\) as \(\theta_1,\ldots,\theta_5\). They are in \((0,\pi)\) and sum to \(2\pi\). By (3),
\[
 P\ge\sum_{i=1}^5\max\{1,2\sin(\theta_i/2)\}.
\qquad \text{(7)}
\]
The minimum of this expression over \(0\le\theta_i\le\pi\), \(\sum\theta_i=2\pi\), is \(4+\sqrt3\), with equality only when the five angles are, in some cyclic order,
\[
 \pi/3,\ \pi/3,\ \pi/3,\ \pi/3,\ 2\pi/3.
\qquad \text{(8)}
\]
Here is a short exact argument. If one angle is below \(\pi/3\), another is above \(\pi/3\) since the sum exceeds \(5\pi/3\). Transfer a positive amount from the larger to the smaller until one of them reaches \(\pi/3\), keeping the larger at least \(\pi/3\). The smaller contributes the constant one, while the larger contribution strictly decreases (the sine function is strictly increasing up to \(\pi/2\) in its argument). Thus no minimizer has an angle below \(\pi/3\). Once all are at least \(\pi/3\), their excess sum is \(\pi/3\). Strict concavity of \(2\sin(\theta/2)\) on this interval implies the minimum on the excess simplex is attained exactly at its vertices, i.e. all excess in one angle. Strict concavity excludes a nonvertex minimizer by expressing it as a nontrivial convex combination of vertices. This proves (8).

At equality in (7), every short angular gap \(\pi/3\) has unit chord, and equality in (3) forces the distances of each of its endpoints to \(p\) to equal one. Every hull vertex is incident to at least one short gap, so all five lie on the unit circle around \(p\). Formula (8) now identifies the configuration uniquely as the regular hexagon with exactly one corner omitted, with \(p\) its center. This proves both optimality and uniqueness for six centers.

### Seven centers

Similarly restrict to \(P\le6\). Collinearity gives \(P\ge12\). If \(h=7\), then \(P\ge7\). If \(h\le4\) with nonzero area, the area bound for triangles and quadrilaterals, together with (6), gives
\[
 N\le \frac{P^2}{8\sqrt3}+\frac P2+1
 \le 4+\frac{9}{2\sqrt3}<7,
\]
since \(9<6\sqrt3\). If \(h=5\), use the two non-extreme centers in (5) to obtain \(P\ge 4+45/20=25/4>6\).

Only \(h=6\) remains, with one non-extreme center \(p\). All six hull edges have length at least one, hence \(P=6\) and every edge length is one. The additional center must be interior, since otherwise a hull edge would have length at least two. The six radial gaps about \(p\) sum to \(2\pi\), and each is at most \(\pi/3\) by (3). Thus all six equal \(\pi/3\), and equality in (3) forces every vertex to have distance one from \(p\). This is exactly the regular hexagon and its center. Equation (1) completes (2).

## 4. Finite angular certificate: continuous domain and rational inequalities

For reproducibility we explain the full certificate, independently of program syntax. The verifier is the adjacent standalone JavaScript file \(\texttt{exact-angular-cover.js}\). The constants below are intentionally modest, and no approximation to a transcendental value is trusted without a rational interval enclosure.

By an isometry place \(A=(-h,0)\), \(B=(h,0)\), and \(p=(x,y),q=(X,Y)\) in the upper closed half-plane. We may interchange \(p,q\) to ensure \(y\le Y\), and reflect about the vertical axis to ensure \(x\le0\). These symmetries preserve all six distances and the unordered angle sum. If \(2h\ge49/20\), the right-hand side of (4) is at least \(2\pi\), which bounds the sum of two ordinary angles. Thus only
\[
 \frac12\le h\le\frac{49}{40},\quad -3\le x\le0,\quad
 -3\le X\le3,\quad 0\le y,Y\le3,\quad y\le Y
\qquad \text{(9)}
\]
need be covered. The midpoint-distance bound is used only for this coordinate box.

For a point \((x,y)\) in the upper half-plane the angle \(\alpha=\angle ApB\in[0,\pi]\) is the polar angle of the vector
\[
 (D,C)=(x^2+y^2-h^2,\ 2hy).
\qquad \text{(10)}
\]
This follows from the dot product and the absolute planar cross product of \(A-p,B-p\). The vector cannot vanish at a feasible point: its Euclidean magnitude is \(|Ap|\,|Bp|\ge1\). In addition the two endpoint distance constraints give the exact improvement
\[
 D=\frac{|Ap|^2+|Bp|^2}{2}-2h^2\ge1-2h^2.
\qquad \text{(11)}
\]

Use integer box coordinates in units \(1/Q\), where \(Q=8192\). The starting intervals contain (9), the upper endpoint for \(h\) rounded upward to \(\lceil49Q/40\rceil\). Each box has coordinate intervals
\([h_0,h_1],[x_0,x_1],[y_0,y_1],[X_0,X_1],[Y_0,Y_1]\) in those units.

For integer endpoints \(a\le b\), denote by \(m(a,b)\) and \(M(a,b)\) the minimum and maximum of \(z^2\) on \([a,b]\); the former is zero if the interval contains zero, otherwise the smaller endpoint square, and the latter always the larger endpoint square. The geometric exclusions test precisely whether \(y_0>Y_1\) or an upper bound on one of the five squared distances other than \(AB\) is strictly below \(Q^2\). For example \(|p-A|^2\), in squared integer units, is at most \(M(x_0+h_0,x_1+h_1)+y_1^2\), and \(|p-q|^2\) is at most \(M(x_0-X_1,x_1-X_0)+M(y_0-Y_1,y_1-Y_0)\). Every such exclusion therefore rules out the entire box, and equality distances are never discarded.

For any remaining box and feasible \(p\), equations (10)–(11) bound the angle vector in the same squared integer units by
\[
 D\ge D_-:=\max\{m(x_0,x_1)+y_0^2-h_1^2,\ Q^2-2h_1^2\},
 \qquad C_-=2h_0y_0\le C\le C_+=2h_1y_1.
\qquad \text{(12)}
\]
An angle upper bound is certified on a grid of \(m=512\) bins between zero and \(\pi\). Suppose for a bin index \(k\in\{1,\ldots,m-1\}\) we have rational intervals for \(\sin(k\pi/m)\) and \(\cos(k\pi/m)\) with common denominator \(S=2^{20}\) and integer endpoints \(s_-,s_+\) and \(c_-,c_+\). With \(s_*=s_-\) if \(D_-\ge0\), \(s_*=s_+\) otherwise, and \(C_*=C_+\) if \(k\le m/2\), \(C_*=C_-\) otherwise, the integer test
\[
 s_*D_--c_+ C_*\ge0
\qquad \text{(13)}
\]
suffices for \(\alpha\le k\pi/m\). Indeed the sine is nonnegative, so its product with \(D\) is at least \(s_*D_-/S\); the cosine's sign selects the indicated \(C\) endpoint, giving the lower bound \(-c_+ C_*/S\) on the other term. Hence (13) verifies \(\sin(k\pi/m)D-\cos(k\pi/m)C\ge0\), which is \(\sin(k\pi/m-\alpha)\ge0\) after division by the positive norm of the vector. Since \(0<k\pi/m<\pi\) and \(0\le\alpha\le\pi\), the difference lies strictly between \(-\pi\) and \(\pi\); nonnegativity therefore implies the asserted angle ordering. The angle \(\pi\) is always an unconditional upper bound, including possible collinear configurations. The binary search starts with this bound and only replaces it by bins passing (13). It does not need an assumption that the rounding-level tests are monotone.

Let \(k_p,k_q\) be the upper-bin indices thereby verified for the two points in a box. The exact integer inequality
\[
 20Q(k_p+k_q)\le m(40h_0-9Q)
\qquad \text{(14)}
\]
proves (4) throughout the feasible part of the box, by division by \(20Qm\) and multiplication by \(\pi\). Thus a box is either geometrically excluded, certified by (14), or subdivided. No floating estimate of its objective value enters the proof.

## 5. Rational trigonometry, cover verification and execution

All angular table intervals used in (13) are constructed by integer arithmetic. For clarity, the following details are sufficient to reproduce their enclosures.

1. Let \(T=2^{64}\) be an internal fixed-point scale. For \(r=5,239\), use the first 32 terms of
\[
 \arctan(1/r)=\sum_{j\ge0}\frac{(-1)^j}{(2j+1)r^{2j+1}}.
\]
Each term is enclosed after multiplication by \(T\) between its integer floor and ceiling, with signs handled by interval addition. The first omitted term is positive, and its ceiling is added to the upper endpoint, using the alternating-series remainder. The rational Machin identity
\[
 \pi=16\arctan(1/5)-4\arctan(1/239)
\]
then gives the integer enclosure for \(T\pi\). The identity follows by taking the tangent of \(4\arctan(1/5)-\arctan(1/239)\): it equals one and the angle lies in \((0,\pi/2)\). The program checks that the resulting interval lies within \((3T,4T)\).

2. For each bin use floor and ceiling multiplication/division to enclose \(Tk\pi/m\). Evaluate the sine series through degree 39 and cosine through degree 40 at this interval. Powers are formed by positive interval multiplication with division by \(T\) and outward integer rounding; coefficients are divided by exact factorials, with alternating signs combined by interval arithmetic. The absolute first-omitted-term bound is less than \(1/T\) for both series, checked directly as the exact integer inequalities
\[
 4^{41}T<41!,\qquad4^{42}T<42!.
\]
The alternating terms decrease in the relevant tail because the argument lies in \([0,4)\). Expand the resulting enclosure by one internal unit in each direction, then convert to the smaller denominator \(S\) by exact signed floor and ceiling. At bin indices zero, \(m/2\), and \(m\) use the exact trigonometric values.

3. All operations generating the angular table use JavaScript integer BigInt. The subsequent box arithmetic uses exactly representable integers in the JavaScript Number format, not a floating approximation to trigonometric values. For example squared distances have coordinate differences bounded by \(6Q\), and \(D_-\) in (12) has absolute value less than \(2^{31}\), while \(C_\pm<2^{29}\). The table entries have magnitude at most \(S+1<2^{21}\), so both products and their difference in (13) are strictly within the exact-integer range \((-2^{53},2^{53})\). The integer comparison (14), all distance tests, rounding of box midpoints, and interval endpoints are also far within this range. Division by two in box subdivision yields exactly an integer or half-integer before taking its floor; the starting upper endpoint is constructed via integer ceiling division. The checker also explicitly tests the exact-integer range of (13).

4. Subdivision selects a coordinate of greatest box width (weight three for the \(h\)-coordinate); it splits at the integer floor midpoint into two closed boxes, both retaining the common boundary. The weight is an efficiency convention only. Each accepted leaf has an exact exclusion or an exact inequality as described, and failure to find an interior integer midpoint of a still-unresolved box is a hard error. Thus the finite exhaustion certifies all of (9), including its boundaries. The checker verifies the binary-tree accounting identities \(n_{\rm nodes}=2n_{\rm splits}+1\) and \(n_{\rm excluded}+n_{\rm angle}=n_{\rm splits}+1\).

The complete exact execution gives:
\[
\begin{array}{lr}
\text{visited nodes}&23609\\
\text{geometric exclusions}&4135\\
\text{angle-inequality leaves}&7670\\
\text{subdivisions}&11804\\
\text{maximum depth}&33\\
\text{unresolved or remaining boxes}&0
\end{array}
\]
This is a deterministic, exhaustive rational interval computation, not randomized sampling or a numerical minimization of disk placements. Since all subdivision and angle acceptance decisions are exact, the certificate proves Lemma 1 on the entire continuous parameter domain, and the preceding geometric proof establishes the exact minima and their optimizer classifications.

## 6. Scope and source summary

The six- and seven-center results are not restricted to contact graphs, lattice packings, generic configurations, or strict interior centers. The one computer-assisted lemma covers all admissible endpoint contacts and same-side collinear limiting cases. The bound is weaker than a potential sharp two-center angular inequality, which is left open. The full proof does not require that sharper bound, nor does it assert the optimum for eight or more disks.

Primary historical and modern sources: Qin Jiushao, *Mathematical Treatise in Nine Sections* (1247), vol. 9, part 1, problem 74; *Forgotten open questions*, Hexagon 2612.07480, §3, PDF pp. 7–8; N. Oler (1961) and Folkman–Graham (1969), packing inequality; A. Schürmann, *On packing spheres into containers*, Discrete Comput. Geom. 28 (2002), 389–403, finite packing context; J. Ayala Hoffmann and F. Henry Vilaxa (2026), arXiv:2608.06513v1, Theorem 6.1, exact five-disk prior. The recent primary and current targeted searches found no exact six/seven theorem; the source survey explicitly states these cases as open. The proof advances that exact scope only.

Final verification receipt (January 1, 2027): the complete mathematical proof and interval checker were independently reconstructed by the root, discovery, prior and combinatorics reviewers. Four independent exact V8/JavaScript executions reproduced the stated cover counts with no unresolved box. Fresh own-repository full-tree screening at commit d536a9c, WRS 14,045 and AIRR 5,212 broad source/semantic scans, and current primary searches found no prior exact six- or seven-disk result. The directly read Ayala Hoffmann–Henry Vilaxa Theorem 6.1 concerns five disks, and the historical survey explicitly leaves these next two cases open. No lattice restriction or external priority assertion beyond the stated scoped literature checks is used.
