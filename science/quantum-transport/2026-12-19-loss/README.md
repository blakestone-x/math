# Three resonances with simultaneous loss and leakage

**19 December 2026 · Proposed computer-assisted bounds, counterexample and RF exclusion test**

[Brief](brief.pdf) · [Paper](paper.pdf) · [Editable proof](loss.md) · [Break-even calculation](break_even.md) · [Band test](bench.md) · [Inputs](loss.json)

A nominal reciprocal three-resonance network can beat the best one-channel elastic engine by **over 1.18% net** in a simultaneous error model. At temperatures 2 and 1, row 1 uses bias 1.546, delivers above 0.32008 and draws below 1.51831 including the specified loads. The direct benchmark gives 0.31634671137 at the shared heat cap 1.52092506846. Both leads have one mode. The four-port adds two floating reservoirs, with one mode each. The three distinct nominal poles count six with determinant multiplicity.

This trades some of the [earlier designs' gain](../2026-12-19-three-poles/README.md) for extra tolerances. Row 1 admits 2% suppression, 0.5% of half-width shifts on both pole coordinates, imperfect mixers, phase noise, three heat leaks, and a 0.001 absolute error per pair before suppression. This last tolerance is 100 times the earlier allowance. Additional paths able to use reflected probability enlarge the error class. Under that model row 8 retains over 0.19% at 2% suppression with tighter fabrication and phase bounds. Moving an identical admissible perturbation across the attenuation stage alone cannot explain the failure below.

### How the comparator can reverse the answer

An [explicit perturbed row 0](adverse.json) in the enlarged error class delivers 0.3162047071 at heat 1.4732673616. At the original heat cap it loses to the direct maximum. At its own heat, the direct maximum is about 0.3159034471. The four-port then wins before charges but loses if a 0.1% electrical cost is applied to its power. The [quick bound](tighter.md) and [refined certificate](break_even.md) use a heat price to control every direct bias. At zero added heat and zero fixed charge the allowable fractional cost is about 0.095274%.

### Cheapest rejection test

For row 0, on the [illustrative RF scale](bench.md), drive H and sum the normalized powers at A and C. Above **0.001985** around 4.2827 GHz, reject that guarantee if the absolute error is at most 0.0004 and the stated frequency weighting holds. The adverse example necessarily fails. Passing this test cannot certify the gain. All spectra here are simulated. Verify routing and loss before spending on conversion hardware. This test could help a four-port prototype team rule out an unsuitable loss model early.

### Reproduce from this directory

Use Python 3.11+ with assertions enabled and both sibling folders in place. The first six checks use only the standard library. The refined quadrature and separate digamma evaluation agree to the displayed precision. The latter requires mpmath. The search, replay and simulated Touchstone export require NumPy and SciPy. The independent RF reader adds scikit-rf.

~~~sh
python3 -B loss_check.py
python3 -B adverse.py
python3 -B tighter.py
python3 -B break_even.py
python3 -B screen.py .002 .0004
python3 -B screen.py .0019 .0004
python3 -B digamma.py .
python3 -B loss_replay.py
python3 -B search_loss.py
python3 -B targets.py targets
python3 -B read_targets.py targets
~~~

Use a fresh target directory for the exporter. Rebuild the paper with **python3 -B paper.py** using Pandoc and pdfLaTeX. The checks cover the stated static scattering and equilibrium model. Physical dissipation, dynamic sidebands, finite equilibration times and actual fabrication remain open. No experimental validation, optimality or commercial readiness is claimed.
