# How many probes and modes approach the reciprocal power limit?

**19 December 2026 · Proposed analytic result**

[One-page brief](brief.pdf) · [Proof](resources.md) ([PDF](resources.pdf)) · [Numerical illustration](trial.txt) · [Contact theorem](../2026-12-19-contacts/README.md)

The reciprocal contact theorem gives a power supremum when the probe system can grow without a fixed bound. **Counting reservoirs and counting modes give different costs.** A reservoir can have many modes, all sharing one Fermi state and two integrated balance equations. One-mode probes must balance separately.

Take one mode at each external lead, temperatures 2 and 1, and the direct maximum-power heat $Q_*$. Use either exact heat equality or the positive heat cap throughout. Write $P_\infty$ for the unrestricted reciprocal supremum under the chosen heat convention, and $P_{N,M}$ for the supremum with at most $N$ probes and $M$ probe modes, including the modes used at the leads. The external modes themselves are excluded. For $N\le M$ the proposed law is

$$
 P_\infty-P_{N,M}\asymp
 \begin{cases}
 N^{-2},&N\le M\le N^3,\\
 (NM)^{-1/2},&N^3\le M\le N^7,\\
 N^{-4},&M\ge N^7.
 \end{cases}
$$

The comparisons hold up to fixed positive multiplicative constants as $N$ grows. For a small **additive power loss** $\epsilon$ the consequences include

| Resource choice | Required count up to constants |
|---|---:|
| Fewest probes, with modes unrestricted | $\epsilon^{-1/4}$ probes |
| Fewest probe modes, with probes unrestricted | $\epsilon^{-1/2}$ modes |
| One mode per probe | $\epsilon^{-1/2}$ probes |
| Modes needed at the smallest probe order | $\epsilon^{-7/4}$ modes |

Restricting the probes to a fixed finite list of at least two temperatures changes the loss to order $N^{-2}$ even with **unlimited modes**. The [earlier two-temperature result](../2026-12-19-contacts/rational.md) concerns the limiting power value. Section 8 of the proof quantifies how quickly that value is approached.

Section 9 gives the full law when at most $S$ temperature values are chosen as part of the design. For $2\le S\le N\le M$ the loss has order

$$
 \max\{(NS)^{-2},\min\{N^{-2},(NM)^{-1/2}\}\}.
$$

Thus obtaining the fastest $N^{-4}$ rate requires order $N$ different temperature values. The one-mode design needs only two freely chosen temperatures, which can both grow without bound.

## Why extra modes matter

An ideal contact generally asks for a curved function of energy in the Fermi exponent. Each physical probe supplies a straight line. Tangents approximate the curve to second order in the interval width, and the reward at the optimum changes quadratically with logit error. This explains the fourth power when modes are plentiful.

A faster rate than the inverse square of the reservoir count forces the contacts to use states close to those tangents. Their signed particle flows require internal transfers. The entropy budget for these transfers shrinks with the power loss, and two different probe lines stay near each other over only a small range of energies. The proof bounds the transfer per pair of probes and builds a matching array of auxiliary reservoirs that reuses channels at different energies.

With just one mode per probe the construction instead makes every probe very hot. After rescaling, the bands used for internal transfer are far from the lead contacts and from one another. The proof permits arbitrarily large probe temperatures and energy ranges in this regime.

## Numerical illustration

The theorem is analytic. For an optional diagnostic run the following command with NumPy and SciPy.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B trial.py
~~~

The [script](trial.py) uses the trial bias 2.14, a fixed cutoff and a single assumed direct band. It solves for four prices and two band endpoints, then restores the four integrated constraints by adjusting four groups of contact intercepts. Halving the finest mesh reduces the external power loss by factors of about four for constant logits and sixteen for tangents. The [log](trial.txt) records external probes before completion. This test omits the additional slope adjustments and internal transfers of the proof. Its values carry no error certificate and do not estimate device sizes.

The [separate stress test](variation.py) exercises the geometric separation of internal crossings and the solution of the six-group correction equations on synthetic data. The [results](variation.txt) include five sizes from 8 to 128. Run **OPENBLAS_NUM_THREADS=1 python3 -B variation.py** using NumPy. The smallest sampled gap divided by the spacing parameter exceeded 0.204. This diagnostic does not establish the uniform estimates.

Use Pandoc and pdfLaTeX to regenerate the documents.

~~~sh
pandoc resources.md --pdf-engine=pdflatex -o resources.pdf
pdflatex -interaction=nonstopmode -halt-on-error brief.tex
~~~

## Scope

The construction can use distinct Fermi states with positive temperatures and passive reciprocal rational scattering of unrestricted degree. The lower bounds permit arbitrary reciprocal probabilities. The mixed resource law does not assume the exact-heat and heat-cap suprema agree. No useful constants, finite mode budget at the certified contact power, rational order, delay, or fabrication tolerances are given. The probe states are design variables. AI-assisted mathematical research for independent review.

The unrestricted comparator, with the same two external channels in every case, lies between 0.4316226 and 0.431628 in units with Planck and Boltzmann constants one. Its heat is fixed or capped at about 1.52092507, the direct reference. The proof uses [Blake Stone's current completion argument](../2026-12-19-contacts/contact.md). A one-mode sequence with loss of smaller order than the inverse square of the probe count would contradict the proposed bound. Does this rate survive fixed limits on temperature and bandwidth?
