# Three holding times expose irreversibility

[One-page brief](brief.pdf) · [Paper](paper.pdf) · [Main theorem](clocks.md) · [Integer example](example.md)

**Proposed sharp theorem.** Take any finite irreducible continuous-time Markov chain. Leave the destination probabilities of every jump alone. The original chain violates detailed balance **if and only if** one can increase the mean waiting times in at most three states so that every transition probability crosses its new stationary value infinitely often at late times.

The same choice works for every nonconstant binary observation. Its stationary autocovariance changes sign infinitely often. Even the cross-covariances between any two such observations do so. The factors can all be integers and the chosen triple can include any one prescribed state.

| Number of states | Worst-case number of mean holding times that must increase |
|---|---|
| Two | Every irreducible chain is reversible |
| Three | [Two](example.md), allowing real multipliers |
| Four or more | [Three](all.md), even if the multipliers must be integers |

## How it works

1. [Eliminate the other states](clocks.md) to find a three-state trace with different forward and reverse cycle products. There is an explicit choice of holding times that maximizes the trace's frequency-to-damping ratio.
2. Slow these three states further by a common factor. The trace supplies a slow complex pair. A finite set of choices of relative proportions could hide it from some observations. Avoiding those proportions makes the result simultaneous. Check the projections onto sets that contain none of the slow states in Section 5.
3. A [four-state counterexample](two.md) with positive rates rules out two slowdowns as a universal guarantee. There is even a [variant starting with entirely real simple spectrum](real-entry.md) in which two slowdowns leave **every individual transition** eventually on one side of its limit.

This question arose from [diagonal storage scaling](../2026-12-20-detailed-balance/README.md). The theorem here concerns ordinary forward Markov dynamics. The stationary law changes. Each cycle's forward-to-reverse rate ratio and the statistics of the jump chain are preserved. See the [comparison with known affinity bounds](affinity.md), including Barato and Seifert and Ohga, Ito and Kolchinsky.

## What is observable

In the explicit four-state example, multiplying the mean waiting times by **7, 7, 3 and 1** produces the leading conjugate pair. The frequency-to-damping ratio is between 0.00643 and 0.00644. Its envelope shrinks by more than 400 orders of magnitude per period. This is an exact existence result. The existence of arbitrarily late crossings alone is a poor experimental criterion. A practical test needs an early detectable crossing, an error budget on the inferred stationary probability and enough independent observations to separate them. The proof leaves open how much coherence one can guarantee with a bounded range of holding times.

## Verification

Run here with Python 3.11+, Pandoc and pdfLaTeX.

~~~sh
python3 -B two_check.py | diff -u two_check.txt -
python3 -B three.py | diff -u three.txt -
python3 -B paper.py
pdflatex -halt-on-error brief.tex
~~~

The [first checker](two_check.py) verifies the determinant identities in the obstruction. The [second](three.py) checks 216 integer choices on the four-state example, proves visibility by an irreducible cubic, brackets the frequency and decay rate and tests the trace formula on 9,198 jump triples. See [first output](two_check.txt) and [second output](three.txt). The unrestricted theorems are analytic.

AI-assisted research draft for independent review. No priority or experimental claim.
