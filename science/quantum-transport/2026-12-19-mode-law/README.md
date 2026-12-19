# The reciprocal near-Carnot law for every fixed terminal budget

**Extension.** The [directional theorem](../2026-12-19-directional-law/README.md) proves the same leading coefficient for arbitrary unitary routing, including nonreciprocal devices.

**19 December 2026 · Proposed analytic classification · Full-line Fermi scattering**

The two-probe formula now allows unequal counts at all four terminals. Combined with the separate zero-, one- and many-probe results, it gives a coefficient for **any fixed list of positive mode counts**. A further result optimizes the allocation when the two lead counts can also change.

[Brief](brief.pdf) · [Allocation theorem](allocation.md) · [Integer calculator](capacity.py) · [Two-probe constructions](lower.md) · [Outer upper bound](outer_modes.md) · [Nearby crossings](weighted-local.md)

## Statement

Take $k_B=h_{\rm Planck}=1$, fixed $T_H>T_C>0$, $\Delta=T_H-T_C$, $\mu_H=0$ and $\mu_C=V>0$. At each real energy use a measurable reciprocal unitary on all terminal modes. For positive temperatures set $f_i=(1+\exp((E-\mu_i)/T_i))^{-1}$. The particle current density out of terminal $i$ is $j_i=\sum_j t_{ij}(f_i-f_j)$ with symmetric mode-summed probabilities. Each internal Fermi reservoir has $\int j_i=\int E j_i=0$. No other heat currents occur. All pairs are allowed. Write $P(\delta)$ for the supremum of $V\int j_H$ over bias, probe states and routing subject to $Q=\int E j_H>0$ and power at least $(1-\delta)(\Delta/T_H)Q$.

Sort the **external** mode counts as $h\ge m$ independently of which lead is hot. Let $p$ count the probes. If $p=1$ let its mode count be $a$. If $p=2$ order their counts $a\le b$. Let $N_k$ count all terminals, including the leads, with at least $k$ modes. Define

$$
 K_*=\frac98\frac{T_H}{T_C}\Delta^2
 \max_{v>0}\frac{v^3e^{-v}}{(1+e^{-v})^2}.
$$

Then the proposed law is

$$
\lim_{\delta\downarrow0}\frac{P(\delta)}{\delta^2 K_*} =
\begin{cases}
 m &p=0,\\
 \min(h,m+a)&p=1,\\
 \max\{m+\min(h,a)+\min(h,b),\,\min(h+a,m+b)\}&p=2,\\
 \sum_{k\ge1}\lfloor N_k^2/4\rfloor&p\ge3.
\end{cases}
$$

With one mode at every terminal the first six coefficients, starting with no probes, are **1, 1, 3, 6, 9, 12**. If both leads have one mode and both probes have $N$ modes the two-probe answer reduces to $1+\max(2,N)$. Setting $N=1$ disproves the earlier switch conjecture by 50% at leading order. The limiting power itself is zero.

## How the arguments fit together

The [direct comparator](../2026-12-19-six-bands/comparator.md) scales by the smaller lead count. The [one-probe theorem](../2026-12-19-one-probe/one-probe.md) also permits directional scattering. The [three-or-more proof](../2026-12-19-many-probes/README.md) supplies both bounds, including the extension to multiple modes at the leads at the end of [the weighted construction](../2026-12-19-many-probes/weighted.md). The general two-probe case occupies the three papers in this directory.

1. [Lower bound](lower.md). If the probes approach the same smaller lead in state space, staggered crossings let the larger lead reuse its modes on three disjoint productive bands. Three further bands enforce balance. If the probes approach opposite leads, a single productive interval admits a simultaneous assignment. Taking the larger of the two coefficients proves the lower limit.
2. [Outer bound](outer_modes.md). Consider arbitrary feasible sequences and extract subsequences with fixed probe ordering and limits in the extended real line. The proof imports the two dual estimates and contact identities from [the original upper proof](../2026-12-19-two-probes/outer.md). It treats extreme bias, escaping states, coalescing slopes and offsets separated relative to the Carnot scale. Weighting both sets of contact moments is essential.
3. [Local bound](weighted-local.md). The remaining sequences have positive finite limiting bias, slopes near opposite leads and bounded normalized offsets. To translate from the outer notation use $(s_1,s_2)=(a,1-b)$, $(u_1,u_2)=(u/L,w/L)$, where $a,b$ on the right are the **slopes** of the outer proof. In the local paper $a,b$ again denote mode counts. Affine prices account for the simultaneous capacities on the four crossings. A contact whose support escapes has vanishing scaled integral.

Any violation for the suprema would yield a violating sequence, by choosing feasible powers within $o(\delta^2)$ of the suprema. Finiteness follows from the [uniform cut bound](../2026-12-19-many-probes/sharp_many.md). Every sequence falls into the preceding estimates after passing to further subsequences. This proves the upper limit and hence the claimed limit subject to the proposed arguments.

## Reproduction and remaining uncertainty

Run with Python 3.11 or newer and assertions enabled. The final simulation needs NumPy and SciPy. All earlier checks use the standard library.

~~~sh
python3 capacity.py
python3 check_lower.py
python3 verify_modes.py
python3 audit_weighted.py
python3 ../2026-12-19-two-probes/check_outer.py
OPENBLAS_NUM_THREADS=1 python3 check_finite.py
~~~

The final simulation solves both probe balances in 90 finite-width trials at temperatures 2.3 and 1 and scaled bias 3.1. It compares to the fixed-separation coefficient before the second limit in the staggered case. The other tests check finite arithmetic, with a floating-point stress test of the separated-contact estimate. The two lower-bound checkers use opposite parameter conventions for the signed offsets, related by reflecting the crossing coordinate in the leading data. The mathematical arguments carry the continuum and limiting claims. The most important common dependency for independent review is the uniform dual estimate across escaping sequences. No proof assistant, external peer review or physical test is claimed.

The originating question is Blake Stone’s two-probe switch problem. The direct comparison is related to R. S. Whitney, [Phys. Rev. B **91**, 115425 (2015)](https://arxiv.org/abs/1408.3348), Eqs. (47)–(51). Section XV treats one relaxation reservoir. This classification is for fixed budgets. A finite-deficit error bound uniform in all probe states and sufficiently tight to compare practical devices is still needed.
