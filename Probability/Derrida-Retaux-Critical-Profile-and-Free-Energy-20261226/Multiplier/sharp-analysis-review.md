# Independent review of the exact generic Gevrey order

26 December 2026

I reviewed the 412-line version of Multiplier/sharp.tex with SHA-256
7691fee20d03d6cc5ef726a2390a79a2f327d9a135db1edbe117908531b93d11,
including the dependencies on the model recursion, the topology in
simultaneous.tex, the Fourier integral in response.tex and the upper
bound in derivatives.tex. I found **no mathematical gap** in the
finite-height estimate, Proposition on polynomial approximation, or
passage to exact local order four. The stronger positive finite
limsup on shrinking annuli also follows. This is an internal
mathematical audit, with no claim of formal verification or
bibliographic priority.

## Challenge before seeing the proof

I first tried to derive a contradiction to the proposed conclusion
from the fixed-order expansion. At activation distance of size
\(n^{-2}\), a period in the inverse square root variable has
activation width of size \(n^{-3}\). For \(s<4\), Taylor's theorem
under a local Gevrey bound of order \(s\) gives a polynomial of
degree below \(n\) with error at most
\[
          A^{n+1}(n!)^{s-1}(C n^{-3})^n
          =\exp(-(4-s)n\log n+O(n)).
\]
Thus a perturbation detectable even at scale \(e^{-Dn}\), forcing
more than \(n-1\) sign changes of a difference of energies in that
window, is enough. The known fixed-frequency obstruction at order
three gives no direct control at a frequency growing like \(n\).
An all-orders expansion with constants depending on the order could
also hide exponentially small cancellations. These were the main
objections to a proof using just the limiting amplitude.

Before reading the draft I considered perturbations by remote costs
of size \(\exp(A n)\), concentrated over one logarithmic period.
Signed cosine weights can select a harmonic of the logarithm of the
energy with amplitude of order \(\exp(-O(n))\). Several odd multiples
of the frequency reverse signs together after half a period. My
initial approach used a wider window \(n^{\eta-3}\) for
\(0<\eta<4-s\) and a net including the unknown location of the
transition. The submitted argument avoids the extra parameter by
determining the interval from the inverse of the limiting energy
for the finitely supported base law. The use of two remote
costs cancels the constant tail before periodization. The finite
height construction avoids a uniform differentiability assumption
on limiting energies as the perturbing law varies. These features
address the failure modes I had identified.

## Quantitative response, lines 32–161

* Lines 34–72. All bounds concern \(K=-\log_m F_0(p)\) in
  \([2n,3n]\) for the base law. The signed difference of the
  floored point masses is an allowed direction for every spacing
  because \(1/d\) is integral in the lattice case. The series for
  \(R_{m,c}\) and its fixed-order derivatives converge uniformly on
  a period for compact \(m>1\) and \(1\le c\le2\). The two tails
  follow from double exponential decay at large argument and
  cancellation to order at least one at small argument.
* Lines 74–102. For \(s=e^\ell\),
  \(\partial_\ell r_d=-1/(s-d)\) and
  \(\partial_\ell^2 r_d=s/(s-d)^2\). The first step already gives
  \(s_1-d\ge(m_--1)b_-p_->0\). Since \(r_d(s)\ge1/s\), the first
  two derivatives of the transform kernel are bounded in absolute
  value by \(C(x+x^2)e^{-x}\), \(x=z r_d(s)\). The denominator is
  bounded below along the segment of laws. This controls the
  mixed state and law derivatives even when the extra law has
  infinite mean. Signed differentiation is local in the finite
  composition of transforms with positive values at evaluation,
  which suffices even at a boundary point of the probability
  simplex. The two variation recursions give \(e^{C_0 n}\)
  through \(4n\) after increasing \(C_0\).
