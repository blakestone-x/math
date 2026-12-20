# 6 · Can a depth clock keep the same reading when checked more often?

**Verdict.** In the random two-order model, requiring a maximizing chain to pass through one predetermined central event usually costs steps at the sizes tested. The expected cost grows on the scale of the intrinsic fluctuations, while the fractional cost goes to zero. Requiring a checkpoint every few steps can produce a persistent fractional loss. This rules out a strong form of checkpoint independence for this particular definition of duration. It leaves open approximate agreement for macroscopic intervals and the behavior of an actual clock.

## What is compared

Sample $n$ independent uniform points in the unit square. One event precedes another when both coordinates increase strictly. Equivalently, intersect two independent random total orders. Add endpoints $(0,0),(1,1)$ and $m-1$ fixed marks $(j/m,j/m)$ for $1\le j<m$. This is **one marked order**. In that same order, compare the maximum number of links between endpoints with the sum of the maximum link counts between consecutive marks, including the endpoints. A link is an edge in the transitive reduction. A maximum chain cannot skip an insertable intermediate event, so link count equals the number of interior events on that chain plus one.

Write $L$ for the unmarked maximum interior count, $A$ for the augmented maximum interior count, and $B$ for the sum of the unmarked heights of the $m$ open diagonal squares of side $1/m$. Any chain visiting all marks can use only these squares, and their longest chains concatenate. Its optimal interior count is $F=B+m-1$. The observables are

$$
D=L-B,\qquad D^+=A-F,\qquad r=\frac{D^+}{A+1}.
$$

Here $D^+$ compares two readings in the same marked sample. The auxiliary $D$ compares the unmarked height with the block sum, omitting the cost of the marks. Deleting all marks from an optimal augmented chain proves $L\le A\le L+m-1$, hence

$$
\max(0,D-m+1)\le D^+\le D.
$$

An exact counterexample takes $m=2$ and interior points $(0.2,0.7),(0.4,0.8)$. They form a chain, each incomparable to the midpoint. The full reading is three links and the split reading is two. Small perturbations preserve this witness. Conversely, if all marks are chosen *afterward* on one maximizing chain, the deficit is identically zero. This is a useful control for selection bias.

## Sparse checkpoints

Let $\mu\simeq-1.7710868074$ and $\sigma^2\simeq0.8131947928$ be the mean and variance of the GUE Tracy–Widom law. As $n\to\infty$ with $2\le m=o(\sqrt n)$, the following hold.

$$
\mathbb E D^+ \sim |\mu| n^{1/6}(m^{2/3}-1),\qquad r\longrightarrow 0\quad\text{in probability and mean}.
$$

For one midpoint, $\mathbb E D^+/n^{1/6}\to 1.04034$. The discrepancy survives on this fluctuation scale even in probability, in the sense that $D^+/n^{1/6}$ does **not** converge to zero in probability. With the continuum calibration $1/(2\sqrt n)$ per link, the mean midpoint loss is asymptotic to $0.52017 n^{-1/3}$ in units of the full limiting interval.

**Proof.** After sorting by the first coordinate, the second ranks are a uniform permutation. By Baik, Deift and Johansson [1], its longest increasing subsequence $L_k$ satisfies

$$
\mathbb E L_k=2\sqrt k+\mu k^{1/6}+o(k^{1/6}),\qquad
\operatorname{Var} L_k\sim\sigma^2 k^{1/3}.
$$

Take $L_0=0$. Each diagonal block has count $K\sim\mathrm{Bin}(n,1/m^2)$ and conditional height distributed as $L_K$. Set $\lambda=n/m^2\to\infty$. Since $\mathbb E(\sqrt K-\sqrt\lambda)^2\le\operatorname{Var}(K)/\lambda\le1$, replacing $2\sqrt K$ by $2\sqrt\lambda$ contributes bounded root mean square error. Also $K/\lambda\to1$ in mean square, so $(K/\lambda)^{1/6}\to1$ in mean square by $|x^{1/6}-1|\le|x-1|^{1/6}$ for $x\ge0$. The conditional mean remainder divided by $\lambda^{1/6}$ vanishes in mean square by splitting at a fixed large $k_0$, then bounding its absolute value above $k_0$ by $\epsilon (K/\lambda)^{1/6}$. The corresponding conditional variance remainder is controlled in mean by the same argument with exponent $1/3$. Consequently

