# One probe can be eliminated at every efficiency. Two independent probes can improve power.

**Proposed theorem.** Fix positive Fermi temperatures and arbitrary finite chemical potentials. Use full-line reciprocal measurable scattering. Require zero net particle and energy current separately at each probe. Suppose the probes have no links to each other.

1. With one external mode each and a single probe of any mode count, **the entire attainable set of external particle and energy currents equals the direct two-terminal set**. This is a fixed-state statement. It applies to every efficiency and both signs of current.
2. With one external mode each and at least two independent probes of any positive mode counts, the external current set lies inside twice the direct set. The factor two is sharp in the near-Carnot limit. Consequently the claim that independent probes can never improve on the direct design is false.
3. More generally, the capacity factor in the next section is an all-efficiency upper bound and gives the exact near-Carnot coefficient for arbitrary positive integer terminal mode counts.

## Capacity factor

Let $h,c$ be the numbers of external modes at $H,C$, respectively, and let $n_i$ be the number at probe $i$. Write $[m]=\{1,\ldots,m\}$ and $N_S=\sum_{i\in S}n_i$. Define
$$
B=\max_{S\subseteq[m],\;0\le d\le\min(h,c)}
\left[d+\min(h-d,N_S)+\min(c-d,N_{[m]\setminus S})\right].
\tag{1}
$$
One can take $d$ integral, since all breakpoints in this piecewise affine objective are integers. The capacity factor counts direct channels $d$ and the remaining channels from each external lead to two disjoint groups of probes. For $h=c=1$ it is one with zero or one probe and two with any larger number.

Let $x_i=\beta_i(E-\mu_i)$, $\beta_i=1/T_i>0$, $f_i=1/(1+\exp x_i)$ and $F=f_H-f_C$. Define the single-mode direct current set
$$
\mathcal K=\left\{\int_{\mathbb R}(1,E)F(E)T(E)\,dE:\; T\text{ measurable},\ 0\le T\le1\right\}.
$$
Every such transmission is realizable by a symmetric unitary, for instance with diagonal entries $\sqrt{1-T},-\sqrt{1-T}$ and both off-diagonal entries $\sqrt{T}$. The set is compact convex by weak-star compactness of the order interval of $L^\infty$ and integrability of both coordinates.

For any allowed device let $(I,Q)=\int (1,E)j_H\,dE$ with $j_i=\sum_j T_{ij}(f_i-f_j)$. Here $T_{ij}=T_{ji}\ge0$ and each incident sum is bounded by the mode budget. The claim is
$$
(I,Q)\in B\mathcal K.\tag{2}
$$
Only the upper containment is asserted for general $B$. For $h=c=1$ with just one probe, reflecting it and using the direct lead pair realizes the entire set on the right.

## Local comparison for any affine objective

Fix an arbitrary affine function $p(E)$. Set the external prices $W_H=0$, $W_C=p$. Each probe price $W_i=w_i(E)$ will be affine as well. Probe balances and total conservation give
$$
\int p\, j_H=\int\left[p F T_{HC}+\sum_i\left(w_i(f_H-f_i)T_{Hi}
+(p-w_i)(f_i-f_C)T_{iC}\right)\right]dE.
\tag{3}
$$
For a single probe put $a=x_i-x_H$, $b=x_C-x_i$. The differences $f_H-f_i,f_i-f_C$ have the signs of $a,b$ respectively. Write $G=[pF]_+$ and let $R=[w_i(f_H-f_i)]_+$, $S=[(p-w_i)(f_i-f_C)]_+$, where $[z]_+=\max(z,0)$. We can ensure
$$
R+S\le G\tag{4}
$$
at every energy, except that any contacts already forced to carry zero current almost everywhere may be omitted from (3).

If $a,b$ are linearly independent affine functions, write $p=k a+l b$ for real constants $k,l$. The following choices exhaust all signs.

| Coefficients | $w_i$ | Reason for (4) |
|---|---|---|
| $k,l\le0$ | $k a$ | Both contacts are nonpositive. |
| $k,l\ge0$ | $l b$ | Both contacts are nonpositive if $ab\le0$. For $ab>0$ the probe occupation lies between the two leads and the two prices $w_i,p-w_i$ have the sign of $p$ or vanish. Their magnitudes sum to $|p|$. |
| $k\ge0,l\le0$ | $0$ | A strictly positive second reward requires $p b>0$, hence $ab>0$. The first vanishes. |
| $k\le0,l\ge0$ | $p$ | A strictly positive first reward requires $p a>0$, hence $ab>0$. The second vanishes. |

