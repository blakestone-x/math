# Reproducing the calculations

Use an ordinary Linux environment with Python 3, NumPy, SciPy, a C++17 compiler and GNU diff. From the project directory run

~~~sh
sh checks/replay.sh
~~~

The script compiles in a scratch directory, fixes BLAS to one thread, reruns the saved settings and compares the outputs byte for byte. The reference environment used Python 3.12.14, NumPy 2.3.5, SciPy 1.17.0 and g++ 14.2.0 on Linux. Other library versions can change random draws or last digits. Use the individual programs to inspect differences. Python assertions must be enabled. All street samples use fixed seeds. No download or previous build is needed.

## What was tested

| Program | Output | Interpretation |
| --- | --- | --- |
| [predict.py](predict.py) | [predictions.txt](predictions.txt) | Prospective minimum-class success by integrating the winner density. This credits zero when the minimum possible class is empty. |
| [streets.cpp](streets.cpp) | [streets.csv](streets.csv) | Recursive first-hit simulation of 21,000 streets. Every camera reads the same street per trial, with a common random fractional offset. Counts, vacancy, winning class and two decision scores. |
| [coarser.cpp](coarser.cpp) | [coarser.txt](coarser.txt) | Fresh 5,000-street iterative implementation. Compares 207, 206.42074 and 103.5 pixels per car. The 103.5 grid groups pairs of the first grid's bins. |
| [poisson.py](poisson.py) | [poisson.txt](poisson.txt) | Quadrature and 12,000 trials in each of 19 posterior competitions. Also integrates the whole-history exponent and locates a preference change. |
| [affinity_bound.py](affinity_bound.py) | [affinity_bound.txt](affinity_bound.txt) | **Rational certificate** of the difference between whole-history exponents, including an analytic bound for the entire omitted tail. See Section 7 of the manuscript. |
| [reversal.py](reversal.py) | [reversal.txt](reversal.txt) | **Rational certificate** of the two-versus-three reversal at phase 961/1000. |
| [sensors.py](sensors.py) | [sensors.txt](sensors.txt) | First numerical attempt for Gaussian and uniform noise, including a persistent quadrature bias in the uniform case. |
| [sensors-adjusted.py](sensors-adjusted.py) | [sensors-adjusted.txt](sensors-adjusted.txt) | Same calculation with the uniform endpoint singularity absorbed in a generalized Laguerre weight. Use this version for the estimates. |
| [atomic.py](atomic.py) | [atomic.txt](atomic.txt) | Enumerates the fair-bit difference law with fractions. Computes affinity, the reference TV error, and the moments of log W in the reduced triangles. |
| [atoms.cpp](atoms.cpp) | [atoms.txt](atoms.txt) | Tests the random common-mass product against 8,800 more continuous layouts. Only the final layout and true bit errors are needed. |
| [levels.py](levels.py) | [levels.txt](levels.txt) | Five power-law paths to rare Bernoulli errors. Compares the integrated triangle loss to the predicted zero, one and two levels and both intermediate values. |
| [staircase.py](staircase.py) | [staircase.txt](staircase.txt) | Integrates the finite four-error model by enumerating all ordered triples. Tests all 16 thresholds and 17 interval samples against the sorted-triple formula. |
| [figure.py](figure.py) | [steps.tex](../steps.tex) | Theoretical step plot on a logarithmic horizontal axis, with quadrature for the boundary heights. |
| [moments.py](moments.py) | [moments.txt](moments.txt) | Direct Poisson sampling of the first, second and fourth moments of the random measure in the TV proof at a jump. |

## Reading the numerical evidence

There are **34,800 independent simulated street layouts** across three programs. Within each program, several statistics refer to the same street. The two grid experiments simulate times by the exact first-hit recursion in floating-point arithmetic. In each interval of length greater than one, draw a uniform feasible start and add an exponential wait at rate equal to the available start length. The remaining intervals receive independent future proposals. The bit experiment needs only positions and samples the same recursion without the waits. End cars are excluded from the scoring rules. A tie among k cars contributes 1/k when it includes the actual winner. These choices are reflected in the standard errors. A zero in the pixels-per-car column of the holdout denotes the exact rule.

For the binned Poisson model, the likelihood at true width s in sensor units is computed by integrating the allowed length of the first gap over the allowed left phase and dividing by s. The code groups reflected patterns and all pairs of a common sum with both increments at least two. The weights through a sum cutoff n are checked against n + 1/2 − 2θ. The competition uses a cutoff at the ceiling of 225/λ + 2θ, which omits only rates above 225. A winner beyond this rate has probability at most 16 exp(−15), by comparing its time to 1/15 in the rate-one Poisson experiment. The largest observed residual in the sum of winning probabilities was below 0.000003. The printed standard errors cover randomness of the counts only. They exclude quadrature and cutoff error.

For the uncensored Hellinger coefficient the file reports partial sums through 256 and 512. If the last included sum is n, every omitted s is greater than n − 2θ, up to null boundaries. A clock using the observed sum as rate bounds the missing contribution above by the integral of 1/s² from n − 2θ to infinity. This crude tail bound is independent of numerical integration error.

The [priority certificate](reversal.py) uses fractions, a positive logarithm series with a proved remainder, a geometric expansion with 1,050 terms and outward rounding in the convolutions. See the [independent audit](../observation-audit.md) for the integral and derivation. It does not use floating-point quadrature. The other rational certificate uses an exact quadratic likelihood on each quarter interval, tangent and secant bounds, integer square roots and an integrated tail estimate. Both scripts use integer or rational operations throughout. The other numerical integrations are empirical checks. None establishes a stochastic limit.

For the additive smallest-sum check, writing F for the CDF of the endpoint difference, f for its density, and H for its integrated CDF, the exact contribution at winning inverse time y and independent Gamma(2,1) variable z is

$$
\int f(b-yz/\lambda)
 \exp\left[-\lambda H(b)+y\int_0^\infty e^{-v}F(b-yv/\lambda)\,dv\right]db .
$$

The substitution u = λH(b) creates an integrable singularity of order −1/3 at zero for uniform noise. The first method gives a persistent ratio near 0.986 at 96 nodes. The adjusted weight removes this discrepancy in the large-λ test. Agreement of two orders does not certify the finite-λ integral.

The binary and four-error calculations retain triangles of radius 0.9, disjoint on the integer alphabet. Replacing the other clocks by empty ones costs at most λ exp(−0.9q)/q in expected TV. Integration over u = qs is truncated numerically at 90 where needed. Displayed zero tail probabilities can be floating-point underflows. For the comparison to actual bit layouts, the last rows of atomic.txt give the Poisson predictions for the same radius and finite λ. The program atoms.cpp uses the true simulation errors to recognize false apparent openings. The measured product is a diagnostic for the mechanism. It is not a Bayes score measured on real streets.

The random-measure test uses one active triangle, a finite window 0 < u < 16, q times its own mass equal to √q and competing density 1/(1+s). Its 6,000 draws for each of four q values are a separate kernel test. It checks the first and second moments of each random integral against the Poisson expectation identities and uses six empirical standard errors as a regression tolerance.
