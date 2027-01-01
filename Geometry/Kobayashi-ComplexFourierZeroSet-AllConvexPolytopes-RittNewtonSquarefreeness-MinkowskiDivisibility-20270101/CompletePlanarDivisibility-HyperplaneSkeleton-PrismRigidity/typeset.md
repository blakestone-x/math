# Complete planar Fourier-zero inclusion and the hyperplane skeleton of arbitrary convex bodies

Blake Stone — January 1, 2027

## Abstract

We give two exact structural refinements of the complex Fourier–Laplace zero-set problem. First, for two full-dimensional planar convex polygons \(P,Q\), one-sided inclusion of the complex zero set of \(Q\) in that of \(P\) has a complete classification: unless \(Q\) is a parallelogram, \(P\) is a translate of \(Q\); if \(Q\) is a parallelogram, \(P\) is a translated parallelogram with the same two edge directions, whose two side lengths are positive integer multiples of those of \(Q\). The conclusion follows from the companion Ritt–Newton divisibility theorem together with a rational edge coefficient relation and planar closure geometry. Second, for an arbitrary full-dimensional convex body in any dimension, we classify every complex affine hyperplane contained in its Fourier–Laplace zero set. Such hyperplanes occur exactly in the directions of affine interval factors, at their nonzero imaginary lattice frequencies. These prism directions are linearly independent, encode their exact chord lengths, and yield a canonical maximal interval product decomposition. In particular if \(Q\) is a parallelotope and \(P\) is an arbitrary convex body, complex zero-set inclusion already forces the expected integer-sided parallelotope. This last theorem does not require both bodies to be polytopes.

## 1. Convention, source and the companion input

Write
\[
 F_P(z)=\int_Pe^{\langle z,x\rangle}\,dx,\qquad
 \mathcal Z(P)=\{z\in\mathbb C^d:F_P(z)=0\}
 \tag{1}
\]
for the Laplace-frequency form of the complex Fourier transform, with the complex bilinear pairing. The usual Fourier convention corresponds to a fixed imaginary change of frequency. Any common invertible real affine change of the bodies preserves the zero-set inclusion relation: the transform changes by a constant Jacobian, a nonzero exponential translation factor, and an invertible linear change of frequency. The underlying historical problem is Kobayashi's 1986 question, as restated by G. Bianchi, arXiv:1312.7816, Problem 2 (Proc. Lond. Math. Soc. 2016), on recovering convex bodies up to translation from the complex zero set *without multiplicities*. This note studies the stronger one-sided inclusion relation in two settings.

For the polygon theorem we use the preceding companion *Complex Fourier zero sets determine convex polytopes: the Kobayashi problem in all polyhedral dimensions*, which establishes the following fully arbitrary-dimensional result by Ritt's entire-quotient theorem and the squarefreeness of vertex-supported Laurent polynomials. If \(P,Q\) are full-dimensional convex polytopes and their line zero sets satisfy
\(\{t:F_Q(tu)=0\}\subseteq\{t:F_P(tu)=0\}\)
in a pairwise-generic real direction \(u\), then \(P=Q+R\) for some convex polytope \(R\), possibly of lower dimension. The set of pairwise-generic directions is conull for the specified pair. Moreover in the finite Laurent group algebra containing their line-restriction exponential sums and the Ritt quotient exponents, one has the actual divisibility
\[
 f_Q\mid f_P,\qquad
 f_P(t)=t^dF_P(tu)=\sum_{v\in\operatorname{vert}P} c_{P,v}(u)e^{t\langle u,v\rangle},
 \tag{2}
\]
and the analogous expression for \(Q\). Every vertex coefficient is nonzero at this generic \(u\) and rational in the components of \(u\). There is a real-linear map from the formal Newton lattice back to \(\mathbb R^d\) sending the exponents of original vertices to those vertices. Consequently for any common exposing normal \(\eta\), the exposed face polynomials divide after pulling \(\eta\) back by this real linear map. For edges the face polynomials are binomials on parallel formal lattice segments, whose length ratio is a positive integer. These are the exact already-established inputs, not claimed anew. We will use the resulting binomial *coefficient* identity, which was not needed for the earlier uniqueness theorem.

The second, all-convex-body hyperplane theorem is independent of those polyhedral inputs.

## 2. Complete classification for polygons

