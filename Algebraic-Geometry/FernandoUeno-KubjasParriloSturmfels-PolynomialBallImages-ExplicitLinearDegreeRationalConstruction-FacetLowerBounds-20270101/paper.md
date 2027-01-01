# Polynomial images of balls: explicit linear-degree polytope maps and facet-count lower bounds

Blake Stone — January 1, 2027

## Abstract

Fernando and Ueno proved that every compact convex polytope is a polynomial image of the closed unit ball of its own dimension and explicitly asked for minimum polynomial degrees when the source has that dimension or one more. We give elementary quantitative bounds for the convex subclass of their question. If an \(n\)-polytope is a union of \(m\) simplices, an explicit polynomial map from the \((n+1)\)-ball onto it has total degree at most \(4m-1\). The construction uses the Hermite–Fejér cardinal partition at Chebyshev nodes and a matching Chebyshev disk-slice rescaling. For rational vertices the same degree bound is achievable with rational coefficients: a symmetric rational perturbation of contracted Chebyshev nodes preserves the required positivity. Conversely any degree-\(D\) polynomial map from the \(n\)-ball onto a full-dimensional \(n\)-polytope with \(f\) facets obeys \(f\le n(D-1)+1\); if the source is the \((n+1)\)-ball then \(f\le[n(D-1)]^2+2n(D-1)+2\). These universal lower bounds follow from the irreducible algebraic components of the interior and sphere critical loci. In particular for the original Kubjas–Parrilo–Sturmfels soccer-ball problem the formula is explicit of degree at most \(4(N-2)-1\) for every convex \(N\)-gon, while any 3-ball map requires degree at least \((1+\sqrt{N-1})/2\). The 2-ball minimum is at least \((N+1)/2\). The existence results in the original papers are fully credited; the quantitative bounds do not determine the minimum degree in general.

## 1. Problem, notation and statements

Write \(\overline B^k=\{x\in\mathbb R^k:|x|\le1\}\). For a polynomial map its degree means the largest total degree of its coordinate polynomials. Let \(K\subset\mathbb R^n\) be a compact convex full-dimensional polytope, with \(n\ge2\). Let \(f(K)\) be its number of facets (maximal \((n-1)\)-dimensional faces), and let
\[
  d_k(K)=\min\{\deg F:F:\mathbb R^k\to\mathbb R^n
                          \text{ polynomial},\ F(\overline B^k)=K\}.
\]
Existence for \(k=n,n+1\) follows from Fernando–Ueno [1, Theorems 1.3 and 1.4], much more generally for finite unions of convex polyhedra connected by analytic paths. Their Question 1.4 (arXiv:2401.12579, p. 6) asks for the minimum degrees in these two source dimensions.

Earlier, Kubjas–Parrilo–Sturmfels [2, Problem 1, p. 18] asked for explicit polynomials mapping the 3-ball onto an arbitrary convex polygon. Fernando–Ueno solved this existence problem (indeed with the 2-ball); we focus here on an elementary explicit quantitative construction in the original 3-ball setting and its higher-dimensional counterpart. We do not claim the first existence theorem.

**Theorem A (explicit upper degree).** Suppose \(K=\bigcup_{j=1}^m S_j\), where each \(S_j\) is an \(n\)-simplex contained in \(K\). A triangulation is sufficient, but interior disjointness is not required. Then
\[
                            d_{n+1}(K)\le4m-1.                \tag{1}
\]
In particular every convex polygon with \(N\ge3\) vertices is the image of the 3-ball under the explicit map of Section 2 with degree at most \(4N-9\). This includes the case of an arbitrary specified triangulation.

**Theorem B (rational coefficient refinement).** If the vertices in the chosen simplex cover have rational coordinates, the degree bound in (1) holds with **rational** coefficients for the map. In particular every rational convex polytope admits a rational-coefficient polynomial map of this degree from the \((n+1)\)-ball. There is a terminating exact algorithm to choose its universal rational selector nodes depending only on \(m\); we do not assert a bit-complexity bound for that search.

