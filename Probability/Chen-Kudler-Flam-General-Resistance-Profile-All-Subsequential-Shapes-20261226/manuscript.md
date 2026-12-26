# Exact subsequential shapes and nonexistence of a shape limit for metric-measure convergent cell chains

26 December 2026. Candidate companion for independent review. This strengthens the fixed-half cell-chain theorem for Chen–Kudler-Flam Open question 5 (published Ann. Inst. H. Poincaré Comb. Phys. Interact. 7 (2020), 585–664, p659, DOI10.4171/aihpd/95, arXiv1807.08748). Parent theorem exact source: SHA256 160c8f22d948c8951cf7ef3f875a8dce8828bb986f9f72eb1f90c28cc53fc056, "Metric-measure convergence alone does not determine Laplacian growth: an exact three-model cell-chain theorem and counterexample to Chen–Kudler-Flam Open Question 5." Proof of the local layer and moment estimates is in that paper; this companion explicitly derives their uniform applicability and the new general consequences. No additional named problem-resolution count, no ordinary abelian sandpile claim, no external peer review or priority guarantee.

## 1. Arbitrary environments

Fix a finite family of finite connected simple unweighted two-terminal graphs, each with q+1 vertices, terminal graph distance \ell, and e edges, with shared positive integers q,\ell,e. Their electrical resistances r(K)>0 between terminals may vary. Make a bi-infinite chain by choosing an arbitrary (not random, not necessarily stationary or periodic) sequence of these gadgets C_i, i in Z, identifying their left and right terminals with consecutive backbone vertices v_i,v_{i+1}, and making no other identifications. Orientation of any chosen gadget arbitrary. Root at v_0. Let r_i denote block resistance, and 0<r_min<=r_i<=r_max<infinity the family-wide bounds. Every interior vertex gets coordinate \xi=i+1/2 in cell C_i, and \xi(v_i)=i.

Regardless of chosen sequence, rescaled graph distance q d/(\ell m), counting measure 1/m, and normalized degree measure q/(2e m) give the same pointed measured GH limit (R, |.|, Lebesgue, 0). Distance differs from \ell|\xi(v)-\xi(w)| by bounded additive error using terminal cut points; assigning each cell all vertices but right endpoint gives q per cell. Degree masses summed over consecutive cells have exactly 2e per complete block up to O(1) end corrections, since each internal edge contributes two and terminal external incidence is confined to endpoints. Hence both normalized measures converge by Riemann sums, including on bounded balls. Cells or orientations may vary at every index. Finite nested exhaustions of backbone extent m² suffice and do not affect m-particle growth.

Define the backbone harmonic coordinate H_*(i) on integers by H_*(0)=0 and H_*(i+1)-H_*(i)=r_i for all i, extend H_* linearly on each real interval [i,i+1], and define h on graph vertices by endpoint values H_*(i), harmonic interpolation on each cell. As each cell carries a unit current and adjacent currents cancel at every terminal, h is globally harmonic, and h(v)=H_*(\xi(v))+O(1) with uniform error. Edge gradients uniformly bounded by r_max and h grows linearly in |i|. Define scaled resistance profiles
H_m(x) = (q/m) H_*(m x/q), x in R.
Every H_m has H_m(0)=0, and for x<y,
r_min(y-x)<=H_m(y)-H_m(x)<=r_max(y-x).
Consequently the profiles form a precompact family for locally uniform convergence by Arzelà–Ascoli and a diagonal subsequence, and all limiting profiles have the same two-sided slope bounds.

## 2. Exact shape classification

For a continuous profile H with these bounds let a(H) be the unique number in (0,1) with
F_H(a) := \int_{-a}^{1-a} H(x)\,dx = 0.
Indeed F_H(0)>=r_min/2>0, F_H(1)<=-r_min/2<0, and
F_H'(a)=H(-a)-H(1-a)<=-r_min.
The map H -> a(H) is Lipschitz in the uniform metric on [-1,1]:
|a(H)-a(G)| <= ||H-G||_\infty/r_min,
by the preceding slope bound on F and the interval length one.

For any such fixed infinite chain and for each of divisible sandpile, IDLA and rotor-router aggregation, define the scaled shape coordinate X_m(v)=q \xi(v)/m. Then
d_H(X_m(A_m),[-a(H_m),1-a(H_m)]) -> 0.
Here divisible mass m may tend through real values; IDLA m integers and convergence almost surely along the complete coupled sequence; rotor-router m integers for any cyclic rotor orders and initial phases. Moreover the occupied mass measures (final mass for divisible sandpile) and empirical occupied measures for IDLA/RR differ weakly, against compactly supported continuous tests, by o(1) from Lebesgue restricted to the respective moving interval. Divisible sandpile may use support of the odometer, positive final mass support, or saturated set as its shape; these give the same asymptotic moving interval.

