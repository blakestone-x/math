# Checking the clustered construction and the joint budget

The critical step is controlling the leakage of diagonal errors into the other channels at a short gap. The first variation in the revised proof uses the involution underlying each phased permutation. Without that fact, a bound on the full matrix would be insufficient. This note details the mathematical checks and the assumptions that carry them. It is an internal AI-assisted audit. The full construction remains a proposal for external review.

## Angular normalization and winding

For a scalar outer function with boundary logarithmic modulus $-b$,
the phase on an open active arc is
$-(2\pi)^{-1}\int b(u)\cot((x-u)/2)\,du$. Its derivative divided by
$2\pi$ gives precisely the kernel
$\csc^2((x-u)/2)/(8\pi^2)$. The sign is positive. At an endpoint
with active side of length $G$ the singular part of the integral in
that variable is $4(1/r-1/(r+G))$ at inactive distance $r$. Replacing
it by $(4/r)\mathbf1_{r<G}$ costs $O(L)$ against any attenuation
bounded by $CL$. Each discarded integral is bounded by
$4CL\log 2$. This gives the shorter cutoff for the common reflection
$D_o$. It does not shorten the cutoff for a transmission or a spoke
reflection. Only adjacent arcs matter. The transmission phase counts
twice in the determinant of the active two-by-two swap.

Use $u=-\log(r)/L$ and, more generally, a gap
$h=\exp(-\alpha L)$ for fixed $0<\alpha<1/3$. Blending collars, the
$s$ floor and the tiny transition arcs cost $O(L^{9/5}+L^{7/4}+L)$
before the Blaschke projections. In units of $L^2/(2\pi^2)$ the
outer endpoint cost is $\int_0^{1/2}(2-4u)\,du=1/2$. The internal
endpoint cost is

$$
 \int_0^\alpha (3/2-2u)\,du+
 \int_\alpha^{1/2}(2-4u)\,du
 =1/2-\alpha/2+\alpha^2.
$$

Hence with two outer and four internal endpoints the cost in units
$L^2/\pi^2$ is

$$
 3/2-\alpha+2\alpha^2
 =11/8+2(\alpha-1/4)^2 .
$$

Thus the quarter-scale choice is optimal for this count. The
projection estimate $w/R^{3/2}=o(1)$ is strict at that choice.
The angular map preserves order and has bounded derivative and
inverse derivative near all windows. Fixed angular distortion costs
at most $O(L)$ in the logarithmic integrals.


## Fourier projections and initial discrepancy

The localized projection has the two required algebraic properties.
The boundary product $f-\phi P_-(f/\phi)=\phi P_{\ge0}(f/\phi)$ is
analytic. The boundary conjugate of $\phi$ is
$(u_p z/(z-q e^{ip}))^m$. Its only disk pole is removed by the
factor of $B_{j+1}$, while the conjugate of a negative-frequency
function is analytic. This holds with transposition as well.

On the support $|\phi^{-1}|\le(1+C e^{-2\sqrt L})^{m/2}\le2$
eventually. Its derivatives there through any fixed order are
$e^{O(L)}$. Beyond $r_{p,j}\exp(2\sqrt L)$, the power of $\phi$
gives $\exp(-L^{3/2}+O(L))$ decay. This is used for spatial
localization only. The additive error in the uniform contraction
is instead $O(e^{-L^4/2})$ from the singular-kernel cutoff. This
distinction is essential to achieving the claimed eventual
$e^{-L^3}$ accuracy.

For the weighted projection the envelope at the evaluation point
bounds the nearby envelope up to a constant. On an annulus of radius
$r\gtrsim d(x)+b$, integration against $(d+b)^{-\nu}$ costs
$O((1+L)r^{1-\nu})$ before multiplying by the kernel, for
$\nu=1,1/2$. This follows by summing the single-point bounds over
six endpoints regardless of their separations. After the kernel
factor $O(1/r)$ the annular sum is $O(1+L)(d(x)+b)^{-\nu}$.
The small-distance logarithmic integral costs $O(L^4)$. The
additive error is negligible even after division by the minimum
envelope, which is at least a fixed multiple of $w$. The $H^4$
bookkeeping is sufficient. The tame product estimate follows by
bounding a derivative of order $j$ in $L^{8/j}$ by interpolation
between $L^\infty$ and $H^4$. Thus $O(\log L)$ steps with growth
$e^{O(L)}$ per step preserve the claimed $e^{O(L\log L)}$ bound.

