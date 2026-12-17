# A parity-star obstruction for Gaussian multi-bubbles: twelve labels beyond the dimension

## 1. The result and the obstruction to be excluded

For a positive labeled mass vector \(v=(v_1,\ldots,v_q)\) of
sum one, let \(I_n(v)\) be the minimum Gaussian perimeter of a
partition of standard Gaussian space \(\mathbb R^n\) with those
masses, counting each common interface once with the Gaussian
probability density. The admissible class is the usual one of
locally BV partitions, not only affine diagrams.

**Theorem.** For every \(n\ge1\) and every such \(v\),
\[
                 n+2\le q\le n+12
             \quad\Longrightarrow\quad I_{n+1}(v)<I_n(v).         \tag{1}
\]
The extension here is \(n+7\le q\le n+12\), beyond [N].
There is no claim about unrestricted \(q-n\) or about the
shapes of the minimizers.

We recall precisely the reduction used from [N, §§1–3] and
[H, §§2–6]. For \(n\le6\) strictness for all \(q\ge n+2\)
is already available there, including the line case in [N, §1].
Suppose \(n\ge7,\ n+7\le q\le n+12\) and equality of the two profiles
holds. A minimizer extruded by a line is minimizing. By the
dimension-deficient flatness result of [MN, Proposition 8.4]
and the preceding reductions, it is the product of an optimal
affine diagram of effective dimension \(7\le d\le n\) with
trivial directions. Write its scores as
\[
 f_i(x)=a_i\cdot x+b_i,\qquad Q=\operatorname{conv}\{a_i\}
                         \subset\mathbb R^d .
\]
The convex hulls of the maximizing slopes give a finite
face-to-face subdivision of \(Q\), whose vertices are the
distinct \(a_i\). Its edges are precisely the contacts and
have length one. All faces of dimensions at most four are
regular simplices. Here faces of the subdivision include full
cells. There is at least one face that is a regular
crosspolytope of dimension \(k\ge5\) by [N, §2]. This includes
the possible eight-dimensional alternative of [H, §6].
Call such a face a **cross**; its vertices are \(k\) pairs
of opposites at distance \(\sqrt2\), with all other distances
one.

The dimension constraint is the main obstacle to a comparison
based on many extra score directions. We extract a family of
large crosses indexed by signs of a given parity, either within
one cell or in a star of full cells. This supplies ten independent
shared affine relations for our comparison, enough to fit in
dimension \(n+1\).

## 2. The marked-pair comparison

Choose disjoint pairs of labels, their slopes in each pair at
distance \(\sqrt2\). Group the pairs into classes so that the
pairs in a class have a common midpoint. Write \(h_j\) for their
numbers by class. As in [N, §§3–5], place each pair at
\(\pm e_i/\sqrt2\) on its own coordinate axis and each remaining
label at one positive such vector on its own axis. Denote these
targets by \(u_i\). The slopes
\[
                   (\sqrt{1-t^2}\,a_i,t u_i)
\]
have affine dimension at most
\(q-1-\sum_j(h_j-1)\), since identifying the pair sums within
each class gives shared, independent affine relations. We do
not require the original class centers to agree. Thus
\[
                          \sum_j(h_j-1)\ge10                       \tag{2}
\]
suffices for dimension at most \(n+1\). As usual one subtracts
a common slope and removes trivial Gaussian factors.

Call a face matching when all its labeled distances agree with
the target distances. We will arrange (2) so that:

1. Some face mismatches.
2. Every changed pair in a least-dimensional mismatching face
   has old distance strictly greater than one, and target
   distance one.

Under these conditions there is a strict improvement. Indeed,
if \(m\) is the least mismatch dimension, the two endpoints
of a changed pair there are on different target axes. Setting
their target scores near one makes any marked opposites score
near minus one; the remaining axes can score near zero. This
gives the bounded open set of Gaussian variables needed to open
the seam in [N, §5.3] (the comparison needs a strict margin,
not any particular lower score). On a compact patch of the
codimension-\(m\) tie, scaling normal directions by \(t\)
gives area at least \(c t^{m-1}\), even after the \(o(t)\)
intercept adjustment fixing masses exactly. By [N, §5.1–5.2],
the contact Laplacian is invertible modulo constants and
the intercept-optimized maximum-score functional increases
from baseline by at most \(O(t^{m+1})\). Indeed changed seams
have old ties of codimension at least \(m\) or empty, with
areas \(O(t^{m-1})\) or smaller, and the interpolated distances
have derivatives \(O(t)\). For those with old distance below
one the codimension is at least \(m+1\) or the tie is empty,
so their total positive perimeter residual is \(O(t^m)\).
The opened long pair gives a negative residual of order
\(t^{m-1}\). This is the strict comparison of [N, (4)–(8)].
In particular no assumption of global old pair separation
is necessary.

