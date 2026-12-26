# Fractal errors and parking history

**26 December 2026** · Probability, statistical decision theory and self-similar measures

[Read the 32-page paper](paper.pdf) · [Research checkpoint](checkpoint.md) · [Literature and priority](literature.md) · [Numerical verification](checks/README.md) · [Lean scope](formal/README.md)

Imagine trying to name the last car on a street from a single photograph taken after parking has ended. The narrower the two gaps beside a car, the more plausible it is that the car arrived late. Now suppose the camera adds an error to every position. Each error has a random sequence of zeros and ones after its radix point.

**At base six the best last-car guess eventually fails with probability tending to one. At base seven it retains a positive chance.** These statements are for fair bits, large streets and errors large compared with the narrowest openings. At base six just changing the probability of a one to $1/4$ also restores a positive chance. This leaves the set of possible errors unchanged.

The camera retains the cars' **original spatial order** and reports the noisy positions as **exact real numbers**. Both matter. The street can even be shorter than the position error. In that case the first free gap and all successive free gaps, each less than one, let the observer read off sufficiently large error digits exactly.

## Why there is a dividing base

An error at the middle car shifts the two visible gaps in opposite directions. Three independent bits give seven possible pairs of differences. Two of the eight inputs, $000$ and $111$, give the same zero pair. For fair bits the entropy is therefore $11/4$ bits. This gives the dividing base

$$
 B_* = 2^{11/4} = 6.7271713220297\ldots .
$$

The mass of a particular error word competes with the mass of alternative explanations of the same photograph. Reading the digits backwards from the last resolvable opening turns the logarithm of that competition into a random walk. Its mean step changes sign at this base. At zero drift, the probability of staying below a low ceiling controls the accuracy. Selecting the most promising car can exploit rare observations. Averaging the score of an entire history gives a different rate.

## Two questions, two critical laws

Cars have unit length and arrive at rate one per unit position and time on a street of length $L$, accepting any placement that fits. The observed starts are $X_i+d E_i$, where the independent errors, added after jamming, are

$$
 E_i=\sum_{j\ge1}B^{-j}\xi_{ij},\qquad B>3,\qquad \xi_{ij}\ \text{iid Bernoulli}(p),\quad 0<p<1.
$$

Let $A=e^{-2\gamma}L$ for Euler's constant $\gamma$, $\lambda=Ad$, and suppose $L,\lambda\to\infty$. The digit law of the two differences has masses $p^3+(1-p)^3$, three copies of $p(1-p)^2$ and three copies of $p^2(1-p)$. Write $H$ and $\sigma^2$ for the mean and variance of minus the natural logarithm of the sampled mass. The boundary $B_*=\exp H$ is where the local dimension of the planar error measure equals one.

The effective digit count is $n=\min(\lfloor\log_B\lambda\rfloor,\lfloor\log_B L\rfloor)+O(1)$ on the actual street. Section 11 gives the exact rule. In the limiting Poisson model use $n=\lfloor\log_B\lambda\rfloor$. At a critical base $B_*>3$ the proposed theorems give the following laws.

| Task | Optimal behavior at the boundary |
| --- | --- |
| Name the last car | $S_1\sim \log n/(\sigma\sqrt{2\pi n})$ |
| Give a list of $K$ labels, $\log K=o(\sqrt n)$ | $S_K\sim\sqrt{2/\pi}\,(\log K+\tfrac12\log n)/(\sigma\sqrt n)$ |
| Capture half the winners | $\log K\sim 0.67448975\ldots\,\sigma\sqrt n$ |
| Predict the joint conditional law of all times after $A\tau$, fixed $\tau>0$ | Gain in log Hellinger affinity over the always-empty report is of order $1/\sqrt n$, with an explicit conditioned-walk coefficient |

A list of $n$ names only triples the leading single-choice success. The full critical window is universal within this family after standardization. With $(\log B-H)\sqrt n/\sigma\to\kappa$ and $\log K/(\sigma\sqrt n)\to x\ge0$, the limiting success is

$$
 \Phi(x+\kappa)-e^{-2\kappa x}\Phi(\kappa-x).
$$

This is the probability that the maximum of a Brownian motion with drift $-\kappa$ on the unit interval is at most $x$. The same survival factor $2(\phi(\kappa)+\kappa\Phi(\kappa))$ appears in the two sharp laws. The history coefficient can depend on the sensor, phase and cutoff. The target is the distribution of the censored clocks **given the true layout**. A guess of the actual continuous times is a different task.

