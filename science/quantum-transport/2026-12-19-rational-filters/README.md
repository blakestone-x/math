# Passive rational filters for reciprocal quantum transport

**19 December 2026 · Proposed analytic results and numerical tests**

The [one-page brief](brief.pdf) gives the design decision. Four papers give
the assumptions and derivations. The four-terminal examples use one mode per terminal and
two independently balanced floating Fermi probes on the full energy line.
The work is AI-assisted and intended for independent review.

**Refinement at the same pole count.** [Splitting the resonances](split.pdf)
([source](split.md)) raises the six-filter lower bound to
$2.60237447\ldots K_*$. This is 30.1% above the ideal one-window switch
coefficient. This number concerns reciprocal power near Carnot and has
no connection with a directional maximum-power ratio. At a rational
split of 1/6 a fixed-state lower bound exceeds $2.6017K_*$, at the cost
of resolving crossings about $10^{-16}$ apart. The moderate-state
replay uses $e=0.01$, a different configuration.

1. **[Six filters beat the ideal one-window switch](rational-six.pdf)**
   ([source](rational-six.md)). A reciprocal cascade with at most 12 distinct
   poles and 24 poles counting determinant multiplicity attains a limiting
   lower bound of $9\pi/(8\sqrt2)=2.49912\ldots$ times the ideal direct
   single-mode coefficient $K_*$. The ideal one-window switch has coefficient
   $2K_*$. A fixed-state example already exceeds $2.016K_*$ by rational
   inequalities. Higher finite orders approach $3K_*$.
   The weighted transfer in the paper gives a sufficient pole budget for
   the [many-probe construction](../2026-12-19-many-probes/weighted.md). These are lower
   bounds. The [six-band construction](../2026-12-19-six-bands/fixed.md) supplies the
   crossings and target moments. The new step is a symmetric rational
   product that keeps the interfering tails small enough for exact balances.
2. **[Sharp two-pole switch theorem](two-pole.pdf)**
   ([source](two-pole.md)). Under the more restrictive one-window routing
   law, a rational through amplitude of degree at most two has sharp
   coefficient $(4\pi/9)K_*$. Here the entire four-port has four resonant
   eigenchannels. The limiting ratio of 1.39626 to the ideal direct window
   falls to one against two parallel two-pole direct filters using the same
   total number of terminal modes and resonant states.
3. **[Sensitivity to imperfect resonance matching](tolerances.pdf)**
   ([source](tolerances.md)). In the specified two-sector scattering model
   the normalized half-width error must be $O(\sqrt\delta)$ and the
   broadband phase-noise floor $O(\delta^3)$ for power of order $\delta^2$.
   The paper gives the limiting penalties, a control and heat budget, and a
   finite-gap estimate of the balanced response to spectral perturbations.

These are distinct designs. The two-pole switch does not
implement the six filters. The term “passive” describes the scattering
network. A temperature difference supplies the engine. The physical costs of
maintaining coherence and thermalizing isolated probes remain open.

## Reproduce

Python 3.11 or later with NumPy and SciPy, assertions enabled. Tested with
NumPy 2.3.5 and SciPy 1.17.0. Run here.

~~~sh
python3 test-six.py
python3 test-switch.py
python3 check-split.py
python3 replay-split.py
~~~

Optional `python3 test-six.py --solve` refits the widths and replaces
[cascade.json](cascade.json). Optional `python3 test-switch.py --search`
reruns the optimization and replaces [designs.json](designs.json),
[results.csv](results.csv) and [stress.csv](stress.csv). Binary64 results
can vary slightly by platform. These are deterministic calculations with no
random draws. The scripts check the previous numerical outputs and the
cascade's finite rational inequalities. They do not prove analytic limits.

Rebuild the readable papers with Pandoc and pdfLaTeX.

~~~sh
for name in brief rational-six split two-pole tolerances
do
  pandoc "$name.md" --pdf-engine=pdflatex -o "$name.pdf"
done
~~~

