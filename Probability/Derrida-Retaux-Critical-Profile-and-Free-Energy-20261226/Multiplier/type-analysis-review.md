# Independent audit of the exact derivative growth constant

26 December 2026

I checked the 243-line version of exacttype.tex, SHA-256
a1d6a499f013cffed05b7bd4c502e50cec188d3a79544e9ff2515f5428a168ab,
against the proofs in interpolation.tex, radius.tex and picard.tex.
I found **no mathematical gap** in the phase-dependent formula
or the resulting local order-four constant. The independence of
the exponential rates from the auxiliary radius survives both
interpolation steps, passage through the energy, and transfer of
the coefficients. This is an internal mathematical review.

## Challenge from the statement

Writing \(a_{n,k}=[h^k]g_n(\theta_*+h)\), affinity gives
\[
     a_{n,k}=\frac{m^n}{k!}
        \left(\frac{-2C^2}{n^3}\right)^k F^{(k)}(p_n^{\theta_*}).
\]
The constant proposed for a phase is the one obtained from
this identity and Stirling's formula if the coefficient limsup
on each prescribed range of \(n/k\) equals \(1/R_g(\theta_*)\).
Cauchy's estimate on every smaller disk immediately gives the
upper bound. The lower bound is a substantial extra assertion.

For example, take \(g(h)=(1-h/R)^{-1}\) and
\[
            g_n(h)=\sum_{j=0}^{\lfloor\sqrt n\rfloor}(h/R)^j
                         +e^{-n}g(h).
\]
All radii equal \(R\), and there is uniform convergence on
every smaller closed disk. Yet the coefficients at positive
fixed ratios \(n/k\) are eventually \(e^{-n} R^{-k}\).
This test rules out any argument based solely on the already
proved convergence of radii and normalized energies. I checked
the extra approximation property in the submitted proof,
including whether its rate could degenerate on approach to
the limiting radius.

## The two phase domains, lines 34–88

Fix \(\theta_*\) and \(R=R_g(\theta_*)\). By the Picard and
radius theorems \(0<R<\infty\). Choose
\(D_2>D_1>|\theta_*|+R+1\) once. The argument in radius.tex
for physical states up to generation \(n-J\) requires only
the size of this fixed phase disk. Enlarging it slightly and
choosing the fixed backward index \(J\) then supplies bounded
holomorphic \(S_n\) with uniform convergence to \(S\) on the
closed \(D_2\) disk. This use of radius.tex concerns states
before escape. It remains valid even when the later energy
does not extend across that disk.

On a separate small complex phase disk the interpolation of
energies in interpolation.tex gives \(G_r(v,\theta)\), bounded
on a fixed product of disks and converging there to \(g(\theta)\).
The equation for the scaled terminal displacement \(\xi\) has
a solution with uniformly bounded derivatives on smaller disks,
by the uniform nonzero derivative in the outgoing level parameter.
The energy graph at the terminal point is holomorphic by its
positive energy derivative in the second coordinate. After
setting \(x=x_0^+(f)-\xi/r^2\) with \(f=G_r(v,\theta)\), the
remaining inverse maps, in number \(J\), have nonzero
denominators on small neighborhoods of the real reference orbit.
Their product has a fixed bound since \(J\) is fixed. Thus
the radii in \(v,\theta\) may shrink when \(J\) is chosen,
but both can be fixed before choosing \(b\).

At a real sample \(v=r/n\in[b,8b]\) the value of \(z\) is
\(r/B(p_n^\theta)\). For large \(n\) it lies in a compact
subinterval of the permitted positive range, for instance
\([b/2,9b]\) if \(b\) is small. The real phase interval can
be fixed near zero independently of \(b\) since \(g_n\to g\)
there and the terminal energy stays in a fixed positive compact
interval. The exponential accuracy of \(G_r\) and the comparison
of the actual scaled displacement with the solved \(\xi\)
in the proof of the transit interpolation therefore apply.
The replacement of the true energy in that solution by \(G_r\)
costs only a fixed derivative factor. The terminal graph and
the \(J\) inverse steps preserve exponential accuracy. At
\(v=0\), the factor \(r^{-2}\) makes the displacement vanish
and the energy tends to \(g(\theta)\). This gives the claimed
limit of the interpolated states there.

