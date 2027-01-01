# 4. Finite verification and checks

This section specifies the calculations in the [proof](README.md). There are two implementations of the final cover, one using signed 128-bit arithmetic on a fixed lattice, the other using Python integers at higher precision. Both implement the same analytic estimates. They share the earlier mathematical inputs and rely on the scalar checks in [constants.py](constants.py).

## Reproduction

Use a clean checkout with the sibling directories under `Geometry` intact. Use Python 3.10 or later, no third-party packages. Run `python -B verify_all.py` from this directory. The [driver](verify_all.py) checks that every stage passes and compares the last two outputs with the recorded logs. Do not disable assertions. The individual commands are listed below in order.

| Directory | Command | What it verifies |
|---|---|---|
| [Dodecagon local stability](../FourierZeros-Dodecagon-LocalStability-20270101/README.md) | `python -B check.py` | Reference root, radial comparison, contact directions |
| [Rotational symmetry](../FourierZeros-RotationalSymmetry-20270101/README.md) | `python -B symmetric.py` | Shared series estimates |
| [Five vanishing moments](../FourierZeros-FiveVanishingMoments-20270101/README.md) | `python -B gap.py` | Earlier variance and phase checks |
| [Global localization](../FourierZeros-GlobalLocalization-20270101/README.md) | `python -B audit.py` | Annulus, first five harmonics and weighted iteration |
| [Sixth moment](../FourierZeros-SixthMoment-20270101/README.md) | `python -B run.py` | Absolute bounds used in Section 1 |
| This directory | `python -B constants.py` | All new scalar estimates |
| This directory | `python -B replay.py` | Full parameter cover, Python implementation |

The Python route suffices. To check the other implementation, use Clang or GCC with C++20, signed 128-bit integers and checked multiplication builtins. Leave assertions enabled.

```sh
clang++ -std=c++20 -O3 -Wall -Wextra cover.cpp -o cover
./cover
clang++ -std=c++20 -O2 -DBLOCKS=32 cover.cpp -o cover32
./cover32
```

On Windows use `.exe` as the executable suffix. The C++ driver takes no arguments. It covers the full parameter region each time.

## Scalar enclosures

[constants.py](constants.py) imports the [integer intervals](../FourierZeros-Dodecagon-LocalStability-20270101/intervals.py) of the first proof and the [harmonic calculation](../FourierZeros-GlobalLocalization-20270101/harmonics.py) from localization. Integer endpoints are in units of $10^{-70}$. The bracket for $k$ is the one checked by the contact calculation. Put $z=k^2/4$, $a=1-1/m$, $m$ between $M$ and $M_*$. Then $0\le a\le .000335$. At degree $j$ in $x$ the coefficient of $F_n((1-a)/(1-x)^2)$ is

$$
\sum_{r=n}^\infty\frac{(-1)^{r-n}z^r(1-a)^{r+1}}{(r-n)!(r+n)!(r+1)}
 \binom{2r+1+j}{j}.
$$

For $n=0,\ldots,7$ and $0\le j\le18$ retain $r\le50$. As in the earlier proof, twice the first omitted majorant is at most $2\cdot4^{51}\binom{121}{18}/(51!)^2<10^{-70}$, also after dropping the factor $1/(r+1)$. Successive terms of the majorant have ratio below $1/2$. Expanding the retained polynomial in $a$ controls cancellation. On $|x|=2/5$ we have $|y|\le25/9$ and $k\sqrt{|y|}<6.4$. The Bessel integral formula bounds $|J_n(k\sqrt y)|\le e^{6.4}$. This also follows by extracting a Fourier coefficient of the complex plane wave. Hence the integrated functions, $B_m$ and $y(J_0(k\sqrt y)-\lambda)$ have modulus at most 2000 there. Cauchy's coefficient bound from degree 19 on is $2000(2/5)^{-j}$. When evaluating on $|x|\le h$, the tail may use the geometric sum, or twice its first term for weights up through two derivatives since $h/(2/5)\cdot(20/18)^2<1/2$.

For the mean derivative use $-\partial_m B_m=y(J_0(k\sqrt y)-\lambda)/m$. Its expansion before division by $m$ drops $1/(r+1)$ in the integrated series and subtracts $\lambda y$. The linear term averages to zero and $2(.86a_6)^2\le EX^2\le W$. Bound terms from degree three by their absolute coefficients times $h^{j-2}EX^2$. The resulting negative mean derivative lies in $(.000180,.000349)$.

### Absolute sums of the higher modes

In `total(n,p,extra,linear)` the first argument is a lower bound on the harmonic index. For a fixed Bessel power $r\ge n$ the largest unsigned coefficient among the indices $n,\ldots,r$ is at $n$. A bound on the contribution of this one index at $h$ is

$$
B_{rn}=\frac{z^r}{(r+1)(r+n)!(r-n)!(1-h)^{2r+2}}.
$$

Multiply by $r-n+1$ to count the indices. For $p=1,2$ multiply also by $(2r+2)/(1-h)$ or $(2r+2)(2r+3)/(1-h)^2$ to majorize derivatives in $x$. The last two arguments add powers of $r+1$ and $r$ respectively. Use terms through $r=30$ and 50 times the single-index bound at $r=31$ with the same weights. Indeed from $r=31$ onwards the ratio of successive single-index upper bounds is below $1/10$ for the orders used here by direct comparison with $4(33/31)^6/((32-12)32(1-h)^2)$. The multiplicity is at most $32$ at $r=31$ and increases by one at each step. The nonnegative coefficient series in $x$ used as majorants also bound the weighted absolute Taylor coefficients by differentiation at $h$.

