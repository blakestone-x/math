# Oscillation on three spectral sites

Use the flat unit-density inventory dynamics of [the two-probe construction](../2026-12-20-thermal-cycle/fixed-two.md). Consider first reciprocal positive contact masses at isolated energies, as in that construction. A site means one distinct energy, regardless of how many pairs exchange particles there. Each mass $w$ on $ij$ contributes outgoing current $w(f_i-f_j)$ at $i$ and its opposite at $j$, with energy current obtained by multiplying by the site energy.

**Theorem.** With at most two spectral sites there is no nonconstant periodic orbit, for any finite number of floating probes. With three sites and two floating probes one can realize a hyperbolic attracting periodic orbit at **any fixed distinct pair of positive-temperature leads**. Two probes are minimal. The hot particle current varies along the cycle, and the same device has a hyperbolic unstable equilibrium.

The three-site example gives either eight deterministic swap intervals with no direct lead exchange or a symmetric rational inner four-port with **three simple determinant poles**. In the latter case the total transmission to other ports can be uniformly as small as desired over every energy and input port. Each physical terminal has one mode.

The state and power conclusions of [the four-site theorem](../2026-12-20-thermal-cycle/fixed-two.md) all hold. Specifically, choose $T_H\ge T_C$ and $s$ strictly between these temperatures, or equal to their common value. Let $E_0=(\mu_H+\mu_C)/2$. On both indicated invariant sets every probe temperature and potential can be kept arbitrarily close to $s$ and $E_0$ respectively. At unequal temperatures hot heat input is positive throughout, and for nonzero voltage either sign of average power can be selected at the prescribed leads. Equal-temperature devices consume power. Equal potentials give zero electrical work.

The lower bound is about isolated point sites. It does not exclude two-pole rational devices with nonzero widths. The upper bounds are asymptotic and supply no lower bound on signal, frequency or delivered power.

## 1. Why two sites cannot oscillate

For each site separately keep the lead occupations fixed, and let $u_i$ be the probe occupations there. Write
$$
       (Lu)_i=\sum_j w_{ij}(u_j-u_i)
$$
for the incoming particle current, including the prescribed boundary occupations in the sum. Choose reference occupations $v_i\in(0,1)$ harmonic at every probe, with the given boundary values. On components touching leads use the finite Dirichlet solution, on other components a common constant. Use $u=v$ at the leads.

The Bernoulli divergence
$$
      B(u,v)=u\log(u/v)+(1-u)\log((1-u)/(1-v))
$$
is jointly convex by the log-sum inequality. At a probe, summing its supporting-plane inequalities gives
$$
  B_u(u_i,v_i)(Lu)_i
    \le \sum_j w_{ij}[B(u_j,v_j)-B(u_i,v_i)]
$$
because $(Lv)_i=0$. Summing over the probes, the right side is nonpositive by reciprocity and vanishing divergence at the leads. Equality requires equality in every edge inequality at that site. At an edge of positive weight this means both ratios $u/v$ and $(1-u)/(1-v)$ agree between its ends, by strict convexity of $z\log z$ in the two perspective terms. Consequently equality requires $(Lu)_i=0$ at each probe. Indeed a component touching a lead has both ratios one throughout. On a component without a lead the common reference value makes the occupations constant.

Denote the actual logit at probe $i$ by $a_i+b_i E$ with $b_i>0$. Since there are at most two sites, interpolate the reference logits at each probe by an affine function $\alpha_i+\beta_i E$. The reference slope may have either sign. Write $N_i,W_i$ for the particle and energy inventories in physical energy with filled reference sea below zero. As in [the inventory formula](../2026-12-20-thermal-cycle/fixed-two.md),
$$
       N_i=-a_i/b_i,\qquad W_i=(a_i^2+c)/(2b_i^2),
                \qquad c=\pi^2/3 .
$$
The function $S(N,W)=\sqrt{c(2W-N^2)}$ has gradient $(a,b)$ there. Along the dynamics
$$
 \frac{d}{dt}\sum_i[\alpha_i N_i+\beta_i W_i-S(N_i,W_i)]
        =\sum_{\text{sites}}\sum_i B_u(u_i,v_i)(Lu)_i\le0 .
$$
Indeed $B_u$ is the reference Fermi logit minus the actual one. Equality requires zero incoming currents at every site, hence a stationary state. This rules out every nonconstant periodic orbit, without requiring the interpolated reference to be an admissible Fermi state.