$$
\mathbb E B=2\sqrt n+\mu n^{1/6}m^{2/3}+o(n^{1/6}m^{2/3}).
$$

Subtract from $\mathbb E L$. The mark correction is at most $m-1=o(n^{1/6}m^{2/3})$. Since $m\ge2$, $m^{2/3}-1$ is bounded below by a positive multiple of $m^{2/3}$. This proves the claimed equivalent. Also $A/\sqrt n\to2$ in probability by the same height theorem and the bound on $A$. Markov's inequality gives $D^+/\sqrt n\to0$ in probability. Since $0\le r\le1$, convergence in mean follows.

For fixed $m$, the block heights are independent conditional on their counts. The preceding mean square bounds show the fluctuations of their summed conditional mean are $o(n^{1/6})$ in root mean square. Total variance therefore gives $\operatorname{Var}(B)\sim\sigma^2 m^{1/3} n^{1/3}$. No independence of $L$ and $B$ is assumed. Let $X=D^+/n^{1/6}$ and $c=|\mu|(m^{2/3}-1)$. The triangle inequality for centered variables and the bounded mark correction give

$$
\limsup\mathbb E X^2\le c^2+\sigma^2(1+m^{1/6})^2.
$$

Cauchy–Schwarz applied above $c/2$ yields

$$
\liminf\Pr(X>c/2)\ge\frac{(c/2)^2}{c^2+\sigma^2(1+m^{1/6})^2}>0.
$$

This lower bound is about 0.057 for one midpoint. It gives no exact distribution for the deficit.

## Dense checkpoints

For $m/\sqrt n\to1$, the **fractional** deficit exceeds 9% with probability tending to one. This is a lower bound, with no claim that 9% is the limiting value.

**Proof.** Now $K\Rightarrow P\sim\mathrm{Poisson}(1)$. Since $L_K\le K$ and the second moments of $K$ are bounded, $\mathbb E B/m\to g=\mathbb E L_P$. For two different blocks, their conditional mean heights are increasing functions of their respective counts by coupling through added points. Given the first count $k$, the second is binomial with $n-k$ trials and success probability $1/(m^2-1)$. Its expected height is therefore decreasing in $k$. An increasing and a decreasing function of the same variable have nonpositive covariance, as seen by multiplying their differences on two independent copies and taking expectations. Conditional independence of the heights given counts now gives $\operatorname{Var} B\le m\mathbb E K^2=O(m)$. Thus $F/\sqrt n\to1+g$ in probability.

The code enumerates all permutations of sizes zero through eight to calculate $g_8=e^{-1}\sum_{k=0}^8\sum_{\pi\in S_k}L(\pi)/(k!)^2$. The omitted tail is at most $\mathbb E[P\,\mathbf 1_{P>8}]=\Pr(P\ge8)$. This brackets $g$ between 0.81390 and 0.81393. Since $A\ge L$,

$$
r=1-\frac{F+1}{A+1}\ge1-\frac{F+1}{L+1}\xrightarrow{\Pr}\frac{1-g}{2}>0.093.
$$

The convergence arrow applies to the lower bound. At this density the inserted marks themselves contribute order $\sqrt n$ steps. The conclusion concerns this specific intervention.

## Numerical check

Each trial uses one base sample for all three protocols. Uncertainty after ± is one Monte Carlo standard error of the sample mean. The midpoint column for the normalized loss has asymptotic target 1.04034. The other two percentage columns display means of individual fractions.

