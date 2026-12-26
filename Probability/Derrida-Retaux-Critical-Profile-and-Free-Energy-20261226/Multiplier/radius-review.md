# Independent audit of the Taylor radii at supercritical inputs

26 December 2026

I checked the 151-line version of Multiplier/radius.tex, SHA-256
7462882dcc2436c8cbce7ca8d36ea416e123c4850f823fd4ddad7e9f2c113ad1,
against picard.tex, the phase disk proof in derivatives.tex,
the matching estimates in allorders.tex and the negative-time
construction in analytic.tex. I found **no mathematical gap**.
This is an internal mathematical audit.

The main issue is passage to arbitrary bounded phase disks. The
fixed small disk for the energy from derivatives.tex alone does
not permit this. The present proof stops the physical iteration
at a fixed sufficiently early outgoing index, depending on the
disk, and only then invokes forward complex escape or exclusion
of recorded events. I verified the estimates and the order of
choices that allow this separation.

## The recorded set and the outgoing radius, lines 4–66

The negative-time construction works uniformly on every bounded
disk in \(\theta\) by the affine change between \(\theta\) and
the normalized time. Choose a sufficiently negative starting
index with \(s_i\) away from the finite singular set and \(u_i\)
nonzero at this and all earlier indices. Each finite forward
stage is defined on the open disk minus a relatively closed
countable set. The surviving domain is connected, the \(s_j\)
are nonconstant by their real values, and the \(u_j\) are
nonzero at real points. Thus the new exclusions are discrete
in that domain and hence countable. Taking countably many steps
and a countable exhaustion of the plane gives countability.
A unit change in \(\theta\) changes the outgoing time by minus
one, so the recorded set is invariant under integer translations.

If a Taylor germ of \(g\) extends to a disk around its real
center, the exclusion argument in picard.tex applies on that
disk. For precision, remove the zeros of the proposed extension
and the countably many points where any finite continuation
meets a singularity. Along a polygonal path in the remaining
set from the center, the proposed extension has minimum modulus
\(\delta>0\). Take a common late index \(j\) with \(2m^{-j}R<
\delta\) and \(|u_j|>R\) initially, using the threshold \(R\)
for the complex escape estimate. The energy agrees locally by
identity from the real interval and continues up to any first
crossing of \(|u_j|=R\). The crossing violates that minimum
modulus. The resulting escape at every surviving parameter
bounds the modulus of each finite \(u_i\) by
\(\max(R,2m^i|g|)\) there. This contradicts unboundedness
near a first hit of a nonremovable singularity. A first zero
of \(u_j\) creates a whole open set of bounded trajectories
by contraction near the corresponding zero of \(\omega\).
The argument uses only the real center and the proposed disk
of holomorphy. It prohibits both kinds of recorded events.

Conversely, on a disk free of events, the finite holomorphic
functions
\[
       v_j=\frac{s_{j+1}-\zeta}{s_j-\zeta}
\]
omit zero and one for any fixed \(\zeta\in\Sigma\). Omission of
one uses \(s_{j+1}-s_j=a u_j\), with \(a=m-1>0\).
By Montel, subsequences have further subsequences convergent in
the spherical metric. Their limits equal \(m\) on the real
interval since \(s_j/m^j,u_j/m^j\to g>0\) there. Uniqueness
of a meromorphic function with those values forces the constant
\(m\). Thus the full sequence converges locally uniformly to
\(m\), also in the Euclidean metric since the limit is finite.

On each compact subset, eventually \(|v_j|\ge(1+m)/2\) and
\(|v_j-1|\ge a/2\). At the first common such index \(j_0\),
\(|s_{j_0}-\zeta|\) has strictly positive minimum there.
Consequently \(|s_j-\zeta|\) and
\(|u_j|=|v_j-1|\,|s_j-\zeta|/a\) have uniform geometric lower
bounds thereafter. The complex escape estimate and product
convergence give a locally uniform holomorphic limit of
\(m^{-j}u_j\). It agrees with the real outgoing energy.
This proves the radius equals distance to the recorded set,
whether or not a closest point is attained. Nonentireness
forces finite distance. The real analytic germ gives strictly
positive distance, and the distance function is 1-Lipschitz
and periodic.

## Event exclusion for a physical germ, lines 68–75

The initial state is bounded on any bounded disk in \(p\)
and \(u_0=p s_0\) is nonzero when zero is excluded. The first
argument \(s_1\) of \(\omega\) avoids the singularities by the
hypothesis on this disk. Subsequent \(s_j\) are nonconstant
because each is strictly increasing on a real interval around
the supercritical center. The path argument just checked
therefore works with initial index zero. It excludes hits and
zeros at all positive indices under the proposed holomorphic
extension. For the disks used later, the exclusions on the
initial data are automatic for large \(n\) by \(p_c>0\) and
\(s_1(p_c)>d\). The transform is regular near the real value
\(s_1(p_c)\).