**Theorem 1.** Let \(P,Q\subset\mathbb R^2\) be full-dimensional convex polygons. Then \(\mathcal Z(Q)\subseteq\mathcal Z(P)\) if and only if one of the following holds:

(i) \(Q\) is not a parallelogram and \(P=Q+a\) for some translation \(a\);

(ii) \(Q\) is a parallelogram and \(P\) is a translate of a parallelogram with the same two edge directions as \(Q\), and both corresponding side lengths are positive integer multiples of the respective lengths of \(Q\).

The necessity even follows if the one-dimensional complex zero-set inclusion is given on a positive-spherical-measure set of real directions. In either case the global inclusion then holds. Thus this is a complete one-sided classification in the planar polyhedral class, not just equality-of-zero-sets uniqueness.

**Proof.** Fix a counterclockwise cyclic labeling of the vertices of \(Q\), \(q_1,\ldots,q_n\), with maximal nondegenerate edges \(e_i=q_{i+1}-q_i\); indices are read modulo \(n\). In a convex polygon with maximal edges, all exterior turns are strictly between zero and \(\pi\), and the oriented edge directions occur only once. Write \(L_i(u)=\langle u,e_i\rangle\), \(d_i=\det(e_{i-1},e_i)>0\). By the two-dimensional tangent-cone coefficient formula for the vertex sum (2),
\[
 c_{Q,q_i}(u)=-\frac{d_i}{L_{i-1}(u)L_i(u)},\qquad
 -\frac{c_{Q,q_i}(u)}{c_{Q,q_{i+1}}(u)}
   =-\frac{d_i}{d_{i+1}}\frac{L_{i+1}(u)}{L_{i-1}(u)}=:r_{Q,i}(u).
 \tag{3}
\]
For completeness, the cone at \(q_i\) is generated by \(-e_{i-1},e_i\). The integral of its translated-to-zero exponential transform in a convergence chamber is
\(\det(e_{i-1},e_i)/[-L_{i-1}L_i]\), by integrating independently in the two cone coordinates. The classical vertex expression (or the tangent-cone limiting calculation in the companion proof on the chamber where this vertex is strictly exposed) identifies this with the rational coefficient. Both sides are rational functions and agree on the open strict exposure chamber, hence identically. This gives (3), including the sign.

Call an edge **prismatic** for this planar proof if its two neighboring edges are parallel, hence antiparallel in their oriented directions (the same oriented direction cannot appear twice in the cyclic list). For such an edge \(e_{i+1}=-\alpha e_{i-1}\), \(\alpha>0\), and \(d_{i+1}=\alpha d_i\), so \(r_{Q,i}=1\). For a nonprismatic edge, \(r_{Q,i}\) is a nonconstant ratio of two nonproportional real linear forms, with a simple zero and a simple pole in their factorization. The corresponding assertions and formula hold for \(P\).

Take the hypotheses of global inclusion, or inclusion on a positive-measure set of directions. By conull genericity in the companion result there is a pairwise-generic direction with that inclusion. Thus \(P=Q+R\), \(R\) a convex polytope, and the normal fan of \(P\) refines that of \(Q\). In dimension two this means every oriented edge direction of \(Q\) appears in \(P\): if a normal exposes an edge of \(Q\), the exposed face of \(P=Q+R\) is that edge translated by a point or added to a segment perpendicular to the same normal, so is an edge with that oriented direction. We pair each edge \(e_i\) of \(Q\) with the unique parallel oriented edge \(e_i'\) of \(P\). The companion theorem gives \(e_i'=k_i e_i\) with a positive integer \(k_i\).