* Lines 104–125. At height \(4n\) the base mean is at least
  \(m_-^n\). The displacement of its logarithm along the segment
  is at most \(\epsilon e^{C_0n}\). Since \(s_j\ge u_j\) and
  \(1-Q_\lambda\le C_\nu/s_j+\epsilon\) at large \(s_j\),
  geometric growth holds on this whole segment. The row sums
  of the log state derivative are \(1\) and
  \(1+\partial_\ell\log Q_\lambda\), the last derivative bounded
  by \(C_\nu/s_j+C\epsilon\). Hence every late product is bounded
  by two for sufficiently large \(n\) at each fixed \(t\). The
  inhomogeneous first variation is
  \(O((1+T)e^{C_0 n})\) and the second is
  \(O((1+T)^3e^{2C_0 n})\). For instance \(C_1=2C_0+1\) and
  \(A_0>C_1+E+1\) work. The exponential constants do not grow
  with the subsequently chosen fixed \(t\).
* Lines 127–161. If \(M\) bounds the base support, discounted
  future losses give \(0\le u_j-m^j F_0\le M/(m-1)\). This
  yields \(s_j=m^{j-K}+O_\nu(j+1)\). The independent upper
  bound \(s_j\le b_+m^j\) ensures doubly exponential smallness
  of forcing before \(Hn/2\), allowing even exponential
  amplification. At later steps, rounding costs at most
  \(r_d(s_j)\) in each exponential. Relative argument changes
  \(v\) of magnitude at most \(1/2\) cost at most
  \(|v|x e^{-x/2}\) at argument \(x\). Combined with feedback
  of order \(O_t(nm^{K-j})\), the total late error is
  \(O_{\nu,t,H}(n m_-^{-(H/2-3)n})\). The omitted right tail
  is \(O(m_-^{-(t-U-3)n})\). Thus one can impose
  \((H/2-3)\log m_->E+1\), \(H>8\), and later
  \((t-U-3)\log m_->E+1\). The change from the log variation to
  the variation normalized by the base energy is legitimate
  because \(F_T(\nu)/F_0=1+O_\nu(m^{3n-T})\), the log change
  to the mixture is exponentially small and the specific log
  variation is bounded.

## Simultaneous approximation claim, lines 163–387

### Closed sets and density, lines 165–214

The location \(p_*\) is free in a compact range and need not be a
critical point. The annulus remains in the activation interval for
\(n\ge J\). The mass condition is closed by Portmanteau since
\((0,J]\) is relatively closed on the positive state space. Law
convergence supplies uniform integrability of \(\log(1+Z)\) by
bounded truncation. At positive energy a finite strict crossing of
\(\sigma\) persists in a neighborhood. After this crossing the
future growth is uniformly geometric. Tails of the energy product
are controlled by the tails of
\(\sum_j\mathbb E\min(1,C Z R^{-j})\), \(R>1\), uniformly on a
converging sequence by that uniform integrability. At zero energy
the decreasing continuous normalized finite means and
nonnegativity suffice. This verifies the joint continuity used in
lines 197–201, including the case \(s_0=d\) by the first-step
margin.

For a convergent sequence of violating laws, take a subsequence of
witness triples converging in the compact parameter box. For each
test interval of the limit translate it by the change in \(p_*\).
The energy converges uniformly on this moving compact interval in
the translated variable. The distance to the polynomial subspace
is 1-Lipschitz, and translations preserve that subspace. Thus all
the required weak inequalities survive. This handles the continuum
of test intervals without an exchange of an infimum and a limit.

Any open set meeting the complement of the mass condition meets
every good set. Any remaining nonempty open set contains a
finitely supported law with the mass condition. For each \(N\),
density of the union of good sets over \(n\ge N\) follows by
approximating such a fixed base with perturbations. The threshold
for sufficiently large \(n\) may depend on this base. Baire then
gives arbitrarily large common good \(n\) for each fixed \(J\) and
each law in the residual set. The proof uses the complete metric
described in simultaneous.tex.

### Uniform constants and construction, lines 217–266

On the specified box \(s_1-d\ge J^{-3}\), so for all sufficiently
large \(n\) the whole segment has
\[
        Q_\lambda(r_d(s_j))\ge
        \tfrac14\exp(-J r_d(d+J^{-3})),\qquad j\ge1.
\]
This verifies independence of \(C_0,C_1,A_0\) from the finite base
support. Its maximum cost contributes fixed prefactors and
base-dependent starting indices, which are harmless here.