The same argument works for any number of sites if the separate harmonic reference logits lie on one affine line per probe. A single probe cannot sustain a cycle even without this condition, by the negative-divergence argument in [Section 6 of the two-probe proof](../2026-12-20-thermal-cycle/fixed-two.md), which works also for nonzero point masses.

## 2. A third-order limit

Take a large $p>0$ and set
$$
       r=-p,\quad D=p-r=2p,\quad H_0=p^2+c,\quad y=1/4,\qquad
       l_0=\frac{p^2-c}{H_0}-y>0 .
$$
We first prove the existence of an attracting hyperbolic cycle for the system
$$
\begin{aligned}
 H_0Y' &= D^2(X-Y)-DK(1-e^{-Y}),\\
 X'-p Z'&=Y-(1+y)X-l(X-D Z),\\
 -p X'+H_0 Z'&=lD(X-D Z)+K(1-e^{-Y})
\end{aligned}                                                       \tag{1}
$$
for suitable $0<l<l_0$ and $K>0$. Its mass matrix is positive definite.

The characteristic polynomial at zero is $P(\lambda)=\lambda^3+A\lambda^2+B\lambda+C$, with
$$
\begin{aligned}
 A&=a+u K,& a&=\frac{D^2}{H_0}+\frac{(1+y+l)H_0}{c},&
 u&=D/H_0,\\
 B&=b+v K,& b&=\frac{D^2[y+l(2+y)]}{c},&
 v&=D(l-l_0)/c,\\
 C&=d+w K,& d&=\frac{l y D^4}{cH_0},&
 w&=\frac{l y D^3}{cH_0}.
\end{aligned}                                                       \tag{2}
$$
For example it is the determinant below divided by $cH_0$:
$$
 \begin{pmatrix}
 H_0\lambda+D^2+DK&-D^2&0\\
 -1&\lambda+1+y+l&-p\lambda-lD\\
 -K&-p\lambda-lD&H_0\lambda+lD^2
 \end{pmatrix}.
$$

As a polynomial in $K$, $AB-C$ has positive constant $ab-d$ and negative quadratic coefficient $uv$. Indeed $b> l y D^2/c$ and $a>D^2/H_0$. Thus it has one positive root $K_*$ with negative derivative there. At that root $B=C/A>0$ and $P=(\lambda+A)(\lambda^2+\omega^2)$ with $\omega^2=B$. The conjugate pair moves to the right at speed $-(AB-C)'/[2(A^2+B)]>0$, by implicit differentiation. As $l\uparrow l_0$ the quadratic coefficient tends to zero and the linear coefficient tends to the strictly positive limit of $ub-w$, since $b>w/u$. Hence
$$
               K_*\to\infty,\qquad
               \omega^2\to\omega_0^2=l_0 y D^2/c>0 .
$$

### The cubic sign

At the crossing let $M$ denote the ordinary linearization after inverting the mass matrix. Denote by $b_*$ the vector obtained by applying that inverse to $(-DK_*,0,K_*)^\top$. The nonlinear remainder is $b_*(1-e^{-Y}-Y)$. With $e=(1,0,0)^\top$ the scalar response is
$$
 R(\lambda)=e^\top(\lambda I-M)^{-1}b_*
      =-\frac{K_*(u\lambda^2+v\lambda+w)}{P(\lambda)} .
$$
This follows from the rank-one dependence of $M$ on $K$, by differentiating the characteristic determinant. The $i\omega$ eigenvector can be normalized by $Y=1$, since the first row otherwise forces $X=0$ and the second then forces $Z=0$. By the quadratic vector equations of [Section 1 of the two-probe proof](../2026-12-20-thermal-cycle/fixed-two.md), the resonant cubic coefficient in this normalization is
$$
        (\operatorname{Res}_{i\omega}R)
               \left[\tfrac12+\tfrac12 R(2i\omega)+R(0)\right].   \tag{3}
$$
In fact the $Y$ coefficients of $z^2,z\bar z$ after removal of the quadratic terms are $-R(2i\omega)/2,-R(0)$, and projection of $b_*$ onto the center eigenvector gives the residue.

Write $P_0(\lambda)=\lambda^3+a\lambda^2+b\lambda+d$. Then $R=-1+P_0/P$. At $l\uparrow l_0$ both $R(0)$ and $R(2i\omega)$ tend to $-1$ because $A\to\infty$. Moreover
$$
      A\,\operatorname{Res}_{i\omega}R
         =\frac{A P_0(i\omega)}{2i\omega(A+i\omega)}
        \longrightarrow
             \left.\frac{P_0(i\omega_0)}{2i\omega_0}\right|_{l=l_0}.
