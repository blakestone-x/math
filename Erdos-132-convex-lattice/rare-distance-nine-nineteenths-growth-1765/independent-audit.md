# Independent 9/19 transfer check

**Pass.** This reviews the transfer using the separately reviewed
projected-center envelope, not a second proof of that theorem.

SHA-256 of reviewed sources:
```
b627129cdef1c312ed1ba863bc4feba875c2384140895680e4839f891a473a9a  theorem.md
1939692d860fc99d1f74c090e9c1aa684910ad0cb479621472b2b1538457b265  verify.py
7039be0197ee44e89ca8cc6b4c2cc9d664953fbbd65ce7cf537bf874798fe873  replay.txt
e0c3a8d6f1a7bf0bf8bfd47e2f015b10a793549974acda0ffd2e447dc7c24633  1761 theorem
```

* The pool construction and small-prefix dispatch apply as in 1755.
  The displacement saving before subpower losses is $1/38>1/40$.
  Both shell part powers $61/1000,23/100$ are below $1/4$ and
  below the corresponding minimum shell powers. Rebuilding the
  groups on $m'\gg n/L^7$ sites uses $B=o(m')$ and inherited
  steep degrees and gap bounds. I recomputed the shell ratios at
  the affine endpoints as in the 1755 review, giving respectively
  `−329/19000, −328/59375, −1573/3800000` and
  `−3/475, −1703/3800, −57549/1900000`.
* The 1761 density condition holds even after one 1731 pin:
  relative density is at least a constant times $L^{-3}$ and
  $m\gg n/L$, so the uniform $o(n/L^6)$ loss is $o(dm)$.
  The single-pin estimate needs no owner or inverse-class condition.
  If $\rho-e\ge\kappa$, the retained count is at least
  $n^{\kappa-o(1)}$ and cropping by descending set size gives
  power $\kappa$ without reducing average density. The lower
  union power at that count exceeds the pinned cap by $1/2000$.
  Taking the maximum of the original union parameter with one
  cannot invalidate a lower bound on its power.
* For $\rho\ge49/50$, a separate crop of the original family
  has power $49/50$, even at equality, with margin $87/2000$.
  Thus 1761 is never invoked at or beyond its upper endpoint.
  Below that crop, the only remaining use is for
  $G<\rho<49/50$, strictly inside $(0,1)$. The three affine
  differences between twice the envelope's individual terms and
  $\rho-G$ are nonnegative at both ends of that interval. The
  inequality for $\rho\le G$ is automatic, including zero.
* The larger cap is now the collinear one:
  $5219/26600<199/1000$. The first restriction still has
  strict slack there. Record frequencies in the comparison use
  both orientations; normalization of one orientation is used
  only to obtain the two exponent restrictions. The first collision
  difference is strictly negative on the common subsequence.
  Independently maximizing each other piecewise affine difference
  gives `−4281/9500, −1/2375, −121241/5225000`. The prefix
  needed for the unrestricted corollary exists since $9/19<1/2$.

A cold run of the Python arithmetic checker matched the transcript
byte for byte. These are internal mathematical checks, not formal
verification or a finite-size threshold.
