# One prescribed resonance preserves all current ratios

**19 December 2026 · Proposed sharp realization and conversion theorems**

[Brief](brief.pdf) · [Combined paper](paper.pdf) · [Realization](one.md) · [Directional sorting](directional-prescribed.md) · [Reciprocal conversion](dilution.md)

Choose the temperature, chemical potential and number of channels of each terminal. Also choose **one arbitrary resonance** in the lower half complex energy plane. We propose that a rational lossless filter using only repetitions of this resonance can reproduce any attainable vector of particle and energy currents multiplied by any common factor strictly between zero and one. It keeps every state and every mode count fixed. It preserves all floating balances and any defined efficiency exactly. Thus with only an upper heat budget it preserves the power supremum.

| Original model | Target model | Guaranteed common scale | Sharp worst-case degree and peak delay as $\epsilon\to0$ |
|---|---|---|---|
| Reciprocal | Symmetric amplitudes | $1-\epsilon$ | Order $1/\epsilon$ |
| Directional | Directional | $1-\epsilon$ | Order $1/\sqrt{\epsilon}$ |
| Directional | Symmetric amplitudes, $r\ge3$ states | $1/(r-1)$ | Bounded for each fixed input at this scale |

Here $r$ counts distinct pairs of temperature and chemical potential. For the last row no larger factor works across all data with that many states, although every fixed input permits an improvement. With two distinct states the supremum is one, and exact factor one can fail. The statements concern the full real energy line. A repeated pole may have high order. No small fabrication tolerance, fixed bandwidth or finite settling time is guaranteed.

## Why the results differ

* In the reciprocal problem an incompatible change of two swaps forces a region of lost reward during any smooth transition. Three terminals already exhibit this obstruction.
* In a directional circuit the input occupations and output prices can be sorted separately. Each comparison can change continuously near a tie at an integrated cost quadratic in its width. A topological argument restores all target moments.
* Every directional permutation can be converted by pairing sources and sinks separately at each occupation level. A sharp formula in [Section 3 of the conversion proof](dilution.md) accounts for gaps and repeated levels. The worst case uses a hierarchy of chemical potentials at one temperature.

The proof develops [Blake Stone’s current projection problem](../2026-12-19-current-projection/README.md) and the [fixed-location synthesis](../2026-12-19-locations/README.md). Exact positive heat is a separate constraint. Section 5 of [the realization proof](one.md) gives a sufficient interior condition and a counterexample at the maximum of the heat functional. The common conversion factor concerns all currents. The price paid for reciprocity in a particular heat engine may be smaller.

## Reproduction and limits

Run with Python 3.11 or later and assertions enabled. The test needs only the standard library.

~~~sh
python3 -B check-dilution.py
~~~

The [checker](check-dilution.py) verifies divergences, row capacities, matching costs, swap prices and a geometric limiting family with exact fractions. The [log](check-dilution.txt) records 27,750 flow cases and 16,318 dual witnesses. It includes all permutations of two through six modes for all ordered tie patterns. This finite check addresses the conversion calculation only.

Use **python3 paper.py** with Pandoc and pdfLaTeX to rebuild the paper. Compile [brief.tex](brief.tex) with pdfLaTeX. Independent review should target boundary faces of the moment body, continuity at simultaneous ties and the spectral factorization. The minimum degree for a given physical engine is open. AI-assisted research for independent review.
