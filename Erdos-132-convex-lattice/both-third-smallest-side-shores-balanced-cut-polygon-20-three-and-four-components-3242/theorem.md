# Both third-rank shores of a single balanced weak 20-site cut (3242)

Let \(S\) consist of \(n=25\) or \(26\) distinct planar points. Normalize its top three realized lengths to \(D>1>d\). A distance is rare if at most \(n\) original unordered pairs attain it. Let \(A\) be the original diameter endpoints and \(C\) the endpoints of original unit pairs between nonactives (cuts), with \(H=A\cup C\) in strict original convex order. Retention suppresses only strictly intermediate original fan leaves in the description.

**Theorem.** Suppose the original minimum satisfies \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\), there are exactly \(h=3\) or \(4\) edge-bearing original diameter components and a retained path of order at least eight, and the sole original cut has nine original active sites on each open shore in \(H\). If each shore has an original active–active side of the third-smallest realized length \(\tau\), then \(S\) has two distinct rare lengths. No shared cut, one-\(\tau\)-shore assumption, or unrestricted order theorem is used.

## 1. The original scale and singleton reflection

Suppose failure. By [2199][forest] and [3200][population], the diameter is rare, every other length rich, the original diameter graph a forest, and there is no actual isolate unit to two real diameter mates of one pivot. There are exactly twelve lengths
\[
 \lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots
 <\lambda_{10}=d<\lambda_{11}=1<\lambda_{12}=D .
\]
Write \(p=D^2-1,\ \delta=1-d^2\), so \(0<\delta<p\). The no-rank low-deficit corollary of [3221][ranktwo] applies to \(h\ge3,\ |H|=20\) and the actual cut, giving \(\delta>2p/3\). Thus [3202 §3][smalloutside] excludes two actual doubles at any vacancy; none are selected at the occupied jump by cut crossing. The ledger [1960][cuts] for actual doubles \(j\), original multiedge components \(\beta\), omitted original leaves \(u\), missing true active flags \(b\), missing actual arms \(w\), and pins \(i\) is
\[
        1\le j+1-\beta-u-b-w-i,\qquad j\le h-1,\qquad
                       \beta+u+b+w+i\le h-1.                   \tag{1}
\]
In particular at least one genuine switch is marked (at least five original switches, at most \(h-2\) missing flags); and at least one actual vacancy is full because there are \(h-1\) vacancies and \(b\le h-2\). The original switches are changes between true runs of single-coordinate advances [3207 §1][vacancy].