## Physical states on arbitrary bounded phase disks, lines 78–119

Let \(D<\infty\) be fixed. The real reference input is
\(p_n^0=p_c+C^2/n^2\). Its normalized terminal energy
\(f_n=m^nF(p_n^0)\) tends to \(g(0)>0\). All real matching
bounds for \(f_n\) thus have constants from a fixed positive
compact interval.

### Incoming and middle pieces

One may take \(r=\lfloor\kappa n\rfloor\) with \(0<\kappa<1/2\)
sufficiently small. Both the incoming displacement from \(p_c\)
and the real terminal displacement from the limiting outgoing
state at energy \(f_n\) are \(O(n^{-2})\). This puts the
endpoint calculations within the permissible \(O(r^{-2})\)
starting balls after reducing \(\kappa\). The extra complex
perturbation \(|p_n^\theta-p_n^0|\le2C^2D/n^3\) fits those
balls for large \(n\). It is legitimate to take this smaller
cut even if the original matching proof used another cut,
since the terminal displacement bound has already been proved.

The first complex variations at generation \(r\) are bounded
by \(O(r)\) and \(O(1)\) in \(x,h\). Integrating gives
\(O_D(r/n^3,n^{-3})\) perturbations there, of bounded size in
the norm \(\max(n^2|\Delta x|,n^3|\Delta h|)\). The real
coordinates on the middle piece satisfy
\(x=O(n^{-1}), h=O(n^{-2})\) by the two cut estimates,
monotonicity of \(x\), and the decrease and increase of \(h\).
In the middle norm the derivative matrix is
\[
  \begin{pmatrix}
    1 & 1/n \\
    n h w'(x+h) & w(x+h)+h w'(x+h)
  \end{pmatrix}.
\]
Adding a ball of fixed radius \(L_0\) changes the coordinates
by at most \(L_0/n^2,L_0/n^3\). For \(n\ge L_0\) the original
order bounds hold with constants independent of \(L_0\).
The maximum absolute row sum is therefore at most \(1+C_1/n\)
with \(C_1\) independent of the ball. All products over this
piece have norm at most \(\exp(C_1)\). Taking \(L_0\) larger
than twice that factor times the incoming bound proves the
induction without circular dependence.

### Terminal piece stopped at a fixed index

Use \(X=\alpha x,\ Y=\alpha h\) and \(W(X)=w(X/\alpha)\).
At generation \(n-j\), \(J\le j\le r\), the real center has
\[
  X=1/j+O(\log(j+1)/j^2+j/n^2),\qquad
  Y=1/j^2+O(\log(j+1)/j^3+1/n^2).
\]
These hold uniformly by the real terminal displacement
\(O(n^{-2})\), the backward variation bounds and the negative
tail of the limiting orbit. The terminal norm is
\(\max(j^2|\Delta X|,j^3|\Delta Y|/2)\).
The arriving perturbation at \(j=r\) is bounded in this norm
by the middle bound, with fixed conversion factors. Denote
a bound by \(A_D\).

In a ball of radius \(L\) the additional coordinate errors are
\(L/j^2,2L/j^3\) in absolute value. For \(j\ge J\ge L+1\),
the crude bounds \(|X|=O(1/j), |Y|=O(1/j^2)\) have constants
independent of \(L\). The first absolute row sum from \(j\)
to \(j-1\) is
\[
          R=((j-1)/j)^2(1+2/j)=1-3/j^2+2/j^3.
\]
An upper bound for the second is
\[
      ((j-1)/j)^3 |W(X+Y)|
                 + R(j-1)|Y W'(X+Y)|/2 .
\]
Use \(W(v)=1+2v+O(v^2)\) and \(W'(v)=2+O(v)\).
The two terms are bounded above by \(1-1/j\) and \(1/j\)
respectively, each with additive error bounded by
\(C((\log(j+1)+L)/j^2+j/n^2)\). Products are bounded by
\[
       \exp\!\left(C'\left(
          \frac{\log(J+1)+1+L}{J}+\frac{r^2}{n^2}
                    \right)\right).
\]
There is a fixed upper bound \(P\) independent of \(L\) for
all \(J\ge L+1\) above a fixed threshold. Choose \(L>2P A_D\),
then \(J\) exceeding \(L+1\) and the required thresholds, then
\(n\) sufficiently large. The perturbations remain inside the
balls by integration on the straight segments to the reference
trajectory. The maps are holomorphic there since the arguments
stay in a fixed analytic neighborhood of the neutral point.
This proves holomorphy and boundedness through generation
\(n-J\) on the whole fixed phase disk. No claim of holomorphy
of the energy on this whole disk is needed for that step.