For the initial discrepancy, smooth interpolation between lifted
phases differing by $O(1)$ at the center gives derivatives of
order $k$ bounded by $C_k (L/a)^k$. For the harmonic conjugate
one uses the extra derivative at distance below $a$ and differentiates
the kernel on the rest. For order $k\ge1$ the latter integral is
$O(L a^{-k})$ without a logarithmic loss.

At negative Fourier index $k$, the oscillatory phase derivative
in the rescaled variable $v=(x-p)/a$ is bounded below by a
positive multiple of $m_0+a|k|$. Higher derivatives are
$O_N(m_0)$ on $|v|\le4$. Each other endpoint contributes
$O_N(m_0 a^2/h^2)$ or less at positive derivative order.
Integrating by parts $N$ times and summing gives

$$
 C_N a L^N \sum_{k=1}^{\infty}(m_0+ak)^{-N}
 \le \frac{C_N}{N-1}L^N m_0^{1-N}
 =O_N(L^{3/2-N/2}).
$$

This is below $L^{-200}$ for $N=500$ eventually. Independently
the distant Cauchy bound is $O(a/|x-p|)$, bounded by $CW$ there.
A uniform polynomial smallness estimate alone would not imply
the required exponentially small distant errors. Both estimates
were included.

## Explicit propagation of the two envelopes

Write $C_{p,j}=\{|x-p|\le r_{p,j}\}$ and let $Q_j$ be the original
smooth phased permutation $U$ multiplied by all scalar Blaschke
factors through step $j$. Define $E_j=U_j-Q_j$. Use the global
envelope $W$ on every entry. For a second envelope condition at
index $j$, require bounds by $Z$ on every internal off-diagonal
and on $oi,io$ outside the two $C_{p,j}$ belonging to window $i$.
Diagonals have no second envelope condition.

Suppose $E_j,G_j$ obey both conditions with constants $a_j,b_j$
respectively for the two envelopes. The global remainder of $G_j$
has all off-diagonals bounded by $b_j Z$ since the allowed large
entries have been cut out throughout their cores. Local projections
are block supported in matrix indices and negligible beyond
$C_{p,j+1}$. Thus $K_j$ obeys the global bound $CL^4 a_j W$ and
the second condition at index $j+1$ with constant $CL^4 b_j+1$.
The initialization uses $E_0=0$ and the special estimate on $K_0$.

In $C_{p,j+1}$, $Q_j$ is block diagonal with one block $o,i$ and
the other two singleton diagonals. The arc misses every other
window and interpolation. Thus $U_j,K_j$ differ from their block
truncations by at most $C(L^4 b_j+1)Z$. These truncations stay near
the unitary group and zero respectively since
$Z\le e^{-3L/8+o(L)}$. The update formulas preserve the block
structure exactly. Smoothness bounds the forbidden entries of
$E_{j+1},G_{j+1}$ by $C(L^4 b_j+1)Z$ there.

Outside all enlarged cores, expand the update,

$$
 U_{j+1}/B_{j+1}
 =U_j-K_j+U_j K_j^* U_j+O(|K_j|^2).
$$

This follows since the first variation $-K_j+U_j K_j^* U_j$ is
tangent and the polar normalization only changes the unnormalized
update at second order. There $Q_j$ is a phased permutation with
involutive underlying permutation. For any diagonal $D$, $Q_j D Q_j$
is diagonal. Hence the off-diagonal contribution of the diagonal
part of $K_j$ to $U_j K_j^* U_j$ is $O(|E_j||K_j|)$. This is needed
when a swap is active. The other terms are $O((L^4 b_j+1)Z)$ or
$O((1+L^4 a_j)^2W^2)$. The latter obey the stronger estimate since
$W^2/Z\le C w/R^{3/2}=\exp(-L/8+o(L))$ outside the cores.
For $G_{j+1}$ use $|G_{j+1}|\le C|K_j|^2$ directly. Therefore
conservative recurrences with constants at least one are

