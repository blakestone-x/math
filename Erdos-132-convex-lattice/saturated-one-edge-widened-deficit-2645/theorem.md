# Larger third-distance deficits in saturated no-cut one-edge forests (2645)

Let the diameter graph of \(n\) distinct planar sites have \(k\ge4\) nontrivial components, exactly one \(K_2\) and every other component a path on at least three vertices. Normalize the three largest lengths to \(D>1>d\). Use the named jumps, ordinary sides, doubles and switch marks of [2640][base]. Assume no cuts, pins or selected seams, all original switches marked, and **every jump has its two unit legs and exactly one selected ordinary side**. Thus this is the all-\((2,1)\) saturation of that theorem, not an arbitrary mixed forest. Let \(a_3\) count the three-vertex paths and \(L\) the terminal leaves of multiedge paths having at least two singles. Put \(p=D^2-1,\ \delta=1-d^2\).

**Theorem.** The multiplicity of the third rank satisfies
\[
                        \mu(d)\le n-L-(k-1-a_3)
\]
under either of the following inclusive conditions:
\[
\begin{array}{c|c}
 k\ge4&\delta/p\le49/64\\
 k\ge5&\delta/p\le79/100.
\end{array}
\]
There is no minimum, palette, rank-ratio or ambient order assumption in this theorem. It only concerns this saturation and these numerical ranges.

In the explicit eight-low/factor-two-through-unit/no-seam no-cut setting of [2604][unit] with one \(K_2\) and \(n\ge21\), a unit-rich case saturates. If it has a \((1,2)\) jump, [2640][base] already yields rarity; in the all-\((2,1)\) case at least four components, this packet further reduces the remaining \(d\)-rich branch to deficits **above** the corresponding threshold. No assertion is made here about those larger deficits.

## 1. Geometry and which old premises actually change

Choose a diameter from each of the \(k\) different components. Among their \(k\) cyclic projective gaps one is at most \(\pi/k\). Orient the two vectors across that gap; their vector sum is unchanged by exchanging heads, and both exchange lengths are cross-component and at most one. Thus \(2D\cos(\pi/(2k))\le2\). For \(k\ge4\), \(\cos^2(\pi/8)=(2+\sqrt2)/4\) gives \(D<13/12\) (use \(\sqrt2>407/288\)). For \(k\ge5\), \(\cos^2(\pi/10)=(5+\sqrt5)/8\) gives \(D<263/250\) by \(\sqrt5>8(250/263)^2-5\).

In the respective rows below let \(D_0,\lambda_0\) be the bounds for \(D,\delta/p\), and put \(\Delta_0=\lambda_0(D_0^2-1)\), \(P_0=c_0/C\). The symbols \(\beta\) and \(C\) denote upper caps on a sine and an arcsine derivative, and \(M\) is a lower polynomial factor, not contact counts.
\[
\begin{array}{c|c|c|c|c|c|c}
 k&D_0&\lambda_0&\beta&C&M&c_0=(D_0+1)(1-D_0\lambda_0)\\\hline
 \ge4&13/12&49/64&27/50&6/5&563/200&3275/9216\\
 \ge5&263/250&79/100&523/1000&20/17&289/100&2166399/6250000
\end{array}
\]
The exact rational tests below check in both rows
\[
\begin{gathered}
 D_0^2<2(1-\Delta_0),\qquad
 \lambda_0(D_0+1)<3-D_0,\qquad
 1-\Delta_0>1/(4\beta^2),\\
 (P_0+\Delta_0/P_0)/2<\beta,\qquad C^2(1-\beta^2)>1,\qquad
 \Delta_0<c_0,\qquad C(1-c_0)<1 .
\end{gathered}
\]
Thus \(D^2<2d^2<1+d^2\), \(D+d>2\), and \(\delta<p\). The strict sum follows from \(d^2\ge1-\lambda_0p>(2-D)^2\).

The active shape, unit witnesses and angular order are exactly those of [2640 §§1–2][base], including the unit step inside the lone \(K_2\). Every side is low and every two-step chord is at most one by three disjoint component diameters. The original [1963 exterior comparison][outer] uses unit-disk witnesses but not a deficit bound; the [1899 acute scan][acute] for a unit starting ray uses \(D^2<1+d^2\), and for diameter rays needs no extra scale. Thus the immediate flanks, actual two neighbor slots and shared active fallbacks in 2640 still apply: the fallback comparison only needs the verified \(D+d>2\). No cut, pin, hidden mate or restoration argument enters. Likewise the virtual opposite-shore comparison of [2594 §4 (7)][many] uses these witnesses, the exterior and acute tests, and the two-step bound, not its former specific numerical cap. Inside the active hull its strict-disk argument is unchanged: removing the one or two supported centers does not remove the virtual junction; all remaining active distances to the noncut target are below unit.

