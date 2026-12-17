# One cell beyond the Gaussian simplex: which pair can be missing?

## 1. Statements

On \(\mathbb R^n\) use standard Gaussian probability
\(d\gamma_n=w_n(x)\,dx=(2\pi)^{-n/2}e^{-|x|^2/2}\,dx\). Fix
\[
                       n\ge2,\qquad q=n+2.
\]
For the labeled mass vector \(v_i>0,\ \sum_i v_i=1\), let \(I(v)\)
be the minimum Gaussian perimeter of a locally BV partition. Count all
\(q\) cells, and count each interface once, so the cost is half the sum
of the cell perimeters. There is no shape or regularity restriction on
competitors. A minimizer is **flat** if its regular interfaces have zero
second fundamental form. It is **full-dimensional** if it does not split
off a line, up to a rotation and null sets. A contact means positive
Gaussian interface area.

Here is the proposed diagram. Choose two indices \(i,j\) carrying the
two smallest masses, in either order, resolving ties arbitrarily. In an
\((n-1)\)-plane put a centered regular unit-edge simplex of \(n\)
vectors, indexed by the remaining labels. Add two vectors at height
\[
                         \pm H,\qquad H=\sqrt{\frac{n+1}{2n}}
\]
on the orthogonal axis through the center, indexed by \(i,j\).
Call these vectors the poles and all the others the base. Write
\(a_k\) for all \(q\) vectors. They form two regular unit-edge
\(n\)-simplices on the common base. Give each point \(x\) to the
strictly winning score
\[
                        \max_k(a_k\cdot x+b_k),                       \tag{1}
\]
ignoring ties of measure zero. Choose the offsets \(b\) for the
prescribed masses. This will be called a **canonical bipyramid
diagram**; the bipyramid is in the space of slopes, not the union of
any physical chambers.

**Theorem A (selection).** The offsets exist and are unique modulo
adding a common constant. The canonical diagram is regular and
stationary. Exactly the two poles fail to contact each other, even
in closure. Its perimeter \(F(v)\) is independent of tie breaking.

Every **full-dimensional flat minimizer** must be such a canonical
diagram up to an orthogonal map and null sets. In particular, if
\(v_{(1)}\le\cdots\le v_{(q)}\) denote the sorted masses and
\(v_{(2)}<v_{(3)}\), at most one full-dimensional flat minimizing
type is possible, with labels fixed. For four cells in the plane
and five cells in three dimensions the full-dimension hypothesis
is automatic for minimizers.

**Theorem B (reduction to a tie).** Extend the two costs to the
closed simplex by continuity for \(F\) and by deleting zero masses
for \(I\). Then \(F\ge I\), the two costs agree on the boundary,
and
\[
 \max_v\{F(v)-I(v)\}
   =\max_{v:\ v_{(2)}=v_{(3)}}\{F(v)-I(v)\}.                         \tag{2}
\]
In fact there is **no positive local maximum** of \(F-I\) at an
interior vector with \(v_{(2)}<v_{(3)}\). The comparison applies
to arbitrary minimizing partitions, not just to flat ones.
If the two costs agree on an open subset of the interior, then at
each point of that subset with \(v_{(2)}<v_{(3)}\) **every** minimizer
is canonical.

Thus proving the proposed formula \(I=F\) on the tie set alone
would prove it everywhere. We do **not** prove it on that set, nor
that flatness holds at any particular positive mass vector. In the
other direction, ruling out the canonical diagrams at a particular
vector would rule out all full-dimensional flat minimizers there.
The reduction uses a one-extra-direction extension of the
Milman–Neeman matrix inequality, given in §6.

## 2. Offsets, moments and costs

