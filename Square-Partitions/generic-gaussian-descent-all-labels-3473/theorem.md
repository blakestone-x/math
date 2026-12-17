# Strict descent of Gaussian partition profiles for generic masses, without a label bound

## 1. Theorems

Let \(q\ge2\) be any finite number of labels, and put
\[
   \Delta_q^\circ=\{v\in(0,1)^q:\ \textstyle\sum_i v_i=1\}.
\]
Write \(I_n(v)\) for the minimum of half the sum of the Gaussian
perimeters of a labeled partition of \(\mathbb R^n\) with masses
\(v_i\) under standard Gaussian probability. Thus interfaces are
counted once. The competitors are arbitrary locally BV partitions,
not necessarily polyhedral. Flatness means zero second fundamental
form on the regular interfaces. A line factor, up to orthogonal
coordinates and null sets, means the partition is a product with
a line.

**Theorem A (simultaneous strict descent).** There is a set
\(E_q\subset\Delta_q^\circ\) which is a finite union of relatively
closed embedded \(C^1\) submanifolds, each of codimension at least
**twenty** in the mass simplex, such that for every \(v\notin E_q\)
\[
       I_1(v)>I_2(v)>\cdots>I_{q-1}(v)
             =I_q(v)=I_{q+1}(v)=\cdots .                           \tag{1}
\]
The decreasing part is vacuous for \(q=2\). One can take
\(E_q=\varnothing\) for \(q<28\). Outside \(E_q\), in every
dimension \(n\ge1\), the cell first moments of **every** minimizer
span exactly \(\min(n,q-1)\) dimensions.

**Theorem B (nonflatness).** There is a set
\(F_q\supset E_q\) of the same kind with codimension at least
**three**, such that for every \(v\notin F_q\) and every
\(3\le n\le q-3\), **every minimizing partition is nonflat**.
Its product with a Gaussian line is unstable, including for
smooth compactly supported variations. In the borderline case
\(q=n+2,\ n\ge3\), a flat minimizer outside \(F_q\), if one
exists, must have the slope diagram of two regular unit
\(n\)-simplices glued along a facet.

**Finiteness.** For any fixed positive masses, even exceptional
ones, and any dimension, there are at most finitely many flat
minimizing partitions up to orthogonal maps and null sets.

The exceptional sets are containers, not claims that equality
or a flat minimum occurs there. In particular (1) is an open
dense, full-measure result for arbitrary \(q\), not a resolution
for every mass vector. On each compact subset of the positive mass
simplex, the volumes of the \(r\)-neighborhoods of \(E_q\) and
\(F_q\) are respectively \(O(r^{20})\) and \(O(r^3)\).

The main ingredients are a finite rigidity reduction, the mass
map for fixed slopes, and the number of independent intercept
equations forced by coactivity. For Theorem A it is important to
count equations from actual faces even when the geometry supplies
larger configurations which are **not** faces. We use the geometric
arguments of [P] up to their sign configurations, without imposing
the label bound of its final comparison.

## 2. Rigid slope models

### 2.1. Geometry of a flat minimizer

We recall the reduction, spelling out which parts do not require
an optimal product. A minimizer exists by local BV compactness
and Gaussian tightness and is stationary, regular and stable
as in [MN, §§4–5 and Appendix A]. In dimension \(n\ge2\), if
it is flat, it has connected convex polyhedral open cells. Here
the implication **from** flatness uses [MN, §§8.4–8.6], not
a claim of flatness from [MN, Theorem 8.2] outside its range.
In §8.4, splitting a disconnected label and duplicating its
multiplier would allow a negative second variation with zero
first mass variation for the original labels. The argument uses
flatness, stationarity, regularity and stability, without a bound
on \(q\). Convexity follows by [MN, Proposition 8.7]: local
convexity at regular and triple points suffices, since the
remaining set has zero \(\mathcal H^{n-2}\) measure. The finitely
many other labels give at most \(q-1\) supporting interface
planes per cell.

