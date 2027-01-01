# Complex Fourier zero sets determine convex polytopes: the Kobayashi problem in all polyhedral dimensions

Blake Stone — January 1, 2027

## Abstract

The problem posed by Toshiyuki Kobayashi in 1986 asks whether the complex zero set of the Fourier–Laplace transform of a convex body, with multiplicities omitted, determines the body up to translation. We prove an affirmative result in the entire class of full-dimensional convex polytopes, in arbitrary dimension. The key new bridge uses the classical Ritt division theorem for one-variable exponential sums and an elementary squarefreeness criterion in the Laurent-polynomial group algebra: a Laurent polynomial whose nonzero monomials are all Newton-polytope vertices cannot have a nonunit repeated factor. Applied to the generic line restrictions of polytope transforms, this turns equality of zero *sets* into equality of radicals, and hence translation. In fact one-sided zero-set inclusion forces an exact Minkowski summand relation and integer edge-length ratios for the corresponding exposed edges. A pairwise-generic single complex line containing the origin suffices for these conclusions. No smoothness or arithmetic rationality of the polytopes is assumed.

## 1. Source and precise results

For a full-dimensional convex body \(P\subset\mathbb R^d\), use the Laplace-frequency convention
\[
 F_P(z)=\int_P e^{\langle z,x\rangle}\,dx,\qquad
 \mathcal Z(P)=\{z\in\mathbb C^d:F_P(z)=0\},
 \tag{1}
\]
where the pairing is complex bilinear in its complex argument. This differs from the Fourier convention only by the fixed substitution \(z=-i\xi\) (or \(-2\pi i\xi\)); equivalence of complex null sets is unaffected. Translating by \(a\) multiplies \(F_P\) by the everywhere nonzero factor \(e^{\langle z,a\rangle}\). The question of whether \(\mathcal Z(P)\), without multiplicities, determines \(P\) up to translation is explicitly Kobayashi's 1986 question, restated as Problem 2 in G. Bianchi, *The covariogram and Fourier–Laplace transform in \(\mathbb C^n\)*, arXiv:1312.7816, Proc. Lond. Math. Soc. 113 (2016), 1–23. Bianchi's later survey restates the question as Problem 3.27. The recent Chen preprint, Hexagon 2611.00679v2, Theorem 1.3, treats bodies with positive antipodal absolutely continuous surface-area densities on a set of positive spherical measure, including \(C^2_+\) bodies; it does not cover polytopes, whose surface area measures are finitely atomic. The result here is in a complementary nonsmooth and polyhedral class. It concerns complex zero sets, not covariograms or real Fourier magnitudes, which are different data.

For two full-dimensional convex polytopes \(P,Q\), call a real direction \(u\) *pairwise generic* if it satisfies the following two conditions:

(i) the linear functional \(x\mapsto\langle u,x\rangle\) is injective on the finite-dimensional rational vector space \(V=\operatorname{span}_{\mathbb Q}(\operatorname{vert}P\cup\operatorname{vert}Q)\subset\mathbb R^d\);

(ii) all rational vertex coefficients in the exponential representation (4) below for both polytopes are finite and nonzero.

The set of such directions is conull in \(\mathbb R^d\), and on the unit sphere for \(d\ge2\), as shown below. It depends on the pair, not solely on one unknown body. For these real directions write \(\mathcal Z(P;u)=\{t\in\mathbb C:F_P(tu)=0\}\).

**Theorem.** Let \(P,Q\subset\mathbb R^d\), \(d\ge1\), be full-dimensional convex polytopes.

1. If \(\mathcal Z(P;u)=\mathcal Z(Q;u)\) for a pairwise-generic direction \(u\), then \(P\) and \(Q\) are translates. In particular \(\mathcal Z(P)=\mathcal Z(Q)\) implies translation. The same is true if equality of the line zero sets is known on a positive-measure family of real directions, even without knowing which of those directions is pairwise generic.

