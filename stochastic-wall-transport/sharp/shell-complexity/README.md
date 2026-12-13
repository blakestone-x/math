# Shell complexity at prescribed relative accuracy

Let \(S(B)\) denote the unrestricted optimal vertical heat flux in the
height-one, horizontally \(2\pi\)-periodic stochastic wall-transport design
problem with any fixed positive horizontal lattice dimension, and let
\(n(B,\delta)\) be the least number of distinct positive horizontal radii
needed to attain flux at least \(S(B)/(1+\delta)\). Different profiles at
one radius count once; no restriction is placed on the number of real
stochastic drivers.

The supplement in this directory proves that, for each fixed horizontal
lattice dimension, there are constants \(c,C,\delta _0>0\) such that, for
all sufficiently large \(B\) and
\(0<\delta\leq\delta _0\),

\[
c\log B\min\{\log B,\log(1/\delta)\}
\leq n(B,\delta)
\leq C\log B\log(1/\delta).
\]

Thus the estimates match in order throughout every fixed polynomial
accuracy range. Exact optimizers require \(\Omega(\log ^2 B)\) distinct
radii. A radius budget \(N(B)\) attains asymptotically optimal flux if and
only if \(N(B)/\log B\to\infty\).

The result uses the exponential interior stabilization proved in
[`transport-correction/action-exponential`](../../../transport-correction/action-exponential/README.md).
The precise analytic dependencies are the
[real-variable exponential proof](../../../transport-correction/action-exponential/REAL-VARIABLE-PROOF.md)
and the [attainment/fixed-budget reconstruction](../../../transport-correction/action-rate/INDEPENDENT-RECONSTRUCTION.md).
The lower bound is a positive-Hankel Gram-rank obstruction with kernel
\(\operatorname{sech}^3(x/2)\). The upper bound is a uniform
finite-codimension analytic reduction of the Euler equation followed by
positive Caratheodory elimination in uniformly short logarithmic bands.

## Claim boundary

* The theorem counts distinct radii, not real drivers. Only the exact
  optimizer lower bound transfers to drivers through the separate
  pointwise-orthogonal frame result.
* The constants are not optimized. A sharp constant and a possible
  \(5\log\log(1/\delta)\) correction remain unproved here.
* This is an internally reviewed proof proposal. It has not received
  external specialist review or proof-assistant formalization.

## Files and reproduction

* [`Shell-Complexity.tex`](Shell-Complexity.tex) and
  [`Shell-Complexity.pdf`](Shell-Complexity.pdf): manuscript and source.
* [`INDEPENDENT-REVIEW.md`](INDEPENDENT-REVIEW.md): independent
  reconstruction and objection review.
* [`PRIOR-ART.md`](PRIOR-ART.md): literature boundary.
* [`check_shell_tradeoff.py`](check_shell_tradeoff.py) and
  [`check_shell_tradeoff.txt`](check_shell_tradeoff.txt): exact algebra,
  Gram normalization, shifted-cell coverage, and positive moment
  elimination checks.
* [`SHA256SUMS`](SHA256SUMS): byte-level manifest for the reviewed package.

Run with Python 3.10+ and SymPy:

```bash
sha256sum -c SHA256SUMS
python3 -B check_shell_tradeoff.py | diff -u check_shell_tradeoff.txt -
```

The executable checks are finite consistency tests; the asymptotic theorem
rests on the analytic proof.
