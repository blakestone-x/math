# A six-channel threshold and a four-site realization

**Proposed theorem with integer interval certificates.** A specific steady thermoelectric engine needs exactly **six internal channels** to deliver power at least $0.02$ at efficiency at least $0.475$ (95% of Carnot). Five fail even if the bias and the entire transmission function are reoptimized. Six suffice with four coupled sites per channel, finite filter slopes and a locally exponentially stable operating point. For a first experiment we prefer **eight** channels because of the heat that may bypass the electrons.

These two targets were taken from the [six-probe diagnostic](../demo/README.md) before shrinking the architecture. They are a benchmark, with no claim of universal significance. The lower bound applies to the topology and steady operation below. The six-channel threshold does not cover different contact filters, extra probes, direct bypass transmission or oscillatory operation.

## 1. Architecture and normalization

Use the full-line Fermi model with $k_B=h=1$. The hot and cold leads have temperatures $2,1$, chemical potentials $0,V$ and one mode each. Each swaps completely at every energy with one mode of its own floating probe A or B. The probes connect to each other via $n$ remaining modes on each side. The aggregate transmission $0\le\tau(E)\le n$ can have any measurable energy dependence. Thus $n=6$ costs 14 probe modes including the two contacts. All currents use one spin-resolved mode as one channel. Only the two lead reservoirs are externally held.

Set $F(z)=(1+e^z)^{-1}$, $g=-F'$, $c=\pi^2/3$. Write $P=VI$ for delivered power, $Q>0$ for input heat, and $I$ for the hot particle rate. We take $V>0$ without loss by full-line particle-hole symmetry. The two full swaps determine both temperatures $T,U$ and both chemical potentials at a balanced state. Indeed the subtracted particle and energy moments of each full Fermi occupation are $\mu,(\mu^2+cT^2)/2$. Thus
$$
 \mu_A=-I,\quad \mu_B=V+I,\qquad
 T^2=4-(2Q+I^2)/c,\quad U^2=1+(2(Q-P)-I^2)/c.
$$
The remaining conditions are
$$
 (I,Q)=\int (1,E)\tau(E)j(E)\,dE,\qquad
 j(E)=F((E+I)/T)-F((E-V-I)/U). \tag{1}
$$
A lead-to-lead heat leak that leaves all electronic parameters and occupations unchanged will be charged separately in Section 4.

## 2. Why five fail even with arbitrary filters

Suppose $P\ge .02$, $\theta=Q/P\le40/19$. Positivity of the integrated internal entropy gives
$$
 \frac{\theta V-V-I}{U}>\frac{\theta V+I}{T}.
$$
In fact this is the integral of the logit difference times $\tau j$, divided by $I$ and strict because $I>0$. Hence $T>U$ and $I^2<(\theta-1)P$. It follows that $U>1,T<2$. Define the crossing energy, common logit, slope difference and excess mean energy by
$$
 x=\frac{TV+(T+U)I}{T-U},\quad h=\frac{V+2I}{T-U},\quad
 D=1/U-1/T,\quad d=\theta V-x>0 .
$$
Since $x>2V+3I$, we get $\theta>2$, $I^2<2P/57$. Consequently
$$
 T< a=1.994,\quad U>b=1.0059,\quad D<.493,\quad T/(T-U)>2.018.
$$
Also $U/T<1-1/\theta\le .525$, so $1/U>.95$. With $I\ge .02/V$ these imply
$$
 0<d<W(V)=(40/19-2.018)V-.06072/V,\qquad
 h\ge H(V)=(V+.04/V)/(a-b).
$$

Take the scalar support of (1) with weight $x+3d/2-E$. This weight times $j$ is positive only between $x$ and $x+3d/2$. Thus
$$
 (d/2)I\le n\int_0^{3d/2}(3d/2-t)j(x+t)\,dt .
$$
For $t\ge0$, write $j(x+t)$ as $Dt$ times the average of $g(h+\alpha t)$ for $\alpha$ uniform between $1/T$ and $1/U$. Since $(\log g)'(h)=-\tanh(h/2)$ decreases, this average is at most $g(h)$ times the average of $\exp[-\alpha t\tanh(h/2)]$. Replacing the two slope endpoints by $.5,.95$ increases the exponential under the uniform affine parametrization. Convexity bounds the average by the mean of its endpoint values.

