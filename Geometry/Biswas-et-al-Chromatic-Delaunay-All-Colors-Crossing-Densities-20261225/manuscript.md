# Exact crossing densities for arbitrarily many independently coloured Poisson–Voronoi tessellations in every dimension

Candidate manuscript for independent review, 25 December 2026. No external referee acceptance or settled priority is claimed. The general translative/coarea machinery is classical; the purpose is to give its explicit evaluation for the named chromatic Delaunay problem, including arbitrary colour probabilities.

## Abstract

Biswas, Cultrera di Montesano, Draganov, Edelsbrunner and Saghafian, *On the Size of Chromatic Delaunay Mosaics*, Discrete & Computational Geometry 75 (2026), 24–47, ask in §6 for the exact density of crossings involving three colours in dimension three, and more generally arbitrarily many colours in higher dimension. Their Theorems 5.1–5.2 already provide the planar all-colour and two-colour all-dimensional formulas. We obtain the density of every feasible crossing type in every dimension and its analogue for intersections of positive dimension. The computation is a direct application of stationary marked-face intensity and the classical translative intersection formula, with a short Gaussian calculation giving an explicit multiblock angular constant. In particular, the density of triple-facet crossings in dimension three with three independent equal-probability colour classes is $(4\pi^2/9)\Gamma(5/3)^3\rho$, about $3.227104\rho$. The total crossing density for any fixed number of colours is maximized uniquely by equal colour probabilities; the dependence on the number of equally likely colours is an explicit polynomial.

## 1. Setting and theorem

Let $d\ge2$, $m\ge2$, and let $\Phi$ be a homogeneous stationary Poisson point process in $\mathbb R^d$ of intensity $\rho>0$. Independently colour each point with colour $i$ with probability $p_i$, where $p_i>0$ and $\sum_{i=1}^m p_i=1$. By Poisson splitting the colour classes $\Phi_i$ are independent stationary isotropic Poisson point processes of intensities $\lambda_i=\rho p_i$.

Write $\mathcal F_i(q)$ for the set of distinct faces of dimension $q$ of the ordinary Voronoi tessellation of $\Phi_i$, counted once even if several full cells share a face. Use the relative interiors of faces when specifying their type. Almost surely each tessellation is locally finite, normal, and has bounded polytope cells. A point belongs to precisely one relative interior in each tessellation.

For any distinct participating colours $i_1,\ldots,i_r$ and positive codimensions $c_1,\ldots,c_r$ with $C=\sum_j c_j\le d$, define the mixed intersection set
\[
S_{\mathbf i,\mathbf c}=
\bigcup_{F_j\in\mathcal F_{i_j}(d-c_j)}
       \bigcap_{j=1}^r\operatorname{relint}(F_j).
\]
We first calculate its expected $(d-C)$-dimensional Hausdorff measure per unit $d$-volume. When $C=d$ and $r\ge2$, this is exactly the density of vertices of the overlay having that crossing type. If some colours do not participate, the term specifies that they have codimension zero at the crossing: almost surely an additional positive-codimension face cannot meet that point. The relative-interior convention excludes ambiguity at faces of higher codimension.

Let $V_{q,d}$ denote the known expected total $q$-dimensional measure of the $q$-skeleton of a unit-intensity Poisson–Voronoi tessellation per unit $d$-volume. The explicit constant from [1, Eq. (5.1)] and [2, Theorem 1.1 at order 1] is
\[
\begin{split}
V_{q,d}={}&\frac{2^{d-q+1}\pi^{(d-q)/2}}{d(d-q+1)!}
\frac{\Gamma((d^2-qd+q+1)/2)}{\Gamma((d^2-qd+q)/2)}\\
&\times
\frac{\Gamma((d+2)/2)^{\,d-q+q/d}}
{\Gamma((d+1)/2)^{\,d-q}}
\frac{\Gamma(d-q+q/d)}{\Gamma((q+1)/2)},
\qquad 0\le q<d .
\end{split} \tag{1}
\]
Set $V_{d,d}=1$. The positive power of $\pi$ in the numerator of (1) is as displayed in the published PDF, p.41; automated HTML extraction of this formula can misplace that factor. Scaling space gives the intensity-$\lambda$ constant $V_{q,d}\lambda^{(d-q)/d}$.

