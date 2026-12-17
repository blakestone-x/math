# Two switches along the small-volume edge of the cubic three-torus

## Results

In \(\mathbb R^3/\mathbb Z^3\), let \(I_v(a)\) be the minimum interface
area for a finite-perimeter partition into chambers \(A,B,E\) of
volumes \(a,b=1-a-v,v\), respectively, counting each interface once.
Assume \(0<a\le b\). No assumption \(v\le a\) is needed.
As usual we identify partitions up to null sets. Set
\[
 B_0(s)=(36\pi)^{1/3}s^{2/3},\qquad
 G(s)=2\sqrt{\pi s},\qquad \sigma=3(5\pi/12)^{1/3}.
\]
Use “standard” for a Euclidean standard double bubble of bounded
volumes \(a,v\), projected isometrically in local flat coordinates
with no identifications in its closure. Use “slab lens” for the exact
configuration of [S], with \(E\) the round lens.

**Theorem.** For every sufficiently small \(v>0\) there are two
thresholds
\[
 \begin{aligned}
 a_s(v)&=4\pi/81-v/2+O(v^{4/3}),\\
 a_c(v)&=1/\pi-v/2+O(v^{4/3}).
 \end{aligned}                                               \tag{1}
\]
The second is the slab-lens threshold of [T]. As \(a\) increases:

* Below \(a_s\), every minimizer is standard. At \(a_s\) standard
  and nonstandard minimizers coexist.
* Between the thresholds no minimizer is standard or a slab lens.
  In this range and at either endpoint, call a minimizer of neither
  form a **middle minimizer**. At each endpoint there is at least one.
  For any sequence of middle minimizers with \(v\to0,\ a\to\alpha\),
  after extraction \(A\) converges in measure to a round straight tube
  of volume \(\alpha\) about a shortest closed geodesic.
* At \(a_c\) a slab lens also minimizes; above it every minimizer is
  a slab lens.

In the middle statement we do **not** assert that the finite-volume
shape or topology is the Cylinder Lens of [A], nor exclude transitions
between different middle geometries.

Uniformly for \(a\ge\eta\) with any fixed \(\eta>0\),
\[
 I_v(a)=\min\{B_0(a+v/2),G(a+v/2),2\}
                         +\sigma v^{2/3}+O_\eta(v^{4/3}).    \tag{2}
\]
There are corners at both thresholds, with the following one-sided
derivatives in \(a\) as \(v\downarrow0\):
\[
 \begin{array}{c|cc}
        &D_- I_v&D_+ I_v\\ \hline
  a_s(v)&6+o(1)&9/2+o(1)\\
  a_c(v)&\pi+o(1)&0 .
 \end{array}
\]
Moreover for every sufficiently small \(v>0\), **no minimizing
partition anywhere on this edge has a nonzero translation period**.
This excludes even finite-order translations, not just circle actions.

The proof uses the sharp tube estimate and deformation of [T]. We
give the changes needed when the competing single-chamber shape
is a sphere instead of a slab. The known small-cluster result [N]
is used at the corner where \(a\) also tends to zero.

## 1. The Euclidean price, including its derivatives

Let \(F(a,v)\) denote the Euclidean standard double-bubble area,
with \(F(a,0)=B_0(a)\). By [H] it is the minimum in Euclidean
three-space, attained only by standard bubbles. We need
\[
             F(a,v)=B_0(a+v/2)+\sigma v^{2/3}+O(v^{4/3})
                                                               \tag{3}
\]
for \(a\) in a compact subinterval of \((0,\infty)\).
The remainder is \(v^{4/3}\) times a function analytic in \(a,v^{1/3}\)
locally at \(v=0\); the estimates can therefore be differentiated.