2. More generally, if \(\mathcal Z(Q;u)\subseteq\mathcal Z(P;u)\) for a pairwise-generic direction \(u\), then there is a convex polytope \(R\), possibly of lower dimension, such that
\[
 P=Q+R
 \tag{2}
\]
as a Minkowski sum with the indicated positions. In particular global complex zero-set inclusion has this implication. If in addition \(|P|=|Q|\), then \(P\) is a translate of \(Q\).

3. Under the one-sided inclusion assumption, if \(\eta\in\mathbb R^d\) exposes an edge \(E\) of \(Q\) and also exposes an edge \(E'\) of \(P\), then \(E'\) is parallel to \(E\) and
\[
 \frac{|E'|_1}{|E|_1}\in\mathbb Z_{\ge1}.
 \tag{3}
\]
Here \(|E|_1\) denotes its Euclidean length. For every edge \(E\) of \(Q\), the premise concerning \(P\) holds for a relatively conull subset of the relative interior of the normal cone of \(E\) (for \(d=1\), interpret the normal cone of the whole interval as \(\{0\}\)). Thus, generically on each normal cone of an edge, inclusion of complex zero sets forces not merely the parallel edge relation but an exact integral length ratio.

We do not assert that a single direction chosen in advance determines an arbitrary unknown polytope: real shears leaving that projection unchanged can defeat such a statement. The pairwise generic condition is the precise one needed here. Likewise we do not claim that being a Minkowski summand is sufficient for zero-set inclusion; even intervals of incommensurate lengths show that it is not. The full Kobayashi question comparing polytopes to arbitrary possibly nonpolyhedral convex bodies is not claimed here.

## 2. Polynomial vertex representation and generic directions

For a full-dimensional convex polytope \(P\) and a generic real direction \(u\), the classical Brion–Barvinok formula yields
\[
 t^dF_P(tu)=\sum_{v\in\operatorname{vert}P} c_{P,v}(u)
                           e^{t\langle u,v\rangle}.
 \tag{4}
\]
We include a direct proof of the representation needed here, so the normalization, generic nonvanishing, and lack of rationality restrictions are explicit.

A convex polytope has a finite triangulation into full-dimensional simplices with vertices among its original vertices (a pulling triangulation, obtained by ordering vertices and successively coning triangulated faces). The simplices have disjoint interiors. For a simplex with vertices \(v_0,\ldots,v_d\), put \(\alpha_i=\langle u,v_i\rangle\). If these are pairwise distinct, then
\[
 t^d\int_{\operatorname{conv}(v_0,\ldots,v_d)} e^{t\langle u,x\rangle}\,dx
 =d!\,|\operatorname{conv}(v_0,\ldots,v_d)|
      \sum_{i=0}^d\frac{e^{t\alpha_i}}
                         {\prod_{j\ne i}(\alpha_i-\alpha_j)}.
 \tag{5}
\]
To see this, express the integral in barycentric variables
\(\lambda_i\ge0,\ \sum_{i=0}^d\lambda_i=1\), using the \(d\)-dimensional simplex of coordinates \(\lambda_1,\ldots,\lambda_d\) and the constant Jacobian \(d!\) times the physical simplex volume. On the unit coordinate simplex, the Laplace transform in real \(t>0\) of \(t^d e^{t\sum_i\alpha_i\lambda_i}\) integrated over the simplex is, for \(s>\max_i\alpha_i\),
\[
 \int_{[0,\infty)^{d+1}}e^{-\sum_i(s-\alpha_i)y_i}\,d\mathbf y
       =\prod_{i=0}^d(s-\alpha_i)^{-1}.
\]
Here \(y_i=t\lambda_i\) and the Jacobian is \(t^d\). Partial fractions of this product and uniqueness of the one-dimensional Laplace transform yield (5) on real \(t>0\), and analyticity yields it for all complex \(t\), including the removable value \(t=0\). This proof applies to arbitrary real vertices. Summing simplices gives (4), with \(c_{P,v}\) a rational function of the components of \(u\). All possible poles arise from the finitely many denominators in (5).

For every vertex \(v\), the rational coefficient \(c_{P,v}\) is not identically zero. Choose a direction \(u\) strictly exposing the vertex \(v\), avoiding all projection equalities between distinct vertices. The strictly exposing directions form a nonempty open cone. The tangent cone \(C_v\) at the origin generated by \(P-v\) is pointed and full dimensional; strict exposure implies \(\langle u,y\rangle\le-c|y|\) on this cone, for some \(c>0\). For example its finite generators are differences of other vertices from \(v\), each having strictly negative dot product with \(u\); a convex-cone combination gives the asserted bound by the triangle inequality. Then as \(t\to+\infty\),
\[
 e^{-t\langle u,v\rangle}t^d F_P(tu)
   =\int_{t(P-v)}e^{\langle u,y\rangle}\,dy
   \longrightarrow\int_{C_v}e^{\langle u,y\rangle}\,dy>0.
 \tag{6}
\]
The scaled sets increase to the tangent cone (or its same-measure interior/closure) since \(P-v\) is convex containing zero. The limit follows by monotone convergence and is finite by the exponential bound. In (4) all other terms decay exponentially relative to the term at \(v\), so the limit is exactly \(c_{P,v}(u)\). Thus this coefficient is positive for the chosen direction, and the rational function is nonzero. Its zero set, off its poles, is a null algebraic subset of real directions. The finitely many exceptional rational poles and coefficient zeros for both bodies therefore form a null subset. These rational functions are homogeneous of degree \(-d\), so the same exceptions are null on the sphere: a nonzero homogeneous polynomial cannot vanish identically on the sphere and has measure-zero spherical zero set. In dimension one they are nonzero at both unit directions by the same formula.

The rational span \(V\) of the finitely many real vertices of \(P,Q\) is countable as a set of vectors, regardless of its rational dimension. For every nonzero \(v\in V\), the equality \(\langle u,v\rangle=0\) defines a proper real hyperplane. The complement of the union of these countably many hyperplanes is conull and gives condition (i), including distinct projections of all distinct vertices. This proves the asserted genericity. Crucially \(V\) need not be a rational-coordinate lattice in \(\mathbb R^d\); its dimension over \(\mathbb Q\) can be strictly larger than \(d\). No assumption of rational coordinates is used.

For each such fixed \(u\), call the nonzero right sides of (4) \(f_P(t),f_Q(t)\). They are exponential sums with constant nonzero complex (indeed real) coefficients and distinct real exponents within each sum. Their sets of complex zeros are \(\mathcal Z(P;u)\cup\{0\}\) and \(\mathcal Z(Q;u)\cup\{0\}\), respectively. The additional zero at \(t=0\) has exact order \(d\) because \(F_P(0)=|P|>0\), and likewise for \(Q\). No multiplicity information is extracted from the geometric data; adjoining the common origin zero only matches the representation (4).

## 3. Laurent polynomials supported on their Newton vertices are squarefree

We prove the algebraic lemma driving the argument.

**Lemma 1.** Let \(\Gamma\) be a finitely generated torsion-free abelian group, hence a free abelian group of finite rank. Write \(\mathbb C[\Gamma]\) for its complex group algebra, identified after a choice of basis with a Laurent polynomial ring. For a nonzero element \(f=\sum_{\gamma}a_\gamma X^\gamma\), define the Newton polytope \(N(f)=\operatorname{conv}\{\gamma:a_\gamma\ne0\}\) in \(\Gamma\otimes_{\mathbb Z}\mathbb R\). If every exponent in the support of \(f\) is a vertex of \(N(f)\), then \(f\) is squarefree up to a unit in this Laurent polynomial ring.

In fact suppose the support includes no intermediate points on any edge of its Newton polytope; this weaker condition also implies squarefreeness by the same proof.

**Proof.** For any real linear functional \(\ell\) on \(\Gamma\otimes\mathbb R\), let \(f_\ell\) be its exposed face polynomial, the sum of terms of maximal \(\ell\)-weight. The Laurent polynomial ring is an integral domain, so its product leading-face formula is
\[
 (fg)_\ell=f_\ell g_\ell.
 \tag{7}
\]
It follows that \(N(fg)=N(f)+N(g)\): for every \(\ell\), the extremal weight adds because the face polynomial product is nonzero. Support functions characterize compact convex sets. The same identity gives the exposed-face Minkowski sum.

If \(f\) has a repeated nonunit factor, write \(f=H^2J\) with \(H\) a nonunit, \(J\ne0\). The polytope \(N(H)\) must have positive dimension, because a single monomial is a unit in the Laurent ring. Choose an edge \(E\) of \(N(H)\) with nonzero direction \(e\). In ambient dimension \(r=\operatorname{rank}\Gamma\), the relative interior of its normal cone has dimension \(r-1\) within the hyperplane \(\{\ell:\ell(e)=0\}\). This also holds when \(N(H)\) is lower-dimensional, as the normal cone contains the orthogonal complement of its linear span. When \(N(H)\) itself is a segment, exposing the whole segment simply means that hyperplane. If \(r=1\), take the zero functional and all nondegenerate Newton polytopes are segments. In the other dimensions choose \(\ell\) in the relative interior of the edge normal cone so that no exposed face of \(N(J)\) has dimension at least two, and no edge of \(N(J)\) nonparallel to \(E\) is exposed. Such a choice exists: the functionals exposing any face of dimension at least two lie in a linear subspace of dimension at most \(r-2\); for any edge with direction \(e'\) not parallel to \(e\), its exposure additionally requires \(\ell(e')=0\), a proper hyperplane within \(\{\ell(e)=0\}\). There are only finitely many faces and edges to exclude. Thus \(N(J)^\ell\) is a vertex or a parallel edge. Equation (7) implies \(N(f)^\ell=2E+N(J)^\ell\) is a nondegenerate edge.