## Six-filter checks

The split arithmetic and numerical checks are [check-split.py](check-split.py) and [replay-split.py](replay-split.py). Both have fixed inputs. The numbers below are for the original unsplit stages.

The [cascade replay](test-six.py) uses $T_H=2,T_C=1,V=3,e=0.01,m=2$.
The width multipliers in [cascade.json](cascade.json) are ordered
$HA,HB,AC,BC$. The other two stay at one. The exact arithmetic checks
use only rational operations, elementary exponential bounds and Machin's
identity. The finite runs evaluate the full complex $P P^{\mathsf T}$
and test unitarity, symmetry, entropy and both moments at both probes.
The nonlinear solver uses 18-point Gauss panels in $z$ extending by
powers of two from each crossing to a truncation at $|z|=110$. The
replay uses 32 points. The quoted residual is the maximum absolute
probe particle residual divided by $t^2$ or probe $z$-moment residual
divided by $0.01t^2$, in $dz$ units.

At $t=10^{-6}$ the simulated power is $8.98383\,10^{-12}$, hot heat
$1.79677\,10^{-11}$ and relative Carnot deficit $1.25230\,10^{-6}$.
Across five widths the computed ratio $P/(K_*\delta^2)$ runs from
2.06401 to 2.07080, with the fixed-state limit 2.07075. The five
replayed residuals are below $10^{-11}$ on the test machine. All
power and heat figures here and below use $k_B^2 T_C^2/h$ at $T_C=1$.
A broad, high-power engine is a different optimization problem.

## Finite-gap two-pole comparisons

The [second replay](test-switch.py) fixes $T_H=2,T_C=1$. Each design
vector is $(V,t,s,a^2)$ in the paper's notation. The generalized split
uses $\gamma=\sqrt{1-a^2}$. Each listed efficiency target is
$(1-\delta)/2$. The local search uses constrained SLSQP with a small
positive slack, starting at $(3.24,0.75,0.43,2/3)$. The fixed-shape
rows keep $a^2=2/3$. The equal-total-mode rows run two parallel
direct copies with two modes per external lead and no probes, so the
probe columns there duplicate the leads.

| $\delta$ | Switch power | Switch hot heat | Ideal direct power | Two parallel two-pole filters |
|---:|---:|---:|---:|---:|
| 0.10 | 0.0284717 | 0.0632705 | 0.0241375 | 0.0316316 |
| 0.05 | 0.00824086 | 0.0173492 | 0.00647472 | 0.00870526 |
| 0.02 | 0.00144911 | 0.00295736 | 0.00108000 | 0.00148225 |
| 0.01 | 0.000374481 | 0.000756527 | 0.000273752 | 0.000378791 |

The search uses exact full-line moment identities and Gauss integration
of the transmission-weighted terms on $[-110,110]$, with 24 and 40
points per panel. A separate adaptive integration over the full real
line reconstructs the terminal currents directly from all-pass matrices.
The worst residual in 24 such replays, covering all 21 designs and the
three stress cases closest to their constraints, was below $2\,10^{-13}$
on the test machine. This is a numerical check, without interval certification
or a global optimality claim.

### Direct comparator and optimization-independent check

At fixed bias the optimal ideal direct single-mode band starts at the
crossing $E_0=2V$. With $u=E-E_0$, its upper width $b$ obeys
$\int_0^b(u-\lambda)g\,du=0$ unless the entire positive half-line
already satisfies the constraint. This follows by maximizing
$\int W(b-u)g\,du$ pointwise and using $b>\lambda$. The best bias
and width columns in the CSV use a numerical search at each deficit.
At an active efficiency constraint the corresponding direct hot heat is
$2P/(1-\delta)$.

