# A fixed device under the elastic heat cap

**19 December 2026 · Proposed computer-assisted guarantee with conditional local stability**

With fixed spectra and bias this design delivers **over 12% more net power** under the hot-heat budget of the best direct one-mode engine throughout a stated uncertainty set. Nothing here has been measured.

[Brief](brief.pdf) · [Equilibrium and passive realization](fixed.md) · [Local dynamics](stability.md) · [Elastic reference](../2026-12-19-matched-heat/matched.md)

At temperatures 2 and 1 with $k_B=h=1$, the direct maximum is 0.31634671 at heat input 1.52092507. At bias 1.552 the new design gives net power above 0.35436 and total heat below 1.52080. Each external lead has one mode, with two extra floating one-mode reservoirs. Compared with the [equal-heat design](../2026-12-19-matched-heat/README.md), this one allows lower heat input, floating states and no retuning.

The proof includes simultaneous 2% attenuation in four bands, three passive leaks, tightly limited residual spectral errors and specified loading and control costs. Both probe potentials are outside the lead range. A passive realization uses at most 288 distinct poles. Start with a six-pair spectral test. Check the error budgets and sensitivity to probe voltage before considering calorimetry or a pilot.

For each admissible fixed device small displacements from the certified equilibrium decay exponentially in a model with convex storage and no delays. The timescale depends on unknown storage data. Global attraction, feedback and manufacturing yield remain open.

## Checks

Keep the sibling matched-heat directory in place. Use Python 3.11 or newer with assertions enabled. The first two commands use the standard library, the last two use NumPy and SciPy.

~~~sh
python3 fixed_heat.py
python3 stability.py
OPENBLAS_NUM_THREADS=1 python3 replay_fixed.py
OPENBLAS_NUM_THREADS=1 python3 stress.py
~~~

The first two checks use rational intervals and include 32 positive elimination pivots. The cascade simulation uses two grids at eight leak corners. The stress test includes 128 corners and 128 trials with variable attenuation, seed 4482. It examines 2,176 Jacobians. AI-assisted research proposal.