There are six induced original diameter edges. For \(h=4\), choose three disjoint induced edges \(01,34,67\) in the retained long path and one edge from each of three companions. For \(h=3\), (1) gives \(\beta+u\le2\). If \(\beta=1\), the retained long path has order \(14-u\ge13\); take four induced edges there and two original bares. If \(\beta=2\), there is no omission and the two path orders sum to 16. If the larger is at least 11, take four induced edges and one from each companion. Otherwise take three in the larger (order at least eight), two in the other (order at least six), and the original bare. The matching is induced in the original graph. Exchanging heads at neighboring projective directions [3207 §1][vacancy] yields
\[
          x=p/D^2\le (2-\sqrt3)/4<67/1000,\qquad D^2<27/25.       \tag{2}
\]
At a real marked switch with original opposite-shore fan sides \(x_1,x_2\) and a real vacancy with original two bases \(z,z'\), the signed three-diameter identity and Ptolemy [3207 §2][vacancy] give
\[
       p=2x_1x_2 v,\qquad
       v=\cos(\arcsin(x_1/(2D))+\arcsin(x_2/(2D)))>1/2,
       \qquad p\le zz'.                                       \tag{3}
\]
With \(M=2+\sqrt3\), the first two rich gaps [1319][gap] give \(\ell/m\le\sqrt M<97/50,\ \tau/m\le M,\ \tau<2\ell\), and \(M+M^{-1}=4\). The one-step original active sides have rank at most three by the open rank bound (below). Sine addition in (3) yields \(v-v^3\le6x/8\). Concavity and (2) give \(v>97/100\) by comparing both \(1/2\) and \(97/100\).

Within either actual nine-active open shore, nested intervals strictly grow [2444 §1][arc], as do their extensions including just one cut endpoint (each active has an original diameter mate opposite). Open chords are below one, so a one-step side has rank at most three. Whenever an interval of span \(k\) contains a genuine \(\tau\) side and includes at most one cut endpoint, its rank is exactly \(k+2\) by bounding from the true \(\tau\) side and extending to a true span-nine unit-or-less chord. Thus both shores here force their true span-eight extreme chord \(d\), and the four original arms are all unit. For each shore, every endpoint interval of span eight containing a true \(\tau\) side is an actual \(d\) exit. There are no other cut endpoints in the tape. Write the two original open shores from \(U\) to \(V\) as \(X_1,\ldots,X_9\) and \(Y_1,\ldots,Y_9\); terminal diameters are \(X_1Y_9,X_9Y_1\). The real extreme \(d\) chords are \(X_1X_9,Y_1Y_9\). The perpendicular bisector of \(X_1Y_1\) reflects \(X_9\) to \(Y_9\), since they have the reversed two prescribed distances \(d,D\) and lie on the same strict side of the anchor line. The four actual arms put \(V\) equidistant from \(X_1,Y_1\) and \(U\) equidistant from \(X_9,Y_9\). Thus \(UV\) is that bisector, and its actual near sides are the same pair \(a=UX_1=UY_1,\ b=VX_9=VY_9\) on both shores. Each is in \(\{m,\ell,\tau\}\) by the true nine-step endpoint prefix ending at unit. As in [3233 §4][six], the full-arm cut coordinates have same-shore extremes \((1-\cos s,\sin s),(\cos t,\sin t)\) for \(s=2\arcsin(a/2),t=2\arcsin(b/2)\); their opposite reflections have the reversed second coordinate. The true \(d,D\) triangles yield
\[
 \begin{split}
 p&=2ab\cos(\arcsin(a/2)-\arcsin(b/2))\ge2m^2,\\
 p-\delta&=a^2b^2,\qquad
 \delta=2ab\cos(\arcsin(a/2)+\arcsin(b/2)).
 \end{split}                                                   \tag{4}
\]
The first expression is increasing in each of \(a,b\in(0,1)\); at \(m,m\) it equals \(2m^2\).

For **any** marked type \(x_1,x_2\) the cut product \(ab\) is strictly smaller than \(x_1x_2\). Otherwise (3) and (4) give \(x_1x_2/(ab)>\sqrt3/2\); the cut angle difference is at most \(|a-b|/\sqrt3\le\sqrt{2ab/3}\) using the ratio bound \(M+M^{-1}=4\), but the mark's angle sum is at least \(\sqrt{x_1x_2}/D>\sqrt{2ab/3}\) by (2). Its cosine is strictly smaller, contradicting the same product comparison. In particular a mark cannot be \(m,m\).

For use in both cases we give the precise projection test. Let \(AB=D\) be the genuine terminal diameter with \(B\) on the shore being scanned; \(U\) is the real near cut source at \(A\), \(a=AU\) (interchange the names \(a,b\) when scanning the other end), \(UB=1\). A \(d\) exit has target \(X\) next on that shore just beyond the true arm target \(B\). The cyclic order places \(U,X\) on the same strict side of \(AB\). Put \(z=BX\), \(r_a=(p+a^2)/(2Da)\), \(r_X=(D^2+z^2-AX^2)/(2Dz)\). In coordinates \(A=(0,0), B=(D,0)\),
\[
 UX^2=AX^2-p-2az\{\sqrt{1-r_a^2}\sqrt{1-r_X^2}-r_a r_X\}.       \tag{5}
\]
If \(AX\le1\), the inward cosine \(r_X>0\), and \(r_a^2+r_X^2<1\) precludes the exit. For a bare \(B\) followed by a real vacancy, \(z,z'\) are its actual ordinary bases and
\[
                         r_X\le z/(2D)+z'/D.                   \tag{6}
\]
In a frame with \(B=(0,0),X=(z,0)\) the actual mate of \(X\) has first coordinate at most \((z^2-p)/(2z)\) by its crossed leg at most one, and \(A\) is at distance \(z'\) from that mate. At a full vacancy \(p=zz'\) and the true terminal cosine equals \((z+z')/(2D)\), by subtracting along the two bases. A short-centered true \(P_3\) may use its other mate \(A'\) at the vacancy; compare to \(BA'\) first, then change the normalized direction to \(BA\) at a cost at most \(AA'/D\). These projections use the genuine advancing direction and actual opposite mate.

## 2. Both bases are \(\tau\) at every vacancy

Here at least one genuine full vacancy exists, so \(p=\tau^2\) and Ptolemy forces **all** crossed vacant legs full. Both endpoints' \(d\) exits are real on each shore since there are at least two distinct interior \(\tau\) vacancy sides, and either span-eight endpoint interval misses only one possible interior side. If a terminal is bare, (5) excludes its exit: using \(m\le a\le\tau\),
\[
  r_a\le (M+1)\tau/(2D)<5/8,\qquad r_X=\tau/D<13/50
\]
by \(p=\tau^2\) and (2). The squared sum is below one. Thus both occupied-gap components are nonbare. If \(h=4,\beta=2\), two internal true bares link the three actual vacant jumps and give three consecutive \(\tau\) sides on either shore, which is impossible by the real 19-gon rank-increment argument [3233 §2][six]. In the remaining shapes \(\beta=h-1,\ u=b=i=0\) by (1). There is exactly one true bare, interior in the physical opened sequence, giving two adjacent \(\tau\) vacancy sides on either shore.

At that bare the two rays on one shore are on opposite sides of its true diameter. Their inward cosines equal \(\tau/D\) (full mixed-length formula with both bases equal), so the span-two chord is \(2\tau\sqrt{1-(\tau/D)^2}>7\tau/4\), by \(p=\tau^2\) and (2). It has rank four. On each shore at least one of the two real endpoint sides \(a,b\) is not \(\tau\) (otherwise (4) gives \(p=2\tau^2\)); toward such an endpoint the maximal run containing one of the repeated \(\tau\) sides meets a non-\(\tau\) side of length at most \(\ell\), next to a genuine interior \(\tau\) side. Their span-two chord has the same exact rank four and is at most \(\tau+\ell\). In particular \(\tau/\ell>4/3\) is impossible here.

Take any marked switch (exists). If it uses only first-two sides, an \(m,\ell\) type forces \(a=b=m\) by the strict product tier in §1 and gives \(p=2m^2\), \(\ell/m=1/v\), hence \(\tau/\ell=\sqrt2 v>4/3\). An \(\ell,\ell\) type gives \(p/\ell^2=2v>194/100\), so similarly \(\tau/\ell>4/3\). If a mark is \(\tau,\ell\), then \(\tau/\ell=2v>4/3\); \(\tau,\tau\) cannot be marked since \(2v>1\). Thus the type is \(\tau,m\). Now \(\tau/m=2v>194/100\), and \(ab<\tau m\) from §1 limits the cut types to \(m,m;\ m,\ell;\ \ell,\ell\). The first gives \(\tau/m=\sqrt2\), impossible here, and the third gives \(\tau/\ell=\sqrt2>4/3\). Only \(m,\ell\) remains. By (4), \(p\le2m\ell\), so \(\ell/m\ge2v^2>2(97/100)^2\) and \(\ell/\tau\ge v>97/100\).

In this last cut type **every real mark is \(\tau,m\)**. A true \(m,m\) was excluded; a true \(m,\ell\) would be strictly below the cut expression at those same lengths, since the mark sum is larger than the cut difference (use \((\ell-m)/\sqrt3<(\ell+m)/(3\sqrt3)<(\ell+m)/(2D)\)). A true \(\ell,\ell\) gives \(2\ell^2 v'>2m\ell\ge p\) from \(\ell/m>2(97/100)^2\). A true \(\tau,\ell\) gives \(2\tau\ell v'>\tau^2\) since \(\ell/\tau>97/100\), and \(\tau,\tau\) is also impossible, with \(v'>97/100\) at every mark. Now all original switches are marked by \(b=0\) and the retained long path is an actual path (\(u=0\)). Consecutive fan side lengths along the original alternating switches must alternate \(m,\tau\). The respective even and odd fan-side lists are consecutive original sides on their own shores, since the diameter cells of this real path advance one coordinate at a time. The path has at least six actual fan sides, hence gives at least three consecutive active–active \(\tau\) sides on one shore, again excluded by [3233 §2][six]. This completes the all-\(\tau,\tau\) case.

## 3. Some vacancy is mixed

If any vacancy has both bases at most \(\ell\), it would give \(p\le\ell^2\). But any real mark is not \(m,m\); a first-two mark gives \(p>\ell^2\) by (3) and \(2v>\ell/m\), and a \(\tau\) mark gives \(p>\tau\ell>\ell^2\). Thus every vacancy has a \(\tau\) side. The mixed vacancy gives \(p\le\tau\ell\), excluding any marked \(\tau\); the actual markers are first-two non-\(m,m\).

If a mark is \(m,\ell\), (4) and the strict product tier give \(a=b=m\), \(p=2m^2\) and \(\ell/m=1/v<100/97\). For a mark \(\ell,\ell\), \(p>2(97/100)\ell^2\), so \(p\le\tau\ell\) and \(\ell/m<97/50\) give \(\tau m>\ell^2\). Thus \(ab<\ell^2\) from §1 excludes \(a\) or \(b\) equal to \(\tau\); also \(p\le2ab\le2m\ell\) gives \(\ell/m<100/97\). In both types
\[
       a,b\in\{m,\ell\},\quad \ell/m<100/97,\quad
       \ell/D<19/100,\quad \tau/D<19/50,\quad \tau/\ell>47/25 .
 \tag{7}
\]
The last uses \(p/\ell^2>2(97/100)^2\) (mixed type \(2v^2\), other type \(2v\)) and \(p\le\tau\ell\). For the scale use (2), \(p\ge2m^2\), and \(\ell/m<100/97\). In particular \(r_a\le (b+a/2)/D\le3\ell/(2D)<57/200\), by \(p\le2ab\).

An occupied bare terminal's exit on either shore is forbidden by (5), since (6) gives \(r_X<3\tau/(2D)<57/100\). On a given shore the only \(\tau\) side escaping that requirement would be the real adjacent vacancy base at that terminal (first or last interior side, because the corresponding span-eight interval contains all others). If either occupied terminal were bare, both shores would therefore confine their \(\tau\) sides to that one vacancy, leaving another vacancy without \(\tau\). Thus both occupied-gap components are nonbare.

If \(h=4,\beta=2\), two interior bares link all three original vacancies. Two successive vacancies cannot both have a \(\tau\) side on the same shore: at the intervening true bare (6) gives both inward cosines \(<57/100\), so their actual two-step chord is \(>2\tau\sqrt{1-(57/100)^2}\). Toward either endpoint with its real side at most \(\ell\), the maximal \(\tau\) run gives another true span-two chord at most \(\tau+\ell<(72/47)\tau<2\tau\sqrt{1-(57/100)^2}\). Both have exact rank four by §1. Therefore in the three-vacancy bare-connected run there are only mixed vacancies, alternating the \(\tau\) shore. A full one exists and its smaller side \(r\in\{m,\ell\}\) gives \(p=\tau r\). If \(r=\ell\), all mixed vacancies are full with smaller side \(\ell\) and all inward cosines are \((\tau+\ell)/(2D)<3/10\). If \(r=m\), put \(\Delta=\ell-m\); \(m/\ell>97/100\) already holds. For a mixed vacancy of smaller side \(\ell\), the two true crossed squared deficits sum to at most \(2\tau\Delta\) by Ptolemy and the geometric–arithmetic mean inequality. At any of its projections the actual relevant leg deficit \(\varepsilon\) enters \((p+z^2+\varepsilon)/(2Dz)\), for \(z=\ell\) or \(\tau\), so it is bounded above by \((\tau+m)/(2D)+2\Delta/D<3/10\): the increment at \(\tau\) is at most \(\Delta/D\), and at \(\ell\) the no-deficit shift is \(\Delta(1-\tau/\ell)/(2D)<0\) while the deficit adds less than \(2\Delta/D\). For a smaller side \(m\) full equality gives the same initial cosine without deficit. The adjacent true exterior turns thus have cosine \(>1-2(3/10)^2=41/50\). One of the two alternating span-three chords is longer than \(2(41/50)\tau+(97/100)\ell\) by projection onto the middle side, while the other is at most \(\tau+2\ell\). Strict inequality follows from \((32/50)(47/25)+97/100>2\). Both original span-three intervals have exact rank five by §1, a contradiction.

It remains \(\beta=h-1\) (two for \(h=3\), three for \(h=4\)), so \(u=b=i=0\) by (1). Every relevant component is now a true original path. As each shore contains genuine \(\tau\), some span-eight original \(d\) exit is forced. Use its real terminal \(AB\), real cut source \(U\), and true next vertex \(X\) in (5). A bare end was excluded above.

If \(A\) is a true terminal leaf, either \(X\) is in the same component, or \(B\) is the sole shore vertex of a true \(P_3\) and \(X\) lies across a vacancy. In the first case \(AX\le1\) since \(A\) is a leaf; \(B,X\) share the actual next true opposite mate \(A'\), the other mate of \(B\). Thus the projection onto \(BA'\) is \(z/(2D)\), and changing to \(BA\) costs at most \(AA'/D\le\tau/D\), because \(A,A'\) are original consecutive fan-side vertices of that true path. In the \(P_3\) case \(AX\le1\) by different components, and the corresponding actual mate at the next vacancy is \(A'\). The bare-base projection (6) with \(A'\) gives \(r_X\le z/(2D)+z'/D+AA'/D<5\tau/(2D)\le19/20\), with strict inequality since \(\tau/D<19/50\). The first case is smaller. With \(r_a<57/200\), we have \((57/200)^2+(19/20)^2<1\); (5) forbids the exit.

The only other terminal is a true pivot \(A\) with true terminal leaf \(B\), and \(X\) is \(A\)'s actual next diameter mate. Thus \(AX=D\), \(z=BX\in\{m,\ell,\tau\}\), and the exit would require, by (5),
\[
       \delta_{\mathrm{exit}}
          :=2az\cos(\arcsin r_a+\arcsin(z/(2D)))=\delta .        \tag{8}
\]
If \(z=\tau\), that cosine is \(>4/5\) using \(r_a<57/200,\ z/(2D)<19/100\) (bound each square root below by one minus its argument squared). Then \(\delta_{\mathrm{exit}}> (8/5)m\tau>\ell\tau\ge p>\delta\), impossible.

For \(z\le\ell\), the function \(z\cos(\arcsin r_a+\arcsin(z/(2D)))\) increases strictly on \((0,\ell]\): after division by the positive cosine its derivative is \(1-\frac{z}{\sqrt{4D^2-z^2}}\tan(\arcsin r_a+\arcsin(z/(2D)))>0\), using \(r_a<3/10\), \(z/(2D)<1/10\). At \(z=b\) its angle is greater than the cut angle in (4). Indeed
\[
 \arcsin r_a-\arcsin(a/2)\ge
  \frac{(D-1)(D+1-a^2)}{2Da}
  > \frac{(D-1)b}{\sqrt3D}
  \ge \arcsin(b/2)-\arcsin(b/(2D)).
\]
The first inequality uses the exact difference \(r_a-a/2\), the strict middle one uses \(a,b\le\ell<1/5\) from (2), (7), and the last uses the derivative bound \(2/\sqrt3\) for \(\arcsin\) on arguments at most \(1/2\). Hence equality in (8) needs \(z>b\), so \(z=\ell,b=m\).

If the marked type is \(m,\ell\), then \(a=b=m,p=2m^2\). Put \(\alpha=\arcsin(m/(2D))\), \(\eta=\arcsin(\ell/(2D))\), \(\rho=\arcsin r_m\). Here \(\rho-\alpha\ge p/(2Dm)\) and \(\sin(\alpha+\eta)>(9/10)m/D\) by sine addition and (7). Integrating sine between \(\alpha+\eta\) and \(\rho+\eta<\pi/2\), (3) and (8) give
\[
       p-\delta_{\mathrm{exit}}>
                (9/10)p m\ell/D^2>m^4=p-\delta .
\]
This contradicts (8). If the marked type is \(\ell,\ell\), write \(y=\ell^2\), \(\gamma=\arcsin(\ell/(2D))\). Then \(p=2y-y^2/D^2>y\). At fixed \(z=\ell\), the expression in (8) is increasing in \(a\le\ell\), since \(r_a=(p/a+a)/(2D)\) decreases there and the cosine is positive. At \(a=\ell\), \(r_\ell=\sin3\gamma\) with \(3\gamma<\pi/2\). Consequently
\[
       p-\delta_{\mathrm{exit}}\ge
       2y(\cos2\gamma-\cos4\gamma)
            =y^2(3-y/D^2)/D^2> y^2\ge p-\delta .
\]
This again contradicts (8). All actual exit types are exhausted, so the mixed branch is impossible as well.

The original diameter and a smaller original length are therefore rare. \(\square\)

**Reproduction.** Run `sha256sum -c 3242.sha256` and `python3 -IB verify.py | diff -u replay.txt -` for the exact occupancy, rank, short-shore and projection inequalities. No sampled planar geometry or independent local role-table assumption is needed.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[ranktwo]: https://github.com/blakestone-x/math/blob/fa6222660285ff071729502f41e448b6bd8e11a3/Erdos-132-convex-lattice/rank-two-cut-polygon-20-orders25-and26-3221/theorem.md
[six]: https://github.com/blakestone-x/math/blob/461343e974dcc7d605596fe22c22978de6b11a92/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-six-components-3233/theorem.md