For supported pairs the local common-support calculation in [2640 §1][base] gives a putative pair of ties to neighbors with a common support only if
\[
  \delta>\min\{\sigma(\sqrt3-\sigma),\sqrt3-1\},
  \qquad \sigma=D-1 .
\]
This still contradicts the new bands: \((17/10-(D_0-1))/(D_0+1)>\lambda_0\) and \(\Delta_0<7/10\), with \(17/10<\sqrt3\). The strict short-arc clipping and the seam comparison do not use a numerical deficit inequality. The neighboring-pivot single-pair test of [2594 §4][many] also transfers: its local cosine inequalities and separately convex formula use \(D<6/5\); in the case \(\delta\le\sigma\) the mixed corner value is \(D\sigma=p-\sigma\le p-\delta\), strict for the interior angles. In the case \(\delta>\sigma\) both sines exceed \(0.9\sigma\); the tested lower and upper diagonal values are \(<2\sigma^2\) and the mixed values negative, as there. The needed comparison is \(2\sigma^2<p-\delta\), which follows here from \(2(D_0-1)/(D_0+1)<1-\lambda_0\). No use of a prior two-selected-junction leaf test at the widened deficit is necessary, since each jump here has just one selected side.

## 2. New terminal-column margin

Let \(U\) be a terminal path pivot or one of the \(K_2\) endpoints and \(V\) its chosen diameter mate. Its two active polygon neighbors \(P,Q\) obey \(VP,VQ,PQ\le1\) as in 2640, in particular the two neighbors of either \(K_2\) endpoint belong to distinct other components. The diameter ray and any unit ray are inside the active polygon angle. With \(z=UP\) or \(UQ\), for a unit ray tying this neighbor at \(d\), the complementary-angle comparison as in [2640 §2][base] has sine difference at most
\[
              \frac{\sigma}{2D}(z-c_*/z),
 \qquad c_*=(D+1)(1-D\delta/p)>c_0>0 .
\]
The last strict inequality follows by bounding \(\delta/p\le\lambda_0\) and noting \((D+1)(1-D\lambda_0)\) strictly decreases for \(D\ge1\). If the sine difference can be positive then \(z^2>c_*>\delta\), so the sine \((z+\delta/z)/2\) is at most \(1/(2d)<\beta\), by monotonicity up to \(z=d\). An upper factor for a positive angle difference is therefore \(C\); a negative angle difference is no larger than its sine difference. These facts alone give the uniform one-neighbor upper bound \(\sigma(Cz-c_*/z)/(2D)\), since \(C\ge1\).

Suppose one single ties at \(d\) both neighbors, of spans \(z_1\ge z_2\). The two complementary-angle differences sum to zero. The uniform bound gives \(P_*=z_1z_2\ge c_*/C>P_0\). Because \(z_i\le d<1\), both spans now lie in \((P_0,d]\). Convexity of \(z\mapsto(z+\delta/z)/2\), the checked upper bound at \(P_0\) and the bound \(1/(2d)<\beta\) at \(d\) give sines **strictly below** \(\beta\) on both sides. This application is not circular: the earlier positive-difference derivative bound used \(z^2>c_*\), not \(P_0\). The neighbor rays straddle the single ray within a strict convex angle, so, writing \(r=z_2/z_1\in(0,1]\) and \(K_0=4(1-\beta^2)\),
\[
           PQ^2>P_*(r+1/r-2+K_0).
\]
If \(z_2^2\ge c_*\), then \(P_*\ge c_*\) and \(K_0>M\). If \(z_2^2<c_*\), then \(z_1^2>c_*\) (otherwise both original angle upper bounds are nonpositive, one strictly). Retain the sharper signed factors in the sum:
\[
  0\le C(z_1-c_*/z_1)+(z_2-c_*/z_2)
  \quad\Longrightarrow\quad
  P_*\ge c_*\frac{Cr+1}{C+r}.
\]
The exact [verifier](verify.py) checks the polynomial
\[
   (Cr+1)\big(r^2+1+(K_0-2)r\big)-Mr(C+r)>0
\]
on the entire closed interval \([0,1]\). Substitute each of the 32 closed subintervals into a cubic in a unit variable and change to its Bernstein basis with rational arithmetic. Every coefficient is positive, with row minima \(17629/4800000\) and \(14407/4080000\), respectively. This handles equality endpoints and gives \(PQ^2>c_*M>1\) in the mixed case as well (the rational margins \(c_0M\) are \(73753/73728\) and \(626089311/625000000\)). This contradiction precludes a single using both slots at a special center.

For a double's assignment to an outside neighbor, the opposite neighbor sees that double at unit, so its sine comparison uses \(z/2\) and is at most \(-\sigma/2\) in angle difference exactly as in 2640. Any positive contribution on the target side is at most \(C(1-c_*)\sigma/(2D)<\sigma/2\). Thus it also cannot use such a column. This proves the same one-unit saving at every path terminal pivot and at each of the bare edge endpoints without relying on the previous deficit threshold.