On a panel $l\le V\le r$ with $l\ge.75$ put $u$ equal to the degree-22 Taylor sum for $\exp(H(l))$ around zero. Then $g(h)\le u/(1+u)^2$ and $\tanh(h/2)\ge s=(u-1)/(u+1)$. Use $\exp(-z)\le1-z+z^2/2$ for $z\ge0$. Integrating with the triangular weight above gives
$$
 P\le nr\,\frac98(.493)\frac{u}{(1+u)^2}W(r)^2
 \frac{C(.5)+C(.95)}2,
\quad C(\alpha)=1-y/2+3y^2/20,\quad y=3W(r)s\alpha/2.
$$
Replacing $d$ by $W(r)$ after integration is valid because $y^2(1-y/2+3y^2/20)$ is increasing for positive $y$ by differentiation. The factors $1/2,3/20$ follow from the first moment and half the second moment of the unit density $6t(1-t)$ on $[0,1]$.

There is no feasible $V\le.75$ by $W(.75)<0$. For $V\ge8$ drop the exponential correction, use $W<.088V$ and $g(h)<e^{-V}$, and maximize $V^3e^{-V}$ at 8 on this ray. For $n=5$, [lower.py](lower.py) verifies by fractions on panels of width $.01$ up to 8 and on the entire tail that the two power bounds are at most $.01921358$ and $.00368854$ respectively. Both contradict the target.

## 3. Six suffice with smooth filters

Fix $V=3.3$. Each channel has transmission
$$
 [1+B((E-m)/w)^2]^{-1},\qquad B(x)=x^4-x^2+.1 .
$$
Here the square is of the polynomial value. The [four-site derivation](chain/README.md) gives the exact real hoppings, endpoint widths and a symmetric unitary scattering amplitude. This uses the wide-band approximation. Each channel can independently choose its own center $m$ and scale $w$ within the listed symmetric absolute tolerances. They remain fixed while the probe states evolve.

| Channels | Nominal center | Nominal scale | Tolerance for each parameter | Lower power | Lower electronic efficiency |
|---|---|---|---|---|---|
| 6 | 6.8854 | .14975 | ±.00025 | .0200277 | .47501666 |
| 8 | 6.86029 | .13009 | ±.00085 | .0200640 | .47695343 |

These bounds are for an existing locally exponentially stable equilibrium for each permitted device. No global convergence or uniqueness is asserted.

**Fixed-point certificate.** Write $W_0=Q-6.9I$, unrelated to the upper envelope $W(V)$ above. For each box below evaluate $T,U,\mu_A,\mu_B$ from the full swaps and map $(I,W_0)$ to the two integrals of $\tau j$ and $(E-6.9)\tau j$. The rational enclosures from [smooth.py](smooth.py) and [its output](smooth.txt) are given in units of $10^{-10}$.

| Channels | Input $I$ | Image $I$ | Input $W_0$ | Image $W_0$ |
|---|---|---|---|---|
| 6 | [60690000,61580000] | [60726719,61549896] | [2680000,2860000] | [2713600,2827945] |
| 8 | [60800000,64700000] | [60858912,64594589] | [500000,1150000] | [629094,1040678] |

Each image is strictly inside the corresponding box. Continuity and Brouwer give a fixed point satisfying (1). For $I\ge L$ and $W_0\le Z$ in either box the power is at least $3.3L$ and efficiency at least $3.3L/(6.9L+Z)$.

The computation bounds the integrand over **whole cells**, using integer arithmetic and outward division. It splits the interval within 2 of nominal center into 160,000 or 80,000 cells respectively. A bound on $x^2$ gives one on $(x^2-1/2)^2-.15$ including turning points. Positive exponential arguments below 8 are divided by 16, evaluated by 16 Taylor terms plus the constant and twice the first omitted term as upper remainder, then squared four times. Temperature bounds use integer square roots and $3.141592653589793<\pi<3.141592653589794$, also obtainable from the Machin expansion in [interval.py](interval.py). For distance $t>2$ from the nominal center, $|x|>10$ and $B(x)\ge .99|x|^4$. Thus the sum of the two tails of transmission at that distance is at most
$$
 \frac{2n}{.99^2}\left(\frac{w_{\rm nom}+\epsilon}{1-\epsilon/2}\right)^8 t^{-8}.
$$
Integrating against $1,t,t^2$ bounds all tail errors including the stability estimate. All filter and occupation ranges in the calculation are worst-case enclosures over each cell. Adding the bounds for $n$ channels needs no correlation assumption.

**Local stability.** Use coordinates $y_i=(\mu_i/T_i,-1/T_i)$, $u=(1,E)^{\mathsf T}$, and per-density inventory Jacobian
$$
 C_i=T_i\begin{pmatrix}1&\mu_i\\\mu_i&\mu_i^2+cT_i^2\end{pmatrix}.
