# Exact marked terminal columns through the upper middle deficit band

Use the original notation and hypotheses of [3282][lower]: a finite planar set, top lengths \(D>1>d\), \(p=D^2-1,\delta=1-d^2,\sigma=D-1\), weak minimum \(m\ge m_0=\sqrt{D^2-1/4}-\sqrt3/2\), an original diameter forest with \(h\ge4\) nontrivial components, exactly one bare component, and original retained path order \(R\ge8\). Let \(C\) be the original cut endpoints, \(c=|C|\), and \(n\) the original order.

**Theorem.** If \(4p/5\le\delta\le19p/20\) and \(n\le R+5h-2+c\), two distinct distances are rare. Thus the lower endpoint of the still-open one-bare middle strip advances from \(4p/5\) to \(19p/20\) for this original class, including \(n=25,26\) with or without cuts. The upper slice \(19p/20<\delta<p\) is not asserted.

Suppose failure. The original, no-selected-seam unit ledger and vacancy obstruction from [3282 §1][lower] ([1960 §§1–2][ledger], [3202 §3][vacancy]) apply throughout \(2p/3<\delta<p\), before invoking any strip or column estimate. Thus \(\rho=1,\ g=q,\ i=u=b=w=0,\ j=h-q\) in that notation. Every actual switch and vacant leg is marked, every occupied arm is filled, there are no original hidden leaves or pins, and each vacancy has exactly one true ordinary double. No deletion or subset change is used.

Six induced diameters give \(D\le\sec(\pi/12)<29/28\) by the same head exchange, using \(\cos^2(\pi/12)=(2+\sqrt3)/4>(28/29)^2\). Hence \(p<57/784,\delta<7/100,d^2>93/100\). The same visibility conditions \(D^2<2d^2<1+d^2\) and \(D+d>2\) hold; the latter uses \((19/20)(D+1)<3-D\). Also \(p=m_0(m_0+\sqrt3)\).

The ordinary local scan and shared-slot rules of [2678 §§1–2][cols], [2594 §§2–3][scan] and [2602 §4][terminal] used in [3282 §§2–3][lower] therefore have the same original hypotheses: actual visible high intervals, inside angular order, active fallback via \(D+d>2\), and actual marked flank or filled-arm witnesses even at a bare endpoint. No inherited low-band global theorem is used. Outside the strips, an ordinary column has at most one plus its actual singles (a missing-mark charge is absent here). A special column is a terminal pivot of a multiedge tree, or a bare endpoint. It cannot own an active fallback and would lose its one-unit saving only if one single ties both consecutive original neighbors or a double/exit takes a slot when no single does. The following proof replaces only the old special angle estimate.

## Exact original witnesses

At a nonstar terminal pivot U, use the true terminal leaf mate V. Its interior neighbor P along the original active shore is the opposite corner of the original switch on the three genuine path edges, so VP=1 by its marked flag. The outside neighbor Q at the real component jump is either active (then VQ is a marked vacancy leg) or an actual cut endpoint (then VQ is its original filled arm). The same equations VP=VQ=1 hold at a bare endpoint U with mate V, because both its sides are at original jumps. These are exact unit equations only under saturation. The original neighbor comparison gives \(PQ\le1\) for both types. At a star pivot the two exterior neighbors use its two DIFFERENT leaf mates (one endpoint of the true three-site path for each jump); each of these diameter rays lies strictly inside the local polygon angle by the original crossing argument. Write P and Q for the two original consecutive neighbors in H; all four cross distances from P,Q to the two star leaves are at most one by the source's literal terminal check. Therefore for P its actual unit mate is the FARTHER leaf ray from UP (strict increase of the squared distance with angle within the angle <π), and similarly Q has the opposite farther mate. This reverses the matching along the polygon angle: P, mate-of-Q, mate-of-P, Q.

## Eliminate the lost saving at a nonstar pivot or bare endpoint

A loss would require one single tying both neighbors at d or a double/cut exit tying an opposite neighbor, as in 2678 §2. In the first case use X as the actual single, L=VX≥m0, L≤1, with XP=XQ=d and VP=VQ=1. The two intersections of the circles at X,V have squared separation PQ²=4d²−(L−δ/L)². The positive signed quantity L−δ/L≤1; its negative is bounded by δ/L−L≤δ/m0−m0≤(19/20)√3. Hence PQ²≥4(1−(19/20)(57/784))−3(19/20)²>1, contrary to the terminal check PQ≤1.

