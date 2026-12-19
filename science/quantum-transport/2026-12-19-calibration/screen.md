# Nine direct power readings and one dark reference

**Scope.** A synthetic holdout and an arithmetic check of a specified tail screen for a degree-two through amplitude. This test uses normalized direct RF power readings on a fixed axis. It does not deconvolve thermal data or measure conversion. The binary comparison of thermally broadened electronic spectra appears separately in the [paper](theorem.md).

## Decision and budgets

Proceed to fuller testing if the high-frequency floor $p$ is at most $5\times10^{-8}$ and the absolute quadratic numerator coefficient $|q|$ is at most $4\times10^{-4}$, in a real quartic power ratio with monic denominator. Reject if every compatible coefficient vector violates a limit. Abstain when the uncertainty enclosure permits both decisions, on detected inconsistency, or if the enclosure calculation cannot be validated. These are engineering screens only. At a fixed nonzero floor the limiting near-Carnot advantage is already lost.

For the synthetic devices put $a=\sqrt{2/3}$, $b=1/\sqrt3$, $z=(x-d)/s$, and

$$
 W(x)=p+(1-2p)
 \frac{4(ez+ab)^2}{[(z-a)^2+(b+e)^2][(z+a)^2+(b-e)^2]}.
$$

This is the two-pole response with opposite linewidth perturbations $\pm e$ and a symmetric leakage admixture. It remains a power in $[0,1]$ as follows by taking half the difference of the two unit-modulus responses $(z\mp a-i(b\pm e))/(z\mp a+i(b\pm e))$ and squaring its modulus. The monic representation gives

$$
 q=4(1-2p)e^2s^2+p[(-2/3+2e^2)s^2+6d^2].
$$

Thus the chosen $q$ limit corresponds to roughly $|e|\le0.01$ at nominal scale and small floor. This interpretation needs the displayed model. The enclosure itself requires only a monic quartic denominator without real zeros and a numerator of degree at most four. When the ratio has a lower-degree realization the coefficients can be nonunique. The test encloses every compatible monic representation it can certify.

### Design chosen before the trial

The [specification](PLAN.md) fixes the grid and the noise law. Search the 1,365 choices of four positive offsets, using the center and both signs of each. Minimize the larger nominal enclosure radius relative to its threshold, evaluated at $d=e=p=0$, $s=1$. The binary64 search selected **0, ±1, ±5, ±35, ±100**, with nominal normalized worst radius 0.01642 or less. The optimum here is a finite design comparison. It omits sweep time, analyzer settling, imperfect axis calibration and unseen poles. Wide and narrow uniform sweeps have the same nine readings each.

A first synthetic trial used PCG64 seed 20261219. The nominal absolute error bound is $a_0=5\times10^{-10}$ plus relative error $b_0=0.001$. This is an assumption about the instrument. Generated errors include shared gain, affine drift and independent noise. Separate stress tests shift all nine observations by a common unmodeled offset. After inspecting those failures, the recovery study used fresh seed 20261220 with a varying offset, a known zero input and the same design. Subtraction of the reference doubles the absolute bound to $10^{-9}$ and cancels the common offset. This is an internal prospective split without independent blinding.

## Results

Each row has 10,000 cases. The first five rows compare matched devices with 2,450 inside the engineering limits. The last two compare matched fresh devices with 2,501 inside. A false release is a device outside either limit allowed through. A false reject is an eligible device rejected.

| Readings and condition | Release | Reject | Abstain | False release | False reject |
|---|---:|---:|---:|---:|---:|
| Selected nine, in model | 2,402 | 7,502 | 96 | 0 | 0 |
| Uniform nine from −4 to 4 | 0 | 10 | 9,990 | 0 | 0 |
| Uniform nine from −100 to 100 | 2,128 | 7,213 | 659 | 0 | 0 |
| Selected nine, offset +4e−8 | 448 | 9,441 | 111 | 0 | 1,894 |
| Selected nine, offset −4e−8 | 2,406 | 3,508 | 4,086 | 1,918 | 0 |
| Fresh nine, offset uniform in ±4e−8 | 2,013 | 6,958 | 1,029 | 470 | 434 |
| Same fresh nine plus one dark reading | 2,380 | 7,405 | 215 | 0 | 0 |

The selected nine abstained on 0.96% of trials within the nominal noise model. With one extra dark reading the fresh offset study abstained on 2.15%. There were no repeated frequency measurements and no manual adjudications. Human analyst time was not measured. A future bench comparison should log setup, sweep, repeat and interpretation times separately. These counts give no laboratory error rate. A time-dependent dark offset or an unmodeled extra pole can invalidate the inference.

## Certificate for the error boxes

Let $X$ be the nine by four matrix of powers $x_i^j$ for $0\le j\le3$, $u_i=x_i^4$, and $y$ the measured powers. A coefficient vector $c$ contains the five numerator coefficients in ascending powers followed by the first four denominator coefficients $c_D$. Set

$$
 M=[X\quad u\quad-\operatorname{diag}(y)X],\quad
 b=\operatorname{diag}(y)u,\qquad
 E_i=(a_0+b_0|y_i|)/(1-b_0).
$$

Every compatible vector satisfies $|Mc-b|\le E\odot|u+Xc_D|$ entrywise, since $|W-y|\le a_0+b_0|W|$. Let $C$ approximate the solution at nominal readings, $R$ approximate an inverse of $M$, and $h$ be a proposed strictly positive radius. All absolute values below are entrywise. Verify

$$
 |R(b-MC)|+|I-RM|h+
 |R|\left(E\odot\left[|u+XC_D|+|X|h_D\right]\right)<h.
$$

To see why this suffices, write $c-C=R(b-MC)+(I-RM)(c-C)+R(Mc-b)$.
If $t=\max_j|c_j-C_j|/h_j\ge1$, taking absolute values bounds every coordinate strictly below $th_j$, a contradiction. Thus the box includes every compatible vector. It does not prove existence of a physical solution. A detected negative floor interval or individual measurement outside the possible power range is treated as inconsistent. Inconsistent data need not always be detected.

The numerical search proposes $C,R,h$ using row scaling and a four-dimensional solve for the denominator radii. The trial increases radii by a factor of 1.0005 and checks the full displayed inequality for every decisive result over integers after clearing powers of two and the decimal tolerance denominators. It also verifies the sign of each threshold decision. A failed check stops the replay. For the offset stress rows the inequalities still concern vectors consistent with the *assumed* noise bound. The true devices can fall outside that set, explaining the false releases despite valid arithmetic.

## Comparison and next test

[Isotherm](https://github.com/blakestone-x/isotherm/blob/main/docs/PHYSICS.md) computes thermal replay under fixed scan and heat-law assumptions. The present test can only decide whether a direct power spectrum meets two nominated tail limits. A scan-level power or time comparison across the two methods would need a common observation model and calibration budget. The first bench falsification is an independent reference swept before and after each sample. Reject the assumed shared-offset model if the reference change exceeds the two-reading uncertainty. A stable response there still leaves the physical conversion claim untested.