$$
 a_{j+1}\le C L^4 a_j,\qquad
 b_{j+1}\le C L^4 b_j+C L^8 a_j^2 .
$$

The global recurrence uses the sup bound on one of the factors
in the quadratic estimate. Both preserve $e^{o(L)}$ for
$O(\log L)$ steps. There is no need to square $b_j$ at each step.


## Exact correction, degree and tails

Work with $H=A^*A-I$ and $X=H_+$ in the analytic symmetric
correction. Put $R=(AX+X^t A)/2$. Since $X+X^*=H$ and
$H^t A=A H$, the new defect is exactly

$$
 (A-R)^*(A-R)-I
 =R^*R-\tfrac12(HX+X^*H+H^2).
$$

Thus all linear terms cancel. The $H^3$ norm of the defect after the
finite steps is at most $e^{-L^3/4+O(L\log L)}$ by interpolation.
Set $M=2+2\|A\|_{H^3}$ there. As long as subsequent matrices have
norm at most $M$, the defect norm $d_n$ obeys
$d_{n+1}\le CM^2 d_n^2$ and each matrix correction costs at most
$CMd_n$. Initially $CM^2d_0\ll1$, so summing the resulting geometric
majorant maintains the same matrix bound, with total correction
below $e^{-L^2}$ in $H^3$ and hence also negligible in $C^2$.

Continuity and unitarity on the circle put all determinant zeros
a positive distance from the circle for each fixed $L$. Their number
is finite and given by the winding. The analytic matrix and its
reflected inverse glue continuously and hence analytically in a
collar by Morera's theorem. The resulting meromorphic matrix on
the sphere is rational. The extra determinant winding in the
initial and repeating projections is at most
$24\lceil L^{3/2}\rceil+O(L\log L)$. The congruence fixing the
derivative adds only eight. Uniform closeness through each polar
step and the final correction secures the winding count.

At the circle point corresponding to infinity the $C^2$ bounds
follow by commuting two derivatives with the projection on a local
cutoff, using $H^4$ to bound the third derivative, and applying
the differentiated kernel to the complement. The latter term is a
polynomial in $L$ times $\int W=O(Lw)$ up to $e^{o(L)}$ factors.
The retained arcs shrink by inverse polynomials over $O(\log L)$
steps and can retain a fixed open neighborhood. The Blaschke
factors have all their centers at angular distances bounded away
from this neighborhood. Products of the polynomial losses over
$O(\log L)$ steps are still $e^{o(L)}$.

After the constant congruences the angular derivative at $1$ is
$iG$ with $G$ real symmetric. The proposed final congruence adds
$i(2I-\operatorname{offdiag}G)$ to this derivative. Its defining
matrix $I-\operatorname{offdiag}G/2$ is positive because
$\operatorname{offdiag}G=O(w e^{o(L)})$. Each scalar Blaschke
parameter is $O(w e^{o(L)})$. The congruence therefore perturbs
the matrix by $O(w e^{o(L)})$ modulo a scalar phase in $C^2$.
It produces off-diagonal tails $O(w e^{o(L)}y^{-2})$ and full
matrix tails $S-I=O(e^{o(L)}|y|^{-1})$ uniformly on a fixed
unbounded region. Both are used in the joint argument.

On bounded energies, $\int W^2=O(w)$,
$\int d W^2=O(Lw^2)$ and $\int Z^2=O(Lw^2)$ by summing one-point
integrals. For active $oi$ the row deficiency is a sum of squared
amplitudes. Inside $J_i$ a nearest endpoint is always its own
endpoint. Outside $J_i$ the amplitude error has the stronger
bound except in the two indicated arcs about that window.
The transition arcs cost $O(a)=O(w^2)$ without any pointwise bound
beyond unitarity. The real-line tails above suffice even with a
quadratic weight.

