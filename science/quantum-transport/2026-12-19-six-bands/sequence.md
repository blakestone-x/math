# A six-band, one-mode counterexample to the two-channel conjecture

**Proposed analytic counterexample.** Consider a reciprocal four-terminal heat engine on the full real energy axis with a single mode at each terminal. The two Fermi probes conserve both particle and energy currents separately. In the conventions below, the supremum $P_1(\delta)$ at efficiency at least $1-\delta$ times Carnot satisfies

$$
\liminf_{\delta\downarrow0}\frac{P_1(\delta)}{\delta^2}\ \ge\ 3K_* .
$$

This is at least 50% above the conjectured one-mode coefficient $2K_*$. The proof gives one continuous family of scatterers, with no order-of-limits choice of probe temperatures. It gives no upper bound. For larger per-probe mode budgets, padding by reflection gives the same lower bound.

## Model and mechanism

Set $k_B=h=1$. Fix $T_H>T_C>0$ and a dimensionless bias $v>0$. Write

$$
V=(T_H-T_C)v,\qquad U=T_Hv,\qquad
u=E-U,\qquad c=T_C^{-1}-T_H^{-1},\qquad
F(x)=(1+e^x)^{-1},\quad g=-F'.
$$

Take $f_i(E)=F(x_i(E))$ with
$x_H=E/T_H$, $x_C=(E-V)/T_C=x_H+cu$.
For small $t>0$ set

$$
x_A=x_H+c(t^2 u+Ut^4),\qquad x_B=x_H+c(t^2 u-Ut^4).
$$

Both probes have the same strictly positive inverse temperature $1/T_H+ct^2$. Their chemical potentials are $cU(t^2\mp t^4)/(1/T_H+ct^2)$, respectively. Their occupations differ slightly at every finite energy. This supplies a way to exchange a small particle current at a large lever arm in energy.

At each energy swap only one pair, reflecting all other modes. Reflect every mode outside the six intervals. These scattering matrices are symmetric unitary permutations. Label a swap by its positive net current direction. The first five intervals start at the indicated crossing and extend to its right. The sixth begins a fixed distance above $E=U$.

| Swap | Left endpoint in $u$ | Affinity $p_{ij}=(x_j-x_i)/c$ | Width |
|---|---:|---:|---:|
| $H\to C$ | $0$ | $u$ | $D t^5$ |
| $H\to A$ | $-Ut^2$ | $t^2(u+Ut^2)$ | $D t^4 L_{HA}$ |
| $H\to B$ | $+Ut^2$ | $t^2(u-Ut^2)$ | $D t^4 L_{HB}$ |
| $A\to C$ | $+Ut^4/(1-t^2)$ | $(1-t^2)u-Ut^4$ | $D t^5 L_{AC}$ |
| $B\to C$ | $-Ut^4/(1-t^2)$ | $(1-t^2)u+Ut^4$ | $D t^5 L_{BC}$ |
| $B\to A$ | $U$ | $2Ut^4$ | $R t^8 L_{BA}$ |

Here $D=3U/2$ and $R=D^2g(v)/(4Ug(2v))$. Each $L_{ij}=1+O(t)$ will be chosen to enforce exact conservation. Consequently all intervals are disjoint for small $t$. The cold terminal uses its one mode successively in three distinct intervals. The two probe currents from the hot terminal arrive at very different mean energies. The last interval shifts enough energy from $B$ to $A$ to reconcile their two energy balances.

## Exact solvability of the six-band construction

Within each interval let $r_{ij}=F(x_i)-F(x_j)\ge0$, $J_{ij}=\int r_{ij}\,du$, and $M_{ij}=\int u r_{ij}\,du$. Put $J=cg(v)D^2 t^{10}/2$. Choose two auxiliary variables $x,y$ near one. Impose the five scalar equations

$$
(J_{HA},J_{HB},J_{AC},J_{BC},J_{BA})
=J\big(x,\,2-x,\,x+t^2y,\,2-x-t^2y,\,t^2y\big).
$$

They give both probe particle balances exactly. In each of the first four equations divide by $J$, and in the fifth divide by $t^2J$. The normalized left sides extend analytically to $t=0$, with respective values

