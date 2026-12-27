# A two-material plate with contrast 20

**Research draft · 27 December 2026.** This is a lower-contrast alternative to the [rectangular bridge](../bridge/README.md). It uses the same dimensions, source and isothermal bottom boundary with all other boundaries insulated. All lengths are in one common unit.

On the rectangle $0<x<32$, $0<y<16$, put conductivity 20 on $x<4,y<12$ and $x>6,y>1$. The rest has conductivity one. Change just $4<x<6$, $8<y<12$ from 1 to 20. This adds a bridge of area 8, or exactly $1/64$ of the plate. The load is fixed at unit generation per volume. The temperature and normal heat flux are continuous across interfaces.

**Result.** The maximum rises by more than 5.37% and the spatial average falls by more than 4.4%. Extrusion through any thickness with insulated broad faces gives the same conclusion by uniqueness.

## Certificate

The level-set and complementary-energy proof in Sections 2 and 3 of the [bridge note](../bridge/README.md) applies without change. Its isothermal constants depend on the box, the unit source and the conductivity lower bound, all unchanged here. In each sample the rational energy checker verifies an error norm less than $0.006$. The baseline trial field is at most 19.913 everywhere. The modified field is above 21.023 on $[0,1/16]\times[16-1/16,16]$, a square of area $1/256$. The trial bounds use the convex hull of the Bernstein coefficients and exact restriction to the square. Thus

$$
 M_{\rm old}<19.913+3(0.006)+1/512,\qquad
 M_{\rm new}>21.023-3(0.006).
$$

Their ratio exceeds 1.0537. The before and after mean temperatures are respectively greater than 15.672 and less than 14.968 by the energy bounds.

Run **python3 -B verify.py** in this folder with NumPy, SciPy and assertions enabled. The generator uses floating point to find the trial polynomials. The [checker](certificate.py) verifies the stated inequalities using exact arithmetic on their rounded coefficients. The [log](results.txt) records the result. This example has no claimed optimality and assumes ideal bonding and isothermal cooling. In particular the finite cooling estimates for the other bridge geometry do not transfer automatically.