## 3. A Euclidean configuration supplying the marks

Here is the geometric pattern we will force. Let \(5\le f\le8\).
Start with a cross \(F\) on \(f\) orthogonal axes with vertices
\(\pm v_i,\ |v_i|=1/\sqrt2\), centered at zero. The following
auxiliary crosses can be actual faces or point configurations
as specified later. Index them by one parity class of the signs
\(\sigma\in\{\pm1\}^f\). For a vector \(B\) perpendicular to
all the \(v_i\), with \(|B|^2=(8-f)/8\), put
\[
 S_\sigma=\sum_i\sigma_i v_i,\qquad
 X_\tau=\tfrac12 S_\tau+B .
\]
The cross \(G_\sigma\) consists of the pairs
\[
                 \sigma_i v_i,\quad X_{\sigma^i},
                      \qquad 1\le i\le f,                          \tag{3}
\]
where \(\sigma^i\) flips sign \(i\). The common center is
\(o_\sigma=S_\sigma/4+B/2\). These are indeed regular crosses
of the prescribed scale: the first entries are mutually unit
distance and at distance \(1/\sqrt2\) from the center, and the
second entries reflect them. All \(X_\tau\) have norm one,
so none equals a signed coordinate vertex.

If \(f\ge6\), take two words differing in six signs. There
are exactly \(f-6\) common vertices of their crosses, since
no one-flip word can be common. Mark every pair of the first
cross and the six pairs of the second with first entry not
shared by the first cross. This gives
\((f-1)+(6-1)\ge10\) relations.