Define
\[
K_d(c_1,\ldots,c_r)
=\frac{\Gamma((d+1)/2)^{1-r}}{\Gamma((d-C+1)/2)}
 \prod_{j=1}^r\Gamma((d-c_j+1)/2).                    \tag{2}
\]
The constant is symmetric in its arguments; for $r=1$ it is 1.

**Theorem 1 (mixed intersection and crossing densities).** For every bounded Borel set $B\subseteq\mathbb R^d$ and the codimensions above,
\[
\mathbb E\mathcal H^{d-C}(B\cap S_{\mathbf i,\mathbf c})
=|B|\,K_d(c_1,\ldots,c_r)
        \prod_{j=1}^r \bigl[V_{d-c_j,d}\lambda_{i_j}^{c_j/d}\bigr]. \tag{3}
\]
Consequently the total expected number of multicolour crossing vertices in $B$ is $|B|\,T_d(\boldsymbol\lambda)$, where
\[
T_d(\boldsymbol\lambda)
=\sum_{\substack{0\le c_i\le d\\\sum_{i=1}^m c_i=d\\
                  |\{i:c_i>0\}|\ge2}}
   K_d((c_i)_{c_i>0})
   \prod_{i:c_i>0}V_{d-c_i,d}\lambda_i^{c_i/d}.       \tag{4}
\]
All vertices of the overlay, including vertices lying solely in one monochromatic tessellation, have total intensity
\[
V_{0,d}\rho+T_d(\boldsymbol\lambda).                 \tag{5}
\]
In particular (4) gives the exact density sought in the first open question of [1, §6] for all $d,m$ in its stated range.

We allow zero colour probabilities by defining (4) continuously and omitting the absent colours' tessellations. A term involving an absent colour is zero; no Voronoi tessellation of an empty point process is required. The count (5) refers to geometric vertices in the overlay, not to counts of every dimension of the lifted Delaunay mosaic or counts with multiplicity.

## 2. Deterministic translative identity

We give the needed special case of the classical translative intersection formula; see Schneider–Weil [3, §5.4] for the general submanifold/rectifiable-set framework.

For each $j=1,\ldots,r$, let $L_j$ be a linear subspace of dimension $d-c_j$, let $N_j$ be a $d$ by $c_j$ matrix with orthonormal columns spanning $L_j^\perp$, and let $A_j$ be a bounded Borel subset of $L_j$. The choice of orthonormal frame does not change the quantity
\[
J(N)=\sqrt{\det(N^\mathsf TN)},\qquad
N=[N_1\ \cdots\ N_r].
\]
Assume the concatenated $d$ by $C$ matrix has full column rank. We claim
\[
\int_{(\mathbb R^d)^r}
\mathcal H^{d-C}\left(B\cap\bigcap_{j=1}^r(A_j+t_j)\right)
\,dt_1\cdots dt_r
=J(N)|B|\prod_{j=1}^r\mathcal H^{d-c_j}(A_j).       \tag{6}
\]
Indeed, write uniquely $t_j=u_j+N_jz_j$ with $u_j\in L_j$, $z_j\in\mathbb R^{c_j}$, so Lebesgue measure splits orthogonally. For a given point $x$, membership in $A_j+t_j$ is equivalent to
\[
N_j^\mathsf T x=z_j,\qquad P_{L_j}x-u_j\in A_j.
\]
For fixed $(z_j)$ and $x$ on the affine fibre $N^\mathsf T x=z$, integration over all tangent shifts $u_j$ of the membership indicators gives $\prod_j\mathcal H^{d-c_j}(A_j)$. Hence by Tonelli the left side of (6) equals this product times
\[
\int_{\mathbb R^C}\mathcal H^{d-C}(B\cap\{x:N^\mathsf T x=z\})\,dz.
\]
The linear coarea formula for $N^\mathsf T:\mathbb R^d\longrightarrow\mathbb R^C$ makes the latter integral $J(N)|B|$. This proves (6), including $C=d$ where the Hausdorff measure is counting measure. Relatively open polytopes are allowed. No boundary correction appears.

