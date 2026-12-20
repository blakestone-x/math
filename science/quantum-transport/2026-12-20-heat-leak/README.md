# What changes when we control where the heat goes?

[Two-page brief](Brief.pdf) · [New design and optimum](Heat-Paths.pdf) · [Limits of the original design](Leakage-Limits.pdf) · [Offline checker](meter.md) · [Project index](../README.md)

These are AI-assisted drafts for independent review. The calculations are conditional on specific transport models. The experimental replays use published measurements of other devices. None measures the proposed engine. This checkpoint started from e40a5c59d2c847e95f2ed76875dede558a288cd9. The papers use 19 December local time and the directory uses 20 December UTC.

## Main result

A two-probe electronic heat engine with complete lead contacts needs at least six internal electronic channels for our [original benchmark](../2026-12-20-steady-emulation/bridge/README.md). Give each floating probe a passive heat link to the reservoir on its own side, count all the hot heat and the minimum falls to **four**. The extra thermal conductance is a real resource. The target is power at least 0.02 in units of the squared cold thermal energy divided by Planck's constant, with at least 47.5% conversion efficiency between 2 K and 1 K. This is 95% of Carnot.

| Eight internal channels, 2 K hot and 1 K cold | Original electronic contacts | With local thermal contacts |
|---|---:|---:|
| Sufficient leakage allowance for a particular smooth filter design | 48.9 aW | 172.6 aW |
| Ideal steady supremum over voltage and filters, direct leakage | 81.2 aW | 207.2 aW |

The ideal ceilings differ by a factor of about **2.55**. The finite designs have different error budgets. The new eight-channel proof permits independent errors on all 72 modeled parameters. The sufficient linear local conductance is over 330,000 times the direct conductance that consumes the leak allowance. The earlier design's best possible direct heat tolerance is below the new finite design's certified allowance.

| Result | Evidence |
|---|---|
| [Split-bath optimum](theorem.md) | A support inequality, a unique global maximum and a sharp power-constrained formula for every channel count. The high-count limit grows as the square of the natural logarithm when thermal conductance can grow without limit. [Integer checks](frontier.txt) bracket the active constraint. |
| [Four-site filters and perturbations](construction.md) | Independent site and coupling errors, leakage into the probes, self-consistent balances and local stability. [Integer enclosures](filters.txt) cover whole parameter boxes. |
| [Baseline comparison](thermalbound/README.md) | All-voltage leakage enclosures at 6, 8, 12 and 16 channels for direct and interprobe heat. The original architecture has a finite asymptotic ceiling. |
| [Wrong-side heat stress test](cooling/README.md) | Separate floating-point calculations with a fifth-power phonon model. A common cold substrate consumes power in these examples. The assumed copper law at 1–2 K is an extrapolation. |
| [SI input audit](meter.md) | A steady two-probe screen for conservative interval inputs. In a synthetic case that passes a reversible test the heat report excludes up to eight channels. The ninth gives an inconclusive outcome. |

**Hardware decision.** Before a complete build, measure the local thermal conductances, the direct bypass and the two opposite-side paths independently. Resolve background heat at the scale required by the array. Obtain transmission and relaxation measurements with probes attached. The model assumes static scattering, instantaneous feedback, complete lead swaps, two equilibrium Fermi probes, and known channel counts. Delays, unmodeled energy sources, active correction and additional electronic paths can invalidate the comparisons.

## Calibration checks on other devices

* [DC prediction on withheld measurements](conductance/README.md). With the same number of fitted coefficients, adding phase reduced mean absolute error by 39.25% on 110 withheld sweeps from one molecular junction. Gain errors of 10% triggered only two of five test blocks. This is a retrospective study with correlated sweeps. The Hsu–Gehring [4TU archive](https://doi.org/10.4121/13264931.v2) and derived examples are for **noncommercial research only** under [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/). See the study for attribution and changes. No raw sweeps are bundled.
* [Independent heat and power summaries](measured/README.md). Reproduce two reported thermal endpoint estimates from a published table and test a common gain with separate field offsets. A separate four-load exercise uses approximate visual readings. The two-terminal screen there has different physical assumptions from the new bridge screen. Do not apply its electronic-only ceiling to additional heat ports.

The strongest application to test next is disagreement between independently measured channels. Freeze the transform and compare it on independently cleared second-device measurements with known polarity, gain and phase changes. For a direct test of time-varying heat bounds, obtain simultaneous independent heat and mean-current records with a known mode count and initial-state budget. The public gate sweeps have no such time axis. No external submission or laboratory contact was made.

## Replay

Python 3.11+ with assertions. The core run uses only the standard library. The complete run also uses SciPy and NumPy and requires the unchanged external [4TU v2 archive](https://data.4tu.nl/ndownloader/items/ac871c39-3fa4-4e9d-a710-616d98595903/versions/2). The measured file digest is checked.

```sh
python3 -B verify.py
python3 -B verify.py --stress --archive /path/to/archive.zip
python3 -B meter.py limits.json
```

Each core replay checks the saved text. The optional thermal stress study runs numeric assertions and prints diagnostics. Mathematical arguments require review independently of the scripts. To rebuild the papers run [build.py](build.py) from a separate work directory with Pandoc, pdfLaTeX and Latin Modern. Use [brief.py](brief.py) with ReportLab for the short PDF.