**Theorem C (facet-count lower bounds).** For any polynomial \(F\) mapping the closed ball onto \(K\), with degree \(D\), one has
\[
\begin{array}{ll}
\displaystyle f(K)\le n(D-1)+1,&\text{source }\overline B^n,\\[2mm]
\displaystyle f(K)\le [n(D-1)]^2+2n(D-1)+2,
                                      &\text{source }\overline B^{n+1}.
\end{array}                                                   \tag{2}
\]
Consequently
\[
 d_n(K)\ \ge\ \left\lceil 1+\frac{f(K)-1}{n}\right\rceil,\qquad
 d_{n+1}(K)\ \ge\
      \left\lceil 1+\frac{\sqrt{f(K)-1}-1}{n}\right\rceil.     \tag{3}
\]
For an \(N\)-gon this gives \(d_2(K)\ge\lceil(N+1)/2\rceil\) and \(d_3(K)\ge\lceil(1+\sqrt{N-1})/2\rceil\). In particular there is no uniform degree bound for all polygons in either of these fixed source dimensions.

The lower proof uses only a finite critical-locus component count and the fact that every facet must be supported by one full irreducible image. It applies to arbitrary polynomial coefficients and does not assume a generic map. The upper and lower orders do not generally match in source dimension \(n+1\); this remains a degree-bound contribution to Question 1.4, not a complete minimum-degree classification.

## 2. Explicit Chebyshev selector formula

