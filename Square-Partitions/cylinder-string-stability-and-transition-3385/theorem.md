# Local stability of cylinder strings and the first-order loss of product minimizers

## Results

Use finite-perimeter partitions with three labeled chambers, counting
each interface once (half the sum of chamber perimeters). Equality of
partitions means equality up to null sets. On a flat torus \(M\) let
\(I_M(u)\) be the least interface measure at two prescribed volumes \(u\),
with the rest of the volume in chamber 0. All three volumes are positive.

Let \(X\) be a flat two-torus of systole one and area \(A\).
Write \(J=I_X\), \(Y_b=X\times S^1_b\), where \(b\) is the circumference,
and
\[
                      F_b(u)=b^{-1}I_{Y_b}(bu).
\]
Take \(u=(m,n)\) with \(0<m\le n<A-m-n\) **in the strict chain phase**:
the standard chain is the sole minimizing type on \(X\) [R, T].
This is an open condition on labeled pairs, allowing \(m=n\) by
interchanging the two smaller labels. In particular it includes the
whole box \(.19<m<.23,\ .23<n<.27\) on every such \(X\) [S, §3].
The product of a minimizing chain with the circle is a cylinder string
in the terminology of [A]. Its normalized perimeter is \(J(u)\).

**Theorem 1 (local stability).** For every \(0<b\le\sqrt2\), each such
product is a local minimizer in \(L^1\), without a smoothness, topology
or incidence restriction on competitors. Locally, equality is possible
only for products of base minimizers. This holds even with varying
volumes and thickness in the following sense. Use the coordinate
\(t\in\mathbb R/\mathbb Z\) on each circle to compare partitions. If
\(u_j\to u,\ b_j\to b>0,\ b\le\sqrt2\), and partitions of \(Y_{b_j}\)
at volumes \(b_j u_j\) converge in \(L^1\) to one of these products,
then normalized perimeter at most \(J(u_j)\) forces them, for all
sufficiently large \(j\), to be products of base minimizers.

**Theorem 2 (first-order transition).** For each such \(X,u\) there is
a \(b_*\in(0,1]\), strictly below 1 if \(A<1\), such that:

* For \(0<b<b_*\) all minimizers are products of base minimizers.
* At \(b=b_*\) these products and at least one nonproduct minimize.
* For \(b>b_*\), \(F_b(u)<J(u)\) and \(F_b(u)\) decreases strictly.
  Up to and including \(b=\sqrt2\), the products remain local minima
  despite losing global optimality.

The graph of \(F_b(u)\) as a function of \(b\) has a corner at \(b_*\):
its left derivative is zero and its right derivative strictly negative.
Here “product” in the theorem refers to the specified circle factor.

**Theorem 3 (unit cube).** For \(X\) the unit square torus, \(b=1\),
if the cubic profile is jointly concave, **every** pair \(u\) above
admits a minimizing partition with no nontrivial continuous translation
symmetry. In fact it suffices to assume concavity in a neighborhood of
that pair. This does not decide cubic concavity or global minimality
of the cylinder string. It is a restriction on the coexistence required
if the concavity conjecture [A, Conjecture 3.7] holds.

## 1. A general local product criterion

Let a minimizing base partition have pairwise interface lengths
\(\ell_{ij}\), with chambers ordered \(1,2,0\), and set
\[
 L=\begin{pmatrix}
 \ell_{10}+\ell_{12}&-\ell_{12}\\
 -\ell_{12}&\ell_{20}+\ell_{12}
 \end{pmatrix}.
\]
Suppose \(L\) is positive definite and the profile \(J\) is \(C^2\)
near \(u\). The local conclusion of Theorem 1 at thickness \(b>0\)
follows whenever
\[
                 D^2J(u)\succ -\frac{4\pi^2}{\max(b,b^2)}L^{-1},
                                                            \tag{1}
\]
where \(\succ\) means positive definite difference. We first prove the
criterion; the only computer-assisted step is to certify a uniform
matrix bound for the chain in §2.