If $C>d$ the linear map $x\mapsto(N_j^\mathsf T x)_{j=1}^r$ has image a proper subspace of $\mathbb R^C$, so almost every vector of normal translation coordinates has no common solution at all. If $C\le d$ but the rank is deficient, again almost every vector of normal coordinates has no solution. These observations will exclude nontransverse or overdetermined intersections for independent stationary random tessellations.

## 3. Stationary face intensities and orientation weights

For completeness the same identity holds for independent stationary random collections of bounded polytope faces, even non-isotropic ones, under finite mean face-centre intensities and finite Hausdorff-volume intensities. Anchor each face at its relative centroid, so that its translated shape lies in its own linear tangent space, and record this shape and tangent space as a mark. For codimension $c_j$, stationarity implies that the expected marked counting measure is
\[
dt\,\nu_j(dA,dL),
\]
where $\nu_j$ is the intensity measure of marked anchored faces. This follows from translation invariance of the measure in the anchor variable and uniqueness of Haar measure on $\mathbb R^d$, applied first to rectangular measurable sets of marks and locations and then by a monotone class argument. Finite face-centre intensity for the Poisson–Voronoi tessellation is standard and also follows from the known finite dual Poisson–Delaunay face intensities [2, Theorem 1.2]. Changing from a dual Delaunay-cell centre to its corresponding Voronoi-face centroid is a translation-covariant one-to-one displacement of the stationary marked point process; its spatial intensity is unchanged by integrating the displacement against Lebesgue measure.

The directional finite measure
\[
\tau_j(D)=\int \mathcal H^{d-c_j}(A)1_{\{L^\perp\in D\}}\,\nu_j(dA,dL)
\]
has total mass $s_j$, the mean Hausdorff-volume intensity of the face family. To see this, integrate the measure of $(A+t)\cap B$ over $t$ and use Fubini; it equals $|B|\mathcal H^{d-c_j}(A)$. Thus the formula counts shared faces only once; the union measure equals the sum on relative interiors.

For the selected colours, independence of the random marked counting measures allows expectation of a nonnegative sum over face tuples to be computed using the product of their individual intensity measures. Integrating the anchor coordinates by (6), with the zero-probability rank exceptions just noted, gives
\[
\mathbb E\sum_{F_1,\ldots,F_r}
\mathcal H^{d-C}\left(B\cap\bigcap_j\operatorname{relint}F_j\right)
=|B|\int J(N_1,\ldots,N_r)\prod_j\tau_j(dL_j^\perp). \tag{7}
\]
For overdetermined tuples with $C>d$, one instead uses the indicator that the intersection is nonempty and the proper-subspace argument following (6); its translative integral is zero, so almost surely no such face tuple has common intersection. This statement holds on all of space, not just a fixed bounded window, by countable exhaustion. The same is true of non-full-column-rank tuples with $C\le d$. All face sums are nonnegative measurable and Tonelli applies; local finiteness gives finite counts in a bounded window and formula (7) gives finite expected intersection measure.

For the Poisson–Voronoi model, rotational invariance of the mark process and invariance of each face volume imply $\tau_j=s_j\,\gamma_{d,c_j}$, where $\gamma_{d,c_j}$ is the uniform probability on the Grassmannian of $c_j$-planes. The uniqueness of invariant probability on this compact homogeneous space justifies uniformity after weighting by face volume. No independence of orientation and shape in an individual tessellation is asserted or needed. Distinct colour classes are independent, so the directional measures enter as a product. By the known single-colour skeleton formula, $s_j=V_{d-c_j,d}\lambda_{i_j}^{c_j/d}$.

The common intersection of relative interiors of a face tuple with full normal rank is, if nonempty, a relatively open convex polytope of dimension $d-C$ in the common affine plane. For fixed participating colours and dimensions the intersections are pairwise disjoint because the relative interiors in each tessellation partition space. Thus the sum on the left side of (7) is the Hausdorff measure of $B\cap S_{\mathbf i,\mathbf c}$. If nonparticipating colours are also considered, their skeletons can only cut the set into lower-dimensional strata; their positive-codimension intersections have zero $(d-C)$-measure (and are impossible when $C=d$), by the same transverse argument and the countable collection of faces. Hence the measure in (3) agrees with the corresponding mixed type of the full overlay.

