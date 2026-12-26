# Reproduce the numerical work

From the project directory run

```sh
sh checks/replay.sh
```

The script compiles in a temporary directory and compares every output with the checked-in file, including the manuscript's TikZ coordinates. The recorded run used x86-64 Linux, Python 3.12.14 with its standard library and g++ 14.2.0 with `-std=c++17 -O3 -Wall -Wextra -Werror`. Seeds are in the source files. Floating-point last digits and ties can be platform-dependent. A mismatch should be inspected before changing a saved output. The [Lean suite](../formal/README.md) is separate.

## Integer and rational checks

* [certify.py](certify.py) uses rational endpoints with outward rounding, the atanh series for the logarithm on $[1,2]$ with a geometric tail bound, and the exponential series through degree 60 on $[0,3]$ with a geometric majorant. It certifies opposite signs of the strictly decreasing cap equation at two rational arguments, then encloses each of the three transition bases. The two bias comparisons use only integer powers. [Output](certify.txt)
* [peel.py](peel.py) recovers rows of hidden bits from the left wall and adjacent differences for 150 manufactured ordered layouts, using fractions throughout and support intervals covering infinite tails. It checks every recovered bit and the remaining report, including 2,000 adjacent reversals in the initial measurements. The layouts are geometric tests, with arbitrary starts constructed from legal gaps. [Output](peel.txt)
* [ambiguity.py](ambiguity.py) constructs pairs of saturated layouts that admit identical reports, including at normalized separation $1-10^{-10}$. Signed tail endpoints are realized by fixing a finite prefix and then taking a constant tail. In each pair both layouts have the same walls, end cars and order. The reports agree exactly, and the middle leading bits differ. The proof that open neighborhoods yield a positive overlap of laws is analytic. [Output](ambiguity.txt)
* [head.py](head.py) feeds the actual C++ carry predicate 10,000 tests, comparing it with direct decoding of the two rounded observed integers in Python. The separate direct predicate receives no generating bits. [Output](head.txt)
* [witness_sweep.py](../formal/witness_sweep.py) sweeps the two lexicographic orders without using their recursion, at three bit probabilities through length six. [Output](witness_sweep.txt)
* [verify_subcritical.py](verify_subcritical.py) checks the fair-bit probability of having no witness through all $7^7=823543$ words of length seven. It also tests the analytic rate optimizer against a grid on either side of the lower switch. Only the word computation uses exact arithmetic. [Output](verify_subcritical.txt)

## Passage probabilities and variational formulas

* [walk.cpp](walk.cpp) and [lists.cpp](lists.cpp) propagate the fair walk, counting zero digits after each step and killing states above the ceiling. In units $(\log 2)/4$ the centered endpoint at time $i$ with $j$ zero digits is $i-4j$. The upper truncation in the zero count discards probability at most $n e^{-50}$ by a union bound and Hoeffding. The walk ceiling for one name is $(\log n)/2$ in natural units. The list of $n$ names uses three times this ceiling. These computations test the random walk part of the proof. They do not implement the optimal decoder. [Walk](walk.txt) · [Lists](lists.txt)
* [onset.py](onset.py) solves the exponential martingale equation in 65-digit decimal arithmetic for fair digits with small negative drift. For $u=\log(1/\delta)$ it compares both infinite-time survival bounds from the overshoot argument with $2\delta u/\sigma^2$. The actual largest upward increment is below the step bound $(\log 2)/4$. [Output](onset.txt)
* [rates.py](rates.py) checks stationarity, the prefix-mixture cost and direct grids at 204 list and 68 history settings for varying biases. A separate minimization checks 270 confidence crossover settings, including nontrivial mixtures. These are numerical optimization checks. [Output](rates.txt)
* [figures.py](figures.py) samples the analytic normal and confidence profiles in the manuscript. [TikZ data](../curves.tex)

## Posterior integration

[posterior.cpp](posterior.cpp) estimates the mean posterior probability of a rate at most two, when the true rate is uniform on $(0,2)$ and the split is uniform. It is a one-point statistic under insertion. Neither the last-car success probability nor the whole-history affinity equals it. [Output](posterior.csv)

There are 3,000 independent trials per setting, sharing trials across digit counts. Decompose by the first alternative digit from the coarse end. For each alternative, use support boxes for the remaining vector and for its coordinate sum. In a completely feasible box, Jensen and the endpoint secant bound the integral of the reciprocal sum because the remaining error sum is centered. Subdivide ambiguous boxes to depth nine in the initial layer and the first new digit, three in subsequent layers. For these parameters $B\ge5$, so every feasible correction that first differs in a layer $j\ge2$ has rate greater than two. Tiny denominator contributions use the separation bound. If the lower denominator makes the probability negligible or a very large log weight is reached, the remaining upper value uses the partial lower denominator, with zero as the lower probability.

The true tail uses 22 digits below the observation scale. The low and high averages describe the alternative-cylinder approximation with this truncated signal. They omit rounding error and sampling uncertainty. `se_high` is the sample standard error for the high statistic. `pass_low` and `pass_high` compare the corresponding statistics with $1/\sqrt n$. A printed zero at large depth does not resolve an exponentially rare event.

## Actual streets

[streets.cpp](streets.cpp) simulates 10,000 complete jammed streets with common random numbers across cameras. A free interval of length $l>1$ gets its first car uniformly after an exponential wait of rate $l-1$. The two independent residual intervals recurse from that time. The true winner is the largest actual time. [Output](streets.csv)

For each integer base the raw scaled displacement is $aB^{30}$ with $a=\max(4,\sqrt B)$. The decoder uses the spatial indices, discards the two end cars, and divides the scaled noisy gaps by $a$. It rounds both to the nearest integer and requires an admissible signed head. After subtraction, each residual and their sum must be at least $-1/(B-1)$ up to tolerance $2\cdot10^{-10}$. It minimizes the residual sum, scoring zero for an empty set. This fast heuristic is not the Bayes optimizer. Zero in the base column denotes the narrowest interior opening of the exact layout.

The noisy integer head can exceed ordinary machine precision by hundreds of bits. The program stores the head and small offset separately. The only bit-dependent operation of the scoring rule is an optimized exact test of the rounded observed pair. In this test simultaneous zero carries imply all remaining digits are the unchanged admissible suffix. [The independent integer check](head.py) compares the predicate with decoding the rounded integers from scratch. The small offsets and street geometry still use floating point. Eight and sixteen tail digits gave the same hit counts at the two end bases. The sample standard errors are marginal binomial standard errors. The different cameras on the same street are paired.
