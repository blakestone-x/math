# Six resonances can switch the sign of power

In the [two-probe bistability model](roots.md) there is a **six-pole** reciprocal four-port with two locally attracting equilibria giving opposite power signs. A second six-pole four-port has two such equilibria giving positive powers with ratio greater than 2,700. All displayed probe temperatures and chemical potentials are strictly between the corresponding lead values, including at a third equilibrium with one unstable direction. These conclusions use both dynamics in the model. Each circuit and both leads stay fixed when comparing states.

## 1. Explicit designs

Take
$$
    T_H=2.2,\quad\mu_H=11.11,\quad
    T_C=0.1,\quad\mu_C=0.737,\qquad s=10^{-12}.
$$
The positive-power operating current is negative in this convention. Let $d=1$ in the first design and $d=0.9167$ in the second. Write $b=(1+d)/2$. For a probe $i$ at energy $x$ use the following weights.

| $i$ | $x$ | $p$ | $q$ |
|:--|--:|--:|--:|
| $A$ | $-0.04$ | 140183.866 | 25848.962 |
| $A$ | $0.04$ | 35749.070 | 138360.772 |
| $B$ | $0.96$ | 3486.780 | 24.056 |
| $B$ | $1.04$ | 1983.164 | 440.735 |

In each row let $X_i=b(p+q)/d$, $X_H=bp$, $X_C=bq$ and the unused probe entry be zero. Add a row of $X=(12.243,12.243,0,0)$ at 4 and one of $X=(1.910,1.910,0,0)$ at 8, using order $A,B,H,C$. These six rows define $V_{ji}=\sqrt{s X_{ji}/(2\pi)}$ and $D=\operatorname{diag}(x_j)$. The fixed scattering matrix is
$$
      S(z)=I-2iV^\top(zI-D+iVV^\top)^{-1}V .
$$
It is symmetric and rational inner with six simple determinant poles by the same pole certificate as in [rational.py](rational.py). No separate pole couples the leads directly. The four three-terminal rows themselves transmit between the leads.

The certified power intervals below are rounded outwards in units of $s$. The [full log](split6.txt) also gives heat, inverse temperatures and eigenvalue intervals.

| $d$ | First sink $P/s$ | Saddle $P/s$ | Second sink $P/s$ |
|--:|--:|--:|--:|
| 1 | $(-66.340,-66.339)$ | $(-38.123,-38.122)$ | $(19.582,19.583)$ |
| 0.9167 | $(0.03116,0.03117)$ | $(28.235,28.236)$ | $(85.948,85.949)$ |

All six roots have $700<Q_H/s<850$. The large power ratio comes from operation close to a zero of the first power, and the absolute powers are small. It gives no manufacturing tolerance or efficiency claim.

Run `python3 -B split6.py` with assertions enabled and the same dependencies as [rational.py](rational.py). The [checker](split6.py) uses its exact pole and moment routines. For the cold slope 10 it evaluates $\log 10=3\log 2+\log(5/4)$ within the same convergent series disks. At each root it encloses the displacement after applying the center inverse by less than one third the box radius and checks a Lipschitz bound below one half. It brackets all four roots of both characteristic polynomials as in [roots.py](roots.py). Current, heat and power use that entire closed box.

## 2. Why changing one splitting parameter suffices

One can obtain arbitrarily large ratios with six poles. Here $s$ may be taken sufficiently small. The argument also explains the choice of the two finite designs.

As $s$ tends to zero, the off-diagonal probabilities divided by $s$ converge against smooth bounded test functions to point masses. A row $X$ at $x$ gives edge $ij$ the mass
$$
                        \frac{2 X_i X_j}{\sum_h X_h}.
$$
Indeed isolate $x$ in a fixed interval away from the other centers. In the real-axis Cayley form $S=(I-iK)(I+iK)^{-1}$, $K=V^\top(EI-D)^{-1}V$, omitting the other centers changes $K$ by $O(s)$ and $S$ by $O(s)$ there. This follows from $S=2(I+iK)^{-1}-I$ and inverse norm at most one. The one-row off-diagonal amplitude has magnitude bounded by $C s/(s+|E-x|)$. Thus the integrated change in probability is $O(s^2\log(1/s))$. The one-row probability is a Lorentzian of half-width $s\sum_hX_h/(2\pi)$ whose total mass divided by $s$ is the stated coefficient. Outside the intervals the off-diagonal probabilities are bounded by $C s^2/(1+E^2)$. All estimates hold uniformly for $0.9\le d\le1$. Applied to occupation differences times $1,E$ and their first probe derivatives these limits are uniform on compact positive-temperature state boxes by exponential tails and uniform continuity.

For each three-terminal row the limiting edge weights at its center are therefore
$$
                iH:p,\qquad iC:q,\qquad HC:d\frac{pq}{p+q}.
$$
In particular $d$ drops out of the limiting probe equations. Only the direct lead current changes. At each root both limiting scaled powers and heats are affine functions of $d$.

The [limiting atom checker](splitter.py) uses [roots.py](roots.py) for interval arithmetic, inverse and spectrum checks. It evaluates the finite sums directly, using $|x|\le8$ and total edge weight below $10^6$. This more than suffices for the derivative variation bound of Section 5 there. Run `python3 -B splitter.py`. Its [log](splitter.txt) brackets the powers of the two sinks in units of $s$ by $(10,11)$ and $(98,99)$ at $d=0.9$, and $(-70,-69)$ and $(18,19)$ at $d=1$. Heat is positive at both endpoints. All three limiting states are regular and strictly interior in both temperature and potential.

The first limiting power has a unique zero in this interval. The second remains strictly positive. Choose $d$ just below that zero to obtain any required lower bound on the ratio of positive powers, with strict slack. Fix this $d$. By the proved convergence of the scaled moments and their first derivatives, the three regular roots persist for sufficiently small positive $s$ by local contraction. The signs of the dynamic eigenvalues, strict interior bounds, heat signs and chosen power inequality also persist. The determinant poles remain distinct and strictly below the line, since each simple eigenvalue $x_j$ of $D$ moves by $-i s\sum_h X_{jh}/(2\pi)+O(s^2)$. This proves the assertion at finite degree. No minimum degree or classification of other states is claimed.