The nonconstant angular terms in the negative denominator derivative have combined magnitude at most $2\sqrt W$ times `total(6,1,1,0)`. Differentiation in $m$ contributes at most the factor $r+1$. Subtract the value at $x=0$ in each harmonic and apply the derivative bound in $x$. The cost is below $.0000041$, giving the claimed interval for the full derivative.

For replacing $X$ by $V$ the angular Taylor cost per unit $B_2$ is bounded by the sum of absolute second derivatives of the positive-index harmonics. The two signs cancel the Taylor factor $1/2$. Use the coefficient series for $n=6$ and `total(12,2)` for the later multiples. For replacing $V$ by $X_*$ the weighted phase estimate uses the operator $f'(H)+Hf''(H)$ on the unsigned majorant, where $H=2\sum A_i=\max X_*$. This weights the degree-$j$ coefficients by $j^2 H^{j-1}$. The quadratic term at index six uses the special sum in Section 3 with 100 terms and tail at most $4 A_1^2/100$. Use $1-u\le d/1.86$. This gives the bounds $.000163$ and $84\cdot10^{-9}$.

The index-seven estimate in (2) uses the degree-one coefficient times $Y_7$. From degree $i=2$ on use $|X^i-V^i|\le i h^{i-2}(|X|+|V|)|R|/2$, by integrating along the segment and bounding the powers by $h$. Thus after averaging and dividing by the scale one may use $i h^{i-2}\sqrt{W B}$. For the two absolute bounds on $|f_4|,|f_5|$, `total(8,0)` and `total(10,0)` count the discarded modes. The bound on $2|f_6|$ uses the expansion through the quadratic term, with $|(X^2)_6|$ bounded by the low terms and the block convolution sum in the [preceding comparison](../FourierZeros-SixthMoment-20270101/README.md).

## Parameter cover

The box for $(D,t,q)$ is $[0,.511]\times[0,1.05]\times[0,2]$. All initial cuts and endpoints in a subdivision are integers in millionths. Each bisection uses two closed intervals covering the parent, with their shared endpoint included twice. The two geometric cuts $D^2>.2604$ and $Dt>.066$ are tested with lower endpoints. Other exclusions are obtained from (18), (20) or (21). In boxes touching $D=0$ the code only uses inequalities valid for every positive $D$ in the box. It omits bounds with unbounded divisors and uses the relative comparison. The separate normalization proof covers $D=0$ exactly.

The procedure at a node is as follows.

1. Initialize the coefficient bounds $z_j$ for that box and a bound on $S_0/d$. A starting value of $.0002$ for the latter is valid by (5) and (7).
2. Compute (6)–(11) with the current bounds. Evaluate the relative choice of $(C,c)$ in (16), and also the absolute choice wherever $D$ is bounded away from zero.
3. Reapply (5) with the improved $B$ and use (3) and (18). Exclude a contradiction at the fifth harmonic. Evaluate (19)–(21). If an upper bound on a necessarily nonnegative expression is strictly negative, the box is excluded.
4. Otherwise retain tighter bounds on $S_0/d$ and on the first four harmonics. Repeat for a finite number of passes or bisect. An unresolved leaf triggers failure.

For (19) maximize the concave quadratic on the stated interval. In (21) use a lower bound for $y_0$ in the negative term, an upper bound for $A$ in the positive term, and a lower bound for the excess $y-y_0=\max(0,y-1/(KD))$. The lower and upper endpoints of $D$ serve different purposes here. For all expressions, numerical approximations in the logs are informational. Only integer comparisons certify an exclusion.

## Verification records

| Implementation | Frequency blocks | Details |
|---|---:|---|
| [C++](cover.cpp) with [fixed.hpp](fixed.hpp) | 20 | [2,141 analytic leaves and 25 early product cuts](cover-log.txt) |
| Same C++ code with a longer truncation | 32 | [2,131 analytic leaves and 25 early product cuts](other-cover.txt) |
| [Python](replay.py) | 24 | [2,603 leaves including 54 geometric cuts](replay-log.txt) |

The first two rows count all terminal visits to the numerical test, including any parameter-domain exclusions inside that test. The C++ arithmetic uses intervals with units of $10^{-16}$, signed 128-bit intermediates, overflow-checked multiplication and bounded operands for addition. Its square-root seed is corrected and verified by integer squaring. The C++ enclosure requires an upper endpoint strictly below $-10^{-9}$ for the signed tests, with separate failure indicators for infeasible parameters or a violated harmonic bound. A failed margin test forces subdivision. The [scalar log](bounds-log.txt) is shared by both implementations.

The Python replay uses the integer interval class with units of $10^{-70}$. It starts with eight strips in $D$, uses a different splitting order, uses 256 rather than 400 inner terms for the $L_{ri}$ sums and employs the reference moment intervals directly in the absolute mean calculation. It accepts strictly negative upper endpoints. Its reported failures of the necessary inequalities sum to 2,549 nongeometric leaves plus the 54 domain cuts.

The cover verifies the last finite implication of this argument. Both implementations still rely on the mathematical inequalities in the manuscript. Neither is a Lean kernel proof. In particular an error in an estimate shared by them would require correcting that estimate and rerunning the checks.