As in [D, §§2–3], [T, §§2–3] and [H, §2], the cells are the
strict winning regions of affine scores, up to null sets:
\[
  f_i(x)=a_i\cdot x+b_i,\qquad
  \Omega_i=\{x:f_i(x)>f_j(x)\ \text{for all }j\ne i\}.             \tag{2}
\]
Indeed across a facet from label \(i\) to label \(j\) prescribe
the affine jump zero on the plane with gradient the unit normal
towards \(j\). Its cyclic sum at each triple vanishes by the
120-degree law. The jumps are path independent: span a generic
polygonal loop by a piecewise linear disk transverse to the
codimension-one and -two strata and disjoint from strata of
codimension at least three. In the disk, reversal and the triple
cycles give zero total jump. Such general position is available
since the cell complex is polyhedral and finite. Connected cells
then give one affine piece per label. The continuous potential
is convex since its directional derivative jumps upwards at
each crossing of a generic segment. Thus it is the maximum of
its affine pieces. Slopes for different cells are distinct by
the strict increase along a generic segment between interiors.
A tie on an interior point with a different supporting plane
is impossible. Conversely a strict winning region cannot meet a
different open cell or a boundary point shared by incident cells.
At any co-maximizer point, moving towards a strict winner of one
of the active labels gives strict winning by that label along
the open segment; thus active labels describe actual incidence.

Remove a common slope and trivial factors. More precisely work in
the span of all differences \(a_i-a_j\), of dimension \(d\),
where \(1\le d\le\min(n,q-1)\). We call this the effective slope
dimension. The convex hulls of simultaneous maximizing slopes
\[
       K_x=\operatorname{conv}\{a_i:f_i(x)=\max_j f_j(x)\}
\]
give a finite face-to-face subdivision \(\mathcal S\) of the
convex body \(Q=\operatorname{conv}\{a_i\}\subset\mathbb R^d\).
This is projection of the upper faces of the hull of \((a_i,b_i)\).
It includes the single-full-cell case where the lifts are on
one affine graph. Otherwise each top point of a vertical fiber is
on an upper facet, since in the absence of any active inequality
with positive last coefficient it could be raised. Intersections
project to common faces by uniqueness of top height. Subfaces
of an upper facet are exposed as upper faces by small tilts of
its normal. Strict winning gives precisely the \(q\) labeled
subdivision vertices, possibly including points inside \(Q\).
We include full cells as faces.

A face of dimension \(j\) has an exact active-set stratum of
codimension \(j\), by the affine equalities and strict remaining
tests. This is also the codimension before removing the trivial
factors. Thus edges are precisely the positive-area contacts and
have length one. **All two- and three-faces are regular unit
simplices**: by [MN, Theorem 5.1 and §5.1] the exceptional stratum
has dimension at most \(n-4\). Away from it, at any triple or
tetrahedral model all incident labels are pairwise in contact.
The sectors have distinct labels since every pair shares a
regular patch. Accordingly, on a stratum of codimension two
or three we obtain pairwise unit distances between its active
slopes, hence a regular simplex. This step does not exclude any
exceptional geometry at higher codimension.

For completeness, on the line the positive labels of a minimizer
occupy consecutive intervals, one each. Indeed pass to the
Gaussian distribution coordinate \(s\in(0,1)\). The boundary
cost at \(s\) is \(J(s)=\varphi(\Phi^{-1}(s))\), where
\(\varphi,\Phi\) are the standard normal density and distribution.
Here \(J''=-1/J<0\). Boundaries are locally finite by one-dimensional
BV. If a label occurs twice, translate all boundaries between
two of its intervals by the same sufficiently small signed
increment, including the exit from the first and the entrance
into the second. All masses are unchanged, whereas the affected
cost is strictly concave in the increment, impossible at a
minimum. The finite orders of the intervals now give finiteness
directly. They also admit (2) with successive unit slope jumps.

### 2.2. Finite list, not just rigidity of one model

For fixed \(q\), the slope configurations just described form
a finite list modulo common translation and orthogonal maps,
even when \(n\) varies. There are only finitely many choices of
\(d\le q-1\) and labeled face data: one records subsets of the
\(q\) labels for each actual upper face, with incidence, including
all nonsimplicial faces, coplanarities defining the faces, and
the full cells. One can record the entire face lattice of the
lift with the upper faces marked as well; no genericity of the
lift or triangulation of a nonsimplicial face is needed.