In the last three cases, whenever a reward is positive, both occupation differences have magnitude at most $|F|$ and $pF>0$. This proves (4). It needs no expansion of the Fermi derivative or restriction on the ordering of temperatures.

If $a,b$ are dependent and $x_C-x_H$ is not identically zero, write $a=s(x_C-x_H)$, $b=(1-s)(x_C-x_H)$. For $0\le s\le1$ the probe lies between the leads everywhere, so $w_i=0$ works. Otherwise multiply each contact current, oriented $H\to i$ and $i\to C$, by $x_C-x_H$. The two products have opposite fixed signs. Their integrals must agree by the two probe balances. Both products therefore vanish almost everywhere, forcing both contact currents to vanish. If $x_C=x_H$ identically, each probe sees identical external occupations. Multiplying its outgoing current by $x_i-x_H$ gives a fixed-sign integrand whose integral vanishes. All currents vanish in this case.

To see the relation to a direct-window objective, let $p=1-t$, $a=\alpha(r-t)$, $b=(1+\alpha)(t-\tau)$ after a common positive rescaling of the logit differences, with $\alpha>0$, $0<r<1$ and $\tau=\alpha r/(1+\alpha)$. Then the second row gives $w_i=(1-r)(t-\tau)/(r-\tau)$. Both contacts are profitable only on $(\tau,r)$, where the probe lies between the leads. Exchanging $a,b$ and $w_i,p-w_i$ proves the mirrored version.

## Combining independent probes

At each energy bound the signed sum in (3) by
$$
G\left(T_{HC}+\sum_i\max(T_{Hi},T_{iC})\right)
$$
using (4). Choose the subset $S$ where $T_{Hi}\ge T_{iC}$, and set $d=T_{HC}$. Then $\sum_{i\in S}T_{Hi}\le\min(h-d,N_S)$ and $\sum_{i\notin S}T_{iC}\le\min(c-d,N_{[m]\setminus S})$. Thus the bracket is bounded by (1). Integrating gives $\int p j_H\le B\int [pF]_+$. The right side is the support function of $B\mathcal K$ evaluated at the two coefficients of $p$. Separation by affine objectives proves (2).

At fixed $T_H>T_C>0$, $\mu_H=0$, $\mu_C=V>0$ the heat input is $Q$, power is $VI$, and the efficiency constraint is homogeneous in $(I,Q)$. Therefore any independent-probe device is bounded by $B$ times the optimal direct single-mode power at the same bias and efficiency requirement. With unequal external mode budgets the direct no-probe comparator uses $\min(h,c)$ modes, so the bound relative to that comparator is $B/\min(h,c)$.

## Achieving the capacity factor near Carnot

Let $\Delta=T_H-T_C$, $v=V/\Delta$, $U=T_Hv$, $\kappa=\beta_C-\beta_H$, and $g(x)=\exp(x)/(1+\exp x)^2$. Define
$$
K(v)=\tfrac98(T_H/T_C)\Delta^2 v^3 g(v),\qquad K_*=\max_{v>0}K(v).
$$
For a relative efficiency deficit of at most $\delta$ from Carnot, the single-mode direct power is bounded by $K(v)\delta^2/(1-\delta)^2$ at fixed bias. Indeed $D=Q-UI\le U\delta I/(1-\delta)$. For $L=(3/2)U\delta/(1-\delta)$,
$$
I/3\le I-D/L\le\int_0^L(1-y/L)F(U+y)\,dy\le \kappa L^2 g(v)/6.
$$
The last inequality follows from $F(U+y)\le\kappa y g(v)$ for $y\ge0$. By (2), $B$ times this power bound applies to every independent-probe device.

For the reverse bound fix a maximizing integer $d$ and subset $S$ in (1). Choose integers $0\le l_i\le n_i$ summing to $\min(h-d,N_S)$ in $S$ and $\min(c-d,N_{[m]\setminus S})$ outside $S$. Ignore inactive probes with $l_i=0$. Assign each active probe a reference terminal $R_i$, namely $C$ for $i\in S$ and $H$ otherwise.

* Inside a narrow band $[U,U+z]$ use $d$ direct swaps. Also make $l_i$ swaps between probe $i$ and its **nonreference** external lead. These mode allocations are simultaneous and feasible by (1).
* Give each active probe its own fixed interval $J_i$ of positive finite length, all mutually disjoint and separated from $U$. On $J_i$ swap one mode of probe $i$ with one mode of $R_i$. Reflect all unused modes everywhere.