In the unfolded integral put \(x=2\pi q/\log m>0\).
Even though \(\log_m c_{m,q}\) is rational, the integral formula
holds at this particular frequency, and
\(c_{m,q}^{ix}-1=-2\). In particular
\[
  |\gamma_{m,q}|=\frac{2}{\log m}
     \sqrt{\frac{\pi}{x\sinh(\pi x)}}
   \ \ge\ c_J n^{-1/2}
           \exp(-7\pi^2 n/\log(1+1/J))
\]
for \(q\) among \(n,3n,5n,7n\). Irrationality was previously
needed only for nonvanishing at every frequency of one fixed
kernel. Any \(G>7\pi^2/\log(1+1/J)\) suffices for large \(n\).
The choice \(E=G+3\) leaves room for all approximation errors.

The weights of the two atoms in the integrand defining
\(\rho_{\mu,l}\) are \((1\pm z\cos(2\pi q y))/2\), nonnegative
and summing to one, even when the floors coincide. Each law has
finite support since \(y\) lies in a compact interval. The log
moment contribution of the new mass is \(O(n\epsilon)\), and
weak convergence is uniform in all coordinates by the total mass
bound. If a perturbation exits the mass condition, the desired
implication is automatic.

### Separation and probability, lines 269–322

For the closest grid value \(\mu\),
\[
       (hn+y)\log_m\mu=hn+y+O_J(n e^{-(E+1)n}),
       \qquad c_{\mu,q}=c_{m,q}+O_J(e^{-(E+1)n}/q).
\]
Thus the exact floored atoms are obtained by evaluating the
response at the adjusted \(w,c\), inside its permitted range.
The smooth replacement by \(hn+y,c_{m,q}\) is made **after**
passing to \(R\), so no continuity of the floors is required.
The derivative with respect to this random coordinate has factor
\(\epsilon/(8N)\). With the usual negative sign in the Fourier
coefficient, integration against \(\cos(2\pi qy)\) gives
\(\Re(\gamma_{m,q}e^{2\pi i q K})\), with no extra factor of
\(1/2\). Uniformity of the derivative estimate along the segment
joining two choices of coordinates gives the error proportional
to \(\|b\|_\infty\) even for arbitrarily small differences.

For \(b\ne0\), at a maximal coordinate the corresponding Fourier
coefficient of \(P_b\) has modulus at least
\(e^{-Gn}\|b\|_\infty/2\). Every frequency is odd, so the sequence
of shifts by \(1/2\) of a maximizer of \(|P_b|\) alternates with
constant absolute value. A closed interval of length \(n\)
contains at least \(2n\) of those points. They pull back to
ordered distinct activation points, also when \(K\) is decreasing.
The uniform error is eventually smaller than half the lower
bound. Since \(F_0\ge J^{-3n}\), the alternating values have
modulus at least
\[
           \frac{\epsilon J^{-3n}e^{-Gn}}{32 N}
                            \|b\|_\infty
            \ge e^{-C_* n}\|b\|_\infty .
\]
Any strictly better approximant would have at least \(2n-1\)
distinct roots. This proves the claimed distance estimate for
every difference of coordinate choices, including the zero
difference by triviality.

Fixing all other variables leaves the four matched coordinates
independent and uniform. If two choices both satisfy the small
distance condition, the triangle inequality in the quotient by
the polynomial space bounds their maximum-norm distance by
\(4e^{-(D-C_*)n}\). The event is measurable by continuity. A set
of this diameter is contained in a box of that side length in each
coordinate. Its conditional probability is bounded by the fourth
power used in the draft. Overlap among the supports of the
different random laws causes no difficulty. Independence of the
images of the perturbations as signed measures is unnecessary.

### Passing from finite grids to every parameter, lines 324–387

The order of choices is essential. Fix \(C_*\) before \(D\).
For instance \(C_2=(h+2)\log J+1\) bounds the logarithms of all
costs divided by \(n\) eventually, including those of any fixed
finite base. Choose \(t\) last with
\(t\log(1+1/J)>C_2+D+3\) and sufficiently large for the response
estimate. The mean loss bound then gives the uniform truncation
error \(e^{-(D+2)n}\).

