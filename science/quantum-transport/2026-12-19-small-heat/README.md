# Four probes change the small-heat mode cost from exponential to polynomial

**19 December 2026 · Proposed joint resource laws**

[One-page brief](brief.pdf) · [Threshold proof](threshold.md) ([PDF](threshold.pdf)) · [Uniform rates](uniform-rates.md) ([PDF](uniform-rates.pdf)) · [Numerical four-probe trial](four-check.txt)

How many channels does it take to approach the best power available from any number of floating reservoirs? The [two-probe affine limit](../2026-12-19-one-resonance/README.md) and the [unrestricted reciprocal limit](../2026-12-19-jeffreys/README.md) differ first at fourth order in small heat $q$. **To get within a constant times $q^4$ of the unrestricted power, two or three probes require exponentially many modes. Four probes need only polynomially many.**

Each probe is an internal Fermi reservoir with independent particle and energy balances. Let $N$ count available probe reservoirs and $M$ count their total available modes including those used at lead contacts. Keep one mode on each external lead, allow reciprocal transmission between every pair, and optimize probe states and bias. Temperatures $H>C>0$ are fixed at the leads. Use full-line energies and $k_B=h=1$.

## Law at arbitrary relative rates

Let $\Delta$ be the gap in power to the unrestricted reciprocal supremum at the same heat, for exact heat or a positive heat cap. For $2\le N\le M$, as $q\downarrow0$ the proposal is

$$
 \Delta\asymp
 \begin{cases}
 \max\{q^4,q^2/\log^2(e+Mq),q^{3/2}/\sqrt M\}, & N=2,3,\\
 \max\{q^4/N^4,\min(N^{-2},q^{3/2}/\sqrt{NM})\}, & N\ge4 .
 \end{cases}
$$

The constants may depend on $H,C$ alone. For $N\ge4$, imposing a ceiling $\bar V\to\infty$ on voltage adds a term $q^2/\bar V^2$ inside the outer maximum. The same rate applies when voltage must equal that ceiling.

| Target | Necessary and sufficient order |
|---|---:|
| Two or three probes, loss $O(q^4)$ | $\log M\gtrsim 1/q$ |
| Four probes, loss $O(q^4)$ | $M\gtrsim q^{-5}$ |
| At least four probes, loss $O(q^4/N^4)$ | $M\gtrsim N^7/q^5$ and $\bar V\gtrsim N^2/q$ |

At small loss, one probe must approach each lead in temperature and centered potential. With just one additional reservoir, a price that vanishes at one crossing still forces the voltage to grow at most logarithmically in the channel budget. Two additional reservoirs can carry the transfer using five internal links. Each transfer occurs at bounded Fermi exponents when the two additional temperatures grow proportionally to the voltage.

## Five further results

* [Efficiency and growing budgets](crossover.md) ([PDF](crossover.pdf)). The power at relative Carnot deficit $\delta$ has order $\min\{\delta,NM\delta^2\}$. The unrestricted linear coefficient is recovered precisely when $NM\delta\to\infty$. With one mode per probe this requires $N\sqrt\delta\to\infty$.
* [Two probes with a total mode budget](two-crossover.md) ([PDF](two-crossover.pdf)). A single-variable minimum gives the exact leading interpolation in $Mq$ at fixed heat and in $M\delta$ at fixed efficiency. At $Mq\to\infty$ the power gap is asymptotic to the **sum** of a logarithmic charge cost and the fourth-order approximation cost, without restricting their relative sizes.
* [Three probes with a total mode budget](three.md) ([PDF](three.pdf)). As $Mq$ grows without bound, the leading charge cost is the same as for two probes. A third affine response improves the fourth-order term. In this regime the extra response is most useful at the cold contact.
* [Approximation with unlimited modes](quantization.md) ([PDF](quantization.pdf)). The loss is asymptotic to $D_N q^4$ uniformly over all $N\ge2$, and $N^4D_N$ has an explicit limit. At $H=2,C=1$ the limit is approximately 0.171435684 and the limiting optimal share of lines at the hot contact is 39.75%. The proof permits one affine logit to serve disconnected energy regions.
* [Fixed heat at high voltage](voltage-resources.md) ([PDF](voltage-resources.pdf)). On the increasing branch the [three-count orders](../2026-12-19-resource-rates/README.md) hold uniformly for arbitrarily high voltage, with constants allowed to depend on fixed heat. A direct path improves the unrestricted power at that same voltage by an exponentially small term with an explicit logarithmic multiplier. At temperatures 2 and 1 the stated branch condition holds at least through heat 0.75.

## Verification and limitations

The proofs are analytic. Use Python 3.11 or later, NumPy and SciPy 1.12 or later for the optional numerical diagnostics. With Pandoc and pdfLaTeX available, the last command rebuilds all the PDFs.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B four-check.py
OPENBLAS_NUM_THREADS=1 python3 -B two-check.py
OPENBLAS_NUM_THREADS=1 python3 -B density-check.py
OPENBLAS_NUM_THREADS=1 python3 -B direct-tail.py
python3 -B build.py
~~~

* [Four-probe script](four-check.py) and [log](four-check.txt) use $V=2/q$ and power $q^4$ below the zero-charge affine root. They solve the five internal vector assignments, use two small windows per link and round up the parallel channel counts. The reported residuals use particle and centered energy moments on the two contact probes and energy divided by voltage on the shared probes. The scaled total $Mq^5$ is about 556 at the smallest trial heat. This sufficient count is enormous.
* [Two-probe script](two-check.py) and [log](two-check.txt) solve fifteen internal-window trials at the limiting optimal bias. They independently integrate the fourth-order projection loss by the second derivative of the reward.
* [Approximation script](density-check.py) and [log](density-check.txt) compute density-quantile trial partitions through 4,096 lines and compare two quadrature orders. The numerical tail cutoff is 110.
* [Direct-path script](direct-tail.py) and [log](direct-tail.txt) scale out the common small exponential before quadrature. This tests the support surplus at fixed limiting prices. It does not subtract two almost equal computed power values.

No trial carries a certified quadrature bound. Modes can be shared among disjoint energy windows and temperatures can grow without limit. The realizations allow distinct states and passive rational reciprocal scattering with unbounded order. There is no order, delay, stability or fabrication guarantee. The arithmetic counts do not estimate a practical device. The main questions for independent review are the moving-price cut at three probes, the uniform sharing of internal modes across separated lead regions and the simultaneous small-heat and large-count limit. This AI-assisted work develops the reciprocal floating-probe problem and internal current completion proposed by Blake Stone.
