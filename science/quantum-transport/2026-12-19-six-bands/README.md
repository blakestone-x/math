# Six bands beat the one-window switch

**19 December 2026 · Proposed analytic counterexample · Independent review invited**

A reciprocal engine with one mode at each of two leads and two floating probes can attain **three times** the leading power of the best direct one-mode engine near Carnot efficiency. The optimized one-window switch with the same terminal counts attains twice the direct value. The increase over that switch is 50% at leading order. Absolute power vanishes in this limit.

[One-page brief](brief.pdf) · [Fixed-state paper](fixed.md) · [Single family approaching three](sequence.md) · [Proof of both benchmarks](comparator.md)

**Later on 19 December.** The [proposed sharp upper bound](../2026-12-19-two-probes/README.md) matches this lower bound at one mode.

## Precise comparison

Set $k_B=h=1$, $T_H>T_C>0$, $\mu_H=0,\mu_C=V>0$. Each reservoir has $f_i=(1+\exp((E-\mu_i)/T_i))^{-1}$. For a measurable reciprocal unitary on the real energy axis write $j_i=\sum_j t_{ij}(f_i-f_j)$. Probes $A,B$ each have $\int j_i=\int E j_i=0$. There are no other sources or leaks. For $Q=\int E j_H>0$, maximize $P=V\int j_H$ subject to $P/Q\ge (1-\delta)(1-T_C/T_H)$. Let $P_1$ be this supremum, allowing all positive probe temperatures and all biases. Then

$$
\liminf_{\delta\downarrow0}\frac{P_1(\delta)}{\delta^2}\ge 3K_*,
\qquad K_*=\frac98\frac{T_H}{T_C}(T_H-T_C)^2
\max_{v>0}\frac{v^3 e^{-v}}{(1+e^{-v})^2}.
$$

This disproves the proposed universal coefficient $2K_*$. These constructions alone leave the unrestricted upper bound open. Extra unused modes can reflect. No inference of strict improvement over $(N+1)K_*$ follows for $N\ge2$.

## Why six bands work

Place both probes close to the hot lead. The cold lead accepts current at three separated energies from three different reservoirs. At any one energy it still uses a single mode. The hot lead supplies both probes cheaply because their inverse temperatures almost agree with its own. A sixth exchange from B to A corrects opposite energy imbalances. All swaps are reciprocal. Occupations set the direction of net flow.

At fixed $T_H=2,T_C=1,V=3$ one explicit pair of probe states gives a coefficient strictly above $(625/294)K_*$. In the second construction the probe temperatures coincide, the sixth band sits far from the main group, and a single continuous parameter covers every sufficiently small target gap. The local solvability arguments enforce exact balances. Numerical root finding only checks examples.

## Replay and failure tests

Run from this directory using Python 3.11 or later, assertions enabled, and mpmath 1.3.0.

~~~sh
python3 check_witness.py
python3 verify_six_bands.py > /tmp/six-checks.jsonl
diff -u checks.jsonl /tmp/six-checks.jsonl
~~~

The [rational input](witness.json) checks six distinct crossings, both leading moments at both probes, a nonzero reduced determinant and the strict witness arithmetic. The [five simulated cases](checks.jsonl) solve by Fermi antiderivatives at 100 decimal digits, then integrate independently with 16-point Gauss quadrature. The script tests disjointness, signs, global conservation, both probes, entropy and the requested gaps. Residuals use full internal precision. Output values are rounded for reading. The simulation settings are in [the script](verify_six_bands.py).

For $T_H=2,T_C=1,V\simeq3.24364$ and $t=0.05$, the simulated $P=8.13125\times10^{-13}$ and $Q=1.62625\times10^{-12}$ give efficiency $0.49999983345$. Both fluxes use units $k_B^2T_C^2/h$ with $T_C=1$. Removing the B to A band leaves a normalized probe energy residual of magnitude 2.005. This is a useful failure test. Shared window edges, leakage or a finite bandwidth floor can invalidate the asymptotic comparison. No practical power or hardware advantage is established.

## Context and prior art

The one-window conjecture and switch construction came from Blake Stone's quantum transport research program. The staggered constructions here and the independent benchmark derivation are AI-assisted work for review.

R. S. Whitney, [Phys. Rev. B **91**, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425), [author manuscript](https://arxiv.org/abs/1408.3348), Sec. IX B, Eqs. (47)–(51), gives the low-power elastic benchmark and the optimizing bias. Sec. XV, Fig. 13 and Eqs. (76)–(84) analyze relaxation with one fictitious reservoir and a specific division into arms. Two separately balanced probes with direct exchange between them fall outside that argument. The factor three here compares limiting coefficients at fixed relative efficiency deficit. It does not compare maximum unconstrained powers.

The sources are editable Markdown and [LaTeX](brief.tex). Build the one-page brief with `pdflatex -halt-on-error brief.tex`. No claim of priority, peer review, formal verification or measurement is made.