Fix one realizable subdivision type. Each full cell as a convex
\(d\)-polytope is determined up to labeled isometry. For \(d=1,2\)
this follows from unit edges and, in dimension two, the triangle
property. For \(d\ge3\) apply Cauchy–Alexandrov rigidity in the
form [W, Theorem B.1]: the face-lattice identification is an
isometry on each two-face because these are unit triangles, so
extends to an isometry of the cell. This uses the **whole face
lattice**, not an assertion of rigidity from a graph alone.

The full-cell graph across common facets is connected by generic
segments through the interior of \(Q\). After fixing the placement
of one full cell, a neighbor is determined: the common labeled
facet spans a hyperplane, and of the two placements differing by
reflection in it only the one on the opposite side is possible.
Propagation gives at most one configuration per type modulo
isometry. This fixes slopes, **not** the heights \(b_i\).

## 3. Intercept constraints and their images in mass space

Fix one of the labeled slope models in \(\mathbb R^d\). Its
orientation and common translation in slope space do not affect
masses. Gauge away only the common additive constant in \(b\),
using the space \(H=\{b:\sum_i b_i=0\}\). Put \(U\subset H\)
equal to the offsets for which every score wins strictly somewhere.
This nonempty set is open and convex: interpolate strict witnesses
for each label separately. Write
\[
                 M_a:U\longrightarrow\Delta_q^\circ,\qquad
                 M_a(b)_i=\gamma_d(\Omega_i).
\]

**Mass chart.** \(M_a\) is a \(C^1\) diffeomorphism onto the
whole open simplex. For clarity this allows arbitrary changes
of subdivision away from the chosen offsets. With \(A_{ij}(b)\)
the Gaussian area of the maximizing tie between \(i,j\)
(zero for no facet), its derivative is
\[
       (D M_a(b)h)_i=\sum_{j\ne i}
           \frac{A_{ij}(b)}{|a_i-a_j|}(h_i-h_j).                  \tag{3}
\]
As in [N, §5.1], telescope the winning inequalities one at
a time, integrating over the slab swept by a moving equality
plane. Other tests converge on that plane off a null set:
three scores cannot coincide along the whole plane, since then
the score of intermediate slope would be a convex combination
of the other two everywhere and could not win strictly.
In normal slices the slab width is linear in the offset change;
the tangential Gaussian gives an integrable bound. This proves
(3) and, by the same domination for translated planes, its
continuity. The argument also works for arbitrary \(b\in U\)
where no regularity of the resulting partition is assumed.
The contact graph is connected by generic segments, so (3)
is positive definite on \(H\). Integrating on segments in \(U\)
gives injectivity; the inverse function theorem gives an open
image and a \(C^1\) local inverse.

The image is also relatively closed. For masses bounded below
by \(\varepsilon>0\), each pair satisfies
\[
                |b_i-b_j|
             \le |a_i-a_j|\Phi^{-1}(1-\varepsilon)
\]
by comparing both winning probabilities with the respective
half-space probabilities. Thus the gauged offsets are bounded.
The mass map defined by the same inequalities is continuous
on all of \(H\), since all slopes are distinct and ties are null.
Any subsequential limit with all masses positive belongs to
\(U\). This proves the assertion by connectedness. In particular
one mass vector selects at most one offset in a given slope model;
together with §2.2 this proves the finiteness assertion. No
translation of the partition in physical space has been factored
out.

For a labeled type in §2.2 define the linear space
\[
 \mathcal L=\left\{ b\in\mathbb R^q:
  \ \sum_{i\in K}\lambda_i b_i=0
  \ \text{whenever }K\in\mathcal S,\ 
      \sum_{i\in K}\lambda_i=0,\quad
      \sum_{i\in K}\lambda_i a_i=0\right\},                       \tag{4}
\]
where \(i\in K\) ranges over the vertex labels of \(K\).
These are necessary constraints: the intercept values on a face
are affine in its slopes, by evaluating at a simultaneous winner
point. Thus **all** affine dependencies of the vertices of an
actual face are used, whether or not they involve edges. Write
\(R\) for the rank of (4), i.e. its codimension in \(\mathbb R^q\).
For instance \(s\) vertices on one face with affine span of
dimension \(r\) give \(R\ge s-r-1\).

