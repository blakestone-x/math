# The sharp contraction dimension of a mixed-radius Gosset configuration

## 1. Result

Let \(V\) be the 27 unit-edge Gosset \(2_{21}\) vertices centered
at zero in six dimensions. Add the vertices of a centered unit-edge
regular triangle in a perpendicular two-plane. A **contraction**
here is a labeled realization into a Euclidean space in which
every distance between distinct labels is at least one and no
distance has increased. It is nontrivial if some distance decreases.
Neither a center nor any vertex is required to remain fixed.

**Theorem A (sharp dimension).** The least affine dimension of
a nontrivial contraction of this 30-point set is **twelve**.
The lower bound is global, not restricted to small deformations;
the upper bound is attained even by arbitrarily small perturbations
in the larger space, starting from the original eight-dimensional
configuration. In fact the construction below is a general
method using \(k-1\) new coordinate directions for a set with \(k\)
suitable opposite pairs.

Use standard Gaussian probability, and count each interface of
a locally BV labeled partition once with Gaussian surface density.
An affine diagram is given by strict winning regions of scores
\(p_i\cdot x+b_i\); ties between distinct slopes have Gaussian
measure zero.

**Theorem B (mixed-shell obstruction).** Consider an affine
diagram with this slope set up to common translation and
orthogonal coordinates, and arbitrary intercepts giving every
label positive mass. Suppose every positive-area interface
has unit slope distance. In dimension **twelve** there is a
partition of strictly smaller perimeter with exactly the same
thirty masses. Thus this particular diagram cannot minimize
in any dimension at least twelve.

Theorem A is a sharp limitation on this metric comparison
method. It is **not** a perimeter lower bound: it does not
decide whether the diagram minimizes in dimensions eight through
eleven. Neither theorem asserts a general Gaussian profile drop
for arbitrary thirty-label minimizers. Both the triangle edges
and all triangle-to-Gosset distances are genuine unit distances
which the construction preserves; no inactivity assumption or
central separating hyperplane is used.

## 2. A general contraction

Suppose \(p_1,\ldots,p_q\) are distinct slopes of an affine diagram
in \(\mathbb R^d\) with all labels of positive Gaussian mass,
with **all** pair distances at least one and all positive-area
contacts at distance one. In some translated slope coordinates
they include the \(2k\) points
\[
       A_i^\pm=-a e\ \pm w_i,\qquad
       e\cdot w_i=0,\quad |e|=1,\quad
       w_i\cdot w_j=\tfrac12\delta_{ij},
                 \qquad k\ge2,\quad a>0.                          \tag{1}
\]
Set
\[
                \eta_i^\pm=\frac{e}{2a}\mp w_i .
\]
Assume every remaining slope \(p\) satisfies, for each signed
vertex in (1),
\[
     \eta_i^\pm\cdot p\ge0,\qquad
     |A_i^\pm-p|=1\quad\Longrightarrow\quad\eta_i^\pm\cdot p=0.   \tag{2}
\]

**Contraction lemma.** There is a strictly better partition with the same
masses in dimension \(d+k-1\).

### 2.1. Constructing the Gram matrix

Let \(r>0\) be small. With \(\lambda_1=\cdots=\lambda_{k-1}=1\)
and \(\lambda_k=z(r)>0\) to be chosen, replace
\[
             A_i^\pm\longmapsto
      A_i^\pm+r\lambda_i\eta_i^\pm+\sqrt r\,u_i(r) ,               \tag{3}
\]
where the same \(u_i(r)\in\mathbb R^{k-1}\) is used for both signs,
in new coordinates perpendicular to the old space. Keep all other
slopes fixed. Put \(c=1/(4a^2)\). Prescribe the Gram matrix \(H\)
of the \(u_i\) by
\[
 \begin{split}
 H_{ii}&=2\lambda_i-r(c+1/2)\lambda_i^2,\\
 H_{ij}&=(\lambda_i+\lambda_j)/2-r c\lambda_i\lambda_j
                                      \qquad(i\ne j).             \tag{4}
 \end{split}
\]
In fact \(A_i^\pm\cdot\eta_i^\pm=-1\), and for distinct axes the
corresponding products with either sign are \(-1/2\). The
\(\eta\)'s on distinct axes have product \(c\), and squared norm
\(c+1/2\). Thus (4) preserves each moved norm exactly and also
preserves all inner products across distinct axes.

