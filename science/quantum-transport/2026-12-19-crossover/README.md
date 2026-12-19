# How two floating reservoirs cross from quadratic to linear power

**19 December 2026 · Proposed analytic bounds and matching constructions**

[One-page brief](brief.pdf) · [Leading crossover](leading.md) ([PDF](leading.pdf)) · [Nested switches](correction.md) ([PDF](correction.pdf)) · [Escaping bias](escape.md) ([PDF](escape.pdf)) · [Finite-channel penalty](penalty.md) ([PDF](penalty.pdf))

Take a reciprocal engine with one mode at each external lead. Each of two internal Fermi reservoirs has up to $N$ modes including its contact. Each reservoir must exchange zero particles and zero energy in total. The efficiency must be at least $1-\delta$ times Carnot. Let $P_N(\delta)$ be the power supremum. The units set $k_B=h_{\rm Planck}=1$.

Three proposed results quantify the cost of approaching high efficiency.

1. The product $\lambda=N\delta$ determines the leading law as $N\to\infty,\ \delta\to0$. At small product, power is proportional to $N\delta^2$. At large product it approaches the universal reciprocal limit proportional to $\delta$.
2. The next power coefficient favors **two nested energy windows**. Keeping the direct and internal swaps in a single shared window loses a strictly positive multiple of $\delta^2$ at every finite positive limiting product.
3. Even above the crossover it takes exponentially many modes to reduce the remaining loss. For $N\delta\to\infty$ and $\delta\downarrow0$, the power gap to the two-reservoir free-mode limit is asymptotic to $(\pi^2/3) C_\infty\delta/\log^2(N\delta)$. A more precise result holds even at fixed sufficiently small deficit, and separately at exact small heat input or under a small heat cap.

## The crossover curve

For $T_H>T_C>0$ put $\Delta=T_H-T_C$, $v=V/\Delta$, $d=\pi^2/3$ and
$$
 C_\infty=\frac{dT_H\Delta^2}{T_H+T_C},\qquad
 C(v)=C_\infty\frac{v^2}{v^2+d},\qquad
 K(v)=\frac98\frac{T_H}{T_C}\Delta^2
       \frac{v^3 e^{-v}}{(1+e^{-v})^2}.
$$
At each $v>0$ solve the scalar equation for $p>0$
$$
 \frac{p}{C(v)}+\sqrt{\frac{p}{\lambda K(v)}}=1.
$$
The linear term charges the contacts and the square root charges the internal transfer. Maximize $p$ over $v$. The [explicit stationarity equation](leading.md) has a unique solution $v_\lambda$. Writing $\Phi(\lambda)$ for the maximum and $\mathcal E$ for the [correction](correction.md), the proposed uniform expansion is
$$
 P_N(\delta)=\delta\Phi(N\delta)
     +\delta^2\mathcal E(v_{N\delta},N\delta)+o(\delta^2).
$$

At lead temperatures 2 and 1, the following values are rounded evaluations of the formulas. Both correction columns refer to coefficients of $\delta^2$.

| Product $N\delta$ | Leading optimal $v$ | $\Phi$ | Nested correction | Shared correction |
|---:|---:|---:|---:|---:|
| 0.1 | 3.35542 | 0.21206 | 2.41356 | 2.32177 |
| 1 | 3.78070 | 0.80214 | 0.86871 | 0.23561 |
| 10 | 4.62852 | 1.41253 | −1.20995 | −1.98964 |
| 100 | 5.78475 | 1.76682 | −2.55300 | −3.04978 |

The necessary bias above the crossover follows the more precise [channel-penalty equation](penalty.md). There the two probe temperatures at the free-mode frontier enter the coefficient multiplying $v$. This matters for extremely large $N$.

## Evidence and limitations

The proofs allow unbounded voltage and probe states. They use measurable energy selection, a full real energy line, independently balanced equilibrium probes and no heat leak. The upper bounds follow from reciprocal probabilities and incident capacities alone. The lower designs are unitary. These asymptotic comparisons give no certified finite-size remainder, switching accuracy, rational degree, delay or fabrication tolerance. Power tends to zero at Carnot.

For independent review the most delicate steps are the occupation-weighted contact tests when the bias escapes, the displacement of internal channels at the competing exterior assignments, the interval containment when $N\delta$ vanishes, and the small reflection intervals retained in the logarithmic penalty. The penalty proof uses the companion two-reservoir free-mode frontier [An exact small-heat limit with two unrestricted reservoirs](../2026-12-19-one-resonance/affine.md). The [fixed-budget theorem](../2026-12-19-two-probes/README.md), [uniform cut bound](../2026-12-19-many-probes/sharp_many.md) and [unrestricted reciprocal ceiling](../2026-12-19-jeffreys/README.md) provide separate benchmarks. Blake Stone's earlier crossover manuscript is credited in the leading proof. Its complete text was unavailable for comparison. This is an AI-assisted mathematical proposal for independent review, without a priority claim.

## Reproduction

The results are analytic. The scripts are optional numerical illustrations and supply no interval certificate. Use Python 3.11+, NumPy, SciPy and mpmath.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B crossover.py
python3 -B penalty.py
~~~

[Balanced window simulation](crossover.py) ([output](crossover.txt)) solves for the two affine probe states and internal endpoint at the scalar optimizing bias. It checks exact-model particle, energy and entropy residuals numerically and tests nesting across three temperature pairs. [Channel-penalty simulation](penalty.py) ([output](penalty.txt)) evaluates parallel channels through multiplicity alone, keeping 58 decimal digits for small differences. The enormous formal budgets illustrate an asymptotic comparison. No such physical network was built.

Run [build.py](build.py) with Pandoc and pdfLaTeX to regenerate the five PDFs.