Work on \(X\times S^1_1\) and use the sequence of Theorem 1. Denote
the (unit-coordinate) interface measures by \(\mu_{ik}\), omitting
the sequence index \(j\) from the measures and normals. At almost every
interface point two indicator derivatives have opposite unit polar
normals \(\pm(\nu_h,\nu_t)\), the others vanish [BV]. Indeed each
chamber derivative is concentrated on points of density \(1/2\)
for that chamber; at most two such chambers fit and the derivatives
sum to zero. Sum below over the three **unordered** pairs. The normalized
perimeter and its horizontal part are
\[
 P_j=\sum\int r_j\,d\mu,\quad
 r_j=\sqrt{|\nu_h|^2+b_j^{-2}\nu_t^2},\qquad
 H_j=\sum\int|\nu_h|\,d\mu.
\]
This is the change of variables for stretching the last coordinate
by \(b_j\), also obtained by transforming the distributional derivatives
and dividing by \(b_j\). Put
\[
 R_j=\sum\int\nu_t^2\,d\mu,\qquad V_j=\sum\int|\nu_t|\,d\mu.
\]
Rationalizing \(r_j-|\nu_h|\) gives
\[
        P_j-H_j\ge R_j/(2\max(b_j,b_j^2)).                  \tag{2}
\]

By lower semicontinuity of horizontal variation and the product limit,
\(\liminf H_j\ge J(u)\). But \(H_j\le P_j\le J(u_j)\to J(u)\).
Thus \(R_j\to0\). The unweighted total interface measures are bounded
since \(b_j\to b>0\), so Cauchy–Schwarz gives \(V_j\to0\).
The unweighted perimeter lies between \(H_j\) and \(H_j+V_j\) and
also tends to \(J(u)\). By lower semicontinuity for the three individual
chamber perimeters and convergence of their sum, each converges
separately; the individual variation measures converge weakly as well.
Indeed any weak limit dominates the variation measure of the limit by
localized lower semicontinuity and has the same total mass. For three
distinct indices \(i,k,l\),
\[
         2\mu_{ik}=|D\chi_i|+|D\chi_k|-|D\chi_l|,
\]
where \(\chi_i\) are the chamber indicators. Consequently the time
projections of \(\mu_{ik}\) converge weakly to \(\ell_{ik}\,dt\).

Write the two slice areas at \(t\) as \(u_j+w_j(t)\). The mean of
\(w_j\) is zero, and \(\|w_j(t)\|_\infty\le V_j/2\) almost everywhere:
each nonconstant circle fiber has at least two jumps, and the labels
on the remaining fibers are independent of \(t\). This uses BV slicing
as in [S, §2]. In particular the slice areas stay uniformly close to
\(u\). Define
\[
                       W_j=\int w_j^T L^{-1}w_j\,dt .
\]
If \(W_j=0\), slicing yields \(H_j\ge J(u_j)\); then (2) forces
\(R_j=0\) and the partition is a product of a base minimizer. It
suffices to rule out a subsequence with \(W_j>0\).

