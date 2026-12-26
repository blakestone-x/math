# Nonconstancy of the outgoing Taylor radius

26 December 2026

The proposed subharmonic argument works. I obtain the following
result under the assumptions and notation of radius.tex and
picard.tex.

**Claim.** For each fixed \(m>1\), \(R_g\) is nonconstant if
the singularities of \(\omega\) are all poles. The same conclusion
holds for \(d=0\) and every finitely supported positive deduction
law, including a single atom. In particular it holds at every
allowed spacing for finitely supported deductions. All constants
may depend on the model.

Here is a proof. A final section gives a version of the essential
singularity argument for certain infinite supports with an atom.

## Consequences of a constant radius

Suppose \(R_g\equiv R\). The distance theorem gives \(0<R<\infty\)
and the strip \(|\Im\theta|<R\) is disjoint from the recorded
events \(\mathcal B\). Every trajectory escapes there by the
argument using Montel's theorem in radius.tex. For any real \(x\)
there is a sequence of events approaching distance \(R\) from \(x\).
Their imaginary parts have modulus at least \(R\), so their real
parts tend to \(x\) and their imaginary parts have modulus tending
to \(R\). Using conjugation shows
\[
                 \{x+iR:x\in\mathbb R\}\subset\overline{\mathcal B}.
\]
The conjugation symmetry follows from the real analytic map and
the negative-time construction. The singular set is invariant by
conjugation by uniqueness of the single-valued continuation.

Work near a fixed compact interval of this line. Start at a
sufficiently negative fixed index \(i_0\) so that all earlier
states are holomorphic and regular throughout a bounded
neighborhood of the interval, and there is a common initial
bound. Let \(R_0\) be the threshold of the complex escape estimate
for that bound. If a boundary point has a regular finite history
with \(|u_j|>R_0\), nearby parameters also have regular histories
and exceed the threshold. They escape and encounter no later
events. This contradicts membership of the boundary point in
\(\overline{\mathcal B}\). The same observation applies to any
shorter interval or smaller neighborhood.

## Exclusion of finite events on the line

A first zero of \(u_j\) at the boundary would occur at a zero of
\(\omega(s_j)\). As in picard.tex, choose a small disk about this
value of \(s_j\) on which the modulus of the multiplier is below
\(1/2\). For nearby parameters the starting point \(s_j\) lies
in the half disk and \(2a|u_j|\) is smaller than half its radius,
where \(a=m-1\). All future states remain bounded by geometric
summation. This contradicts escape in the adjacent strip.

At a first pole hit \(s_j=\zeta\), \(u_{j-1}\ne0\), and \(s_j\)
is holomorphic and nonconstant near the hitting point. The hit
is isolated at this step, and \(u_j=u_{j-1}\omega(s_j)\) tends
to infinity throughout a deleted neighborhood. In particular
nearby points of the line have regular history and exceed the
escape threshold. This is impossible. This proves the required
exclusion for the meromorphic case.

### Essential singularity at zero for \(d=0\)

Write
\[
        \omega(s)=m\sum_{\ell=1}^N p_\ell e^{-z_\ell/s},
           \qquad p_\ell>0,\quad z_\ell>0 ,
\]
with distinct costs. Suppose \(s_j(\theta_0)=0\) is the first
hit on a given trajectory at \(\theta_0=x_0+iR\).
Set \(U=u_{j-1}(\theta_0)\ne0\). The function \(s_j\) is
holomorphic through \(\theta_0\) and has some positive order
\(k\) there. The preceding history is regular in a neighborhood.