Consequently the exact set of subsequential shape limits of all three models is common:
{[-a(H),1-a(H)] : H is a locally uniform subsequential limit of H_m}.
The full limit exists if and only if a(H) is constant on all subsequential resistance profiles. The shape limit is not determined by the measured GH limit alone. Even when the resistance profiles do not converge, the shape may converge if their integrals share the same root. If H_m converges locally uniformly to a profile with constant slopes r_- on negative side, r_+ positive, this reduces to the earlier explicit square-root ratio.

## 3. Uniform local and moment estimates in arbitrary environment

We specify why the earlier proof is uniform, not a stationarity assumption hidden in an extension.

Divisible sandpile: finite support, conservation and M_m=\sum h(v)\sigma(v)=0 used only global harmonicity and connectivity, not identical gadgets. All terminals between extremal toppled terminals v_{-L},v_R topple, and no mass beyond adjacent exterior cells. In a right-side cell C_i, i>=0 and i+1<=R, its flux J_i into the right tail equals final mass there, at least R-i from the saturated downstream terminals. With U harmonic interpolation of u at terminal endpoints, interior \Delta u=\sigma>=0 gives u<=U. Hence J_i<= (u(v_i)-u(v_{i+1}))/r_i, so u(v_i)>=u(v_{i+1})+r_min(R-i). The analogous reversed inequality holds left side. The interior lower bound u>=U-g_C applies with g_C solving -\Delta g_C=1, zero terminals, \max g_C bounded uniformly over finite family. Thus all but O(1) cells at each boundary are saturated; positivity or saturation elsewhere can only lie within those terminal spans and their immediate exterior cells. Constants independent of i and m.

IDLA: all capacities one, exactly m occupied connected vertices, no occupied point beyond terminal span plus one adjacent cell, hence L,R=O(m). Uniform edge and terminal-to-interior coordinate bounds give |h(Y_j)|<=Cj. Stopped harmonic walk bounded until settlement; conditional mean zero. Azuma and Borel–Cantelli give M_m=o(m²) almost surely. For any potential hole v in a cell, use a fixed simple within-cell path from its rootward terminal to v. Finite family gives a uniform path length bound D and maximum degree \Delta. Each successive particle arriving at the occupied rootward terminal before settlement, while v remains vacant, has conditional probability at least p=\Delta^{-D} of following this path until filling a new vacancy in the cell. There can be at most q+1 successes while v persists. Scanning actual attempts and padding after the final attempt or after v fills with independent Bernoulli(p) variables gives the adapted exponential bound P(K actual attempts and v remains vacant)<=e^{q+1}(1-p+pe^{-1})^K as in the earlier proof. Every downstream occupied terminal was settled by a distinct particle and forces an earlier such entrance attempt if the hole persists. Union over O(m) possible cell indices and finitely many vertices per cell with K=C\log(m+2) gives summable probability; almost surely all but O(log m) end cells are fully occupied. No iid or repeat environment assumption enters.

Rotor-router: globally harmonic h and bounded gradients give M_m=O(m) by cancellation of full rotor cycles. A persistent hole has received zero visits; along a path length at most D from nearest rootward terminal to that hole, propagating backward the bound N_z<\deg(z)(N_w+2) on departures (because each neighbor gets at least floor(N_z/deg(z)) departures and total arrivals at w <= N_w+1) gives a uniform bound depending only on D and \Delta. Thus number of occupied downstream terminals bounded when a hole persists, so all but O(1) end cells are fully occupied. No fixed common local rotor order needed.

These estimates are precisely the earlier proofs, with fixed constants replaced by maxima/minima over the finite family. For all models let b_m=O(1) for divisible/RR, O(log m) eventually almost surely for IDLA; the terminal span [-L_m,R_m] then satisfies
m=q(L_m+R_m)+O(b_m+1), L_m,R_m=O(m).
All but O(b_m+1) cells within this span are completely saturated/occupied, all nonzero mass or occupied vertices are within the span plus one exterior cell, and M_m=o(m²) deterministically or almost surely as appropriate.

## 4. Uniform passage to the moving interval