$$
The limit has strictly positive real part $(b(l_0)-\omega_0^2)/2$. Hence (3) has strictly negative real part for $l$ sufficiently close to $l_0$ from below. For such fixed $l$, taking $K$ just above $K_*$ gives a small hyperbolic attracting periodic orbit and an unstable hyperbolic origin by the supercritical Hopf theorem.

### A family of visible outputs

For fixed $0<\rho_r,\rho_p<1$ consider
$$
  \mathcal O=\rho_r[(r/D)Y'+X-Y+l(X-DZ)]+\rho_p y X .            \tag{4}
$$
This observable is nonconstant on the small cycle for $l$ close enough to $l_0$ and $K$ close enough to $K_*$ on the indicated sides. In fact by the second row of (1) it equals
$$
      \rho_r[(r/D)Y'-X'+pZ']+(\rho_p-\rho_r)yX.
$$
At the crossing the normalized eigenvector has
$$
     X=1+K_*/D+i\omega H_0/D^2,\qquad
     Z/X=\frac{1+y+l+i\omega-1/X}{lD+i p\omega}.
$$
Thus as $l\uparrow l_0$, the coefficient of (4) on the eigenvector divided by $X$ tends to
$$
    \rho_r i\omega_0\,\frac{p(1+y)-p l_0}{l_0D+i p\omega_0}
                           +(\rho_p-\rho_r)y.
$$
Its imaginary part is strictly positive since $0<l_0<1$. The nonzero leading harmonic proves the assertion.

## 3. Choosing the sites

Work in $E=E_0+\sigma x$ and use $F(z)=1/(1+e^z)$ and $g=F(1-F)$. The two lead profiles in $x$ are $f_H,f_C$. We need $\sigma<T_H$ and strict lead bracketing of $F(r),F(p)$ at $r,p$ respectively. We also need $f_H(r)<F(r)<f_C(r)$ and $E_0+\sigma r<\mu_H$.

For unequal temperatures take $\sigma=s$ and choose $p$ sufficiently large. All conditions then hold by the slopes of the lead logits. For equal temperatures assume first $\mu_H<\mu_C$. At $\sigma=s=T_H$, the lead logits are $x\pm(\mu_C-\mu_H)/(2s)$, so choose a fixed large $p$ and then $\sigma$ slightly smaller than $s$, retaining all strict inequalities. In both cases use $p$ large enough that $l_0>0$. Define $\rho_r,\rho_p$ as the hot fractions interpolating $F(r),F(p)$ between the respective lead occupations. Fix $l,K$ and a cycle as in Section 2 for these fractions.

Use a large parameter $Q$ and put
$$
       z=Q^{1/4},\qquad t_0=D z+\frac{K}{D l},\qquad
       M_0=D t_0+K,\qquad f=r-QD.
$$
The letter $f$ without a subscript denotes the far site. For large $Q$, $F(f)>f_H(f)$ by $\sigma<T_H$. Take the two probe logits to be
$$
\begin{aligned}
 A:\ & a+b_A(x-r),& b_A&=1+Y/(QD),\\
 B:\ & p+(t_0+X)/Q+b_B(x-p),& b_B&=1+(z+Z)/Q .
\end{aligned}                                                     \tag{5}
$$
Initially pin $a=r$. At this intercept the temperatures are $\sigma/b_i$ and the chemical potentials are
$$
      E_0+\sigma(r-r/b_A),\qquad
      E_0+\sigma\left(p-\frac{p+(t_0+X)/Q}{b_B}\right).
$$
These converge uniformly to $\sigma$ for the temperatures and $E_0$ for the potentials, on any compact set of $(Y,X,Z)$.

Use the following positive contacts. The small parameter $h$ will be taken to zero at fixed $Q$.

| Site | Pair or contact | Weight |
|:--|:--|:--|
| $r$ | $A$ to the leads | $h^{-2}$ |
| $r$ | $AB$ | $l/g(r)$ |
| $p$ | $AB$ | $1/g(p)$ |
| $p$ | $B$ to the leads | $y/g(p)$ |
| $f$ | $AB$ | $K e^{-f}/(Q^2D)$ |
| $f$ | $AH$ | $M_0/[Q^2D(F(f)-f_H(f))]$ |

At $r$ the effective lead occupation is $F(r)$ and at $p$ it is
$$
         m_p=F(p+t_0/Q)-\frac{g(p)}{Qy}(t_0+K/D).
$$
Since $m_p\to F(p)$ the split at $p$ is strictly positive for sufficiently large $Q$, and the hot fraction there converges to $\rho_p$.

## 4. Exact currents and their limits

Let $J_r,J_p,J_f$ be the $AB$ particle currents from $A$ at the three sites. Write $j_p$ for the external current from $B$ at $p$, and $j_f$ for the external current from $A$ at $f$. Use outgoing particle and centered first-moment residuals $P_i,S_i$, with multipliers $1,x-r$ at $A$ and $1,x-p$ at $B$. Exactly,
$$
\begin{aligned}
 P_A&=h^{-2}(F(a)-F(r))+J_r+J_p+J_f+j_f,\\
 S_A&=D J_p-QD(J_f+j_f),\\
 P_B&=j_p-J_p-J_r-J_f,\\
 S_B&=D J_r+(Q+1)D J_f .
\end{aligned}                                                     \tag{6}
$$

On $a=r$, as $Q\to\infty$ the following estimates hold in $C^1$ on fixed compact state boxes:
$$
\begin{aligned}
 Q J_r&=K/D+l(X-DZ)+o(1),\\
 Q J_p&=t_0+X-Y+o(1),\\
 Q j_p&=t_0+K/D-y X+o(1),\\
 Q^2D J_f&=-K e^{-Y}+o(1),\\
 Q^2D j_f&=M_0+o(1).
\end{aligned}                                                     \tag{7}
$$
Indeed at $r$ the logit of $B$ is $r+[K/(Dl)+X-DZ]/Q$. At $p$ the $A$ logit is $p+Y/Q$. Taylor expansion proves the first three formulas since $t_0^2/Q\to0$. At $f$ the $A$ logit is $f-Y$, and the $B$ logit is
$$
           f+(t_0+X)/Q-(1+1/Q)D(z+Z).
$$
The $B$ vacancy divided by $e^f$ therefore tends to zero with its first derivatives. This proves the fourth estimate. For the fifth, $F(f)-f_H(f)$ is asymptotic to the hot vacancy, of order $\exp(\sigma f/T_H)$ with fixed positive prefactor. Its ratio to $e^f$ tends to infinity exponentially. Thus even after multiplication by $M_0=O(Q^{1/4})$, replacing $F(f-Y)$ by $F(f)$ has vanishing error in that estimate.

Use the inventory formulas in [Section 3 of the two-probe proof](../2026-12-20-thermal-cycle/fixed-two.md). In units of $\sigma$ and time $\theta=t/\sigma$, the particle and centered energy inventories for logit $\alpha+\beta(x-x_*)$ are $N=-\alpha/\beta$ and $W=(\alpha^2+c)/(2\beta^2)$, with rates $-P,-S$. Write $G_i$ for their positive definite negative Jacobian in $(\alpha,\beta)$ at probe $i$. On $a=r$ the $W_A$ equation and both $B$ equations give
$$
     H_0 Y'=QD b_A^3 S_A,\qquad
     G_B \binom{X'}{Z'}=Q\binom{P_B}{S_B}.                       \tag{8}
$$
Here $G_B$ tends in $C^1$ to the matrix with rows $(1,-p),(-p,H_0)$. From (6)–(7) and $M_0=D t_0+K$,
$$
\begin{aligned}
 Q S_A&=D(X-Y)-K(1-e^{-Y})+o(1),\\
 Q P_B&=Y-(1+y)X-l(X-DZ)+o(1),\\
 Q S_B&=lD(X-DZ)+K(1-e^{-Y})+o(1).
\end{aligned}
$$
This gives $C^1$ convergence of (8) to (1). The hyperbolic invariant sets persist for sufficiently large $Q$.

At each such fixed $Q$ remove the pin by using the actual contacts of the table. In the coordinates $(a,W_A,X,Z)$ the fast equation is
$$
    h^2 a'=(G_A^{-1})_{11}(F(a)-F(r))+O(h^2)
$$
with $W_A'=-S_A$ and the current $B$ equations. In fast time these equations are smooth in $h^2$, and the graph $a=r$ has strictly negative transverse derivative $-(G_A^{-1})_{11}g(r)$ uniformly on compact neighborhoods. The normally attracting graph and continuation argument in [Section 4 of the two-probe proof](../2026-12-20-thermal-cycle/fixed-two.md) applies directly, with the limiting graph field (8). Both invariant sets persist for small $h>0$, with an additional stable direction. On the cycles the coordinates and their time derivatives converge up to aligning phases and periods. Taking $\sigma$ sufficiently close to $s$ in Section 3, then $Q$ large and $h$ small, gives all requested strict state bounds.

## 5. Reading the cycle and realizing three poles

Let $\rho_{p,Q}$ be the actual hot fraction at $p$. The outgoing hot particle current, up to an additive state-independent constant, is exactly
$$
        -\rho_r(P_A-J_r-J_p-J_f-j_f)-\rho_{p,Q}j_p-j_f.
$$
As $h\to0$, $P_A=-N_A'$ tends on the cycles to $-rY'/(QD b_A^2)$. Consequently phase differences of the current multiplied by $Q$ tend, first as $h\to0$ and then as $Q\to\infty$, to phase differences of (4), by (7). This proves a nonconstant signal for finite parameters by selecting two phases with strict separation.

At $r$ the hot lead occupation is strictly below $F(r)$, and $E_0+\sigma r<\mu_H$. At fixed $Q$ this site's hot particle current is strictly negative of order $h^{-2}$ on the continued orbits, and its hot heat contribution is strictly positive of the same order. Other sites contribute bounded amounts. The total hot particle current is therefore negative and hot heat positive in the unreflected construction. At unequal temperatures either orientation of chemical potentials was permitted. To prescribe the opposite current sign at the same leads, first apply the construction at potentials $-\mu_H,-\mu_C$, then reflect energies and potentials in zero and complement occupations. This conjugates the dynamics, reverses particle currents and preserves heat. It also treats the opposite bias orientation at equal temperatures. The period-averaged power is $(\mu_C-\mu_H)\overline{I_H}$ since all probe inventories return to their starting values.

For the deterministic device replace each pair weight by a swap interval of proportional physical width. Use adjacent intervals at each common site. The eight intervals may have disjoint interiors at sufficiently small common scale. After division by that scale, currents converge in $C^1$ on compact state neighborhoods.

For the rational realization, each site is a star. Its hub is $A$ at $r$, $B$ at $p$ and $A$ at $f$. Use one row per star as in [Section 6 of the two-probe construction](../2026-12-20-thermal-cycle/fixed-two.md). For incident weights $w_i$ and parameter $0<\delta<1$, take row entries $(1+\delta)\sum_i w_i/(2\delta)$ at the hub and $(1+\delta)w_i/2$ at the leaves. At fixed finite $Q,h$ the extra leaf-pair weights $\delta w_i w_j/\sum_l w_l$ give a vanishing $C^1$ perturbation as $\delta\downarrow0$. The isolated-row transmission supremum is at most $4\delta/(1+\delta)^2$. Fix $\delta$ sufficiently small, then take the common narrow-width limit of [the rational scattering theorem](../2026-12-20-multistability/poles.md). The resulting symmetric rational inner matrix has three simple determinant poles and the desired uniform transmission bound, with scaled currents converging in $C^1$ to the three-row model. Under reflection use $\overline{S(-\bar z)}$.

The common scale in either device only rescales time and observables. Both hyperbolic invariant sets and the strict state bounds, signs and phase differences persist. This proves the claims.

## 6. Numerical diagnostic

Run `python3 three.py` with NumPy and SciPy. The [script](three.py) cross-checks (2) against the generalized linearization and compares (3) with direct eigenvector projection after solving the quadratic vector equations. For $p=4,l=0.2,y=1/4$ it gives $K_*=25.617392159$, $\omega=0.777317655$ and real cubic coefficient $-0.113069389$. At $K=1.01K_*$ it shoots for periodic solutions in (1) and (8), using complex-step derivatives in the variational equation. The [replay](three.txt) gives a larger nontrivial Floquet magnitude about $0.954$. The smaller magnitude is below the displayed resolution.

The $(1)$ row samples (4) with the two fractions set to one for normalization. The pinned runs use $Q=10^{12}$ with potentials $\mu_C=-\mu_H$ and the sampled range of $Q$ times the state-dependent hot current. The generator and consumer labels have $T_H=2,T_C=1,\sigma=1.5$ with $\mu_H=0.12,-0.12$ respectively. The thermal-only row uses those temperatures and scale with $\mu_H=0$. The bias-only row uses common temperature $1.5$, $\sigma=1.49$ and $\mu_H=-0.12$. The sign labels refer to continuation at sufficiently small $h$.

These are floating-point diagnostics of the reduced systems. Scaled vacancy formulas avoid forming the exponentially large weights. The proof is analytic and the diagnostics do not certify a particular finite choice of $h$ or bandwidth.