As \(f\) is supported only at the vertices of \(N(f)\), its polynomial on this edge is the binomial \(aX^\gamma+bX^\delta\) with \(a,b\ne0\), \(\gamma\ne\delta\). Such a binomial is squarefree in \(\mathbb C[\Gamma]\): factor its monomial, write \(\delta-\gamma=m e_0\) with \(m\ge1\) and \(e_0\) primitive in the lattice \(\Gamma\), extend \(e_0\) to an integral basis, and reduce to the one-variable polynomial \(a+bY^m\). Its roots are nonzero and simple in characteristic zero. The linear factors \(Y-\zeta\) remain prime in the multidimensional Laurent ring, as quotient by one sets \(Y=\zeta\ne0\) and gives the Laurent ring in the other variables. Yet (7) gives \(f_\ell=H_\ell^2J_\ell\) and \(H_\ell\) is nonunit, since its support spans the exposed nondegenerate edge \(E\). This is a contradiction. The case \(r=0\) is vacuous because every nonzero element then is a unit. This proves the lemma. \(\square\)

The lemma concerns ordinary polynomial factorization in an arbitrary finite exponent lattice, not simplicity of all analytic zeros of a given exponential sum (some of the latter can be multiple). This distinction is important below.

## 4. Applying Ritt division to sets of zeros

