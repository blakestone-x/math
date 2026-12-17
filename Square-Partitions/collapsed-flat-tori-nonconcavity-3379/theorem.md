# Nonconcavity of double-bubble profiles on collapsed flat tori in every dimension

Let \(Y=\mathbb R^{k+2}/\Lambda\) be a flat torus, \(k\ge1\), and
\(\lambda_1\le\cdots\le\lambda_{k+2}\) its successive lattice minima:
\(\lambda_i\) is the least radius containing \(i\) independent periods.
Write \(I_Y\) for the least total interface measure enclosing two
prescribed volumes, counting each interface once, equivalently half
the sum of the perimeters of the three chambers. We use finite-perimeter
partitions with equality up to null sets.

**Theorem.** If
\[
           \rho:=\sqrt{\lambda_1^2+\cdots+\lambda_k^2}
                        \ \le\ \lambda_{k+1}/1001,           \tag{1}
\]
then \(I_Y\) is **not jointly concave**. No orthogonality or splitting
assumption on the period lattice is needed. In dimension three the
condition is simply \(\lambda_1\le\lambda_2/1001\).

We give a strict midpoint violation at explicitly prescribed volumes.
The criterion is sufficient, not asserted optimal. In particular it
does not settle the cubic three-torus concavity question discussed
in [S]. The proof combines a reusable thin-product estimate with a
comparison that permits arbitrary shear. A finite cover is used only
for a lower bound; there is no assumption that minima lift to minima.

## 1. A lower support that survives any number of short circles

Allow zero chamber volumes for this paragraph, defining the profile by
the same infimum with empty chambers permitted. Let \(M\) be any closed
Riemannian manifold and suppose \(I_M\ge Q\) throughout the volume
triangle for a quadratic function on the two independent volumes with
Hessian \(-K\,\mathrm{Id}\), \(K>0\). Let \(B>0\) bound \(Q\) above.
For a circle of circumference \(\eta\), if
\[
                          \eta^2KB<8,                       \tag{2}
\]
then for every volume pair \(u\) in this triangle
\[
                  I_{M\times S^1_\eta}(\eta u)\ge\eta Q(u).
                                                               \tag{3}
\]
At a positive contact \(I_M(u)=Q(u)>0\) attained on the base,
all minimizers upstairs are exactly the products of base minimizers.

To prove this, take \(Q_0=Q(u)>0\), since otherwise the inequality
is automatic. It suffices to consider a partition of perimeter
\(P\le\eta Q_0\). Write \(H,V\) for half the sums of horizontal and
vertical total variations, and \(\alpha\) for the measure in \(M\) of
the fibers occupied by more than one label in positive length. As in
[S, §2], BV slicing and the triangle inequality give
\[
 P^2\ge H^2+V^2,\qquad V\ge2\alpha,\qquad
 H\ge\int_{S^1_\eta} I_M(u(s))\,ds ,
\]
where \(u(s)\) are the slice volumes with mean \(u\).
In the last bound one can equivalently integrate the perimeter of
each slice and bound that directly below by \(Q(u(s))\).
Each component of \(u(s)\) varies almost everywhere within an interval
of length \(\alpha\): outside the mixed fibers labels are constant
along almost every fiber. Thus each component has variance at most
\(\alpha^2/4\), by comparison with the midpoint of its range.
Expanding \(Q\) and integrating gives
\[
 H\ge\eta(Q_0-K\alpha^2/4)>0
\]
by \(\alpha\le\eta Q_0/2\) and (2). Squaring,
\[
 P^2\ge\eta^2 Q_0^2+
       (4-\eta^2 K Q_0/2)\alpha^2+\eta^2K^2\alpha^4/16 .
\]
Hence \(\alpha=0\), so the partition agrees almost everywhere with a
single base partition times the circle. Its perimeter is at least
\(\eta Q_0\); at contact, equality is precisely base minimality.

The new support \(v\mapsto\eta Q(v/\eta)\) has Hessian
\(-(K/\eta)\,\mathrm{Id}\) and upper bound \(\eta B\). Their product
\(KB\) is unchanged. Thus (3) iterates over *arbitrarily many* circle
factors satisfying (2), with no loss of volume neighborhood or
dimension-dependent bound on the number of factors.

## 2. Three base evaluations

Let \(X\) be any flat two-torus of systole one and \(J=I_X\). In
\[
                  .19<m<.23,\qquad .23<n<.27              \tag{4}
\]
we know from [S, §3] that \(J\) is the analytic standard-chain score
\(C\), with \(J<2.92,\ \|D^2 J\|_{\mathrm{op}}<2000\), and
\(0<J_m<4,\ 0<J_n\le2\). Indeed there \(z>.28\) and
\(J_m=2\sin(v_-)/z\le1/z\). In particular \(|\nabla J|<5\).
Use the two endpoints and their midpoint
\[
  u_-=(.193,.233),\qquad u_+=(.219,.267),\qquad
  u_0=(.206,.250).
\]

