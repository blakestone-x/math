# Strict original high ratio gives minimum rarity in a short saturated one-edge forest (2666)

Let \(S\) be \(n\) distinct planar sites whose diameter graph, apart from isolates, has \(k\ge3\) components, one \(K_2\) and \(k-1\) actual paths on at least three vertices. Use the jumps and marks of [2640][slots]. Assume there are no cuts, pins or selected seams, every original switch is marked, and every jump has **both unit legs and exactly one selected ordinary side**. Normalize the three largest lengths to \(D>1>d\), let \(m\) be the minimum, and put \(p=D^2-1,\delta=1-d^2,\ s=\delta/m\).

**Theorem.** If \(n\le5k+1\), \(\delta\le p\) and \(s+m>\sqrt3\), then the minimum occurs on at most \(n\) pairs. The diameter is also rare. There is no \(D+d>2\), minimum-to-seam, palette or rank-ratio hypothesis. In particular this treats the strict original high ratio for \(n=21,k=4\) in the stipulated saturation. The high-deficit condition \(\delta\ge p\) also gives two rare distances by the separate public [2199][forest] classification; we do not use it to assert minimum rarity outside the displayed range. The original low-ratio branch \(D+d\le2\) is not resolved here.

## 1. Scale and the minimum pairs between active sites

Exchange heads of diameters in three different components across their smallest projective gap, as in [2640 §1][slots]. Both exchanged cross lengths are at most one, giving \(D\le2/\sqrt3<5/4,\ p\le1/3\). Thus \(d^2\ge2/3\). We have \(m<1/4\): the concave \(x(\sqrt3-x)\) is strictly greater than \(1/3\) throughout \([1/4,1]\) by its two endpoint values, whereas \(m(\sqrt3-m)<\delta\le1/3\). In particular,
\[
 s>\sqrt3-m>29/20>D,\quad \delta>m^2,\quad m<p/D,\quad D-d>m .
\]
For the last inequality use \((D-d)/m=(p+\delta)/(m(D+d))\ge2s/(D+d)>1\).

The only possible active minimum pairs are sibling leaves of a \(P_3\), meaning its two degree-one neighbors of the same pivot. For active \(X,Y\) without a common diameter mate, the pairwise argument of [2106 §1][minimum] gives \(XY\ge p/D\) unless itself diametral: choose diameter mates \(U,V\). The four sites are distinct, and \(XV,YU\le1\). If \(UV\le1\), Ptolemy gives \(D^2\le XY\cdot UV+XV\cdot YU\le XY+1\). If \(UV=D\), projections onto \(UV\) give \(XO\)-coordinate at least \(D-1/(2D)\) from \(U\) and the \(Y\)-coordinate at most \(1/(2D)\) from \(U\), so \(XY\ge D-1/D=p/D\). Here the projection coordinate is measured along the line from \(U\) to \(V\). As \(m<p/D\), neither case can be a minimum.