Every scattering matrix is a symmetric unitary permutation. The reference contacts can reuse a single mode at different energies. Set $x_i=x_{R_i}+a_i+b_i E$. At $z=0$ the choice $a_i=b_i=0$ balances both moments at each probe. The Jacobian of probe $i$'s two outgoing moment equations with respect to $(a_i,b_i)$ there is
$$
-\int_{J_i}g(x_{R_i})\begin{pmatrix}1&E\\E&E^2\end{pmatrix}dE.
$$
It is negative definite because a nonzero affine function cannot vanish on an interval. Different probes have independent blocks. All integrals vary smoothly near zero, extending the narrow-band integral using oriented endpoints. Its first derivative in $z$ vanishes at the initial solution because $f_H(U)=f_C(U)$. Thus the implicit function theorem gives $a_i,b_i=O(z^2)$ enforcing both balances exactly, with positive probe temperatures.

By probe conservation, the hot particle and energy moments from each path are exactly those of its narrow band, oriented from the hot side to the cold side. For a probe referenced to $H$, this follows by replacing the hot reference contact with the probe's outgoing cold contact in both integrals. For a probe referenced to $C$, the hot contact is already the narrow one. Uniformly on this band each mode carries $\kappa g(v)(E-U)+O(z^2)$ in the stated orientation. Therefore
$$
I=B\kappa g(v)z^2/2+O(z^3),\qquad
D=B\kappa g(v)z^3/3+O(z^4).
$$
The realized deficit $1-VI/[(\Delta/T_H)Q]=D/(UI+D)$ extends smoothly through zero with positive derivative $2/(3U)$. It attains every sufficiently small positive prescribed gap. Thus $P/\delta^2\to B K(v)$ at this bias. Maximizing in $v$ and using the uniform upper bound proves
$$
\lim_{\delta\downarrow0}\frac{P_{\rm independent}(\delta)}{\delta^2}=B K_*.
$$

For the smallest counterexample use two single-mode probes, one referenced to each lead, and no direct swap in the narrow band. There, swap $H$ with the cold-referenced probe and $C$ with the hot-referenced probe. The two broad contacts provide the balancing moments. This gives a coefficient $2K_*$ with no link between the probes, at the same external mode budget as the direct coefficient $K_*$. The power itself tends to zero. No finite-bandwidth or leakage tolerance is implied.

## Closed-form floating states for the smallest counterexample

With one mode at each lead and each of two independent probes, a particularly simple choice uses the entire complementary spectrum for the reference contacts. Take $W=[U,U+z]$. Inside $W$ swap $H,A$ and $B,C$. Outside $W$ swap $H,B$ and $A,C$. Define
$$
(J_0,Q_0)=\int_W (1,E)(f_H-f_C)\,dE .
$$
The required probe states are
$$
\begin{aligned}
\mu_A&=V+J_0,& T_A^2&=T_C^2+\frac6{\pi^2}(Q_0-VJ_0-J_0^2/2),\\
\mu_B&=-J_0,& T_B^2&=T_H^2-\frac6{\pi^2}(Q_0+J_0^2/2).
\end{aligned}
$$
Use the positive square roots, which exist for small widths by continuity. Indeed the full-line moments of a Fermi occupation relative to the filled sea $\mathbf1_{E<0}$ are $(\mu,\mu^2/2+\pi^2 T^2/6)$. This follows by centering at $\mu$, using $F(-x)=1-F(x)$ and $\int_0^\infty xF(x)\,dx=\pi^2/12$ from the alternating reciprocal-square series. The two required full-line moment differences are those of $f_A-f_C$ and $f_H-f_B$, each exactly $(J_0,Q_0)$. These conditions are equivalent to the two individual probe balances. The resulting external moments are
$$
(I,Q)=\int_W (1,E)(f_H-f_A+f_B-f_C)\,dE .
$$
This formula supplies the same asymptotic coefficient $2K_*$ without an implicit solve.

The accompanying [numerical examples](pair.json) use $T_H=2$, $T_C=1$, $V=3.24363735019947\ldots$ and units $k_B=h_{\rm Planck}=1$. With width one, the calculated power is $0.03368666$, heat $0.07406929$ and efficiency $0.45479927$ against Carnot $0.5$. This is about $1.229$ times the analytic **upper bound** $K_*\delta^2/(1-\delta)^2$ on direct power at that efficiency or better, allowing all biases. The 70-digit computation checks the integrated balances independently by quadrature on all three energy intervals. It is numerical evidence at finite gap. The asymptotic factor two follows analytically above.

Run with Python 3.11 or newer. The second script uses mpmath 1.3.0.

```sh
python3 check.py
python3 pair.py > pair.json
```
