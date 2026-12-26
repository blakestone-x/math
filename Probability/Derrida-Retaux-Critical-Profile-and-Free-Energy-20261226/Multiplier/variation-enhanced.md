# Independent audit of the variation of the Taylor radius

26 December 2026

I reviewed the 213-line version of variation.tex, SHA-256
5b97d18bab1433777ff61918374ecebb893f7785f39967faa158fdf478eb4de6,
against radius.tex and picard.tex. I found **no mathematical gap**,
including in the strengthened statement for all laws with an
atom and all positive exponential moments when \(d=0\).

## Geometry and regularity, lines 9–49

For \(x\) interior to an interval on which the distance to
\(\overline{\mathcal B}\) is a fixed positive \(R\), a closest
point exists by closedness and boundedness of a minimizing
sequence. Moving the center in the direction of the real part
of a closest point would strictly reduce the distance unless
that real part is \(x\). The real analytic construction gives
conjugation invariance. Thus both translated segments lie in
the closure of the event set. The disk of radius \(R\) about
each such \(x\) is free of events and consists of escaping
parameters. Their union contains the claimed rectangle.

Upon restricting to a bounded interval one can fix a single
negative initial index and a single escape threshold. The
negative tail is regular throughout the disk containing the
closed rectangle. A first zero of a second coordinate gives
an open neighborhood of trapped states by the contraction
estimate near a zero of the transform. This contradicts the
adjacent escape rectangle. At a first pole the previous
ordinary mean is nonzero and the conditional mean is
nonconstant and holomorphic locally. Nonconstancy follows
from the real values on the connected domain of finite
continuation. Thus at all nearby points of a punctured disk
the modulus of the new ordinary mean exceeds the threshold.
These points have regular history and escape, so the nearby
segment cannot be contained in the closure of the event set.
This proves the finite-hit exclusion for rational transforms.

For \(d=0\) with all positive exponential moments, the entire
Laplace transform composed with \(1/s\) has just the possible
singularity at zero. That singularity is nonremovable because
\(Z>0\) and the transform grows unboundedly along the negative
real axis. The transform is holomorphic at infinity with the
specified limit. These hypotheses therefore give the radius
and escape results used in the manuscript.

## The ray observation, lines 50–84

I checked the following points, including the possibility of
a continuous component in the tilted measure.

* Boundedness of \(W\) puts the averaging laws in a common
  compact disk. In the \(k\)th complex moment, the frequency
  of an integrand is a sum of \(k\) strictly positive numbers
  and hence nonzero. Averaging on \([T,2T]\) kills it. Dominated
  convergence against the finite product measure gives zero.
  For the absolute second moment the frequency is a difference,
  so only the diagonal survives. Its mass equals
  \(\sum_z\nu(\{z\})^2>0\). Weak limits preserve these moments
  because all measures are supported in a common compact disk.
* If the compact support of the limit misses the strict negative
  ray, then for each finite \(\lambda>0\) its image under
  \(w\mapsto1+\lambda w\) is a compact set disjoint from
  \((-\infty,0]\), even if \(w=0\) is a support point.
  There is a complex neighborhood of this \(\lambda\) on
  which the principal square root is analytic uniformly over
  the support. The moment expansion gives the integral one near
  zero and the identity theorem continues it along the entire
  positive axis.
* For \(\lambda\ge1\),
  \(\big|\sqrt{1+\lambda w}/\sqrt\lambda\big|
  \le\sqrt{1+|w|}\). The principal square root at every
  nonzero limit value has positive real part. Division by
  \(\sqrt\lambda\) and dominated convergence therefore contradict
  the positive second moment. This justifies the ray observation
  even when the support accumulates at zero.
* Each support point is approached at arbitrarily large times
  by Portmanteau on its open neighborhoods and the choice of
  averaging intervals. Rotation of \(b\) gives any ray. The
  version at negative infinity follows using conjugation and
  the corresponding conjugate coefficient.

This proof avoids any assumption that the support frequencies
are rationally independent.

## The essential hit, lines 86–137

At a first hit of zero, the previous ordinary mean \(U\) is
nonzero. If a direction strictly inside the lower half-plane
is mapped to a vertical direction by the leading power of
\(s_j\), then \(1/(c+it)\) for fixed \(c>0\) and one sign
of \(t\) is attained by parameters in the escape rectangle
for all sufficiently large \(|t|\). Indeed one can take a
local holomorphic root of the nonvanishing factor in the
zero expansion and then take the branch of the inverse power
corresponding to that interior direction. The small angular
perturbation caused by fixed \(c\) stays strictly inside.