For any proposed pole pair \(i,j\), not necessarily carrying the
smallest masses, form its slope vectors as above. The base vectors
have squared norm \((n-1)/(2n)\). Every mutual distance is one
except the pole distance \(2H>1\). Define
\[
 \begin{aligned}
 M_{ij}(b)&=\int\max_k(a_k\cdot x+b_k)\,d\gamma_n,\\
 F_{ij}(v)&=\inf_b\{M_{ij}(b)-b\cdot v\}.
 \end{aligned}                                                       \tag{3}
\]
Translating all slopes by a common vector has no effect on (3)
because the Gaussian has mean zero. Orthogonal transformations do
not change it either.

At positive masses this infimum is attained. On the zero-sum
subspace of offsets, \(M_{ij}(b)\ge\max b_k\), and subtracting
\(b\cdot v\) leaves at least \(\min v_k\) times the range of \(b\).
Thus the objective is coercive there. Differentiation of the
maximum, valid by a.e. uniqueness and dominated convergence, gives
the masses as its gradient. The optimum therefore has the required
masses, including strict winning on an open set for every label.
Two optimal offsets must give the same winners almost everywhere:
otherwise convexity of the maximum would be strict after integration
at their midpoint. At a relative interior point of a separating
facet the two neighboring scores must then agree for both sets of
offsets, by limits from the two sides. Hence the offset differences
agree on every contact. The contact graph is connected by generic
segments, giving uniqueness modulo constants. Here and below the
diagrams are finite polyhedral partitions; no three scores tie for
the maximum on a hypersurface, since that would make one a convex
combination of two others, impossible for a strict winner.