First, no direction from \(\theta_0\) into the strip can have
\(\Re(1/s_j)\ge c/|s_j|\) along it for all sufficiently small
displacements with some \(c>0\). In fact put \(s=s_j\) and
choose \(0<\eta<1/2\) with \(\eta/(1-\eta)<c/2\). Throughout
\(|s'-s|\le\eta|s|\) one then has
\[
       \Re(1/s')\ge c/(2|s|),\qquad
       |\omega(s')|\le m\exp(-c\min z_\ell/(2|s|)).
\]
For small \(s\) this gives both \(|\omega(s')|<1/2\) throughout
the disk and \(2a|u_j|<\eta|s|\), since \(u_{j-1}\) is bounded.
All further steps stay in the disk by the same geometric
summation. The resulting bounded orbit inside the strip is
impossible.

Write \(h=\theta-\theta_0\). If the leading term of \(1/s_j\)
is \(A h^{-k}\), the direction test is
\(\Re(Ae^{-ik\phi})>0\) for some \(-\pi<\phi<0\). This holds
for \(k\ge2\) and for \(k=1\) unless \(A=iA_0\) with \(A_0>0\).
Thus only the following simple tangency remains, on the boundary
itself for real \(t\to0\),
\[
        \frac{1}{s_j(\theta_0+t)}
                     =\frac{i A_0}{t}+B+O(t).
\]

The cluster set of \(u_j(\theta_0+t)\) as \(t\to0^-\) contains
a strictly negative real number. To see this, write the costs as
\(z_\ell=\sum_{\nu=1}^q a_{\ell\nu}\beta_\nu\), where the
\(\beta_\nu\) are linearly independent over the rationals and
\(a_{\ell\nu}\in\mathbb Z\), obtained by clearing denominators in
a rational basis. Choose integers \(b_\nu\) nearest to
\(L\beta_\nu\) with \(L\) large. Then
\(n_\ell=\sum_\nu a_{\ell\nu} b_\nu=Lz_\ell+O(1)\)
are positive and distinct for sufficiently large \(L\).
The torus trajectory \((e^{i\beta_\nu T})_\nu\) visits every
open set at arbitrarily large positive \(T\). This follows
by averaging characters over \(0\le T\le X\) and using uniform
approximation of continuous functions by trigonometric polynomials.
Taking \(T=-A_0/t-\Im B\), the cluster set therefore contains
the complete image of the unit circle by the polynomial
\[
     P(w)=U m\sum_{\ell=1}^N
                   p_\ell e^{-z_\ell\Re B} w^{n_\ell}.
\]
Indeed for \(w=e^{iy}\) use simultaneous limiting phases
\(e^{i b_\nu y}\). The polynomial is nonconstant with \(P(0)=0\).
Its image of the open unit disk is bounded and contains a
neighborhood of zero by the open mapping theorem. The negative
real ray therefore meets its boundary at a nonzero point.
The boundary is contained in \(P(\{|w|=1\})\), by compactness
and openness. This proves the cluster claim.

Choose a sequence of such nearby boundary points with
\(u_j\to-c_0<0\), \(s_j\to0\), \(s_j\ne0\). Then
\[
          s_{j+1}\to -a c_0,\qquad
          u_{j+1}\to -c_0\omega(-a c_0).
\]
Both limits are strictly negative. Every negative real argument
has \(\omega(s)>m>1\). Consequently the limiting real trajectory
from this step stays strictly negative and grows in modulus
at least geometrically in its second coordinate. At a fixed
finite subsequent step it exceeds \(2R_0\). The finitely many
transforms leading there are regular at their limiting negative
arguments. For large sequence indices we therefore have regular
history up to a step with \(|u|>R_0\) at a point of the line.
This contradicts the closure property. No essential hit can
occur there either.

## A contradiction from the growth inside the strip

For all boundary points of the fixed line interval and all
\(j\ge i_0\), \(|u_j|\le R_0\). The \(s_j\) are uniformly bounded
as well. To see this choose \(M\) in the escape proof large enough
for the initial bound and \(|\omega(s)|\ge r>1\) on \(|s|>M\).
If \(i\) is the last index at or before \(j\) with \(|s_i|\le M\),
then \(|u_k|\le |u_j|r^{k-j}\) from \(i\) to \(j\), giving
\[
                 |s_j|\le M+aR_0/(r-1).
\]
Fix \(\zeta\in\Sigma\) and take \(C\) strictly larger than the
uniform bound for \(|s_j-\zeta|\) on the interval. On a small
disk centered there define
\[
      W_j(\theta)=\frac1j\log^+
                  \frac{|s_j(\theta)-\zeta|}{C}
                    \qquad (\Im\theta<R,\ j\ge1)
\]
and extend by zero on and above the line. Each function is
continuous and subharmonic since for fixed \(j\) it is already
zero in a relative neighborhood of each boundary parameter.
It converges pointwise to \(\log m\) below the line by escape
and to zero above.

In the strip, \(v_i=(s_{i+1}-\zeta)/(s_i-\zeta)\) omits zero
and one. The classical Schottky bound on disks tangent to the
line gives \(\log^+|v_i|\le C_1/y\) at depth \(y=R-\Im\theta\),
uniformly over \(i\ge i_0\) and a shorter horizontal interval.
Indeed disk centers a fixed depth below the line form a compact
subset of the strip, on which \(v_i\to m\) uniformly. The
weaker estimate \(C_1 y^{-C_2}\) is enough, and admits the
following elementary derivation.

For a holomorphic function \(v\) omitting zero and one on
the unit disk, if \(|v|\le1\) somewhere in the closed disk of
radius \(3/4\), its modulus is uniformly bounded on the
half-disk by Montel and Hurwitz. A subsequential meromorphic
limit cannot be identically infinite and has no isolated poles
by applying Hurwitz to \(1/v\). Otherwise \(\log|v|\) is positive
harmonic on the disk of radius \(3/4\), and Harnack gives
\(\sup_{|z|\le1/2}\log|v(z)|\le5\log|v(0)|\).
Rescale this alternative and halve the depth repeatedly using
disks of radius equal to the current depth. With one final
shorter step this gives the weaker estimate with
\(C_2=\log_2 5\). Multiplying the ratios from \(i_0\) to
\(j-1\), taking positive log and dividing by \(j\) gives
\(W_j\le C_3 y^{-C_2}\). Thus the integrals of \(W_j^p\) on
a smaller disk across the line are bounded uniformly for
\(0<p<1\) with \(p C_2<1\).

Scale that disk to unit size, with continuity on its closure.
Put \(A_k=\max(1,\sup_{|z|\le1-2^{-k-1}}W_j(z))\).
The area mean inequality on disks of radius \(2^{-k-2}\)
gives \(A_k\le C_4 4^k A_{k+1}^{1-p}\) by the uniform bound
on \(\int W_j^p\). Iterating the logarithm gives
\[
         \log A_0 \le
          \sum_{k\ge0}(1-p)^k(\log C_4+k\log4)<\infty
\]
since the terminal term tends to zero for each fixed \(j\).
This bound is uniform in \(j\). The area mean inequality on
a small disk centered below the line and crossing the line
now passes to the limit by dominated convergence. The limiting
value at its center is \(\log m>0\), strictly greater than
its average. This is impossible.

The same proof excludes an interval of constancy. At every
interior point \(x\) of such an interval a nearest point of
\(\overline{\mathcal B}\) must have real part \(x\), or moving
the center toward that real part decreases the distance.
This yields the same top line segment and escaping lower
rectangle as in variation.tex.

## Further classes of essential singularities

The averaging proof in variation.tex generalizes the argument
with the polynomial to any deduction law with at least one
atom and all exponential moments. I independently checked this
proof in variation-enhanced.md. The following extension treats
some cases with **no atoms**. It uses the same contradiction
from the subharmonic functions once all finite hits are excluded.

**Additional claim.** For \(d=0\), if the law has all positive
exponential moments and \(Q(x)=o(1/x)\) as \(x\to+\infty\),
then \(R_g\) is constant on no interval of positive length.
In particular this includes an arbitrary bounded positive law
bounded away from zero, with or without atoms. The proof below
uses the atom result in variation.tex for the case of atoms.

Put \(F(w)=\mathbb E e^{wZ}\) in this section only. This is an
entire function. At a first hit of zero on the segment, the
directional trapping argument above still applies. On every
sector with \(\Re(1/s)\ge c/|s|\) the bound
\(mQ(c/(2|s|))=o(|s|)\) on the perturbation disk is enough.
Consequently
\[
       1/s_j(\theta_0+h)=iA/h+B+O(h),\qquad A>0 .
\]
Set \(w=-1/s_j\). The inverse branch of this coordinate for
large \(|w|\) is
\[
             h=-iA/w+O(1/|w|^2).
\]
The entire half-plane \(\Re w\ge c\) for sufficiently large
fixed \(c\) corresponds to parameters strictly below the
segment, since \(\Im h=-A\Re w/|w|^2+O(1/|w|^2)\).
It follows that \(F\) has no zeros on this half-plane, because
\(u_j=m u_{j-1}F(w)\) cannot vanish there.

If the support is unbounded, take \(w=T\to+\infty\) real.
The depth is comparable to \(1/T\), and
\[
              v_j=1-a m u_{j-1} T F(T).
\]
As \(u_{j-1}\to U\ne0\), the classical Schottky estimate for
this fixed ratio on a tangent disk gives
\(\log F(T)=O(T)\). This is impossible, since for every fixed
\(M\), \(F(T)\ge e^{MT}\mathbb P(Z>M)\). Here applying the standard
Schottky estimate
\(\log^+|v(z)|\le (1+|z|)(C+\log^+|v(0)|)/(1-|z|)\)
after rescaling suffices. The weaker power estimate above
alone would not establish this unbounded-support case.

Now assume the law has no atoms and \(b=\sup\operatorname{supp} Z\)
is finite. On the zero-free half-plane we have the key bound
\[
                         \Re\frac{F'(w)}{F(w)}\ge b/2 .
\]
Here is a proof. Fix any \(c\) in the interior of that half-plane
and use \(z=x+iy\), \(x>0\). Put
\[
 H(z)=b x-\log|F(c+z)/F(c)|,\qquad
 L(z)=-\log|F(c-z)/F(c)|.
\]
The first is nonnegative harmonic and the second is nonnegative
superharmonic, allowing \(+\infty\) at zeros. Nonnegativity
uses positivity of the tilted law and \(0<Z\le b\). The two
functions have identical continuous data at every finite point
of the imaginary boundary by conjugation. There is no mass at
infinity in the positive harmonic representation of \(H\),
since \(H(x)/x\to0\) along the real axis by
\(\log F(c+x)/x\to b\). For detail, map the unit disk to the
half-plane by \((1+\xi)/(1-\xi)\). Weak limits of the boundary
measures with densities \(H((1+r e^{it})/(1-r e^{it}))\)
relative to \(dt/(2\pi)\) represent \(H\) by the disk Poisson
formula. Their total masses are \(H(1)\), and the limit measure
has exactly the given density off \(\xi=1\) by continuity.
An atom of mass \(q\) at \(1\) would give \(H(x)\ge q x\) on
the positive real axis, so it is absent. The positive
superharmonic function \(L\) dominates the Poisson integral
of the finite boundary data by its supermean inequality on
increasing disks and Fatou's lemma. Hence \(L\ge H\).
It follows that
\[
    \log|F(c+x+iy)|-\log|F(c-x-iy)|\ge b x.
\]
Use conjugation in the second term and differentiate at
\(x=0^+\) to obtain the bound at \(c+iy\). This works at
every such \(c\).

Fix \(c\) inside the half-plane, and let \(T_0>4\pi/b\)
be a fixed window length. For every small fixed \(\delta>0\)
there are intervals of length \(T_0\) at arbitrarily large
positive heights on which
\[
                         |F(c+iy)|<\delta .
\]
Indeed the mean square on \([0,T]\) tends to zero by averaging
the exponentials of differences of two independent variables
under the finite tilted measure, whose diagonal has mass zero.
A uniform Lipschitz bound follows from bounded support. If
every consecutive window of length \(T_0\) far out contained
a value of modulus at least \(\delta\), each would contribute
a fixed positive amount to the integral by that Lipschitz bound.

On each such interval there is a unique \(x(y)>c\) with
\(|F(x(y)+iy)|=\delta\), since the logarithm of the modulus
has horizontal derivative at least \(b/2\). Along this smooth
curve the derivative of a continuous argument of \(F\) is
\[
             \frac{|F'/F|^2}{\Re(F'/F)}\ge b/2 .
\]
This follows by differentiating the constant logarithmic
modulus and using the Cauchy–Riemann equations. The argument
therefore increases by more than \(2\pi\), so one can realize
\(mU F(w)=m|U|\delta>0\) on each window. As the windows tend
to infinity the corresponding parameters approach \(\theta_0\)
from below. We have \(s_j\to0\) and \(u_j\to p=m|U|\delta\).
The next state tends to \((a p,p\omega(a p))\). This is a
strictly trapping state for sufficiently small fixed \(\delta\),
by exactly the trapping disk in variation.tex. This contradicts
escape in the open rectangle and excludes the first hit for
the nonatomic bounded case as well.

The argument for nonatomic bounded laws uses \(Q(x)=o(1/x)\)
only to force tangency with the specified sign. Without that
assumption this note makes no claim for a general nonatomic
law that has substantial mass arbitrarily near zero.
