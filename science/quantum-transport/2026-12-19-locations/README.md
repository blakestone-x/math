# How many different resonance locations does a filter need?

**19 December 2026 · Proposed analytic theorem with matching bounds up to constants**

[Brief](brief.pdf) · [Paper](paper.pdf) · [Proof for fixed counts](locations.md) · [Allocation and delay](allocation.md) · [Growing counts](uniform.md)

In the [local matched-heat problem](../2026-12-19-local/README.md) an ideal two-probe engine at temperatures 2 and 1 reaches power $P_0\simeq0.37038077406153$ with heat $Q_*=1.520925068455\ldots$. A rational passive filter can approach this performance even when every resonance sits at a single location in the complex plane. Repeated factors cost determinant degree. We propose the optimal growth rate for **every** budget on distinct locations. Positions may be optimized. Multiplicity is unrestricted.

| Allowed locations | Required determinant degree up to factors independent of the absolute power shortfall $\epsilon$ |
|---:|:---|
| 1 | $\epsilon^{-1}$ |
| 2 | $\epsilon^{-3/4}$ |
| 3 to 7 | $\epsilon^{-1/2}$ |
| 8 | $\epsilon^{-3/8}L^{1/2}$ |
| 9 | $\epsilon^{-1/3}L^{2/3}$ |
| 10 | $\epsilon^{-1/4}L^{2/3}$ |
| Order $L$ or more | $L^2$ |

Here $L=\log(1/\epsilon)$. The [closed rule](allocation.md) repeats in blocks of ten in the inverse problem. For fixed counts, adding ten locations improves the loss scale at determinant degree $d$ by a factor $(\log d/d)^4$. The [uniform theorem](uniform.md) treats simultaneous growth. The construction achieves peak proper delay of order $1/\epsilon$ at the same time. It preserves the heat and all four balance equations exactly.

The key is that two of the eight routing changes replace incompatible matchings. Unitarity forces errors there to be concentrated on a scale of order $\epsilon$. The other six changes can tolerate order $\sqrt\epsilon$. Each pole can cover only a limited range of scales. A constructive allocation uses a common pole for all edges and successively narrower corrections near selected changes.

## Scope and checks

Keep the one-mode leads and probes and the certified state box of radius $3\cdot10^{-5}$ from the [earlier degree and delay theorem](../2026-12-19-heat-cost/cost.md). The lower estimates allow reciprocal probabilities and heat below the cap. The constructions have symmetric amplitudes. The results do not assume the local maximum is globally optimal. No finite-order error constant, tolerance to pole splitting or physical stability guarantee is implied.

Run with Python 3.11 or later and assertions enabled. Both scripts use only the standard library.

~~~sh
python3 -B check.py
python3 -B finite.py
~~~

[Exact enumeration](check.py) eliminates the common linewidth and checks the [first 100 budgets](check.txt). An [independent breakpoint search](finite.py) checks the finite inverse count on [8,656 rational pairs](finite.txt), including the equality convention. Neither checks the analytic bounds. Rebuild the paper using **python3 paper.py** with Pandoc and pdfLaTeX and the [brief](brief.tex) with pdfLaTeX.

A review should challenge the multiple-scale lower bound for a selector with many jumps, the accumulated approximation error when the budget grows, and the continuous spectral completion used for exact balance. The next question is the leading constant at fixed budget. AI-assisted research for independent review.