$$
For coordinate perturbations $v_i$ put $p_i=v_i^T u$ and $a_i^2=v_i^T C_i v_i$. Write $g_i=f_i(1-f_i)$. The quadratic form of the outgoing Jacobian equals $a_A^2+a_B^2$ from the two full contacts plus
$$
 \int\tau\left[(\sqrt{g_A}p_A-\sqrt{g_B}p_B)^2
   -(\sqrt{g_A}-\sqrt{g_B})^2p_Ap_B\right]\,dE.
$$
The squared difference in the last term is at most $|g_A-g_B|\le|j|$. By Cauchy,
$|p_i|\le a_i\sqrt{[1+(E-\mu_i)^2/(cT_i^2)]/T_i}$.
Use $T_i>1,c>3$ and the larger squared factor. In the central interval this is at most $1+(E+I_{\max})^2/3$, since $E$ exceeds both potentials. In the tails use $1+(t+8)^2/3$. The integral of $\tau|j|$ times this bound is below $.111$ in both cases, as certified above. So the outgoing form is at least $.9445(a_A^2+a_B^2)$. The equations linearize with left side $\operatorname{diag}(\rho_iC_i)\dot v$ and right side minus the outgoing Jacobian times $v$, for arbitrary fixed positive densities $\rho_i$. This gives exponential decay in the corresponding weighted norm and local exponential stability of the nonlinear equilibrium. It assumes an instantaneous response.

## 4. Why test eight channels first

Suppose an additional fixed rate $q_{\rm leak}\ge0$ passes straight from hot to cold, leaving (1) unchanged. Then the efficiency target survives if
$$
 q_{\rm leak}\le (3.3/.475-6.9)L-Z.
$$
Thus **.0000014** and **.00017** are conservative sufficient allowances for the six- and eight-channel parameter boxes. They are not maximum tolerable leaks. The boxes have different sizes, and the calculation assigns no probability to fabrication errors. For instance, the nominal six-channel numerical root allows approximately .0000125. A heat path that changes a probe temperature at fixed electronic currents must instead be included in the balance equations.

Normalize energy by $k_B T_C$ and power by $(k_B T_C)^2/h$ using the [SI definitions](https://www.nist.gov/si-redefinition/definitions-si-base-units). At a cold temperature of 1 K and a hot temperature of 2 K, the eight-channel example corresponds to about **284 µV** of bias, at least **5.77 fW** electrical output and a sufficient heat-leak allowance of only **48.9 aW**. Its center is about 591 µeV, scale about 11.2 µeV and certified half-tolerance about 73 neV. These are model conversions. They illustrate how demanding a thermal measurement would be.

The first test should measure transmission and uncontrolled heat in a reference structure with the conducting paths pinched off. Compare the measured transmission integrals and uncertainties with the two moment constraints before fabricating a complete array. The next calculation should include independent site errors, nonflat contacts, extra heat flow into each probe, and finite relaxation time. A failure of the nominal heat budget would be a reason to change the design before attempting a power demonstration.

## 5. Checks and prior work

A second, ideal-band construction at $V=3$, $I=1/150$, $Q=4/95$ provides an independent check on the scale. The centered integral $\int_x^r(E-Q/I)j(E)\,dE$ changes sign between $r=6.44102132$ and $6.44102133$. It is strictly increasing there. On this interval the needed total band transmission $I/\int_x^r j$ lies in $(5.70107,5.70108)$. Split it equally over six modes. [interval.py](interval.py) encloses Fermi primitives by convergent alternating series, then checks positive elimination pivots after subtracting $.99\operatorname{diag}(C_A,C_B)$ from the symmetric outgoing Jacobian. Its [output](interval.txt) records outward enclosures. This check uses a rectangular passband. The smooth construction above supplies the finite-site alternative.

Run all three scripts with Python 3 and assertions enabled. They require only the standard library. [Chain perturbations](chain/README.md) use SciPy and are floating-point diagnostics. The uniform smooth certificate covers errors in center and scale that preserve the profile. Independently changing every hopping is outside that certificate.

Energy-window optimality in two-terminal thermoelectrics was developed by [Whitney](https://arxiv.org/abs/1306.0826). [Ehrlich and Schaller](https://arxiv.org/abs/2103.04322) studied broadband filters in chains of quantum dots. Our proposed contribution here is the channel threshold for the specified floating-probe benchmark and simultaneous certificates of finite-filter performance and local stability. No priority or patentability claim is made.
