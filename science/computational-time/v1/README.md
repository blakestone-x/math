# Computational depth and time

Working paper and reproducibility archive, 19 December 2026. All numerical experiments use synthetic data. Six parallel Astra 6.3 investigations contributed the program appendices. The main paper and three supplements integrate and extend the arguments. No independent peer review, formal proof verification or publication priority is claimed.

## Where to start

Open [the illustrated paper](Depth-and-time.pdf). Its twelve pages state the main results, assumptions and physical limitations. The [text version](Depth-and-time.md) has figure placeholders. The supplementary proofs and the six programs use local equation and theorem numbering. Links to the literature appear in the respective files.

| Paper | Main issue | Detailed source |
|---|---|---|
| pp. 2–4 | Which repeated dependency patterns yield the same calibrated duration? | [Main proof](Depth-and-time.md) |
| pp. 5–6 | The sharp power in a four-event inequality | [Main proof](Depth-and-time.md) |
| p. 7 | Failure even on a positive fraction of macroscopic pairs, an obstruction using rare short intervals, and a continuum proof for curved targets | [Obstructions](obstructions.md) |
| p. 8 | Lower and upper bounds for the best factor when every comparable pair is tested | [Nested intervals](hinge.md) |
| p. 9 | Sampling and testing four marked events | [Trial generator](quad.cpp) and [summary](quad_summary.py) |
| p. 10 | Agreement of two traveling pulse counters, including the general packing criterion | [Carried clocks](carried.md) |

### Six research programs

| Program | Argument | Executable check | Data |
|---|---|---|---|
| 1. Logical clocks | [Limits of a single timestamp based on a causal past](foundations.md) | [Rooted orders and forks](foundations_check.py) | Prints counts |
| 2. Relativity | [Conditions selecting two random rankings and an instability example](relativity.md) | [Ranking checks](relativity_check.py) | [Planted chains](relativity.csv) |
| 3. Gravity | [How density, geometry and step costs affect inference](gravity.md) | [Weighted chains](gravity.py) | [Probe averages](gravity.csv) |
| 4. Prediction | [Recovering an iteration count from a reversible map](irreducibility.md) | [Arithmetic checks](irreducibility_checks.py) | Prints checks |
| 5. Quantum clocks | [When a depth register determines the available operation](quantumclocks.md) | [Gate assignments and state discrimination](quantumclocks.py) | Prints checks |
| 6. Falsification | [Testing passage through mandatory checkpoints](falsification.md) | [Joint simulations](falsification.py) | [Paired summaries](falsification.csv) |

## Reproduce

Extract the archive, open the directory containing this file and use a Python interpreter with assertions enabled. The quick suite uses the standard library. The full suite also uses NumPy and a C++17 compiler. The reference run used Python 3.12.16, NumPy 2.3.5 and GCC 14.2.0 on Linux. Set CXX to an alternate compiler executable if needed. Seeds and trial counts are in the programs. No network service or input download is required once the dependencies are installed.

```sh
python3 verify.py --quick
python3 verify.py
```

The first command checks the supplied trial table and reconstructs its summary, reruns the smaller programs and tests the three proof supplements. The second additionally compiles the four-event experiment in a temporary directory and regenerates the larger simulation tables. It runs up to three background jobs and can take several minutes. The verifier compares CSV lines after normalizing line endings. Differences in versions and floating point behavior may change rounded fields. No reference file is overwritten. On systems with GNU coreutils, verify the archive contents with `sha256sum -c SHA256SUMS`.

The principal experiment can also be run separately.

```sh
g++ -O3 -std=c++17 -Wall -Wextra -pedantic quad.cpp -o quad
./quad > rerun.csv
cmp quad.csv rerun.csv
python3 quad_summary.py
```

### Reading the evidence

- [quad.csv](quad.csv) contains all 896 independent simulation trials for the selected four-event comparison. For each of two and three rankings, there are 240, 120, 64 and 24 trials at 1,024, 8,192, 65,536 and 262,144 background events. The four markers are added to every trial. Each row records four heights in links and the signed numerator minus denominator for the squared ratio. The code checks the optimized longest-chain algorithms against a quadratic method on another 7,000 small intervals. The markers are imposed using the latent rankings. After selection, the statistic itself uses only comparisons.
- [quad_summary.csv](quad_summary.csv) reports means, Monte Carlo standard errors, counts strictly above one, ranges and theoretical limits. The limits are for this choice of markers, not a search over all quadruples. A value above one rules out an exact Minkowski fit for that sample. Even a model with a Minkowski continuum can have violations in finite samples.
- [supplement_checks.py](supplement_checks.py) tests 13,000 deterministic placements in nested boxes, 144 marker configurations including 16 finite order obstructions, 124,992 route comparisons and every one of 4,096 input fields for two successive diamonds. These finite calculations check constructions. They do not certify asymptotic statements.
- The other CSVs are aggregated diagnostics. Their scripts regenerate the individual random samples. Three checkpoint protocols share each unmarked background order. A forced optimizer and its comparator share the same augmented sample for a given protocol.
- Some proofs assume an order with latent product structure. Others apply to arbitrary finite dependency orders. The two assumptions are distinguished in the text. The same records can be interpreted as a static history or as the output of execution when both give the same observable law. No experiment in this archive distinguishes such interpretations or demonstrates that nature uses any of these models.