The independent upper column bounds any bias using an analytic inequality
evaluated in binary64. The paper proves
$I\le\int_0^{3\lambda/2}(3-2u/\lambda)g\,du$. Write $y=u/\lambda$.
For $u\ge0$, $g=u\int_{1/2}^1 w(v+\beta u)\,d\beta$ with
$w(x)=e^x/(1+e^x)^2$. On a bias bin $v\ge l$,
$(\log w)'=-\tanh(x/2)$ implies
$w(v+\beta u)\le w(v)\exp(-2\beta a y)$ for
$a=l\tanh(l/2)\delta/(1-\delta)$. Integrating the quadratic upper
Taylor polynomial of the exponential and also the constant upper
bound one gives

$$
 P\le K(v)\left(\frac{\delta}{1-\delta}\right)^2
     \min\{1,1-9a/8+63a^2/80\}.
$$

The script maximizes $K$ on each bin of width 0.01 up to 9 using its
unique stationary point and uses $K(9)$ with the constant factor beyond.
This check bypasses the accuracy of the direct maximizer search.

## Simulated error budget and proposed RF test

The separate stressed design fixes $\delta=0.02$, net efficiency at
least 0.49 and total hot heat at most 0.0026. It uses $V=2.98161$,
$t=0.715367$, $s=0.370153$, $a^2=2/3$ with full precision in the JSON.
It optimizes minimum modeled net power across 16 corners and checks
a total of 54 grid points. No guarantee between samples is asserted.
The direct upper bound allows all heat inputs, which also bounds the
direct engine under the stated heat cap.

| Perturbation | Sample values |
|---|---|
| Center displacement in units of $\lambda$ | $-0.005,0,0.005$ |
| Fractional change in $w$ | $-0.005,0,0.005$ |
| Opposing offsets $\epsilon$ on $\gamma$ | $-0.008,0,0.008$ |
| Sector phase floor $p$ | $0,2\,10^{-8}$ |
| Output loading | 0.05% of gross power |
| Control draw | $1.6\,10^{-7}$ power units |
| Parasitic heat | $4.8\,10^{-7}$ heat units |

The worst sampled net power was 0.00116051, 7.35% above the computed
single-mode upper bound 0.00108105. The largest total heat was
0.00247889 and the lowest efficiency 0.4900165. These are synthetic
budgets. The efficiency margin is only 0.0000165. The required phase
floor corresponds to about minus 77 dB as a power ratio. No empirical
basis for meeting these specifications is assumed.

For a **falsification test**, build only the two all-pass sectors and
measure their complex scattering responses with a calibrated vector
network analyzer. For example, map $x=0$ to 5 GHz and one unit of $x$
to 10 MHz. Put the poles at offsets $\pm8.165$ MHz and target
half-widths 5.774 MHz. Sweep both directions over repeated thermal cycles.
An inferred opposing half-width error above 80 kHz, accounting for
instrument uncertainty, rejects this tolerance budget. Then assemble
the real orthogonal hybrid and measure the complete four-port matrix.
Check reciprocal amplitudes, unitarity deficits, unintended paths and
out-of-band transmission on both sides as well as the passband.
A floor upper limit that cannot resolve $2\,10^{-8}$ is inconclusive.
Compare the measured spectrum and its uncertainty with the full
thermal kernel and recompute the balances. Reject the modeled benefit
if even the optimistic response violates the heat or efficiency budget
or fails to beat the direct comparator. Passing RF tests alone cannot
establish a heat engine. Actual charge, heat and probe balances would
still require measurement.

## Attribution, limits and next question

Blake Stone's research program supplied the one-window routing concept.
The project's fixed-state six-band counterexample supplies the target
moments used in the cascade. The direct comparator traces to R. S.
Whitney, [Phys. Rev. B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425),
especially Eqs. (31), (47)–(50) and Sec. XII for band engineering.
The paper on two poles explains the difference from the one-region
relaxation analysis. No priority, peer review or measurement is claimed.

Next test whether a lossy hybrid, including measured parasitic thermal
conductance, can meet the stressed design budget. If two external
channels are available, the equal-total-mode direct comparison favors
testing parallel filters first. If only one is available, a sector
linewidth measurement is the cheapest test of the proposed mechanism.