## Exact balances in the fixed-budget result

In the isolated return block, multiplication by its transpose gives
off-diagonal numerator $-i$ over $D_2^2$ and hence probability
$(1+\xi^4)^{-2}$. The determinant degree before taking the transpose
product is two, so at most twelve poles are added. At fixed
$\eta$ the off-diagonal $O(y^{-2})$ bound yields a dominating
integrable function for both the affine and first moment limits.
As $\eta$ decreases, on a return neighborhood the active current
integrand after rescaling contains
$k_l b_l^2(\xi_l+\operatorname{sign}q_l)$. Integrating the even
profile gives $q_l$. The $O(\eta^2)$ bound in the squared amplitude
has integral $O(\eta)$ against $1+|\xi_l|$ out to
$O(1/\sqrt\eta)$, where $\eta y$ remains bounded. Other internal
probabilities there are $O(\eta^2)$ over intervals of length
$O(1/\eta)$. Outside these neighborhoods the stated bound times
$(1+\eta|y|)^2$ after squaring is integrable, with the second
contribution $O(\eta)$. The unchanged total transmission of the
common lead provides uniform domination for the external edges.

Writing $p=p_A$, eliminate the first two probe equations. The last
two become $p M_A+(2p-r)q_{AB}=0$ and
$r M_B-(2p-r)q_{AB}=0$ after doubling the fourth. Their sum gives
the stated compatibility equation. Its derivative at $r=-p$ is
$1/2+p+o(1)$ because $M_B'=-1+o(1)$ and $M_A'=o(1)$ by the
internal leakage bound. The remaining pivot tends to three.
This justifies the local degree argument with the indicated order
of limits.

The compatibility equation also gives
$\sum_i r_i\int(y-r_i)T_i\,dy=\sum_{i<j}(r_i-r_j)^2\int T_{ij}\,dy$
on the spokes, confirming the minus sign in $J-D$. The derivative
of $x(1-x)$ integrated over $0<x<1$ vanishes, so the first-order
offset error multiplies only the already small moment error.
The normalized power function $(8/9)J^3/D^2$ has value three and
gradient $(6,-6)$ at $(3/2,1)$. Thus $O(e^{-L/2+o(L)})$ individual
moment errors and $O(e^{-L+o(L)})$ error of the difference give
the stated $O(e^{-L+o(L)})$ loss. The positive slack in $t$ permits
the parameter errors to be made arbitrarily small at each fixed
$L$, before the small-deficit limit.


## Joint pole budget

I checked the following interactions between the main approximation,
the moving returns, and the five exact equations.

1. In the coordinate $y=z/(\eta s)$, the external logit gap is
   $\eta(s y-b_i)-\eta^2 a_i s y$. On bounded $y$ both reduced
   moments therefore incur $O(\eta)$ linearization errors.
   Their difference has multiplier
   $s(s y-b_i)(1-s y+b_i)$. Subtracting the reference multiplier
   gives a polynomial of degree at most two with coefficients
   $O(|s-1|+|b+d|)$. Its integral against the signed profile error
   is bounded by the raw **absolute** moment estimate. The reference
   multiplier uses the stronger weighted error. On the remaining
   unbounded tails each assembled transmission to the common lead
   is at most the unmodified total. The bound
   $O(w^2e^{o(L)}(1+|y|)^{-4})$ controls quadratic weights. Thus
   all terms in (1) have the claimed sizes.