Since \(\mathcal L\) contains all vectors \(b_i=c+y\cdot a_i\),
\[
    \dim(\mathcal L\cap H)=q-1-R\ge d.
\]
In particular all \(d\) dimensions of physical translation
have been retained. The relatively closed embedded submanifold
\[
                     M_a(U\cap\mathcal L)                         \tag{5}
\]
in \(\Delta_q^\circ\) has codimension exactly \(R\). We do not
require its points to realize the same type; ignoring other
incidence conditions only enlarges the container.

Define \(E_q\) to be the union of (5) for all the finitely many
types from §2 with \(R\ge20\), and \(F_q\) the analogous union
for \(R\ge3\). In defining \(E_q\) take only \(d\ge7\), so
\(q\ge1+20+7=28\); in particular no negative-dimensional parameter
space is intended for \(q<21\). Both sets are relatively closed.
They have the stated neighborhood bounds: on a compact subset
of the simplex take a slightly larger compact neighborhood
inside it. Each inverse image there is bounded by the half-space
estimate. The mass map is Lipschitz even in the full gauged
space by a union bound over Gaussian slabs for all pairs.
Cover a bounded piece of a \((q-1-R)\)-plane with
\(O(r^{-(q-1-R)})\) balls of radius \(r\). Their images enlarged
by \(r\) have total \((q-1)\)-volume \(O(r^R)\), as asserted.

## 4. What a rank of at most two permits

First consider a flat minimizer of effective slope dimension
\(d\ge3\) without assuming it stays minimizing under products.
We prove that if \(R\le2\) the subdivision is either a single
regular simplex or two regular simplices sharing a facet
(with a possible unsplit bipyramid as one full cell).

If a nonsimplicial face exists, let \(k\ge4\) be the least
dimension of one. Every \(k\)-face has regular unit simplex
facets. It has at most \(k+3\) vertices by (4). In dimension
four the regular-tetrahedron facet theorem [B4; D, §6] leaves
only the regular four-simplex and the bipyramid formed by
two regular four-simplices. Indeed the regular crosspolytope
has eight vertices, the 600-cell has 120, and the icosahedral
bipyramid has fourteen. In dimensions \(k\ge5\) the regular
simplex facet theorem [B] likewise leaves only a regular
simplex or two such simplices in a bipyramid, since a
crosspolytope has \(2k>k+3\) vertices.

Such a bipyramid cannot be a proper face. Here are details of
the equator argument [H, §4.1] in this particular range, including
\(k=4\). In any containing \((k+1)\)-face, at a ridge of the
bipyramid on its equator the incident facet sectors sum to
strictly less than \(2\pi\): the normal three-section is a
pointed convex cone, whose spherical polygon has perimeter
strictly less than \(2\pi\) by polarity. The sectors are
\(\alpha=\arccos(1/k)\) or \(2\alpha\), with the bipyramid
contributing \(2\alpha\). Since \(5\alpha>2\pi\) for \(k\ge4\)
and at least three sectors are present, the remaining ones
are precisely two single \(\alpha\)'s. They meet on a common
simplex ridge.

Write the base vertices of the bipyramid as \(u_1,\ldots,u_k\)
centered at zero, of radius \(\rho\), and the apices as
\(\pm h e\) with \(h^2=1-\rho^2\) and \(e\) unit normal to the base.
Take the equatorial ridge opposite \(u_1\). The common ridge of
the two other sectors adds to it a vertex \(z\) unit from
\(u_2,\ldots,u_k\) and both apices: each single sector is in
one regular simplex, even in a bipyramid. The apex equations
give \(|z|=\rho\); its inner products with \(u_2,\ldots,u_k\)
are those of \(u_1\). Hence its base projection is \(u_1\),
using all the norm. But the whole base so obtained is not a
boundary ridge of the bipyramid. This contradiction leaves
\(k=d\) if there is a nonsimplicial face.