For either endpoint \(u\) define
\[
 Q(v)=J(u)+\nabla J(u)\cdot(v-u)-330000|v-u|^2 .
\]
This is a **global** lower support. For \(|v-u|<.003\) the segment
is in (4), so use Taylor's inequality. For \(r=|v-u|\ge.003\) we
have \(Q(v)\le2.92+5r-330000r^2<0\). Completing the square gives
\(Q<3\) everywhere. With \(\eta=.002,\ K=660000,\ B=3\), the
left side of (2) is \(7.92<8\). Thus, for
\(Z=X\times(S^1_\eta)^k\), both endpoints satisfy
\[
                  I_Z(\eta^k u)=\eta^k J(u),               \tag{5}
\]
by the iterated lower bound and the product competitor.

Here are rational data for the three evaluations. Each listed score
differs from \(J(m,n)\) by less than \(10^{-9}\).

| \(m\) | \(n\) | trial \(x\) | trial \(y\) | score |
|:---|:---|:---|:---|:---|
| .193 | .233 | .334304720321 | .536329936757 | 2.7638766283 |
| .219 | .267 | .394024521203 | .539782852616 | 2.8836087065 |
| .206 | .250 | .364165058792 | .538107966193 | 2.8237406324 |

For reproduction, let \(z=1-y,\ \beta=\pi/6,\)
\(\delta=\arctan((y-z)/(\sqrt3+2yz/x)),\ v_\pm=\beta\pm\delta\).
With \(M(v)=(v-\sin v\cos v)/(2\sin^2v)\) and \(D(v)=v/\sin v\),
the trial quantities from [T, (1)] are
\[
 \begin{aligned}
 m'&=xz+z^2M(v_-)+x^2M(\delta),\\
 n'&=xy+y^2M(v_+)-x^2M(\delta),\\
 C'&=2[xD(\delta)+yD(v_+)+zD(v_-)] .
 \end{aligned}
\]
In every row the absolute errors of \((m',n',C')\) relative to the
displayed masses and score are each \(<10^{-10}\). These finite
inequalities can be checked by rational interval operations rounded
outward to a grid of \(10^{-35}\), using integer square roots on the
scaled grid and
\[
 3.141592653589793238462643383279<\pi<
 3.141592653589793238462643383280 .
\]
For sine and cosine use terms indexed \(0,\ldots,19\) of their Taylor
series at zero. For arctangent use the terms
\((-1)^j u^{2j+1}/(2j+1)\) for \(0\le j\le16\).
All arguments are in \((0,1)\); add an error interval bounded in
absolute value by the first omitted term. The short chart is unique
on (4), hence \(C'=J(m',n')\). The two derivative bounds above
give the indicated \(10^{-9}\) error for the desired \(J(m,n)\).
In particular, by squaring positive rational bounds,
\[
 \sqrt{1-\tfrac43\,10^{-6}}\,
          \frac{J(u_-)+J(u_+)}2-J(u_0)>1.4\cdot10^{-7}.      \tag{6}
\]

## 3. A reduced lattice with controlled shear

Choose \(k\) independent periods \(b_i\) of lengths \(\lambda_i\)
successively by taking a shortest period outside the span of those
already chosen. Indeed the chosen lengths are nondecreasing, and a set
of \(i\) independent periods of length at most \(\lambda_i\) contains
one outside the preceding span. Put \(W=\operatorname{span}(b_i)\),
\(\Gamma=\Lambda\cap W\), \(\Gamma'=\sum_i\mathbb Z b_i\).
The latter has finite index \(d\) in \(\Gamma\). Orthogonal projection
of \(\Lambda\) onto \(W^\perp\) gives a rank-two lattice since \(W\)
is spanned by lattice vectors (equivalently extend a basis of the
primitive sublattice \(\Gamma\) to one of \(\Lambda\)).
Denote its shortest nonzero length by \(\ell\).

Each projected period has a lift with \(W\)-component of norm at most
\(\rho/2\). Indeed, for an arbitrary lift write this component as
\(\sum a_i b_i\). Independently round each \(a_i\) to one of its two
neighboring integers with mean \(a_i\). The expected squared length of
the error vector is at most \(\sum |b_i|^2/4\), since the centered
errors have vanishing cross terms. Some rounding realizes this bound,
and subtracting the rounded lattice vector preserves the projection.
A lift of a shortest projected period is independent of the first \(k\)
periods. Therefore
\[
  \ell^2+\rho^2/4\ge\lambda_{k+1}^2,\qquad
                       \rho/\ell<.001                       \tag{7}
\]
by (1).

From now on rescale all lengths by \(1/\ell\), retaining the same
letters for the scaled lattices and vectors. Write \(X\) for the
two-dimensional quotient of systole one and \(a\) for the covolume
of \(\Gamma\) in these units. The fibers \(W/\Gamma\) have volume
\(a\), so pulling back a base partition gives
\[
                       I_Y(a u)\le aJ(u).                    \tag{8}
\]
Here and below \(I_Y\) uses the rescaled metric. Formula (8) follows
from local orthogonal product coordinates and does not assume the
bundle has a global product section.

In orthonormal coordinates in \(W^\perp\), take a reduced basis
\(e_1=(1,0),\ e_2=(r,s)\), \(|r|\le1/2,\ s\ge\sqrt3/2\).
The shortest period is primitive; subtract a multiple of it from a
complementary basis vector to get this choice. Choose lifts
\((e_i,w_i)\) with \(|w_i|\le .001/2\) by (7). Let \(p:W^\perp\to W\)
be the linear map \(p e_i=w_i\). The norms of its two columns in
orthonormal coordinates are bounded by \(.001/2\) and
\(.001\sqrt3/2\), using \((w_2-rw_1)/s\) for the second. Thus
\(\|p\|_{\mathrm{op}}\le.001\).
Write \(D_0:\mathbb R^k\to W\) for the matrix with columns \(b_i/\eta\).
By its Frobenius norm and (7), \(\|D_0\|_{\mathrm{op}}\le1/2\).

## 4. Comparing a cover to a rectangular product

Let \(\widetilde Y\) be the flat torus with lattice generated by
\(\Gamma'\) and the two chosen lifts. Its degree over \(Y\) is \(d\),
since projection is still onto the full quotient lattice and the
kernel has changed from \(\Gamma\) to \(\Gamma'\).
The following linear map descends to a diffeomorphism from \(Z\) of
(5) onto \(\widetilde Y\):
\[
               L(x,s)=(x,px+D_0s),\qquad
                  |\det L|=d a/\eta^k .
\]
For a normal vector \((u,v)\) in the product coordinates, set
\(w=D_0^{-T}v\). Then
\[
 \begin{aligned}
 |L^{-T}(u,v)|^2
 &=|u-p^T w|^2+|w|^2\\
 &\ge (1-\tfrac43\,10^{-6})|u|^2+\tfrac14 |w|^2\\
 &\ge (1-\tfrac43\,10^{-6})(|u|^2+|v|^2).
 \end{aligned}
\]
The first inequality uses \(2\cdot.001|u||w|\le
(4/3)10^{-6}|u|^2+(3/4)|w|^2\), and the second uses
\(|w|\ge2|v|\). For finite-perimeter chambers the interface measure
under \(L\) has factor \(|\det L|\,|L^{-T}\nu|\) on a unit polar
normal \(\nu\), directly by changing variables in the distributional
derivative and taking total variation.

Take **any** competitor on \(Y\) at volumes \(a u\) for either endpoint
pair in (5). Its full lift to \(\widetilde Y\) has \(d\) times its
volumes and perimeter, by local isometry. Its inverse image in \(Z\)
has volumes \(\eta^k u\), so its perimeter is at least \(\eta^k J(u)\).
Consequently
\[
          I_Y(a u)\ge a\sqrt{1-\tfrac43\,10^{-6}}\,J(u)
                     \qquad (u=u_-,u_+).
\]
Only this direction of cover comparison is used. Applying (8) at the
midpoint \(u_0\), and then (6), proves
\[
      \frac{I_Y(a u_-)+I_Y(a u_+)}2-I_Y(a u_0)
                        >1.4\cdot10^{-7} a .
\]
Rescaling back preserves the strict sign. In the original metric the
three volume pairs are \(\ell^{k+2}a u_-,\ \ell^{k+2}a u_+\) and
their midpoint, where \(a\) is the normalized fiber volume of §3.

## Sources and scope

* [S] [Saddle points of double-bubble profiles and exact minimizers on thin three-tori](https://github.com/blakestone-x/math/blob/7c2ccb5c3fe8b0d029be82e08ca9b32be83c7c86/Square-Partitions/double-bubble-thin-three-tori-saddle-3375/theorem.md).
* [T] [The two triple points and all phase transitions of the cylindrical double bubble](https://github.com/blakestone-x/math/blob/25903c62b4cc88d494516d97325c06ca316b9d92/Square-Partitions/cylinder-double-bubble-phase-topology-3369/theorem.md).

The result concerns profiles as functions of both volumes and is not a
claim about the ordinary one-volume isoperimetric profile. No novelty,
external peer review or formal verification is asserted.