## 3. Account and exact high-deficit control

Use the slot assignments of [2640 §2][base] with Section 2 above replacing only its angular saving. There are no unmarked legs or switches here. Each possible active fallback still belongs to a multiedge terminal leaf with no single and no ordinary double assignment; the bare-end leaf has no shared-mate fallback. The active and mixed budget is thus \(t+e-(2k-a_3)-L\), with \(t\) actives and \(e\) singles. For supported-only contacts use [2640 §3][base] in its **one-selected-side** cases: each path component jump costs at most two, and the two jumps incident to the lone \(K_2\) together cost at most five, with shared repeated extrema paid only once. The bracket and common-support prerequisites for those explicit subcases were verified in Section 1. Neither the two-selected-side leaf test nor a pin lemma is used. Consequently supported-only cost is at most \(2k+1\). Since \(n=t+e+k\) in this profile, the sum is \(n-L-(k-1-a_3)\) as stated, with diameter rare by the forest.

The [control checker](controls.py) is an exact geometry control at the **stronger** deficit, not a small-palette model. The configuration has four nontrivial components \(P_3+P_3+P_3+K_2\), 21 sites, four \((2,1)\) vacancies, neither cuts, pins nor seams, and seven diameter and 22 unit pairs. Here a \(P_3\) has no original switch to mark. Put \(u=1/\sqrt{10},D=10u/3,\rho(x,y)=(x,D-y)\). Start from the six \(W,R,A,N,B,S\) positions of [2613][control]. Let \(V=(\sqrt{37/45}-u,D/2)\), \(g=3/25\),
\[
 L'=(V_x-\sqrt{D^2-g^2},D/2+g),\qquad M'=\rho(L').
\]
These are the two new leaves of the pivot \(V\). With \(E=(L'-S)/|L'-S|\), \(a=(D^2+|L'-S|^2-1)/(2|L'-S|)\), define \(T=S+aE+\sqrt{D^2-a^2}\,JE,\ P=\rho(T)\), where \(J\) rotates counterclockwise a quarter-turn. Thus \(ST=AP=D,\ TL'=PM'=1\) by the circle intersection and reflection. The diameter identities \(WR,AB,NS\) are unchanged from 2613, and \(VL'=VM'=D\) by construction. The unchanged active units \(WB,WS,RA,RN\) and \(VA=VS=1\) from \(V\)'s former two-circle junction give eight active units.

Active order is \(W,N,T,V,P,B,R,S,L',M',A\), and the diameter list starts at \((A,P),(A,B),(W,R),(N,S),(T,S),(V,L'),(V,M'),(P,A)\). In that order all 165 triples are strictly convex by the checker. The left-normal midpoint-perpendicular unit intersections on oriented sides \(AW,RS,SL',M'A\) give the four named doubles \(H_0,\ldots,H_3\) and eight exact support units. The six singles \(E_0,\ldots,E_5\) have respective supports \(A,S,W,R,A,S\), with unit-circle rational half-angle tangents \(45/100,-45/100,95/100,-95/100,37/100,-37/100\) using the rational displacement \(((1-r^2)/(1+r^2),2r/(1+r^2))\). These give six more exact units. No high equality rests on interval inclusion.

The checker gives \(1931/2000<d<483/500\), with only the reflected equal pairs \(AE_2,SE_3\) above the lower endpoint, so \(\mu(d)=2\). The resulting deficit lies above \(p/\sqrt3\) and below \((49/64)p\). Thus this control is in the widened band and cannot satisfy 2640's original numerical cutoff; it does not falsify rarity. The weak minimum and factor-two also hold by the checker's strict interval bands and six-rank chain, but the 91 strictly separated lows explicitly fail the small palette. All 181 low pairs, hull incidence and exact upper/lower rank assertions are checked from rational square-root enclosures.

Run **sha256sum -c 2645.sha256**, **python3 -IB verify.py | diff -u replay.txt -**, and **python3 -IB controls.py | diff -u controls-replay.txt -**. The first verifier confirms the rational endpoint bounds and exact Bernstein positivity; the core angular replacement and supported contact accounting are analytic. The separate control cannot prove nor refute any assertion beyond its checked scopes.

[base]: https://github.com/blakestone-x/math/blob/aec7c6510c9f11794b65b5e963c9415347e423dd/Erdos-132-convex-lattice/saturated-no-cut-one-edge-third-rank-2640/theorem.md
[unit]: https://github.com/blakestone-x/math/blob/79800928ee8716c3f75046a90ed2e5a04a015760/Erdos-132-convex-lattice/eight-low-full-vacancy-unit-count-2604/theorem.md
[many]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[outer]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[acute]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[control]: https://github.com/blakestone-x/math/blob/c3b9a4b41384b6dfe559e36c1d1c74a9c9114a1e/Erdos-132-convex-lattice/twentyone-saturated-mixed-forest-scale-barrier-2613/theorem.md
