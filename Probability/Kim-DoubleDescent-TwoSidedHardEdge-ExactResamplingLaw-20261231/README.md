# Exact two-sided hard-edge law for resampling nearly interpolating Gaussian least squares

When Gaussian-design linear fits are only a fixed integer number of dimensions above or below interpolation, replacing a fixed number of observations has a full non-concentrating random separation law. The two sides have exactly the same limiting distribution, including the square interpolation threshold and arbitrary centered finite-variance label noise.

For integer gap D>1 and r replacements, the critical mean separation/variance ratio is r/(D+r−1), rather than extrapolating the proportional formula with r/(D+r); this distinction concerns nonuniform critical asymptotics, not a contradiction of the proportional result. The distribution remains meaningful when D=0,1 and mean errors diverge.

- [Paper PDF](paper.pdf)
- [Exact proof](paper.md)
- [Primary antecedents and scope](RELATED-WORK.md)
- [Reproducible diagnostic](Diagnostics/replay.py) and [results](Diagnostics/replay.log)

Gaussian features; fixed integer offsets and replacement counts; no claim about arbitrary covariance, ridge-scale or general convex/neural models.
