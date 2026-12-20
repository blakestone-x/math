# More work from the same heat at the same voltage

## Which steady engine is the competitor?

Compare an attracting periodic orbit with every attracting equilibrium of the same circuit. The gate can be chosen independently for each run and is then held constant. The steady device may start in any basin. Fix the heat exactly. A direct transmission between hot and cold shapes the heat as a function of gate without changing any probe equation. This separates the comparison of outputs from the mechanism sustaining the cycle.

**Proposed computer-assisted theorem.** A two-probe, one-channel-per-terminal reciprocal engine has an attracting cycle with more than **20.901%** higher mean power than the best locally attracting equilibrium at the cycle's mean hot heat. The comparison covers all real common gate offsets and all positive probe temperatures. The two best operating settings are different. A strictly better but unstable equilibrium exists at this heat.

## Exact data

Use $k_B=h=1$ with $h$ here denoting Planck's constant. Under the [flat-density inventory dynamics](../2026-12-20-oscillation/two.md) the rates of change of $\mu_i$ and $(\mu_i^2+\pi^2 T_i^2/3)/2$ at each probe $i$ are the incoming particle and energy currents. In each band two terminals exchange their full outgoing Fermi streams. Unused channels reflect. The filters are rectangular and independent of the states. Use half-open intervals.

| Pair | Center | Full width |
|---|---:|---:|
| $A,B$ | $x=11.63716255$ | $w_1=7.688517052\,10^{-7}$ |
| $A,B$ | $4.94734489$ | $1.548423805\,10^{-9}$ |
| $A,C$ | $5.565449505$ | $7.582219497\,10^{-9}$ |
| $B,C$ | $11.70074541$ | $0.004$ |
| $B,H$ left and right | $x\pm(2w_1+w_H)/4$ | $w_H/2$ each, $w_H=5.462084841\,10^{-5}$ |
| $H,C$ | $2.73725848$ | $2.35362\,10^{-6}$ |

All decimals specifying the circuit and the following lead data are exact. For real $t$ set
$$
 T_H=2,\quad T_C=1,\quad
 \mu_H=-0.849815384814427+t,\quad
 \mu_C=0.9437215466+t .
$$
Thus $\mu_C-\mu_H=1.793536931414427$ always. Translating the energy origin identifies a common potential increase with a uniform decrease in filter energies. For outgoing hot particle and energy currents $I_H,J_H$ set
$$
 P=(\mu_C-\mu_H)I_H,\qquad Q=J_H-\mu_H I_H .
$$
Use a bar for a time average. The integrated fluxes at the probes vanish over a cycle because their inventories repeat. Thus $\bar P$ equals the average electrical work delivered per unit time even if the instantaneous lead currents do not cancel.


## Proof by overlapping enclosures

The [orbit certificate](cycle.md) gives an attracting cycle at $t=-0.12$. Its exact mean heat in units of $10^{-9}$ lies in $[1237.66822175,1237.66822178]$. This whole interval is strictly inside $[1237.6682201,1237.6682239]$ covered by the [global equilibrium theorem](global.md). The second theorem quantifies over **every individual heat** in its interval. Apply it to the exact mean, without rounding that mean to a prescribed target. There are exactly two equilibria with nonnegative power across the full family at that heat.

| Operating point | Shift | Power or mean power in $10^{-9}$ |
|---|---:|---:|
| Attracting equilibrium | $(0.0846645,0.0846649)$ | $(162.5806,162.5809)$ |
| Attracting cycle | $-0.12$ | $[196.56253615,196.56253618]$ |
| Unstable equilibrium | $(-0.120339,-0.1203385)$ | $(196.6111,196.6114)$ |

The only nonnegative attracting steady output is strictly positive. Dividing the outer bounds gives
$$
 1.209013 < \frac{196.56253615}{162.5809}
 \le \frac{\bar P}{P_{\rm steady}}
 \le \frac{196.56253618}{162.5806}<1.209016 .
$$
At constant voltage, exactly the same ratio applies to efficiencies (ratios of means) and mean particle currents. The cycle's efficiency is between 15.88% and 15.89%, below the 50% Carnot value.

The argument uses a fixed decimal reference. A separate result near the [Hopf bifurcation](../2026-12-20-engine-cycle/comparison.md) uses the true crossing as reference. The equilibrium proof makes both local laws there global over gate and probe states for case A.

## Limits

The theorem allows no steady time sharing, feedback stabilization, change in voltage, alternative spectra or replacement of heat equality by a cap. Dropping attraction alone overturns the advantage. Small heat mismatch can also change the ordering. The absolute output is minute. The period exceeds three billion model time units, and the narrowest interval has width below $1.55\cdot10^{-9}$. No finite relaxation, fabrication cost, start-up time, detector bandwidth or control power has been allowed for.

The [stationary optimum](../2026-12-19-two-probe-optimum/README.md) concerns free choice of filters and a different heat budget. Here the only permitted control is a constant common shift. The independent shooting tests provide numerical cross-checks. The proof relies on the stated enclosures.