Split any full bipyramid into its two halves; this is face-to-face
since all its boundary facets remain unchanged. We have a
triangulation into regular unit \(d\)-simplices. The angle at
a ridge is \(\alpha_d=\arccos(1/d)\). No interior ridge is
possible: for \(d=3\) we have
\(\pi/3<\alpha_3<2\pi/5\), and for \(d\ge4\) we have
\(2\pi/5<\alpha_d<\pi/2\), so no integer multiple gives
\(2\pi\). A boundary ridge has room for at most two sectors
since \(3\alpha_d>\pi\). If one simplex had two distinct
neighbors their shared facets with it would meet in a ridge
with at least three sectors. Connectivity therefore gives
at most two full simplices, as claimed.

In particular when \(q\ge d+3\) a flat minimizer in effective
dimension \(d\ge3\) requires \(R\ge3\). The argument also
gives the asserted two-simplex form for \(q=d+2\) and
\(R\le2\). The full effective dimension for the applications
outside \(F_q\) will follow from strict descent.

## 5. An optimal extrusion forces at least twenty equations

Suppose \(q\ge n+2\) and \(I_{n+1}=I_n\) at \(v\). Strict
descent in dimensions \(1,\ldots,6\) is available from [N, §1]
and [G, T, D, H]. Thus \(n\ge7\). A minimizer extruded by a line
is minimizing. It is flat by [MN, Proposition 8.4] for a
dimension-deficient Gaussian-stable regular partition, so the
original minimizer is flat. Its effective slope dimension
satisfies \(7\le d\le n\), since otherwise the same cost
is obtained in dimension six, contrary to \(I_6>I_7\ge I_n\).
In this reduction the effective diagram and its product with
a line are both minimizing by monotonicity of the profiles.

We use [N, §2], whose reduction explicitly assumes only
\(n\ge7,\ q\ge n+2\) and hypothetical equality, **before**
its extra comparison bound. All subdivision faces through
dimension four are regular simplices, by the optimal-product
four-face lemma [H, §2]. There is at least one regular
crosspolytope face of dimension at least five. Call any such
face a cross. We prove
\[
                                  R\ge20.                           \tag{6}
\]

Here and below references to the sign geometry of [P] are to
its Euclidean deductions, not to its final dimension-limited
marked-pair comparison. We give the precise alternative and the
count. An elementary face means a regular simplex, a bipyramid
of two regular simplices, or a join
\[
  \{\pm v_1,\ldots,\pm v_f\}\ \cup\
  \{v_{f+1},\ldots,v_l\},\qquad
        v_i\perp v_j\ (i\ne j),\quad |v_i|^2=1/2,\quad 5\le f\le l
\]
up to rigid motion, listing the vertices. A join has exactly
one cross, on the first \(f\) axes. The other vertices are
apexes. Its lateral facets select one sign on each of the
first \(f\) axes and all apexes. Its remaining facets drop one
apex.

### 5.1. A first nonelementary face

Suppose \(L\) is a nonelementary face of least dimension
\(l+1\). Then \(l\ge5\): all four-faces are regular simplices,
and [B] gives the dimension-five case. Every facet of \(L\)
is elementary, none a bipyramid by the sector argument
[P, §4.1]. There is at least one join facet by [B]. Unless
some join facet has another join across a lateral ridge,
the common extra vertex and apex-dropping completion argument
at the end of [P, §5.4] makes \(L\) a join. Hence the lateral
adjacency occurs.

