# A larger region of strict optimality for two probes

**19 December 2026 · Proposed computer-assisted result**

[Paper](paper.pdf) · [Fixed-schedule argument](proof.md) · [Weighted correction](larger.md) · [Stationary state and root proof](../2026-12-19-local/README.md)

Under the direct engine's heat cap, every reciprocal routing in a closed box of radius **0.010** about the stationary state satisfies
$$
 P \le P_0 - 0.010\,\|y-y_0\|_2^2,
 \qquad \|y-y_0\|_\infty\le0.010 .
$$
The power $P_0=0.37038077406153\ldots$ is 17.08064625% above direct power at the same heat. Use one mode per terminal, temperatures 2 and 1, lead potentials 0 and $v$, $k_B=h=1$, separate probe particle and energy balances and hot heat at most $1.520925068455\ldots$. The coordinates are $y=(v,a,b,d,e)$ with probe logits $a+bx,d+ex$ where $x=E-2v$. The bound concerns all five coordinates at once. It does not constrain the scattering phases.

The old proof reached radius 0.00003. Within the new box two crossings of the hot contact can change order. We fix the original routing, then charge the best possible gain from moving the boundaries. A rescaling of the power price removes a quadratic error and a weighted cubic integral handles a reversal. This local estimate leaves a separate problem of excluding all states outside the box.

## Check

Keep the sibling local result. Use standard-library Python 3.11 or later with assertions enabled.

~~~sh
(cd ../2026-12-19-local && python3 -B replay.py)
python3 -B basin.py
python3 -B larger.py
~~~

* [First bound](basin.py) with [prices](map.txt) and [log](basin.txt) checks radius 0.006 using 2,275 routing cells and 16 matrix tests.
* [Larger bound](larger.py) with [prices](map10.txt) and [log](larger.log) checks 2,215 routing cells and 32 matrix tests. Both calculations reuse [outward-rounded intervals](../2026-12-19-local/independent.py). The matrices were selected by numerical optimization of the quadratic upper bounds, then rounded and retested from scratch. No optimization claim about the matrices is needed.
* [Stress test](stress.py) with [log](stress.txt) separately integrates the matching maximum over all 32 corners and 1,024 scrambled Sobol points. Of these, 510 reverse the hot gap. Two quadrature orders agreed within $10^{-10}$. This numerical diagnostic needs NumPy and SciPy.

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B stress.py
~~~

Rebuild with **python3 -B paper.py** using Pandoc and pdfLaTeX. AI-assisted research for independent review. The main issue to check is the weighted integral when crossings exchange order.
