# Independent adjacent-dimension checks

Run `python gap_crosscheck.py` beside the three JSON witnesses. This second implementation uses standard-library rational and integer arithmetic throughout and imports no other checker. The input convention is that of `gaps.py`.

## Lower bound

For endpoint values a,b and derivatives u,v on a panel of length L, the cubic Bézier control values are a, a+Lu/3, b−Lv/3, b. At squared frequency t, the integral of (w″−tw)²/t gives the full energy by integration by parts. The boundary terms cancel between panels by continuity of w and w′. Thus one may sum upward-rounded integrals of this square even though the alternative positive energy density can have a different integral on each individual panel. The seven equally spaced quadrature nodes integrate these squares exactly, as checked on monomials through degree six. Reflection is included before rounding.

Three steps of affine interpolation give the polynomial on each subcell. Write Q=1+bw²/Ē for the resulting conductivity, where b=B²/2 and Ē is the rounded energy, and set y=1−Q/Q(0) in unit subcell coordinates. Since Q≥1,

[
 rac1Q=rac{1+y+y^2+y^3+y^4+y^5}{Q(0)}+rac{y^6}{Q}
 lerac{1+y+y^2+y^3+y^4+y^5}{Q(0)}+y^6.
]

The checker integrates the polynomial on the right exactly. No series convergence condition is needed. Sum over the reflected widths and invert for the primal lower bound.

## Upper bound

Cell means of Q determine a positive trial step function g by the stated scale and stretch rule. The Cartesian product of nonnegative integer coordinates through floor(max g) covers every smaller-dimension vector up to changes of signs and the cutoff t≤max g². Above this cutoff all terms of the form are nonnegative. The script also confirms absence of the larger-dimension witness frequency from that smaller lattice.

Each candidate t is tested individually using the scalar elimination proof in `../strip_check.md`, with no frequency loss. In brief, on a unit-rescaled cell of length L write A=2tL² and C=(t²−tg²)L⁴. Split the test profile into its cubic interpolant and a clamped residual. The curvature cross term vanishes. Poincaré twice and π⁴>97 give residual coercivity H=97+min(C,0) in squared value. Completing the square on the mixed terms gives lower coefficients C−2C²/H, A and 1−2A²/H on the cubic's squared value, slope and curvature. The script computes Gram matrices exactly, floors matrix entries and subtracts three more diagonal units for a lower bound by diagonal dominance. Scalar elimination subtracts the floor of each pivot correction and the outgoing dimension on the diagonal for the same reason. Positive pivots, early positive definiteness before a nonnegative tail or nonnegative midpoint diagonals after reflection establish the claimed positivity. Finally the script computes the dual quotient and compares the two outward-rounded bounds at each budget.
