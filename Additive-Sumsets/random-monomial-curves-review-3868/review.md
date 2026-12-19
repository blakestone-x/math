---
title: 'How many equations define a random monomial curve?'
subtitle: 'An exact four-mark law, its tails, and the arithmetic of high counts'
date: 'Repository review manuscript | 19 December 2026'
geometry: 'margin=27mm'
fontsize: 11pt
documentclass: article
colorlinks: true
linkcolor: blue
urlcolor: blue
---

**Abstract.** At each integer degree, choose the two interior exponents of a primitive projective monomial curve in \(\mathbb P^3\) uniformly. We give the limiting distribution of the number of minimal equations: every atom is explicit through a finite Stern--Brocot formula, the local probabilities have a sharp asymptotic, and the median is eventually five. The limiting tail is asymptotic to \(12/(\pi^2 N)\). At actual degree \(b\) the mean is asymptotic to \((12/\pi^2)\log b\), confirming Roberts's logarithmic prediction. At any growing sublinear threshold, a divisor law determines the relative frequency of high counts; at degree-scale thresholds the profile retains arithmetic information. The underlying joint limit extends to all ordinary and rescaled multigraded Betti numbers for any fixed number of marks. This article synthesizes the proofs, with precise references to the versioned technical arguments and reproducibility files. It is not an external peer review or a claim of priority.

# The problem and the three scales

Take \(0<p<q<b\) with \(\gcd(p,q,b)=1\) and map \(X_0,X_1,X_2,X_3\) to \(U^b,U^{b-p}V^p,U^{b-q}V^q,V^b\). Write \(G_b\) for the minimum number of homogeneous generators of the kernel. Every such pair at fixed \(b\) has the same probability; there is no averaging over degrees. The 2015 [Roberts seminar abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) proposed a limiting distribution and logarithmic growth of the mean. The [2021 Li--Roberts notes, Section 3](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf) record more precise numerical predictions. The repeated-subtraction mechanism here builds on their continued-fraction approach to the finite generator problem.

**Theorem A: typical curves.** Along all integer degrees, \(G_b\) converges in total variation to a finite integer random variable \(G\) over every coefficient field. Put \(p_j=\Pr(G=j)\); then
\[
p_2=0,\quad p_3=\frac{3}{\pi^2},\quad
p_4=\frac{\log2-1/2}{\zeta(2)},\quad
p_5=\frac{\log3-\frac43\log2}{\zeta(2)} .
\]
Three equations are precisely the generic arithmetically Cohen--Macaulay cases. Every atom is given by Section 3; for \(j\ge5\), \(\zeta(2)p_j\) is a rational linear combination of logarithms of positive rationals. The inequalities \(\Pr(G\le4)<1/2<\Pr(G\le5)\) imply the unique median is eventually five. The stronger assertion in the 2021 notes that the median never exceeds five at any degree does **not** follow.

**Theorem B: tails and average.** For the limiting law, \(p_n=C/n^2+O(\log n/n^3)\) and \(N\Pr(G>N)\to C\), where \(C=12/\pi^2\). Separately, \(\mathbb E G_b\sim C\log b\). Neither assertion is a consequence of total variation convergence: the first is about the unbounded tail of the limit, and the second requires uniform arithmetic information about rare finite samples.

**Theorem C: moving thresholds.** For any real sequence \(N\to\infty\) with \(N/b\to0\), put
\[
P_b=\prod_{\ell\mid b,\ \ell\ {\rm prime}}(1-\ell^{-2}),\qquad
W_b(g)=\frac{\varphi(g)\varphi(b/g)}{g bP_b}\quad(g\mid b).
\]
Then
\[
N\Pr(G_b>N)\sim C\, W_b\!\left(g<\sqrt{b/N}\right).
\]
The equivalent is relative even if the probability on the right tends to zero. At positive fractions of \(b\) the law has a different, exact level-sum description. In particular \(\operatorname{Var}(G_b)=\Theta(bA_b)\), where \(A_b=\prod_{\ell\mid b}\ell/(\ell+1)\). For \(N=b/(\log b)^K\), prime degrees give coefficient \(C\), whereas primorial degrees give \(C\Pr(\mathcal D<K/2)\), with \(\mathcal D\) the Dickman random variable. At \(K=1\), the primorial tail is only about \(28\%\) of the prime tail.

The three regimes should not be conflated. For instance, when \(t=3/5\), \(b\Pr(G_b>tb)\) tends to \(2/5\) along primes and \(4/15\) along powers of two. No fixed universal coefficient can give both. Conversely the law of \(G\) itself is universal, with the same atoms independently of the arithmetic of the degrees.

# Betti numbers from a random lattice

