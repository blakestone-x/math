# Resolving the pulse with raw particle counts

The [detector bound](readout.md) controls an average of a deterministic current under bounded errors. The [timing calculation](timing.md) treats fluctuations of the internal state. Here we ask what direct counting sees, including noise from lead occupations. We give a finite-sample test. It allows the probe to change in response to earlier transfers.

## 1. Observation and decision

Take the $M=11$ device with **656 parallel channels**, $T_*=1$ K so both leads are at 2 K, and nominal frequency 1 kHz. The readout at the left counts an incoming particle from probe $A$ as $+1$, an incoming particle from $L$ as $-1$ and sums them. Use $D=13\,500\,000$ trials per unit dimensionless energy per bin, hence a duration
$$
             D h_{\rm P}/(656 k_B T_*)\in(0.9876,0.9877)
                       \quad\text{microseconds}.
$$
The actual counts of swap trials on the bands at 0 and 2 are 24,759 and 9,234 in each bin. All trials count both incoming occupations. Let $S_j$ be the signed count for bin $j$, with exact counting and no dead time.

Within each bin use any order of trials. Conditional on the past before each trial, its two occupations are independent Bernoulli variables. Their means may be predictable functions of the previous observations, internal state and the designated position in the two bands. Independent trials evaluated at the beginning of a batch also work. The left occupation probability is bounded by 0.0041 on the first band and 0.00151 on the second, using the exact Fermi function at the specified lead. Thus its summed conditional means never exceed 116 per bin.

**Fixed rule.** Record 2,026 consecutive bins. Require both of the following.

* Some $S_j\ge10\,193$.
* Some 400 consecutive values have sum at most 7,133.

Otherwise abstain. In [counts.py](counts.py), the screen option takes one signed base-ten integer per line on standard input. Do not repeat the scan until success without budgeting for extra tests.

Define $M_B$ to be the sum of the conditional signed means over a block $B$ of $n$ bins. This random predictable sum accounts for history dependence. Its current in model units is $M_B/(Dn)$.

**Soundness.** The probability of passing while failing to have both a one-bin mean above $710\cdot10^{-6}$ and a 400-bin mean below $1.65\cdot10^{-6}$ is less than 0.00112. When the underlying conditional mean currents are strictly positive this implies a peak-to-trough ratio above 430 on the sampled means, with the same bound on false declaration. Without positivity, report only the two signed thresholds.

**Sensitivity.** The probability of abstaining while the record contains a one-bin conditional mean at least $800\cdot10^{-6}$ and a 400-bin conditional mean at most $10^{-6}$ is also below 0.00112. These are joint error bounds over paths, without conditioning on a favorable path after looking at the data.

## 2. Proof with feedback and overlapping blocks

Write $S$ for the signed count in one block and $M=M_B$. Reveal the two occupations separately. If their probabilities are $a,l$, the sum of their conditional variances is at most $a+l=(a-l)+2l$. Each centered summand $X$ is bounded by one in magnitude, so for either sign and $0<t<1$,
$$
 \mathbb E(e^{\pm t X}\mid{\rm past})\le
 \exp\left(g(t)\mathbb E(X^2\mid{\rm past})\right),
 \qquad g(t)=t^2/[2(1-t/3)] .
$$
This follows by Taylor expansion and $k!\ge2\cdot3^{k-2}$ for $k\ge2$. Iteration and the variance bound give
$$
       \mathbb E\exp\big(\pm t(S-M)-g(t)(M+232n)\big)\le1 .
$$

For $s>z$ test $S\ge s,M\le z$. For $s<z$ test $S\le s,M\ge z$. Since $t>g(t)$ the exponent for the appropriate sign is at least $t|s-z|-g(t)(z+232n)$ on those events, even for random $M$. With $d=|s-z|$ take $t=d/(z+232n+d/3)$. The [integer and rational checks](counts.txt) give exponents above 15 in each case.

| Purpose | $n$ | $z$ | $s$ |
|---|---:|---:|---:|
| False high | 1 | 9,585 | 10,193 |
| Missed high | 1 | 10,800 | 10,192 |
| False low | 400 | 8,910 | 7,133 |
| Missed low | 400 | 5,400 | 7,134 |

Each type of family error is bounded by $(2026+1627)e^{-15}<0.00112$. Dependence between overlapping blocks needs no adjustment to this union bound.

## 3. What follows on the nominal orbit

For one particular readout model fix the deterministic waveform at exactly 1 kHz. In each band and bin use as the two Bernoulli probabilities the separate time and energy averages of the two occupations over that rectangle. Take all trials independent. The bin means then agree exactly with time averages of the reported model current. This is an additional sampling assumption which avoids any unstated quadrature error.

The [verified high interval](readout.md) spans at least 2.278 microseconds each turn. The low one spans at least 397.214 microseconds. A record of two periods contains a full copy of each at every starting phase. Two bins fit within the high duration and 401 fit within the low duration. Allowing for the alignment of the bin edges therefore still leaves one complete high bin and 400 consecutive low bins. The sensitivity statement applies for every fixed unknown phase. In a fluctuating device the concentration bounds of Section 2 still apply under its conditional trial assumptions, but the probability of the required pulse durations is a separate question.

Why average over so many low bins? Even with the fixed waveform the chance that a **single** raw bin divided by $D$ is within $10^{-7}$ of its exact mean is below 0.19. Condition on everything except the first band's $n_0=24\,759$ incoming lead occupations, independent of the remaining counts in this fixed-waveform calculation. These occupations have common probability $0.004<p<0.0041$. The mass at any integer of their sum is bounded by Fourier inversion,
$$
 \begin{aligned}
 \sup_m\Pr(S_L=m)
 &\le \frac1{2\pi}\int_{-\pi}^{\pi}
       \exp[-2n_0p(1-p)\sin^2(t/2)]\,dt\\
 &\le\sqrt{\pi/(8 n_0p(1-p))}.
 \end{aligned}
$$
Use $\sin(|t|/2)\ge |t|/\pi$ and extend the resulting Gaussian integral. The allowed interval of counts has length $2D\,10^{-7}<3$, hence contains at most three integers. This proves the bound. This last argument does require independence through the entire bin.

Passing the test would support contrast in the specified model. A high count and a low average cannot alone establish periodicity, heat conversion or a particular microscopic mechanism. Missed particles, bandwidth, channel correlations and physical feedback can affect the comparison. There are no experimental records here.
