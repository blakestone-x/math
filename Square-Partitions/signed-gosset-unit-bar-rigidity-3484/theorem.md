# A sharp rank gap for Schläfli unit bars, with rigidity of two larger root frameworks

## 1. What is fixed

By a **realization** we mean an injective map of the given
labeled points to a Euclidean space preserving every distance
originally equal to one. Other distances may increase or decrease,
even below one. Congruence means preservation of all pair
distances, not merely the unit ones.

Consider the following sets, all normalized to unit edges.

* \(G_6\) is the 27-point Gosset set \(2_{21}\) on the sphere
  of squared radius \(2/3\) about zero. Its unit-distance graph
  is the Schläfli graph. See §2 for explicit coordinates.
* \(G_6\oplus D_3\) adds a centered equilateral unit triangle
  in a perpendicular two-plane.
* \(E\) consists of the 240 roots of \(E_8\) scaled to norm
  one, as given in §5. The additional label in \(E\cup\{0\}\)
  is the origin.
* For \(r=(e_1+e_2)/\sqrt2\in E\), put
  \(G_7=\{x-r/2:x\in E,\ x\cdot r=1/2\}\). This 56-point
  Gosset set has squared radius \(3/4\) in \(r^\perp\).
  Add the two poles \(\pm r/2\) to obtain \(G_7\oplus D_2\).

**Theorem.**

1. On the same radius sphere about the new origin, an injective
   realization of the unit bars of \(G_6\) that genuinely changes
   some old nonunit distance needs **linear span at least ten**.
   This is sharp, including for arbitrarily small deformations
   after embedding in the larger space.
2. The least **affine** dimension of a noncongruent realization
   of \(G_6\oplus D_3\) is **twelve**. No center is prescribed.
3. Every realization of either \(G_7\oplus D_2\) or
   \(E\cup\{0\}\) in affine dimension at most eleven is
   congruent to the original. For \(G_7\oplus D_2\) a
   noncongruent realization exists in dimension fifteen.
   Fifteen is sharp if one additionally requires the two
   opposite 27-point caps in §6 each to retain their internal
   distances.

The interval between twelve and fifteen is not closed here
for unrestricted \(G_7\oplus D_2\), and no sharpness is
asserted for the larger root set. The result strengthens the
mixed-shell metric obstruction [M] by removing **both** the
nonexpansion and minimum-distance hypotheses. No claim of
Gaussian perimeter minimality or profile descent follows from
this rigidity statement.

## 2. Coordinates and stars

Let \(s=\sqrt{2/3}\), \(e\) a unit vector and \(w_1,\ldots,w_5\)
mutually orthogonal vectors in its perpendicular space, each
of squared norm \(1/2\). Take
\[
 T=se,\qquad A_i^\pm=-se/2\pm w_i,\qquad
 X_\sigma=se/4+\tfrac12\sum_{i=1}^5\sigma_iw_i ,
\]
where \(\sigma\) ranges over signs with an even number of
minus signs. This is the model of [M, §§3–4]. The squared
norms are \(2/3\); distinct products are \(1/6\) or \(-1/3\).
Use the graph on the **long** pairs (distance \(\sqrt2\)).
Its edges are:

* \(T A_i^\pm\) and \(A_i^+ A_i^-\);
* \(A_i^\pm X_\sigma\) for opposite signs on coordinate \(i\);
* \(X_\sigma X_\tau\) at Hamming distance four.

The finite checks of §4 include the following facts. Each
vertex \(v\) has ten neighbors inducing a matching of five
edges, called its **star** of opposite pairs. Each edge lies
on just one triangle, called a **line**. A point outside a
line has exactly one long pair to that line.

Write \(\Delta\) for the new Gram matrix minus the original.
It vanishes except on the 135 long pairs. Positive values
correspond to shortening, negative to lengthening. A line's
three old vectors sum to zero. The squared norm of their new
sum is twice the sum of the three changes. This vanishes
only if all three changes vanish: three equal-norm vectors
summing to zero have equal mutual products. In particular
no line can have three negative changes. If a line is
unchanged, testing its zero sum against every other point
shows that all incident changes vanish too, by the unique
long pair from each external point.

Suppose now that the new linear span has dimension at most
nine. At a star write each new pair as \(m_i\pm d_i\) and its
Gram change as \(\delta_i\). Then
\[
 |d_i|^2=(1-\delta_i)/2>0,\qquad
 K=\operatorname{Gram}(m_i)=\tfrac16\mathbf1\mathbf1^T+
                       \tfrac12\operatorname{diag}(\delta_i).
 \tag{1}
\]
All the \(d_i\) are mutually orthogonal and perpendicular to
every \(m_j\), by equal norms and unit bars across axes.
Injectivity supplies the strict inequality in (1). Thus
\(K\) is positive semidefinite of rank at most four.

