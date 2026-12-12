# Strict gain from one more horizontal coordinate

Let U(d,B) denote the optimal flux in total dimension d, including the vertical coordinate. For each row separately, the two certified values below bracket a strict gap. The flux columns are integers in millionths. The comparison uses different budgets for the three rows.

| B | Smaller d | Upper bound on U(d,B) | Lower bound on U(d+1,B) | Added wavevector | Squared length | N | Scale integer | Stretch integer | Maximum tested range | Tests |
|---:|---:|---:|---:|:---|---:|---:|---:|---:|---:|---:|
| 14 | 2 | 1834571 | 1834683 | (1,5) | 26 | 6 | 2379364707 | 1000100 | 566 | 23 |
| 8 | 3 | 1359067 | 1359298 | (4,2,2) | 24 | 5 | 1424817761 | 1000400 | 203 | 80 |
| 4 | 4 | 1107090 | 1107099 | (1,2,3,3) | 23 | 6 | 994270083 | 1000050 | 98 | 83 |

Run `python3 gaps.py` with assertions enabled. The script uses the Python standard library and imports the exact Hermite matrices and positivity checker from `../verify.py`. The expected transcript is in `verified.txt`. All three certificates use integer and rational arithmetic.

## Witness provenance

The profiles were located numerically by varying a single squared frequency over integers from 20 through 41. For each frequency a cubic Hermite profile was optimized by L-BFGS on the lower half, using reflection, 60 geometrically spaced positive knots from 0.01 to 0.5 and a clamped endpoint at zero. The objective was the logarithm of resistance up to an additive constant, with the energy normalization inside the objective. The search used eight-point Gauss integration per interval. This search only selected trial data. Verification does not use floating-point estimates or assume that any of the profiles is optimal.

Each JSON is an array containing knots in units of 10^(-12), a list containing the single integer wavevector, an integer scale in units of 10^(-8), and one row of alternating function values and derivatives in units of 10^(-20). N is the number of equal subdivisions of each Hermite interval. The primal bound uses the actual squared length in the energy, rounded upward in units of 10^(-25), and an upper bound for reciprocal conductivity by expansion about each cell mean with a Bernstein lower bound. Reflection and density of smooth clamped functions justify the resulting lower bound. The profile only needs to be admissible in the larger dimension.

## Why the same profile gives both bounds

The derivative of the resistance gives a trial dual weight proportional to reciprocal conductivity. Here the new squared frequency is absent in the smaller dimension. This leaves enough spectral slack to increase the dual weight. On each cell use the scale times the stretch divided by 10^6 and by the cell mean conductivity, rounded down in units of 10^(-8), obtaining g. This is a freely chosen trial function. For every admissible squared radius t in the smaller dimension the check proves

    integral g² w² ≤ E_{sqrt(t)}(w)

on all clamped profiles by the same Hermite comparison as the main dimension certificate. The two arguments for the interval factor are both one, so each check treats exactly one squared radius. The script enumerates all sums of d−1 integer squares up through floor(max g²), omitting zero. Above that threshold the mass term alone suffices. Thus the dual trial g / integral g gives the upper bound (integral g² + B²/2) / (integral g)² in the smaller dimension. The lower and upper bounds need no hypothesis about the true active set.
