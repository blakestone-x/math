---
title: "How many poles can four power readings force?"
subtitle: "Finite tests for a measured submatrix of a rational unitary network"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted result.** At just **15 frequencies**, four power readings at each frequency can require at least six determinant poles, even with .001 absolute error per power. A second test needs **10 frequencies** to require four poles at error .003. The benchmarks are the [cold absorption designs](absorption.md). Their nominal scattering laws attain the lower bounds. The measurement needs no phases, reflections or access to auxiliary ports.

The conclusion concerns any **single rational inner matrix** consistent with the readings. There may be any number of hidden channels. Reciprocity is unnecessary. Counts include multiplicity. The data need not identify a unique scattering law, and they cannot establish an upper bound on its order. In particular, the two physically different examples in Section 3 of the absorption paper share a test and have opposite power verdicts.

## 1. Protocol

Drive ports $A$ and $B$ separately and read the powers at $H$ and $C$ for each drive. Normalize to incident power with all other ports terminated. Write $t_{ij}=|S_{ij}|^2$ with **output index first**. For each row and grid the [table](order.txt) gives coordinates $x_i$ and target fractions $r_i$ to eight decimal places. Use these displayed values as exact. At every sample require
$$
 |t_{HB}-r_i|\le e,\quad |t_{CA}-r_i|\le e,
 \qquad t_{HA}\le e,\quad t_{CB}\le e .                            \tag{1}
$$
Include the discrepancy of each measurement from its target and its absolute calibration uncertainty in the same budget $e$. For a nominally zero channel it suffices to have a certified upper bound $e$. Use one complete grid.

| Target row | Compact samples | $e$ | Wide samples | $e$ | Degree at least |
|:---|---:|---:|---:|---:|---:|
| 0 | 15 | .001 | 22 | .0017 | 6 |
| 1 | 10 | .003 | 14 | .0070 | 4 |
| 2 or 3 | 15 | .001 | 22 | .0018 | 6 |

Each true power must be enclosed at the specified frequency. Finite bandwidth, drift and uncertainty in frequency need their own conversion to an error in the pointwise fraction. The result is invariant under a common positive affine frequency map, for example the illustrative complex-envelope scale $5\,\mathrm{GHz}+100\,\mathrm{MHz}\,x$. A set of averaged powers from different matrices need not have this single-matrix interpretation. Failure of (1) is inconclusive.

At nominal settings with zero phase noise, centered poles, nominal damping and no optional flat loss, rows 0 and 1 have $t_{HB}=t_{CA}=|u-w|^2/4$. For rows 2 and 3 the common value is $.995|u-w|^2/4$. Both zero-target transmissions vanish identically. The [checker](order.py) evaluates these values by complex rational arithmetic and rounds to eight places. This rounding is inside every budget. The tests apply to any consistent exact data, without asserting that all fabricated variations in the separate thermal theorem must pass.

## 2. A scalar obstruction from a minor

Use the measured two-by-two minor
$$
 M=S_{HA}S_{CB}-S_{HB}S_{CA}.
$$
The first product has magnitude at most $e$. The second has magnitude between $\max(0,r_i-e)$ and $r_i+e$ by the geometric mean of the two power fractions. Thus
$$
 L_i=\max(0,r_i-2e)^2\le |M(x_i)|^2\le (r_i+2e)^2=U_i .          \tag{2}
$$

Suppose the full determinant degree were at most $d$. Every lower-half-plane pole of $M$ has order at most the order of that pole in $\det S$. Indeed Jacobi's complementary minor identity expresses $M$ as the determinant times a signed complementary minor of $S^{-1}$. The latter is analytic in the lower half-plane since $S^{-1}(z)=S(\bar z)^*$ for a rational inner matrix. The matrix has no upper or real poles and has a finite limit at infinity. Hence $M=A/B$ with polynomials of degree at most $d$, where $B$ has no real roots. Put $p=|A|^2$ and $q=|B|^2$ on the real line. They are real polynomials of degree at most $2d$ and $q>0$. Any consistent network must therefore satisfy
$$
 L_i q(x_i)\le p(x_i)\le U_i q(x_i) .                               \tag{3}