2. On a fixed neighborhood of each return crossing the main matrix
   is $I+O(\eta e^{o(L)})$ with off-diagonals
   $O(w\eta^2 e^{o(L)})$. Each inactive return has off-diagonals
   smaller than every power of $\eta$ by $|\xi|\gtrsim\eta^{-1/2}$
   and $m=\lceil\log(1/\eta)\rceil$. The diagonal phase differs from
   one by $O(m\sqrt\eta)$ by the product over unit-modulus roots.
   A diagonal perturbation inside or outside the active congruence
   needs an active off-diagonal factor to contribute to an active
   transmission amplitude. The resulting bound by
   $O((m\sqrt\eta+\eta e^{o(L)})/(1+|\xi|^4))$ is integrable even
   with the quadratic moment weight. The constant error
   $O(w\eta^2e^{o(L)}+\eta^{10})$ is integrated only over
   $|\xi|\le C\eta^{-1/2}$, so it costs at most
   $O(w\sqrt\eta e^{o(L)}+\eta^{17/2})$ with that same weight.
   The difference of probabilities is bounded by twice the
   corresponding amplitude difference.

3. The isolated return charge divided by $\eta^2$ is to leading
   order $g(X)\Delta a\,H_l^2\nu_l b_m M_0=g_0 q_l/2$ exactly for
   every $m$. The leading entropy divided by $\eta^{7/2}$ is
   $g(X)(\Delta a)^2 H_l^3(M_2+b_m^2M_0)$. As $m$ grows,
   $M_2+b_m^2M_0\to8/3$ and $H_l^2$ differs from
   $g_0|q_l|/(4g(X)|\Delta a|)$ by $o(1)$ uniformly. This produces
   exactly the $1/3$ factor in (3). The linearization remainders
   use absolute moments of at most order three, bounded uniformly
   by a common integrable majorant. Finite neighborhoods may be
   extended to the whole rescaled line in these leading terms,
   with errors smaller than any power because
   $|\xi|\gtrsim\eta^{-1/2}$ on the omitted tails.
   Away from the returns, the original internal leakage costs
   $O(w^2 e^{o(L)}/\sqrt\eta)=o(1)$ in reduced entropy. This uses
   $\rho>0$ before any diagonal limit.

4. Explicit integration gives
   $j_i=s^2(p_i+1/2)-s b_i$ and
   $e_i=s^3(p_i^2+p_i+1/3)-s^2 b_i(2p_i+1)+s b_i^2$.
   At the reference point both $s$ derivatives are $p_i+1$,
   and both $b_i$ derivatives are $-1$. The first two equations
   solve for $q_{0A},q_{0B}$. The next pivot
   $Z_{0A}-Z_{AB}=-F/((1+r)r)$ is nonzero. The combination of the
   two moment equations weighted by $a_A,a_B$ cancels the remaining
   flow and leaves $-2(d j_A+b j_B)$. The reduced Jacobian has
   determinant $-2d^2/3-d-1/2$, uniformly bounded away from zero.
   The exact residual need only be continuous. On the radius
   $\lambda$ ball the inverse-derivative fixed-point map moves
   every point to within $C(\lambda^2+o(\lambda))$ of the center.

5. The needed strict inequalities are
   $w e^{o(L)}=o(\lambda)$, $\sqrt\eta e^{o(L)}=o(\lambda)$,
   $w^2 e^{o(L)}=o(\sqrt\eta)$, $\lambda w e^{o(L)}=o(\sqrt\eta)$
   and $\lambda^2=o(\sqrt\eta)$. All follow from
   $1/4<\alpha<1/4+\rho/2$, $0<\rho<1/4$ and
   $w=\eta^{1/4+\rho/2}$. Hence the stationary difference of the
   two ideal moments incurs only $o(\sqrt\eta)$ loss at the actual
   zero. The additional entropy is exactly
   $(B/g_0)\sqrt\eta+o(\sqrt\eta)$ in reduced units.

6. The efficiency equality gives $J=3(J-D)$, and physical power
   in units of $K_*\delta^2$ is $2J/(1-\delta)^2$. Thus the first
   loss is $6(B/g_0)\sqrt\eta$ as in the second-order paper.
   The return congruence adds at most $6m=o(A^2)$ poles, while
   $L^2=(1/2+\rho)^2 A^2$. A diagonal selection over fixed positive
   $\rho$ and all sufficiently small deficits gives the coefficient
   $11/(32\pi^2)$ without requiring uniform error bounds as
   $\rho\downarrow0$.
