# The sharp resonance cost of three productive windows

**19 December 2026 · Proposed analytic synthesis and asymptotically matching bounds**

[Brief](brief.pdf) · [Paper](paper.pdf) · [Clustered synthesis](closure.md) · [Joint limit](joint-sharp.md) · [Technical audit](verification.md) · [Lower bound](../2026-12-19-second-order/rigidity.md)

When all four terminals have one mode, the [ideal reciprocal coefficient](../2026-12-19-two-probes/README.md) is three times the direct elastic coefficient $K_*$. The proposed synthesis matches the necessary pole count in two limits. Logs are natural. Count poles of the scattering determinant with multiplicity. Each device is a rational symmetric matrix, lossless on the real axis, analytic and contractive in the upper half-plane. Both internal Fermi reservoirs have zero net particle and energy currents separately. The lower bounds allow reciprocity of probabilities alone.

## Fix the pole budget before approaching Carnot

To reach at least a fraction $1-\varepsilon$ of the ideal limiting power coefficient, the minimum budget satisfies
$$
 d(\varepsilon)\sim \frac{11}{8\pi^2}\log^2(1/\varepsilon).
$$

This holds with the limit inferior or superior of optimal power divided by $3K_*\delta^2$ at each fixed budget. It closes the proposed [factor 12/11 gap](../2026-12-19-second-order/README.md). Separated windows require the larger leading constant $3/(2\pi^2)$, so clustering the endpoints saves one twelfth of that cost asymptotically.

## Increase the budget as efficiency rises

Let $\delta$ be the relative Carnot deficit and vary the probe states and pole count with it. Any family achieving normalized power $P/(K_*\delta^2)=3-O(\sqrt\delta)$ has
$$
 \liminf_{\delta\to0}\frac{d(\delta)}{\log^2(1/\delta)}\ge\frac{11}{32\pi^2}.
$$
This follows from the same lower-bound proof with loss scale $\sqrt\delta$. The [joint construction](joint-sharp.md) attains this leading cost while also attaining the [optimal first correction](../2026-12-19-second-order/second-order.md), $3-\mathcal C\sqrt\delta+o(\sqrt\delta)$, with $\mathcal C=8.91686369317982\ldots$. The earlier [independent synthesis](../2026-12-19-second-order/joint-budget.md) used $3/(4\pi^2)$.

## Why the port structure matters

The common lead connects in turn to three different partners. Nearby endpoints can share phase variation, lowering the leading determinant cost. A global error bound would allow excessive transfer between the other three terminals. The proof suppresses the unwanted frequencies near each transition separately, then restores exact unitarity. In the first variation a diagonal perturbation stays diagonal because the active permutation is an involution. The [audit](verification.md) explains this step and the tail, winding and balance estimates. The joint construction adds a common dilation so five exact equations can hold without changing the first loss term.

The main uncertainty is the analytic projection with different local error bounds through a growing number of steps. The proof uses smooth outer functions, Fourier projection estimates and the argument principle. It requires the earlier [outer](../2026-12-19-two-probes/outer.md) and [nearby-crossing](../2026-12-19-two-probes/analytic.md) results through the rigidity theorem. This is an AI-assisted proposal for independent review.

## Checks

Run with assertions enabled in Python 3.11 or later. The first script uses standard-library arithmetic. The next three require SymPy. The last requires NumPy and SciPy.

~~~sh
python3 -B check.py
python3 -B algebra.py
python3 -B audit.py
python3 -B adversarial.py
OPENBLAS_NUM_THREADS=1 python3 -B replay_returns.py
~~~

These check the phase cost, localizer cancellation, Jacobians, first variations, minors and a noncommuting example. The numerical replay uses ideal step profiles for the main windows and tests the return balances separately. It cannot verify the analytic projection, the asymptotic degree bound or a fabrication margin. Rebuild the paper with **pandoc closure.md joint-sharp.md -V geometry:margin=0.9in -V fontsize=11pt -o paper.pdf**.

No lower bound on linewidth, tuning cost or reservoir relaxation time is imposed. The argument supplies no finite-budget crossover or prototype. A useful next step is a finite-order realization whose full scattering determinant, range of stable probe equilibria and terminal power can be checked directly.