The measure \(e^{-c z}\,d\mathbb P_Z(z)\) retains its atom.
The ray result gives a strictly positive real limit \(w\) of
the new ordinary mean. Replacing the previous mean by \(U\)
costs \(o(1)\) since this oscillatory transform is bounded.
The upper bound \(w\le m|U|Q(c)\) permits first fixing \(c\)
so large that every such positive \(w\) gives a strict trap.
On \(|s-a w|\le a w/2\) one has \(\Re(1/s)\ge2/(9a w)\)
and hence \(|\omega(s)|\le m Q(2/(9a w))\to0\). The limiting
next state is \((a w,w\omega(a w))\). Its remaining increments
sum in modulus to at most \(2a w\omega(a w)\), bounded by a
quarter of \(a w\) for small enough \(w\). The strict margin
allows perturbed starting states. This contradiction uses only
\(Q(c)\to0\), with no quantitative decay requirement near
infinite positive Laplace arguments.

A leading power of degree at least two sweeps an open angular
interval of length at least \(2\pi\), which cannot miss both
vertical directions. Degree one sweeps a length-\(\pi\) open
interval and can miss both only when its endpoints are
vertical. Thus the simple zero with purely imaginary derivative
is the only outstanding case. The Laurent expansion for the
reciprocal on the segment then has exactly the displayed form.
For unbounded support the \(O(x)\) error inside that reciprocal
causes an \(o(1)\) error in the integral uniformly along the
oscillatory sequence, by domination by a fixed exponential in
\(Z\). The real tilt by \(\Re a_2\) is finite and retains
an atom for either sign. The parameter \(a_1/x+\Im a_2\)
assumes all sufficiently large positive values on one side.

The negative-real limit for the new ordinary mean therefore
holds at parameters of the segment with \(s_j\ne0\).
The next two coordinates tend to strictly negative real
values. For negative \(s\), \(\omega(s)>m\) by positivity
of the deductions and finiteness of every exponential moment.
The limiting state remains negative at every finite subsequent
step and strictly exceeds the escape threshold at some finite
step. By continuity of this finite composition at the limiting
negative arguments, actual nearby segment points also exceed
the threshold with regular history. This contradicts their
membership in the closure of the recorded set.

## Growth and subharmonicity, lines 139–212

Regularity at a fixed finite step on the segment and
nonexistence of an escape neighborhood imply a common bound on
\(|u_j|\). One can bound \(|s_j|\) directly. If \(i\le j\) is
the last index with \(|s_i|\le M_0\), with \(M_0\) chosen
as in the escape argument and \(|\omega(s)|\ge r>1\) outside
it, then \(|u_k|\le R_0 r^{k-j}\) for \(i\le k\le j\).
Hence \(|s_j|\le M_0+aR_0/(r-1)\). This confirms the uniform
bound used to choose the strict cutoff \(M\).
For each fixed \(j\), continuity and strict cutoff imply
the extended \(w_j\) vanishes on a neighborhood of each point
of the segment. Thus it is subharmonic across the line.
The widths of these neighborhoods need no uniform lower bound.

The proposed local growth estimate for omitted-value functions
is valid. In the first alternative, a hypothetical sequence
unbounded on the half disk has a subsequence converging
spherically on compact sets. The points of modulus at most one
have a limit in the closed three-quarter disk along a further
subsequence, so the spherical limit cannot be identically
infinite. A pole would yield an isolated zero of the limit of
the zero-free reciprocals in a small neighborhood, impossible
by Hurwitz. Hence the convergence is Euclidean on the half
disk. In the other alternative positivity and harmonicity of
\(\log|v|\) give Harnack factor
\((3/4+1/2)/(3/4-1/2)=5\).

On a shortened segment start at fixed depth and apply the
estimate through the successive halvings and one final
intermediate depth. The resulting growth exponent may be
taken to be \(\log_2 5\). The ratios start uniformly bounded
because of convergence to \(m\) on the compact starting set.
Multiplication from \(i_0\) and division of the positive log
by \(j\) cost a bounded factor for \(j\ge1\). The area integral
of \(w_j^p\) is therefore uniformly bounded, for instance with
\(p=1/4\). The iteration on nested radii is valid since
\(w_j\le A_{k+1}^{1-p} w_j^p\) on the corresponding disks.
The terminal factor in the logarithmic iteration goes to zero
at each fixed \(j\) by continuity on the closed disk. The
resulting half-disk bound is uniform in \(j\). Dominated
convergence in the submean inequality on a disk crossing the
line now gives a strict contradiction since \(\log m>0\).

Finally \(B=C/\sqrt{p-p_c}\) gives
\(2C^2 B^{-3}/(p-p_c)^{3/2}=2/C\).
The absence of an interval of constancy provides two distinct
phase values in every open arc and thus two distinct positive
normalized subsequential limits.

## Recommendation

No correction appears necessary. The finite-boundary argument
for the atom class is stronger than a sector estimate based on
a positive lower support bound. It permits atoms embedded in
laws with substantial mass arbitrarily near zero. The separate
note radius-variation-analysis.md supplies a further argument
for a class of nonatomic laws under an additional Laplace
decay hypothesis. For that extension the earlier orientation
step works already with a liminf of zero for \(yQ(y)\), by
selecting a sequence on a fixed interior ray through the
continuous values of \(|s_j|\).
