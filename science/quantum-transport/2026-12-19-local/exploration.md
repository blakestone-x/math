# Search record and independent checks

The [two interval checks](README.md) read only the saved root and price matrix. All search scores in this record are exploratory.

## Free-state multi-start search

The search used the pointwise maximum over all ten swap patterns for each state and multiplier, so no pairing or band topology was imposed. [broad.py](search/broad.py) and [cells.cpp](search/cells.cpp) use rescaled state coordinates $(v,a,4b,d,4e)$ and prices $(A,4B,C,4D,4\lambda)$. Eight scrambled Sobol strata, 4,096 points each, cover several regimes. The broadest includes $v\in[.12,6.12]$, inverse temperatures $b,e\in[\exp(-4),\exp(4)]$ and probe chemical potentials in $[-6,8]$. Other strata include one out-of-range temperature, both within range, reversed occupation crossings and narrower samplings near the nominal winner. The inner problem minimizes an approximate convex price bound using L-BFGS-B. The mesh merges four shifted sinh grids centered on the Fermi profiles. On each cell the evaluation integrates the maximum of the ten linear interpolants. The outer gradient treats the mesh as fixed at each evaluation.

A total of 27,129 of the 32,768 inner solves reported success. The sole raw score above 0.37038 was a failed solve with residual norm above one. Both probes were colder than the cold lead and both intercepts were above $v$. For each such probe $i$, the replacement price

$$
p_i=2v(\beta_i-1/2)\left(1+\frac{\beta_i-1}{\alpha_i-v}x\right)
$$

with $\lambda=0$ makes both external contacts nonpaying. Its crossings with $p_H=v$ and $p_C=0$ coincide with the respective occupation crossings. Re-evaluation at these prices gave a score below 0.026 for the outlier.

There were 72 local runs from high-ranked and sampled starts in the strata, with 59 reported successes at the last outer stage. The final meshes detected 19 different sequences of winning nodal patterns. Of the 72 runs, 37 returned to the sequence $727173837$ (contact pair, $AC$, contact pair, $HB$, contact pair, $HC$, $HC+BA$, $HC$, contact pair). Their highest approximate score was 0.37037958. The largest final score among the other sequences was 0.34435185. Numerical ties and near-degeneracies can affect these labels. None of the search scores certifies feasibility, gives a rigorous bound, or excludes other maxima.

The recorded search includes the [eight stratum summaries](search/record/broad.log), [top local results](search/record/local.log), [72 final rows](search/record/broad-local.csv) and [summary](search/record/summary.log). Each CSV row gives the score, five rescaled state variables, five rescaled prices, norm of the first four price derivatives, norm of the state gradient, outer solver status and route string. For the route digits, zero denotes reflection, 1 through 6 denote $HB,AC,HC,BA,HA,BC$, and 7 through 9 denote $HB+AC,HC+BA,HA+BC$. These are nodal pattern codes. Narrow intervals may be missed.

## Root and price matrix

The independent smooth calculation uses the return pairing with both cut variables explicit. [saddle.py](search/saddle.py) solves approximate first-order and balance equations with SciPy. [refine.py](search/refine.py) refines this solution with mpmath. [sensitivity.py](search/sensitivity.py) forms a numerical Hessian after eliminating the cuts. [tune.py](search/tune.py) searches for a small affine price response matrix by penalizing positive eigenvalues of the restricted Hessian plus 0.08 times the identity, then rounding the matrix to four decimal places. The resulting [approximate stationary point](search/record/stationary.txt) and [high-precision solution](search/record/refine.log) are recorded. The search replay writes candidate inputs in a temporary directory and compares them to the originals. Neither interval verifier calls the search code.

Separately, `python3 -B crosscheck.py` uses 72-digit mpmath. Direct quadrature at the rounded coordinates gave $P\approx0.37038077406153094271307413562$, $Q\approx1.5209250684554342820564558289$ and maximum constraint residual below $1.3\cdot10^{-34}$. Central differences of a direct polylogarithm formula agreed with the analytic Hessian at the center to within $7.4\cdot10^{-26}$ on all 78 independent entries.


## Replay of the exploration

From the release folder run either command below. The first repeats the smooth stationary solve and the price fit. The second includes those steps, compiles the C++ evaluator in a temporary directory and also reruns the Sobol search and all 72 local starts.

~~~sh
python3 -B search/replay_search.py
python3 -B search/replay_search.py --broad
~~~

The [replay log](search/record/replay.log) was generated with Python 3.12.14, NumPy 2.3.5, SciPy 1.17.0, mpmath 1.3.0 and g++ 14.2.0 on Linux. It reproduces both certificate inputs, the search summary and all local CSV rows. The raw initial array and compiled library are regenerated temporarily. Solver versions or hardware can change the exploration. The script reports discrepancies separately from errors that prevent it from running.