We first prove Theorem A. Let \(T_m\) and \(U_{m-1}\) be the usual first- and second-kind Chebyshev polynomials, given by
\[
  T_m(\cos\theta)=\cos(m\theta),\qquad
  U_{m-1}(\cos\theta)=\frac{\sin(m\theta)}{\sin\theta}.
\]
The latter identity on the open interval defines its polynomial extension to all real arguments. In particular
\[
              T_m(t)^2+(1-t^2)U_{m-1}(t)^2=1.                \tag{4}
\]
Let
\[
      r_j=\cos\frac{(2j-1)\pi}{2m},\qquad 1\le j\le m,
\]
be the distinct zeros of \(T_m\) in \((-1,1)\). Let
\[
 \ell_j(t)=\frac{T_m(t)}{T'_m(r_j)(t-r_j)}
\]
denote the Lagrange cardinal polynomial of degree \(m-1\), with the removable value at \(r_j\) filled in. Thus \(\ell_j(r_i)=\delta_{ij}\).

The classical Hermite–Fejér cardinal polynomials at these nodes are
\[
 \beta_j(t) = \frac{1-tr_j}{1-r_j^2}\ell_j(t)^2
             = \frac{(1-tr_j)T_m(t)^2}{m^2(t-r_j)^2}.         \tag{5}
\]
The second expression follows from
\(|T'_m(r_j)|=m/\sqrt{1-r_j^2}\), by differentiating the trigonometric definition. Both expressions define actual polynomials, not rational functions, and \(\deg\beta_j\le2m-1\). They satisfy
\[
    \beta_j(t)\ge0\quad(-1\le t\le1),\qquad
    \beta_j(r_i)=\delta_{ij},\qquad
    \sum_{j=1}^m\beta_j(t)=1.                                \tag{6}
\]
Here positivity follows directly from \(1-tr_j>0\) and the square. To verify the partition identity explicitly, the Chebyshev differential equation
\[
             (1-t^2)T_m''-tT_m'+m^2T_m=0
\]
gives
\(\ell'_j(r_j)=T_m''(r_j)/(2T'_m(r_j))=r_j/(2(1-r_j^2))\).
Differentiating (5) therefore gives \(\beta_j'(r_j)=0\); at all other nodes the derivative also vanishes since \(\ell_j^2\) has a double zero. The polynomial \(\sum_j\beta_j-1\), of degree at most \(2m-1\), has a double zero at each of the \(m\) distinct nodes, so is identically zero. This establishes all of (6).

Write the vertices of \(S_j\) as \(v_{j,0},v_{j,1},\dots,v_{j,n}\). The elementary square-coordinate simplex map
\[
 Q_j(y)=v_{j,0}+\sum_{i=1}^n y_i^2(v_{j,i}-v_{j,0}),
                      \qquad y\in\overline B^n,             \tag{7}
\]
has image exactly \(S_j\). Indeed the \(n+1\) barycentric weights are \(y_1^2,\ldots,y_n^2,1-\sum_i y_i^2\), and every nonnegative barycentric weight vector with sum one is realized by the appropriate square roots. This map is an existing elementary construction, also used in [1, Lemma 2.5].

Let \((t,x)\in\mathbb R\times\mathbb R^n\), and define
\[
 F(t,x)=\sum_{j=1}^m\beta_j(t)\,
                             Q_j\big(U_{m-1}(t)x\big).       \tag{8}
\]
This is the promised explicit polynomial map from \(\mathbb R^{n+1}\) to \(\mathbb R^n\). On the unit ball \(t^2+|x|^2\le1\), equation (4) yields
\[
             |U_{m-1}(t)x|^2
                     \le (1-t^2)U_{m-1}(t)^2
                     =1-T_m(t)^2\le1.
\]
Consequently every term \(Q_j(U_{m-1}(t)x)\) lies in \(S_j\subset K\), and their convex combination (8) belongs to \(K\) by (6) and the convexity of \(K\).

At the selector slice \(t=r_j\), equation (4) gives
\[
                   |U_{m-1}(r_j)|=(1-r_j^2)^{-1/2}.
\]
The map \(x\mapsto U_{m-1}(r_j)x\) thus sends that entire slice \(\{|x|\le\sqrt{1-r_j^2}\}\) onto \(\overline B^n\). By the cardinal property (6), (8) restricted to the slice becomes exactly \(Q_j(U_{m-1}(r_j)x)\) and hence covers \(S_j\). The union of these slices covers \(K=\bigcup_j S_j\) in the target, proving equality of the image, not just equality of its convex hull.

Finally, the degree in \((t,x)\) of each nonconstant term in \(Q_j(U_{m-1}(t)x)\) is at most \(2(m-1)+2=2m\); adding the factor \(\beta_j\) of degree at most \(2m-1\) gives \(4m-1\). In the case \(m=1\) the formula is simply the degree-two simplex map, so the displayed general bound (three in that case) may be improved to two. A polygon of \(N\) vertices is triangulated into \(m=N-2\) triangles by a fan from any vertex. This gives \(4N-9\) as asserted.

The same argument works when \(Q_j:\overline B^r\to\mathbb R^n\) are arbitrary polynomial maps of degrees at most \(q\), whose images have convex union \(K\). Equation (8) with \(x\in\mathbb R^r\) then maps \(\overline B^{r+1}\) onto \(K\) with degree at most
\[
                             mq+2m-1.                       \tag{9}
\]
No such conclusion about the union is asserted when that union is nonconvex, because the convex interpolation can leave it.

## 3. Rational coefficients without increasing the degree

The Chebyshev formula uses generally irrational nodes and coefficients. For rational vertices it is possible to retain the same degree bound with rational coefficients. We prove a quantitative-free rational node existence lemma with a terminating exact selection algorithm; the selected nodes can be reused for any simplex family with the same \(m\).

**Lemma (rational positive selectors).** For every positive integer \(m\) there are distinct rational nodes \(\tau_1,\ldots,\tau_m\in(-1,1)\), symmetric about zero, such that:

(a) For their Lagrange polynomials \(L_j\), the Hermite–Fejér cardinal factors
\[
     b_j(t)=\big(1-2L'_j(\tau_j)(t-\tau_j)\big)L_j(t)^2        \tag{10}
\]
are nonnegative on \([-1,1]\), sum to one, and satisfy \(b_j(\tau_i)=\delta_{ij}\).

(b) The rational-coefficient normalized polynomial
\[
                       P(t)=\prod_{j=1}^m\frac{t-\tau_j}{1-\tau_j}
                                                                  \tag{11}
\]
satisfies \(|P(t)|\le1\) on \([-1,1]\). In particular \(P(1)=1\), and \(P(-1)=(-1)^m\) by symmetry of the node list.

*Proof.* For \(m=1\) take \(\tau_1=0\); both statements are immediate. Suppose \(m\ge2\), let \(r_j\) be the Chebyshev roots as before, and choose a real contraction parameter
\[
                          \max_j|r_j|<s<1 .
\]
Begin with the symmetric (generally irrational) nodes \(\widehat\tau_j=s r_j\). Their Lagrange polynomials are \(\ell_j(t/s)\) in the notation of Section 2. Thus the linear factor in (10) is exactly
\[
               \frac{1-r_j t/s}{1-r_j^2},
\]
which is strictly positive on the entire interval \([-1,1]\), since \(|r_j|<s\). The coefficients of a Lagrange polynomial, and hence this linear factor, depend continuously on distinct nodes, as is clear from their product formula. Therefore all the factors remain strictly positive for every sufficiently small perturbation of the nodes.

For these contracted nodes the normalized polynomial (11) is
\[
                        \widehat P(t)=T_m(t/s)/T_m(1/s).
\]
We have \(\widehat P(1)=1,\ \widehat P(-1)=(-1)^m\) and
\[
                           |\widehat P(t)|<1\qquad(-1<t<1).
\]
For \(|t|\le s\) this follows from \(|T_m(t/s)|\le1<T_m(1/s)\). For \(s<|t|<1\) it follows from parity and strict monotonicity of \(T_m\) on \((1,\infty)\); the latter follows from \(T_m(\cosh u)=\cosh(mu)\) for \(u>0\). Moreover \(\widehat P'(1)>0\). It follows that \(\widehat P'>0\) on some fixed interval \([1-\delta,1]\), with \(\widehat P\) positive there if \(\delta>0\) is chosen sufficiently small. By parity the corresponding strict endpoint inequalities hold on the left.

Perturb the nodes symmetrically, so that opposite nodes remain opposites and a central zero if present remains zero. The perturbed polynomial \(P\) in (11) still has exactly the endpoint values \(1,(-1)^m\), by symmetry. Its coefficients converge to those of \(\widehat P\) as nodes converge, and hence \(P\) and \(P'\) converge uniformly on the closed interval. For sufficiently small perturbations we have \(P'>0\) and \(P>0\) on \([1-\delta,1]\); with \(P(1)=1\) this gives \(|P|\le1\) there. Parity gives the same on \([-1,-1+\delta]\). On the compact interior interval \([-1+\delta,1-\delta]\), strict inequality for \(\widehat P\) leaves a positive uniform margin, so small perturbations retain \(|P|<1\) there. Together this proves (b) on a sufficiently small symmetric neighborhood of the contracted nodes.

One can choose symmetric rational nodes in this neighborhood by density of rational numbers, retaining distinctness and the open interval. For these nodes all factors of (10) are positive, so the \(b_j\) are nonnegative. Their cardinal values and zero derivatives at all nodes follow from (10) directly: at its own node the derivative \(2L'_j\) of the square is canceled by that of the linear factor, and at all others the square vanishes to order at least two. Again the sum minus one has degree at most \(2m-1\) and at least \(2m\) zeros with multiplicity, proving the exact partition identity in (a).

This proof gives a terminating rational selection procedure. Enumerate distinct symmetric rational node lists in \((-1,1)\) (for example by increasing numerator and denominator bounds). Test each linear factor of (10) for nonnegativity at both endpoints, and test \(1-P^2\ge0\) on \([-1,1]\) by exact univariate rational polynomial sign determination, obtainable from Sturm sequences and real-root isolation. All conditions are exact and decidable. The existence just proved ensures termination. No bound on the denominator size or search time is claimed. \(\square\)

For such rational nodes define the rational-coefficient polynomial
\[
                       A(t)=\frac{1-P(t)^2}{1-t^2}.           \tag{12}
\]
This is a polynomial (not merely a function on the open interval), since the numerator vanishes at both distinct points \(1,-1\). Its degree is at most \(2m-2\). Part (b) implies \(A(t)\ge0\) on \((-1,1)\) and hence also at both endpoints by continuity. Furthermore
\[
    (1-t^2)A(t)\le1,\qquad
             A(\tau_j)=\frac{1}{1-\tau_j^2}.                 \tag{13}
\]
The first equality in (12) also shows \((1-t^2)A(t)=1-P(t)^2\ge0\) on the interval. The selector scaling factor \(A\) need not be a square polynomial; squared coordinates in the simplex map eliminate that need.

Indeed define
\[
 \widetilde F(t,x)=\sum_{j=1}^m b_j(t)\left[
       v_{j,0} + A(t)\sum_{i=1}^n x_i^2(v_{j,i}-v_{j,0})
                                   \right].                \tag{14}
\]
Every coefficient is rational if the vertices are rational. On the ball, \(A(t)\ge0\) and \(A(t)|x|^2\le A(t)(1-t^2)\le1\), so the bracket is a convex combination of the vertices of the corresponding simplex, and \(b_j\ge0\) sum to one. Thus \(\widetilde F\) takes values in \(K\). At \(t=\tau_j\), the cardinal property (a) leaves only the \(j\)-th bracket, and \(A(\tau_j)=1/(1-\tau_j^2)\) exactly normalizes the slice radius. As in the proof of (7), every point of \(S_j\) is obtained by choosing the squared \(x_i\) to be the desired barycentric weights times \(1-\tau_j^2\). Therefore the image is exactly \(K\). The degree is at most \((2m-1)+(2m-2)+2=4m-1\), proving Theorem B.

For a rational polytope a triangulation using only rational points is always available (e.g. a pulling triangulation using vertices); in dimension two the vertex fan is immediate. Thus the rational-coordinate conclusion applies to every rational polytope.

## 4. Facets and critical images

We prove Theorem C. Suppose \(F=(F_1,\ldots,F_n):\mathbb R^k\to\mathbb R^n\) is polynomial of degree at most \(D\), \(k=n\) or \(n+1\), and \(F(\overline B^k)=K\). Since \(K\) is full-dimensional, \(D\ge1\), and \(F\) has differential rank \(n\) somewhere. For example, if every real differential had rank less than \(n\), Sard's theorem for the smooth map would force the image to have zero \(n\)-dimensional Lebesgue measure, contrary to the nonempty interior of \(K\). Equivalently, the complexified coordinate map is dominant. We use its complexification to count possible algebraic boundary components; all polynomials defining the real image need not be generic.

At every interior preimage \(x\in B^k\) of a boundary point \(F(x)\in\partial K\), the differential of \(F\) has rank less than \(n\): otherwise a neighborhood of \(x\) inside the ball would map onto a neighborhood of \(F(x)\) by the submersion theorem. If \(k=n+1\) and \(x\in\partial B^{n+1}\), then the restricted derivative of \(F\) on the real \(n\)-sphere also has rank less than \(n\) by the same submersion argument on the sphere itself. When \(k=n\), all sphere preimages can simply be treated together, since the sphere dimension is \(n-1\). Every boundary point has at least one preimage, by hypothesis. Hence the entire boundary of \(K\) is contained in the union of the corresponding critical images.

We use the following basic algebraic observation. Let \(Z\) be an irreducible complex algebraic component on which the polynomial map has differential rank at most \(n-1\) along the smooth locus of \(Z\). Then the Zariski closure \(\overline{F(Z)}^{\,\mathrm{Zar}}\) is irreducible and has dimension at most \(n-1\). Irreducibility is preserved by a polynomial map and closure. For the dimension assertion, if the image closure had dimension \(n\), then the \(n\) component functions restricted to \(Z\) would be algebraically independent in its function field. In characteristic zero their differentials are independent over that function field (extend to a transcendence basis and use separability of the remaining algebraic extension, or the standard generic differential rank theorem). The generic derivative along the smooth locus would then have rank \(n\), a contradiction. The same conclusion follows directly by dimension if \(\dim Z\le n-1\).

For each facet \(P\) of \(K\), let \(H_P\subset\mathbb C^n\) be the complexification of its affine supporting hyperplane. The relative real interior of \(P\) is Zariski dense in \(H_P\), because a polynomial in real affine coordinates vanishing on its nonempty relatively open real subset must vanish identically. If \(P\) is covered by finitely many of the algebraic image closures just described, then \(H_P\) is contained in their union. An irreducible hyperplane cannot be contained in a finite union of proper closed subsets, so it is contained in one of these closures; by irreducibility and dimension at most \(n-1\), that closure must equal \(H_P\). Distinct facets of a full-dimensional convex polytope have distinct affine supporting hyperplanes, and thus cannot be supplied by the same irreducible image closure. Components whose dimension is less than \(n-1\) cannot supply a facet. This is the decisive counting principle.

### 4.1. Source dimension \(n\)

The interior critical locus is contained in the complex hypersurface
\[
                    \det DF(x)=0,\qquad x\in\mathbb C^n .
\]
Its defining polynomial is nonzero and has degree at most \(d=n(D-1)\), since each derivative entry has degree at most \(D-1\). If it is constant nonzero, the locus is empty. Otherwise the number of irreducible hypersurface components is at most \(d\), by factorization of a nonzero polynomial. Each has image closure of dimension at most \(n-1\) by its rank condition.

The boundary sphere is contained in the single irreducible affine complex quadric
\[
                          Q=\{x\in\mathbb C^n:\sum x_i^2=1\}.
\]
The quadric is smooth and irreducible for \(n\ge2\) (in dimension two it is the nonsingular irreducible affine conic); its dimension is \(n-1\). The closure of its image is irreducible of dimension at most \(n-1\) and supplies at most one facet. Thus the total number of different facet hyperplanes is bounded by \(d+1\). This proves the first inequality of (2).

### 4.2. Source dimension \(n+1\)

Let \(M_1,\dots,M_{n+1}\) be the maximal \(n\times n\) minors of \(DF\) over \(\mathbb C\); discard those identically zero. At least one is nonzero, and each has degree at most \(d=n(D-1)\). Let \(G\) be their greatest common divisor, up to a nonzero scalar, with \(g=\deg G\), \(0\le g\le d\). Write \(M_i=G N_i\), so the nonzero \(N_i\) have greatest common divisor one and degrees at most \(d-g\). The rank-deficient locus is the union of \(\{G=0\}\) and the common zero set of all the \(N_i\).

If \(G\) is nonconstant, its hypersurface has at most \(g\) irreducible components of dimension \(n\); all are rank-deficient and hence have image dimension at most \(n-1\). If \(G\) is constant there are no such components. It remains to bound the possible dimension-\((n-1)\) components of the residual common zero set. Any residual constant nonzero polynomial makes that set empty. Otherwise select one nonconstant \(N_i\), and then a linear combination of the remaining residual family relatively prime to it. This is possible because each of its finitely many irreducible factors fails to divide at least one residual polynomial (the residual gcd is one), and the bad linear combinations lie in finitely many proper linear subspaces of the coefficient space over the infinite field \(\mathbb C\). The chosen pair \(A,B\) are coprime and have degrees at most \(d-g\).

The common zero set of \(A,B\) in \(\mathbb C^{n+1}\) has pure codimension two if nonempty: a minimal prime over two equations has height at most two by the principal ideal theorem, and height one would be a common irreducible divisor. Its irreducible components are thus of dimension \(n-1\). Their total degree is at most \(\deg A\deg B\le(d-g)^2\), by projective Bézout (homogenize and count the components intersecting the affine chart; the coprime homogeneous equations have no codimension-one common component). Every irreducible residual component of dimension at least \(n-1\) must itself be a full dimension-\((n-1)\) component of this complete intersection, because it is contained in a component of that dimension and a proper closed irreducible subset has smaller dimension. Hence the number of potentially facet-producing residual components is at most \((d-g)^2\). Those of smaller dimension are irrelevant by the counting principle.

Combining the hypersurface and residual counts, the interior critical locus supplies at most
\[
                 g+(d-g)^2\ \le\ d^2                      \tag{15}
\]
facet hyperplanes for the integer \(d\ge1\), since the function of \(g\in[0,d]\) is convex and its endpoint maxima are \(d^2,d\). For \(d=0\) the nonzero minor is constant and there is no rank-deficient locus, so the bound \(d^2=0\) holds as well.

Next consider the complex sphere
\[
                    Q=\{x\in\mathbb C^{n+1}:\sum x_i^2=1\}.
\]
It is smooth and irreducible of dimension \(n\). A polynomial defining its restricted critical locus is
\[
             J(x)=\det
               \begin{bmatrix}
                 \nabla F_1(x)\\[-1mm]\vdots\\
                 \nabla F_n(x)\\
                 x^{\mathsf T}
               \end{bmatrix},\qquad \deg J\le d+1.           \tag{16}
\]
Indeed the tangent space to \(Q\) is the kernel of the nonzero linear functional \(x^{\mathsf T}\), and the \(n\) rows of \(DF\) restricted to this \(n\)-dimensional kernel are independent if and only if adjoining \(x^{\mathsf T}\) gives full rank \(n+1\). If \(J\) vanishes identically on \(Q\), then the restricted map has generic tangent rank at most \(n-1\), so its entire image closure is one irreducible algebraic set of dimension at most \(n-1\). It supplies at most one facet. If \(J\) does not vanish identically on \(Q\), the locus \(Q\cap\{J=0\}\) is a proper hypersurface in \(Q\) (possibly empty), and its irreducible components have dimension \(n-1\). The degree bound by Bézout with the quadric is
\[
                          2(d+1).
\]
The number of components is at most this degree. Their image closures have dimension at most \(n-1\), so they supply at most \(2(d+1)\) facet hyperplanes. This also bounds the identically-zero restricted case. Adding (15) gives
\[
                           f(K)\le d^2+2d+2,
\]
as claimed. This proof includes nongeneric maps with common minor factors or with critical sphere entire; the generic discriminant degrees alone would not suffice.

Rearranging the two facet bounds gives (3), proving Theorem C.

## 5. A few exact and quantitative consequences

For an \(n\)-simplex, \(f=n+1\), so the same-dimensional lower bound in (3) gives \(D\ge2\); the elementary squared-coordinate map (7) on \(\overline B^n\) attains it. Thus \(d_n(K)=2\). The extra-dimensional minimum for that simplex is also two, since an affine image of a ball is an ellipsoid or a lower-dimensional set, never a full-dimensional polytope when \(n\ge2\).

For a same-dimensional map onto the hypercube \(Q_n=[-1,1]^n\), the first bound of (3) gives \(D\ge3\) for every \(n\ge2\), since \(f(Q_n)=2n\). For \(2\le n\le4\) this is attained by the simple coordinatewise cubic Chebyshev map
\[
              (x_1,\ldots,x_n)
                       \longmapsto (T_3(x_1),\ldots,T_3(x_n)).
\]
Each output coordinate is in \([-1,1]\) because \(|x_i|\le1\). Conversely \(T_3\) maps \([-1/2,1/2]\) onto \([-1,1]\); for any vector in the cube choose one preimage in this central interval for each coordinate. Their squared norm is at most \(n/4\le1\), proving surjectivity. Hence the same-dimensional minimum degree for a parallelepiped is exactly three in dimensions two, three and four, by affine transfer. The construction of cube images itself is known; Fernando–Ueno [1, Corollary 2.9] gives it in every dimension via a cylinder induction, and [2, Example 10] already uses the cubic Chebyshev device in three variables. The exact lower certificate above is the point here.

More generally, if \(d\) is any positive odd integer with
\[
                         n\sin^2(\pi/(2d))\le1,
\]
then the coordinatewise \(T_d\) map from \(\overline B^n\) onto \(Q_n\) is surjective: the central interval \([-\sin(\pi/(2d)),\sin(\pi/(2d))]\) maps onto \([-1,1]\), by \(T_d(\sin\theta)=\cos(d(\pi/2-\theta))\) on that interval and oddness of \(d\). Independent preimages therefore lie in the ball. Taking the smallest suitable odd integer gives an elementary degree upper bound \(O(\sqrt n)\). We do not claim optimality in higher dimensions.

For general polygons the estimates give explicit dimension-sensitive complexity:
\[
           d_2(K)\ge\left\lceil\frac{N+1}{2}\right\rceil,
  \qquad
           \left\lceil\frac{1+\sqrt{N-1}}2\right\rceil
                           \le d_3(K)\le4N-9.
\]
These are universal in the shape, with rational-coefficient upper map for rational polygons. The exact minimum degree and whether the 3-ball upper can be made sublinear remain open here.

## 6. Sources and distinction

[1] J. F. Fernando and C. Ueno, *On polynomial images of a closed ball*, J. Math. Soc. Japan **75** (2023), 679–719, arXiv:2401.12579, https://arxiv.org/pdf/2401.12579 . Theorems 1.3 and 1.4 establish the full existence problem for finite unions of full-dimensional convex compact polyhedra connected by analytic paths, respectively with source dimension \(n+1\) and \(n\); their Question 1.4 (arXiv p. 6) explicitly asks minimum degree in these dimensions. Their Question 1.5 extends it to unions of bricks. Their constructive algorithms and the smart-polynomial-curve approximation/interpolation machinery are important antecedents; their complexity discussion refers to Fernando's polynomial/Nash-path estimates (their [Fe3], Remark 4.8). Their Lemma 2.5 gives the squared-coordinate simplex map, Corollary 2.6 obtains degree-two maps from the ball of vertex-count-minus-one dimension, and Corollary 2.9 gives hypercube images in the same dimension. The present contribution is the elementary explicit **quantitative** convex-union construction with just one auxiliary dimension, the rational-coefficient version of the same degree, and universal facet-count degree lower bounds. No first existence claim is made.

[2] K. Kubjas, P. A. Parrilo and B. Sturmfels, *How to flatten a soccer ball*, in Homological and Computational Methods in Commutative Algebra, Springer INdAM Series **20** (2017), 141–162, arXiv:1606.02253v2, https://arxiv.org/pdf/1606.02253 . Problem 1, p. 18 of the arXiv manuscript, asks explicitly for polynomials mapping the 3-ball onto an arbitrary convex polygon; Examples 9–10 give triangle/square and cubic Chebyshev examples. Section 2 studies the generic algebraic boundary from interior and restricted critical loci, an important antecedent to the nongeneric facet-count argument in Section 4 above. Their generic branch-degree calculation is not being claimed anew.

[3] The Hermite–Fejér cardinal interpolation formula (5) and the Chebyshev identity (4) are classical univariate polynomial facts. We prove the exact identities and positivity needed here in Section 2, and use them in combination with the slice-rescaling and convex simplex cover to get the explicit map. No new univariate interpolation theorem is asserted.

The stated estimates address the quantitative convex-body subclass of Question 1.4; the exact minimum degree in general, including the same-dimensional construction for arbitrary polytopes and the full analytically path-connected nonconvex class, is not settled here.