$$

Here is a sufficient test for ruling out (3). Find weights $\lambda_i$ annihilating all polynomial moments of degree through $2d$, and put
$$
 z_i=\begin{cases}L_i&\lambda_i\ge0,\\ U_i&\lambda_i<0.\end{cases}
$$
Multiplying the corresponding one-sided bounds in (3) by the signed weights gives
$$
 0=\sum_i\lambda_i p(x_i)\ge\sum_i\lambda_i z_i q(x_i).
$$
Thus a weighted functional strictly positive on all allowed denominators excludes determinant degree at most $d$.

## 3. Two finite witnesses

For the compact grids of $N$ distinct nodes choose
$$
 \lambda_i=\frac{P(x_i)}{\prod_{j\ne i}(x_i-x_j)},\qquad
 \deg P\le N-2d-2 .
$$
The required vanishing moments follow by taking the coefficient of $x^{N-1}$ in interpolation of $P(x)x^k$ for $0\le k\le 2d$. The checker verifies them again exactly. The polynomial coefficients in ascending powers are

| Row | $P$ coefficients |
|:---|:---|
| 0 | 785584, -1000000, -137714, 21420 |
| 1 | 835052, -1000000, 110001 |
| 2 or 3 | 628374, -169374, -1000000, 94155 |

The real symmetric Hankel matrix
$$
 H_{jk}=\sum_i\lambda_i z_i x_i^{j+k},\qquad 0\le j,k\le d,
$$
is positive definite in all three cases by exact Schur elimination at $d=5,3,5$ respectively. If $b$ is the nonzero complex vector of coefficients of $B$, padded to length $d+1$, the forbidden right hand side is $b^*H b>0$. This proves the compact claims.

For a wide grid with $N=4d+2$ choose alternating signs in increasing frequency order, starting with $-,+,-$ respectively for rows 0, 1, 2. This fixes $z_i$. In addition to the $2d+1$ vanishing moments, impose
$$
 \sum_i\lambda_i z_i x_i^k=a^k\quad (0\le k\le 2d),
 \qquad a=2.75,\ 4.04,\ 2.74
$$
respectively. Exact rational linear solves give the required signs and verify both sets of equations. The forbidden right hand side is now $q(a)>0$. This proves the wide claims.

The grids were selected numerically. The compact design search used the signed interpolation weights and positivity of the resulting Hankel form, searching both node positions and polynomial coefficients. The wide design search used a denser grid, linear inequalities for signed weights and successive tests on negative eigendirections. Only the final rational witnesses matter. No minimal sample count or best noise margin is claimed.

## 4. Reproduction

Run **python3 -B order.py** with assertions enabled in this folder. The script uses the standard library and [data.json](data.json). It prints the [target lists](order.txt) and verifies all polynomial identities, pivot signs and weight signs with rational arithmetic. The displayed coordinates are in the shifted energy variable of the [main paper](absorption.md). The data are simulated. The result gives a lower bound on the rational model order, with no claim about minimum physical equipment or thermodynamic performance.


### Optional calibrated data reader

The [CSV reader](readings.py) tests (1) for all coordinates of a chosen grid. The [example](synthetic.csv) contains simulated row 0 readings. The last column supplies a common absolute uncertainty for the four fractions in that record. If the individual errors differ, use their maximum. Every coordinate must occur once and the first index of each power is the output.

~~~sh
python3 -B readings.py 0 compact --csv synthetic.csv
python3 -B readings.py 1 wide --demo
~~~

The first argument selects the row, the second selects the grid and **--demo** writes a synthetic template to standard output. The reader gives a conditional lower bound or an inconclusive result. It does not validate calibration or establish existence of a compatible model.