$$
(L_{HA}^2,L_{HB}^2,L_{AC}^2,L_{BC}^2,L_{BA}).
$$

To see this, rescale each interval to $[0,1]$, using
$r_{ij}=c p_{ij}\int_0^1 g(x_i+s c p_{ij})\,ds$.
The powers of $t$ in the width and $p_{ij}$ cancel the displayed normalization exactly. The residual integrands are analytic near $t=0$ on compact domains. In the first four equations the affinity grows linearly from zero, giving the factor $1/2$ in $J$. In the last equation its constant value gives the chosen $R$. By the implicit function theorem there are unique nearby analytic width factors as functions of $(t,x,y)$, all equal to one at $(0,1,1)$.

Next solve the two remaining equations

$$
\frac{M_{HA}+M_{BA}-M_{AC}}{Ut^2J}=0,\qquad
\frac{M_{HB}-M_{BC}-M_{BA}}{Ut^2J}=0.
$$

These enforce energy conservation because particle conservation already holds. With the same change of variables these left sides also extend analytically to $t=0$. Indeed, $u/(Ut^2)$ tends uniformly to $-1,+1,0,0$ in the $HA,HB,AC,BC$ bands. In the last band use $u/U\to1$ with $J_{BA}=t^2Jy$. The limiting left sides are $-x+y$ and $2-x-y$, respectively. Their common zero is $x=y=1$, with Jacobian determinant $2$. A second application of the implicit function theorem now supplies a solution for every sufficiently small positive $t$, with all five width factors $1+O(t)$ as claimed. In particular, the equalities hold exactly at finite $t$.

## Heat, power and the efficiency constraint

Let $I=\int j_H\,dE$, $Q=\int E j_H\,dE$, $P=VI$, and $M=Q-UI$. Direct integration gives $J_{HC}=J(1+O(t^5))$. Thus $I=J_{HC}+2J=J(3+O(t^5))$. To estimate $M$ without subtracting large opposite moments, sum the nonnegative contributions

$$
M=\sum_{ij}\int p_{ij}r_{ij}\,du.
$$

Indeed the sum times $c$ equals $-\sum_i\int x_i j_i\,dE$. The two probe terms vanish by their separate balances and affinity linearity. By conservation of both total moments the remaining terms give $\int(x_C-x_H)j_H\,dE=cM$.

For any of the five crossing intervals, with width $w$ and slope $d=dp_{ij}/du$, the contribution is
$cg(v)d^2w^3(1+O(t))/3$.
This follows by integrating the same expression for $r_{ij}$, since the Fermi arguments there converge uniformly to $v$. Each of $HC,AC,BC$ contributes $cg(v)D^3 t^{15}(1+O(t))/3$. The other two crossing intervals contribute $O(t^{16})$ apiece. Finally $BA$ contributes $2Ut^4J_{BA}=O(t^{16})$. Consequently

$$
\frac{M}{UI}=\frac{2D}{3U}t^5(1+O(t))=t^5(1+O(t)).
$$

Both $P$ and $Q$ are positive. The relative deficit from Carnot is $1-P/[(V/U)Q]=M/(UI+M)$. Set $\delta=t^5(1+\sqrt t)$. Then the deficit is at most $\delta$ for sufficiently small $t>0$, and the strictly increasing continuous choice covers every sufficiently small positive $\delta$. Finally

$$
\frac{P}{\delta^2}\longrightarrow
3\cdot\frac98\frac{T_H}{T_C}(T_H-T_C)^2 v^3 g(v).
$$

The factor after $3$ vanishes at $v=0$ and infinity and is maximized at the unique positive root of $v\tanh(v/2)=3$. Taking this fixed $v$ proves the stated lower bound.

## Scope and failure tests

The gain uses two probes approaching the hot state at a controlled rate and a sixth, much narrower band at $E\approx2U$. Removing that band from the displayed family leaves opposite order-$Ut^2J$ probe energy residuals. Its required width is order $t^8$ while the power is only order $t^{10}$. The construction assumes the ability to resolve these intervals, exact probe balance, and negligible parasitic heat. It is an admissible measurable scattering law under the stated model. A passive finite circuit, tolerances to dephasing and heat leaks, and the sharp unrestricted upper bound require separate arguments.
