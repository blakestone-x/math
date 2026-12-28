# Nonperturbative photon-radius return-time and enclosed-mass obstruction

27 December 2026. Analytical candidate beyond checkpoint96's perturbative incoming coupled pulse. Comparison theorem on a smooth untrapped spherical exterior containing a specified encounter, not existence for arbitrary incident data.

## Theorem
In G=c=1, assume the metric solves Einstein equations G=8pi T in spherical polar-areal gauge ds²=-exp(2mu)dt²+A^-1 dr²+r²dOmega², A=1-2m/r>0, exp(lambda)=A^-1/2. Assume constant mass floor m(t,r)>=M0>0 and radial stress rho=T(e0,e0), p_rad=T(e1,e1), j=-T(e0,e1) in the future time/outward radial orthonormal frame satisfies

    p_rad>=0, H(q):=p_rad-2q j+q² rho>=0 for every |q|<=1. (S)

This holds for nonnegative massive or massless Vlasov, a spherical neutral massless scalar, or their sums. Let a neutral future causal geodesic (proper parameter s, b=1 massive; affine s, b=0 null nonzero) cross a fixed detector d inward at t_in, stay strictly below d until crossing outward at t_out, both transverse. Put p=min r on excursion. Assume during the entire encounter the strip between trajectory and detector lies in the stated smooth untrapped region, with (S) and m>=M0. Detector proper time tau_d(t)=int exp(mu(t,d))dt.

Then L>0, p>3M0. At each local radial minimum p0, local mass and pressure obey, E_turn=sqrt(b²+L/p0²),

    L(p0-3m) >= b² m p0² +4pi p0^5 E_turn² p_rad. (T)

Massive trajectories require L>=M0 p0²/(p0-3M0), E_turn>=sqrt(1+M0/(p0-3M0)). Set A0(r)=1-2M0/r, U(r)=A0(r)/r². The proper-time round trip satisfies

    tau_d(t_out)-tau_d(t_in)
       >=2 sqrt(A0(d)) int_p^d dr/[A0(r) sqrt(1-U(r)/U(p))]. (D)

This is exactly the vacuum Schwarzschild null round-trip detector time for mass M0 and pericentre p, attained in that vacuum case. Arbitrary oscillations, angular momentum and pulse mass permitted; no density/current/derivative bounds. Fixed d/M0>3, as p approaches 3M0, RHS equals

    6 sqrt(3) M0 sqrt(A0(d)) log(M0/(p-3M0)) + O_(d/M0)(M0). (L)

Simpler all-p lower bound is 6M0 log((d-3M0)/(p-3M0)), forcing p>=3M0+(d-3M0)exp[-T/(6M0)] for budget T.

Each strictly monotone leg adjacent to a turnaround p0, t=t(r), any outer point r1:

    3 int_(p0)^r1 (m-M0)/r^4 dr
     + (b²/L) int_(p0)^r1 m/r² dr
     + (4pi/L) int_(p0)^r1 r E² H(q) dr
     <= int_(p0)^r1 (r-3M0)/r^4 dr. (M)

Right minus left equals radial affine speed squared Y(r1)/(2L). If r1<=3M0+epsilon, the r^-4 weighted average of enclosed excess mass m-M0 is <=epsilon/3. If at least P_* is enclosed throughout the leg, P_*<=epsilon/3. This caps co-penetrating enclosed mass, NOT total ADM incident mass (separated packets/outside mass can evade the cap).

## Proof: exact acceleration

Write E=sqrt(b²+w²+L/r²), q=w/E. Standard polar-areal geodesic/Einstein equations:

    r_t=exp(mu-lambda) q,
    w_t=-lambda_t w-exp(mu-lambda) mu_r E+exp(mu-lambda)L/(r³ E),
    dt/ds=exp(-mu)E, dr/ds=sqrt(A)w,
    m_r=4pi r² rho, m_t=-4pi r² exp(mu-lambda)j,
    mu_r=(m/r²+4pi r p_rad)/A, lambda_t=-4pi r exp(mu+lambda)j.

Set Y=A w²=(dr/ds)². On a nonzero-w segment, dm/dr=4pi r²(rho-j/q), dA/dr=2m/r²-2(dm/dr)/r. Thus

    dY/dr = (dA/dr)w²+2A w w_t/r_t
     =2m w²/r²-8pi r(rho-j/q)w²+8pi r j w E
       -2(m/r²+4pi r p_rad)E²+2 A L/r³
     =-2 b² m/r² +2L/r³-6mL/r^4-8pi r E² H(q). (1)

