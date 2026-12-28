# Fixed fullerene character parameters cannot impose global size ordering

An immediate consequence of the [internally audited Open Problem 5 theorem](README.md), not a separate named conjecture resolution. The source Bille–Buchstaber–Spodarev §5.2 discusses parameter choices intended to preserve an ordering across cage sizes (https://arxiv.org/html/2410.19322v1#S5.SS2).

For any fixed adjacency weight α>0 and degree weight β≥0, write c for the limiting lattice character per dual vertex and c_w>c for the fixed (9,1) tube limit from the parent. At every sufficiently large feasible even n, there is a capped tube at size n with character (c_w+o(1))(n/2+2), while the minimal character among cages of size n+2 is (c+o(1))((n+2)/2+2). Divide the difference by n/2: the limit c_w−c is strictly positive. Thus some smaller cage has strictly larger character than some larger cage for **every sufficiently large adjacent feasible size pair**, for any fixed positive α. A single fixed such character cannot globally sort sizes.

More generally along feasible n'/n→ρ>1, a chosen fixed-width tube at n outranks a uniformly random cage at n' with probability tending to one for ρ<c_w/c, and loses with probability tending to one for ρ>c_w/c. The boundary equality is not resolved. This is a comparison against this tube, not a maximum bound for all smaller cages.

### Exact numerical illustration at the source parameters

For the classical (5,0) capped tube along n=20+10r, take α=1/2, β=1/4. The plane and tube return-count exponential series, after cancelling the common e^(6β), are sums of nonnegative lattice walk counts times α^k/k!. Use the triangular lattice step set ±(1,0), ±(0,1), ±(1,−1). For the plane count endpoint (0,0); for the tube add every endpoint (5j,0), j≠0. Exact recurrence through degree 30 gives common denominator Q=2^30·30!, plane numerator 682258288580106549365647677330634691197440, and additional winding numerator 1023132832616428200506338112565110966564. Both sums are independently reproducible by the recurrence incrementing each endpoint count to its six neighbors per step. The entire positive exponential tail beyond degree 30 for each series is bounded by (32/29)·3^31/31!, since the total k-step walk count is 6^k. Rational comparison gives

1.00149962682 < c_(5,0)/c < 1.00149962683.

Thus asymptotically this tube has larger character than a uniform random cage with 0.1% more atoms, with probability tending to one. Earlier nanotube moment formulas of Bille and coauthors (https://arxiv.org/html/2408.14313v1) and Liu–Xiang–Zou’s local limit (https://arxiv.org/html/2612.14591v1) credited. This is a descriptor-order obstruction, not a statement about molecular energy, behavior at finite C60–C140 sizes, or within-size injectivity.

At α=0 the character is exactly (m−12)e^(6β)+12e^(5β), so it sorts sizes but cannot distinguish isomers of a fixed size. A practical alternative is size-first sorting followed by the character as a within-size feature, without assuming within-size injectivity.
