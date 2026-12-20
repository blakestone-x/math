# A fixed circuit can reverse its power at exactly equal heat

**Proposed theorem.** One passive reciprocal rational four-port of determinant degree seven, with one mode per terminal, admits two locally exponentially attracting equilibria of its two floating probes. The lead settings and heat extracted from the hot lead are identical at the two equilibria. One equilibrium generates power and the other consumes power. Both temperatures and both chemical potentials of the probes lie strictly between the corresponding lead values in each state.

The equality of heats follows from a joint system of nine equations. Overlap of the two heat intervals alone would not establish it.

## 1. Fixed parameters and outcome

Use the [rational construction](../2026-12-19-bistability/rational.md) with $s=10^{-12}$ and these exact rows, in terminal order $A,B,H,C$.

| Energy | $A$ | $B$ | $H$ | $C$ |
|--:|--:|--:|--:|--:|
| $-0.04$ | 166032.828113 | 0 | 2500.307532 | 163532.520581 |
| $0.04$ | 174109.842885 | 0 | 987.656074 | 173122.186811 |
| $0.96$ | 0 | 3510.835807 | 117.580581 | 3393.255226 |
| $1.04$ | 0 | 2423.898847 | 909.053597 | 1514.845250 |
| 4 | 12.243 | 12.243 | 0 | 0 |
| 8 | 1.910 | 1.910 | 0 | 0 |
| 22 | 0 | 0 | 266660000 | 266660000 |

Thus $V_{ji}=\sqrt{s w_{ji}/(2\pi)}$ from the listed weights, $D$ is diagonal with the listed energies, and $S(z)=I-2iV^\top(zI-D+iVV^\top)^{-1}V$. This is a fixed rational inner matrix with seven simple lower determinant poles by the same proof and pole certificate as in the rational construction.

Fix $(T_C,\mu_C)=(1,11)$ and $T_H=2$. There exists a common hot chemical potential
$$
       1.16353272954711<\mu_H<1.16353272954712
$$
at which both states have exactly the same $Q_H$ with
$$
              74210.2049237<Q_H/s<74210.2049239 .
$$
The two outputs $P=(11-\mu_H)I_H$ and probe inverse temperatures have the following outward bounds from the [certificate](equal.txt).

| State | $b_A$ | $b_B$ | $P/s$ |
|:--|:--|:--|:--|
| Consuming | $(0.51995,0.51996)$ | $(0.53998,0.53999)$ | $(-4.63914,-4.63913)$ |
| Generating | $(0.97472,0.97473)$ | $(0.96450,0.96451)$ | $(4.83255,4.83256)$ |

All quantities here use $k_B=h_{\rm Planck}=1$. The absolute powers are small. The chemical potential is specified by the joint root. An arbitrary rounded choice inside its displayed interval need not give exact equality.

## 2. How the setting was found

In the limiting atom model of [the six-pole construction](../2026-12-19-bistability/split6.md), start with the two prescribed states from [the band example](../2026-12-19-bistability/roots.md) and the four exterior energies at distance $0.04$ from the pivots. For a trial $\mu_H$ keep the effective occupation at each exterior atom fixed by adjusting its two lead weights while keeping their sum fixed. This preserves both states. The difference of hot heats in scaled units then equals
$$
      \sum_{i,x} p_{ix}(x-\mu_H)(f_i^{(2)}(x)-f_i^{(1)}(x)),
$$
where $p_{ix}$ is that probe's contact weight to the hot lead. A search found a zero near $1.1631643$ with nonzero difference in hot particle currents. Direct transfer between the leads shifts both currents equally in this limit. A direct atom at 22 permits opposite signs. The final weights were rounded and the direct strength retuned to account for finite widths. The proof uses the coherent circuit, including all interference and the extra lead-to-lead contributions within the first four rows.

## 3. Joint certificate

Run `python3 -B equal.py` with assertions enabled and the dependencies of [rational.py](../2026-12-19-bistability/rational.py). The [checker](equal.py) uses the exact same pole routine and residue arithmetic. In the notation of the rational construction take two four-vectors $z_1,z_2$ of probe logit coefficients and one scalar $m=\mu_H$. Let $Y(z,m)$ be the four probe residuals divided by $s$ and $U(z,m),W(z,m)$ the hot particle and energy currents divided by $s$. Set $B(z,m)=W(z,m)-mU(z,m)$. The nine equations are
$$
    \mathcal F(z_1,z_2,m)
       =\big(Y(z_1,m),Y(z_2,m),B(z_1,m)-B(z_2,m)\big)=0 .
$$
The additional derivative in each evaluation uses $\partial_m a_H=-1/2$ in the residue formulas and zero for the derivatives of all other logit coefficients when the probes are held fixed. For heat use $B_m=W_m-mU_m-U$. Both terms of the last residual use the same bias.

The midpoint iteration only locates the candidate. At its final center $y$, interval elimination encloses $A=\mathcal F'(y)^{-1}$. In the maximum norm on the closed box of radius $10^{-16}$ it checks
$$
   \|A\mathcal F(y)\|_\infty<10^{-20},\qquad
   \sup_t\|I-A\mathcal F'(t)\|_\infty<10^{-7}.
$$
Thus $t\mapsto t-A\mathcal F(t)$ contracts the box into itself. The exact root supplies the common lead setting, the eight balances and equality of heats. All output bounds use this same box.

Finally **freeze** the lead setting. At each probe state the checker uses just its own diagonal $4\times4$ block $Y_z$ of the full derivative. The [spectral test](../2026-12-19-bistability/roots.md) brackets all four roots of $\det(-Y_z-\lambda G)$ in disjoint strictly positive intervals for both $G=I$ and the flat-density inventory metric. Thus each state is a local exponential sink for either specified law. The equality of heats is a comparison of equilibria. There is no heat servo or separate adjustment of the leads during these dynamics. The result makes no assertion about additional states, finite tolerances for exact equality or degree minimality.

An optional [real-axis diagnostic](equal_mesh.py) solves the two balances independently at the rounded value $1.163532729547115$ using NumPy and SciPy. The [record](equal_mesh.txt) gives the four probe logits followed by scaled particle current, heat and power for each solution. It checks the numerical integration at two quadrature orders. Only the joint interval certificate above establishes exact equality.