In fact \(F_{ij}\) is the largest \(\sum_k\int_{E_k}a_k\cdot x\,d\gamma_n\)
over all measurable partitions with masses \(v\). For any partition
integrate the pointwise maximum bound in (3); the winning partition
attains equality. This description holds also on the boundary by
using only the positive labels and sending unused offsets to
\(-\infty\) (dominated convergence). It gives continuity even there:
reassigning total mass \(\|v-v'\|_1/2\) from excess to deficient labels
is possible by nonatomicity and changes the moment sum by at most
\(2\max_k|a_k|\sqrt{n\|v-v'\|_1/2}\), by Cauchy–Schwarz.

Gaussian integration by parts on the diagram gives
\[
             F_{ij}(v)=\sum_{k<l}|a_k-a_l|\,A_{kl},                   \tag{4}
\]
where \(A_{kl}\) denotes its Gaussian interface area (zero for an
absent label). Indeed the Gaussian first moment of a cell equals
minus the integral of its outward unit normal against Gaussian
surface measure. Across a contact the outward normal from \(k\)
to \(l\) is \((a_l-a_k)/|a_l-a_k|\); pair the two fluxes. Since
all distances are at least one, \(F_{ij}\ge I\) for every pair,
with \(F_{ij}\) equal to the diagram's actual cost when the poles
do not contact. If some mass is zero, taking it as a pole leaves
only unit mutual distances among active labels, hence a simplicial
diagram of optimal cost by [MN, Theorems 1.1–1.2] (or a single
cell). Indeed on a regular simplex any offsets are realized by
a spatial translation modulo a common constant.

## 3. Strict selection by mass

### 3.1. The cheaper missing pair

For distinct labels \(i,j,k\),
\[
           v_i>v_k\ \Longrightarrow\ F_{ij}(v)>F_{kj}(v)
                     \qquad(v_l>0\text{ for all }l).                 \tag{5}
\]
Equality holds if \(v_i=v_k\) by exchange of labels. We compare the
moment values, not any nonstationary diagram's unweighted area.

Use the same regular unit simplex on the labels other than \(j\)
in both diagrams. Translate it in slope space so its centroid is
zero. The slope of \(j\) is then \(-\xi a_i\) or \(-\xi a_k\),
respectively, where \(\xi=1+2/n\): reflect either selected vertex
across its opposite facet, centered at \(-a_i/n\) or \(-a_k/n\).
The two diagrams still give exactly (3).

Suppose first \(b_i>b_k\). Pair \(x\) with its orthogonal reflection
exchanging the simplex vectors \(a_i,a_k\) and fixing all the
others in that simplex. On the half where \(u=a_i\cdot x\ge
w=a_k\cdot x\), put
\[
 \begin{aligned}
 G&=\max_{\ell\notin\{i,j,k\}}(a_\ell\cdot x+b_\ell),\\
 A&=\max(u+b_i,w+b_k,G),\qquad B=\max(w+b_i,u+b_k,G),\\
 c&=b_j-\xi u,\qquad d=b_j-\xi w .
 \end{aligned}
\]
Then \(A\ge B,\ c\le d\). The paired difference of the two maxima
for \(M_{ij}(b)-M_{kj}(b)\) is
\[
 \max(A,c)+\max(B,d)-\max(A,d)-\max(B,c)
                         = |[B,A]\cap[c,d]|\ge0,                   \tag{6}
\]
where the last expression denotes length. It is strictly positive
on an open set. Take \(x=t(a_i-a_k)\) for large positive \(t\).
Then \(u=t/2,\ w=-t/2\), all remaining simplex projections vanish,
and \([B,A]=[t/2+b_k,t/2+b_i]\) lies inside \([c,d]\) because
\(\xi>1\). Continuity and positive Gaussian density prove
\(M_{ij}(b)>M_{kj}(b)\).

Now choose \(b\) optimal for \(F_{ij}(v)\). If \(b_i>b_k\),
the preceding strict inequality proves (5) by using the same
offsets for \(F_{kj}\). If \(b_i<b_k\), swapping those offsets
for \(F_{kj}\) preserves \(M\) and increases \(b\cdot v\) by
\((v_i-v_k)(b_k-b_i)>0\). If \(b_i=b_k\), the swapped offsets
give the same value, but cannot optimize \(F_{kj}\): the mass
gradient is permuted by the swap and \(v_i\ne v_k\).
This proves (5) in all cases. Therefore
\[
                           F(v)=\min_{i<j}F_{ij}(v)                  \tag{7}
\]
has precisely the two-smallest-mass pairs as minimizing branches
in the interior. We next verify that these branches are genuine
perimeters.

### 3.2. Why the selected pair is separated

Return to the base-centered representation, and put
\[
       \rho=\frac{b_i+b_j}{2}-\frac1n\sum_{k\notin\{i,j\}} b_k .
\]
If the poles carry the two smallest masses then **\(\rho<0\)**.
Suppose otherwise and reduce both pole offsets by \(\rho\), so
that their new average is the average base offset. Neither pole's
mass can increase, and no base mass can decrease. Choose a pole,
say \(i\), of higher or equal new offset than its fellow, and a
base label \(k\) of smallest offset. Thus \(b_i^{\rm new}\ge b_k\).

At these adjusted offsets temporarily ignore pole \(j\). In the
resulting regular simplex, the mass of \(i\) is at least that of
\(k\): at equal offsets for those two labels this follows by
reflection after recentering the simplex, and increasing the offset
of \(i\) only favors it. Reintroducing \(j\) does not reduce the
mass of \(i\). The average of the two pole scores at every point
equals the average of the base scores, so when \(i\) strictly beats
all the base scores it also beats \(j\). In contrast, \(k\) loses
positive mass. On an open set of base-plane projections its base
score wins strictly among the base labels (each base vector is
exposed). Moving far enough along the axis toward \(j\) leaves
\(k\) beating \(i\), but \(j\) beats \(k\). The adjusted mass of
\(i\) is strictly greater than that of \(k\), and hence so was the
original mass. This is impossible.

For \(\rho<0\) the two poles never tie at the maximum: their average
score is strictly below the average base score. All other pairs
contact. For a base pair choose base-plane coordinates making them
tie above the other base labels, which is possible since the base is
an affine simplex. Choose the axial coordinate equating the pole
scores so both are lower. For a pole and a base label, choose the
latter a strict base winner and vary the axial coordinate toward that
pole until their scores tie. The opposite pole is then strictly below
them. In either case the specified equality has a relatively open
patch of contact.

Every active set is a subset of one regular simplex. Locally, by
discarding strictly lower scores, we have the ordinary simplicial
fan times a Euclidean factor. Thus the diagram is regular, with
\(120^\circ\) triples and the usual tetrahedral junctions in
codimension three; strata of codimension at least four are a
finite polyhedral union after including their subfaces. The local
density bounds follow from the finite collection of hyperplanes,
and Gaussian volume and perimeter regularity follow by Gaussian
decay on those planes and in space. The Gaussian
mean curvature on an oriented face \(k\to l\) is
\(-x\cdot(a_l-a_k)=b_l-b_k\). The first variation is stationary with
multipliers \(-b\), since the conormal terms cancel along each triple
and lower-dimensional strata give no further boundary term. Formula
(4) now proves the perimeter assertion for (7). The normals span
\(\mathbb R^n\), since a pole and the base make a full simplex.

## 4. The contact graph of a flat full-dimensional minimizer

We need the following affine description. For a flat Gaussian
minimizer in any dimension \(n\ge2\), with any finite number of
positive labels, there are scores \(a_k\cdot x+b_k\) representing
its open cells as in (1), with
\[
                   a_l-a_k=n_{kl}\quad\text{on contacts}.           \tag{8}
\]
Here \(n_{kl}\) is the unit normal pointing from cell \(k\) to cell
\(l\). These slopes are not yet assumed to be a bipyramid.

We detail the scope of the inputs. By [MN, §§4–5 and Corollary A.3]
the minimizer is stationary, stable and regular. Once flatness is
assumed, the connectedness argument of [MN, §8.4] has no label
restriction: splitting a disconnected open cell and duplicating
its multiplier preserves the index form. The refined graph Laplacian
is positive definite on the zero-sum subspace, so the approximate
inward fields of [MN, Proposition 7.1 and Lemma 7.8] can prescribe
opposite first mass variations in the split parts, zero elsewhere,
with strictly negative limiting index form. This contradicts stability
for the original labels. Each connected cell is locally convex near
regular and triple points by flatness and the angles; the remaining
boundary has zero \(\mathcal H^{n-2}\) measure by [MN, Theorem 5.1].
Proposition 8.7 there gives convexity. Every contacting pair has a
single separating hyperplane containing its interface. By density
of regular faces, the whole cell boundary lies in the finitely many
incident hyperplanes. A segment from an interior point then shows
that the cell is the intersection of their strict supporting
half-spaces. We have not applied [MN, Theorem 8.2] outside its range.

To obtain (8), cross a facet at \(p\) from \(k\) to \(l\), adding
the affine function \(n_{kl}\cdot(x-p)\). This is independent of the
crossing point. At each triple the oriented increments sum to zero
by [MN, Corollary 5.5], evaluating their constant terms at a common
point. The increments therefore sum to zero around any generic
polygonal loop. Indeed fill by a triangulated disk in general position
with respect to the finite polyhedral network (a piecewise linear
filling may be perturbed with boundary crossings unchanged).
Its edges avoid codimension two and higher. Its triangles avoid
codimension at least three and meet codimension two transversely at
isolated points, which see triple junctions; artificial subdivisions of
a flat patch merely give opposite crossings. On the parameter disk,
after removing small disks about the triple preimages, interior
crossings cancel, and the small boundary loops have zero increment.
This proves path independence.

Each connected cell receives a well-defined affine piece. These
pieces agree at common boundary points: in a sufficiently small
ball, a generic path connecting incident cell interiors crosses only
facets whose closures contain the point, by finiteness. The resulting
continuous piecewise affine function is convex by increasing slopes
along generic lines and approximation. It is the maximum of its
affine pieces, with distinct gradients by the strict slope jump
on a generic segment between different interiors. All active labels
at a tie are incident, by interpolation toward their strict interiors.
This proves (8). Full dimension means the slopes affinely span
\(\mathbb R^n\), since otherwise all score comparisons have a common
line factor.

### 4.1. The unique affine dependence

Now \(q=n+2\) and the slopes span affinely. Up to a scalar there is
one nonzero dependence
\[
             \sum_k c_k a_k=0,\qquad \sum_k c_k=0;
                 \qquad \sigma=\sum_k c_k b_k .
\]
Some \(c_k\) could initially be zero. A nonempty set \(S\) of
labels occurs as the **exact** winner set if and only if there are
deficits \(h_k\) with
\[
           h_k=0\ (k\in S),\qquad h_k>0\ (k\notin S),\qquad
                            c\cdot h=-\sigma .                      \tag{9}
\]
Indeed \(h_k=m-a_k\cdot x-b_k\), and the image of the linear map
\((m,x)\mapsto(m-a_k\cdot x)_k\) is the whole hyperplane
\(c^\perp\) by rank. In particular, a pair is a contact exactly
when (9) holds with that pair as \(S\): strict slack gives a patch
on the tie plane, and additional ties have zero hyperplane measure.

If \(\sigma\ne0\), choose the sign of \(c\) to make \(\sigma>0\).
Then (9) asks only that a negative coefficient lie outside \(S\).
There are at least two negative coefficients, since every single
label wins somewhere. There cannot be three, since all pairs
would contact and \(n+2\) points at mutual distance one cannot
lie in \(\mathbb R^n\). Thus exactly one pair fails to contact.

If \(\sigma=0\), each sign occurs at least twice, by applying
(9) to singletons; there is at least one coefficient of each sign.
For pairs the test is that either both signs or no nonzero
coefficient remain outside. At least one sign has support of size
two since the contact graph cannot be complete. If both signs
have size two, let \(S\) consist of these four indices together.
Equation (9) holds on \(S\), and their affine rank is exactly
two: the four points carry the unique dependence and no second
one. The exact four-way tie therefore contains a relatively open
set of codimension two, since all score inequalities outside \(S\)
are strict at a realizing point. This violates [MN, Theorem 5.1]:
four incident labels cannot occur on a regular or triple patch,
and higher strata have zero \(\mathcal H^{n-2}\) measure. This
also excludes a single four-way point when \(n=2\). Otherwise
exactly one sign has size two and exactly that pair fails to contact.

In all allowed cases there is a unique noncontact pair \(\{i,j\}\).
The \(n\) remaining slopes form a regular unit simplex, and the
two remaining slopes are distinct points at unit distance from
every base vertex. After centering, they must therefore be the
two poles of §1. Their offsets give cost \(F_{ij}(v)\) by (4).
Minimality forces \(F_{ij}(v)=F(v)\), so (5) places the two smallest
masses there. In particular §3.2 forces **strict** separation,
also ruling out the possible all-way tie \(\sigma=0\) without
assuming that an isolated higher-order junction is irregular
in large dimensions.

### 4.2. Dimensions two and three

In \(G^3\) for \(q=5\), a line factor would contradict the
[plane-to-three strict inequality][G]. In \(G^2\) for \(q=4\)
a line factor would force flatness by [MN, Proposition 8.4],
then connected convex cells by the argument above, hence parallel
strips. Here is a direct exclusion of strips, valid for any
\(q\ge3\) in the plane.

In coordinates \((s,z)\) choose an interior strip \(b<s<a\)
and regard it as the single-label baseline. Retain all strips
below \(b\) and rotate those above \(a\) through a small angle
\(\theta>0\) around the origin so their union becomes
\(\{s\cos\theta+z\sin\theta>a\}\). Each separate modification
preserves its mass and perimeter increments against the baseline.
Their open overlap \(O\) with \(\{s<b\}\) has positive mass \(m\)
and lies outside radius \(R=(a-b)/(2\sin(\theta/2))\).
Give either collection priority throughout \(O\). The mass error
in \(\ell^1\) is at most \(2m\); the better choice saves at least
half the Gaussian perimeter of \(O\), since it deletes one of its
two boundary pieces and creates no new seam. The Gaussian divergence
of \(-x/|x|\) on \(O\) gives a perimeter lower bound
\((R-1/R)m\), by truncation at infinity.

Near each original cut choose a disjoint fixed small ball with only
its two adjacent labels present, away from all other cuts. Both
priority choices have this local form for all sufficiently small
angles. A smooth compactly supported field of nonzero normal flux
in each ball gives a uniformly invertible first mass derivative
onto the zero-sum space: the matrix at zero angle is the incidence
matrix of a path with nonzero column factors. The local increments
depend smoothly on the angle and flow times, so exact mass repair
costs \(O(m)\) by the inverse function theorem. Since \(R\to\infty\)
the net improvement is strict. This proves the remaining claim of
Theorem A.

## 5. The smooth model branches

Use the Euclidean inner product on
\(E=\{y\in\mathbb R^q:\sum y_i=0\}\) for mass derivatives, and
normalize offsets and pressures to have zero sum. Given interface
areas \(A\), put
\[
       L_A=\sum_{k<l} A_{kl}(e_k-e_l)(e_k-e_l)^{\mathsf T}.
\]
It is positive definite on \(E\) for a connected contact graph.
Traces and inverses below are on \(E\).

Fix any selected pair \(i,j\) at positive masses. Since \(\rho<0\),
near its offsets the maximum can never involve both poles, and
all the contacts are unchanged. The mass map \(b\mapsto\nabla M_{ij}\)
is \(C^1\) there with derivative \(L_A\) for the diagram in question.
Indeed a change \(\dot b\) moves a contact plane outward from \(k\)
at normal speed \(\dot b_k-\dot b_l\) by unit slope distance.
Integrating over the displaced strips gives the claimed derivative.
For detail, at cell \(k\) all the test hyperplanes move by \(O(|\Delta b|)\).
Strips of two nonparallel tests overlap in Gaussian mass
\(O(|\Delta b|^2)\) by two-dimensional projection. Distinct parallel
planes give disjoint strips for small changes. The same bounds hold
after enlarging strip widths by fixed factors, so one may test the
other inequalities on the original central plane by normal projection,
with this error. No two tests coincide, since no three slopes of this
bipyramid are collinear. On each individual strip the one-dimensional
Gaussian density is smooth; the first change is the signed displacement
times the old weighted face area. The areas vary continuously by
translation to fixed planes and dominated convergence, since third
ties have zero area on these planes.

By the inverse function theorem the selected branch \(F_{ij}\)
is \(C^2\) in a neighborhood of the given masses, even when it
need not stay selected. Differentiating (3) there yields
\[
       \nabla F_{ij}=-b,\qquad \nabla^2 F_{ij}=-L_A^{-1},
       \qquad \operatorname{tr} L_A=2F_{ij}.                       \tag{10}
\]
In the absence of a second-to-third tie these formulas hold for
\(F\) itself. On a tie we use the individual branches.

## 6. A volume variation in every direction

The following is the key comparison for **arbitrary** minimizers.
Write \(V\) for the mass vector, \(P\) for perimeter, \(\lambda\)
for the pressure vector and
\(Q(X)=\delta_X^2P-\lambda\cdot\delta_X^2 V\) for the index form.
For any minimizer \(\Omega\) with interface areas \(A\) and any
\(y\in E\), there exist admissible smooth fields with
\[
        \delta_X V\longrightarrow y,\qquad
        \limsup Q(X)\le -y^{\mathsf T}L_A^{-1}y .                    \tag{11}
\]
If the minimizer is nonflat, one can take exact first derivatives,
and the inequality is strict for directions outside the translation
image. The graph is connected since a nontrivial union of cells
has positive perimeter.

This extends the test-field argument of [MN, Theorem 9.1] to
\(q=n+2\) in the form needed here, allowing a translation added
to a compactly supported field. For a flat minimizer its proof
works verbatim after flatness is known. In detail, use the approximate
inward fields with coefficients \(c=-L_A^{-1}y\). By [MN,
Proposition 7.1, Lemma 7.8 and Theorem 6.2] with both approximation
errors tending to zero, the first mass derivative tends to
\(-L_Ac=y\) and the flat index form is at most
\(-c^{\mathsf T}L_Ac+o(1)\).

Suppose instead that \(\Omega\) is nonflat. It must be
full-dimensional by [MN, Proposition 8.4]. The translation map
\(M:w\mapsto\delta_w V\) therefore has rank \(n\) by [MN,
Lemma 4.16]. Its image has **codimension one** in \(E\).
For any field \(X\) write
\[
            N(X)=\sum_{k<l}\int_{\Sigma_{kl}}
                  (X\cdot n_{kl})^2 w_n\,d\mathcal H^{n-1}.
\]
By [MN, Lemma 8.3] there is a tame field \(Z\) with
\(R(Z)=Q(Z)+N(Z)<0\). By [MN, Theorems 6.2–6.3], for a constant
field \(w\) and scalar \(t\),
\[
               Q(tZ+w)=t^2R(Z)-N(tZ+w).                            \tag{12}
\]
Indeed the Gaussian potential has identity Hessian, so its mixed
tangential-normal term is zero. These fields are admissible:
the minimizer's cells are volume and perimeter regular by
[MN, Corollary A.3], and the same translation addition is used in
[MN, Proposition 8.6]. If \(\delta_Z V\) belonged to the translation
image, one could take \(t=1\) and cancel the first mass derivative
by \(w\), violating stability. Hence every \(y\in E\) is attained
by some \(X=tZ+w\), with \(t\ne0\) outside the translation image.

Finally \(N(X)\ge y^{\mathsf T}L_A^{-1}y\) for \(y=\delta_X V\).
Indeed, with \(c=L_A^{-1}y\), the normal flux formula gives
\[
 c\cdot y=\sum_{k<l}(c_k-c_l)\int_{\Sigma_{kl}}
         X\cdot n_{kl}\,w_n\,d\mathcal H^{n-1}
       \le (c^{\mathsf T}L_Ac)^{1/2}N(X)^{1/2}.
\]
Together with (12) this proves (11), including strictness.

## 7. Locating the maximum deficit

By (4) and (7) the continuous function \(F\) majorizes \(I\),
with equality on the boundary. The latter profile is lower
semicontinuous on the closed simplex, by BV compactness on balls
and Gaussian tightness, or [MN, Lemma 9.2] with the same proof
using \(F\) as the finite upper bound. A positive maximum of
\(F-I\), if any, is attained in the interior.

Suppose \(F-I\) has a local maximum at an interior \(v\) with
\(v_{(2)}<v_{(3)}\). Write \(L_0\) for the selected diagram's
Laplacian, and take any actual minimizer \(\Omega\), with areas
\(A\). For a smooth flow of any of the fields used in §6, write
\(V(t),P(t)\) for the perturbed masses and perimeter. Then
\[
                 F(V(t))-P(t)\le F(v)-I(v)
\]
near zero, with equality at zero. First derivatives give
\(\nabla F(v)=\lambda\), since first mass derivatives span \(E\)
by (11). Second derivatives and (10) give
\[
          -(\delta_X V)^{\mathsf T}L_0^{-1}(\delta_X V)\le Q(X).
\]
Combining with (11) for all \(y\in E\) yields
\(L_0^{-1}\ge L_A^{-1}\), hence \(L_0\le L_A\).
Taking traces now gives
\[
                          2F(v)\le 2I(v).
\]
Thus the local maximum cannot be positive, proving (2).

At any such local maximum there must be equality. Then the two
Laplacians coincide by the trace, and the strict inequality for
a nonflat minimizer in §6 is impossible. The minimizer is flat.
Equality of Laplacians gives equality of every contact area
(they annihilate the all-ones vector, so equality on \(E\) is
matrix equality). In particular the actual contact graph includes
a clique of \(n+1\) labels. Formula (8) makes these slopes a unit
regular simplex spanning all \(n\) dimensions. Theorem A therefore
applies. This proves the open-set assertion of Theorem B.

One can also restrict the pressures at a hypothetical positive
maximum. If \(\mathcal J\) is the set of selected branches, then
every minimizing pressure vector there satisfies
\[
                    \lambda\in
            \operatorname{conv}\{\nabla F_{ij}(v):ij\in\mathcal J\}.
\]
Indeed the right derivative of the finite minimum along any
perturbation of mass derivative \(y\) is
\(\min_{ij\in\mathcal J}\nabla F_{ij}\cdot y\), and this cannot
exceed \(\lambda\cdot y\) by the same maximum test. Use (11)
and separation.

If exactly two branches are selected, the pressure must lie in the
**open** segment between the two gradients. They are distinct:
a pole of the same mass as a base label must have strictly smaller
offset. Otherwise the simplex comparison of §3.2 applies already
at \(\rho<0\), giving strictly larger mass. Exchanging the two tied
labels permutes the optimal offsets. If the pressure equaled one
gradient, take any field on which that branch has strictly smaller
first derivative. Along small positive times this branch is active
and the first derivatives agree, so the previous second-derivative
inequality holds for that branch's Laplacian. Reversing the field
gives the same inequality for mass derivatives in the opposite
open half-space. Now apply (11) off the separating hyperplane
and then use continuity of the quadratic forms to obtain the
same trace contradiction.

## References and limits

* [MN] E. Milman and J. Neeman,
  [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://annals.math.princeton.edu/2022/195-1/p02),
  *Annals of Mathematics* **195** (2022), 89–206. Numbering follows
  [arXiv:1805.10961v3](https://arxiv.org/pdf/1805.10961v3),
  especially [§6](https://arxiv.org/pdf/1805.10961v3#page=31),
  [§8](https://arxiv.org/pdf/1805.10961v3#page=45)
  and [§9](https://arxiv.org/pdf/1805.10961v3#page=52).
* [G] [A strict Gaussian multi-bubble profile drop from the plane to three dimensions][G],
  Theorem (1), used in §4.2. The two-dimensional strip argument
  there is the elementary single-baseline case of the same
  overlap method.
* [Nonflat Gaussian minimizers in three dimensions and failure of stability under products](https://github.com/blakestone-x/math/blob/5dd5a6a8f28382eca6797134b1c1ea4df0b0b75c/Square-Partitions/nonflat-gaussian-minimizers-in-three-dimensions-3436/theorem.md),
  §§2–4, for the related tetrahedral obstruction in three dimensions.
* E. Milman, [Multi-Bubble Isoperimetric Problems](https://arxiv.org/abs/2510.07078),
  especially the Gaussian question in §9(4).

[G]: https://github.com/blakestone-x/math/blob/cd04d82cb01196eb660d1eebad2578b63665110c/Square-Partitions/gaussian-profile-drop-two-to-three-3428/theorem.md

A literature screen on December 17, 2026 covered Gaussian
multi-bubbles, flat and stable partitions, bipyramids, Voronoi
diagrams and profile inequalities beyond the simplex range.
The canonical upper model here is not a proven general formula.
In particular (2) retains a continuum of tied-mass cases, and
Theorem A by itself says nothing about the existence of a flat
minimizer. No priority, formal verification or external peer
review is claimed.