Apply [P, §§5.1–5.4] to a join facet of maximal cross dimension
among those with this adjacency. To specify the cutoff in that
proof: the neighboring-sign sector argument, the no-omission
argument and propagation by two flips yield [P, (3)], and for
\(f=5\) the rebase in §5.4 gives [P, (4)]. We stop **before**
the marked comparison. These steps use only the listed facets
of \(L\), convexity and their unit metrics. In coordinates
centered at the first cross they supply on this one face \(L\)
the following distinct vertices:
\[
  \pm v_i\ (1\le i\le f),\qquad
  X_\tau=\tfrac12\sum_{i=1}^f\tau_i v_i+B,\qquad
       B\perp v_i,\quad |B|^2=(8-f)/8,                            \tag{7}
\]
for all words \(\tau\in\{\pm1\}^f\) in one parity class
(parity of the number of minus signs). For \(f=5\) there is
also \(2B\). Indeed the signed vertices and the \(X\)'s have
different norms \(1/\sqrt2,1\); the additional point for \(f=5\)
has squared norm \(3/2\).

The vertices in (7), with this additional point when applicable,
have affine span of dimension at most \(f+1\). When \(f=5\)
there are \(10+16+1=27\) vertices, hence at least \(27-6-1=20\)
equations in (4). For \(f\ge6\) there are \(2f+2^{f-1}\),
giving at least \(f+2^{f-1}-2>20\) equations. This proves (6)
in this branch. We used actual coactivity of \(L\), not an
assumption that the indicated subset separately forms a face.

### 5.2. Only elementary faces

Now suppose all faces are elementary. Split full bipyramids
as in [P, §6]; this adds no new vertices, edges or crosses
and leaves all joins unchanged. A full join exists since a
cross exists. Some full join has an internal lateral facet.
Otherwise [P, §6.4] gives a common cross for all full cells,
with every slope at distance \(1/\sqrt2\) from its center.
All are then extreme points of \(Q\), and its edges are
unsubdivided and unit. Since \(q\ge n+2>d+1\), the cospherical
fold [H, §3] strictly improves the diagram in one extra dimension.
That argument has no label bound.

Use [P, §§6.1–6.3] through the parity construction, again
stopping before the marked comparison. For precision the geometric
facts used here are these:

* Around a lateral sign flip the interior angle equation
  [P, (9)] forces \(d=8\). In the star of its actual cross
  \(F\), the transverse joins are orthants with all sign
  combinations on the variable apex axes and just one sign on
  the remaining fixed axes. The actual signed axes of \(F\)
  and the variable ones give \(5\le k\le8\) signed axes with
  vertices \(\pm v_i\) centered at zero. This extended cross
  **need not be a face**.
* Among the lateral facets indexed by the \(k\) signs, the
  outside neighbors are joins on one parity class of words
  \(\sigma\), simplices on the other. The outside joins have
  the same fixed apexes \(D\) as the initial star. Their
  extended crosses pair
  \[
                \sigma_i v_i,\qquad X_{\sigma^i},\qquad
                1\le i\le k,                                    \tag{8}
  \]
  where \(\sigma^i\) flips sign \(i\), and (7) is used with
  \(f=k,\ B=\tfrac12\sum_{u\in D}u\). In fact [P, (10)] gives
  the center \(\sum_i\sigma_i v_i/4+B/2\), yielding (8).
  In each such outside join its **actual** cross consists
  of these pairs on a subset \(T_\sigma\) of at least five
  indices. Indeed the signed vertices of the actual cross on
  the common lateral facet are among the nonfixed vertices
  by [P, §6.2], and reflection in this center gives their
  actual opposites.
* If \(k=5\) all five pairs are actual. The further cross
  \(J\) of [P, (4), §6.3] is also actual. Its vertices are
  one of the original signed vertices with opposite \(2B\)
  and four pairs of \(X\)'s.

Only the actual crosses in this list are used to infer
intercept equations. In particular these are faces of the
original subdivision: splitting the full bipyramids has not
introduced any of them.

For each word \(\sigma\) on the join side, the equal
midpoints of its actual opposite pairs give the equations
\[
           b_{\sigma_i v_i}+b_{X_{\sigma^i}}
            = b_{\sigma_j v_j}+b_{X_{\sigma^j}}
                   \qquad(i,j\in T_\sigma),                     \tag{9}
\]
where a slope in a subscript denotes its label. Project the
equation rows onto the \(X\)-coordinates. There we have the
edge differences for a graph joining, for each \(\sigma\),
all the words \(\sigma^i,\ i\in T_\sigma\), to one another.
If \(N\) words occur and these nonisolated words form \(c\)
components, the projected rank is \(N-c\), as seen on a
spanning forest.

