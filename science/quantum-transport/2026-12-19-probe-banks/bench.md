---
title: "A two-output rejection test for unequal probe mixing"
date: "19 December 2026"
geometry: margin=0.93in
fontsize: 11pt
---

A measurement of total power into a bank can completely miss a mixer
fault. Drive H and compare just two outputs, B1 and B2, using the same
source normalization and frequency weighting. On the illustrative
RF scale below, use a 100 kHz wide band centered at 4.914658 GHz
for rows P and W, or 4.640168 GHz for M. A calibrated absolute
power-fraction error bound of 0.001 suffices to reject the deliberate
fault below.

This is a necessary-condition test of the [routing guarantee](robust.md).
A rejection rules out its error model. An inconclusive result
leaves the rest of the device untested. All examples are synthetic.

# 1. Decision rule

Terminate unused ports in matched loads. Calibrate both receive
paths with the same through source and check crosstalk with isolated
ports. Use linear received power divided by incident H power,
including absolute normalization. A second measurement with the paths
interchanged helps distinguish calibration errors from an imbalance
in the network. For sequential measurements bound changes of the source,
filter and receiver as part of the simultaneous uncertainty.

Let $y_1,y_2$ be the readings with a simultaneous absolute error
bound $\delta$ for each. Write $r=2\sqrt m\eta+m\eta^2$ for the
bright-coordinate uncertainty, $D_0$ for the allowed suppression,
and $\epsilon$ for the extra-path tolerance. Reject when
$$
 (\max(y_1,y_2)-\delta-\epsilon)(1-r)(1-D_0)
 >
 (\min(y_1,y_2)+\delta+\epsilon)(1+r).
$$
First check that both measurement intervals intersect $[0,1]$.
If several pairs are tested, use an error bound valid jointly for
all reported exclusions.

Indeed before suppression and extra paths the two outputs are
$s' |h_{Bi}|^2$, where $s'$ is the same possibly disturbed
transmission for both. Let $S$ be its mean under any common
nonnegative frequency weighting of total mass one. Each actual
band power is between
$(1-D_0)(1-r)S/m-\epsilon$ and $(1+r)S/m+\epsilon$.
Eliminating $S$ gives the test. This also covers stationary
averages. The raw sum over the entire B group before secondary
errors is exactly $s'$ for **any** orthogonal mixer, even one
far outside the model.

For row W, readings 0.173 and 0.160 reject the guarantee at the stated
uncertainty. Readings 0.169 and 0.164 are inconclusive. Run the
[standard-library screen](screen.py) with the row, two powers and
their common absolute error bound.

~~~sh
python3 -B screen.py W 0.173 0.160 0.001
python3 -B screen.py W 0.169 0.164 0.001
python3 -B screen.py demo
~~~

# 2. A deliberate fault that escapes the aggregate reading

Use the nominal full circuit with a single 0.02 radian rotation
of the physical rows B1 and B2 in the mixer. This is outside the
certified mixer tolerance. The two powers are
$s(1\pm\sin(0.04))/m$, with their sum unchanged. The whole
scattering matrix remains reciprocal, lossless and passive.

For the frequency convention $f=5\,\mathrm{GHz}+100\,\mathrm{MHz}\cdot x$,
the test center corresponds to a root $x_0$ of $B_s$ where $s=1$.
With $d=0.0005$, throughout the stated band
$$
 s\ge\frac{a^2}{a^2+b^2},\qquad
 a=g_s\prod_j(|x_0-z_j|-d),\qquad
 b=\prod_j(|x_0-p_j|+d).
$$
The checker verifies every factor in $a$ positive and this fraction
above 0.999. It uses $\sin(0.04)>0.04-0.04^3/6$ and shifts both
readings in the unfavorable direction by the full error allowance.
Even after charging the allowance again for the decision rule, the
test rejects in all three rows. See [the exact checks](screen.log).
A device can still deliver useful power after failing this test.
The test addresses eligibility for one particular guarantee.

# 3. RF targets

The [pole table](features.csv) lists nominal centers, half-widths,
the scalar eigenchannel in each filter and the permitted drift in
each coordinate, rounded for display. Only the $u$ filter is copied
over several dark channels. The $s$ filter is used in both directions
of one matched stage. In P and W the filter polynomials are identical.
The operating biases and tolerances differ.

| Row | Ports | Narrowest half-width | Allowed shift on this pole |
|:---|---:|---:|---:|
| P | 14 | 1.0380 MHz | 207.6 Hz |
| W | 14 | 1.0380 MHz | 519.0 Hz |
| M | 8 | 15.6097 MHz | 12.49 kHz |

These small shifts can require fitting individual branches, tight
temperature control and separate reference standards. A sampled
system sweep cannot establish the specified pole tolerances by
itself. Center and half-width errors in the proof are relative to
the exact nominal roots. Account for table rounding and instrument
uncertainty.

Using Python with NumPy, generate simulated Touchstone files and
the pole table in a fresh directory. The optional reader uses
scikit-rf 2.3.0.

~~~sh
python3 -B targets.py /tmp/probe-bank-targets
python3 -B readback.py /tmp/probe-bank-targets
~~~

Each file uses a 50-ohm reference, real and imaginary parts,
conjugation to the positive time-exponential convention, and
port order H, all A probes, all B probes, C. The [readback](targets.log)
checks separate probability formulas, unitarity and reciprocity.
The frequency span is 3.4 to 6.6 GHz. The P and W files have 927
samples each, and M has 648. No interpolation guarantee is made.
The illustrative mapping describes a complex band response. A
broadband real physical network must also satisfy the appropriate
negative-frequency symmetry.

The model treats suppressed probability as returned to the input.
A measurement of missing power or insertion loss does not justify
that assumption. An electronic conversion test must also measure
the heat budget, probe equilibria, leakage and power delivered after
all external costs. A microwave sweep cannot validate the assumed
dynamical capacity law or establish the predicted transport gain.