It remains to compute the mean of $J(N_1,\ldots,N_r)$ for independent uniform normal planes.

## 4. Angular constant, by Gaussian QR volumes

We provide a short direct derivation. Let $U$ be a Haar orthonormal $d$ by $c$ frame, and $P$ an orthogonal projection to a fixed $h$-plane, with $c\le h\le d$. Write $\operatorname{vol}_c(M)=\sqrt{\det(M^\mathsf TM)}$ for the volume of the parallelotope of the columns of $M$. Then
\[
\mathbb E\operatorname{vol}_c(PU)
=\frac{\Gamma((h+1)/2)\Gamma((d-c+1)/2)}
       {\Gamma((h-c+1)/2)\Gamma((d+1)/2)}.           \tag{8}
\]
To prove this, take a $d$ by $c$ matrix $G$ of independent standard normals and its thin QR decomposition $G=UR$, with positive diagonal in $R$. The frame is Haar and independent of $R$, by rotational invariance and the uniqueness of Haar frame law conditional on the Gram matrix. Multiplicativity of parallelotope volume under invertible right multiplication gives
\[
\mathbb E\operatorname{vol}_c(PG)
=\mathbb E\operatorname{vol}_c(PU)\,\mathbb E|\det R|.
\]
In orthonormal coordinates $PG$ has the law of an $h$ by $c$ matrix of iid standard normals. Gram–Schmidt shows that the volume of an $a$ by $c$ Gaussian matrix is a product of independent chi variables with degrees of freedom $a,a-1,\ldots,a-c+1$; each next column has a rotationally invariant Gaussian residual in the independent orthogonal complement of the span of the preceding columns. Their expectations are
$\mathbb E\chi_b=\sqrt2\,\Gamma((b+1)/2)/\Gamma(b/2)$, by integrating the standard chi density. Thus the ratio of the mean volumes at dimensions $h$ and $d$ is
\[
\prod_{a=0}^{c-1}
  \frac{\Gamma((h-a+1)/2)}{\Gamma((h-a)/2)}
  \frac{\Gamma((d-a)/2)}{\Gamma((d-a+1)/2)}.
\]
Both products telescope, proving (8). Full column rank holds almost surely in both Gaussian matrices because $c\le h$.

Now form the concatenation of independent normal frames sequentially. If the preceding blocks have total dimension $C_{j-1}=\sum_{\ell<j}c_\ell$, the volume of the concatenation multiplies by the volume of the projection of block $j$ into the orthogonal complement of their span. Its conditional expected factor is (8) with $h=d-C_{j-1}$ and $c=c_j$. This proves full column rank almost surely at each stage and, by conditional expectation,
\[
\begin{split}
\mathbb E J(N_1,\ldots,N_r)
&=\prod_{j=1}^r
\frac{\Gamma((d-C_{j-1}+1)/2)\Gamma((d-c_j+1)/2)}
     {\Gamma((d-C_j+1)/2)\Gamma((d+1)/2)}\\
&=\frac{\Gamma((d+1)/2)^{1-r}}
        {\Gamma((d-C+1)/2)}
  \prod_{j=1}^r\Gamma((d-c_j+1)/2).
\end{split}
\]
This is (2). Applying (7) yields (3).

A geometric vertex of the overlay lies in unique relative interiors in each participating monochromatic tessellation. All normal constraints are in general position across colours as established above, so the sum of their codimensions must equal $d$ exactly. Conversely, a point in a tuple with full normal rank and sum $d$ is an isolated common intersection and is a vertex. Hence (4) is the disjoint sum of exactly the crossing types, and (5) adds the monochromatic type of codimension $d$ for each colour. This finishes Theorem 1.

## 5. Checks against the known cases and explicit dimension three

In dimension two any crossing involves two facet types, each codimension one. Formula (2) gives $K_2(1,1)=2/\pi$, while (1) gives $V_{1,2}=2$. The density is therefore
\[
T_2(\boldsymbol\lambda)=\frac8\pi\sum_{i<j}\sqrt{\lambda_i\lambda_j}.
\]
For equal probabilities this is $4(m-1)\rho/\pi$, exactly [1, Theorem 5.1].