At fixed parameters, changing the deduction law by the mixture
at a vertex changes the output by at most the sum of the children
on the independent replacement event after first coupling the
children. The normalized expected absolute change is therefore
at most \(J\epsilon\) plus the previous normalized change. This
gives \(JT\epsilon\) uniformly, regardless of the remote cost
magnitudes. At fixed law the positive input quantiles are ordered
in the input mean, including the constant lattice endpoint.
For \(\widetilde m\ge m\), an ordered offspring coupling bounds
the unnormalized discrepancy at step \(j\) by
\(m\) times the previous discrepancy plus
\(J(\widetilde m-m)\widetilde m^{j-1}\). Summing gives
\(J(\widetilde m^T-m^T)\). Including the change of normalization
costs at most \(2J(1-(m/\widetilde m)^T)\), bounded by
\(2JT|\widetilde m-m|\). This proves the parameter comparisons
with no exponential factor in \(T\).

For a violating triple the total absolute comparison error from
the true perturbed energy to the limiting base energy at the
nearest second grid pair is at most
\[
  2e^{-(D+2)n}+(1+2JT)e^{-(D+1)n}+JT e^{-A_0 n}
                                                   =o(J^{-4n}).
\]
This transfers the endpoints with room to spare since
\((m/\bar m)^{4n}=1+o(1)\) and \(\bar m\ge1+1/J\). The left
base value may be zero. The inverse is used only for positive
energies between \(\bar m^{-3n}\) and \(\bar m^{-2n}\).
Strict increase there follows directly by iterating the ordered
ratio inequality, also for base parameters that need not have
an interior transition.

The \(n\) full periods in \(K\) for this pair give \(n\) fixed
intervals inside the witnessing annulus, of total length at most
\(J/n^2\). The shortest has length at most \(J/n^3\). Its
definition uses only the pair and the base law. In particular it
is the same interval for every possible witness location producing
that pair. This explains why the parameter union requires a
two-dimensional net, with no count for locations or intervals.

For polynomial approximation on this interval compare the true
perturbed energy of the witness to the **perturbed** truncated
energy at the grid pair. Only
\(e^{-(D+2)n}+(1+2JT)e^{-(D+1)n}=o(e^{-Dn})\)
is paid. The larger \(JT\epsilon\) was needed only to locate the
band via the base energy. Charging it at this second comparison
would break the argument. The draft uses the two comparisons
correctly. The union bound is at most
\(4^4\exp((-2D+4C_*+4)n)\), tending to zero by the stated choice
of \(D\). The events at the many grid pairs need no independence.

## Final passage, lines 389–411

For a fixed interior transition the leading theorem gives
\(-\log_m F=C(p-p_c)^{-1/2}+O(1)\), since the positive continuous
periodic multiplier has a positive minimum. The strict margins
\(C\sqrt J>4\) and \(C/\sqrt J<1\) force both endpoint conditions
eventually. A Taylor polynomial of degree \(n-1\) at the left
endpoint of the selected interval has error at most
\((J/n^3)^n\sup |F^{(n)}|/n!\). The lower bound on the distance
therefore gives \((e^{-D}/J)^n(n!)^4\) as a lower bound on the
derivative maximum along the good subsequence. The earlier local
order-four upper bound gives finiteness of the limsup. Every
lower Gevrey order fails on every neighborhood by factorial
growth along that subsequence.

## Scope and recommendations

* No correction is required for the stated theorem. I recommend
  retaining the distinction between the limiting base energy
  used to choose the interval and the perturbed finite energy used
  to compare polynomial distances. The two displayed comparison
  error bounds in this review could help a reader check that
  \(A_0\) need not exceed \(D\).
* The good heights for a fixed \(J\) and law are common to all
  triples meeting the two endpoint tests at those heights. The
  last argument applies those tests eventually at each fixed
  interior transition. A claim about one common starting index
  over a whole compact set of interior transitions would require
  a uniform endpoint estimate. The current statement does not
  require that extra quantifier.
* Local Gevrey order concerns a neighborhood of the transition.
  All individual derivatives at the transition vanish. Genericity
  here means Baire category in the specified law topology. These
  arguments do not settle exact order four at a prescribed law,
  for example unit deduction at mean two.
