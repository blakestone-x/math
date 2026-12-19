# A six-window reciprocal engine with two probes near the hot reservoir

**Proposed analytic counterexample.** In the ideal measurable scattering model with two floating Fermi reservoirs and one mode at every terminal, for each fixed pair of positive temperatures $T_H>T_C$,

$$
\liminf_{\delta\downarrow0}\frac{P_1(\delta)}{\delta^2}\ \ge\ 3K_*.
$$

Thus a conjectured coefficient $2K_*$ at one mode fails. We do not establish sharpness. The mechanism uses three disjoint crossings into the cold lead, supplied by three other narrow bands. The probe-to-probe current runs backwards in the orientation used for calculation. It corrects both probes' energy balances.

## Model and resources

Use $k_B=h_{\rm Planck}=1$, $\mu_H=0$, $\mu_C=V>0$, $\beta_i=1/T_i$, $x_i=\beta_i(E-\mu_i)$, $f(x)=1/(1+e^x)$, and $w(x)=-f'(x)$. Define $g=\beta_C-\beta_H$, $h=\beta_H/g$, $\Delta=T_H-T_C$ and $E_0=V\beta_C/g$. For each $v>0$ take $V=\Delta v$, so $E_0=T_H v$. The direct one-window coefficient at this bias is

$$
K(v)=\tfrac98(T_H/T_C)\Delta^2 v^3 w(v),\qquad K_*=\max_{v>0}K(v).
$$

For comparison, the calculation below with only the $HC$ band gives $K(v)$ directly. The maximum exists by continuity and decay at both endpoints.

At every energy the scatterer is the identity or one transposition, hence a symmetric unitary with a single channel at each terminal. A band on edge $ij$ contributes $f(x_i)-f(x_j)$ to the outgoing particle density at $i$ and its negative to $j$. Write $J$ and $Q$ for the hot particle and energy currents integrated over the full line, and $P=VJ$. Both corresponding integrals vanish separately at each probe. No other heat source or leak is included. The only small-gap limit used to justify the devices holds *all four reservoir states fixed*.

## Choice of states and crossings

Let $z=g(E-E_0)$ and fix $0<e<1/10$. The letter $e$ in the construction denotes a small parameter. Define

$$
x_i=v+(h+s_i)z+r_i,
\qquad
(s_H,s_A,s_B,s_C)=(0,e,2e,1),
\qquad
(r_H,r_A,r_B,r_C)=(0,e^2,-e^2,0).
$$

These prescribe $\beta_i=g(h+s_i)>0$ and $\mu_i=E_0-(v+r_i)/\beta_i$. Set $d_{ij}=s_j-s_i>0$ in each listed orientation. The common crossing value is $X_{ij}=v+(h+s_i)z_{ij}+r_i$, where $z_{ij}=(r_i-r_j)/d_{ij}$. Write $D=2-3e$.

| Edge | $d_{ij}$ | $z_{ij}$ | Target signed current $q_{ij}$ |
|---|---:|---:|---:|
| $HC$ | $1$ | $0$ | $1/2$ |
| $HA$ | $e$ | $-e$ | $1/3$ |
| $HB$ | $2e$ | $e/2$ | $2/3$ |
| $AC$ | $1-e$ | $e^2/(1-e)$ | $(1-e)/D$ |
| $BC$ | $1-2e$ | $-e^2/(1-2e)$ | $(1-2e)/D$ |
| $AB$ | $e$ | $2e$ | $-1/(3D)$ |

The strict order $z_{HA}<z_{BC}<0<z_{AC}<z_{HB}<z_{AB}$ holds throughout. At leading order the particle equations are $q_{HA}=q_{AC}+q_{AB}$ and $q_{HB}+q_{AB}=q_{BC}$. For the two $z$-moment equations the identities are

$$
-e/3=e^2/D-2e/(3D),\qquad
e/3-2e/(3D)=-e^2/D.
$$

In particular the hot current coefficient is $J_0=1/2+1/3+2/3=3/2$ with zero leading hot $z$-moment.

## Exact floating balances

Put $\sigma_{ij}=\operatorname{sign}(q_{ij})$. Swap $i$ and $j$ on the interval from $z_{ij}$ to $z_{ij}+\sigma_{ij} t c_{ij}$, using positive widths $tc_{ij}$ for $t>0$. The interval is always integrated from smaller to larger $z$. Put

$$
c_{ij}^0=\sqrt{\frac{2|q_{ij}|}{d_{ij} w(X_{ij})}}.
$$

Let $I_{ij}$ and $Z_{ij}$ be the integrals of $f(x_i)-f(x_j)$ and $z(f(x_i)-f(x_j))$ over this interval in $dz$. At the crossing, the density has zero value and derivative $d_{ij} w(X_{ij})$. Therefore

$$
(I_{ij},Z_{ij})/t^2
=\tfrac12 \sigma_{ij} d_{ij}w(X_{ij})c_{ij}^2(1,z_{ij})+O(t).
$$

These divided integrals extend smoothly to a neighborhood of $t=0$. Indeed substitute $z=z_{ij}+\sigma_{ij}tc_{ij} y$ with $0\le y\le1$, use the positive length $tc_{ij}$ for $t>0$, and extend the resulting formula analytically in $t$. The factor from the density vanishes at $t=0$.