For \(k=m+2\ge4\) fixed, draw \(0=p_0<p_1<\cdots<p_m<p_{m+1}=b\) with the corresponding primitive condition. Denote the multigraded Betti ranks in bidegree \((h,a)\) by \(\beta_{j,(h,a)}\), using the variable degrees \((1,p_i)\). For every fixed field the full ordinary Betti vector converges jointly in total variation. The multigraded counting measures
\[
\mathcal B_{j,b}=\sum_{h,a}\beta_{j,(h,a)}
\delta_{(h/b^{1/m},a/b^{1+1/m})},\qquad 1\le j\le k-1,
\]
converge jointly in law as finite measures with the weak topology. The limit is almost surely finite. With probability tending to one, each positive Betti bidegree has at most one contribution, of rank one in one homological degree over every field simultaneously. Homological degree zero has a single deterministic unit at the origin. The proof is recalled next; the full version and literature are in [the fixed-mark proof packet](https://github.com/blakestone-x/math/blob/052062301b6fd934dc27daae7108d47e85b72724/Additive-Sumsets/fixed-degree-monomial-curve-betti-law-3835/theorem.md).



## Joint equidistribution

Put \(w=(p_1/b,\ldots,p_m/b)\), \(W=(0,w,1)\), and
\[
\Gamma_p=\{v\in\mathbb Z^m:p\cdot v=0\bmod b\},
 \qquad L_b=b^{-1/m}\Gamma_p .
\]
Primitivity gives index \(b\), hence \(L_b\) has covolume one. For all integer degrees tending to infinity, \((w,L_b)\) converges to independent ordered uniforms and Haar probability on unimodular lattices. For \(m=2\) use Lee--Marklof, Theorem 1.2 [5]; for \(m\ge3\) use El-Baz--Huang--Lee, Theorem 1.1 [6]; the underlying qualitative theorem is due to Einsiedler--Mozes--Shah--Shapira [7]. To see the projection, use the affine-lattice block form of their horosphere quotient: the projection onto the first \(m\) coordinates of the integer row lattice before the affine part is forgotten is
\[
 b^{1/m}\mathbb Z^m+b^{1/m-1}\mathbb Zp .
\]
Its dual is \(b^{-1/m}\Gamma_p\) by pairing first with \(b^{1/m}\mathbb Z^m\) and then the additional generator. Projection pushes the invariant affine measure to Haar on the base; duality preserves Haar. The ordered open simplex has positive volume and null boundary, permitting the restriction. In particular, the theorem is not restricted to prime degrees and is not a degree-averaged result.

## Betti numbers from a finite collection of fibers

### The kernel lattice and simplicial complexes

For a general lattice \(L\) and weights \(W=(0,w,1)\) write
\[
T_W v=\bigl(-(1-w)\cdot v,\ v_1,\ldots,v_m,\ -w\cdot v\bigr),
 \qquad M=T_WL .
\]
The image of \(T_W\) is the Euclidean subspace \(K_W=\ker(\mathbf 1,W)\); \(M\) is a full lattice in it. In the finite arithmetic model, \(M=b^{-1/m}(K_W\cap\mathbb Z^k)\), because the endpoint coordinates are forced by the two equalities and integral precisely for the congruence lattice. Thus a monomial fiber, in scaled coordinates, is exactly
\[
 \mathcal F(q)=(q+M)\cap\mathbb R_{\ge0}^k
\]
for \(q\) on the nonnegative scaled integer mesh. Its points share height \(H=\mathbf 1\cdot q\) and value \(A=W\cdot q\); these are the coordinates of the rescaled Betti measure. Distinct cosets may have the same real \((H,A)\) for a general \(M\). The measure definition below sums over cosets rather than requiring their real values to be distinct.

For each fiber take the union of simplices on the supports of its points, where the support is the set of strictly positive coordinates. The standard squarefree divisor complex formula gives the rank at that bidegree as the dimension of reduced homology in degree \(j-1\) [8,9]. Indeed the bidegree part of the Koszul complex has one basis vector for each subset of \(j\) variables whose product divides some fiber monomial; its coefficient in the semigroup ring is unique when it exists. The differential deletes elements with the ordinary incidence signs. This proves the formula, including in positive characteristic.

### Locally uniform height bound

If a positive-height fiber has nonzero reduced homology, it has no strictly positive point (which would supply the full simplex), and for every coordinate there is a point missing it (else the support complex is a cone at that vertex). In a compact chart of weights and lattices with distinct weights, take \(R\ge1\) uniformly bounding the Euclidean covering radius of \(M\) in \(K_W\). Such a bound follows, for example, by half the sum of the lengths of a continuously varying basis. Let \(\eta>0\) be a uniform lower bound for the separation of distinct \(W_i\).

Choose \(x\) in the fiber and \(i\) with \(x_i\ge H/k\). Choose \(y\) missing \(i\); some \(j\ne i\) has \(y_j\ge H/k\). Their midpoint has coordinates \(i,j\) at least \(H/(2k)\). Set the remaining \(k-2\) entries of a perturbation to \(2R\) and choose its \(i,j\) entries to make its sum and weighted sum zero. In the two-by-two system the determinant has magnitude at least \(\eta\); the two entries have magnitude at most \(2R(k-2)/\eta\), since all \(W_\ell\) lie in \([0,1]\). If
\[
 H>2k\bigl(R+2R(k-2)/\eta\bigr),
\]
the perturbed point has every coordinate greater than \(R\). It lies in \(x+K_W\), so its nearest point in \(x+M\) is strictly positive, a contradiction. The bound depends only on the local chart, not on the mesh or coefficient field.

### Reconstruction and stability

For almost all \((W,L)\), every coordinate of every nonzero \(T_Wv\), \(v\in L\), is nonzero. Each condition for a fixed integer basis label is a proper hypersurface in a local lattice chart (each linear functional is nonzero for interior weights); the union is countable. Fix such a generic point. On a neighborhood choose \(B\) continuously with \(L=B\mathbb Z^m\); write \(D=T_W B\). Height and bounded local inverses imply a uniform finite bound on integer labels of differences of two points of any fiber with nonzero reduced homology. To avoid height constraints at the stability boundary, take a bound with strict slack and use the same finite label box throughout a smaller neighborhood.

At the generic point, a contributing fiber has a unique point \(q^{(i)}\) missing coordinate \(i\): two points missing it would differ by a nonzero kernel vector with zero coordinate. Using \(q=q^{(0)}\), let \(q^{(i)}=q+Dn_i\), with \(n_0=0\). It follows that
\[
 q_i=-(Dn_i)_i \quad (0\le i\le m+1).
\]
Enumerate the finitely many possible tuples of labels \(n_i\), reconstruct \(q\), and test feasibility of the selected points and of the other labels \(n\) with \(q+Dn\ge0\). More precisely, first restrict to reconstructed heights at most a fixed threshold strictly above the uniform necessary bound and not equal to any of the finitely many reconstructed heights at the given generic point. Then a second, possibly larger fixed finite box contains all feasible labels, since any point has coordinates between zero and its height. For every candidate point and tested label,
\[
 (q+Dn)_i=\bigl(D(n-n_i)\bigr)_i.
\]
A zero is therefore forced by the labels alone when \(n=n_i\); all other signs at the generic point are strict and persist nearby. This also handles finite arithmetic instances approaching that point: \(D\) takes integer labels into their scaled integer mesh, hence reconstructed \(q\) lies on that mesh. Within the finite boxes, the uniqueness on each coordinate face persists. The tuple and anchor therefore identify a contributing coset uniquely, both at the limit and in these nearby arithmetic models.

For \(H>0\) the missing sets of the distinct points of a contributing fiber are consequently disjoint nonempty blocks partitioning the \(k\) coordinates. If there are \(r\) points, their \(r\) support simplices have nonempty common vertex for each proper nonempty subcollection, but none for the full collection. The nerve is the boundary of an \((r-1)\)-simplex. The nerve lemma applies because every nonempty simplex intersection is contractible. Thus this fiber contributes one unit in homological degree \(r-1\) and none elsewhere, over every field. Conversely, whenever all coordinate faces have representatives and there is no fully positive point, this block argument gives a unit for \(H>0\). The origin contributes only to degree zero; a tuple of all-zero labels gives \(q=0\), and cannot introduce a spurious positive-height fiber.

This is the promised finite algorithm. Betti ranks are locally constant, and the finitely many atom locations vary continuously. On the full-measure set just analyzed, nearby arithmetic inputs also have the asserted simultaneous field-independence. Applying the joint limit of Section 2 (or taking an almost-sure coupling in the metrizable parameter space) proves weak convergence of the finite measures and pointwise convergence of the probability of every ordinary vector. The limiting vector has finite entries almost surely. Truncating its countable support at any finite subset of mass arbitrarily close to one yields total variation. In particular there is no escaping probability placed at an infinite number of equations.

## The Cohen--Macaulay atom and three equations

For a curve, the monomials of a given residue \(p\cdot y\bmod b\), where \(y\) comprises interior exponents, form a module over the endpoint polynomial ring. Its bidegrees identify it, after a translation and division of both endpoint costs by \(b\), with a monomial ideal in two variables. In a residue, the ideal is principal exactly when a representative simultaneously minimizes \(\ell(y)=w\cdot y\) and \(u(y)=(1-w)\cdot y\) among nonnegative representatives. If every ideal is principal, the coordinate ring is free over the endpoints and is ACM. Conversely, if one ideal is not principal, take consecutive minimal exponent pairs \((a,d),(c,e)\) ordered by increasing first exponent and decreasing second, so \(a<c\) and \(d>e\). The monomial \(X^{c-1}Y^d\) in the ideal is not in \(Y\) times the ideal, but its multiple by \(X\) is. Thus the pair of endpoints, a homogeneous system of parameters, is not regular. This proves the criterion directly. The classical homogenized Apery construction is another formulation [9,10].

### A full-measure rank-two chart

Use basis columns \(v_1=(a,-b_0)\), \(v_2=(-c,d)\), with all four parameters positive, \(b_0,c<\min(a,d)\), and \(ad-b_0c=1\). First ignore the weights and use only the single cost \(z_1+z_2\). On this chart, \(a\) is the least positive first coordinate of a mixed-sign lattice vector \((A,-B)\) with \(B>0\) and \(A-B>0\). To see this, write the vector as \(n v_1+j v_2\). If \(n,j\le0\), the sum cost is not positive. If \(n\le0,j>0\), its first coordinate is negative. If \(n>0,j\le0\), its first coordinate is at least \(a\). Finally if \(n,j>0\), its negative second coordinate requires \(j<n\) by \(b_0<d\); its first coordinate is at least \(na-(n-1)c\ge a\). The same characterization with the two coordinates exchanged determines \(d\). In the full-measure class of lattices with no nonzero horizontal or vertical vector, each such extremal coordinate determines its vector uniquely. Hence the chart is injective almost everywhere in the lattice quotient.

The normalized chart density computed below, integrated over \(0<r,s<1,\ s<z<1/r\), has total mass
\[
 \frac1{2\zeta(2)}\int_0^1\int_0^1\frac{-\log(rs)}{(1-rs)^2}\,dr\,ds=1.
\]
Indeed expand \((1-rs)^{-2}\); the \(j\)-th term, indexed with powers \(j\ge0\), integrates to \(2/(j+1)^2\). This establishes full Haar measure without assuming the chart exhaustive.

For this chart the half-open broken rectangle
\[
 D=\bigl([0,a)\times[0,d)\bigr)\ \text{with }[a-c,a)\times[d-b_0,d)\text{ removed.}
\]
has exactly one representative of each coset in the nonnegative orthant. Subtract \(v_1\) if the first coordinate is at least \(a\), \(v_2\) if the second is at least \(d\), or \(v_1+v_2\) in the removed corner. Each step preserves nonnegativity and reduces the sum by a fixed positive amount. Two points of \(D\) cannot have difference \(nv_1+jv_2\ne0\): if the coefficients have opposite signs or one is zero, one coordinate difference has magnitude at least \(a\) or \(d\). If both are positive and unequal, the larger coefficient similarly gives first-coordinate difference at least \(a\) or second-coordinate difference at least \(d\). If both equal a positive integer, the larger point is in the removed corner. Negation handles both negative. Thus the representative is unique and strictly minimizes the sum cost.

With the two costs \(l(z)=xz_1+yz_2\) and \(u(z)=(1-x)z_1+(1-y)z_2\), the same reductions strictly decrease both exactly when \(r=b_0/a<x/y\) and \(s=c/d<(1-y)/(1-x)\). If the first inequality reverses strictly, the coset containing \((a,0)\) and \((0,b_0)\) has no common minimizer: \((0,b_0)\) is in \(D\), hence the unique sum-cost minimizer, while \((a,0)\) is strictly better for one cost. For the other inequality use \((0,d)\) and \((c,0)\). Equality walls carry zero probability under independent continuous weights and Haar. This proves the needed event characterization. In a nearby discrete lattice the two columns have mesh coordinates, as do these axial witnesses. The same strict-inequality argument applies directly to every such lattice; alternatively one can use the generic continuity argument above. The discrete L-shape is classical [10]. The strict ACM and non-ACM decisions exhaust limiting mass, which proves convergence of the ACM indicators and the conditional assertion without a mesh approximation.

### Haar integration

Set \(r=b_0/a,\ s=c/d,\ z=a/d\). Then \(s<z<1/r\), and \(0<r<x/y,\ 0<s<(1-y)/(1-x)\). The two other positive-cost inequalities follow from these since \(x<y\). Use the invariant hypersurface measure from \(da\,db_0\,dc\,dd\,\delta(ad-b_0c-1)\); ambient Lebesgue measure and determinant are invariant under left/right special linear multiplication. The full quotient covolume in this measure is \(\zeta(2)\): write first column \(u\), second \(t u+Ju/\|u\|^2\) where \(J\) rotates by \(+\pi/2\). Tracking the determinant parameter gives \(d^2u\,dt\). With \(\theta=\arg u,\ y_0=1/\|u\|^2\) this is \((1/2)d\theta\,dt\,dy_0/y_0^2\); standard modular reduction puts \(t+iy_0\) in the fundamental region of hyperbolic area \(\pi/3\), and the central matrix \(-I\) reduces angle length from \(2\pi\) to \(\pi\). Hence mass \(\pi^2/6\). No extra sign factor: the basis chart has a fixed positive first and second diagonal and one representative per lattice. Changing variables to \(r,s,z,a d\) yields normalized density
\[
 \frac{dr\,ds\,dz}{2\zeta(2)z(1-rs)^2}.
\]
The \(z\) integral is \(-\log(rs)\). For fixed \(r,s\), the allowed \((x,y)\) form the triangle with vertices \((0,0),(1,1)\), and \((r(1-s)/(1-rs),(1-s)/(1-rs))\). The probability under density 2 is \((1-r)(1-s)/(1-rs)\). Thus
\[
\mathbb P(\mathrm{ACM})=(2\zeta(2))^{-1}
  \int_0^1\int_0^1\frac{(1-r)(1-s)(-\log(rs))}{(1-rs)^3}\,dr\,ds.
\]
Expanding \((1-rs)^{-3}=\sum_{j\ge0}\binom{j+2}{2}(rs)^j\) by Tonelli, the \(j\)-th paired term equals \((j+1)^{-2}-(j+2)^{-2}\). The integral is one. For fixed weights expand \((1-rs)^{-2}\) over \(r\in[0,x/y],s\in[0,(1-y)/(1-x)]\); the integrated term is \(P^j[-\log P/j+2/j^2]\) for \(j\ge1\), giving the indicated dilogarithm.


### Two versus three generators

On a strict ACM chart for the finite integer lattice, restore integer units in \(a,b_0,c,d\). The three reductions by \(v_1,v_2,v_1+v_2\) become homogeneous binomials whose interior pure monomials are \(X_1^a,X_2^d,X_1^{a-c}X_2^{d-b_0}\). The other monomial in each binomial contains endpoint variables: the two strict decreases in the costs are positive multiples of the degree, exactly the two added endpoint powers. Every monomial reduces to one whose interior exponent is the unique same-residue point of \(D\); its two endpoint exponents are then fixed by its semigroup bidegree. Thus these three binomials generate the homogeneous toric ideal.

They are minimal. Every proper divisor of any of their three pure interior monomials has its interior vector in \(D\). This divisor is alone in its semigroup bidegree: any distinct monomial in that bidegree either has the same interior vector and same endpoint exponents (so was not distinct), or reduces from outside \(D\) using at least one reduction, thereby strictly increasing the endpoint exponents, impossible for a pure interior terminal monomial. Therefore such a divisor never occurs with nonzero coefficient in an ideal element. In particular no element of the homogeneous maximal ideal times the toric ideal can have a nonzero coefficient at any of the three pure interior monomials. The three binomials thus give independent classes in the ideal modulo that product. The strict chart is open and has full limiting probability among ACM inputs, as shown above. A non-ACM curve in this model needs more than three ideal generators, by Li and Roberts [3, Section 2(4)]. This proves both generator-count limits.




# Exact probabilities for four marks

The four-mark model is a rank-two lattice in four coordinates. The fiber decomposition of [Li--Patil--Roberts](https://doi.org/10.1080/00927872.2010.526678) identifies integral minimal binomials using two endpoint quotients and Hilbert-basis segments. We use the related resolution of [Peeva--Sturmfels](https://doi.org/10.1007/PL00004645) and [Hà--Morales](https://doi.org/10.1080/00927870701353662) to enumerate the real Haar fibers. Since generic local fiber records are locally stable by Section 2, exact properties of approximating integer curves carry over whenever the chart sign tests are strict. The conditional Cohen--Macaulay probability was evaluated in Section 2; we now evaluate the remaining atoms.



## Chains of quadrangles

Use the generic four-mark Haar model and the integer-to-real sign transfer in 3853. In this model the dual tree of syzygy triangles has one edge per syzygy quadrangle and a sample with \(G=n\) equations has \(n-3\) quadrangles. The cited integer theory is [Peeva--Sturmfels](https://doi.org/10.1007/PL00004645) and [Hà--Morales](https://doi.org/10.1080/00927870701353662), especially Lemmas 1.14 and 2.4 and Definition 1.12. At the generic Haar point all sign tests are strict. Local finite generator-label bounds and full-support joint equidistribution from 3835 let us recover this finite graph from arbitrarily close integral degree samples.

A normalized quadrangle chooses a determinant-one basis whose first inner row is in quadrant I and second inner row in quadrant II, uniquely as in the first-two-atom proof (3853). Let the absolute first-to-second ratios in the same-sign row pair be \(0<h<s\) and in the mixed-sign pair \(0<k<t\), with
\[
 h=\frac{s v-t}{1+v},\quad k=\frac{t-s u}{1+u},
 \qquad u=xz/y,\quad v=(1-x)z/(1-y),\quad z=b_1/d_1.
\]
Here the two inner rows of the basis matrix are \((a_1,b_1),(-c_1,d_1)\) with positive entries \(a_1,b_1,c_1,d_1\), and \(s=a_1/b_1,\ t=c_1/d_1\). The neighboring pairs in the triangle of the sum come from the two mixed-sign ratios: both below 1 or both above 1 give exactly one neighbor, and straddling 1 gives none. In the other triangle, flip the second direction to obtain the same rule for the same-sign pair. Thus at most one new quadrangle is adjacent across each triangle. The dual tree has maximum degree 2: a vertex of degree 3 would give two adjacent quadrangles across the same triangle for its incident edge. Hence for \(G\ge4\) the quadrangle graph is a path (a singleton for \(G=4\)).

For completeness, the four-quadrant criterion uses a unimodular pair. Conversely given such a pair with all four sectors occupied, translate its four corners by the negatives of the four coordinate minima. Every integer pair outside the unit square is excluded by the row with the appropriate signs: choose positive sign for a coordinate below 0, negative sign above 1, and the minimizing sign in a coordinate at 0 or 1. The corners omit distinct rows, so they give exactly the four-point syzygy fiber. In the opposite direction, a generic four-point contributing fiber has four exposed vertices at distinct coordinate minima and no additional lattice points in its convex hull. Pick's theorem gives normalized area 1; after placing a primitive diagonal at \((0,0),(1,0)\), the other points are \((a,1),(b,-1)\). The crossing of the diagonals forces \(0<(a+b)/2<1\), so \(a+b=1\), i.e. a unimodular parallelogram. Its four coordinate minima force the four occupied sectors. This explains the sign criterion directly; the dual tree and its adjacency still use the cited resolution.

At a leaf where the first pair straddles 1, follow the only possible continuing edge driven by \((k,t)\). For a basis denoted by \(U,V\), when both ratios are below 1 use \((U,U+V)\); the continuing ratios become \(r/(1-r)\), and the other pair goes below 1 and gives the back edge. When both are above 1 use \((U+V,V)\); the continuing ratios become \(r-1\), and the other pair goes above 1 and gives the back edge. In both cases the continuing pair stays mixed-sign and the normalized inner rows stay in their quadrants. When the two new ratios straddle 1, stop. Thus the number of moves along the path is the number of common initial steps under the map
\[
 r\mapsto r/(1-r)\quad(0<r<1),\qquad
 r\mapsto r-1\quad(r>1),
\]
before the first split. No step skips several continued-fraction digits. A ratio hitting 1 means that some form vanishes on a nonzero lattice label, a null event.

For \(n\ge5\) the path has two different leaves. The reflection swapping the axes of the Haar lattice and \((x,y)\mapsto(1-y,1-x)\), followed by flipping the first basis vector to restore positive determinant, exchanges the pairs \((h,s),(k,t)\). The two types of leaves therefore have equal *integrated* counts. Counting only leaves where the first pair straddles 1 has expectation \(p_n\), since all leaves have expectation \(2p_n\) on this event. No per-path equality of the two types is required. For \(n=4\) the single isolated quadrangle is already counted once by imposing both straddles.

## Formula for each atom

The first step of the tree is illustrated by the three rational boundaries in each parent and child:
\[
\begin{array}{ccc}
 & [0,1,\infty]&\\
 \swarrow&&\searrow\\
 \left[0,1/2,1\right]&&\left[1,2,\infty\right]
\end{array}
\]
Counting at fixed depth asks where the two ratios separate, not just how far one ratio travels. 

A depth-zero cylinder is \([0,1,\infty]\). For a depth-\(j\) cylinder \([L,M,U]\) take the two children \([L,\mathrm{med}(L,M),M]\) and \([M,\mathrm{med}(M,U),U]\), with mediant \((a+c)/(b+d)\) for \(a/b,c/d\) (use \(0/1,1/0\) at the ends). This recursion follows by taking the inverse branches \(r/(1+r)\) and \(r+1\), whose determinant-one integer matrices preserve the mediant of neighboring reduced fractions. Depth exactly \(j\) means \(L<k<M<t<U\) in exactly one depth-\(j\) cylinder: each shared branch lies on one side until the ratios split at the middle. To get \(G=n\), there are \(n-3\) quadrangles, hence \(j=n-4\) moves.

Fix a chosen depth-\(j\) cylinder. Let \(X=1/s,\ Y=1/t,\ w=X+Y\). The normalized first pair straddles when \(0<X<1,\ 0<h<1\). The second requires \(1/U<Y<1/M,\ L<k<M\). Put
\[
 \begin{aligned}
 A_K&=(1-KY)/(1+KX),\quad B=(1+Y)/(1-X),\\
 J(a,b)&=\int_0^1\log(ay+b(1-y))\,dy,\\
 \Phi(A,B)&=J(A,B)-J(A,1)-J(1,B).
 \end{aligned}
\]
Then the exact formula is
\[
 \boxed{\displaystyle
 \zeta(2)\,p_n
  =\sum_{[L,M,U]\ \mathrm{at\ depth}\ n-4}
       \int_0^1\int_{1/U}^{1/M}
        \frac{\Phi(A_M,B)-\Phi(A_L,B)}{(X+Y)^2}\,dY\,dX.}
\]
Indeed the inner variables \(u,v\), divided by \(t/s\), range over \((A_M,A_L)\times(1,B)\). In the Haar density from 3853, the ordered-weight density 2 cancels the \(1/2\) in the raw matrix measure, changing \((x,z)\) to \((u,v)\) contributes the Jacobian \(y(1-y)/z\), and integration over the rectangle uses \(-\partial_u\partial_v\log(yu+(1-y)v)\). This gives the displayed difference of \(\Phi\)'s. The outer change of variables sends \(ds\,dt/(s+t)^2\) to \(dX\,dY/(X+Y)^2\). The basis integral unfolds unique quarter-turn normalized basis representatives, counted by the leaf rule above. Thus the finite sum has \(2^{n-4}\) terms and gives the entire pointwise law.

## Evaluation by rational corners

For \(K>0\), the identity
\[
 \Phi(A_K,B)=1
  +\frac{(1-KY)(1+KX)\log A_K}{K(K+1)w}
  -\frac{K(1+Y)(1-X)\log B}{(K+1)w}
\]
follows from \(J(a,b)=(a\log a-b\log b)/(a-b)-1\); for \(K=0\) the left side is zero. After dividing by \(w^2\), group the constant term with the two logs with weights \(1/(K+1)\), \(K/(K+1)\). The substitutions \((a,b)=(1+KX,1-KY)\) and \((a,b)=(1+Y,1-X)\) then give those same weights times integrals of
\[
 T(a,b)=\frac1{(a-b)^2}+\frac{ab\log(b/a)}{(a-b)^3}
\]
over two rational rectangles in \(a\ge1\ge b\ge0\). The cancellation makes \(T\) locally \(O((a-b)^{-1})\) at the only touching corner \(a=b=1\), hence integrable there. For \(A\le B'\) and \(0\le d\le1\), the rectangle \([A,B']\times[0,d]\) integrates to \(V(A,d)-V(B',d)\), where
\[
 V(a,d)=\frac{d^2}{2(a-d)}\log(d/a)
        +\bigl((a+d)/2-1\bigr)\log(1-d/a),\qquad V(a,0)=0,\quad V(1,1)=-1/2 .
\]
Integration in \(b\) with \(r=b/a\) gives
\((1/a)\,r/(1-r)+(r^2\log r/(1-r)^2-r/(1-r)-\log(1-r))/2\) at \(r=d/a\); differentiating \(-V(a,d)\) with respect to \(a\) is exactly this value. The given corner value is its continuous one-sided limit. Four corners handle rectangles with nonzero lower \(b\)-bound. These operations produce rational coefficients of logs of positive rationals; the only rational constant is the possible \(-1/2\) at the touching corner.

For a cylinder not touching \(Y=0\), no corner \(a=b=1\) occurs. Only the rightmost cylinder touches \(Y=0\), and for depth \(j\ge1\) its lower endpoint \(L\) is positive. Thus in \(\Phi(A_M,B)-\Phi(A_L,B)\) both terms' corner constants occur with total weight 1 and cancel. At depth 0 the second term is zero and the intercept \(-1/2\) remains. This proves the pure-log claim for \(n\ge5\).



The first coefficients above give \(\Pr(G\le4)\approx0.42138\) and \(\Pr(G\le5)\approx0.52742\). The exact atom formulas therefore prove the median statement without extrapolation. For additional checkpoints, the next two exact coefficients are
\[
\begin{aligned}
 \zeta(2)p_6&=\tfrac{68}{45}\log2-\tfrac{27}{20}\log3+\tfrac{13}{36}\log5,\\
 \zeta(2)p_7&=-\tfrac{86}{63}\log2+\tfrac{27}{140}\log3+\tfrac1{252}\log5+\tfrac{13}{30}\log7 .
\end{aligned}
\]


## Sharp local asymptotic

### The endpoint density

Use the path of \(n-3\) quadrangles for \(n\ge5\) and reflection in [the full atom formula](https://github.com/blakestone-x/math/blob/8ed21f2e3068c975bde6d852a2b00f0142f7c0ea/Additive-Sumsets/exact-entire-four-mark-generator-law-3856/theorem.md). We count the endpoint with the first pair of ratios straddling one in expectation, not necessarily literally one such endpoint per path. The resulting mass is \(p_n\). Put \(D=n-4\). The second pair \((k,t)\), \(0<k<t\), splits at the mediant in precisely one depth-\(D\) Stern--Brocot interval. The density of that endpoint chart before division by \(\zeta(2)\) is
\[
 \rho(k,t)=\int_1^\infty\frac{\int_{t/s}^{(t+1)/(s-1)} K((t-k)/(s+k),v)\,dv}
 {(s+t)(s+k)^2}\,ds,\qquad
 K(u,v)=\int_0^1\frac{y(1-y)}{(uy+v(1-y))^2}\,dy.
\]
Indeed the chart measure from 3856 is \(ds\,dt\,du\,dv\,K(u,v)/(s+t)^2\); the other ratio \(h=(sv-t)/(1+v)\) lies in \((0,1)\) on the indicated \(v\)-range, and changing from \(u=(t-k)/(s+k)\) to \(k\) multiplies by \((s+t)/(s+k)^2\). Reflection exchanges the two endpoint types and preserves the law, so there is no factor of two or path-length factor in this chart.

### Density on bounded strips

For \(0<u<v\), splitting the \(y\) integral at \(1-y=u/v\) gives \(K(u,v)\ll v^{-2}(1+\log(v/u))\). Indeed if \(u/v\le1/2\), the denominator before squaring is at least \(u/2\) on the first short interval and at least \(v(1-y)\) on the other; when \(u/v>1/2\) it is at least \(v/2\). Set \(v_0=t/s\), \(v_1=(t+1)/(s-1)\); integration then gives an upper bound
\[
 v_0^{-1}\min(1,(v_1-v_0)/v_0)(1+\log(v_0/u))
\]
times an absolute constant. For \(s\ge2\) use \((v_1-v_0)/v_0=(s+t)/(t(s-1))\). The integrand in \(s\) is then at most
\[
 \frac{C}{t^2(s+k)^2}\left[1+\log\frac{t}{t-k}+\log(1+k/s)\right].
\]
For \(t\ge k\ge1\) its integral is \(O((1+\log(t/(t-k)))/(t^2 k))\) by \(s=kw\); the integral of \(\log(1+1/w)/(1+w)^2\) is finite. On \(1<s<2\) use the minimum bounded by 1; this part is at most \(C(1+\log(t/(t-k))+\log(1+k))/(t^2k^2)\). Thus the same bound controls all of \(\rho\). For \(0<k<t\le1\), using the minimum bounded by 1 at every \(s\ge1\) gives integrand \(O((1+\log(2t/(t-k)))/(t s^2))\), yielding \(\rho\ll t^{-1}(1+\log(2t/(t-k)))\). Under inversion \((k,t)\mapsto(1/t,1/k)\) the Jacobian is \(1/(k^2t^2)\) in the new coordinates, so the inverted density obeys the same large-coordinate bound up to an absolute factor and the harmless 2 in the logarithm.

Every non-extreme interval in the right half belongs to a unique root strip \((m,m+1)\), \(m\ge1\), entered at depth \(m+1\); inversion gives the corresponding left half. On either, the translated residual (ordinary unit-interval Stern--Brocot) depth is \(d=D-m-1\). The density on the strip is bounded by
\[
 \frac{C}{m^3}\bigl[1+\log(m+1)+\log(1/(t-k))\bigr].
\]

### A summable bound at every depth

For a unit-interval Stern--Brocot cell at depth \(d\), the endpoint denominators \(q,s\) give length \(1/(qs)\). With \(Q=q+s\), the split rectangle has area equal to the cell length divided by \(Q^2\). The average log singularity \(\log(1/(t-k))\) over the rectangle is at most \(1+2\log Q\): bound using the distance to the mediant of the coordinate on the longer child side, whose length is at least \(Q^{-2}\), and integrate its log.

We claim the sum of cell length times \((1+\log Q)/Q^2\) is \(O(\log(d+2)/(d+1)^3)\). Indeed \(Q\ge d+2\). For \(1\le M\le c d\) with fixed sufficiently small \(c>0\), cells with \(Q\le 2Md\) descend from midpoint-depth ancestors with a smaller denominator at most \(5M\): each remaining step increases \(Q\) by at least the ancestor's minimum denominator, which never decreases thereafter. The other ancestor denominator is \(\gg d\). Each reduced endpoint of denominator \(q\le5M\) belongs to at most two ancestors and there are \(O(q)\) such endpoints. Their total length is \(O(M/d)\) by summing \(O(q)/(qd)\). On a dyadic band \(Md\le Q<2Md\), its contribution is consequently \(O(\log(2Md)/(d^3 M))\). Summing dyadic \(M\) up to constant times \(d\) gives \(O(\log(d+2)/(d+1)^3)\). Above these bands \(Q\gg d^2\), so total cell length at most one gives \(O(\log(d+2)/(d+1)^4)\); increase the constant for small depths. This also bounds the log-free area. Convolving with \((1+\log(m+1))/m^3\) over \(m+d=D-1\) gives \(O(\log(D+2)/(D+1)^3)\) by splitting at the midpoint and using summability on either short side. Thus the whole interior mass is a lower-order correction.

### The two exact extreme cells

Set \(A=D+1\) and let \(V(a,d')\) be the continuous rational-log corner primitive of 3856:
\[
 V(a,d')=\frac{d'^2}{2(a-d')}\log(d'/a)
       +((a+d')/2-1)\log(1-d'/a),\quad
 V(a,0)=0,\quad V(1,1)=-1/2 .
\]
For the left cell \([0,1/A,1/(A-1)]\) its mass before division by \(\zeta(2)\), from the two rectangles, is
\[
 [A(V(1,1/A)-V((A+1)/A,1/A))+V(A,1)-V(A+1,1)]/(A+1).
\]
For the right cell \([A-1,A,\infty]\) the corresponding value is
\[
 \begin{aligned}
 &\bigl[V(A,1)+V(1,1/A)-V(A,1/A)\bigr]/A\\
 &\quad -V(A+1,1)/(A+1)-V((A+1)/A,1)/[A(A+1)].
 \end{aligned}
\]
Substitution of \(V\) and expansion of \(\log(A^2-1)=\log(A-1)+\log(A+1)\) cancel \(\log(A-1)\) in each. Both masses equal
\[
 E_D=\frac{\log(A+1)}A-\frac{A\log A}{A^2-1}
     =\frac{\log(1+1/A)}A-\frac{\log A}{A(A^2-1)}
     =\frac{1}{D^2}+O(\log(D+2)/(D+1)^3).
\]
Together with the interior bound and division by \(\zeta(2)\) this yields the theorem. The earlier survival coefficient is recovered by summation, not assumed.



# Why the two tails start with the same constant

Use the two-dimensional weight lift \(T_W\) from Section 2. In its positive fiber graph, the number of generators in a bidegree is the number of connected components minus one. Choose a shortest primitive vector in \(L\), up to sign, and complete it to an oriented reduced basis
\[
v=r e,\qquad w=r^{-1}Je+\tau v,\qquad |\tau|\le1/2 .
\]
Here \(e\) is a unit direction and \(J\) is the positive quarter-turn. A direction \(w+nv\) is counted as *strict split* if the lift has two positive and two negative coordinates and each group contains both signs of \(T_W v\). Its fiber has just two points: a putative third point has the form \(U^+ + iU+jV\) with \(U=T_W(w+nv)\), \(V=T_Wv\). The opposite \(V\)-signs in each group rule out \(i\ge1\) and \(i\le-2\); at \(i=0,-1\) they force \(j=0\). Thus each such direction gives one generator and different directions give different fibers.

Let \(\ell(e;x,y)\) be the length in the real variable \(s\) for which \(T_W(Je+se)\) meets the split condition. Counting integers gives
\[
 B=\ell(e;x,y)/r^2+O(1)
\]
with an absolute rounding error. For \(0<x<y<1\), the two balanced sign sectors modulo \(\pi\) are
\[
 (0,\pi/2),\qquad
 \bigl(\pi-\arctan((1-x)/(1-y)),\,\pi-\arctan(x/y)\bigr).
\]
Only crossings between the two sectors count. If the second direction has angle \(\phi\) and the first \(\theta\), then \(|ds|=\csc^2(\phi-\theta)\,d\phi\). Integrating over the first quadrant gives \(-\tan\phi-\cot\phi\) on the opposite-sign sector, and integrating there and including the transpose yields
\[
 \int_0^\pi\ell(e_\theta;x,y)\,d\theta
 =2\log\frac{y(1-x)}{x(1-y)}.
\]
Its expectation in the ordered-uniform weights is 4: each of the logs of \(y/x\) and \((1-x)/(1-y)\) has expectation 1. In the cusp \(r<1\) the shortest vector is unique up to sign. Haar has density \(r\,dr\,d\theta\,d\tau/\zeta(2)\) there. Integrating \(r<\sqrt{\ell/N}\), truncated at 1, and using this integrable angular average gives \(N\Pr(B>N)\to2/\zeta(2)=C\). The rest of the space and the nonsplit equations need control: the [limiting-tail packet](https://github.com/blakestone-x/math/blob/ab57275c75e89658b02400f51881cbe0fe12e90d/Additive-Sumsets/sharp-unconditional-generator-tail-3842/theorem.md) proves their contributions to this scaled tail vanish, including the simultaneous nearly axial and nearly coincident-weight regimes. Thus the cusp calculation is a proof of the coefficient, not an assertion that every generator is strict split.

For comparison, in the integer model \(r=g\|v_0\|/\sqrt b\) for a primitive ambient direction \(v_0=(a,c)\) and \(g\) the exact order of \(ap+cq\bmod b\). If \(a w_1+c w_2=1\), unimodular coordinates \(w\) and \((-c,a)\) give exactly \(g\varphi(g)\varphi(b/g)\) primitive residue pairs of order \(g\); there are \(b^2P_b\) primitive pairs in all. In the weighted mean, the \(1/g^2\) cusp factor gives \(W_b(g)\). Its local prime-power weights before normalization are \(1-1/\ell\) at exponent zero, \((1-1/\ell)^2\ell^{-i}\) in the interior, and \((1-1/\ell)\ell^{-i}\) at the top. Their sum is \(1-\ell^{-2}\). In particular this is a genuine product probability law. Its expectation of \(\log g\) is \(o(\log b)\), by the bound \(O(\log \ell/\ell)\) at each prime and splitting at a fixed prime cutoff.

Counting primitive lattice directions in sectors and partial summation gives angular density \(d\theta/\zeta(2)\) in the harmonic sum
\[
 \sum_{\|v_0\|<R}\frac{f(\theta_{v_0})}{\|v_0\|^2}
 \sim \frac{\log R}{\zeta(2)}\int_0^\pi f(\theta)\,d\theta
\]
when the integral is positive (in general use additive \(o(\log R)\)). Reduction restricts the leading contribution to \(R=\sqrt b/g\). Conditional angular averages are controlled by Fourier expansion in the marks: nonzero frequencies away from their exceptional parallel direction contribute Ramanujan sums divided by \(\varphi(b/g)\). Near axes one uses a uniform summable angular majorant, not boundedness of \(\ell\) over the entire parameter space. The result is
\[
 \mathbb E B_b =
 \frac4{\zeta(2)}\,\mathbb E_{W_b}(\log(\sqrt b/g))_+ +o(\log b)
 \sim C\log b ,
\]
where the positive part is applied to the logarithm. The [finite-mean companion](https://github.com/blakestone-x/math/blob/264447331205026f7448cf241adde4cf58b6f45f/Additive-Sumsets/exact-finite-degree-mean-3850/review.pdf) supplies the endpoint and near-axis estimates and the complementary generator bound. The later [primitive-companion estimate](https://github.com/blakestone-x/math/blob/517fb99cd9afc476ce9f4a500491bf7781061180/Additive-Sumsets/composite-all-low-moving-generator-tails-3862/theorem.md) uses a primitive companion from two failed rounding inequalities in a transverse fiber. This sharper argument gives \(G_b-B_b\) bounded in \(L^r\), uniformly in \(b\), for \(1\le r<2\); this does not give a bounded error for the whole mean.



# Where universality breaks

The exact finite probability of an order \(g\) matters once thresholds themselves grow. Use \(t=N/b\), and write \(K_v\) for \(\ell(e;x,y)/\|v_0\|^2\), so that the split count is \(bK_v/g^2+O(1)\). Reflect \(x,y\) to \(1-y,1-x\) and exchange the direction coordinates when needed. For \(v_0=(A,B)\), \(A\ge B\ge1\), put \(D=A+B\), \(T=Ax+By\). The split interval has
\[
 K_v=\frac{y-x}{T(D-T)} .
\]
For \(v_0=(A,-B)\), the value is \(1/(AB)\) on \(Ax-By<0\) and zero otherwise. In both cases \(K_v\le1/(AB)\); an axis has no strict split. These are obtained by subtracting the coordinate roots of the strict-split interval.

## Degree-scale thresholds and variance

For \(v_0=(a,c)\), the exact order \(g\) corresponds to levels \(v_0\cdot(x,y)=h/g\) with \((h,g)=1\). Give such a level measure \(\lambda\) in the coordinate
\[
 (x,y)=(h/g)w+\lambda(-c,a),\qquad v_0\cdot w=1,\quad w\in\mathbb Z^2.
\]
This is not arclength. For a test \(f(0)=0\), use the arithmetic sum
\[
 S_b(f)=\frac{2}{P_b}\sum_{g\mid b}\frac{\varphi(b/g)}{b/g}
 \sum_{v_0}\sum_{(h,g)=1}
 \int_{v_0\cdot (x,y)=h/g\atop 0<x<y<1}
 f(K_v(x,y)/g^2)\,d\lambda .
\]
The sum ranges over nonaxial primitive unoriented directions. For survival at fixed \(t>0\), use the test \(s>t\) on same-sign directions and \(s\ge t\) on opposite signs. The scaled strict survival \(b\Pr(G_b>tb)\) equals this sum with error \(O_t(\tau(b)/b)\). Indeed, finitely many \(g^2AB\le2/t\) contribute. Order-\(g\) grid points on each line are spaced \(1/b\) in \(\lambda\), with the totative restriction modulo \(b/g\). This contributes \(b\,\varphi(b/g)/(b/g)\) points per unit length, up to an inclusion-exclusion error \(O(\tau(b/g))\). The companion bound is uniform \(O(\sqrt b)\) to localize the directions and then \(O_t(1)\) on the finite list, because two distinct integral companion forms are \(O(\|v\|/m)\) at transverse coefficient \(m\). Nonflat boundaries therefore cost only \(O_t(1)\) candidate marks on each fixed line.

The distinction between strict and weak tests is substantive. On an opposite-sign plateau of height \(t=1/(g^2AB)\), the closed interval of transverse-one directions with nonnegative active coordinates has length \(tb\). Each integral point has a two-point fiber, even at an endpoint where one active coordinate vanishes. The short vector itself supplies another two-point fiber: any active displacement in its degree is \(O(\|v\|)\) so its determinant with \(v\), divisible by \(b\), must vanish for fixed direction at large \(b\). Primitivity then leaves exactly the two endpoints. The total is at least \(\lfloor tb\rfloor+1\), so every plateau curve strictly exceeds \(tb\). For example, the levels of \((3,-2)\) and its reflected direction give a jump of \((2/3)A_b\) in the profile at \(t=1/6\). A strengthening resolves even the bounded generator-unit transition. On a plateau with \(\lambda_*=tb=b/(g^2AB)\), away from \(O_t(1)\) sites on each line nearest the triangle boundary, the proof classifies the transverse-one generators by the expanded open interval
\[
 -gA<u_1<b/(gB)+gA
\]
and rules out every higher-transverse generator, including vectors with a zero coordinate. If \(\beta\in[0,1)\) is the active-coordinate phase of the transverse-one progression, then
\[
 G_b=\lceil \lambda_*-\beta\rceil+2+\mathbf1_{\{\beta>0\}}.
\]
The phase is explicit modulo \(g\) on each arithmetic line, so totative counts give the exact profile at \(tb+u\) for every bounded real \(u\) with \(O_{t,U}(\tau(b)/b)\) error when \(|u|\le U\). For example, at \(t=1/6\) the bulk offset \(G_b-b/6\) for residues \(b\bmod6=0,1,2,3,4,5\) is \(2,17/6,8/3,5/2,7/3,19/6\), respectively. The [generator-unit window proof](https://github.com/blakestone-x/math/blob/f3de5ff877c0b928230ce69a58b9db3e55033986/Additive-Sumsets/exact-plateau-generator-unit-window-3867/theorem.md) gives the residue measure and exact tests.

For \(r>1\), \(b\,\mathbb E[(G_b/b)^r]=S_b(s^r)+o(A_b)\). The uniformly summable bound after the \(A_b\) normalization is a constant times \(g^{1-2r}|ac|^{-r}\). The \(g=1\) direction \((1,1)\) alone contributes \(A_b/(r+1)\). It follows that \(\operatorname{Var}(G_b)\sim b S_b(s^2)\), since the square of the mean is \(O(\log^2 b)=o(bA_b)\). Along prime degrees the limiting variance coefficient is in \((0.6569339,0.656954)\); along primorials it tends to zero. See the [arithmetic profile and moment proof](https://github.com/blakestone-x/math/blob/54fdcfc1f475d904ea815d5b26620a2b36f8dcc7/Additive-Sumsets/arithmetic-degree-scale-generator-law-3858/theorem.md) and the [exact-threshold correction](https://github.com/blakestone-x/math/blob/7c3eef9fde688801878668aa17807df229707ddb/Additive-Sumsets/exact-degree-scale-generator-thresholds-3865/theorem.md).

## All growing sublinear thresholds

The proof of the relative equivalent in Theorem C separates three tasks. First, the arithmetic level sum for the strict split is uniform even as \(t=N/b\) shrinks. Put \(Q_g(u)=uF_g(u)\), where \(F_g(u)\) is the angular level sum in the [angular-limit argument](https://github.com/blakestone-x/math/blob/3bf6f1a7d178a4b057afd85ebfe69fe395e5b6f4/Additive-Sumsets/universal-mesoscopic-generator-tail-3859/theorem.md). Its estimates are \(Q_g(u)\to1/\zeta(2)\) as \(u\downarrow0\), uniformly in \(g\), boundedness on all \(u\), and vanishing when \(u>1\). The exact averaged split count at the level-sum stage satisfies \(tS_b(\mathbf1_{(t,\infty)})=2\mathbb E_{W_b}Q_g(tg^2)\). The [capped arithmetic comparison](https://github.com/blakestone-x/math/blob/249ede3c10fdbdbc64e22e6888dbbc2082682643/Additive-Sumsets/all-polynomial-scale-generator-tail-3860/theorem.md) keeps the relevant levels finite and controls directions too long to be shortest by restricting them to a small angle sector.

Second, primitive companion vectors and a transverse-scale trim bound the upper tail of the nonsplit count, including slow growth of \(N\) and composite degrees. This is more than the bounded \(L^r\) statement: the comparison must be negligible relative to \(W_b(g<\sqrt{b/N})\), which can vanish. Note the lower bound \(W_b(1)=A_b\). The companion estimate and the arithmetic comparison control the residual errors at that scale.

Third, the crossover band \(g\) near \(\sqrt{b/N}\) must be negligible *relative* to the probability below it. Write \(L=\log(b/N)\) and \(\log g/L=\sum J_\ell \log\ell/L\) with independent prime exponents. Small primes give \(O(\epsilon)\) expected mass on the log-scale below \(e^{\epsilon L}\). If a large prime hits the narrow band, change its exponent to zero: this maps the remaining condition strictly below the cutoff and costs a local probability ratio \(O(\ell^{-a})\) at exponent \(a\). Reciprocal prime sums on the shifted narrow log-interval and the sum of \(\ell^{-2}\) for larger exponents show the band is \(o(1)\) times the lower probability. This is the step that converts an additive into a relative asymptotic. The [sharp relative proof](https://github.com/blakestone-x/math/blob/5b4fb0a369b980ff7f756416b1f9fba554d75178/Additive-Sumsets/sharp-relative-sublinear-generator-tail-3864/theorem.md) records exact orders of the limits and the individual errors.

For primes the admissible divisor \(g=1\) already has weight tending to 1. For \(b=\prod_{\ell\le y}\ell\), the random divisor includes prime \(\ell\) with probability \(1/(\ell+1)\). Its normalized log converges to the Dickman law, using the prime Bernoulli limit of [Bhattacharjee--Goldstein](https://arxiv.org/abs/1706.08192). As \(\log b\sim y\), the sublinear threshold \(b/(\log b)^K\) gives the factor \(\Pr(\mathcal D<K/2)\); for \(0<K\le2\) it is \(e^{-\gamma}K/2\), where \(\gamma\) is Euler's constant. This application of the Dickman law is distinct from the prior probability limit. At the narrower primorial scale \(1\ll f=b/N\le y^2\), the equivalent becomes \(N\Pr(G_b>N)\sim(e^{-\gamma}/\zeta(2))\log f/\log y\).

# Reproducibility and limits of the claims

The proofs in this article combine direct arguments and results from the frozen versioned packets. In particular the full angular and transverse companion bounds are invoked from their cited proofs. This is a review synthesis, not a replacement for the linked technical lemmas. The proofs were independently reconstructed or challenged internally, not externally refereed or formalized in Lean.

- The [Betti-law packet](https://github.com/blakestone-x/math/tree/052062301b6fd934dc27daae7108d47e85b72724/Additive-Sumsets/fixed-degree-monomial-curve-betti-law-3835) includes an exact empty-fiber replay for all primitive four-mark curves through degree 16.
- The [atom packet](https://github.com/blakestone-x/math/tree/8ed21f2e3068c975bde6d852a2b00f0142f7c0ea/Additive-Sumsets/exact-entire-four-mark-generator-law-3856) gives two independent coefficient checks through \(p_{10}\), using rational logarithm coefficients rather than floating point. The [local-law checker](https://github.com/blakestone-x/math/blob/0a455e443818a45566f8b95978006ab5bb6609a3/Additive-Sumsets/sharp-local-generator-law-3866/check-local-extremes.cjs) verifies both extreme cells through depth 20.
- The [arithmetic packet](https://github.com/blakestone-x/math/tree/54fdcfc1f475d904ea815d5b26620a2b36f8dcc7/Additive-Sumsets/arithmetic-degree-scale-generator-law-3858) contains a rational enclosure for the prime variance and exact line and axis-fiber regressions. The companion and threshold checkers test the necessary discrete mechanisms.
- The [ordered proof chain](https://github.com/blakestone-x/math/blob/5b4fb0a369b980ff7f756416b1f9fba554d75178/Additive-Sumsets/sharp-relative-sublinear-generator-tail-3864/README.md) fixes the sequence of intermediate results and which statements supersede earlier narrower claims.

The all-degree median bound and a second term in the finite-degree expectation are not proved here. An exact finite median check through degree 300 supports, but does not resolve, the stronger claim. The local limiting-atom asymptotic is about \(p_n\) after the degree limit, not a local limit for \(\Pr(G_b=N_b)\) at growing \(N_b\). We make no priority claim about the exact statements. Primary sources supply the finite generator theory, the equidistribution inputs and the original conjectural questions.



# References

1. Ping Li and Leslie G. Roberts, *Combinatorics and projective monomial curves*, [slides 12--13](https://www.math.unl.edu/~bharbourne1/slides/aggcaSS/roberts.pdf).
2. Leslie G. Roberts, *The number of generators of the ideal of a projective monomial curve in 3-space*, [Queen's Algebraic Geometry seminar abstract, 23 March 2015](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf).
3. Ping Li and Leslie G. Roberts, *Ideal generators of projective monomial curves in P3*, [2021 PatilFest notes, Sections 2--3 and Table 1](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf).
4. Les Reid and Leslie G. Roberts, *Non-Cohen--Macaulay projective monomial curves*, [Journal of Algebra](https://bearworks.missouristate.edu/articles-cnas/993/).
5. Min Lee and Jens Marklof, *Effective equidistribution of rational points on expanding horospheres*, [arXiv:1609.00525, Theorem 1.2](https://arxiv.org/abs/1609.00525).
6. Daniel El-Baz, Bingrong Huang and Min Lee, *Effective joint equidistribution of primitive rational points on expanding horospheres*, [arXiv:1811.04019, Theorem 1.1 and Remark 1.2](https://arxiv.org/abs/1811.04019).
7. Manfred Einsiedler, Shahar Mozes, Nimish Shah and Uri Shapira, *Equidistribution of primitive rational points on expanding horospheres*, [arXiv:1305.2678](https://arxiv.org/abs/1305.2678).
8. Ezra Miller and Bernd Sturmfels, *Combinatorial Commutative Algebra*, Springer, 2005, [Chapter 9, Theorem 9.2](https://pages.uoregon.edu/njp/MS.pdf).
9. Ping Li, D. P. Patil and Leslie G. Roberts, *Bases and ideal generators for projective monomial curves*, [Communications in Algebra 40 (2012), Section 2](https://doi.org/10.1080/00927872.2010.526678).
10. Prashant Chaudhary and Kapil Khandelwal, *Sumsets regularity versus Castelnuovo--Mumford regularity for monomial curves*, [arXiv:2610.24121, Lemma 2.4 and Theorem 4.1](https://arxiv.org/abs/2610.24121).
11. Irena Peeva and Bernd Sturmfels, *Generic lattice ideals*, [J. Amer. Math. Soc. 11 (1998), 363--373](https://doi.org/10.1090/S0894-0347-98-00255-0).


12. Irena Peeva and Bernd Sturmfels, *Syzygies of codimension 2 lattice ideals*, [Mathematische Zeitschrift 229 (1998), 163--194](https://doi.org/10.1007/PL00004645).
13. Minh Lam Ha and Marcel Morales, *Fiber Cone of Codimension 2 Lattice Ideals*, [Communications in Algebra 37 (2009), 1--31](https://doi.org/10.1080/00927870701353662).
14. Chinmoy Bhattacharjee and Larry Goldstein, *Dickman approximation in simulation, summations and perpetuities*, [arXiv:1706.08192](https://arxiv.org/abs/1706.08192).