Put A'_m=qL_m/m, B'_m=qR_m/m. Then A'_m+B'_m=1+O((b_m+1)/m). By assigning cells q vertices and uniform h-H_*(i)=O(1), the scaled moment satisfies
(q/m²) M_m = \int_{-A'_m}^{B'_m} H_m(x)\, dx + O((b_m+1)/m).
Indeed q/m² times full block moment \sum_i q H_*(i) equals the mesh q/m Riemann sum of H_m. Profiles uniformly Lipschitz on bounded intervals, so the Riemann error O(1/m); replacing nonfull cells by full ones costs O(m(b_m+1)) in unscaled moment. Terminal end corrections similarly O(m). B'_m may be replaced by 1-A'_m at cost O((b_m+1)/m), since arguments are uniformly bounded. If A'_m slightly exceeds one, clamp to [0,1], changing endpoints by o(1) and moment by o(1). Thus F_{H_m}(A'_m)=o(1), and strict derivative bound gives |A'_m-a(H_m)|=o(1). Likewise B'_m=1-a(H_m)+o(1). Uniform boundary layer o(m), full bulk cells and interior mesh q/m give the Hausdorff and measure statements by direct Riemann sums. No subsequence needed to obtain the uniform moving-profile approximation.

If H_{m_j}->H locally uniformly, continuity of a gives the claimed shape limit. Conversely from any shape-convergent subsequence, compactness extracts a locally uniformly convergent profile along a further subsequence, identifying that shape by the same formula. This proves exact classification.

Moreover a useful structural fact is that the set of subsequential left lengths is always a compact interval, possibly singleton. For consecutive integers m,m+1, the Lipschitz bound on H_* implies
sup_{|x|<=1}|H_{m+1}(x)-H_m(x)| <= 2r_max/(m+1),
by separating the change in scale factor from change in argument. Therefore |a(H_{m+1})-a(H_m)|=O(1/m). Any bounded real sequence with consecutive increments tending to zero has all points between liminf and limsup as subsequential limits: infinitely many crossings of a middle point force distances to it tending to zero. For real masses the integer subsequences already have this same limit set because changing m by at most one changes H_m by O(1/m) on compact x. Hence the stated interval property applies equally to all three models. Roots always uniformly separated from 0 and 1 by the uniform slope bounds.

## 5. Nonexistence on a fixed graph despite measured GH convergence; full exact limit set

Use the two four-vertex four-edge gadgets D and T from the earlier note. D has two parallel length-two paths, r_D=1. T has triangle a-x-y and bridge x-b, r_T=5/3. Both q=3, \ell=2 and e=4.

Choose every negative-side cell to be D. Set N_0=0 and N_j=2^{2^j} for j>=1. For every j>=1 set cells with indices N_{j-1}<=i<N_j to D for odd j and T for even j. This is a single fixed infinite unweighted bounded-degree graph, with both normalized counting and degree measures converging to the same line for all scales m. Define
s_j=floor(sqrt(N_{j-1}N_j)), m_j=q s_j
for j>=2. Then N_{j-1}/s_j ->0 and N_j/s_j ->infty as j->infty. For bounded positive x the scaled cumulative resistance H_{m_j}(x) differs from r_j x, where r_j is the resistance of the jth phase, by at most 2r_max N_{j-1}/s_j once m_j x/q<N_j; for negative x it is exactly x. This is uniform on every fixed compact interval (the initial small positive interval is also bounded by the same discrepancy). Thus odd j profiles converge to H(x)=x on all R; even j converge to H(x)=x on negative side and H(x)=(5/3)x on positive side. The corresponding left endpoint lengths are respectively 1/2 and
a_max=\sqrt{5/3}/(1+\sqrt{5/3}).

All profiles at every scale have H_m(x)=x for x<=0 and x<=H_m(x)<=(5/3)x for x>=0. Consequently a(H_m)>=1/2 and a(H_m)<=a_max, since increasing H on the positive part increases F_H at each fixed a and its root shifts right. Both endpoints are attained as subsequential limits just established. The interval property then proves the exact full set of subsequential limits:
{[-a,1-a] : 1/2<=a<=\sqrt{5/3}/(1+\sqrt{5/3})}.
It is not merely two selected subsequences. For IDLA this holds almost surely, for divisble sandpile and rotor-router deterministically, with the same property for their limiting normalized mass measures. In particular not one of these three growth models has a full scaling limit on this graph, even though the pointed measured GH scaling limit exists and is the ordinary line. The same example gives nonexistence under finite nested approximants as before.

This is a stronger failure than distinct limit shapes on two graphs. Neither local vertex/degree density nor metric scaling nor vertex degree boundedness detects the oscillating resistance profile. No claim about failure of stronger topology controlling limiting resistance or energy forms beyond this explicit classification.