For a cap of base radius \(\rho\), half-angle \(u\), let
\(z=\tan(u/2)\). Its height, enclosed segment volume and curved
area are
\[
 \rho z,\qquad \rho^3 U(z),\quad U(z)=\pi(3z+z^3)/6,\qquad
                         \pi\rho^2(1+z^2).
\]
For \(a\ge v\) put \(\theta=\pi/3\), \(0<\gamma\le\theta\), and
\[
  y=\tan(\gamma/2),\qquad z_\pm=\tan((\theta\pm\gamma)/2).
\]
The major outer cap of \(A\) has half-angle \(\pi-\gamma\).
The two caps forming \(E\) have half-angles \(\theta-\gamma\)
toward \(A\) and \(\theta+\gamma\) toward \(B\). These meet at
\(120^\circ\), as follows in a meridian plane from the three tangents
in [T, §2] at unit tensions. The volumes are
\[
       a=\rho^3[U(1/y)-U(z_-)],\quad
       v=\rho^3[U(z_-)+U(z_+)] .
\]
At \(\gamma=\theta\) the middle cap is flat and the volumes equal.
The ratio \(v/a\) varies continuously from zero to one, so all ratios
are obtained; [H, Proposition 2.1] gives standard uniqueness.

Set \(h=\rho/y\). At small \(y\), expanding the cap formulas gives
\[
 \begin{aligned}
 a+v/2&=\pi h^3(1+3y^2)/6+O(h^3y^4),\\
 v&=h^3 y^3\big[10\pi/(9\sqrt3)+O(y^2)\big],\\
 F&=\pi h^2\big[1+(1+8/3)y^2+O(y^4)\big].
 \end{aligned}
\]
In the first line the correction is
\(\rho^3[U(z_+)-U(z_-)]/2\); in the other lines the sums of the two
small-cap terms are even in \(y\). The map \((h,y)\mapsto(a,v^{1/3})\)
extends analytically with invertible derivative at \(h>0,\ y=0\),
using the positive cube root of \(U(z_-)+U(z_+)\). Since
\(B_0(a+v/2)=\pi h^2(1+2y^2+O(y^4))\) and
\(\sigma(10\pi/(9\sqrt3))^{2/3}=5\pi/3\), (3) follows.

For every sufficiently small \(v\) the standard competitor fits
throughout \(0<a\le(1-v)/2\). Indeed when \(a\) has a positive
limit the outer sphere radius \(\rho/\sin\gamma\) tends to
\((3a/(4\pi))^{1/3}\) evaluated at the limit, at most
\((3/(8\pi))^{1/3}<1/2\). The two small caps lie within \(O(\rho)\)
of a point on this sphere, and \(\rho\to0\). Thus the whole bubble
lies in a ball of radius less than \(1/2\). If instead \(a\to0\)
too, order the two volumes so the larger plays the role of \(a\)
in the formulas. Then \(h^3\le6(a+v)/\pi,\ y\le1/\sqrt3\),
and \(z_\pm\le\sqrt3\). The diameter is \(O(h)\): the major sphere
radius is \(h(1+y^2)/2\), and the smaller cap heights and base radius
are at most \(h\) (if a cap is major, its half-angle is at most
\(2\pi/3\), so its radial extent is at most \(2\rho/\sqrt3\)).
These two sequential checks give uniform embedding, in any orientation.
In particular \(I_v(a)\le F(a,v)\).

## 2. A ball limit forces an exact standard bubble

For a sequence \(v\to0,\ a\to\alpha>0\), suppose \(A\) of a
minimizer tends in measure to a round ball with radius less than
\(1/2\). Then the minimizer is eventually standard. Choose fixed
radii between that radius and \(1/2\). Cut on a concentric sphere
at an intermediate radius, discarding the portion of \(A\cup E\)
outside it into \(B\), as in [T, §3]. If \(w=o(1)\) is the removed
volume and \(a',v'\) the retained volumes, we may arrange
\[
                   I_v(a)\ge F(a',v')+c_0w^{2/3},\qquad
                   c_0=(36\pi)^{1/3}-1>\sigma .
\]
Indeed the outside volume as a function of radius is absolutely
continuous with negative derivative equal to cut area almost everywhere;
choose twice the cut area at most \(w^{2/3}\), possible over the fixed
interval by integrating the derivative of \(w^{1/3}\) or taking a
cut after extinction. Use [O] for the removed union and Euclidean
isoperimetry or [H] for the retained cluster, which lifts in a ball.
The two costs together add at most twice the cut area.

