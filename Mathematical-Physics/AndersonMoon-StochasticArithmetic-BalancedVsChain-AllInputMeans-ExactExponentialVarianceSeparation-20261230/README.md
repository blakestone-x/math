# Balanced versus linear stochastic multiplication, all fixed input means

A strictly positive exact exponential covariance and variance ratio exponent for complete balanced versus chain multiplication along n=2^m, at each common input mean a>0. The same comparison applies to every fixed nonzero finite nonnegative sampling measure and long-run variance coefficients.

Primary source: Anderson and Moon, *Mean-level arithmetic computation via stochastic reaction networks*, arXiv:2611.11069v1, §6.3.2 after Theorem 6.14/Table 2. Their small-mean comparison (a≤1/2), covariance recurrence, and balanced exponential bounds are credited. This extends the asymptotic comparison to all positive means. See manuscript.pdf and manuscript.tex.

The exact chain companion is pinned at https://github.com/blakestone-x/math/tree/ca4b8f9c30e616a8389e146b6ad3f37d824aa751/Mathematical-Physics/AndersonMoon-StochasticArithmetic-MultiplicationChain-SharpBesselPhase-AllStationaryCovarianceAndReadout-20261230 .

Run python3 verify_comparison.py from this directory. Only Python standard library dependencies. The finite intermediate-parameter proof is computer-assisted using rational/integer assertions, not numerical samples and not a Lean proof. The receipt is certificate.log. The two tails are analytic.

Two independent internal mathematical audits passed, with independent exact certificate replay. This is not peer review, absolute priority verification, every finite n comparison, arbitrary multiplication topology, nonlinear CLT, or engineering performance claim.