For two active sites at distance \(m\) with a common diameter mate, if they are not both leaves, there is a three-edge diameter path \(P,U,T,V\) with \(PT=m\) and \(z=UV\). These are actual distinct vertices of a path. The same-path two-step pair \(UV\) is neither diametral nor an original unit switch, so \(z\le d\), by the original mark word. The two end diameters cross. In the standard same-side frame of [2106 §1][minimum], put
\[
 T=0,\quad U=(D,0),\quad
 P=D(1-\cos\alpha,\sin\alpha),\quad
 V=D(\cos\beta,\sin\beta).
\]
Then \(m=2D\sin(\alpha/2)\), \(z=2D\sin(\beta/2)\) with positive half-angles, and
\[
 p\le D^2-PV^2
     =2mz\cos((\alpha+\beta)/2).
\]
Here \(PV\le1\) by the absence of a diameter four-cycle. Splitting the cosine, moving its negative sine-product term to the left, and squaring gives the exact inequality
\[
 (p/m)^2(1+p)\le z^2(4+3p-m^2-z^2).
\]
To check the cancellation, put \(q=p/m\). Squaring \(q+mz^2/(2D^2)\le2z\sqrt{1-m^2/(4D^2)}\sqrt{1-z^2/(4D^2)}\) and multiplying by \(D^2\) cancels \(m^2z^4/(4D^2)\); the remaining cross term is \(p z^2\). The right side increases with \(z^2\le1\), so using \(z^2\le1-\delta\) yields
\[
 (p/m)^2\le 3(1-\delta)+\frac{(1-\delta)(\delta-m^2)}{1+p}
       \le F(\delta),\qquad
 F(x)=3(1-x)+\frac{(1-x)(x-m^2)}{1+x}.
\]
The last inequality uses \(p\ge\delta>m^2\). On \(x\ge0\) the derivative is
\[
 F'(x)=-3+\frac{1-2x-x^2+2m^2}{(1+x)^2}<0.
\]
At \(\delta_0=m(\sqrt3-m)\), direct substitution gives
\[
 F(\delta_0)=(\sqrt3-m)^2-
                    \frac{2\delta_0(\delta_0-m^2)}{1+\delta_0}.
\]
Since \(\delta>\delta_0>m^2\), this contradicts \(p/m\ge s>\sqrt3-m\). Thus only sibling leaves remain, at most one pair per \(P_3\) component. This argument uses the exact original two-step length bound, not a replacement by an estimate at a different spacing.

If an inactive site \(X\) is at \(m\) from an active \(Y\), it sees each diameter mate of \(Y\) at distance at least \(D-m>d\). It is inactive, so all those distances are exactly unit. At a pivot this would be a selected seam, which is absent. Therefore a mixed minimum pair uses an active **leaf**, and its actual mate is a unit support of the inactive member.

## 2. Minimum pairs inside the supported layer

Let \(t\) be the number of actives, \(j=k\) the number of doubles and \(e\) the number of singles, so \(n=t+e+k\). This count uses the actual active unit-intersection arcs [2640 §1][slots], not a possible-support count: no cuts or pins, no selected seams, no triple tight centers, and exactly one selected ordinary side per jump. Doubles have two supports at the ends of their low ordinary side. Every other supported isolate is in the group at its sole active support; let \(g\) count the nonempty single-support groups.

The following argument is the supported part of [2619 §2][high] in our numerical range, without its cut, pin or short-seam premises. Any minimum pair \(X,Z\) of supported isolates must have a common support. Otherwise take a support \(U\) of \(X\) and \(V\) of \(Z\); crossed distances \(UZ,VX\) are at most \(d\). With \(X=0,Z=m\,e_0\), subtract the two squared-distance inequalities to obtain \(U\cdot e_0\ge(m+s)/2,\ V\cdot e_0\le(m-s)/2\). Their separation exceeds \(D\), impossible.

A double \(X\) cannot have an inactive minimum neighbor \(Z\). Let \(U,V\) be the two supports, with \(U\) a shared support of \(X,Z\), and put \(x=UV\le d\). Distinct points unit to both are the two circle intersections with separation \(2\sqrt{1-x^2/4}>1\). Thus \(VZ\le d\). In their midpoint frame \(U=(-x/2,0),\,V=(x/2,0),\,X=(0,\sqrt{1-x^2/4})\) up to reflection. For \(Z=X+m e_0\), the unit distance \(UZ=1\) gives
\[
 (e_0)_1\le \sqrt{1-x^2/4}\sqrt{1-m^2/4}-mx/4 .
\]
Indeed the component of \(e_0\) along the unit vector \(X-U\) is \(-m/2\), and the remaining orthogonal component has absolute value \(\sqrt{1-m^2/4}\). Subtracting the crossed squares, \(1-VZ^2=2xm(e_0)_1\), gives
\[
 s\le \sqrt{4x^2-x^4}-mx^2/2
 \le\sqrt{4d^2-d^4}-md^2/2
 \le\sqrt3-m(s/\sqrt3+d^2/2)<\sqrt3-m.
\]
For the second step the function of \(x^2\) is increasing on \([0,1]\), as its derivative is at least \(1/\sqrt3-m/2>0\). The third step takes the concave tangent of \(\sqrt{4u-u^2}\) at \(u=1\), with \(1-d^2=sm\). Finally \(s/\sqrt3+d^2/2>1-m/\sqrt3+1/3>1\). This contradicts the strict high ratio.