For clarity, let the real sample error be \(O_b(e^{-c_0(b)r})\)
on a fixed real phase interval. The difference of the two
states at a fixed \(v=r/n\) is uniformly bounded and holomorphic
on a fixed phase disk of radius \(A>0\). Choose \(\beta<A/16\)
small enough that \([\beta,2\beta]\) lies in that real interval.
Use the interpolation estimate with \(\lfloor\eta_b r\rfloor\)
equally spaced phase nodes there and take
\(\eta_b\log C_3<c_0(b)/2\). The error on \(|\theta|\le2\beta\)
is bounded by a constant depending on \(b\) times
\[
           e^{-c_0(b)r/2}
                 +(8\beta/A)^{\lfloor\eta_b r\rfloor}.
\]
This verifies the local sample estimate with positive rate
\(c(b)\) on a disk of radius \(D_0=2\beta\) independent of
\(b\). The independence of \(D_0\) is important for the
three-circles argument.

## Interpolation of the states, lines 90–155

Write \(q=q_r=\lfloor\epsilon r\rfloor\).
Choose the nearest integers to \(r/y_i\), with the \(y_i\)
equally spaced in \([5b/4,7b/4]\). Then \(v_i=r/n_i\)
differs from \(y_i\) by \(O_b(1/r)\). Taking \(\epsilon\)
small after \(b\) gives \(q\) distinct nodes in \([b,2b]\)
with the required gaps \(b/(3q)\). These choices are
independent of phase. For \(|v|\le256b\) the sum of absolute
Lagrange weights has upper bound
\[
    \sum_{i=1}^{q}\frac{(774q)^{q-1}}{(i-1)!(q-i)!}
        =\frac{(1548q)^{q-1}}{(q-1)!}\le K^q
\]
for an absolute \(K\). This follows from the numerator bound
\(258b\) in each factor. Since \(2q_r\le q_{2r}\le2q_r+1\),
both differences displayed in lines 111–116 are bounded on
the large phase disk by \(C\exp(K_1 q)\) with, for example,
\(K_1=2\log K\).

On the small phase disk, interpolation of \(\widehat S_r\)
uses the bounded holomorphic function on \(|v|\le V\).
The contour remainder factor on \(|v|\le256b\) is at most
\((258b/(V-2b))^q\) up to a bounded prefactor, once
\(256b<V/2\). The difference
\(\widehat S_{2r}(2v,\theta)-\widehat S_r(v,\theta)\)
is bounded and holomorphic on \(|v|\le V/2\). Its remainder
on \(|v|\le128b\) has factor at most
\((130b/(V/2-2b))^q\). Thus a common absolute \(K_2\) suffices
for the two bounds of the form \((K_2 b/V)^q\).
At each \(v_i\), the second block uses \(2v_i=2r/n_i\)
and both blocks approximate the *same* \(S_{n_i}\).
All those samples lie in the permitted \([b,8b]\) range.
Taking into account the interpolation of the actual data
in place of the holomorphic local data proves lines 120–135.

Here is an explicit order of choices for the three-circles step.
Set
\[
     \mu=\frac{\log(D_2/D_1)}{\log(D_2/D_0)}\in(0,1),
     \qquad \mu L>(1-\mu)K_1+1 .
\]
Choose \(b\) small enough that \(K_2 b/V<e^{-L-1}\) and
all the previous disk and sample restrictions hold. Then
choose \(\epsilon>0\) small enough for the node spacing and
\(\epsilon(\log K+L+1)<c(b)\).
The weighted sample errors and remainders on \(D_0\) are now
\(O(e^{-Lq})\). The same choices work for \(2r\), with
\(q_{2r}\ge2q\). The three-circles theorem, applied coordinate
by coordinate at each fixed \(v\) or \(r/n\), gives the
large-disk growth and small-disk decay combined as
\[
      O\!\left(\exp\big(((1-\mu)K_1-\mu L)q\big)\right)
               = O(e^{-cr})
\]
on \(D_1\), for a fixed \(c>0\). At this point all choices
are independent of the auxiliary energy radius \(\rho\).