Form the four probe equations from these divided pairs, with signs as in the leading balances. Hold $c_{HC}$ and $c_{AB}$ at their initial values. At $t=0,c=c^0$ the equations vanish. The Jacobian in $(c_{HA},c_{AC},c_{HB},c_{BC})$ has two diagonal blocks. Their columns are nonzero multiples of the vectors $(1,z_{HA}),(1,z_{AC})$ and $(1,z_{HB}),(1,z_{BC})$, respectively. Each pair is independent by strict separation. The implicit function theorem gives positive widths with $c_{ij}(t)=c_{ij}^0+O(t)$ solving the *exact* equations for all sufficiently small positive $t$. This ensures both particle and energy balance, since $E=E_0+z/g$. All intervals remain disjoint for such $t$ because $e$ is fixed first.

## Entropy and power

The edge entropy density is $(x_j-x_i)(f(x_i)-f(x_j))\ge0$ on the band. Denote total entropy production in $dE=dz/g$ by $S$. Summing the terminal contributions, using both probe balances, yields $S=g(Q-E_0J)$. Integration on each side of a crossing gives

$$
\begin{aligned}
J &= (t^2/g)J_0+O(t^3),\\
S &= \frac{t^3}{3g}\sum_{ij}d_{ij}^2 w(X_{ij})(c_{ij}^0)^3+O(t^4)
=\frac{2\sqrt{2}\, t^3}{3g}\,B+O(t^4),\\
B &= \sum_{ij}\sqrt{\frac{d_{ij}}{w(X_{ij})}}\,|q_{ij}|^{3/2}.
\end{aligned}
$$

In particular $J,Q>0$ and the realized relative Carnot gap is

$$
\delta(t)=1-\frac{VJ}{(\Delta/T_H)Q}
=\frac{S}{g E_0 J+S}
=\frac{2\sqrt2\,B}{3gE_0 J_0}t+O(t^2).
$$

This ratio extends smoothly across zero with positive derivative. Every sufficiently small prescribed gap is therefore attained at equality. At fixed $e,v$ the achieved coefficient is

$$
\lim_{t\downarrow0}\frac{P}{\delta(t)^2}
=\frac98 \frac{V}{g}(gE_0)^2\frac{J_0^3}{B^2}
=K(v)\frac{J_0^3}{w(v) B^2}.
$$

Now take $e\downarrow0$ in this lower bound on the liminf. Every $X_{ij}$ tends to $v$. The three edges $HA,HB,AB$ cost $O(\sqrt e)$ in $B$. The other three converge to equal contributions, yielding $B\sqrt{w(v)}\to3/(2\sqrt2)$ and $J_0^3/(w(v)B^2)\to3$. Maximizing in $v$ proves the claimed bound. No uniform estimate on the implicit function radius as $e\downarrow0$ is needed.

## A fixed rational witness

Take $T_H=2,T_C=1,V=3,e=1/100$. Then $v=3,h=1,g=1/2,E_0=6$. All six crossings are given below. The target currents use $D=197/100$.

| Edge | $z_{ij}$ | $X_{ij}$ | $q_{ij}$ |
|---|---:|---:|---:|
| $HC$ | $0$ | $3$ | $1/2$ |
| $HA$ | $-1/100$ | $3-1/100$ | $1/3$ |
| $HB$ | $1/200$ | $3+1/200$ | $2/3$ |
| $AC$ | $1/9900$ | $3+1/4950$ | $99/197$ |
| $BC$ | $-1/9800$ | $3-1/4900$ | $98/197$ |
| $AB$ | $1/50$ | $3+203/10000$ | $-100/591$ |

Since $|(\log w)'|\le1$, each factor $\sqrt{w(3)/w(X_{ij})}$ is at most $\exp(203/20000)<1011/1000$, using $\exp(x)\le 1/(1-x)$ for $0\le x<1$. The $HC,AC,BC$ terms in $\sum\sqrt{d_{ij}}|q_{ij}|^{3/2}$ are each below $(503/1000)(71/100)$. The $HA,HB,AB$ terms are below $20/1000,78/1000,8/1000$ respectively by squaring. Hence $B\sqrt{w(3)}<6/5$. Also $\max_{v>0} v^3w(v)\le27\exp(-3)$ and $\exp(3)>20$ by the Taylor sum through degree eight. The achieved coefficient divided by $K_*$ is strictly greater than

$$
\frac{27}{8}\left(\frac56\right)^2\left(\frac{20}{21}\right)^2=\frac{625}{294}>2.
$$

This particular engine uses fixed, distinct probe states and no bias optimization. A violation of either leading probe moment or singularity of the four-width Jacobian would invalidate this construction. The accompanying arithmetic check tests those conditions and the explicit witness bounds. It does not certify the analytic limit by finite sampling.

## Scope

The argument shows a gain in the leading coefficient while actual power tends to zero. It assumes arbitrarily sharp, independently placed bands. No estimate on fabrication tolerance, robustness to heat leakage or practical finite-gap advantage follows. The same device is admissible when each probe is allowed more modes, with unused modes reflected. This alone does not disprove the proposed coefficient $(N+1)K_*$ for $N\ge2$.
