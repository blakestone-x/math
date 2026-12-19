# When maximum power requires unbounded voltage

**19 December 2026 · Proposed analytic and computer-assisted results**

[Brief](brief.pdf) · [General proof](global.md) ([PDF](global.pdf)) · [Cold limit](cold.md) ([PDF](cold.pdf)) · [Near equilibrium](linear.md) ([PDF](linear.pdf)) · [Disconnected bands](split.md) ([PDF](split.pdf))

How does the best voltage of a reciprocal heat engine change with the temperature ratio? With one external mode at each lead and no heat cap, there must be at least one ratio where **a finite voltage and voltages tending to infinity give the same power supremum**. At sufficiently low cold temperature, every optimizing sequence sends voltage to infinity, with current tending to zero. Near equilibrium the positive maximizing voltage is finite and unique.

Use $k_B=h=1$, $r=T_C/T_H\in(0,1)$ and measure power in units of $(T_H-T_C)^2$. The model allows a growing number of floating Fermi probes, each in particle and energy balance, with unlimited finite internal channels and reciprocal scattering on the full energy line.

| Regime | Normalized reciprocal power | Positive maximizing voltage |
|---|---:|---|
| $r\downarrow0$ | 0.378240719 to 0.378240720 in the limit | Only escape for $r\le10^{-5}$ |
| [$r=1/2$](../2026-12-19-support/saddle.md) | 0.43854182825 to 0.43854182826 | Near $1.813065(T_H-T_C)$ |
| $r\uparrow1$ | 0.4503747294069637 in the limit | Near $1.865409(T_H-T_C)$ |

The one-mode direct benchmark is 0.31634671137 at every ratio. The unrestricted directional ceiling is $\pi^2/12$, approximately 0.822467. The reciprocal power lies strictly between the two. No fixed probe count approaches its supremum.

## What sets the voltage

At fixed positive voltage the unrestricted network problem reduces to three real prices with a unique minimizer. On some energy intervals the best action directly exchanges the leads. On the remainder, each lead separately contacts an optimized return occupation. The [contact completion](../2026-12-19-contacts/contact.md) uses Blake Stone's internal balance argument. At large voltage the power approaches a scalar limit from below with an explicit inverse-square correction. This uniform local gap forces coexistence where the finite-bias advantage first appears.

The [near-equilibrium proof](linear.md) gives a single direct interval. That path supplies about 55.63% of power in the limit, and efficiency tends to 43.66% of Carnot efficiency. The first nonlinear correction to normalized power is approximately $-0.109170210[(1-r)/(1+r)]^2$. A [separate counterexample](split.md) requires at least two disjoint direct bands at fixed nonmaximizing voltage. Single-band optimization is therefore insufficient for the general fixed-voltage problem.

## Verification and open questions

Run from this folder with Python 3 and assertions enabled. The three checks use the standard library. The accompanying texts justify the quadrature errors and tail bounds.

~~~sh
python3 -B cold.py
python3 -B linear.py
python3 -B split.py
~~~

* [Cold certificate](cold.py) and [output](cold.txt) cover both voltage tails and the compact interior.
* [Equilibrium certificate](linear.py) and [output](linear.txt) enclose the limiting saddle, power, efficiency, direct share and first nonlinear coefficient.
* [Disconnected-band check](split.py) and [output](split.txt) trap the prices and verify three alternating strict choices of direct or separate transfer.

A separate [floating-point exploration](continue_bias.py) using NumPy and SciPy [finds](continue_bias.txt) a finite stationary branch crossing the escaping value at $r\approx0.10322378$, with normalized power 0.38340011. This calculation does not locate a global transition rigorously. The number and locations of transition ratios, the uniqueness of finite optimizers at intermediate ratios and their band counts remain open. The proofs provide no practical resource or equilibration guarantees. AI-assisted research for independent review.

Rebuild each manuscript with Pandoc and pdfLaTeX, for example **pandoc global.md --pdf-engine=pdflatex -o global.pdf**. The brief is the printable version of this README. The optional numerical search runs with **OPENBLAS_NUM_THREADS=1 python3 -B continue_bias.py**.
