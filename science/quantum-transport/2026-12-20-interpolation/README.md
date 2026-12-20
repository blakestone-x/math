# Prescribing several probe equilibria in one thermoelectric device

[Plain-language brief](brief.pdf) · [Complete paper](paper.pdf) · [Zero count](cauchy.md) · [Three prescribed states](six_nodes.md)

**Proposed analytic results with a numerical certificate.**
A reciprocal four-port with two leads and two floating Fermi probes can place any finite number of regular equilibria inside a chosen interior window at nonzero bias. Each port carries one mode. The probes balance both particle and energy currents. The construction controls the sign of the weak stability direction at every target, so a single device can select any prescribed sequence of sinks and saddles. It also allows independent local changes in the two chemical potentials, two temperatures, power and hot heat at every state.

## Main results

Use the conventions of the [two-probe model](../2026-12-20-multistability/many.md). For $m$ distinct interior centers $M_j$, prescribe probe chemical potentials $M_j\pm a_j$ with sufficiently small positive, nearly equal offsets. The signs follow the bias convention in [the construction](linear.md). The temperatures can approach any common interior target, or the common lead temperature for isothermal leads. At unequal temperatures an optional direct contact selects how many of the indicated powers are positive.

| Design goal | Sufficient resources | Proof |
| --- | --- | --- |
| Exact target chemical potentials and stability types | $2m+8$ probe swap intervals | [Compact construction](compact.md) |
| Independent local control of all $6m$ coordinates | $4m+8$ probe swap intervals | [Compact construction, §7](compact.md) |
| Both goals with arbitrarily weak uniform transmission | $2m+4$ simple determinant poles | [Shared controls](cost.md) |
| $n$ sinks and at least $n-1$ saddles, choosing the bias and leaving positions free | $n+2$ simple determinant poles | [Logarithmic limit](log-poles.md) |

The table excludes the optional direct interval or pole. For independent adjustment over an open set at fixed leads, [dimension counting](linear.md) and [removal of port phases](phases.md) require $2b\ge6m$ for $b$ swap intervals and $5D+6\ge6m$ for reciprocal rational inner scattering of determinant degree at most $D$. These bounds concern local adjustment. The optimal number of poles for multiplicity alone remains open.

## How the proofs fit together

* [The prescribed-state proof](linear.md) starts with point contacts, proves stability, then continues to finite intervals. It also allows arbitrary repetition of one prescribed resonance via [rational gates](../2026-12-19-prescribed/one.md).
* [Logarithmic companions of shifted powers](cauchy.md) proves the zero count and positive quadrature theorem behind the compact construction. [A second power](power.md) treats a related family. [Sharp interpolation cost](cost.md) proves uniqueness and necessity of $2m$ positive nodes near zero offset in the auxiliary moment problem.
* [Finite offsets](offset.md) give a transition from one to three minimal rules for one center, and exactly $3^k$ rules for sufficiently separated centers away from the thresholds. These are alternative designs.
* [The simple-pole model](../2026-12-20-multistability/poles.md) and [the path construction](../2026-12-20-multistability/chain.md) supply the scattering and stability arguments behind the rational designs.

The claims give selected equilibria and local stability in the stated model. Further equilibria may coexist. The proof gives no uniform lower bound for fabrication tolerances, spectral widths, power, stability margins or the size of the adjustable neighborhood. The [six-node interval certificate](six_nodes.md) verifies a power reversal between two sinks and a third saddle. Its common width scale is $10^{-70}$ and the table there gives scaled outputs.

## Reproduction

From this directory, run Python 3.9 or later with assertions enabled. Only the last check uses an external package, `mpmath` (tested with 1.3.0).

```sh
python3 -B six_nodes.py | diff -u six_nodes.txt -
python3 -B signs.py | diff -u signs.txt -
python3 -B offset_check.py | diff -u offset_check.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
```

[The certificate](six_nodes.py) uses outward integer interval bounds. [The determinant checks](signs.py) use exact arithmetic on a finite sample. [The offset diagnostic](offset_check.py) checks selected transition identities numerically. The general claims rest on the proofs above.

## The zero count behind the construction

For distinct $p_j>0$, positive integers $h_j$ and $d=\sum_j h_j$, start with

$$
        (r+p_j)^{-\alpha-k},\qquad 0\le k<h_j,\qquad \alpha>0 .
$$

Include a copy of each multiplied by $\log r$. Every nontrivial combination of these $2d$ functions has at most $2d-1$ zeros on $r>0$, counting multiplicity. This gives a unique positive quadrature rule with $d$ interior nodes for full-support finite positive measures on compact positive intervals. In the transport application the particle and energy currents give paired columns, and derivatives impose the stability conditions. With a power multiplier $r^\beta$ in place of the logarithm, among exponents $0<|\beta|\le1$ the same universal zero bound holds [precisely for](endpoint.md) $|\beta|<1$ and $|\beta|\le\alpha$.

See [Huybrechs, Theorem 2.3 and Eq. (37)](https://arxiv.org/abs/1710.11244), reviewing the classical principal representations of Karlin and Studden and treating polynomial and logarithmic quadrature. When $\alpha=1$ a common denominator reduces the logarithmic family here to polynomials paired with their logarithmic multiples. The main mathematical issue is the zero count for general positive $\alpha$, including repeated shifts. The paper proves the needed quadrature implication directly. No priority claim is made.

Use Pandoc and pdfLaTeX for the documents. AI-assisted research draft for independent review.