We use the classical **Ritt division theorem**: if \(g,h\) are finite exponential sums with complex constant coefficients and complex constant exponents, \(h\) not identically zero, and their quotient \(g/h\) is entire, then that quotient is itself a finite exponential sum (including a constant). See J. F. Ritt, *On the zeros of exponential polynomials*, Trans. Amer. Math. Soc. 31 (1929), 680–686, and the precise modern statement in *A note on exponential polynomials*, Ricerche di Matematica, DOI 10.1007/s11587-024-00871-8, Theorem 2.8. This is the essential classical complex-analysis input; it is not the unrelated general unresolved common-zeros conjecture. We use it only for sums with constant coefficients.

If \(f(t)=\sum_{i=1}^N a_i e^{\alpha_i t}\) has distinct exponents and each \(a_i\ne0\), every zero has multiplicity at most \(N-1\). Indeed the vanishing of \(f^{(j)}(t_0)\) for all \(0\le j\le N-1\) would say that the Vandermonde matrix \([\alpha_i^j]_{j,i}\) annihilates the nonzero vector \((a_i e^{\alpha_i t_0})_i\). Its determinant is nonzero. Apply this to \(f_Q\) from (4), and fix an integer \(M\ge\max(\#\operatorname{vert}Q,\#\operatorname{vert}P)\).

Assume first \(\mathcal Z(Q;u)\subseteq\mathcal Z(P;u)\). The additional origin zero is common as noted above. At any zero of \(f_Q\) its multiplicity is at most \(M\); \(f_P\) vanishes there at least once. Hence
\[
 W(t)=\frac{f_P(t)^M}{f_Q(t)}
 \tag{8}
\]
is entire. By Ritt it is a finite exponential sum. If the given zero sets are equal also the reciprocal power quotient \(W'(t)=f_Q(t)^M/f_P(t)\) is entire and a finite exponential sum. The prime in \(W'\) is merely a name for the reverse quotient, not a derivative; we use both when the zero sets are equal.

Let \(\Gamma\subset(\mathbb C,+)\) be the subgroup generated by all the finitely many exponents in \(f_P,f_Q,W\) and, for equality, the reverse quotient. It is torsion-free and finitely generated. Each exponential sum is represented in \(\mathbb C[\Gamma]\) by replacing \(e^{\gamma t}\) by \(X^\gamma\). This map from the group algebra to entire functions is injective: every nontrivial finite linear combination of exponentials with distinct complex exponents is nonzero by the same Vandermonde derivative argument. Thus (8) means the algebraic divisibility \(f_Q\mid f_P^M\) in the Laurent ring, and equality of the given zero sets also gives \(f_P\mid f_Q^M\).

We now verify that Lemma 1 still applies to \(f_P,f_Q\) in this enlarged group, even though Ritt's quotients can introduce additional complex exponents. Let \(V=\operatorname{span}_{\mathbb Q}(\operatorname{vert}P\cup\operatorname{vert}Q)\) as before. By pairwise genericity, \(v\mapsto\langle u,v\rangle\) is injective on \(V\), hence its inverse on its rational image is a well-defined \(\mathbb Q\)-linear map into \(V\). This rational image is a subspace of \(\Gamma\otimes_{\mathbb Z}\mathbb Q\) under the natural injective identification of this latter space with the rational span of all exponents in \(\mathbb C\). Extend the inverse map \(\mathbb Q\)-linearly to all of \(\Gamma\otimes\mathbb Q\) by choosing any complement and, e.g., setting it to zero there. Then extend scalars to obtain a real linear map
\[
 L:\Gamma\otimes_{\mathbb Z}\mathbb R\longrightarrow\mathbb R^d,\qquad
 L(\langle u,v\rangle)=v\quad(v\in\operatorname{vert}P\cup\operatorname{vert}Q).
 \tag{9}
\]
This is not a continuous inverse of projection on all of \(\mathbb R^d\); it is a linear map defined on the finite-dimensional formal exponent space, which is precisely why no rationality hypothesis on the vertices is needed.

All original vertex coefficients in (4) are nonzero. Each lifted exponent corresponding to a vertex of \(P\) is still a vertex of its formal Newton polytope: take a real linear functional on \(\mathbb R^d\) strictly exposing that original vertex, and compose with \(L\). It strictly exposes the lifted exponent because all other exponents in the support correspond to distinct original vertices. The same holds for \(Q\). Thus
\[
 L(N(f_P))=P,\qquad L(N(f_Q))=Q
 \tag{10}
\]
and both polynomials satisfy Lemma 1 in the very same enlarged group ring. This is the key point that prevents an apparent repeated factor arising from enlarging the exponent lattice, e.g. by taking fractional powers of its original monomials.

The Laurent polynomial ring is a unique factorization domain. From squarefreeness of \(f_Q\) and \(f_Q\mid f_P^M\), every prime factor of \(f_Q\) occurs in \(f_P\), hence \(f_Q\mid f_P\). Write
\[
 f_P=f_Q H,\qquad H\in\mathbb C[\Gamma]\setminus\{0\}.
 \tag{11}
\]
Newton polytopes add under multiplication, as proved in (7). Applying \(L\) to \(N(f_P)=N(f_Q)+N(H)\) gives
\(P=Q+L(N(H))\), proving (2) with \(R=L(N(H))\) a nonempty convex polytope. This exact Minkowski relation allows lower-dimensional summands.

If \(|P|=|Q|\), \(R\) must be a point. Indeed any two distinct points \(a,b\in R\) give \(Q+R\supset a+Q+[0,b-a]\); addition of a nondegenerate segment strictly increases the volume of a full-dimensional convex body. One elementary proof is slicing along its direction: every nonempty interval section over the interior of the orthogonal projection of \(Q\) increases by the segment length, and the projection has positive \((d-1)\)-dimensional volume. Thus equality of volumes implies translation.

In the equality-of-zero-sets case, the reverse power-divisibility argument and Lemma 1 imply \(f_P\mid f_Q\) as well; hence they are associates in the Laurent ring. All its units are the nonzero constants times single monomials. Therefore \(f_P=C X^\gamma f_Q\) for \(C\ne0\), \(\gamma\in\Gamma\). The supports are translates in the lifted exponent space. Applying \(L\) immediately gives \(P=Q+L(\gamma)\). This proves part 1. Alternatively, the shift \(\gamma\) equals the difference between one matched pair of projected vertices, and injectivity on \(V\) shows the same difference occurs for every matched vertex pair. In the analytic notation this means \(f_P(t)/f_Q(t)=Ce^{t\langle u,a\rangle}\) for \(P=Q+a\); necessarily \(C=1\) by the original transform. This is a full translation conclusion without a reflection ambiguity. The generic-line and positive-measure-direction assertions follow from the conull genericity already proved. No genericity is extended to an arbitrary body outside the pair.

## 5. Integer exposed-edge ratios

Keep the notation and one-sided inclusion assumptions from (11). Let the direction \(\eta\in\mathbb R^d\) expose an edge \(E\) of \(Q\) and an edge \(E'\) of \(P\), and put \(\ell=\eta\circ L\) on the formal exponent space. By the exact Minkowski relation \(P=Q+R\), \(E'=E+R^\eta\); an edge cannot contain a Minkowski sum of two nonparallel nondegenerate segments, nor of a segment and a higher-dimensional face. It follows already that \(E'\) is parallel to \(E\) and \(R^\eta\) a point or parallel segment.

The exposed face polynomials \((f_Q)_\ell,(f_P)_\ell\) each have exactly two terms, corresponding to the original endpoints of the edge. Indeed a linear functional pulled back by \(L\) attains its maximum exactly on the lifted terms whose original vertices lie on the exposed face. For an edge this is exactly two such vertices, with all coefficients nonzero. Thus their lifted Newton faces are also nondegenerate edges. By (7), the second lifted edge equals the Minkowski sum of the first and \(N(H)^\ell\). Consequently the lifted edge directions coincide; otherwise the sum would have dimension at least two. Let \(e\in\Gamma\) be the primitive lattice vector in their common direction, with sign chosen consistently. Their exponent differences are \(m e,n e\) with positive integers \(m,n\). Equation (7) also gives divisibility of the two binomial face polynomials. After removing their unit monomials and changing lattice basis to \(Y=X^e\), this implies
\[
 A+B Y^m\ \mid\ C+D Y^n,\qquad A,B,C,D\ne0.
 \tag{12}
\]
All other Laurent variables in this basis do not affect the implication: the binomial's roots yield prime linear factors \(Y-\zeta\) also in the larger Laurent ring. If \(\zeta\) is one root of \(A+B Y^m\), then every \(\zeta\omega\), \(\omega^m=1\), is also a root of the right binomial. As \(\zeta\ne0\), comparing the right-binomial evaluations forces \(\omega^n=1\) for every \(m\)-th root of unity. Thus \(m\mid n\). Since \(L(e)\ne0\) (the projected first edge is nondegenerate), \(|E|_1=m|L(e)|\) and \(|E'|_1=n|L(e)|\), proving (3). This arithmetic conclusion is stronger than ordinary Minkowski-summand geometry.

Finally fix an arbitrary edge \(E\) of \(Q\). Its normal cone's relative interior lies in the hyperplane orthogonal to the edge direction and has relative dimension \(d-1\). Remove from it the directions exposing a face of \(R\) of dimension at least two, and those exposing a nonparallel edge of \(R\). As in Lemma 1 this is only a finite union of subsets lying in proper subspaces of that hyperplane. The remaining directions expose \(E\) in \(Q\) and a vertex or parallel edge in \(R\), so also an edge in \(P=Q+R\). This proves the relatively conull premise claim (and in \(d=1\) it is immediate for the whole intervals at zero functional).

Several simple examples delimit the result. Intervals give the exact integer-length inclusion criterion, as \(\int_0^a e^{tx}dx=(e^{at}-1)/t\); zeros of the shorter interval occur among those of the longer exactly when the ratio is a positive integer. An arbitrary positive real length ratio at least one gives a Minkowski summand but not necessarily zero inclusion, so (2) alone is not a sufficient characterization. For any single fixed real direction not chosen depending on the pair, invertible volume-preserving linear shears fixing that projection produce the same scalar transform along the line for bodies that need not be translates. This does not contradict the pairwise generic conclusion because the shear-induced pairs have nontrivial rational relations in the fiber of that projection.

## 6. Related work

The proof uses the classical polytope vertex Laplace representation and Ritt's entire-quotient theorem, neither of which is claimed as new. Lemma 1 is elementary Newton-polytope factor geometry; the substantive bridge is its use after Ritt's analytic division result to turn complex zero-set data *without multiplicities* into a Laurent-algebraic divisibility statement in an enlarged exponent lattice. The Minkowski and integer-edge conclusions follow from that same bridge. The result treats all full-dimensional convex polytopes, rather than the smooth or positive-area-density classes in recent prior work, and does not claim the unrestricted Kobayashi problem is settled.

References:
- T. Kobayashi, *The null variety of the Fourier–Laplace transform of the characteristic function of a bounded domain*, Seminar Reports of Unitary Representation 6 (1986), 1–18 (in Japanese). The exact problem statement used here is directly accessible in Bianchi's English-language restatement below.
- G. Bianchi, *The covariogram and Fourier–Laplace transform in \(\mathbb C^n\)*, Proc. Lond. Math. Soc. (3) 113 (2016), 1–23, DOI 10.1112/plms/pdw020, https://arxiv.org/pdf/1312.7816 , Problem 2. Also *The covariogram problem*, in *Harmonic Analysis and Convexity*, 2023, Problem 3.27.
- S. Chen, *Solutions to Bianchi's covariogram problem and Kobayashi's Fourier zero-set problem for \(C^2_+\) convex bodies*, Hexagon 2611.00679v2 (Nov. 2026), https://hexagonmath.org/pdf/2611.00679v2 , actual Theorem 1.3 requires positive antipodal absolutely continuous area densities on a set of positive measure; a full-dimensional polytope has purely atomic area measure.
- J. F. Ritt, *On the zeros of exponential polynomials*, Trans. Amer. Math. Soc. 31 (1929), 680–686, https://www.jstor.org/stable/1989556 . Classical quotient theorem, also stated as Theorem 2.8 in *A note on exponential polynomials*, DOI 10.1007/s11587-024-00871-8.
- The Brion–Lawrence–Barvinok polyhedral exponential-transform formula is classical. For a modern primary application and explicit homogeneous rational vertex factors see *The null set of a polytope, and the Pompeiu property for polytopes*, https://repositorio.usp.br/bitstreams/1b799236-7b64-4bd5-b256-63eae23dc1ee . We supplied a direct triangulation proof of the required generic-line form (4)–(6).
- S. Gao, A. Lauder, *Decomposition of polytopes and polynomials*, and standard Newton-polytope algebra, for related geometric factorization techniques. The only such identities required in the proof are established directly in Lemma 1.

Independent exact current-priority and mathematical review requested; no claim regarding arbitrary nonpolyhedral bodies.