| Interior points | Trials | Midpoint mean loss in links | Midpoint mean loss / $n^{1/6}$ | Midpoint mean fraction | Dense mean fraction |
|---:|---:|---:|---:|---:|---:|
| 256 | 3,000 | 1.231 ± 0.024 | 0.488 | 4.20% | 10.15% |
| 1,024 | 2,200 | 1.843 ± 0.035 | 0.581 | 3.07% | 10.95% |
| 4,096 | 1,400 | 2.619 ± 0.058 | 0.655 | 2.13% | 11.33% |
| 16,384 | 900 | 3.818 ± 0.090 | 0.758 | 1.53% | 11.90% |
| 65,536 | 500 | 5.162 ± 0.159 | 0.813 | 1.03% | 12.02% |
| 262,144 | 240 | 7.233 ± 0.307 | 0.904 | 0.71% | 12.15% |

The normalized midpoint mean is still below its asymptotic target at the largest size. A one-step mark correction alone can shift it by up to $1/n^{1/6}$, appreciable here. These samples do not determine an exponent or establish an asymptotic law. The CSV also reports a growing protocol with $m$ the power of two from rounding $\log_2(n)/4$ to the nearest integer, ties to even. The sparse normalization divides by $n^{1/6}(m^{2/3}-1)$ and has target $|\mu|$ only in the sparse regime.

Reproduce with `python falsification.py > rerun.csv` using Python 3.12 and NumPy 2.3.5. The generator seed is 9400721 combined with each size. The script checks the optimizer against exhaustive subsequence enumeration on small random instances, evaluates the Poisson bound and asserts the mark inequalities in every trial. Sorting is implicit in sampling the first-coordinate bin counts. The second coordinates are independent pseudorandom uniforms in that order. Monte Carlo errors exclude any model error.

## How to make the claim vulnerable to observation

1. **A mathematical test today.** Fix the event ensemble, the endpoint rule and all marks before optimizing. A positive deficit refutes exact equality under this protocol. To test the weaker continuum claim, examine the fraction in the sparse regime. The dense theorem excludes convergence uniform over all checkpoint frequencies. Neither result requires an experiment with matter.
2. **A possible physical test conditional on extra laws.** A candidate theory must prescribe how two co-moving devices access the same event interval, with one reporting the endpoint optimum and one summing independent optimizations over predetermined subintervals. It must fix how marks are produced, how the event count is known or marginalized, the physical duration per link, and noise and correlations. Calibrate those choices on separate data. For a fixed duration per link $a$ and a fixed count $n$, the specific midpoint model predicts a mean difference asymptotic to $1.04034\, a n^{1/6}$. Use finite-size simulated predictions for the actual test. Compare held-out paired readings against a predeclared joint predictive interval, including calibration uncertainty and temporal dependence. For example, reject this specified device model if the held-out mean falls outside a calibrated two-sided 99% prediction interval for that mean. An observed mean of zero would reject the model under this rule only if the interval excludes zero. Testing several protocols requires a joint error rule.
3. **A control that distinguishes the devices.** Merely logging the phase of a single uninterrupted oscillator cannot test this prediction. Differences of the same phase record telescope exactly. A clock following one particular chain also adds its own steps exactly. Changing the required route can change which chain maximizes depth. A local mechanism that implements such an optimization and a device that can read it are missing.

The diagonal and equal spacing use the sampling construction. They have no supplied intrinsic implementation by observers in a bare partial order. The model already assumes directed precedence and a highly structured distribution equivalent to two random coordinate rankings. It provides no derivation of this distribution, of ordinary spacetime dimension, or of a physical relation between computational effort and clock readout. No physical anomaly or empirical exclusion follows without those bridges.

## Mathematical inputs

1. J. Baik, P. Deift and K. Johansson, [On the Distribution of the Length of the Longest Increasing Subsequence of Random Permutations](https://arxiv.org/abs/math/9810105), theorems 1.1 and 1.2, including convergence of moments.
2. S. Prolhac and H. Spohn, [The height distribution of the KPZ equation with sharp wedge initial condition: numerical evaluations](https://arxiv.org/pdf/1105.0383), equations 27 and 28 for the numerical constants.

The checkpoint statements above are derived from these inputs. No priority claim is made.