At \(r=0\), the first \(k-1\) block is \(I+\mathbf1\mathbf1^T\).
It stays positive definite near zero. The last Schur complement
at \(r=0\) is
\[
                  2z-\frac{k-1}{4k}(1+z)^2 .
\]
This has a simple zero \(z_0>1\), since it vanishes exactly when
\(z+z^{-1}=8k/(k-1)-2>2\). The implicit function theorem supplies
a smooth \(z(r)\) near zero taking this value at zero and making
the Schur complement vanish identically. This makes \(H\) positive
semidefinite of rank \(k-1\). Realize the first block by a smooth
Cholesky factor and solve for the last vector by its products
with that basis; the zero Schur complement gives its required
norm. In particular \(u_k\) has strictly largest norm for small
\(r\). With \(t=\sqrt r\), (3) is smooth up to \(t=0\).

### 2.2. Monotonicity and a strict seam

The opposite distance on axis \(i\) becomes
\(\sqrt2(1-r\lambda_i)\). For each remaining slope \(p\) the
squared distance from a moved vertex is
\[
               |A_i^\pm-p|^2-2r\lambda_i\eta_i^\pm\cdot p.
\]
All other distances are fixed. Thus for small \(t>0\), since
\((r\lambda_i(r))'>0\) near zero, every changed distance has
strictly negative derivative in \(t\), and every distance remains
at least one by (2) and finiteness.

Keep the old intercepts for now, writing \(c_i(t)\) for all
the resulting slopes and \(d_{ij}(t)=|c_i(t)-c_j(t)|\).
Old strict winning persists on open sets for small \(t\).
Moreover the two opposite labels of axis \(k\) share a positive
Gaussian area at every sufficiently small \(t>0\). Choose old
coordinates to tie them, possible by their nonzero difference
along \(w_k\). In the extra coordinates take a sufficiently
large positive multiple of \(u_k(r)\). Both tied slopes then
strictly beat all others: \(|u_k|^2>u_k\cdot u_j\) for \(j\ne k\)
by strict largest norm, and the fixed slopes have zero extra
coordinates. An open patch in the tie plane results. There is
no uniform lower bound in \(t\) needed here.

### 2.3. Exact masses

For clarity we include the comparison [H, §3]. In the augmented
space let
\[
       \Psi(t,b)=\mathbb E\max_i(c_i(t)\cdot X+b_i)-b\cdot v ,
\]
with \(X\) standard Gaussian and \(v\) the prescribed masses.
At fixed original offsets \(b^0\) its derivative is
\[
    \partial_t\Psi(t,b^0)
           =\sum_{i<j} d_{ij}'(t)\, A_{ij}(t,b^0)<0,             \tag{5}
\]
where \(A_{ij}\) denotes Gaussian area of the respective maximizing
interface. Indeed differentiate the unique winner almost everywhere,
dominated by a constant times \(|X|\). Integrating \(X\) over each
polyhedral cell against its density gives the negative integral
of its outward unit normal with surface weight. Combining opposite
normals gives (5). Strictness follows from the axis-\(k\) seam and
its strict contraction. Continuity at zero gives strict decrease
from baseline.

At fixed \(t\), minimize \(\Psi\) over intercepts modulo constants.
In the gauge \(\max b_i=0\) it is at least
\((\min v_i)\max|b_i|\), by testing any score with zero intercept.
Thus a minimum exists. Differentiation in offsets has gradient
equal to the mass error, so a minimizing \(b(t)\) gives the
masses exactly. At these offsets Gaussian integration by parts
as above gives the perimeter identity
\[
      P(t)=\Psi(t,b(t))+
                 \sum_{i<j}(1-d_{ij}(t)) A_{ij}(t,b(t)).
\]
Here strict winning of every label precludes triple ties along
a whole hyperplane, since an intermediate score would never
win. All residual terms are nonpositive, and at \(t=0,b^0\)
they vanish by the unit-contact assumption. Consequently
\[
     P(t)\le\Psi(t,b(t))\le\Psi(t,b^0)
              <\Psi(0,b^0)=P(0).
\]
This proves the contraction lemma.

## 3. The twenty-seven plus three slopes

Let \(s=\sqrt{2/3}\). The unit-edge Gosset model has the
following form in six dimensions:
\[
    T=s e,\qquad A_i^\pm=-s e/2\ \pm w_i\quad(1\le i\le5),
    \qquad X_\sigma=s e/4+\tfrac12\sum_{i=1}^5\sigma_i w_i
\]
for sixteen distinct sign words \(\sigma\), with \(e,w_i\)
as in (1). We recall the coordinate identification to specify
the scale. In the Lorentz model [IMM, §1.11; H, §4.2] with six
positive directions \(e_1,\ldots,e_6\) and one negative \(e_7\),
the points before centering and scaling are
\[
 L_i=-e_i,\quad M_{ij}=e_i+e_j+e_7\ (i<j),\quad
 Q_i=\sum_{j\ne i,\ j\le6} e_j+2e_7 .
\]
Subtract \((1,1,1,1,1,1,3)/3\) and divide by \(\sqrt2\).
The points are in the Euclidean orthogonal complement of that
timelike vector. They have squared norm \(2/3\) and distinct
points have products \(1/6\) or \(-1/3\), hence distances one
or \(\sqrt2\). Take the normalized \(L_1\) for \(T\).
The ten points having product \(-1/3\) with \(T\) are the five
pairs \(M_{1j},Q_j,\ j\ge2\) in these normalized coordinates.
Each pair sums to \(-T\), and all products across different
pairs are \(1/6\), giving precisely the \(A_i^\pm\). Each remaining
point has product \(1/6\) with \(T\), and product \(1/6\) with
one point and \(-1/3\) with the other in each pair since the pair
sums to \(-T\). This gives the asserted \(X_\sigma\).

Use \(k=5,\ a=s/2\), so \(z_0=4+\sqrt{15}\).
Then \(\eta_i^\pm=e/s\mp w_i\) has product one with \(T\)
and product \(1/4\mp\sigma_i/4\) with \(X_\sigma\), zero
precisely for a unit contact with that signed vertex.
It has product zero with all three perpendicular triangle
vertices, each of squared norm \(1/3\), so all distances
between the two groups are one and preserved. The triangle
edges are also fixed. Thus all hypotheses hold and the new
dimension is \(8+5-1=12\), proving Theorem B and the upper bound in Theorem A.

If the original partition was a product in a larger dimension,
the comparison uses its effective eight-space, followed when
needed by extrusion of the better partition, which changes
neither masses nor perimeter. No conclusion about optimality of
this mixed diagram in dimensions eight through eleven follows
from Theorem B alone.

## 4. The converse dimension bound

### 4.1. Spherical reduction

The three triangle edges and all triangle-to-Gosset distances
are originally one, hence fixed. Translate the new triangle
center to zero. Each new Gosset point \(p_i\) is therefore
in the orthogonal complement of the new triangle plane, with
\(|p_i|^2=1-1/3=2/3\). We show that the **linear span** of these \(p_i\)
relative to that center has dimension at least ten if the change
is nontrivial. This is not a claim about their own affine span.
The two triangle directions then add two more dimensions to the
affine dimension of the whole set because the new center is in
the affine hull of the triangle.

Use the graph of **long** pairs on the 27 old vertices: an edge
here means distance \(\sqrt2\), not a unit pair. We recall its
coordinates for reproducibility. Take a unit vector \(e\), five
mutually orthogonal vectors \(w_i\) perpendicular to \(e\) with
\(|w_i|^2=1/2\), and \(s=\sqrt{2/3}\). The points are
\[
 T=s e,\qquad A_i^\pm=-s e/2\pm w_i,\qquad
 X_\sigma=s e/4+\tfrac12\sum_i\sigma_iw_i .
\]
Here the signs for the \(X\)'s can be taken as the sixteen
words of even parity. Indeed the Lorentz realization of
§3 from [IMM, §1.11] gives sixteen distinct
sign words; two must differ in two or four positions by their
distance one or \(\sqrt2\), so reverse one signed axis if needed.
Thus the graph has exactly these edges:

* \(T\) with every signed \(A_i^\pm\), and the five opposite
  \(A_i^+,A_i^-\) pairs;
* a signed \(A_i^\pm\) with an \(X_\sigma\) of opposite sign
  on axis \(i\);
* two \(X\)'s differing in four positions.

Denote by \(\Delta\) the new Gram matrix on these 27 labels
minus the old one. It is zero on the diagonal and off the graph;
on graph edges it lies in \([0,1/2]\) because the old product
was \(-1/3\) and the new distance lies in \([1,\sqrt2]\).
Call a graph edge strict if \(\Delta_{ij}>0\).

Every vertex has ten neighbors inducing a matching of five
edges. Each graph edge lies in exactly one triangle, called a
line below. Each vertex outside a line has exactly one neighbor
on it. These small incidence facts are verified directly by
the checker from the graph description. The five edges among
the neighbors of \(v\) will be called its opposite pairs.

### 4.2. Consequences of a missing dimension

Assume for contradiction that the new Gosset vectors span at
most nine dimensions. Fix \(v\) and write the new vectors on
its five opposite pairs as \(m_i+d_i,m_i-d_i\). The vectors
within each pair have the same norm, and all four products
between distinct pairs equal \(1/6\), since all those distances
are unit. Hence each \(d_i\) is perpendicular to all the \(m_j\)
and to all other \(d_j\), and each is nonzero by the minimum
distance. If \(\delta_i\) is the value of \(\Delta\) on pair
\(i\), the Gram matrix of the five midpoints is
\[
           \tfrac16\mathbf1\mathbf1^T+
                     \tfrac12\operatorname{diag}(\delta_i).
\]
It is positive definite if at least four \(\delta_i\)'s are
positive: a null vector would have sum zero and be supported on
at most one coordinate. Since the five perpendicular half-differences
already span five dimensions, this is impossible. We have:

1. At each \(v\), at most three opposite pairs are strict.

Two unchanged opposite pairs at \(v\) have the same midpoint
by this matrix. The corresponding sums of old vectors also
agree, since the three old points on a line sum to zero
(by their products and squared norms). Taking inner products
with any vertex, then subtracting the old identity, gives
\[
        \Delta_{wx}+\Delta_{wx'}=\Delta_{wy}+\Delta_{wy'}
\]
for the two unchanged pairs \(\{x,x'\},\{y,y'\}\). Consequently:

2. At \(w=v\), at least one of \(vx,vx'\) is strict if and only
   if at least one of \(vy,vy'\) is strict. For each of the
   sixteen vertices \(w\ne v\) not adjacent to \(v\), its unique
   graph edge to each pair has the same strictness status.

Finally, if all three edges of a line are unchanged, the new
sum of its three vectors is also zero. Taking inner products
with any vertex shows its \(\Delta\)-entries along that line
sum to zero, hence all vanish by nonnegativity. Therefore:

3. A line with three unchanged edges has no incident strict
   edge, including edges from its vertices to other vertices.

### 4.3. Exact finite exclusion

The accompanying file `verify.js` proves that the three conditions
just derived leave only the all-unchanged pattern. This is a
Boolean implication check; it does not solve a floating-point
embedding problem. There are 135 graph-edge variables. Positive
literal \(e\) asserts strictness and negative literal \(-e\)
asserts an unchanged edge.

* For (1) prohibit each four-subset of strict opposite pairs
  at each vertex. This uses \(27\cdot5=135\) clauses.
* For (2) take each vertex and each pair \(e,f\) of its opposite
  pairs. Each implication is guarded by the disjunction \(e\lor f\),
  so imposes a condition only if both are unchanged. At \(v\)
  require each true variable in one incident two-element list
  to imply the disjunction of the other list, in both directions
  (four clauses). At the sixteen external vertices impose a
  two-way implication between the indicated variables (32 more
  clauses). This gives \(27\cdot10\cdot36=9720\) clauses.
* For (3), on each of 45 lines use the three line variables
  disjoined with the negation of each external incident variable,
  giving \(45\cdot3\cdot8=1080\) clauses.

Every strict edge is an opposite pair at the third vertex of
its line. Thus a nonempty pattern has some vertex with one, two
or three strict opposite pairs. The checker certifies all
\(27(5+10+10)=675\) local choices by explicitly checking graph
automorphisms taking the vertex to \(T\) and its selected pairs
to the first \(m\) pairs there. It maps the ten neighbors in
pairs, trying the two orders on the first pair, and extends by
the adjacency of the remaining vertices to these ten. It checks
bijectivity and equality of **every** graph adjacency. This
suffices because all three conditions are invariant under graph
automorphisms.

The three representative searches set all five incident
opposite-pair variables at \(T\). Each node propagates clauses:
a clause with no true literal and one undecided forces that
literal; no true or undecided literal is a contradiction. Only
clauses with a newly false literal need to be visited, and
the code starts each child from the fully propagated parent.
An unclosed partial assignment branches on both signs of one
unset variable and restores the parent after each. The choice
of variable affects only the size of the tree. Reaching a full
assignment without contradiction raises an error. Recursion
depth is at most 135 branching steps, with no time or node cap.

Run `node verify.js` without dependencies. The replay gives:

| Strict pairs at \(T\) | Nodes | Contradictory leaves |
|---:|---:|---:|
| 1 | 28,741 | 14,371 |
| 2 | 42,949 | 21,475 |
| 3 | 50,001 | 25,001 |

All \(10,935\) clauses and 675 symmetry checks are confirmed.
The calculations use only small integers, Booleans and exhaustive
case splits. Thus all pair distances would be unchanged under
the nine-dimensional spherical assumption. This proves the lower
bound in Theorem A.

## Sources and limits

* [H] [Strict Gaussian multi-bubble profile drops in dimensions five and six](https://github.com/blakestone-x/math/blob/62f0d68e55756a74f181d5e8344a35a5e33deb98/Square-Partitions/gaussian-profile-drops-five-to-seven-3445/theorem.md),
  §§3 and 4.2, for the Gaussian comparison and normalization.
* [IMM] G. Italiano, B. Martelli and M. Migliorini,
  [Hyperbolic manifolds that fibre algebraically up to dimension 8](https://doi.org/10.1017/S1474748022000536),
  *Journal of the Institute of Mathematics of Jussieu* 23
  (2024), 609–646, especially §1.11 for the Gosset model.

For comparison, fixed-ambient spherical jamming in
[Cohn, Jiao, Kumar and Torquato](https://arxiv.org/abs/1102.5060)
and [Ma et al.](https://arxiv.org/abs/2612.21204) concerns local
rigidity under a lower distance constraint. Theorem A additionally
imposes nonexpansion of **every** distance, allows a change of
ambient dimension and rules out even distant realizations below
the threshold.

The finite exclusion in §4.3 is computer-assisted. The
December 17, 2026 literature check considered Gaussian
partitions beyond the simplex range, polytope rigidity, Gosset
coordinates and higher-dimensional polyhedral soap films. The
deformation concerns a distance comparison for affine Gaussian
scores, not a local nonminimality claim about a Euclidean cone.
No priority, formal verification or outside review is claimed.

