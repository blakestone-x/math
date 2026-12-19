# Calibration protocol, 19 December 2026

## Decision before numerical design

Measure scalar through power of a nominal reciprocal degree-two filter after
the frequency axis is normalized. Seek to distinguish a tolerable high-energy
tail from a harmful one under a predeclared engineering budget. A release here
means permission to continue to full thermal and probe tests. It cannot certify
thermal power, a temperature, or commercial suitability.

1. Determine the minimum number of exact power measurements in the unrestricted
   passive two-pole model. Test whether the same bound holds for thermally
   broadened conductance at an independently known temperature. Try to break
   the result with adaptive sampling, temperature ambiguity or an explicit pair.
2. At finite precision, bound the floor and quadratic numerator coefficient of the
   monic quartic representation under a specified noise envelope, then compare
   a preoptimized symmetric 9-point plan and an equally spaced 9-point plan at
   the same per-point noise budget. Fit 0 and four pairs chosen from ±(0.25, 0.5,
   0.75, 1, 1.25, 1.5, 2, 3, 5, 8, 12, 20, 35, 60, 100). Optimize the largest
   error radius divided by its tolerance at the nominal filter. Freeze the design
   before generating synthetic out-of-sample measurements. Preserve generator
   seed, tolerance, prior and test counts. Count false release and false reject
   separately from abstention, record number of analyzer points and repeats.
3. Test at the specified noise model and include failures when the calibration
   envelope is breached. A single wrong definitive answer inside the bounded
   model falsifies the proposed enclosure. No analyst time estimate may be based
   on CPU time. No processing of measurements or external outreach.

## Frozen inputs

Use an engineering budget p ≤ 5e-8 and |q| ≤ 4e-4, roughly |e| ≤ .01 when
the only shape defect is small linewidth mismatch and the RF spectrum is
normalized. These are screening thresholds, not conversion thresholds.
Each channel has absolute bounded error 5e-10 + 0.001 W. Use equal-spaced
points from -4 to 4 for the local baseline and -100 to 100 for a wide
baseline. Test 10000 trials with PCG64 seed 20261219 and zero repeats.
Independently draw location shift in [-.01,.01], scale in [.99,1.01],
linewidth mismatch e in [-.02,.02], phase leakage p in [0,1e-7], shared
relative gain error ±.0005, affine relative drift ±.00025 over the sweep,
independent relative error ±.00025 and independent absolute error ±5e-10
per point, all uniform. Use the increasing frequency sweep. Stress with an
unmodeled additive +4e-8 bias. Compare a second unmodeled -4e-8 bias. Assess
false release and abstention. The desired valid-model error rate is zero,
with target abstention below 10%. Do not retune after the holdout.

## Separate recovery test after seeing the offset stress

The negative offset in the first experiment led to false acceptances. Keep
all frequencies, decisions and tolerances unchanged. For 10000 new trials
with PCG64 seed 20261220 use the same generator as above. At the end draw
a per-device shared offset uniform in ±4e-8 and one additional reading at a
known zero of the instrument input (a dark reference) with independent uniform
absolute error ±5e-10 and the same shared offset. Subtract the dark reading.
Use an absolute bound of 1e-9 and unchanged relative bound after correction.
Compare paired uncorrected traces. Require zero incorrect corrected decisions
and below 10% abstention on these synthetic conditions. No further tuning.
