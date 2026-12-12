# Referee check of the finite-budget lower certificates

I reran lower.py against the two integer tables. The energy and resistance upper numerators agree exactly with lower-results.txt. The claimed lower bounds **11.050157** and **271.652662** also survive an independent integer and rational verification with different polynomial coordinates and a different integration inequality. I found no defect. These are checks of the prescribed inputs, independent of the floating-point optimization used to discover them. I generated the original unrounded seeds, so this is algorithmic independence of the lower check, not independent discovery of the design.

## Reconstruction

Put d=h/Z and t=(z−z_left)/d. The local polynomial w=P(t)/D has endpoint values a/G,c/G and physical slopes b/G,e/G, so the endpoint t derivatives of P are hb,he. The unique cubic with those traces gives the four power coefficients used by lower.py. Reflection preserves continuity of both traces since midpoint slopes vanish. The outer endpoints are clamped and frequencies positive integers. Thus these are admissible H² profiles. Approximation in H² by smooth clamped profiles followed by energy normalization justifies the bound on the smooth supremum by continuity of the one-dimensional resistance.

Writing ||·|| for L²(0,1) in t, the reflected energy contribution is

    2 [d k² ||P||² + 2 ||P'||²/d + ||P''||²/(d³ k²)] / D².

Multiplying the bracket by k²h³Z leaves the three coefficients (kh)⁴, 2(khZ)² and Z⁴. The moment multiplier 420 clears every denominator 1 through 7. The upward rounding before summation gives E/S ≥ actual total energy. Normalizing the true profiles to total squared budget B² makes the true resistance integrand at most E/(E + S B² Σw²/2).

On each subcell the common multiplier (2 cuts)⁶ D² gives A/(a+u(x)), with u the nonconstant polynomial on [−1,1] and a+u≥d_min>0 by the absolute coefficient sum. The exact identity

    1/(a+u) = 1/a − u/a² + u²/[a²(a+u)]

gives the implemented majorant after replacing the last denominator factor by d_min. Even moments of uniform x equal 1/(j+1), odd moments vanish, and 45045 clears the required odd denominators through 13. The reflected length is 2h/(Z cuts). The resistance ceiling and reciprocal floor therefore have the correct direction.

## Independent Bernstein calculation

Run `python3 lower_bernstein.py .` in this directory or substitute the directory containing lower100.txt and lower1000.txt. The independent code reads only those two tables. The four Bernstein controls of w are endpoint value, left value plus d times left slope divided by three, right value minus d times right slope divided by three, and right value. Forward differences times degree give the derivative controls. Squaring uses the binomial product formula and integration averages the controls. The total energy is rounded upward once after exact rational summation. It lies below the first checker's energy ceiling by 269 and 695 units of 10^(-34) respectively, as expected from rounding each mode and cell separately in the first checker.

The normalized denominator controls are rounded down in units of 10^(-15). Nine dyadic subdivisions by de Casteljau with floor at each average preserve a pointwise lower bound because the basis is nonnegative. All leaf controls are positive by explicit check. Jensen's inequality for the convex reciprocal gives an upper integral on each leaf from the average of reciprocal controls, rounded upward to 10^(-15). The independent exact resistance bounds are in lower-independent.txt. Both reciprocal floors match at the millionth. Neither argument was checked in a theorem prover.