If all \(\delta_i\ge0\), at most three are positive: four
positive entries would make the quadratic form positive
definite. If two \(\delta_i\)'s vanish, the corresponding
midpoints are identical, as they were originally. Taking
products against any vertex, the sums of changes along the
two pairs are equal. At \(v\) either such sum is positive
exactly when at least one of its two terms is nonzero, by
the line observation and the unchanged opposite pair. At
any of the sixteen vertices outside \(v\) and its ten
neighbors, exactly one edge to each pair is long, and
these two single changes agree.

## 3. An expanded pair forces sixteen contractions

Suppose one \(\delta_i\) is negative. Renumber just in this
section as \(0,\ldots,4\), with \(\delta_0=-\epsilon<0\).
The other four entries must be strictly positive: otherwise
a difference of two coordinate vectors contradicts positivity
of (1). The diagonal part is invertible, so \(K\) has rank
exactly four. Its kernel is generated by the entries
\(1/\delta_i\), and
\[
                 \sum_i1/\delta_i=-3 .                       \tag{2}
\]
Indeed a nonzero null vector has nonzero coordinate sum
and (1) gives these equations. The four midpoint directions
and five half-differences therefore exhaust the span.

Let \(y\) be any one of the sixteen external vectors just
described. For each pair, write \(t_i\) for its single
long-edge change against \(y\). Then
\[
 z_i=y\cdot m_i=-1/12+t_i/2,\qquad
                  y\cdot d_i=\pm(1/4-t_i/2).
\]
The kernel relation gives \(\sum z_i/\delta_i=0\), that is
\(\sum t_i/\delta_i=-1/2\). The squared norm of the
projection onto the midpoint span is \(2\sum z_i^2/\delta_i\):
the coefficient vector \(2z_i/\delta_i\) solves \(Kc=z\).
Thus the full norm identity is
\[
 \tfrac23=\tfrac1{24}+\tfrac12\sum_i t_i^2/\delta_i
                   +\tfrac18\sum_i\frac{(1-2t_i)^2}{1-\delta_i}.
\]
Setting \(h_i=t_i-\delta_i/2\) gives
\[
      \sum_i\frac{h_i^2}{\delta_i(1-\delta_i)}=0,\qquad
      \sum_i h_i/\delta_i=-3.                                \tag{3}
\]
Indeed \((1-2t)^2/(1-\delta)-1+4t^2/\delta\) equals
\(4(t-\delta/2)^2/(\delta(1-\delta))\).

Put \(b=h_0/\epsilon\). The first relation in (3) implies
\(b\ne0\) since otherwise all \(h_i\) would vanish. By
Cauchy–Schwarz on the four positive entries,
\[
 (b-3)^2=\left(\sum_{i=1}^4 h_i/\delta_i\right)^2
 \le \frac{h_0^2}{\epsilon(1+\epsilon)}
           \sum_{i=1}^4\frac{1-\delta_i}{\delta_i}
 = b^2\,\frac{1-7\epsilon}{1+\epsilon}< b^2
\]
using (2). Hence \(b>3/2\), or **\(t_0>\epsilon\)**.
This applies independently at all sixteen external vertices.
Equivalently, an expanded pair forces not just the other four
opposite pairs but all sixteen long edges from its endpoints
away from its line to contract strictly.

## 4. Exact Boolean exclusion and sharpness

Run the accompanying `verify.js` with Node.js, without
dependencies. It constructs the graph of §2 and checks the
incidence statements there. Each of 135 long pairs has two
Boolean variables: changed and negative. The following are
necessary clauses, using only §§2–3.

* At each of 27 stars, four changed pairs imply the fifth
  changed (five clauses), and each negative is changed (five).
  Each negative forces the four other pairs and the sixteen
  external edges of §3 to be changed and not negative
  (\(5\cdot20\cdot2\) clauses). Five changed pairs require
  a negative (one). This gives 5,697 clauses.
* For any two unchanged opposite pairs at the same center,
  require agreement of the two disjunctions of incident
  changes there (four implications), and agreement of the
  single-edge change statuses at the sixteen external points
  (32 implications). Each is guarded by adjoining the two
  opposite-pair changed variables to the clause. This gives
  \(27\cdot10\cdot36=9,720\) clauses.
* For each of 45 lines, forbid three negatives; if unchanged
  forbid each of its 24 external incidents to change. This
  gives 1,125 clauses.