## More consequences

* **Positive information and periodicity.** Above the entropy boundary, a single guess and the history gain have strictly positive phase limits. For sufficiently large bases these limits vary periodically with the logarithm of the amplitude. At and below the boundary both vanish. At a fixed base below it, positive list success requires a budget centered at $\log K=n(H-\log B)$ with fluctuations of order $\sqrt n$.
* **The time scale.** For this family, as $\lambda\to\infty$, the best expected affinity tends to zero for a time cutoff $b=o(A)$ and to one for $b/A\to\infty$. The entropy transition concerns how much remains recoverable at $b=A\tau$.
* **Two further rate changes.** Below the fair boundary the one-name exponential decay rate changes curvature at $3.423468294\ldots$, and the log-affinity gain exponent at $2^{13/5}=6.062866266\ldots$. A word preventing any strictly smaller two-coordinate correction has probability $(j+2)4^{-j}$ at depth $j$. This creates a cap in the list exponent. Sections 7 and 10 give the formulas and the street comparison regime.
* **Fixed posterior confidence.** At $B=1/(p^3+(1-p)^3)$ the exponential cost of a true small opening producing a fixed posterior confidence has a jump for biased $1/3<p<2/3$. Within a window of width $1/n$ the best explanation can combine a minimal prefix with a zero suffix. This is a one-point statistic in the Poisson experiment.
* **Complete error rows.** For fixed $B,p,d$, the exact first-row threshold is $d_{\rm row}=B(B-1)/(B-3)$. At and above it all leading bits are readable almost surely. Below it any rule makes linearly many errors with exponentially high probability. Pairs of jammed layouts that give identical reports show why.
* **Transfer to full streets.** The sharp critical and onset laws, and the fixed negative-$\delta$ list profile for $\delta=\log B-H$, use the effective count at arbitrary noise growth. The unrestricted exponential-rate question remains open. A probability-weighted comparison of clipped rate posteriors in Section 11 also improves the history approximation for general bounded independent additive sensors.

## Evidence, limits and files

These are research proofs for review. They depend on the earlier [exact-layout](../Renyi-Parking-Last-Car-Inference-and-Sharp-Time-Transition-20261226/README.md) and [imperfect-observation](../Renyi-Parking-Imperfect-Observation-Bayes-Recovery-and-Pixel-Alignment-20261226/README.md) parking studies for the street approximation. The local dimension calculation, Brownian factor, related walk limits, log-periodic Cantor estimation and uncapped guesswork exponent have precedents. The [source review](literature.md) found no equivalent derivation of the combination of posterior competition, directional constraint and optimal history laws. Priority remains provisional. No external peer review has taken place.

* [Manuscript source](paper.tex) with [confidence proof](confidence.tex), [complete row proof](rows.tex) and [plot data](curves.tex).
* [Independent fair-bit derivation](fair-audit.md), [moving boundary argument](critical.md) and [alternative list exponent proof](subcritical.md).
* [Bias, confidence and rate changes](confidence.md), [independent street list argument](street-lists.md) and [quantitative uniform comparison](unrestricted.md).
* [Computational evidence](checks/README.md) includes a fair walk through 262,144 digits, rational certificates, direct posterior integration, 10,000 jammed streets, integer head checks and matching pairs of layouts.
* [Lean 4.19 verification](formal/README.md) covers 131 finite statements in 12 modules. The infinite analytic and stochastic results remain outside Lean.

All formulas assume independent Bernoulli digits in a separated base with the stated observation model. Overlap, finite precision after the displacement, dependent errors and the loss of spatial labels are open directions.

## Replay

Use a TeX Live installation with `latexmk`, pdfLaTeX, TikZ and Latin Modern, Python 3.12, g++ with C++17, and Lean 4.19.0. From this directory run

```sh
sha256sum -c SHA256SUMS
sh checks/replay.sh
sh formal/check.sh > /tmp/fractal-axioms.txt
diff -u formal/axioms.txt /tmp/fractal-axioms.txt
sh build.sh
sha256sum -c SHA256SUMS
```

The saved PDF uses a fixed date. TeX or compiler version changes may affect bytewise comparisons.