In the double/exit case let X be the double or actual exit cut site, P its other actual unit neighbor and Q the actual opposite d-target; thus XP=1,XQ=d,VP=VQ=1,UX=1,UV=D. We have m0≤L=XV≤1 (X not active). In coordinates X=(0,0), V=(L,0), U=(u,v), P=(L/2,±√(1−L²/4)), Q=(q,±√(d²−q²)), u=(L−p/L)/2 and q=(L−δ/L)/2. Thus u<q<L/2. Reflect to v≥0 (allowing collinearity); we never divide by v. The true X and V rays both lie strictly inside the polygon angle PUQ, and since P,Q both strictly to the right of U this requires u<0 (also if the rays coincide, u=0 would be vertical). The upper flank, whether P or Q, is strictly above the line UV at its abscissa, hence has positive ordinate (both abscissas <L). The lower flank lies below UX: for P (abscissa >0) its ordinate is negative immediately; for Q with q≥0 the same. For Q with u<q<0, a positive ordinate would still be above the UX line: |q/u|=(δ−L²)/(p−L²)≤δ/p≤19/20<d and consequently d²−q²>(q/u)²(1−u²)=(qv/u)². Thus P and Q have opposite ordinate signs. The absolute sine-free bound |L−δ/L|≤(19/20)√3 from the previous paragraph gives
PQ≥√(1−L²/4)+√(d²−(L−δ/L)²/4)>√(3/4)+1/2>1,
again impossible. This handles exact double/exit losses independently of the approximate original terminal gains.

## Eliminate the lost saving at a star pivot

Use the actual reversed witnesses above. With the arc from P to Q oriented positively, for span z=UP (or UQ) put b_z=arcsin((z²+δ)/(2z)) for an actual d-tie of the real unit ray and c_z=arcsin((z²+p)/(2Dz)) for its actual corresponding leaf at distance exactly one from that flank. In an actual unit flank of a double/exit instead b_z=arcsin(z/2). The arcsines are the same complementary angles as literal 2602 §4 (inside wedge and both complements in [0,π/2]); a negative gain stays negative, and in the actual unit-flank case the difference is negative. The two gains b_z−c_z sum to the angle φ between the two real star leaves, by their reversed witness order. Since the two leaves are distinct and at least m0 apart, φ≥m0/D by chord ≤ radius times angle.

On each d-tie positive gain, the literal sine difference σ(z−c_*/z)/(2D) is at most σz/(2D) and implies z²>c_*>(57/28)(9/560)>(9/50)², since (D+1)(1−19D/20) decreases in D. The larger sine (z+δ/z)/2 is convex on [9/50,d], with lower endpoint less than (9/50+(7/100)/(9/50))/2<1/2 and upper endpoint 1/(2d). Thus every positive gain has arcsine multiplier at most K=(1−1/(4d²))^(−1/2). Each d-tie contributes at most Kσd/(2D); the summed gains (including the negative alternate flank in a double/exit) are at most Kσd/D.

Now Kd/(2/√3)=(1−δ)/√(1−4δ/3)≤1−δ/4 for 0<δ<.1; squaring the positive sides gives the difference δ/6−13δ²/48−δ³/12>0. Also m0≤2σ/√3 by evaluating m0²+√3m0 at 2σ/√3, so m0/σ=(2+σ)/(√3+m0)≥(2/√3)(1+σ/2)/(1+2σ/3)≥(2/√3)(1−σ/6). As δ≥(4/5)p, δ/4>σ/6. Hence Kσd<m0, contradicting φ≥m0/D. All special star slots save one, including when one attempted slot is a double/exit.

## The original counts

The cut-free case has no strip cost. For actual cuts, the only place [3282 §2][lower] used a smaller numerical band was the marked singleton strip. In that strip both crossed legs at \(d\) would give \(\delta/(p+\delta)>1/2-(p+\delta)/18\) by the exact centered trapezoid identity there. Our bounds give \(1/2-(p+\delta)/18>19/39\), whereas \(\delta/(p+\delta)\le19/39\). The contradiction preserves the entire strip count \(c-q\); every nonsingleton staircase still has \(g=q\) and costs at most \(c_J-1\).

The new special-column argument restores the exact same exterior count \(a+e-(2h-a_\star)\), with \(a=|A|\), \(e\) actual singles and \(a_\star\) original multiedge stars. Let \(F=S\setminus(A\cup C)\) and \(s=|F|\). All pair lengths in \(F\) are at most \(d\); if \(d\) occurs there, it is its diameter and its multiplicity is at most \(s\) by the classical planar diameter theorem of Hopf and Pannowitz. Thus \(\mu_F(d)\le s\) irrespective of the local supported-contact cutoff in 3282. These three disjoint counts give the literal [3282 §4][lower] arithmetic:
\[
 \mu(d)-n\le e-q-2h+a_\star=s-3h+a_\star
 \le n-R-5h+2-c\le0 ,
\]
where \(j=h-q,\ e=s-j,\ a_\star\le h-2,\ a\ge R+3h-4\). This contradicts failure. No claim is made for other bare counts, shorter paths, or the full Erdős problem.

[lower]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[cols]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[terminal]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