If no change is negative but some change occurs, take a
star with exactly \(m=1,2,3\) changed pairs. If any change
is negative, mark that negative pair at the star where it
is opposite; now \(m=5\). The checker verifies all
\(27(5+10+10)=675\) needed automorphisms for one, two or
three marked pairs. It sends their center to \(T\), the
marked set to the first pairs there and extends by the
adjacencies to the ten neighbors, trying both orders on the
first pair. It tests bijectivity and every graph adjacency
in the resulting permutation. All the derived conditions are
invariant under these permutations. In the signed case only
the single negative mark is used for normalization.

In cases \(1,2,3\) initialize all negative variables to false
and the five changes at \(T\) as specified. In case 5 initialize
only the first negative at \(T\) to true. Propagate newly false
literals: a clause with no true literal and one unset literal
forces it, one with none left contradicts the branch. With
no contradiction branch on both values of an unset variable,
restoring the previous assignment each time. No clause is
initially empty or unit. There is no cutoff and the depth
is at most 270; reaching a complete assignment without
contradiction is a hard failure. The exact replay with
16,542 clauses gives:

| \(m\) | Search nodes | Contradictory leaves |
|---:|---:|---:|
| 1 | 31,163 | 15,582 |
| 2 | 46,853 | 23,427 |
| 3 | 59,525 | 29,763 |
| 5 | 69,659 | 34,830 |

This rules out every nonzero change in linear rank at most
nine. The computation concerns signs and zero patterns only.

For completeness, the following explicit variation [M] attains
rank ten. Keep \(T,X_\sigma\) fixed. Replace each
\(A_i^\pm\) by
\[
 A_i^\pm +t\lambda_i(e/s\mp w_i)+\sqrt{t}\,u_i
\]
for small \(t>0\), where \(u_i\) are in four new directions.
Let \(\lambda_1=\cdots=\lambda_4=1,\ \lambda_5=z\); prescribe
the Gram entries of the \(u_i\) by
\[
 H_{ii}=2\lambda_i-2t\lambda_i^2,\qquad
 H_{ij}=(\lambda_i+\lambda_j)/2-\tfrac32t\lambda_i\lambda_j
                  \quad(i\ne j).
\]
At zero the first block is \(I+\mathbf1\mathbf1^T\) and
the Schur complement is \(2z-(1+z)^2/5\). Its simple root
\(4+\sqrt{15}\) continues to a smooth positive \(z(t)\)
giving zero Schur complement and leaving the first block
positive definite. Thus a rank-four Gram representation
exists. Direct products preserve each norm and all cross-axis
products, since \(A_i^\pm\cdot(e/s\mp w_i)=-1\), and the
cross-axis version is \(-1/2\). Products with \(X_\sigma\)
at unit bars are unchanged because the perturbation direction
has product \(1/4\mp\sigma_i/4=0\) there; no \(T A_i^\pm\)
is a unit bar. The opposite distances become
\(\sqrt2(1-t\lambda_i)\). This gives arbitrarily small,
noncongruent injective realizations.

Finally, translate the new triangle center to zero in
\(G_6\oplus D_3\). Its three unit distances from each
remaining vertex put that vertex perpendicular to its plane
and on the sphere of squared radius \(2/3\). Its center is
in the affine hull of the triangle, so the linear rank just
proved adds to the two triangle dimensions for the affine
dimension of the whole set. Conversely append the original
triangle in two perpendicular directions to the construction.
This proves parts 1 and 2.

## 5. Two-step links in the root set

Use the coordinate model
\[
 E=\{(\pm e_i\pm e_j)/\sqrt2:i<j\}
 \ \cup\
 \{(\sigma_1,\ldots,\sigma_8)/(2\sqrt2):
                       \prod\sigma_i=1,\ \sigma_i=\pm1\}.
\]
Call the two kinds ordinary and half roots. All are unit
vectors; a unit bar between roots is the same as product
\(1/2\).

### 5.1. A common link is exactly the small framework

For two ordinary roots of product \(1/2\), take without loss
\[
       r=(e_1+e_2)/\sqrt2,\qquad u=(e_1+e_3)/\sqrt2.
\]
Indeed a permutation and an even total number of sign
changes suffice, using an unused coordinate if necessary.
The roots of product \(1/2\) with both are exactly
\[
   (e_2+e_3)/\sqrt2,\quad (e_1\pm e_j)/\sqrt2\ (4\le j\le8),
   \quad\text{and the sixteen half roots starting with \(+++\)}.
\]
Subtract \(c=(r+u)/3\). These vectors lie in
\(\{r,u\}^{\perp}\) with squared norm \(2/3\) and give §2:
the first becomes \(T\), the next five pairs sum to \(-T\)
with half-differences \(w_i=e_{i+3}/\sqrt2\); the half
roots have components \(\sigma_{i+3}w_i/2\) there and
product \(1/6\) with \(T\).