For real \(\theta\) in the fixed interval,
\(B(p_n^\theta)=n+\theta+O_D(1/n)\) and the leading expansion
give \(m^n F(p_n^\theta)\to g(\theta)\). The geometric window
theorem identifies the state limit at offset \(-J\) since these
energies remain in a positive compact interval. Increasing
\(J\) if necessary supplies the negative-time holomorphic
reference state on the whole disk. Local boundedness and the
identity theorem now give locally uniform convergence of the
physical states there.

## Comparison of radii, lines 121–149

Let \(\theta_n\to\theta_*\) be real centers, and let \(\rho_n\)
denote the Taylor radius in \(\theta\) of \(m^nF(p_n^\theta)\)
at \(\theta_n\).

For the lower bound choose a closed disk of radius
\(R'<R_g(\theta_*)\) centered at \(\theta_*\), inside a somewhat
larger disk free of recorded events. Choose \(D\) to cover these
disks and take the fixed \(J(D)\) just constructed. At index
\(-J\) the limiting and physical states are uniformly bounded
on the closed disk. This gives a common initial bound for the
escape estimate. That estimate is independent of the value of
the starting index. The limiting trajectory exceeds the escape
threshold with a uniform strict margin at some common finite
index by the geometric lower bound proved above. The finitely
many intervening limiting states are uniformly separated from
\(\Sigma\) on the closed disk. Locally uniform convergence at
\(-J\) consequently extends through these steps for large \(n\),
and the physical states also exceed the threshold. The energy
limit is holomorphic throughout the disk by escape and uniqueness
from the real germ. Hence
\(\rho_n\ge R'-|\theta_n-\theta_*|\) eventually, proving the
lower limit after increasing \(R'\).

For the upper bound suppose a subsequence had
\(\rho_n>R_g(\theta_*)+\varepsilon\). Use a common disk of
radius \(R_g(\theta_*)+\varepsilon/2\) about \(\theta_*\)
contained in the moving Taylor disks for large \(n\).
One may first restrict the latter disks to the fixed radius
\(R_g(\theta_*)+3\varepsilon/4\) about \(\theta_n\), so their
affine images converge uniformly to \(p_c\). The physical
exclusion result applies from each original real center.
Thus no physical hit or zero occurs anywhere on the common
disk, at any positive index.

Take \(D\) large enough to cover the common disk and start
with convergence at \(-J\). Suppose the limiting states have
been continued through some fixed index \(j\), with convergence
on compact subsets of the common disk. The next \(s_{j+1}\)
is the sum \(s_j+a u_j\), so convergence is immediate. For
each \(\zeta\in\Sigma\), the physical functions converging to
\(s_{j+1}-\zeta\) are zero-free. The limit is nonzero on
the real interval and therefore zero-free on the whole disk
by Hurwitz. Only now is the transform used to continue
\(u_{j+1}=u_j\omega(s_{j+1})\) holomorphically with convergence
on compact subsets. A second application of Hurwitz gives
\(u_{j+1}\ne0\) there. This induction is for each finite
index and requires no uniform convergence in the forward
index. It excludes all limiting recorded events on the
larger disk, contrary to the distance formula even if the
infimum defining that distance is unattained.

Finally the exact affine conversion is
\[
       \rho_n=\frac{n^3}{2C^2}R_F(p_n^{\theta_n}).
\]
With \(n=\lfloor B\rfloor\), the real centers for arbitrary
\(p\downarrow p_c\) satisfy
\(\theta_n=(n/2)(1-n^2/B^2)=B-n+O(1/n)\).
They stay in a compact interval, so the two limit bounds apply
along every converging subsequence of centers. Periodicity and
the Lipschitz estimate on \(R_g\) give
\(R_g(\theta_n)=R_g(B)+O(1/n)\), and \(n/B\to1\).
The claimed formula follows. Strict positivity, continuity
and periodicity give a positive minimum and finite maximum,
yielding the stated two-sided power law.

## Recommendations and scope

No correction is needed for the stated theorem. For clarity,
the product bound in the terminal norm and explicit use of
bounded subdisks of the proposed physical Taylor disks would
make the order of choices especially transparent. The proof
applies to the transform hypothesis of picard.tex, which
includes the claimed finite support examples. The radius law
alone controls arbitrarily high orders at each fixed input.
The separate interpolation argument is what yields lower bounds
on derivatives with the order and distance to criticality
linked by the specified shrinking annuli.