At \(v=0\) the dyadic differences imply uniform exponential
convergence on \(D_1\). The limit agrees with \(S\) on \(D_0\)
by the local interpolation estimate for
\(\widetilde S_r-\widehat S_r\) and the limit at zero of
\(\widehat S_r\). The identity theorem and continuity give
agreement on the closed \(D_1\) disk. For general \(v\), the
telescoping identity in lines 149–152 is exact since the term
with \(2s\) evaluates its polynomial at \(2sv/r\). Each fixed
argument \(sv/r\) tends uniformly to zero, and the summands
are bounded by a summable sequence \(C e^{-cs}\) uniformly
in both variables. Thus the whole polynomial family converges
uniformly to \(S\) on \(|v|\le128b,|\theta|\le D_1\).
Only convergence is needed there. Exponential accuracy at
zero and at the physical samples was obtained separately.

## Passage through the energy, lines 157–179

Fix \(0<\rho<R\). On the compact set
\(K_\rho=S(\{|\theta-\theta_*|\le\rho\})\), the limiting
states escape uniformly by the disk argument in radius.tex.
Choose a common initial bound larger than all the state norms
there. After sufficiently many finite steps all states exceed
the associated escape threshold with a strict uniform margin.
The finite trajectory over \(K_\rho\) avoids the transform
singularities by a positive distance at each relevant step.
Hence on some neighborhood of \(K_\rho\) the same finite
continuation is holomorphic and reaches strict escape. The
locally uniform limit of the normalized means on that
neighborhood gives a single holomorphic function by the
single-valued transform hypothesis. A smaller closed tube
about the compact set has bounded first derivatives. The
function used here is indeed \(\mathcal G=m^J\mathcal F\),
since the physical restart at \(n-J\) gives energy
\(m^{n-J}F\), and the outgoing state at index \(-J\) has
energy \(m^{-J}g\).

The tube radius, derivative bound and starting index may all
depend on \(\rho\). By uniform convergence on the *fixed*
\(v\)-disk, every sufficiently large dyadic \(r\) brings
\(\widetilde S_r\) into that tube simultaneously for all
\(|v|\le128b\) and \(|\theta-\theta_*|\le\rho\).
The actual \(S_n\) at the relevant samples also lie close
to \(S(\theta)\). Use a tube with slack so straight segments
between the two arguments being compared stay in the domain
of the derivative bound. The exponentially accurate special
values of \(\widetilde S_r\) therefore pass to the energy with
a multiplicative \(C_\rho\) and exactly the same exponent \(c\).
The equality of the composed functions with the energy germs
at the actual samples follows by the restart identity on the
real interval. This justifies the analytic continuation needed
for Cauchy's coefficient bounds.

In particular shrinking the tube as \(\rho\uparrow R\) never
shrinks the \(v\)-disk or the rate. The index after which the
bounds hold may tend to infinity. No simultaneous estimate
over all \(\rho\) at a fixed \(r\) is used.

## Coefficient transfer, lines 181–217

The upper bound comes from Cauchy on each smaller disk and
\(n\to\infty\) uniformly for \(n/k\in I\). If equality fails,
the positive gap in the limsup gives a fixed \(d_0>0\) and
the displayed coefficient bound for every sufficiently large
\(k\) and all such \(n\).

