# Two simple poles or a single repeated location

[Plain-language brief](brief.pdf) · [Editable source](brief.tex)

The [paper](paper.md) and [PDF](paper.pdf) compare passive reciprocal four-ports with two unit-mode floating Fermi probes under the direct elastic engine's heat cap. These are mathematical designs.

* **Two distinct simple matrix poles, determinant degree four.** The [input](pair.json) guarantees over 1.07% more net power even with the specified simultaneous deviations, leaks and costs. The [three-pole design](../2026-12-19-three-poles/paper.md) guarantees over 5% under the same assumptions.
* **One pole location, determinant degree five.** Repeating the same first-order all-pass factor gives over 1.60% more power in the ideal model. A [sixth-order example](extra.json) exceeds 2.95%. These have higher-order matrix poles. The unrestricted case of a single simple matrix pole is open.

From this folder in the repository, use Python 3.10 or later with assertions enabled.

```sh
python3 -B pair.py
python3 -B certify.py
```

The two proof scripts need only the standard library. The first reuses the sibling three-poles and matched-heat certificates. For a separate copy, set `TRANSPORT_ROOT` to the absolute path of their parent directory. The second is standalone and checks the three repeated-location inputs [five](five.json), [design](design.json) and [extra](extra.json). The displayed decimals in [pair.txt](pair.txt) and [certify.txt](certify.txt) are diagnostics. All pass/fail inequalities use rational arithmetic.

An optional numerical check uses NumPy and SciPy.

```sh
OPENBLAS_NUM_THREADS=1 python3 -B numerical.py
```

It solves the balances in physical chemical potentials and temperatures and tests 264 cases of the two-pole design. [Sample output](numerical.txt) is provided. The proof covers the continuous uncertainty sets.