For two colours in dimension $d$, the types give
\[
T_d(\lambda_1,\lambda_2)
=\sum_{q=1}^{d-1}
K_d(d-q,q)V_{q,d}V_{d-q,d}
   \lambda_1^{(d-q)/d}\lambda_2^{q/d}.
\]
The angular factor is
\[
K_d(d-q,q)
=\frac{\Gamma((q+1)/2)\Gamma((d-q+1)/2)}
       {\sqrt\pi\,\Gamma((d+1)/2)}
=\frac{\omega_1\omega_{d+1}}{\omega_{q+1}\omega_{d-q+1}},
\]
where $\omega_j=2\pi^{j/2}/\Gamma(j/2)$. Comparing the displayed formulas (5.1)–(5.2) of [1] directly gives $D_{q,d}=K_d(d-q,q)V_{d-q,d}$. For equal intensities our sum equals $\rho\,X_d$ with exactly their $X_d$, recovering [1, Theorem 5.2]. This independently confirms all factors of two and the normal-volume convention.

Dimension three has two-colour types $(1,2),(2,1)$ with angular factor $1/2$, and three-colour type $(1,1,1)$ with angular factor $\pi/8$. Define $a=V_{2,3}$ and $b=V_{1,3}$. Therefore
\[
\begin{split}
T_3(\boldsymbol\lambda)
={}&\frac{ab}{2}\sum_{i<j}
\left(\lambda_i^{1/3}\lambda_j^{2/3}
+\lambda_i^{2/3}\lambda_j^{1/3}\right)\\
&+\frac{\pi a^3}{8}\sum_{i<j<k}(\lambda_i\lambda_j\lambda_k)^{1/3}.
\end{split}                                                    \tag{9}
\]
Substitution into (1) yields
\[
a=\left(\frac{32\pi}{3}\right)^{1/3}\Gamma(5/3)
 =2.9104362975\ldots .
\]
In particular the intensity of the triple-polygon crossings $N_{222}$ of [1, §5.3, Table 7] for colours 1,2,3 is
\[
\frac{4\pi^2}{3}\Gamma(5/3)^3(\lambda_1\lambda_2\lambda_3)^{1/3}.
\]
At $\lambda_i=\rho/3$ this is
\[
\boxed{\frac{4\pi^2}{9}\Gamma(5/3)^3\rho
      =3.2271037288\ldots\,\rho.}                              \tag{10}
\]
This is an infinite-volume expected count, not a claim that any finite torus sample in the source must agree exactly. The simulated mean in their published table is close to this value.

## 6. Unequal and many colours

**Corollary 2 (optimal probabilities).** At fixed $\rho$ and fixed $m\ge2$, $d\ge2$, the total crossing density (4) is uniquely maximized at $\lambda_i=\rho/m$.

Indeed, every monomial in (4) is a weighted geometric mean of a subset of the coordinate intensities, with strictly positive exponents summing to 1. Such a geometric mean is concave on the nonnegative orthant; this follows, for example, from the weighted arithmetic–geometric mean inequality or its Hessian on the positive orthant and continuity. All coefficients in (4) are positive. Therefore the sum is concave and symmetric, since permutations of colours simply permute the feasible codimension vectors, and averaging over permutations proves maximality at the balanced vector. For uniqueness, suppose $\lambda_i\ne\lambda_j$. Average those two coordinates, keeping all others fixed. Terms paired by the swap cannot decrease in sum by concavity. Among them are the positive two-colour contributions with codimensions $(1,d-1)$ and $(d-1,1)$ (a single type when $d=2$). For fixed positive sum of the two coordinates the weighted geometric means with both weights in $(0,1)$ are strictly concave along that line in its interior and continuous at the endpoints; averaging unequal coordinates strictly improves the two-colour contribution. Thus total density strictly improves. This also extends the balanced-colouring observation following Theorem 5.1 of [1] to every dimension.