For \(f=5\) we also require one more cross as follows. Choose
\(\sigma,\tau\) differing on coordinates \(2,3,4,5\) and
agreeing on the first. Put \(p=\sigma_1 v_1\),
\(p'=X_{\sigma^1},\ p''=X_{\tau^1}\). The two crosses share
just \(p\), whose opposites in them are \(p'\) and \(p''\).
Take \(\kappa=\sigma^{1,2}\). In \(G_\kappa\) select the
first entry of (3) on the first axis and the second entry on
each of the other four. We require a third cross \(J\) on these
five selected vertices and their reflections about
\[
                              B-p/2 .                              \tag{4}
\]
The first selected vertex is \(-p\), with opposite \(2B\).
The other four and their opposites are \(X\)-points with first
sign opposite to \(\sigma_1\), and opposite points toggle all
the other four signs. In particular \(p'\) is the selection on
axis 2 and its opposite is \(p''\). So \(J\) meets
\(G_\sigma,G_\tau\) in just \(p',p''\), respectively: on
either of those crosses only this one \(X\)-point has the
required first sign, and \(2B\) has squared norm \(3/2\).
Mark all five pairs of \(G_\sigma\), the four pairs of
\(G_\tau\) avoiding \(p,p''\), and the four pairs of \(J\)
avoiding \(p',p''\). The pairs are disjoint and give
\(4+3+3=10\) relations.

In both constructions no two signed vertices of \(F\) are
marked with each other.

## 4. Angular conventions and the permitted building blocks

Call a face a **join** if its vertices are, up to rigid motion,
\[
 \{\pm e_1/\sqrt2,\ldots,\pm e_f/\sqrt2\}
       \ \cup\ \{e_{f+1}/\sqrt2,\ldots,e_l/\sqrt2\},
 \qquad 5\le f\le l .
\]
Write it \(F*U\), where \(F\) is the cross on the paired axes
and \(U\) the additional apex vertices. The star denotes convex
join, and we freely list faces by their vertices. This model is
an \(l\)-crosspolytope cut by nonnegativity on the last \(l-f\)
coordinates. Its only cross is \(F\). Its facets either drop
an apex or are lateral simplices \(R_\sigma=T_\sigma*U\),
where \(T_\sigma\) selects one signed vertex on every axis of
\(F\), with sign word \(\sigma\in\{+,-\}^f\).

Use internal angles
\[
 \alpha_l=\arccos(1/l),\qquad \beta_l=\arccos(2/l-1),\qquad
 p_l=\beta_l/2=\arccos(1/\sqrt l).
\]
The angle for a regular \(l\)-simplex is \(\alpha_l\).
For the join the angles are \(\beta_l\) between lateral facets,
\(p_l\) between a lateral and an apex-dropping facet, and
\(\pi/2\) between two apex-dropping facets. These follow from
the sign-vector and coordinate normals. In particular at a
**simplex** ridge of a join the only possibilities are
\(\beta_l,p_l\), since two apex-dropping facets share a face
containing \(F\). A bipyramid of two regular \(l\)-simplices
has angles \(\alpha_l,2\alpha_l\).

For \(l\ge5\), suppressing subscripts, we use
\[
  \pi/3<p<\alpha<\pi/2<\beta,\qquad
  \alpha+\beta>\pi,\qquad 3\alpha+\beta>2\pi .                     \tag{5}
\]
The last inequality follows from \(l^3-5l^2+4>0\), comparing
\(\cos\beta\) with \(\cos(2\pi-3\alpha)\); the others are
immediate. At a codimension-three face of a convex
\((l+1)\)-polytope the cyclically incident facet sectors have
angle sum **strictly less** than \(2\pi\). This is the angular
perimeter of a pointed three-dimensional convex cone, strictly
less than \(2\pi\) by spherical polarity. In contrast, around
an interior ridge of a subdivision of a body of dimension \(l\)
the full-cell angles sum to **exactly** \(2\pi\).

### 4.1. Proper bipyramids cannot first occur

Suppose an \((l+1)\)-polytope has facets all of the three
types simplex, join, or regular-simplex bipyramid, \(l\ge5\).
It has no bipyramid facet. Indeed, at an equatorial ridge \(H\)
of that facet its sector is \(2\alpha\). The remaining sectors
are at least two in number. Any \(p\) toggles between a
simplicial and a nonsimplicial intervening ridge, whereas the
other possibilities preserve type; the \(\pi/2\) case of a
join is impossible as \(H\) is a simplex. Hence the number
of \(p\)'s is even. If there are at least three remaining
sectors, their sum with \(2\alpha\) is at least
\(\min(5\alpha,3\alpha+2p,2\alpha+4p)>2\pi\) by (5) and
\(\alpha>2\pi/5\). With exactly two they are either
\(\alpha,\alpha\) or \(p,p\), since \(\beta+3\alpha>2\pi\).

The first case is impossible by the equator argument [H, §4.1]:
the two regular-simplex sectors give a vertex at unit distance
from both apices and the equatorial simplex missing one base
vertex, forcing precisely that missing vertex. The shared
ridge would then be the whole internal base. In the \(p,p\)
case the two joins share a nonsimplicial ridge containing the
same cross, and each is obtained by adding one apex to that
ridge. The added vertices are the two bipyramid apices because
the lateral sides at \(H\) are \(H\) joined to those respective
vertices. Both are at distance \(1/\sqrt2\) from the cross
center. Their mutual distance is thus at most \(\sqrt2\),
contrary to the bipyramid value \(\sqrt{2(l+1)/l}\).

## 5. Classification of individual cells by induction

We show inductively that each face of dimension at least five
is a regular simplex, a join, or a regular-simplex bipyramid.
The dimension-five case follows from [B] since every four-face
is a regular simplex. For an \((l+1)\)-face \(L\) assume the
result for its \(l\)-facets. By §4.1 none of them is a
bipyramid. If all are simplices use [B] again. Otherwise some
facet is a join \(M=F*U\).

We first prove that **no lateral neighbor of a join facet can
itself be a join**. Suppose to the contrary there is such
an adjacency, and choose \(M=F*U\) of maximal cross dimension
\(f\) among the join facets of \(L\) having a join across a
lateral ridge. The next calculations apply to any join facet,
and we will use maximality only at the end.

### 5.1. Signed coordinates at the lateral neighbors

Use coordinates for \(M\) as in §4, with center of \(F\) at
zero, and unit normal \(\nu\) to its span pointing into \(L\).
For a sign word \(\sigma\) write the vertices of \(R_\sigma\)
as \(w_1,\ldots,w_l\), one per axis, and set
\(W_\sigma=\sum_i w_i\); only the first \(f\) signs vary.
Let \(N_\sigma\) be the neighboring facet across \(R_\sigma\).
The neighbors for different signs are distinct, since two
facets meet in a single common face.

If \(N_\sigma\) is a simplex, denote its extra vertex by
\(x_\sigma\). If a join, write \(G\) for its cross, \(o\)
for the center of \(G\), and \(t=|o|^2\). We have \(G\ne F\)
since \(M\cap N_\sigma\) is a simplex. Let \(S_\sigma\)
index the signed vertices of \(R_\sigma\) in \(G\) (including
possible indices from \(U\)). Since \(R_\sigma\) is also
lateral in \(N_\sigma\), its remaining vertices are the
apexes of \(N_\sigma\). All the \(w_i\) are at distance
\(1/\sqrt2\) from both zero and \(o\). Thus
\[
       o=tW_\sigma+c\nu,\qquad c>0,\qquad c^2=t-lt^2/2.            \tag{6}
\]
Indeed \(w_i\cdot o=t/2\) for every \(i\), and the center is
outside \(M\) in the strict inner half-space of its supporting
plane. In particular \(0<t<2/l\). The vertices of \(N_\sigma\)
outside \(M\) are exactly \(2o-w_i,\ i\in S_\sigma\).

Two join neighbors whose sign words differ in one coordinate
cannot share an outside vertex. Projecting such an equality
would give
\[
     2tW_\sigma-2t'W_\tau=w_i^\sigma-w_j^\tau .
\]
An unchanged coordinate other than \(i,j\) gives \(t=t'\).
The only possible indices are then both the flipped coordinate,
forcing \(t=1/2\), impossible. If instead the words differ in
at least three coordinates, the same equality is impossible
by comparing a flipped coordinate different from \(i,j\).
These two observations concern just outside vertices, not
the common vertices in \(M\).

### 5.2. Neighboring sign words

Let \(\tau\) flip one sign \(i\le f\) of \(\sigma\).
At \(H=R_\sigma\cap R_\tau\), a codimension-three face of
\(L\), the \(M\)-sector is \(\beta\). The two adjoining
sectors, in \(N_\sigma,N_\tau\), are \(\alpha\) for a
simplex and, for a join, \(\beta\) if \(i\in S\), \(p\)
otherwise. In the latter case the other ridge at \(H\)
contains the cross of that join.

* Two simplex neighbors share their extra vertex. In fact
  there cannot be another sector: a sole extra one must
  connect two simplex ridges, costing at least \(\alpha\);
  two extra cost at least \(2p=\beta\). Both violate (5).
  Hence the two simplices share a ridge and their extra
  vertices coincide.
* Two join neighbors are impossible. With three sectors
  they would share a ridge and therefore an outside vertex,
  contrary to §5.1. With an additional sector, (5) and
  \(3\beta>2\pi\) force both adjoining sectors to be \(p\),
  and permit only one extra sector. Its facet would contain
  both crosses, since it meets the two joins along their
  nonsimplicial ridges. A join has just one cross; these two
  cannot be identical, since a common center would be at
  distance \(1/\sqrt2\) from both opposite \(i\)-vertices,
  forcing \(t=0\) by (6).
* Suppose \(N_\sigma\) is a join and \(N_\tau\) is a simplex.
  If \(i\in S_\sigma\) then the sectors are \(\beta,\beta,\alpha\)
  and there is no room for another (even \(p\) would give
  \(2\beta+\alpha+p>2\pi\)). The other lateral ridge of
  \(N_\sigma\) at \(H\) replaces \(w_i\) by its opposite in
  \(G\), so \(x_\tau=2o-w_i\). As it is unit distance from
  \(-w_i\), we get \(t=1/4\). In particular
  \[
              l\le7,\quad c^2=(8-l)/32,\quad
              x_\tau=\tfrac12 W_\tau+2c\nu .                    \tag{7}
  \]
* In the mixed case with \(i\notin S_\sigma\), an intervening
  facet \(K\) contains the nonsimplicial ridge of \(N_\sigma\)
  obtained by dropping \(w_i\). There is just one intervening
  sector, as two would again cost at least \(2\beta+\alpha+p\)
  in total. The facet \(K\) is therefore the join with this
  same cross and a new apex in place of \(w_i\); this apex is
  \(x_\tau\). Indeed its lateral ridge at \(H\) shared with
  \(N_\tau\) cannot add \(-w_i\), as that would put three
  facets at \(R_\tau\).

### 5.3. No omitted sign

Fix a join neighbor \(N_\sigma\). We claim some \(j\le f\) lies in
\(S_\sigma\). Otherwise the cross uses only the extra axes,
so \(l\ge f+5\ge10\). By §5.2 every single flip gives a
simplex neighbor. At the intervening codimension-three face,
the sectors therefore include \(\beta,p,\alpha\) and another
\(p\) in the join \(K\). But \(2\beta+\alpha>2\pi\) for
\(l>8\): compare \(\cos\alpha=1/l\) with
\(\cos(2\beta)=1-8/l+8/l^2\), since \(2\pi-2\beta\) is in
\((0,\pi)\). This proves the claim. Now (7) applies by
flipping \(j\). We show that
**all** first \(f\) indices must lie in \(S_\sigma\).

Suppose an index \(i\le f\) is omitted and \(\tau\) flips it.
Then \(l\ge6\), since \(S_\sigma\) has at least five indices;
also \(l\le7\) by (7). Put \(x=x_\tau\). Unit distances from
the vertices of \(R_\tau\), together with the apex description
in §5.2, give
\[
 \begin{gathered}
 x=bW_\tau+a\nu,\qquad b=|x|^2-\tfrac12,\quad
 a>0,\quad a^2=\tfrac12+b-lb^2/2,\\
 |x-o|^2=\tfrac12,\qquad ac=\frac{1+(6-l)b}{8}.
 \end{gathered}                                                    \tag{8}
\]
The last equality uses \(W_\tau\cdot W_\sigma=(l-2)/2\) and
\(t=1/4\). Substitution in (8) gives \(b=1/2\) or the other
entry in the following table:
\[
 \begin{array}{c|cc|c}
  l& b\text{ (other)}& a\text{ (other)}&c\\ \hline
  6 &-1/6&1/2&1/4\\
  7 &0&1/\sqrt2&1/\sqrt{32}
 \end{array}
\]
If \(b=1/2\) then \(x=2o-w_i\), making \(K\) coplanar with
\(N_\sigma\) although these are distinct facets. For the
other entries use the supporting plane of the simplex
\(N_\tau\). The entire \(L\) must satisfy
\[
           W_\tau\cdot X+\frac{1-lb}{2a}\nu\cdot X\le1/2,
\]
by evaluation on its vertices and on \(M\). But if \(\kappa\)
flips \(j\) from \(\sigma\), then \(x_\kappa\) is given by
(7) with \(\kappa\) in place of \(\tau\), and the words
\(\tau,\kappa\) differ twice. The left side there equals
\[
                  (l-4)/4+(1-lb)c/a
                 =\begin{cases}3/2&l=6,\\1&l=7.\end{cases}
\]
This contradiction proves the assertion.

### 5.4. Parity contradiction and completion of the induction

If \(N_\sigma\) is a join, every two-sign flip from \(\sigma\)
also gives a join. Otherwise the two intermediate one-sign
flips, joined by way of that simplex neighbor, have the same
extra vertex by §5.2. Yet (7) gives distinct vertices. So all
words of the same parity as \(\sigma\) give joins. By
§5.3 and maximality of \(f\), each of these join neighbors
has its cross on exactly the first \(f\) signed vertices and
their opposites: the neighboring facet itself has a join
across a lateral ridge, namely \(M\). Write \(v_i=e_i/\sqrt2\)
in the coordinates of \(M\).

By (6)–(7) the centers and pairs are exactly (3) with
\(B=\tfrac12\sum_{u\in U}u+2c\nu\), of squared norm
\((8-f)/8\). For \(f=5\), apply the same argument in
\(N_\kappa\) based at \(G_\kappa\). Its lateral sign class
includes the facet meeting \(M\). At that sign the neighbor
cross has center zero, the original center of \(F\). Flipping
the last four signs changes this center by
\[
 -\tfrac12\sum_{j=2}^5(\kappa_jv_j-o_\kappa)
     =\tfrac12\kappa_1 v_1+B=B-p/2
\]
by the just-derived center formula in the coordinates of
\(N_\kappa\). The resulting cross is precisely \(J\) of (4).
Here and in §6.3 the vector \(p\) in (4) is as in §3,
not the scalar angle \(p_l\). Thus the crosses used here are actual \(f\)-faces.

The original \(F\) mismatches, so the least mismatch dimension
is at most \(f\). Any face containing a marked pair contains
its entire \(f\)-cross by its midpoint and face-to-face
incidence. Hence a least mismatching face has no proper face
with a marked pair. All its proper faces are therefore
simplices: their distances are all one. Since the least
mismatch dimension is at least five, [B] leaves a regular
crosspolytope or simplex bipyramid. Every changed distance
there is from a long nonedge (\(\sqrt2\) or \(\sqrt{2(m+1)/m}\)
for dimension \(m\)) to one, proving the hypotheses of §2.
This contradiction shows that no join facet has a join across a lateral ridge.

Finally, starting with \(M=F*U\), the simplex neighbors have
one common additional vertex \(x\) by §5.2 and connectedness
of the sign graph. It is unit from \(F\) and \(U\), hence
perpendicular to their span with norm \(1/\sqrt2\).
The completion argument of [N, §4] now gives
\(L=F*(U\cup\{x\})\). To spell out why no other cross
interferes, at the ridge dropping an apex \(u\in U\), the
opposite facet \(M'\) contains \(F\) and adds another apex
\(y\). At the common codimension-three face
\(T_\sigma*(U\setminus\{u\})\), the two sectors \(p,p\)
are flanked by the two lateral simplex neighbors, possibly
the same. If distinct there is room for no further sector:
a sole extra must have two simplicial ridges and costs at
least \(\alpha\), and two extras cost at least \(2p\);
use (5). Thus the two simplex neighbors share a ridge.
Writing \(x'\) for the common lateral extra vertex of \(M'\),
this requires \(\{u,x\}\cap\{y,x'\}\ne\varnothing\).
The cross equalities \(u=x'\) and \(y=x\) in this distinct
case put three facets at one ridge. Hence \(x=x'\), forcing
\(y=-u\) by perpendicularity in the two-dimensional complement
of \(F\) and \(U\setminus\{u\}\), impossible as their midpoint
lies in \(F\). So the simplex neighbors coincide, \(y=x\),
and all the supporting facets of the asserted join occur.
This also works for empty \(U\), with no dropping step.
The induction is complete.

## 6. Gluing full cells

Split any full bipyramid into the two regular simplices along
its base. This is face-to-face because its old boundary facets
are unchanged. It creates no new vertices, edges or crosses:
all edges of the base already belong to the boundary. The
resulting full cells are simplices or joins. At least one is
a join, since a cross exists.

Fix a full join \(M=F*U\) in this subdivision. Now \(l=d\)
and \(M\) is full-dimensional, not a facet of a larger
polytope. If one lateral facet \(R_\sigma\) is internal, each
of its ridges obtained by flipping a sign lies in the interior
of \(Q\) in relative interior: the two incident sectors already
sum to at least \(\beta+p>\pi\). Consequently every adjacent
lateral facet is internal, and all are by connectivity. We
derive a contradiction to this possibility.

### 6.1. The only possible interior angles

Around such a sign-flip ridge the angles are \(\alpha,p,\beta=2p\)
since the ridge is a simplex. Counting each \(\beta\) as two
copies of \(p\), exactly five entries must sum to \(2\pi\),
as each is strictly between \(\pi/3\) and \(\pi/2\).
For integer \(d\ge7\) the only possibility is
\[
                        d=8,\qquad \alpha+4p=2\pi.                \tag{9}
\]
Indeed comparing \(\cos\alpha\) with
\(\cos(2\beta)=1-8/d+8/d^2\) gives the sign of
\(\alpha+4p-2\pi\) as the sign of \(d-8\).
At \(d=7\), \(2\alpha+3p>2\pi\) since
\(\cos(2\alpha)=-47/49<-17/(7\sqrt7)=\cos(3p)\),
comparing \(2\alpha\) with \(2\pi-3p\). And \(5p=2\pi\)
would require the irrational value \((3-\sqrt5)/8\) for
\(1/d\).

With \(M\) contributing \(\beta\), there is exactly one simplex
sector and two further \(p\)-units. The neighbors across two
lateral facets differing by one sign must therefore be one
simplex and one join. Indeed the possibility of two adjacent
neighbors both of type \(p\) would put the remaining simplex
between two nonsimplicial ridges. Thus the neighboring joins
occur on precisely one parity class of the signs.

### 6.2. The full star of \(F\) in dimension eight

Put the center of \(F\) at zero and use the orthogonal axes of
\(M\) as in §5.1. Every full cell containing \(F\) is a join
with this same cross. Near its center, transversely to \(F\),
these cells give a fan of orthants in the orthogonal complement
of \(\operatorname{span}F\). They cover the convex tangent
cone there, and are connected through facets by generic segments
in that cone. Across a facet dropping an apex, the neighboring
apex must be its negative by orthogonality and equal norm.
Thus the whole fan uses the same coordinate axes. On any
axis where both signs occur call the axis variable; otherwise
call it fixed. All combinations on the variable axes occur,
since the convex cone contains the corresponding signed rays,
hence the whole orthants, and these can only be covered by
the same members of the coordinate fan. On a fixed axis the
facet dropping its apex is on the boundary of \(Q\).

All these full cells have internal lateral facets. Indeed this
propagates across an internal apex-dropping facet: along its
intersection with a lateral facet the sector \(p\) on each
side together with the sector across the internal lateral
facet total at least \(3p>\pi\), so the corresponding lateral
facet of the next cell cannot be on the boundary.

In any such full cell choose a sign of \(F\) giving a neighboring
join, and write \(w_1,\ldots,w_8\) for the signed vertices of
the common lateral facet, including the three or fewer remaining
apexes. Put \(W=\sum w_i\). The neighboring cross \(G\) has
center \(o\) with \(o\cdot w_i=|o|^2/2\) for all \(i\).
It is nonzero since \(G\ne F\), and the two distinct crosses
cannot have a common relative interior point. The \(w_i\)
span the whole space now, so
\[
                 o=W/4,\qquad
       {\rm vert}(G)\subset\{w_i,\ W/2-w_i:1\le i\le8\},          \tag{10}
\]
by solving \(o=|o|^2 W\). No fixed-axis vertex \(w_i\)
can belong to \(G\). Indeed the ridge obtained by dropping
it from the common lateral facet is on the boundary of \(Q\).
If it were a signed vertex of \(G\), the two sectors there
would be \(p,\beta\), exceeding \(\pi\).

### 6.3. Extended crosses and parity

Adjoin to the signed vertices of \(F\) the positive and
negative apexes on all its variable axes. This **extended
cross** has some dimension \(k\) between 5 and 8. It is a
configuration of subdivision vertices, not necessarily a
subdivision face. Write \(D\) for the set of fixed apexes.
The lateral facets over all the joins containing \(F\) are
exactly the simplices consisting of \(D\) and one sign on
each of the \(k\) axes. We claim the outside joins occur on
a single full parity class of these \(k\) signs, and their
extended crosses are given by (3) with
\[
                     f=k,\qquad B=\tfrac12\sum_{u\in D}u .
\]

Indeed, a flip on an axis of \(F\) gives the two lateral facets
at a sector of angle \(\beta\). On a variable apex axis the
flip gives two lateral facets separated by two consecutive
sectors \(p,p\), sharing the facet dropping that apex. In
both cases the ridge at the flip is interior since these
sectors and an outside neighbor already total at least
\(3p>\pi\). The remaining sectors have exactly one simplex
and two \(p\)-units by (9). Either the \(p\)-units form a
single \(\beta\), or they are two \(p\)-sectors which must
be consecutive: each has a nonsimplicial side so cannot
have a lateral facet on one side and a simplex on the other.
Thus one outside neighbor is a simplex and the other is a
join. This proves parity on all \(k\) axes.

Across a lateral facet shared with another join, the set
of fixed apexes is **the same on both sides**. In fact it
consists precisely of the vertices of the common facet whose
deletion leaves a ridge on the boundary of \(Q\). For a
fixed apex this follows by dropping it in the join; for
all remaining axes it follows from the interior-ridge
argument just given, applicable on either side. The outside
join too has an internal lateral facet and hence its entire
star has internal lateral facets by §6.2. Therefore the other
\(k\) vertices of the common facet belong to the neighboring
extended cross, and their reflections about its center
\(o=W/4\) are also vertices of that extended cross, whether
or not they lie in this particular join. These are exactly
the pairs in (3), with \(|B|^2=(8-k)/8\).

If \(k=5\), the actual crosses and extended crosses coincide
here, since each actual cross already has dimension at least
five. To get (4) apply parity again at \(G_\kappa\), with the
incoming sign word the facet shared with the original join.
Its neighbor has center zero. Flipping four signs changes
that center by
\(-\tfrac12\sum_{j=2}^5(\kappa_jv_j-o_\kappa)=B-p/2\)
as in §5.4, using (10) in the translated coordinates.
Thus (4) is available as well.

Apply §3 to obtain the marks. Every marked pair has true
distance \(\sqrt2\), including those from extended crosses,
and (2) holds. The original actual cross \(F\) mismatches:
its opposite pairs are among the original signed vertices,
not marked with each other. In every face of the **original**
subdivision all distances between distinct vertices are at
least one by §5: in a join only the actual cross opposites are
nonedges, and the bipyramid diagonal is longer than one.
Thus all changed pairs in faces go from lengths strictly
greater than one to one. This verifies §2 and contradicts
equality. The exceptional angle (9) is settled.

### 6.4. Conclusion

No full join has an internal lateral facet. Every full neighbor
of a join \(F*U\) must therefore share the cross \(F\), since
their common facet drops an apex. The full-cell adjacency
graph is connected by generic segments in \(Q\), so the entire
subdivision consists of joins with a single common \(F\).
Every vertex then lies on the sphere of radius \(1/\sqrt2\)
about the same center. Every such point is an extreme point
of \(Q\), hence the hull edges cannot be subdivided and are
unit edges. The hull is not a simplex: it has more than
\(d+1\) vertices. The cospherical fold of [H, §3] gives an
exact-mass strict improvement in dimension \(d+1\le n+1\).
This final contradiction proves (1).

## Sources and limitations

* [MN] E. Milman and J. Neeman, [The Gaussian Double-Bubble and Multi-Bubble Conjectures](https://annals.math.princeton.edu/2022/195-1/p02),
  *Annals of Mathematics* 195 (2022), 89–206. Proposition numbers
  as in the [arXiv version](https://arxiv.org/pdf/1805.10961).
* [B] R. Blind, [Konvexe Polytope mit kongruenten regulären (n−1)-Seiten im ℝⁿ](https://doi.org/10.5169/seals-41577),
  *Commentarii Mathematici Helvetici* 54 (1979), 304–308;
  see also the [regular-polytope list in Dutour Sikirić–Myrvold, §1](https://arxiv.org/pdf/0708.3443).
* [H] [Strict Gaussian multi-bubble profile drops in dimensions five and six](https://github.com/blakestone-x/math/blob/62f0d68e55756a74f181d5e8344a35a5e33deb98/Square-Partitions/gaussian-profile-drops-five-to-seven-3445/theorem.md),
  especially §§2–4 and the precise conditional alternative in §6.
* [N] [A near-simplex strict dimension theorem for Gaussian multi-bubbles](https://github.com/blakestone-x/math/blob/94122fb89f46c03ea83d8e62b8731b8681af8034/Square-Partitions/gaussian-near-simplex-dimension-theorem-3447/theorem.md),
  §§1–6, including the exact-mass comparison and coactivity
  remainder estimates in §5.

The December 17, 2026 literature check covered effective Gaussian
dimension beyond the simplex range, simplex-faceted polytope
classification and higher-dimensional polyhedral soap films.
This argument is about optimality under a Gaussian product
with one line. It does not settle general Gaussian flatness
or classify nonflat minimizers. No priority, formal verification
or external review is claimed.