For \(k\ge6\), there are \(2^{k-1}\) lists of at least
five words each, and any word occurs in at most \(k\) lists.
Every component contains at least five words. Hence
\[
          R\ge N-c\ge\tfrac45N\ge
                  \frac{4\cdot2^{k-1}}{k}>20 .
\]
This does not require identical subsets \(T_\sigma\).

For \(k=5\) the graph on all sixteen \(X\)'s is connected:
every two-sign flip is an edge and such flips connect a
parity class. So (9) supplies at least fifteen independent
rows even after projection. The four independent pair-sum
equations of the original actual five-cross \(F\) project
to zero there. The further cross \(J\) supplies another
equation with nonzero coefficient on \(b_{2B}\), absent
from all those rows. The total is at least \(15+4+1=20\).
This proves (6) in all cases.

## 6. Conclusions

By §5 any equality \(I_{n+1}=I_n\) for \(q\ge n+2\) belongs to
\(E_q\), the same set for all these dimensions. Monotonicity
by products and the simplicial minimizing partitions of [MN]
when \(q\le n+1\) give (1). The cell first moments are
\(\int_{\Omega_i}x\,d\gamma_n(x)\); their negatives are the
rows of the translation mass derivative. For minimizers the
rank equals the effective dimension [MN, Lemmas 4.14 and 4.16,
Corollaries 4.15 and A.3]. Thus a rank below
\(\min(n,q-1)\) would realize the same minimum in a dimension
strictly below \(\min(n,q-1)\), contradicting (1); the rank
cannot be larger since the vectors sum to zero. On the line
one can also see rank one immediately from the first, half-line
cell, which has nonzero first moment. This proves Theorem A.

Outside \(F_q\supset E_q\), a flat minimizer with
\(3\le n\le q-2\) therefore has \(d=n\) in (2): a lower slope
dimension would give a line factor. Its rank \(R\) in (4) is
at most two. Section 4 now requires \(q\le n+2\) and gives the
two-simplex description at equality. Thus for \(3\le n\le q-3\)
every minimizer is nonflat.

For the instability assertion, the compact variation argument
[T, §6] works for a base of any dimension in question. We recall the details to avoid assuming stability passes
to products. For a stationary regular nonflat Gaussian minimizer
\(\Omega\), [MN, Lemma 8.3 and Proposition 7.1] give a smooth
compactly supported base field \(X\) with
\[
 Q_\Omega(X)+N(X)<0,\qquad
 N(X)=\sum_{i<j}\int_{\Sigma_{ij}}
       (X\cdot n_{ij})^2\,w_n\,d\mathcal H^{n-1}.
\]
Here \(Q_\Omega=\delta^2 A-\lambda\cdot\delta^2 V\) is the
stationary index form for perimeter \(A\), masses \(V\) and
multipliers \(\lambda\), \(w_n\) the standard Gaussian density,
and \(\Sigma_{ij},n_{ij}\) the regular interfaces and unit normals.
This sum is precisely the form called \(R(X)\) in [MN, §8],
by the Gaussian potential Hessian and [MN, Theorem 6.2].