Choose \(\lambda,\gamma\) as in the draft. For every sufficiently
large integer \(k\) there is a dyadic \(r\) in the half-open
interval \([3b\lambda k/2,3b\lambda k)\). On the selected
range for \(n/k\) the continuum interval of \(v=r/n\) lies
inside \([b,4b]\) and has length
\[
              \frac{2\gamma r}{\lambda k(1-\gamma^2)}
                   \ge \frac{3\gamma b}{1-\gamma^2}.
\]
The integer mesh is \(r/(n(n+1))=O_{\lambda,\gamma}(b/k)\),
including comparable endpoint rounding errors. Taking the
middle half of this interval, placing \(q'=\lfloor\eta k\rfloor\)
equally spaced targets there and using nearby integer nodes
gives gaps at least \(\gamma b/q'\) for sufficiently small
fixed \(\eta>0\). This also verifies the spacing requirement
for a very short but fixed interval \(I\).

Define
\[
      H_k(v)=\rho^k[h^k]\widetilde G_r(v,\theta_*+h).
\]
It is holomorphic in \(v\) and uniformly bounded by \(C_\rho\)
on the \(128b\) disk by Cauchy. At the selected samples
\[
  |H_k(r/n)|\le (\rho/R)^k e^{-d_0k}+C_\rho e^{-cr}
       \le (1+C_\rho)e^{-d_1 k},
  \qquad d_1=\min(d_0,3cb\lambda/2)>0 .
\]
In the extrapolation estimate use node parameter \(2b\),
disk radius \(128b\) and gap constant \(\gamma/2\).
The remainder ratio is \(1/8\), and the weight growth constant
\(C_3\) is fixed independently of \(\rho\). Further reduce
\(\eta\) to have \(\eta\log C_3<d_1/2\). Then both terms at
\(v=0\) are \(O_\rho(e^{-d_2k})\), for instance with
\(d_2=\min(d_1/2,\eta\log(8)/2)>0\).
The coefficient error for \(\widetilde G_r(0,\cdot)-g\)
after multiplication by \(\rho^k\) is at most \(C_\rho e^{-cr}\),
absorbed by the same estimate.

Thus for each fixed \(\rho<R\), taking \(k\)th roots and the
limsup gives \(\rho/R\le e^{-d_2}\) by Cauchy–Hadamard.
The rate \(d_2>0\) is the same for all these radii. One may
choose a single \(\rho\in(R e^{-d_2},R)\) to obtain the
contradiction. No uniformity of \(C_\rho\) or of the starting
index is required. This verifies the decisive quantifier
in the lower bound.

## Constants and remaining quantifiers, lines 219–242

By the initial coefficient identity the conversion factor is
\[
       \frac{1}{2C^2}\left(\frac{k}{(k!)^{1/k}}\right)^3
                    (n/k)^3 m^{-n/k}.
\]
The parenthesized quantity tends to \(\exp(1)\) independently
of \(n\). For the phase formula apply the coefficient result
on \(I\) to bound the limsup above. For the lower bound take
a fixed positive-length subinterval on which
\(\lambda^3m^{-\lambda}\) is within an arbitrary tolerance
of its maximum, also when a maximizer is an endpoint. Applying
the coefficient result there and then taking the tolerance to
zero proves equality.

For the local supremum write \(n=\lfloor B\rfloor\) and
\(\theta=(n/2)(1-n^2/B^2)\), so \(0\le\theta\le B-n<1\).
For a fixed \(0<\rho<R_*\), take
\(\rho<\rho'<R_*\). A finite set of real phase centers covers
\([0,1]\) by neighborhoods of radius \(\rho'-\rho\).
The radius proof gives uniform boundedness for all large \(n\)
on each closed disk of radius \(\rho'\) at these centers.
Every needed disk of radius \(\rho\) lies inside one of them.
Agreement with the physical germ at the moving center follows
on the real interval. This gives the coefficient upper bound
uniformly in all phases. The finitely many smaller \(n\) lie
in a compact real set away from criticality. The local analytic
disks there give a derivative bound \(A^{k+1}k!\), negligible
after normalization.

The function \(\lambda^3m^{-\lambda}\) is maximal at
\(3/\log m\), with value \(27\exp(-3)/(\log m)^3\).
The factor from Stirling cancels \(\exp(-3)\), giving
\(27/(2 C^2 R_*(\log m)^3)\). The minimum of \(R_g\) is attained
by continuity and periodicity, so the lower bound at a minimizing
phase and any interval containing this optimizer applies within
every small fixed supercritical neighborhood eventually.

## Scope and recommendations

No correction appears necessary. For exposition I recommend
including the three-circles weight and explicitly noting that the
escape tube and starting index may depend on \(\rho\), while the
\(v\)-disk and exponential rates are fixed earlier. The conclusion
is a limsup over orders and a maximum over a positive-length
interval of ratios. It does not supply a coefficient lower bound
on a prescribed single sequence \(n/k\to\lambda\) or a limit
over all orders.