Equivalently r_ss is half the last line. This holds also at w=0 directly by differentiating r_s=sqrt(A)w and substituting w_t,dt/ds. For Vlasov at fixed t,r, dnu=(pi/r²)dw' dL', rho=int E'f dnu, j=int E'q'f dnu, p_rad=int E'q'^2 f dnu, so H(q)=int E'f(q'-q)^2 dnu. For a spherical neutral massless scalar, rho=p_rad=(pi_scalar²+chi_scalar²)/2>=|j|=|pi_scalar chi_scalar|, the derivatives orthonormal normal/radial; H(q)>=rho(1-|q|)^2. Sums retain (S); e.g. radial electric Maxwell stress violates it.

At local radial minimum w=0,r_ss>=0, (1) yields (T); L=0 impossible for b=1, and a nonzero null with L=0 cannot have w=0. Thus p0>3M0 for b=1, p0>=3M0 for b=0 (strictness below). Same necessary inequality holds at forward zero at end of w<0 component or past zero at start of w>0 component, because w_t>=0 by respective one-sided derivative, even if a zero does not change sign immediately.

## Proof: exact speed and mass comparison

Let B=b²+L/r², V0=A0 B. By (1),

    d(Y+V0)/dr=-2(m-M0)(b²/r²+3L/r^4)-8pi r E² H(q)<=0. (2)

Derivative is with respect to increasing r, even on incoming legs. On either monotone component adjoining zero w at smaller-radius endpoint p0, Y(p0)=0 by continuity. Integration gives Y(r)<=V0(p0)-V0(r)=Y0(r). Integrating (1) directly, subtracting M0 in angular part, proves equality behind (M).

Because m/A increases in m at fixed r and p_rad>=0, mu_r>=M0/(r² A0)=d(log sqrt(A0))/dr. Integrate at same t: exp(2(mu(t,r)-mu(t,d)))<=A0(r)/A0(d). Since A<=A0 and

    |dr/dtau_d|² = exp(2(mu(t,r)-mu(t,d))) Y/E²,
    Y/E² = A Y/(AB+Y),

and the latter expression is nondecreasing separately in A,Y (B>0,Y>=0),

    |dr/dtau_d|² <= [A0(r)/A0(d)] * A0(r)Y0/(A0(r)B+Y0)
                  = A0(r)^2/A0(d) [1-V0(r)/V0(p0)].

For r>=p0, (b²+L/r²)/(b²+L/p0²)>=p0²/r², so V0(r)/V0(p0)>=U(r)/U(p0). Consequently exact vacuum null speed bound:

    |dr/dtau_d| <= F_p0(r):=A0(r)/sqrt(A0(d)) sqrt(1-U(r)/U(p0)). (3)

## Proof: oscillations, integration and sharp asymptotic

Global minimum p has w=0 and p>=3M0. Every w<0 component between crossings ends at zero (final crossing w>0); every w>0 component begins at zero (initial crossing w<0). Those smaller-radius endpoints p0>=p. U nonincreasing on [3M0,infinity) implies U(p0)<=U(p), so (3) yields |dr/dtau_d|<=F_p(r) throughout, including zeros by continuity, allowing infinitely many components. Primitive with derivative 1/max(F_p(r),xi), xi>0, on [p,d], has absolute time derivative <=1 along the trajectory. Apply from inward crossing to global minimum and minimum to outward crossing, then monotone convergence xi↓0 proves (D). When p=3M0,

    1-U(r)/U(3M0)=(r-3M0)^2(r+6M0)/r³

gives nonintegrable singularity, contradicting finite return. For p>3M0 integrable inverse-square-root lower-end singularity since U'(p)<0. A vacuum Schwarzschild null geodesic with conserved energy squared L U(p) turns at prescribed p>3M0 and returns, saturating speed bounds and (D).

For simpler bound, exp(mu(r)-mu(d))<=1 and E²>=B imply speed squared <=Y/B. Since A0 increases,

    Y0/B<=r²[U(p0)-U(r)]<=r²[U(3M0)-U(r)]
       =(r-3M0)^2(r+6M0)/(27M0² r)<=(r-3M0)^2/(9M0²).

Integrate logarithmic primitive over both legs to get earlier elementary bound.

For sharp asymptotic (L) scale r=M0 x, p=M0 y, d=M0 D, y=3+delta, x=3+s, z=x-y=s-delta and fixed D>3. Dimensionless U(x)=(x-2)/x³; exact factorization

    U(y)-U(x)=z[2 y² delta+(y-2)(3 y z+z²)]/(y³ x³).

Uniformly 0<delta<=s<=s0 small fixed, bracket=9(s+delta)[1+O(s)], hence 1-U(x)/U(y)=(s²-delta²)/3*[1+O(s)], A0(x)=1/3+O(s). Integrand without 2sqrt(A0(d)) and length scale M0 is [3sqrt(3)+O(s)]/sqrt(s²-delta²). Leading integral delta→s0 is 3sqrt(3) arcosh(s0/delta)=3sqrt(3)log(1/delta)+O(1); error integral int s/sqrt(s²-delta²)ds bounded. Remaining interval [3+s0,D] uniformly bounded when delta<s0/2, s0<D-3. This proves (L).

## Implications and limitations

Checkpoint96 produced smooth positive-mass EV pulses returning near any prescribed p>3M0, with small profile-dependent mass, fixed duration independent of exterior observation gate. This establishes a complementary nonperturbative obstruction: increasing pulse mass/density/velocity does not remove the intrinsic photon-radius logarithmic delay. Additional enclosed mass or relative radial stress worsens radial budget; finite particle momentum gives a separate exclusion margin. The mass floor may fail if a moving core is penetrated or expands past the experiment; no bound then. No general nonlinear threshold for collapse versus dispersion, rotating analogue, formation/detection claim, or event-horizon identification. The comparison photon radius need not be a geometric photon orbit of a dynamic metric. The detector proper clock is invariant on its specified fixed-radius worldline; radius and m are geometric. Vacuum sharpness does not assert optimality within fixed-positive-mass probe families.

Standard prior work: spherical EV equations in Andréasson, The Einstein-Vlasov System/Kinetic Theory, Living Rev. Relativity 14 (2011), https://link.springer.com/article/10.12942/lrr-2011-4; massless static EV shells in Existence of Steady States of the Massless Einstein–Vlasov System Surrounding a Schwarzschild Black Hole, Ann. Henri Poincaré (2021), https://link.springer.com/article/10.1007/s00023-021-01104-6; Schwarzschild strong-deflection logarithmic regime in Bozza, Gravitational lensing in the strong field limit, Phys. Rev. D 66 (2002), https://arxiv.org/abs/gr-qc/0208075. Limited search does not establish novelty of the exact dynamic comparison. Checks verify algebraic identities and vacuum quadrature, not a PDE simulation or formal verification.