It follows that the inactive minimum edges live entirely inside the \(g\) singleton-support groups. Each group lies on the unit circle about its support, within the unit disk of a different active site, hence in an arc of width strictly below \(\pi\). A minimum chord joins consecutive group members, since any intervening member would see an endpoint strictly closer. A group of \(r\) actual sites costs at most \(r-1\) pairs. Thus the supported layer costs at most \(e-g\), with no double counted again in a singleton group.

## 3. Pay the leaf minimum pairs and the exact population corner

Write \(a_3\) for the number of \(P_3\)'s and \(J=t-(3k-1)\), so \(e=n-4k+1-J\). First suppose \(m\le w:=\sqrt{D^2-1/4}-\sqrt3/2\). For a mixed minimum at an active \(Y\) with diameter mate \(V\), the angle of its ray to \(YV\) has cosine at least \((p+m^2)/(2Dm)\). Since \(m\le w<\sqrt p\), this is at least \((p+w^2)/(2Dw)=\sqrt{D^2-1/4}/D>\sqrt3/2\). Two such inactive neighbors would be at angle less than \(\pi/3\) about \(Y\), contradicting their minimum separation. This is the local active-incidence argument of [2106 §1][minimum], with no pairwise sibling hypothesis. There are \(2k\) actual leaves (including both endpoints of \(K_2\)); all pivots have no mixed minimum by §1. Thus \(2k+a_3\le3k-1\le t\) pays all active and mixed minimum pairs, while \(e-g\le e+k\) pays the rest. In particular the equality \(m=w\) is covered by this strict angle margin.

Now suppose \(m>w\). Debit each mixed minimum pair to the **actual mate** \(V\) of its active leaf. Let \(s_V,d_V\) be the numbers of singles and doubles supported by \(V\), respectively. If \(V\) has at most one terminal leaf as a mate, the debit is at most \(s_V+d_V\). Only a \(P_3\) pivot has two leaf mates. At most one supported site can be at \(m\) from **both** those leaves: such sites are on the perpendicular bisector line through \(V\), and its two unit positions about \(V\) are antipodal, whereas all isolates are within \(d<1\) of one another.

If the two leaves themselves form a minimum pair, no such shared site occurs when \(m>w\). Otherwise it would be the third point of an equilateral triangle of side \(m\) on the leaf chord. The pivot lies on its bisector at height \(\sqrt{D^2-m^2/4}>1\) above the chord (since \(p>m^2\)). The opposite equilateral point is farther than one from the pivot. The same-side one is unit to the pivot only if
\[
               \sqrt{D^2-m^2/4}=1+\sqrt3\,m/2,
\]
so \(p=\sqrt3 m+m^2\), equivalently \(m=w\), contradiction. Thus at such a pivot the mixed debit **plus** its possible sibling minimum pair is at most \(s_V+d_V+1\), whether or not the sibling pair is present. Summing counts each single once and each double twice via its actual supports. It gives at most \(e+2k+a_3\) active and mixed minima. Together with §2 this yields
\[
       \mu(m)\le 2e+2k+a_3-g\le 2n-5k+1-2J-g.
\]
For \(n\le5k+1\), this proves \(\mu(m)\le n\) if \(J\ge1\) or \(n\le5k-1\). In the remaining \(J=0,n=5k\) case, \(e=k+1>0\) so \(g\ge1\) pays the extra. In the remaining \(J=0,n=5k+1\) case, \(g\ge2\) already suffices. If \(g\le1\) there, \(e=k+2\ge5\) forces \(g=1\) and all the \(e\) singles are at one actual support center. If it has two leaf mates, its mixed-plus-sibling cost is at most five (at most two intersections per leaf, and one sibling pair), below its allowance \(e+d_V+1\ge6\). If it has just one leaf its cost is at most two, and with no leaf it is zero, again saving at least one from the allowance \(e+d_V\). This additional actual saving pays the only uncovered unit. The diameter forest has fewer than \(n\) edges, completing the two-rare assertion. No minimum on a seam-deleted subset was used.