**Corollary 3 (exact colour-count polynomial).** For equally likely colours let
\[
A_{d,r}=
\sum_{\substack{c_1,\ldots,c_r\ge1\\c_1+\cdots+c_r=d}}
 K_d(c_1,\ldots,c_r)\prod_{j=1}^r V_{d-c_j,d}.
\]
Then
\[
T_d(\rho/m,\ldots,\rho/m)
=\frac{\rho}{m}\sum_{r=2}^{\min(d,m)}\binom mr A_{d,r}.
                                                               \tag{11}
\]
This follows directly from (4) by choosing the set of participating colours and its ordered positive codimension tuple; the factor $(\rho/m)^{\sum c_j/d}$ is $\rho/m$. Since $\binom mr/m=(m-1)\cdots(m-r+1)/r!$, for positive integer $m$ this is a polynomial in $m$ of degree $d-1$ times $\rho$ (terms with $r>m$ automatically vanish). For fixed $d$,
\[
T_d(\rho/m,\ldots,\rho/m)
\sim\frac{\rho m^{d-1}}{d!}
 \frac{\Gamma(d/2)^d}{\sqrt\pi\,\Gamma((d+1)/2)^{d-1}}
 V_{d-1,d}^{\,d}
\quad(m\longrightarrow\infty).
\]
The $r=d$ term is the unique top degree, with all codimensions one, and its coefficient is positive.

## 7. Scope and prior work

The exact problem is [1], journal version 2026, first bullet in §6, printed p.45; their earlier arXiv:2212.03121 also asks the same question. The primary source explicitly treats two colours for arbitrary dimension and planar arbitrary colours, and explicitly leaves three or more colours in three or more dimensions open. Their three-dimensional experiments distinguish $N_{222}$ from all two-colour crossing types. The present calculation answers that first question, including unequal probabilities and positive-dimensional mixed Hausdorff intensities. It does not address their second question about the converse of the spherical $k$-set bound or the third question on arbitrary colourings of packed sets.

The single-colour face-volume density is entirely prior [2], itself extending the classical order-1 formula. In particular, no new single-colour mean value is claimed. Two-body translative intersection formulas and their more general submanifold versions are classical [3, §5.4]; (6)–(7) are an elementary special-case derivation and iteration, not an originality claim about integral geometry. The classic planar two-Poisson–Voronoi superposition study of Baccelli, Gloaguen and Zuyev [4] is also acknowledged. The contribution proposed here is the explicit angle evaluation and application yielding the full all-colour formula asked in [1], not any assertion that prior tools could not give it.

Direct WRS screening at 25 December 2026 covered 12,447 papers/12,637 indexed versions: title/summary Chromatic Delaunay, exact arXiv 2212.03121 and journal DOI 10.1007/s00454-025-00778-7 each returned zero; direct full text chromatic Delaunay Biswas returned zero pages. Exact source ID, title, and DOI searches of the current internal research repository returned zero. Ordinary indexed literature queries for chromatic Delaunay crossing density, triple polygon crossing density, all dimensions, and independent Poisson–Voronoi overlays returned [1] and the classical adjacent prior above, without a matching all-colour published formula. Indexed exact-phrase searches across WRS, Hexagon, EvidencePress and LeftToSolve found no matching result. This is provisional negative evidence, not a conclusive priority finding. No external review or formal verification follows from this calculation.

## References

[1] R. Biswas, S. Cultrera di Montesano, O. Draganov, H. Edelsbrunner and M. Saghafian, *On the Size of Chromatic Delaunay Mosaics*, Discrete & Computational Geometry 75 (2026), 24–47, DOI 10.1007/s00454-025-00778-7. Author-hosted final PDF https://pub.ista.ac.at/~edels/Papers/2026-08-ChromaticDelaunay.pdf ; arXiv:2212.03121. In particular Eq. (5.1), Eq. (5.2), Theorems 5.1–5.2 and §6.

[2] H. Edelsbrunner and A. Nikitenko, *Poisson–Delaunay Mosaics of Order k*, Discrete & Computational Geometry 62 (2019), 865–878, DOI 10.1007/s00454-018-0049-2; arXiv:1709.09380. Theorem 1.1 (expected skeleton area) at order 1, and Theorem 1.2 (expected cell counts).

[3] R. Schneider and W. Weil, *Stochastic and Integral Geometry*, Springer, 2008, DOI 10.1007/978-3-540-78859-1, §5.4 (intersection formulas for submanifolds).

[4] F. Baccelli, C. Gloaguen and S. Zuyev, *Superposition of planar Voronoi tessellations*, Stochastic Models 16 (2000), DOI 10.1080/15326340008807577.