In a realization of \(E\cup\{0\}\), translate the new hub
(label \(0\)) to the origin. Root norms and the three
relevant unit bars for any common neighbor are preserved.
Thus subtracting the *new* \((r+u)/3\) makes exactly the
same orthogonal projection, of the same radius. If the whole
affine dimension is at most eleven, that common link has
linear rank at most nine after projection. Part 1 preserves
every distance in the link.

Every orthogonal root pair belongs to such a link. Here is
how to choose the two ordinary anchors, always sharing one
signed coordinate and having product \(1/2\) with both roots.

* For ordinary roots with equal support take their agreeing
  signed coordinate and pair it separately with two unused
  coordinates. For disjoint supports pair one signed coordinate
  of the first separately with both signed coordinates of
  the second.
* For an ordinary and a half root take their agreeing signed
  coordinate, pairing it with two distinct coordinates off
  the ordinary support, with signs from the half root.
* Two orthogonal half roots agree in four positions. Take
  one agreeing signed coordinate and pair it with two others.

Thus all original orthogonalities are preserved.

### 5.2. Recovering the whole root set

Use the eight orthonormal roots
\((e_{2i-1}\pm e_{2i})/\sqrt2,\ 1\le i\le4\). Their images
are orthonormal, and the images of signed versions from
distinct basis axes remain orthogonal. In any two blocks
of this basis, the half-sum of the four basis roots with
**any** signs belongs to \(E\), since it uses exactly one
coordinate from each block. Its four unit bars force its
image to equal the half-sum of the four corresponding signed
images: the projection already has squared norm one.
Flipping a single sign gives another such root one unit away.
The two images differ by half the difference of the corresponding
two signed basis images. Their distance forces those basis
images to be antipodes.

Every remaining root is a half-sum of four signed orthogonal
basis vectors. For ordinary roots this follows from the two
blocks, and for half roots one signed basis vector is used
from each block. The same norm saturation determines every
image. This proves rigidity of the 241 labels in the stated
dimension range.

### 5.3. The 56-point layer with two poles

With \(r\) as above, its unit neighbors are the 24 ordinary
roots using either \(+e_1\) or \(+e_2\) and a signed coordinate
outside these two, and 32 half roots beginning \(++\).
Subtracting \(r/2\) gives the indicated \(G_7\) of radius
\(\sqrt3/2\). The distinct products in this layer are
\(1/4,-1/4,-3/4\): before projection the corresponding
values are \(1/2,0,-1/2\). The last case consists of
antipodes in the layer, since \(x\mapsto r-x\) pairs the
neighbors.

The two poles are at distance one from each other and every
layer point. Relative to the new midpoint, the layer therefore
has the same radius and occupies at most ten dimensions in
the perpendicular space. For any ordinary neighbor \(u\),
its 27 layer neighbors are the preceding common link. To
project them within the layer, subtract one third of the
layer vector \(u-r/2\): the squared radius becomes
\(3/4-1/12=2/3\) and the available rank is at most nine.
In the original coordinates the two successive subtractions
sum to \((r+u)/3\). Again the same projection works in the
realization by the unit bars alone.

This recovers every layer pair of product \(-1/4\).
Indeed for the original orthogonal neighbors \(x,y\) of
\(r\) one may choose an ordinary common anchor \(u\) as
follows. For two ordinary roots sharing support, use their
common first-block coordinate and an unused outside coordinate.
For disjoint supports use the first-block coordinate of \(x\)
and the signed outside coordinate of \(y\). For one ordinary
root use its first-block coordinate and an unused outside
coordinate signed as in the half root. For two half roots
use \(+e_1\) and one agreeing outside coordinate. All these
anchors are unit neighbors of \(r\).

Only antipodal products remain. After omitting any
antipodal pair the remaining old layer spans the full
seven-space. In fact its ordinary vectors have the form
\[
 \pm(e_1-e_2)/(2\sqrt2)\ \pm e_j/\sqrt2,\qquad 3\le j\le8.
\]
Removing even a whole opposite pair leaves a spanning set.
The scalar products of either omitted point with all other
points are fixed, but this alone need not give a fixed Gram
matrix on the others. To avoid any circularity, choose one
point from each of seven independent remaining axes. Their
Gram matrix is fixed, since none are antipodes. Projection
of either omitted point onto their span has its original
full norm, which pins that point. This proves the required
rigidity.

