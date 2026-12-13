# Independent audit: simultaneous extremes

**PASS.** Reviewed `theorem.md` SHA-256
`91247c37a7e639986a13d1c87c41a4898a6d23ce8a50b1998d2c01219f5d930c`.

The [journal version](https://doi.org/10.1007/s10474-025-01562-y)
(p. 3) and [arXiv v5](https://arxiv.org/pdf/2505.04283v5)
both state Proposition 1.5, its 9/8 consequence and Problem 1.6
on the exact limsup. Section 2.3 of v5 uses consecutive inner-ring
vertices in counting the minimum. The present even construction
instead has the nearest outer vertex on either side of each inner
one. This is a lower bound for every sufficiently large size, not
an optimum or priority certification.

For even m both rings have antipodes; the extrema of the mixed
angles are θ and π−θ, each attained twice at each inner point.
Substitution gives mixed squared lengths 1−2r and 1. The radius
inequality r>.45 follows from 1−1/12>.95². The outermost
remaining competing chord is handled by the displayed quartic,
with positive factor already at c=6/7. For mixed competitors
cos θ−cos 3θ=4c(1−c²); using r<1/2 gives the positive margin
(1−c²)(2−1/c²) against the inner antipodal square. Thus the
first and third ranks each have only m/2 pairs. The patch creates
no ties at any of these ranks: its radius is below
3π(√n+1)/n<.1 for n≥10,000 and its nonzero lengths are ≥δ.

On completing a shell h the exact gain is 18h−6. In a partial
shell the losses from three per added point are at most six
corners plus the missing predecessor at the start. Rounding m
by at most one gives 12q≤L²+24L/7+24≤(L+4)². The shortest
count then loses at most 4+4+10=18 in addition to 3L/7;
the second-largest loses at most 3 in addition to 3L/7.
These are analytic all-size checks; `audit.py` independently
checks rational margins and counts every partial hexagon through
67,951 sites by direct lattice adjacency. Run with
`python3 -B audit.py` (assertions on). This is not a
counterexample to Erdős–Pach.