The product is stationary with the same multipliers: integrate
the base first variations and use the vanishing integral of
\(\partial_s h-sh\) for the vertical component \(h\) against
\(d\gamma_1(s)\). Choose \(f\in C_c^\infty(\mathbb R)\) odd,
\(\int f^2\,d\gamma_1=1\), with \(\int(f')^2\,d\gamma_1\)
arbitrarily close to one by even cutoffs of \(s\) and normalization.
Then \(Y(x,s)=(f(s)X(x),0)\) has zero first variation of every
mass, and
\[
 Q_{\Omega\times\mathbb R}(Y)=Q_\Omega(X)
                           +N(X)\int(f')^2\,d\gamma_1<0
\]
for a suitable cutoff. Indeed if \(T_t\) denotes the flow of \(X\)
the product flow is \((T_{tf(s)}(x),s)\). In its area formula
the extra vertical tangent vector contributes the factor
\(\sqrt{1+t^2(f'(s))^2(X\cdot n_{\rm moved})^2}\), with the
field and base normal evaluated on the moved interface, by
orthogonal projection off its tangent space. Differentiating
twice gives the additional term shown. The exceptional sets
do not contribute to interface area before or after a smooth
flow, and compact support gives differentiation under the
integrals. This proves Theorem B.

## Sources and scope

* [MN] E. Milman and J. Neeman,
  [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://annals.math.princeton.edu/2022/195-1/p02),
  *Annals of Mathematics* 195 (2022), 89–206. Numbering as in
  [arXiv:1805.10961v3](https://arxiv.org/pdf/1805.10961v3).
* [W] M. Winter,
  [Rigidity, Tensegrity, and Reconstruction of Polytopes Under Metric Constraints](https://doi.org/10.1093/imrn/rnad298),
  *International Mathematics Research Notices* 2024, 7721–7747,
  Appendix B, Theorem B.1, stating the Cauchy–Alexandrov
  theorem with isometric two-faces; see also the
  [published version, p. 23 of the PDF](https://wrap.warwick.ac.uk/id/eprint/182244/1/WRAP-rigidity-tensegrity-reconstruction-polytopes-under-metric-constraints-Winter-2023.pdf#page=23).
* [B4] G. Blind and R. Blind,
  [Die konvexen Polytope im ℝ⁴, bei denen alle Facetten reguläre Tetraeder sind](https://doi.org/10.1007/BF01476586),
  *Monatshefte für Mathematik* 89 (1980), 87–93.
* [B] R. Blind,
  [Konvexe Polytope mit kongruenten regulären (n−1)-Seiten im ℝⁿ](https://doi.org/10.5169/seals-41577),
  *Commentarii Mathematici Helvetici* 54 (1979), 304–308.
* [G] [A strict Gaussian multi-bubble profile drop from the plane to three dimensions](https://github.com/blakestone-x/math/blob/cd04d82cb01196eb660d1eebad2578b63665110c/Square-Partitions/gaussian-profile-drop-two-to-three-3428/theorem.md).
* [T] [Nonflat Gaussian minimizers in three dimensions and failure of stability under products](https://github.com/blakestone-x/math/blob/5dd5a6a8f28382eca6797134b1c1ea4df0b0b75c/Square-Partitions/nonflat-gaussian-minimizers-in-three-dimensions-3436/theorem.md).
* [D] [A strict Gaussian multi-bubble profile drop from four dimensions to five](https://github.com/blakestone-x/math/blob/8ff2e94b6eaf116d74cf76bf682ff7db2e502055/Square-Partitions/gaussian-profile-drop-four-to-five-3437/theorem.md).
* [H] [Strict Gaussian multi-bubble profile drops in dimensions five and six](https://github.com/blakestone-x/math/blob/62f0d68e55756a74f181d5e8344a35a5e33deb98/Square-Partitions/gaussian-profile-drops-five-to-seven-3445/theorem.md).
* [N] [A near-simplex strict dimension theorem for Gaussian multi-bubbles](https://github.com/blakestone-x/math/blob/94122fb89f46c03ea83d8e62b8731b8681af8034/Square-Partitions/gaussian-near-simplex-dimension-theorem-3447/theorem.md).
* [P] [A parity-star obstruction for Gaussian multi-bubbles: twelve labels beyond the dimension](https://github.com/blakestone-x/math/blob/621991fb8196e9902ee2566dad3cb1241825fbcb/Square-Partitions/gaussian-parity-star-twelve-beyond-dimension-3457/theorem.md).

The December 17, 2026 literature check included [MN, §12.3],
E. Milman's [ICM survey, §9](https://arxiv.org/pdf/2510.07078v2#page=21),
dimension deficiency and Gaussian profiles beyond the simplex
regime, and rigidity from metric face data. The fixed-dimensional
negative answer to universal flatness in [T] precedes the generic
higher-dimensional statement here. The result does not settle
planar flatness, characterize all stable partitions, or determine
the exceptional optimizers. It makes no claim of priority,
external peer review or formal verification.