## 6. The sharp two-cap variant for the 56-point layer

Fix any ordinary neighbor \(u\) of \(r\) and let \(p=u-r/2\).
The 27 layer neighbors of \(p\) have the form
\[
                         x_i=b_i+p/3,\qquad b_i\in G_6
\]
by §5.3. The other 28 points are \(-p\) and the \(-x_i\).
Indeed the layer is antipodal, and these halves are disjoint
by their products with \(p\). The two caps here are
\(\{x_i\}\) and \(\{-x_i\}\).

Require every distance inside each cap to be unchanged. Since
the layer norms and the bars to the respective apex \(p\)
or \(-p\) are fixed, each half has its old full Gram matrix.
After centering at the new pole midpoint, write the two halves
as \(Up,Ux_i\) and \(-Vp,-Vx_i\) for linear isometries \(U,V\)
of the original seven-space into the new pole-perpendicular
space. Set \(M=U^TV\). The only unit bars between the halves
require
\[
                     x_i\cdot Mx_j=-1/4
              \quad\text{if } b_i\cdot b_j=-1/3 .              \tag{4}
\]
Write \(W=p^\perp\) inside the original seven-space.
For fixed \(i\), the ten possible \(b_j\) in (4) span
affinely a five-dimensional hyperplane in \(W\) normal to
\(b_i\). Indeed their five opposite half-differences are
nonzero and mutually perpendicular by §2. Consequently
\[
                P_W M^T(b_i+p/3)=\lambda_i b_i .
\]
Any affine map of \(W\) with this property on \(G_6\)
is a scalar linear map. To see this, sum over a line:
three times its translation part belongs to the linear
plane of that line. Two distinct lines through \(b_i\)
have planes meeting only in \(\mathbb R b_i\) by their
orthogonal half-differences. Applying this at all vertices
gives zero translation. The line sums then imply equal
multipliers on each line, hence everywhere by connectedness
of the long graph (immediate from §2). The vectors span \(W\).

Interchanging the roles of the halves gives the same conclusion
for \(M\) rather than \(M^T\). Thus \(M\) is scalar \(a\)
on \(W\), scalar \(c\) on the axis of \(p\), with no cross
terms. Equation (4) says \(-a/3+c/12=-1/4\), or
\(a=(3+c)/4\). We have \(|c|\le1\); \(c=-1\) would
identify the two apexes, whereas \(c=1\) gives congruence.
Otherwise both scalars have modulus less than one. Thus
the two isometric seven-spaces have zero intersection:
a common nonzero vector would force \(U^TV\) to preserve
the norm of a nonzero vector. This requires fourteen layer
dimensions and one pole direction.

Conversely choose any \(-1<c<1\) and let \(M\) have these
scalars. In two copies of the original seven-space set
\[
             Uz=(z,0),\qquad Vz=(Mz,(I-M^2)^{1/2}z).
\]
This realizes (4) and all internal bars and is injective by
the zero intersection. Add the old two poles in a perpendicular
axis. The apex-to-apex distance has changed. Letting \(c\)
tend to one gives arbitrarily small variations in dimension
fifteen. This completes part 3.

## Context and limits

* [M] [The sharp contraction dimension of a mixed-radius Gosset configuration](https://github.com/blakestone-x/math/blob/67fbc41313c1aa6bdf9339479c3b2940c407eb8d/Square-Partitions/sharp-mixed-gosset-contraction-dimension-3480/theorem.md).
  Sections 2–4 above restate the needed construction and
  extend the nonnegative sign test to signed changes.
* For the classical Gosset coordinates see G. Italiano,
  B. Martelli and M. Migliorini,
  [Hyperbolic manifolds that fibre algebraically up to dimension 8](https://doi.org/10.1017/S1474748022000536),
  §§1.7, 1.11, 1.13–1.14.
* Compare [Universal completability, least eigenvalue frameworks, and vector colorings](https://pmc.ncbi.nlm.nih.gov/articles/PMC6979529/).
  Our result concerns **injective**, dimension-bounded
  realizations; it is not universal rigidity in all dimensions.
  Fixed-dimensional spherical jamming as in
  [Cohn, Jiao, Kumar and Torquato](https://arxiv.org/abs/1102.5060)
  constrains a minimum distance rather than fixing just the bars.

The signed exclusion is computer-assisted. A December 17, 2026
literature check included Gosset and Schläfli frameworks,
higher-dimensional rigidity, spherical codes and universal
completability. No priority, formal verification or external
review is asserted.
