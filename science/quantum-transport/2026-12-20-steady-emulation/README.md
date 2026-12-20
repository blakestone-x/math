# Six channels suffice. Test eight first.

[One-page brief](Brief.pdf) · [Channel threshold and four-site filter](Channels.pdf) · [Steady emulation and resource limits](Steady.pdf) · [Project index](../README.md)

AI-assisted theoretical research for independent review. No fabrication, measurements, patent search, peer review or formal proof. The manuscripts use 19 December local time and the folder uses 20 December UTC.

## The main result

For an ideal thermoelectric engine with two floating probes and complete lead contacts, we can meet a joint power and efficiency target with exactly six internal channels. The proof rules out five at **every positive voltage**, even with an arbitrary filter. Each of the six channels can be a chain of just four coupled sites in the wide-band scattering model. There is a locally stable equilibrium even if each channel's center and scale independently miss their targets by up to 0.00025 in normalized energy. This certificate uses the standard library alone.

We chose the target from the earlier numerical exercise in this release. Power is at least 0.02 in units of the cold thermal energy squared divided by Planck's constant. At a hot-to-cold temperature ratio of two the conversion efficiency must reach 47.5%, or **95% of Carnot**. No comparison against all other thermoelectric architectures is implied.

**For a lab, start with eight channels.** At a 1 K cold bath the available electrical power is about 5.8 femtowatts. The eight-channel design covers 48.9 attowatts of additional bypass heat at unchanged electronic operating conditions. The corresponding conservative six-channel allowance is only 0.40 attowatts. These are sufficient allowances for different error boxes. Neither is a measured limit. The [proof and numerical enclosures](bridge/README.md) explain how to rerun the calculation. The [four-site realization](bridge/chain/README.md) includes a separate numerical study of site and coupling errors. Doubling the tested errors from ±0.001 and ±0.5% to ±0.002 and ±1% caused 51 of 512 corners to fail.

## Where there may be practical value

Start with a blind test on recorded mean current traces. A [waveform test](modulation.md) can reject some heat claims that appear possible from average power alone. Its [finite-record variant](finite_record.md) charges a conservative initial storage allowance. In the supplied synthetic cycle, power alone ranges from 0.42586 to 0.43014. Including the required cost of modulation lifts the lower test statistic to 0.4323625, above the certified conditional ceiling 0.43162296414. This rules out the stated combination of assumptions, current readings and heat cap. It does not locate a faulty sensor.

Before a pilot, freeze independent uncertainty intervals for the underlying time-varying mean rates, temperature ratio, voltage, contact counts and initial inventories. Keep a held-out calorimeter record. Include positive controls, adversarial heat labels and traces with detector noise alone. Measure false exclusions first. An inconclusive test cannot certify efficiency. The constants depend on the [earlier reciprocal support analysis](../2026-12-19-support/README.md). This release rechecks the new slope inequalities against both archived price tables. It does not repeat the full earlier computer-assisted proof.

## What oscillation can buy

| Question | Proposed answer and scope |
|---|---|
| Can a cycle beat every steady setting of one device? | [Earlier work](../2026-12-20-free-voltage/README.md) gives a separation at fixed scattering. |
| Can it beat every steady redesign? | [Stable emulation](stable.md) puts the mean hot current pair in the interior of the stable steady region for reciprocal devices and compact invariant motion with positive mass off equilibrium. A new steady design can increase power at identical heat and voltage. It can require arbitrarily many probes and high filter order. |
| Can motion improve how the loss scales with probe and channel counts? | [Resource proof](resources.md) extends the [stationary rates](../2026-12-19-resource-rates/resources.md) to compact invariant averages. The key is to test the conservation law with gradients of functions of stored inventories. The exponent is unchanged. A finite-budget improvement remains possible. |
| What if scattering is directional? | [Directional realization](directional.md) gives a stable steady representative of mean currents and a separate power identity. [Finite-heat cut bound](cut/README.md) also covers global trajectories with growing stored energy. |
| How expensive is the general stability construction? | [Six-probe diagnostic](demo/README.md) illustrates a tradeoff between mode count and decay. The small construction above solves one specific benchmark independently of this general proof. |

## Replay

From this directory with Python 3 and assertions enabled, run

```sh
python3 -B verify.py --bridge
python3 -B verify.py
python3 -B screen.py synthetic.csv --voltage 2.14 --matched
python3 -B finite_record.py cold_bins.csv cold_initial.csv --voltage 2.14 --matched --cold
```

The full replay expects the sibling support folder from this repository. The two floating-point diagnostics used mpmath 1.3.0, NumPy 2.3.5 and SciPy 1.17.0. They test residuals and print results for inspection. The other checks compare deterministic output with the included transcripts. The code does not prove the general analytic arguments. To rebuild the two long papers, run [build.py](build.py) from a separate build folder with Pandoc and pdfLaTeX including Latin Modern. Run [brief.py](brief.py) with ReportLab to rebuild the short PDF.

**Next experiment.** Measure the transmission spectrum and the heat floor independently. Then test a smaller chain under bounded independent hopping errors, probe heat loss and scattering delay. For the theory, compare the best stable oscillator against the best stable equilibrium after allowing both to redesign their filters at identical mode budgets.