On the other hand (3) gives \(F_a=O(1)\) and
\(F_v=(2/3)\sigma v^{-1/3}+O(1)\) on a compact positive \(a\)
window. Integrating, including the possible endpoint \(v'=0\),
\[
       F(a,v)-F(a',v')\le Cw+\sigma(v^{2/3}-(v')^{2/3})
                               \le Cw+\sigma w^{2/3}.
\]
Since \(I_v(a)\le F(a,v)\), this excludes \(w>0\) for large indices.
The original cluster now lifts, and equality in [H] proves the claim.

If \(a\to0\) as well, [N, Theorems A and B] give connectedness
of the minimizing cluster and diameter \(O((a+v)^{1/3})\) for
the union of its two prescribed chambers, using compact Riemannian
\(T^3\) and two chambers. In particular no lower bound for the ratio
of the volumes is required. Lift in a ball and again use [H] and
the embedding of §1. This implication for two simultaneously small
volumes uses prior results, not a new solution of that corner case.

## 3. Extending the tube estimate to the sphere switch

Work on \(J=[.148,.34]\). For every \(a\in J\) the comparisons are
\[
   I_v(a)\le\min\{F(a,v),\
     G(a+v/2)+\sigma v^{2/3}+O(v^{4/3}),\ 2+\sigma v^{2/3}\}.
                                                               \tag{4}
\]
The middle bound is the bent lens of [T, §1], unchanged since
\(\sqrt{a/\pi}\) lies in a compact subinterval of \((0,1/2)\).
For any minimizer \(P(E)=O(v^{2/3})\) uniformly: twice the cost is
\(P(A)+P(B)+P(E)\), the one-chamber lower bounds at \(a,a+v\)
are given by \(\min(B_0,G,2)\), Lipschitz here, and (3)–(4) apply.

Take any sequence of middle minimizers on \(J\) with \(v\to0\);
extract so \(a\to\alpha\). Compactness, lower semicontinuity, (4)
and [O] force \(A\) to converge along a subsequence to a single-volume
minimizer at \(\alpha\), and the perimeters of the two large chambers
each converge to that minimum. A ball limit is impossible by §2 and a
slab limit impossible by [S, §§3–4], exactly as in [T, §1]. Hence the
limit is a straight round tube. We have
\[
             I_v(a)\ge G(a+v/2)+\sigma v^{2/3}-O(v^{4/3})    \tag{5}
\]
uniformly whenever a middle minimizer exists on \(J\).
Also for every fixed \(\delta>0\) the upper support of [T, (12)] holds
there: some \(p_a\) satisfies
\[
  |p_a-G'(a)|\le\delta,\qquad
  I_v(a+h)\le I_v(a)+p_a h+C_\delta h^2
                  \quad (|h|<h_\delta),                     \tag{6}
\]
for all sufficiently small \(v\) with common \(C_\delta,h_\delta\).

For precision, these are the changes in the proof of [T]:

1. The planar estimate [T, (7)] applies unchanged for planar bulk
   areas in \([.145,.36]\); its proof uses just positive lower and
   finite upper bounds for these areas. In the tube cut [T, §3] the
   limiting radius is still less than \(.38\). Use the Lipschitz
   single-volume bound \(\min(B_0,G,2)\) instead of \(\min(G,2)\)
   after the cut, and the matching least upper bound (4) before the cut.
   Thus again \(w=O(v)\) and \(P(E')=O(v^{2/3})\) in that notation.
   The retained slice areas \(|A'_t|\) and \(f(t)=|A'_t|+|E'_t|/2\)
   tend uniformly in essential supremum to \(\alpha\), so lie in
   \([.145,.36]\) eventually.
2. In [T, §4] use \(G\le2.2,\ |G''|\le16.1\) on this interval, by
   direct differentiation. The primitive \(\xi'=-2\pi^2(f-\bar f)\)
   still tends uniformly to zero. Hence
   \(z=\sqrt{1-\xi^2}\ge1-.51\xi^2\). The coefficient of
   \(H=\int(f-\bar f)^2\) in the bulk estimate is now at least
   \[
                (2-.51\cdot2.2)\pi^2-16.1/2>.6 .
   \]
   This is enough to absorb \(o(H)+O(\sqrt H\,v^{2/3})\) with
   remainder \(O(v^{4/3})\). All lens terms are unchanged.
3. The deformation [T, §5] requires just \(P(E)=O(v^{2/3})\) and
   convergence to a limiting tube with convergence of the individual
   perimeters, as above. Its normalized small-volume marginal still
   has an atom in a subsequential limit. The radial and axial fields
   therefore give (6) with the same uniformity argument.

These arguments also prove (2) throughout \(J\): if a middle minimizer
exists use (5), while the other two exact costs already obey the
lower bound by (3).

## 4. Locating the first threshold

All minimizers are standard uniformly for \(a\le .148\) when \(v\)
is sufficiently small. Otherwise take counterexamples with \(v\to0\)
and extract a limiting \(a\). For a zero limit use [N] as in §2.
For a positive limit strictly below \(4\pi/81\), the competitor
of §1 and single-volume theorem [O] force a ball limit by compactness;
then apply §2. For \(a\ge .17\), no standard bubble minimizes:
on \([.17,.34]\) the tube comparison wins strictly against \(F\)
by (3)–(4) and \(G(a)<B_0(a)\) there, with a uniform gap. For
\(a\ge .34\) the slab lens wins against \(F\) since \(B_0(.34)>2\).
This also proves (2) off \(J\) for \(a\ge\eta\), by [S] on the
upper interval.

It remains to see that the standard type is lost just once on
\(J_s=[.148,.17]\). Slab lenses are excluded here by (3) and
\(B_0(.17)<2\). By direct differentiation, for all sufficiently small
\(v\) on this interval,
\[
           F_a(a,v)>5.7,\qquad G'(a)<4.7 .
\]
At a point with a middle minimizer, (6) with \(\delta=1/4\) gives
\[
                  I_v(a+h)<F(a+h,v)
\]
for all sufficiently small **positive** \(h\) with \(a+h\in J_s\),
using \(I_v(a)\le F(a,v)\) and a uniform step size. Thus the set of
points having a middle minimizer extends **upwards** to the right
end by iteration. Let \(a_s(v)\) be its infimum. It lies in the
interior for small \(v\): the strict single-ball argument works up
to \(.15<4\pi/81\), and the strict tube comparison starting at
\(.16>4\pi/81\). Every point above the infimum in this interval
has \(I_v(a)<F(a,v)\), and below it all minimizers are standard.

At \(a_s\) equality with \(F\) is necessary, since strict inequality
would imply a middle minimizer and would persist to the left by (6).
There also exists a middle minimizer at \(a_s\). Indeed for all small
\(v\), the chambers \(A\) of middle minimizers in \(J_s\) stay a
uniform positive \(L^1\) distance from those of standard bubbles at
volumes in this window: otherwise take \(v\to0\) and extract tube
and ball limits, which are distinct. The standard bubbles converge
to balls by the cap description of §1 and compactness of the possible
centers. For fixed small \(v\), take middle minimizers approaching
\(a_s\) from above. Compactness and lower semicontinuity give a
minimizer at \(a_s\) since the limiting upper bound is \(F(a_s,v)\);
the separation excludes a standard bubble.

By (3)–(5) at coexistence,
\[
              B_0(a_s+v/2)-G(a_s+v/2)=O(v^{4/3}).
\]
The left function of \(a_s+v/2\) has its unique positive zero at
\(4\pi/81\), with derivative \(6-9/2=3/2\). This gives the first
location of (1). The left slope there is \(F_a(a_s,v)=6+o(1)\).
The right slope exists: for each fixed \(\delta>0\), (6) gives
upper quadratic supports with bounded slopes and common remainder
throughout the right-hand interval including the endpoint. As in
[T, §6], comparing at the two ends of a short interval gives continuity;
subtracting \(C_\delta a^2\) gives local concavity by midpoint
concavity. Applying (6) from \(a_s\) and from \(a_s+h\) bounds the
right slope within \(\delta\) of \(G'(a_s)\). Since
\(G'(4\pi/81)=9/2\), this proves its asymptotic. The second location,
coexistence, upper-region rigidity and second pair of slopes follow
from [T]. Together these prove all assertions except the one about
periods.

## 5. No translation periods, including discrete ones

For standard bubbles, the closed support of the union of the two
bounded chambers lifts to disjoint translates of a compact connected
set in an embedded ball. A translation preserving the partition
preserves this support; its lift must send one component to a lattice
translate of itself. A bounded nonempty set cannot be invariant
under a nonzero Euclidean translation, so the torus translation is
zero. For a slab lens apply the same argument just to the lens.

Suppose there were a sequence of middle minimizers with \(v\to0\)
and a nonzero translation period. Extract a limiting tube as above.
Use coordinates \((x,t)\in T^2\times T^1\) with axis \(t\).
Eventually every period must be **purely axial**. Otherwise, along
a subsequence a transverse coordinate of a period is nonzero. Some
integer multiple has that coordinate at distance at least \(1/3\)
from zero on its circle (take the first multiple of a representative
of absolute value \(<1/3\) reaching \(1/3\), or take the period itself).
Extract a convergent subsequence of these multiples. Its limit preserves
the tube by continuity of translations in \(L^1\), yet has nonzero
transverse component, impossible for an embedded disk cross-section.
The three volumes are distinct in this window for small \(v\).
In the other cases the support arguments also allow permutations
of equal-volume labels.

An axial period is preserved by the cut of [T, §3]. Thus in the
notation of [T, §§3–4] the retained small-chamber slice area \(e(t)\)
has a nonzero period modulo one. Its transformed variation satisfies
\[
                  |D(Q\circ e)|(T^1)\ge4[Q(M)-Q(m)] .
\]
Indeed for a rational period the circle traverses at least two
identical periods, each paying twice the range. An irrational period
forces constancy almost everywhere by density and translation
continuity. If the retained small volume is zero, simply use the
zero lens term below.

In the lens estimate of [T, §4], use this bound instead of twice the
range. The error \(4Q(m)\) is still \(O(v^{4/3})\); the main terms
now yield
\[
       2\sqrt{k_0/M}\,v'+2M|K|/k_0
                         \ \ge\ 2^{1/3}\sigma(v')^{2/3}.
\]
The bulk estimate is unchanged, with the constants from §3 above.
Undo the cut, retaining its full charge:
\[
 I_v(a)\ge G(a+v/2)+2^{1/3}\sigma(v')^{2/3}
           +c_0 w^{2/3}-Cw-O(v^{4/3}).
\]
Pick \(\sigma<c_1<\min(2^{1/3}\sigma,c_0)\). As \(w=o(1)\) and
\(v\le v'+w\), this is at least
\(G(a+v/2)+c_1v^{2/3}-O(v^{4/3})\), contradicting (4).
This proves the no-period assertion.

## Sources and limits

* [T] [The unique onset of the slab lens and the tube–slab transition layer](https://github.com/blakestone-x/math/blob/18b8c91d7aa20c3927e8998bb305bd35645ddfa2/Square-Partitions/cubic-tube-slab-onset-3387/theorem.md).
* [S] [The slab lens for one small chamber on the cubic three-torus](https://github.com/blakestone-x/math/blob/7a209c53fa87f82d79380a39346fa6d1b8b3869f/Square-Partitions/cubic-three-torus-slab-lens-3382/theorem.md).
* [O] OpenAI, [The Isoperimetric Conjecture for the Cubic Flat Three-Torus](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/article.pdf),
  Theorem 1.1, p. 1.
* [H] M. Hutchings, F. Morgan, M. Ritoré and A. Ros,
  [Proof of the double bubble conjecture](https://arxiv.org/pdf/math/0406017),
  Proposition 2.1 and Theorem 7.1.
* [N] S. Nardulli and A. Pratelli,
  [Connectedness properties of small minimal clusters in Riemannian or Finsler manifolds](https://arxiv.org/pdf/2504.20587v2),
  Theorems A and B (diameter and connectedness).
* [A] M. Carrión-Álvarez, J. Corneli, G. Walsh and S. Beheshti,
  [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf),
  Figures 1–2 and Conjectures 3.3–3.5.

A December 17, 2026 screen for small-chamber and cylinder-lens
transitions located the sources above. No priority, formal verification
or external peer review is claimed. In particular this is **not** the
first switch for nearly equal small chambers growing together
([A, Conjecture 3.5]); here \(v\) remains small while \(a\) crosses
a fixed positive range.