For every generic real \(u\) in the family where inclusion holds, Laurent divisibility (2) and the face product along this edge give a binomial divisibility in the appropriate primitive direction \(Y\):
\[
 c_{Q,q_i}(u)+c_{Q,q_{i+1}}(u)Y^m
     \mid c_{P,p_i}(u)+c_{P,p_i'}(u)Y^{m k_i}.
 \tag{4}
\]
Here \(p_i,p_i'\) are the initial and terminal vertices of the oriented edge \(e_i'\), and temporary common monomials are units and have been suppressed. The primitive exponent can depend on the enlarged lattice, but its two positive integer exponents have ratio \(k_i\), the fixed geometric length ratio. Indeed both formal exposed faces have exactly their two vertex exponents, share the primitive direction by Newton face addition, and project to the corresponding geometric edges; division of binomials gives the integral length ratio as in the companion theorem. Evaluating (4) at any root of its left binomial yields the more precise coefficient relation
\[
 r_{P,i'}(u)=r_{Q,i}(u)^{k_i}.
 \tag{5}
\]
The notation \(r_{P,i'}\) denotes the quantity in (3) for the paired edge in \(P\), using its own preceding and following edges. This rational identity holds on every pairwise-generic direction from the given inclusion family, hence on a positive-measure subset of the circle. Clearing the denominators gives a homogeneous polynomial identity, valid identically since a nonzero real homogeneous polynomial cannot vanish on a positive-measure subset of the sphere. Thus (5) holds as an identity of rational functions in the two components of \(u\), not merely a numerical equality at one projected direction.

Suppose first that \(e_i\) is nonprismatic. The corresponding \(r_{Q,i}\) has factor valuations \(+1\) and \(-1\) at two distinct linear forms, respectively. Raising to \(k_i\) multiplies these valuations by \(k_i\). The simple ratio formula (3) for \(P\) is either the constant 1 (impossible by (5) here) or has only the simple valuations \(+1,-1\) at two distinct linear forms. Unique factorization in \(\mathbb C[u_1,u_2]\) therefore forces \(k_i=1\) and matching zero and pole linear factors. In particular the preceding edge of \(P\) at \(e_i'\) is parallel to \(e_{i-1}\), and its following edge is parallel to \(e_{i+1}\), by the denominator and numerator factors of (3). These are the *same* oriented directions: the fan of \(P\) contains the oriented directions of the neighbors of \(Q\), and the immediate preceding/following edge of \(P\) must lie in the closed intervening angular interval up to the corresponding direction of \(Q\); each interval has length less than \(\pi\), so the opposite parallel orientation cannot lie in it. Consequently \(P\) has no extra edge direction adjacent to either side of the paired nonprismatic edge.

If \(e_i\) is prismatic, (5) gives \(r_{P,i'}=1\), so by (3) its two neighbors in \(P\) are antiparallel as well. Lift the angles of the three consecutive \(Q\)-edge directions to real numbers \(\theta_{i-1}<\theta_i<\theta_{i+1}\). Prismaticity means \(\theta_{i+1}-\theta_{i-1}=\pi\): their two successive exterior turns are each less than \(\pi\), so the positive sum less than \(2\pi\) between antiparallel directions is exactly \(\pi\). Because the fan of \(P\) refines that of \(Q\), its immediate preceding direction at the paired edge lies in \([\theta_{i-1},\theta_i)\), and following direction in \((\theta_i,\theta_{i+1}]\). Their antiparallel separation must be exactly \(\pi\) and can be so only if both coincide with the endpoints of the full interval. Thus no extra edge occurs adjacent to a prismatic edge either.

Every gap between successive \(Q\)-edge directions is therefore empty of additional \(P\)-edge directions. Hence the two polygons have the exact same normal fan, not just one refining the other. We can now label the oriented edge vectors of \(P\) cyclically as \(e_i'=k_i e_i\), with the same \(n\), where \(k_i=1\) for every nonprismatic edge. Both polygon edge cycles close, so
\[
 0=\sum_i(e_i'-e_i)=\sum_{i\ {\rm prismatic}}(k_i-1)e_i,\qquad k_i-1\ge0 .
 \tag{6}
\]

We finish by examining the possible sets of prismatic edges in a convex polygon. Let \(\delta_i\in(0,\pi)\) be the exterior turn from \(e_i\) to \(e_{i+1}\), with \(\sum_i\delta_i=2\pi\). Prismaticity of \(e_i\) is exactly \(\delta_{i-1}+\delta_i=\pi\).

* If \(n=3\), no edge is prismatic, as any two of the three positive exterior turns sum to more than \(\pi\) (the remaining turn is less than \(\pi\)).
* If \(n\ge5\), two different nonadjacent prismatic indices would consume four distinct turns whose sum is already \(2\pi\), impossible because at least one remaining turn is positive. Thus any two prismatic indices must be adjacent. In a cycle of length at least five this permits at most two indices; when two exist their edge directions are separated by one exterior turn strictly less than \(\pi\). Their nonnegative span cannot contain zero except trivially, as a unit vector bisecting their directions has positive scalar product with both. Equation (6) therefore gives \(k_i=1\) on all prismatic edges.
* If \(n=4\), one prismatic index implies its opposite index is prismatic as well, by subtracting its pair of turns from the total \(2\pi\). Two adjacent prismatic indices imply all four are prismatic: their equations force alternating equal turns and consecutive pair-sums \(\pi\). All four being prismatic is precisely the parallelogram case. If the quadrilateral is not a parallelogram, its prismatic set is either empty or just one opposite pair of indices. In the latter case these two corresponding edge vectors are *not* parallel to each other: their being antiparallel would make both opposite pairs parallel, hence the quadrilateral a parallelogram. A nonnegative combination of two nonantiparallel vectors cannot vanish except trivially. Thus (6) again forces every \(k_i=1\) for a nonparallelogram.

This gives \(P\) and \(Q\) identical oriented cyclic edges unless \(Q\) is a parallelogram; identical edge cycles determine a polygon up to translation by successive addition of the edge vectors. If \(Q\) is a parallelogram, the fan equality shows that \(P\) also is one with the same two directions. Opposite vectors of each parallelogram are negatives, so the integer factors \(k_i\) coincide in each opposite pair; there are exactly two independent positive integer factors.

Conversely a translate multiplies the transform by a nonzero exponential and preserves the zero set. For parallelograms, an invertible real affine map reduces the statement to axis-aligned rectangles, whose transforms are the product of two interval transforms \((e^{az}-1)/z\) with the removable value \(a\) at zero. Each interval has the nonzero imaginary lattice zeros \(2\pi i\mathbb Z/a\) except zero, so replacing \(a\) by a positive integer multiple contains all original zeros. This proves one-sided global inclusion in the specified parallelogram cases and completes the classification. \(\square\)

The use of coefficient identity (5) explains why geometric Minkowski summand and integer-edge conditions alone are weaker: a nonparallelogram polygon may have a Minkowski multiple with integral edge ratios, but the nonconstant rational coefficient ratios rule out zero inclusion.

## 3. Hyperplane zeros of an arbitrary convex body

We now work without any polyhedral assumption. Let \(K\subset\mathbb R^d\) be a full-dimensional convex body. For a real unit vector \(e\) we say \(K\) is an **affine prism in direction \(e\)** if
\[
 K=B+[0,L e]
 \tag{7}
\]
for some \(L>0\) and a relative-full-dimensional compact convex base \(B\) lying in a real affine hyperplane transverse to \(e\). The base need not be orthogonal to \(e\), nor a polytope. The geometric chord length of every interior fiber parallel to \(e\) is then exactly \(L\). This characterization and its converse follow below. A direction is unoriented (so replacing \(e\) by \(-e\) changes the selected lower base but not the direction or length).

**Theorem 2 (hyperplane skeleton).** The complete collection of complex affine hyperplanes contained in \(\mathcal Z(K)\) is exactly the following:
\[
 \left\{\,\{z\in\mathbb C^d:\langle z,e_j\rangle=2\pi i n/L_j\}:
               j=1,\ldots,k,\ n\in\mathbb Z\setminus\{0\}\,\right\}.
 \tag{8}
\]
Here the \(e_j\) are a selection of unit representatives of all distinct affine-prism directions of \(K\), with their respective chord lengths \(L_j\), and \(k\le d\). In particular these directions are linearly independent. They and their actual lengths are recovered from the hyperplane skeleton of the complex null set, without zero multiplicities.

Moreover \(K\) has an exact maximal interval-factor representation
\[
 K=B+\sum_{j=1}^k[0,L_j e_j],
 \tag{9}
\]
where \(B\) is full dimensional in a complementary affine space of dimension \(d-k\), and has no further prism direction in that space. The direct interval factors are determined by the geometric directions and lengths in (8); given the orientations there is a canonical base \(B\) defined by the lower base faces below. At \(k=d\), \(B\) is a singleton and \(K\) is a parallelotope. If \(k=0\), \(B=K\) and there are no complex affine hyperplanes in its zero set.

**Proof.**

### Step 1: Restricting complex hyperplane normals

For every real \(z\in\mathbb R^d\), \(F_K(z)>0\), because the integrand is positive and \(K\) has positive volume. Suppose a complex affine hyperplane \(\{z:\langle z,w\rangle=c\}\) with \(0\ne w\in\mathbb C^d\) is contained in the zero set. If the real and imaginary parts of \(w\) are linearly independent real vectors, the real-linear map \(\mathbb R^d\to\mathbb C\), \(z\mapsto\langle z,w\rangle\), is surjective; the hyperplane would then contain a real \(z\), impossible. Thus \(w\) is a nonzero complex scalar times a real unit vector \(e\). Rescaling \(c\) accordingly, any such hyperplane has the form
\[
 \{z:\langle z,e\rangle=c\},\quad e\in\mathbb R^d,\ |e|=1,\qquad c\notin\mathbb R.
 \tag{10}
\]
The exclusion of real \(c\) follows also by the same positivity on real frequencies. In particular \(c\ne0\). This argument covers \(d=1\), in which a complex affine hyperplane is a point and its normal is automatically proportional to a real scalar.

### Step 2: Fourier inversion across the fiber

Write points \(x=y+t e\), \(y\in e^\perp\), and put \(D=P_{e^\perp}K\), a compact convex set of dimension \(d-1\) (for \(d=1\), a singleton). For \(y\in\operatorname{int}D\) the fiber is a nondegenerate interval \([l(y),u(y)]\). Here interior is taken in the transverse space. Its length is positive because any \(y\) in that interior is the projection of an interior point of \(K\): fix an interior point with projection \(y_0\), extend the line from \(y_0\) through \(y\) slightly further to a point still in \(D\), and express \(y\) as a convex combination including positive weight at \(y_0\); this lifts to an interior point. Convexity of the body gives convex lower endpoint \(l\) and concave upper endpoint \(u\) on \(\operatorname{int}D\). Both are finite and continuous there. In \(d=1\) the same statements are immediate without a transverse variable.

If (10) is wholly in \(\mathcal Z(K)\), fix that longitudinal exponent \(c\) and let the other frequencies be arbitrary imaginary real-transverse frequencies \(i\xi\), \(\xi\in e^\perp\). Fubini gives
\[
 0=F_K(c e+i\xi)=\int_D e^{i\langle\xi,y\rangle}G(y)\,dy,\qquad
 G(y)=\int_{l(y)}^{u(y)}e^{ct}\,dt
\]
where boundary fibers may be defined arbitrarily on the transverse measure-zero boundary. The compactly supported integrable function \(G\) has zero Fourier transform, so \(G=0\) a.e. It is continuous on the projection interior, hence vanishes there everywhere. For \(d=1\) simply \(G=0\) directly. Since \(c\ne0\), this gives
\[
 e^{c(u(y)-l(y))}=1,\qquad y\in\operatorname{int}D.
 \tag{11}
\]
The length \(u(y)-l(y)>0\) forces \(\Re c=0\): the modulus in (11) is the exponential of its real part times positive length. Write \(c=i\tau\) for real \(\tau\ne0\). The length is then a positive integer multiple of \(2\pi/|\tau|\) on the connected convex projection interior. Its continuity makes it one fixed length \(L\). Because \(u=l+L\), the lower endpoint \(l\) is both convex and concave, hence affine there. Writing that affine function as \(l(y)=\alpha(y)+b\), where \(\alpha\) is a linear functional on \(e^\perp\), proves (7) with \(B=\{y+(\alpha(y)+b)e:y\in D\}\). To extend from interior fibers to the full body, observe that \(K\) is the closure of its interior; projecting any interior point lies in \(\operatorname{int}D\). The affine interval formula gives the entire closed prism by the same closure. This proves exact prism geometry, without assuming boundary differentiability.

Conversely for the prism (7) we have, in the orthogonal coordinate \(y\in e^\perp\) on its base,
\[
 F_K(z)=\left(\int_D e^{\langle z,y+l(y)e\rangle}\,dy\right)
              \frac{e^{L\langle z,e\rangle}-1}{\langle z,e\rangle}
 \tag{12}
\]
with removable value \(L\) in the ratio at zero. Thus all the hyperplanes \(\langle z,e\rangle=2\pi i n/L\), \(n\ne0\), are in the zero set. Step 2 also shows these are the only possible hyperplanes in this fixed direction, as (11) must hold with its constant length \(L\). The spacing therefore recovers \(L\) exactly.

### Step 3: Multiple prism directions, biorthogonality and the maximal factorization

For each prism direction \(e_j\) choose its orientation and the normalized base functional \(\ell_j:\mathbb R^d\to\mathbb R\) such that \(\ell_j(e_j)=1\), and its lower base \(B_j\) is the minimum face of \(K\) for \(\ell_j\). Such a functional is uniquely defined by its transverse affine base: for the formula in Step 2, \(\ell_j(y+t e_j)=t-\alpha_j(y)\). This is determined by the chord endpoints; the two exposed base faces \(B_j\), \(B_j+L_j e_j\) have dimension \(d-1\).

Take two distinct unoriented prism directions \(e_j,e_i\), and suppose \(\ell_j(e_i)\ne0\). Use the prism representation \(K=B_i+[0,L_i e_i]\). Maximizing \(\ell_j\) on this sum exposes one endpoint of the segment, plus the exposed face of \(B_i\). The resulting exposed face of \(K\) has dimension \(d-1\) because it is the upper base for direction \(e_j\). A proper exposed face of \(B_i\) in its affine hyperplane has dimension strictly smaller than \(d-1\). It follows that \(\ell_j\) is constant on \(B_i\), so \(\ell_j\) is proportional to \(\ell_i\). Then their two exposed base faces coincide, in the same or reverse order. The two translation vectors connecting those fixed base faces must agree up to sign: if a nonempty compact set \(B\) satisfied \(B+v=B+w\) with \(v\ne w\), iterating the resulting nonzero translation would contradict boundedness. Hence \(L_j e_j=\pm L_i e_i\), contradicting distinct unoriented directions. Therefore
\[
 \ell_j(e_i)=0\quad(i\ne j),\qquad \ell_j(e_j)=1.
 \tag{13}
\]
This argument uses only convexity and the full-dimensional base faces, not a polytope assumption.

Equation (13) implies that every finite collection of distinct prism directions is linearly independent, by applying the corresponding dual functionals to a linear relation. Thus there are at most \(d\) such directions, and we can list all of them. Put \(b_j=\min_{x\in K}\ell_j(x)\) and
\[
 B=K\cap\bigcap_{j=1}^k\{x:\ell_j(x)=b_j\}.
\]
To see that \(B\) is nonempty and (9) holds, take any point of \(K\). In each prism representation its coordinate \(\ell_j(x)\in[b_j,b_j+L_j]\) can be replaced by any value in that interval by translation along \(e_j\), with the remaining transverse location unchanged. By (13) this does not change any other prism coordinate. Sequentially set every coordinate to its lower endpoint, obtaining a point of \(B\); conversely starting from a point of \(B\), freely adding any lengths in the indicated intervals stays in \(K\). This proves (9). The affine intersection defining \(B\) has dimension \(d-k\); since these directions form a linearly independent complementary space and \(K\) is full dimensional, \(B\) has dimension exactly \(d-k\) and therefore relative interior. The representation is an affine direct product of \(B\) and the \(k\) intervals. If \(B\) had a prism factor in a nonzero direction of its own affine linear span, that direction lies in all the kernels \(\ker\ell_j\); adding the existing interval factors would exhibit another prism factor of the full body in that direction, distinct from the listed ones. Thus no such factor remains. When \(d-k=0\) the base is a point and the same assertion is vacuous.

The orientations \(e_j\) may be reversed, exchanging lower and upper base faces; for any fixed choice of orientations \(B\) is exactly the intersection of the lower faces and is canonical. Steps 1–2 classify *all* complex affine hyperplanes in the null set; Step 3 proves their finite independent direction structure. In each direction the smallest positive magnitude of the imaginary intercept gives \(L_j=2\pi/|\tau_{\min}|\), establishing recovery, and completes the theorem. \(\square\)

## 4. One-sided inclusion from an arbitrary parallelotope

**Corollary 3.** Let \(Q\) be a full-dimensional parallelotope in \(\mathbb R^d\), with independent oriented side vectors \(L_j e_j\), where \(e_j\) are unit directions and \(L_j>0\), \(j=1,\ldots,d\). Let \(P\subset\mathbb R^d\) be an arbitrary full-dimensional convex body. Then
\[
 \mathcal Z(Q)\subseteq\mathcal Z(P)
\]
if and only if there are positive integers \(m_1,\ldots,m_d\) and a vector \(a\) such that
\[
 P=a+\sum_{j=1}^d[0,m_j L_j e_j].
 \tag{14}
\]
In fact it suffices for necessity that \(\mathcal Z(P)\) contain just the \(d\) complex affine hyperplanes
\(\{\langle z,e_j\rangle=2\pi i/L_j\}\), one for each side direction. In particular equality of the full zero sets with a parallelotope determines it up to translation among *all* convex bodies, not merely among polytopes.

**Proof.** For \(Q\), integrating along its independent side vectors yields the product of the interval factors (up to a nonzero determinant and translation exponential). Each displayed hyperplane is thus contained in its zero set. By Theorem 2, even inclusion of only these \(d\) hyperplanes implies that \(P\) is an affine prism along every \(e_j\) with chord length \(L'_j\) satisfying \(e^{2\pi i L'_j/L_j}=1\). Thus \(L'_j=m_j L_j\) with \(m_j\in\mathbb Z_{\ge1}\). There can be no further distinct prism directions, and (9) gives (14) because its residual base has dimension zero. Conversely such a parallelotope has the corresponding interval-transform product with integer-multiplied side lengths, whose lattice zero sets contain those of \(Q\); translation multiplies by a nonzero exponential. If the zero sets are equal, in each direction the first imaginary frequency in (8) must agree for both bodies; equivalently apply the same necessity in reverse, giving \(m_j=1\). \(\square\)

For a nonparallelotope \(Q\) with some interval factors in (9), one-sided zero inclusion in an arbitrary \(P\) still forces each such direction to appear in \(P\) with chord length a positive integer multiple of the original. The residual base of \(P\) is not determined by these hyperplanes alone, and the present note does not claim that the rest of the zero set settles that unrestricted comparison. Together, Theorems 1 and 2 show why the parallelogram is the only exceptional polygon in the complete planar polyhedral classification: it is exactly the planar convex body type with such interval factors.

## 5. References and scope

The Ritt division theorem, Laurent polynomial factorization, and vertex formulas are the inputs of the first polytope companion. The complete planar one-sided classification adds the rational coefficient identity and edge-turn geometry above. The arbitrary convex-body hyperplane classification instead uses only positivity on real Laplace frequencies, Fourier uniqueness in transverse slices, convexity of fiber endpoints, and the compatibility of multiple affine prism decompositions.

- T. Kobayashi, *The null variety of the Fourier–Laplace transform of the characteristic function of a bounded domain*, Seminar Reports of Unitary Representation 6 (1986), 1–18 (in Japanese); precise restatement in G. Bianchi, *The covariogram and Fourier–Laplace transform in \(\mathbb C^n\)*, Proc. Lond. Math. Soc. 113 (2016), 1–23, DOI 10.1112/plms/pdw020, Problem 2, https://arxiv.org/pdf/1312.7816 .
- B. Stone, *Complex Fourier zero sets determine convex polytopes: the Kobayashi problem in all polyhedral dimensions*, Jan. 1, 2027, preceding companion, immutable source https://github.com/blakestone-x/math/blob/3233a48ad9e51feb8c6bbd0c363c15987032ab92/Geometry/Kobayashi-ComplexFourierZeroSet-AllConvexPolytopes-RittNewtonSquarefreeness-MinkowskiDivisibility-20270101/paper.md . Its Ritt–Newton squarefreeness and one-sided divisibility theorem is used in §2.
- S. Chen, *Solutions to Bianchi's covariogram problem and Kobayashi's Fourier zero-set problem for \(C^2_+\) convex bodies*, Hexagon 2611.00679v2 (2026), https://hexagonmath.org/pdf/2611.00679v2 , Theorem 1.3 for the positive antipodal area-density class, distinct from the polygon one-sided and general hyperplane results here.
- *The null set of a polytope, and the Pompeiu property for polytopes* and *Curves in the Fourier zeros of polytopal regions*, arXiv:2404.03405, https://arxiv.org/pdf/2404.03405 . These concern geometric subsets such as spheres and rationally parameterized curves in null sets; our hyperplane criterion uses the flat frequency constraint to recover constant-length fibers.
- Classical Brion–Lawrence–Barvinok exponential vertex formula for polytopes and one-dimensional Fourier uniqueness for integrable functions.

No claim of the full unresolved comparison of arbitrary non-polyhedral convex bodies with equal complex zero sets is made. Independent exact math and current-priority review requested.