Take the periodic mean-zero primitive \(Z_j'=L^{-1}w_j\), setting the
exterior component of \(Z_j\) equal to zero. Thus
\(\int (Z_j')^TL Z_j'\,dt=W_j\). The functions \(Z_j/\sqrt{W_j}\)
are uniformly bounded and equicontinuous by Cauchy–Schwarz on the
circle and positive definiteness of \(L\). Weak convergence of the
time projections therefore gives
\[
 \begin{aligned}
  \sum_{i<k}\int(Z_{j,i}-Z_{j,k})^2\,d\mu_{ik}
      &=\int Z_j^TL Z_j\,dt+o(W_j)\\
      &\le W_j/(4\pi^2)+o(W_j).                              \tag{3}
 \end{aligned}
\]
For the first step, normalized test functions belong to a precompact
set in the uniform norm, so weak convergence is uniform over them.
The second step is the periodic Wirtinger inequality on
\(L^{1/2}Z_j\), or Parseval with the zero mode absent.

In distributions \(dw_j\) is the time projection of the vertical
derivatives of the first two indicators. Thus by integration by parts
against the Lipschitz functions \(Z_j\),
\[
 W_j=\int Z_j'\cdot w_j\,dt=-\int Z_j\cdot dw_j.
\]
The contribution from an interface \(ik\) uses
\((Z_{j,i}-Z_{j,k})\nu_t\), up to the choice of sign of the normal.
Cauchy–Schwarz and (3) yield
\[
              W_j^2\le R_j[W_j/(4\pi^2)+o(W_j)],
       \qquad R_j\ge(4\pi^2-o(1))W_j.                        \tag{4}
\]
Choose \(B<4\pi^2/\max(b,b^2)\) with \(D^2J(u)\succ-BL^{-1}\).
This inequality persists on a neighborhood. Taylor at \(u_j\),
zero mean, and horizontal slicing give
\[
 H_j\ge\int J(u_j+w_j(t))\,dt\ge J(u_j)-BW_j/2.
\]
Combining with (2) and (4) now gives \(P_j>J(u_j)\) for large \(j\),
a contradiction. This proves (1)'s sufficiency.

## 2. A uniform chain bound

We prove the stronger-than-needed inequality
\[
                      D^2J(u)\succ-\tfrac{39}{2}L^{-1}       \tag{5}
\]
on the whole strict chain region of the statement. Because
\(39/2<2\pi^2\), this implies (1) for every \(0<b\le\sqrt2\).

Use the short chain chart of [R, §2] and [T, (1)–(2)]:
\[
\begin{gathered}
0<x<1/2,\quad 1/2\le y<1,\quad z=1-y,\quad t=2y-1,\quad g=2yz,\\
s=\sqrt3,\quad \beta=\pi/6,\quad h=sx+g,\quad R=h^2+t^2x^2,\quad
\delta=\arctan(tx/h),\quad v_\pm=\beta\pm\delta,\\
M(v)=\frac{v-\sin v\cos v}{2\sin^2v},\qquad D_0(v)=v/\sin v,\\
m=xz+z^2M(v_-)+x^2M(\delta),\qquad
n=xy+y^2M(v_+)-x^2M(\delta).
\end{gathered}
\]
Use continuous extensions at zero. The area Jacobian is nonsingular
and the profile is analytic in this strict phase; at \(m=n\) extend
across the diagonal by exchanging \(y,z\) and negating \(\delta\).
The two exterior interface lengths and the separating length are
\[
 U=\ell_{10}=2zD_0(v_-),\quad V=\ell_{20}=2yD_0(v_+),\quad
 W=\ell_{12}=2xD_0(\delta).
\]
In particular \(L\succ0\). Also
\[
 \nabla J=2(p_m,p_n)^T,\qquad
 p_m=\sin(v_-)/z=(sx+y)/\sqrt R,\quad
 p_n=\sin(v_+)/y=(sx+z)/\sqrt R.
\]

By [T, §1] and [N, §3], \(m>m_0>.06320>1/16\).
Since \(M(v_-)+M(\delta)\le M(\beta)<.182\) by convexity,
\(m\le xz+.182/4\). Hence \(xz>.017\) and \(x,z>1/32\).
It is enough to check the closed rectangle
\[
              1/32\le x\le1/2,\qquad 1/2\le y\le31/32,     \tag{6}
\]
discarding boxes entirely below \(m=1/16\).

Write \(D=\partial(m,n)/\partial(x,y)\), \(d=\det D\),
\(P=R^{3/2}\partial(p_m,p_n)/\partial(x,y)\). For the reader checking
the certificate, use
\[
 \delta_x=tg/R,\qquad \delta_y=2x(sx+1-g)/R,
\]
and the displayed area formulas for \(D\). Ordinary differentiation
and expansion give
\[
 \begin{aligned}
 P_{11}&=-ty[2(1+y)x+sg],&P_{12}&=R+2t(h-x^2)(sx+y),\\
 P_{21}&=tz[2(1+z)x+sg],&P_{22}&=-R+2t(h-x^2)(sx+z).
 \end{aligned}
\]
Set \(E=2P\,\operatorname{adj}(D)=dR^{3/2}D^2J\) at a strict chain.
To prove (5), let \(B=39/2\), \(q=BdR^{3/2}\) and \(a=\operatorname{tr}(LE)\).
It suffices to certify
\[
     d>0,\qquad 2q+a>0,\qquad
            BR^{3/2}(q+a)+4\det(L)\det(P)>0.                \tag{7}
\]
Indeed the last two tests are positivity of trace and determinant
of \(B\,\mathrm{Id}+L^{1/2}D^2J\,L^{1/2}\), after clearing positive
factors, using \(\det E=4d\det P\). The mixed entry of \(E\) can be
enclosed by intersecting both formulas for it, since the Hessian is
symmetric. Only points in the stated phase need satisfy these identities.

**Exact certificate.** Run `python3 -IB verify.py` with the standard
library (assertions enabled). The script checks (7) by integer
interval arithmetic on (6). It accepts a box only by the area discard
test or all of (7); otherwise it bisects a longest side, covering both
closed halves. It asserts a depth cap and total area. The output is

```
PASS: 2054 rectangles, maximum depth 17
```

Here are the enclosures needed to reproduce the arithmetic. Interval
endpoints use a grid of \(10^{-24}\), with products and reciprocals
rounded outward by integer division and square roots by integer square
root (plus one unit for the upper bound). For arctangent use monotonicity
and the alternating series through index 37, starting at zero, with
error at most \((3/5)^{77}/77<10^{-17}\); all arguments are checked
in \([0,3/5]\). Use Machin's formula for \(\pi\). Bounds for
\(\delta\) use the monotonicity from its partial derivatives.
True angles lie in \([0,\pi/3]\subset[0,21/20]\), so clipping the
intervals to the latter range is harmless.

To avoid removable singularities put
\(B_0(v)=1-v\cot v=\sum_{r\ge1} a_r v^{2r}\). Its power series converges
for \(|v|<\pi\). From \(vB_0'=v^2-B_0+B_0^2\),
\[
 a_1=1/3,\qquad
 (2r+1)a_r=\sum_{j=1}^{r-1}a_ja_{r-j}\quad(r\ge2).
\]
In particular \(0<a_r\le3^{-r}\) by induction.
Use \(M=B_0'/2\) and \(D_0=1+B_0(v)-2B_0(v/2)\), the latter by
the half-angle identity. For \(M,M',D_0\), all series coefficients
are nonnegative. On \([0,21/20]\) each term of index \(r\ge31\)
is at most \(2r^2(147/400)^r\) by evaluating at the upper endpoint.
The ratios of this majorant are below \(1/2\), giving a remainder
at most \(4\cdot31^2(147/400)^{31}<10^{-9}\) after index 30.
These are the one-sided errors added in the checker. This completes
the certificate and Theorem 1.

## 3. Coexistence at the first loss of product optimality

Denote by \(\Phi\) the profile on the unit-circumference infinite
cylinder. By [R] on any two-torus of systole \(\ell\) the profile at
the two smallest areas \(u\) is \(\ell\,\Phi(u/\ell^2)\). We will
use for all \(\lambda>0\) the ray facts
\[
 \lambda\mapsto\Phi(\lambda u)\ \text{is nondecreasing},\qquad
 \lambda\mapsto\Phi(\lambda u)/\sqrt\lambda\,
                       \text{is nonincreasing}.              \tag{8}
\]
Both inequalities are strict on a strict chain interval. Indeed, the
phase list [T, §§1–2] gives these claims on each of the planar,
band-lens and double-band pieces by their formulas, and on the chain
by positivity of both area derivatives and the strict inequality
\(C/2-mC_m-nC_n>0\) at its current arguments. The pieces agree at
their finitely many endpoints.

For fixed \(u\), consider the infimum of normalized perimeters \(P_b\)
on the common domain \(X\times S^1_1\) of §1. Its volume constraints
are independent of \(b\). Each \(P_b\) is nonincreasing in \(b\),
strictly decreasing unless the partition is a product, by the formula
for \(r\) in §1 and slicing. Also \(F_b\) is continuous: for example,
as a function of \(q=b^{-2}>0\) each normalized perimeter is concave
by the square root formula, and the infimum of these concave functions
is finite and concave. Minimizers exist by BV compactness and lower
semicontinuity on the fixed torus, using equivalence of the weighted
perimeter to ordinary perimeter.

Always \(F_b(u)\le J(u)\); for sufficiently small \(b>0\) equality
holds by the thin-product lemma [S, §2], using smoothness of \(J\)
near \(u\). To see that equality cannot persist past 1, take the
orthogonal quotient of \(Y_1\) by a shortest closed geodesic direction
of \(X\). Its fibers have length one and the quotient is the rectangular
two-torus with sides \(A,1\): projection of the base lattice along
a shortest primitive period leaves transverse spacing \(A\).
Pulling back a quotient partition is admissible and preserves the
numerical values of areas as volumes and lengths as perimeters by
local orthogonal product coordinates. No global section is needed.

If \(A\ge1\), this rectangle has profile \(J(u)=\Phi(u)\).
It admits a minimizing chain whose axis runs along the original last
circle of \(Y_1\): that side is shortest, and at equality \(A=1\)
one can interchange the two axes. Its pullback is not a product over
\(X\), as its separating arcs have normal with nonzero last component
on a set of positive length. Thus \(F_b(u)<J(u)\) for \(b>1\) by
strict decrease of the normalized perimeter of this competitor.
If \(A<1\), already
\[
                    F_1(u)\le A\Phi(u/A^2)<J(u)
\]
by (8), strict near \(\lambda=1\).

Consequently the equality set is \((0,b_*]\) with the claimed bounds.
A nonproduct minimizer at \(b<b_*\) would give strict decrease
immediately thereafter, an impossibility. Conversely every minimizer
past \(b_*\) is a nonproduct, giving strict decrease there.
Choose \(b_j\downarrow b_*\) from above, and take minimizers at these
thicknesses. The uniform perimeter bound in unit coordinates gives
a subsequence converging in \(L^1\) to a minimizer at \(b_*\), by
compactness and lower semicontinuity (the integrands converge uniformly
on unit normals). That limit cannot be a product: it would then be a
product of a base minimizer, contradicting Theorem 1 for this sequence.
Thus a nonproduct coexists at the transition.

Finally, this fixed nonproduct competitor has strictly negative
normalized perimeter derivative in \(b\) there, by differentiating
\(r\) under the integral; the derivative is \(-b^{-3}\nu_t^2/r\).
Since the one-sided derivatives of \(F_b\) exist by concavity in
\(b^{-2}\), the right derivative is strictly negative. This proves
Theorem 2.

## 4. Continuous translation symmetry in the cube

Let \(Y=\mathbb R^3/\mathbb Z^3\) and \(X=\mathbb R^2/\mathbb Z^2\).
We show first that every minimizing partition with a nontrivial
continuous translation symmetry at a pair in the theorem is a
**coordinate** product of a minimizing chain. The stabilizer of the
labeled partition is closed by continuity of translations in \(L^1\).
Thus if it contains a positive-dimensional subgroup it contains a
circle generated by a primitive \(v\in\mathbb Z^3\), by the closed
subgroup theorem for tori. Even if label permutations are allowed,
a connected symmetry acts trivially on the finite label set.

Put \(c=|v|\ge1\). By translation invariance the indicators are almost
everywhere constant on almost all such circle fibers (average over
the group and apply Fubini). Thus the partition descends to the
orthogonal quotient two-torus, whose systole is
\[
 \ell=\min_{w\in\mathbb Z^3,\ w\not\parallel v}\frac{|v\times w|}{c},
                      \qquad d=(c\ell)^2\in\mathbb N .
\]
The area and interface length downstairs are multiplied by \(c\)
upstairs, by local product coordinates, so the quotient partition
must minimize. By [R] the cubic minimum in that event equals
\[
              c\ell\,\Phi(u/(c\ell^2))
                     =\sqrt d\,\Phi((c/d)u).                 \tag{9}
\]
On the other hand a coordinate product gives the upper bound
\(\Phi(u)\). If \(c/d<1\), (8) bounds (9) below by
\(\sqrt c\,\Phi(u)\). This excludes \(c>1\). If \(c/d\ge1\),
monotonicity excludes \(d>1\); when \(d=1,\ c>1\), strict increase
near \(\lambda=1\) again gives a contradiction. Hence \(c=1\)
and we have a coordinate product as claimed.

Suppose now that all cubic minimizers at \(u\) admit such a symmetry.
Then throughout a neighborhood of \(u\) the cubic minimum equals
\(J\). Otherwise take \(u_j\to u\) with cubic perimeter strictly below
\(J(u_j)\) and extract an \(L^1\)-convergent subsequence of minimizers.
By lower semicontinuity the limit has perimeter at most \(J(u)\),
hence minimizes at \(u\). By hypothesis it is a coordinate product.
After one fixed coordinate permutation this contradicts the varying
volume statement of Theorem 1 at \(b=1\).

But \(J\) is not concave on any such neighborhood: take an interior
strict chain pair with distinct areas and use the indefinite Hessian
in [S, Theorem 1]. This works also if \(m=n\) initially. Thus local
concavity of the cubic profile forces a minimizer without continuous
translation symmetry at \(u\), proving Theorem 3.

## Sources and limits

* [R] [Short axes and the double-bubble phase portrait of every flat two-torus](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md).
* [T] [The two triple points and all phase transitions of the cylindrical double bubble](https://github.com/blakestone-x/math/blob/25903c62b4cc88d494516d97325c06ca316b9d92/Square-Partitions/cylinder-double-bubble-phase-topology-3369/theorem.md).
* [N] [An annulus that pinches into three disks: the labeled torus double-bubble diagram](https://github.com/blakestone-x/math/blob/48d2304b367b6687fa25de7dc0a37cc5b705b7f0/Square-Partitions/torus-labeled-phase-annulus-3372/theorem.md).
* [S] [Saddle points of double-bubble profiles and exact minimizers on thin three-tori](https://github.com/blakestone-x/math/blob/7c2ccb5c3fe8b0d029be82e08ca9b32be83c7c86/Square-Partitions/double-bubble-thin-three-tori-saddle-3375/theorem.md).
* [BV] L. Ambrosio, N. Fusco, D. Pallara, *Functions of Bounded Variation
  and Free Discontinuity Problems*, Oxford, 2000, Chapters 3–4,
  in particular Theorem 4.17 (local structure of Caccioppoli partitions;
  [restated here, Theorem 3.1](https://arxiv.org/pdf/1904.06305#page=7)).
* [A] M. Carrión-Álvarez, J. Corneli, G. Walsh and S. Beheshti,
  [Double bubbles in the 3-torus](https://arxiv.org/pdf/math/0208120),
  §§2–3, and [author-hosted version](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf),
  pp. 81–84.

The local result does not address ties of the largest areas or ties
with other base types. No sharpness of the stability range, description
of the nonproduct co-minimizer, historical priority, external peer
review or formal verification is asserted.