## 4. Exact strict-high control even when \(D+d<2\) and \(m>w\)

For geometric nonvacuity use \(p=61/2000,\ D=\sqrt{1+p},\ u=\sqrt p/D\), reflection \(\rho(x,y)=(x,D-y)\), and
\[
 W=(0,0),\ R=(0,D),\ A=(-u,p/D),\ N=(u,p/D),
 \ B=(u,1/D),\ S=(-u,1/D).
\]
Set \(V=(\sqrt{1-((1-p)/(2D))^2}-u,D/2)\), \(h=13/125\),
\(L'=(V_x-\sqrt{D^2-h^2},D/2+h)\), \(M'=\rho(L')\).
With \(E_0=(L'-S)/|L'-S|\) and \(a=(D^2+|L'-S|^2-1)/(2|L'-S|)\), put
\(T=S+aE_0+\sqrt{D^2-a^2}JE_0,\ P=\rho(T)\) where \(J\) is counterclockwise quarter-turn. Squared-distance subtraction gives the seven diameter identities \(WR,AB,NS,ST,AP,VL',VM'\) and the active units \(WB,WS,RA,RN,TL',VA,VS,PM'\). At \(S,L'\) the two real circle identities give the asserted \(ST\) and \(TL'\).

The active order is \(W,N,T,V,P,B,R,S,L',M',A\), with actual half-list \((A,P),(A,B),(W,R),(N,S),(T,S),(V,L'),(V,M'),(P,A)\). Use the four inward unit junctions on \(AW,WN,TV,VP\). Add six singles \(E_0^{\rm s},\ldots,E_5^{\rm s}\) supported respectively at \(A,S,A,S,A,S\), with displacement \(((1-r^2)/(1+r^2),2r/(1+r^2))\) and \(r=.48,-.48,.49085,-.49085,.38,-.38\). The exact [control](controls.py) checks the residual ranks and strict convex order: 21 sites, four \((2,1)\) jumps, 22 units, both third pairs \(TM',PL'\), and exactly the reflected nearest pairs \(E_0^{\rm s}E_2^{\rm s},E_1^{\rm s}E_3^{\rm s}\). The last two equalities follow by reflection, as do the two third-rank equalities; the other unit and diameter equalities are geometric identities. Its rational strict bands give \(m>w,\ D+d<2,\ .991<\delta/p<.992\), and the strict original high ratio. The 104 certified separated lows make it explicitly not a small-palette model or conjecture counterexample.

Run **sha256sum -c 2666.sha256**, **python3 -IB verify.py | diff -u replay.txt -**, and **python3 -IB controls.py | diff -u controls-replay.txt -**. The scalar and finite population checks are diagnostics for the analytic proof, not a numerical substitute for it. No unrestricted, external peer-review or priority claim is made.

[slots]: https://github.com/blakestone-x/math/blob/aec7c6510c9f11794b65b5e963c9415347e423dd/Erdos-132-convex-lattice/saturated-no-cut-one-edge-third-rank-2640/theorem.md
[minimum]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[high]: https://github.com/blakestone-x/math/blob/d07f63b0a7256cf1cd27b1017f08220943ad2d96/Erdos-132-convex-lattice/bare-path-edge-high-ratio-minimum-rarity-2619/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
