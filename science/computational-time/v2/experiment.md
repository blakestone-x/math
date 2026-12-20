# Sampling and finite-size checks

## Protocol

All observations are synthetic. No empirical data or external clocks enter. The independent variables are raw real matrix entries of a qubit effect
$$
X=\begin{pmatrix}a&u+iv\\u-iv&b\end{pmatrix}.
$$
The sign convention on the imaginary component can differ by a reflection from the Pauli-coordinate convention in the overview. This does not affect any comparison.

Generate independent $a,b$ in the unit interval and $u,v$ in the centered unit interval. Accept when both $X$ and $I-X$ are positive definite. This samples affine volume, since $u^2+v^2<\min(ab,(1-a)(1-b))\le1/4$ on the allowed window. The pseudorandom draws in effects.cpp use the top 53 bits of a 64-bit Mersenne Twister output. The seed is $17389315+4951n+\mathrm{trial}$. For the saved data trial indices start at 1,000 for each size $n$. Floating point comparisons use a strict inequality without a tolerance.

For each trial count the comparable pairs among disjoint adjacent pairs before sorting. Sort by trace only to get a topological order. For a new point, search downward from the highest chain layer for the first layer with a predecessor, then insert one layer higher. This gives the same height as the direct maximum-predecessor recurrence. With $h$ nonempty layers of interior points, a path including the endpoints has $h+1$ links. The C++ program compares the two algorithms on 250 small cases with nine heights per case. Both use the same matrix-comparison predicate.

## Independent markers on two routes

Both routes go from zero to $I$. Their markers are fixed independently of the random points. Analyze each route in its own order with its markers included. A direct comparator can use those markers without being required to visit them.

1. The two-step route uses a single marker $\operatorname{diag}(0.9,0.1)$. Each segment has determinant $0.09$, giving normalized duration $0.3$.
2. The four-step route uses four increments with diagonal entries $0.25\pm s$ in opposite order, and real and imaginary off-diagonal entries $\pm s$, where $s=0.2/\sqrt3$. The signs of $(a-0.25,u,v)$ in units of $s$ are $(+,+,+),(-,+,-),(-,-,+),(+,-,-)$. They sum as vectors to zero. Each increment has determinant $0.25^2-3s^2=0.0225$, giving duration $0.15$.

The direct duration is one. The calibrated asymptotic depth ratio of each marked route is $0.60$. Inserting at most three markers changes the direct height by at most three. No predicted duration or continuum metric enters the height calculation.

## Tables

In effects.csv, comparable is a count out of $n/2$, H is the height without markers, Htwo and Hfour are the unrestricted heights with the corresponding markers. The h1 and h2 columns are link counts on the first route. The h3 through h6 columns refer to the second. The c columns count interior sample points in the corresponding intervals.

In summary.csv the sample mean and Monte Carlo standard error of each statistic are computed across independent trial seeds at fixed size. The comparable field is a fraction. The scaled field is $H/n^{1/4}$. The two and four fields are per-trial sums of segment heights divided by Htwo or Hfour, then averaged. The vol2 and vol4 fields are the average interior fraction per segment. The displayed count proxy for a route of $m$ equal-duration steps is $m(\overline{v})^{1/4}$, **after** pooling the fractions across trials and steps. Its target follows from the affine Jacobian. This is not the mean of the fourth roots. The two routes share background samples, so their estimates are correlated.

| Events | Trials | Mean H | Two-step ratio | Four-step ratio |
|---:|---:|---:|---:|---:|
| 512 | 160 | 9.13 | 0.5380 | 0.5399 |
| 2,048 | 100 | 13.28 | 0.5296 | 0.5066 |
| 8,192 | 60 | 19.42 | 0.5305 | 0.4960 |
| 32,768 | 32 | 28.22 | 0.5407 | 0.5097 |
| 131,072 | 12 | 41.17 | 0.5389 | 0.5045 |

At the largest size the depth standard errors are 0.0100 and 0.0126. The pooled count proxies are about 0.6007 and 0.6041. The predicted segment volume fractions are respectively $0.3^4=0.0081$ and $0.15^4=0.00050625$. The latter represents only about 66 expected interior points per segment at the largest size. The visible depth estimates remain well below the limit and do not show clear convergence. Whiskers in the overview are 1.96 standard errors in either direction, a descriptive comparison with no finite-sample coverage guarantee. The asymptotic result rests on the proof.

## A sampler check unrelated to chain height

Integrating the allowed disk of off-diagonal entries gives window volume
$$
|\mathcal W|=\pi\int_0^1\int_0^1\min(ab,(1-a)(1-b))\,da\,db
=2\pi\int_0^1\int_0^{1-a}ab\,db\,da=\pi/12.
$$
For an independent uniform $Y$, conditional on $X$, the probability of $Y<X$ is $(\det X)^2$ by the Jacobian in records.md. Integrating in disk radius squared gives
$$
\int_{\mathcal W}(\det X)^2dX
=\frac{\pi}{3}\int_0^1\int_0^1\left[(ab)^3-(a+b-1)_+^3\right]da\,db
=\frac{\pi}{3}(1/16-1/20)=\pi/240.
$$
Hence a particular ordering has probability $1/20$ and comparability has probability $1/10$. The largest sample group gave $0.100405\pm0.000312$ across the 12 trials. A separate complex Gaussian QR implementation in records_check.py yielded 0.10095 for 20,000 pairs. These check the ensemble. They cannot establish how physical spacetime is generated.
