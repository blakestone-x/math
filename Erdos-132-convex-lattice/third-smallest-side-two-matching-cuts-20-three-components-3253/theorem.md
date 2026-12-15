# The two-matching-cut sector of a three-component weak 20-site polygon (3253)

Let \(S\) have \(n=25\) or \(26\) distinct planar points with top three realized distances \(D>1>d\). A length is rare if at most \(n\) original unordered pairs attain it. Let \(A\) be original diameter endpoints, \(C\) endpoints of original unit pairs between nonactives (cuts), and \(H=A\cup C\) their original strict polygon. A jump is an original simultaneous advance between edge-bearing diameter components, occupied when a real cut joins its advancing gaps. Retention suppresses strictly intermediate original fan leaves only in the description.

**Theorem.** Suppose \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\), \(H\) has order 20, there are exactly three original edge-bearing diameter components including a retained path of order at least eight, and two jumps are occupied. Assume the actual cuts form a matching and the largest original active–active side has the third-smallest actual distance \(\tau\). Then two distances are rare. The theorem closes the matching two-occupied sector, with its one genuine vacancy; shared cuts at two occupied jumps are not asserted.

## 1. The chosen fully armed balanced cut, and where \(\tau\) can occur

Suppose failure. By [2199][forest] and [3200][population], the original diameter graph is a forest, \(D\) is rare, every smaller distance is rich, no original isolate is unit to two true mates of one pivot, and there are exactly twelve lengths \(\lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots<\lambda_{10}=d<\lambda_{11}=1<\lambda_{12}=D\). Put \(p=D^2-1,\delta=1-d^2\). The no-rank low-deficit corollary of [3221][ranktwo] and [3202 §3][smalloutside] give \(2p/3<\delta<p\) and at most one actual double at the sole vacancy. Occupied jumps have no ordinary double by actual cut crossing. A matching with two cuts in an occupied jump would have rank-two sides by [3221's first cut-arc corollary][ranktwo]. Thus exactly one real cut is at each of the two occupied jumps. In particular \(|A|=16,c=4,g=q=2\). With \(\beta\) original multiedge components, \(u\) original omitted fan leaves, \(b\) original missing active flags, \(w\) missing actual occupied arms and \(i\) pins, the [1960][cuts] ledger gives
\[
             1\le j+2-\beta-u-b-w-i,\quad j\le1,\quad
                           \beta+u+b+w+i\le2 .                  \tag{1}
\]
Hence some actual switch is marked and \(w\le1\).

In the three-component cycle call the component between the two occupied jumps the middle component. It is nonbare by [3243 §4][prior]; at least one exterior is bare by \(\beta\le2\). Any cut bordering an exterior bare is balanced (9/9 open sites), by the asymmetric bare-exit exclusion of [3243 §4][prior]. If \(\beta=2\), the exterior bare's cut is fully armed by (1). If \(\beta=1\), both exterior components are bare and both cuts balanced, and \(w\le1\) allows us to choose one fully armed. Fix this chosen cut.

For a 9-open shore of this cut the rank of a span \(k\) interval containing a genuine \(\tau\) side and at most one reference endpoint is exactly \(k+2\), by [2444 §1][arc]'s strict inside nesting and the span-nine extension; all other cut endpoints have their actual mates strictly across the reference cut, since the cuts are disjoint and cross. Original actives use true opposite diameter mates. If a \(\tau\) side on such a shore is not the true vacancy base adjacent to the exterior bare, the actual \(d\) exit through that bare is forced: the span-eight interval in that direction omits only the one genuine side next beyond that real bare target. The projection contradiction of [3243 §1][prior] then applies. Thus every actual \(\tau\) side belongs to the **sole real vacancy**. In particular no genuine switch uses \(\tau\). Some actual first-two switch is marked (at most one missing flag by (1), with at least five original long-path switches). Put \(M=2+\sqrt3\). We recall the original five-induced-heading estimates [3243 §1][prior]:
\[
 p/D^2\le(3-\sqrt5)/8<.1,\qquad D^2<10/9,\qquad
       p=2xyv,\quad v=\cos(\arcsin(x/(2D))+\arcsin(y/(2D)))>.96,
 \tag{2}
\]
for each real marked switch on its two genuine sides \(x,y\). They use \(M+M^{-1}=4\) from [1319][gap], and the actual induced edges \(01,34,67\) and one in each companion. The chosen cut's actual full terminal gives \(p\ge2m^2\), so no mark is \(m,m\). For a mixed mark \(m,\ell\), \(p=2m^2,\ m/\ell=v\) by monotonicity of the real centered cut expression \(2ab\cos(\arcsin(a/2)-\arcsin(b/2))\): at \(m,\ell\) it exceeds the actual marked value (cut angle difference \(\le(\ell-m)/\sqrt3<(\ell+m)/(3\sqrt3)<(\ell+m)/(2D)\)). For the pure type \(\ell,\ell\), \(p=2\ell^2-\ell^4/D^2>1.92\ell^2\). Consequently in either type
\[
               \ell/D<.234,\quad m/D<.224,\quad \tau/D<.466 .
 \tag{3}
\]
The first two follow from (2), the mixed ratio \(m/\ell>.96\) or the pure type, and \(p\ge2m^2\). The last is the strict uniform first-two estimate in [3243 §1][prior]. That source also gives \(r_s=(p+s^2)/(2Ds)<.703\) for every actual near side \(m\le s\le1\) (using global vacancy \(p\le\tau^2\), \(\tau/m\le M\), and a full terminal).

## 2. The true middle-component exits

At least one of the genuine vacancy bases is \(\tau\). On its shore the *other* span-eight exit of the chosen balanced cut is forced, through the middle component rather than the exterior bare. That interval contains the actual \(\tau\) base because its only omitted one-step interior position is at the middle end. If both vacancy bases are \(\tau\), this holds on both shores. We specify its actual terminal and its real next target before testing its length.

The target may be a cut site only if the middle component has a single original active on this shore. The middle is nonbare, and if it is short (rather than the retained long component), then \(\beta=2,u=0\). Thus the only single-site shore of a middle component is the center of a true \(P_3\). In that event label the chosen cut \(0\,10\), the center 1, the two opposite leaves 11,12, and the other cut \(2\,13\). The forced \(d\) exit would be \(10\,2\). The other cut's ten-open long shore \(3,\ldots,12\) gives \(2\,11=d\) by [3243 §2][prior]'s long rank-nine exit. The strict comparison \(2\,10<2\,11\) uses the actual opposite diameter mate 1 of the newly included active 11 (and the other cut site's actual crossing mate if needed). Thus a cut-site target is impossible. If both shores have true \(\tau\), both cuts are balanced, since an asymmetric cut's ten-open shore has only \(m,\ell\) sides. In that case the middle has equal active counts on both shores by the ordered advance between the two balanced cuts, and a nonbare middle provides a true next active on either shore, also directly.

Hence feasible forced exits have a real next active \(X\). Write \(AB=D\) for the genuine middle terminal diameter, with \(B\) the arm target, and \(U\) the cut source near \(A\) with \(UB=1\). The original cyclic order places \(U,X\) on the same side of \(AB\). Put \(a=AU,z=BX\) and
\[
         r_a=\frac{p+a^2}{2Da},\qquad
         r_X=\frac{D^2+z^2-AX^2}{2Dz}.
\]
The active side \(z\) is in the middle component, so \(z\le\ell\). Each original cut terminal diameter in this ordered path forest has an actual leaf at at least one end: the first single step of that component changes the leaf's coordinate, which cannot recur later in the original word (reverse at the last cell). If \(A\) is that leaf, \(AX\le1\). The true next opposite mate \(A'\) of \(B,X\) differs from \(A\) by at most \(u+1\le2\) original fan sides, each \(\le\ell\); this follows from the original consecutive one-coordinate fan run, with at most one suppressed strictly intermediate leaf. Thus \(r_X\le z/(2D)+AA'/D<.585\): project first onto \(BA'\) where the cosine is \(z/(2D)\), and change the normalized diameter direction at cost \(AA'/D\). With \(r_a<.703\) by [3243 §1][prior], their squared sum is less than one. The actual same-side coordinate expansion
\[
 UX^2=AX^2-p-2az\bigl(\sqrt{1-r_a^2}\sqrt{1-r_X^2}-r_a r_X\bigr)
\]
gives \(UX^2<1-p<d^2\), a contradiction. If both vacancy bases are \(\tau\), both middle exits are real, so choose the one with \(A\) the true leaf. We are left with a single \(\tau\) shore and its true pivot exit: \(A\) is an actual pivot and \(B\) is its terminal leaf, so \(AX=D\). This includes a possible original hidden leaf (the consecutive next same-shore site after \(B\) is a true mate of \(A\), by the first original one-coordinate change).

## 3. Full arms, but not an assumed reflection

The chosen cut is fully armed, but **we do not assume** that its other open extreme chord also equals \(d\). Relative to \(U,V\), let the two near side lengths on the \(\tau\) shore be \(c,b\) and those on the opposite shore \(a,e\), ordered from \(U\) to \(V\). Thus \(A\) is near \(U\) in the opposite shore, \(B\) near \(V\) in the \(\tau\) shore, and the full terminal pair lengths are \((a,b)\) and \((c,e)\). Each of \(a,b,c,e\) belongs to \(\{m,\ell,\tau\}\) from its original strict nine-step prefix (all opposite mates of another cut are distinct from both reference endpoints). Define two local coordinate expressions
\[
 \begin{split}
 C(s,t)&=2st\cos(\arcsin(s/2)-\arcsin(t/2)),\\
 Q(s,t)&=2st\cos(\arcsin(s/2)+\arcsin(t/2)).
 \end{split}
\]
The actual \(D\) terminal identities give \(p=C(a,b)=C(c,e)\). The same-shore squared extreme chord on the \(\tau\) shore is \(1-Q(c,b)=d^2\) by its exact rank tape; the other open extreme is at most \(d\), giving \(Q(a,e)\ge Q(c,b)=\delta\). These are direct from the unit cut coordinates \((s^2/2,\pm s\sqrt{1-s^2/4})\), \((1-t^2/2,\pm t\sqrt{1-t^2/4})\) with the appropriate signs (same side for \(Q\), opposite side for \(C\)). Both functions are strictly increasing in each ordinary side on \((0,1)\): for \(C\) use the increasing square-root expression [3207 §2][vacancy]; for \(Q\), divide the first derivative by \(2t\cos(\arcsin(s/2)+\arcsin(t/2))\), leaving \(1-\frac{s}{\sqrt{4-s^2}}\tan(\arcsin(s/2)+\arcsin(t/2))>0\). The latter factors are less than \(1/\sqrt3\) and \(\sqrt3\). Thus \(a\ge c,\ e\ge b\), with either both strict or both equal. Indeed from the \(C\) equalities a strict inequality between \(a,c\) forces the same signed strict inequality between \(e,b\), and the extreme \(Q\) inequality excludes the smaller direction.

For either full terminal its genuine product \(st\) is strictly smaller than the actual marked product \(xy\). If \(xy\le st\), comparison of its \(C\) expression with (2) gives \(xy/st>\sqrt3/2\). The cut angle difference is at most \(|s-t|/\sqrt3\le\sqrt{2st/3}\), using the original ratio cap \(M+M^{-1}=4\). Yet the genuine mark angle sum is at least \(\sqrt{xy}/D>\sqrt{2st/3}\) since \(D^2<10/9\); its cosine is smaller, a contradiction. Consequently a mixed mark forces both actual terminal types \(m,m\). For an \(\ell,\ell\) mark all terminal products are \(<\ell^2\). There is one actual vacancy and in the present single-\(\tau\)-shore branch its opposite base is at most \(\ell\), so \(p\le\tau\ell\) by Ptolemy. If a near side is \(\tau\), its partner in that actual terminal is \(m\), and \(\tau m<\ell^2\). Since \(p>1.92\ell^2\), \(p\le\tau\ell\) at the mixed vacancy, so \(\tau/\ell>1.92,\ell/m>1.92\). The other terminal then also must be \(m,\tau\): types \(m,m\) and \(m,\ell\) give \(p\le2m\ell<1.92\ell^2\), and the equal \(\ell,\ell\) cut has product \(\ell^2\). If there is no near \(\tau\), the only possible types are \(m,m\) or \(m,\ell\), with both terminals of the same type by monotonicity and equal \(p\). Thus:
* If the near pairs at both shores agree endpoint by endpoint, \(a=c,e=b\). Then \(\delta=Q(a,b)\) and \(p-\delta=a^2b^2\). Here \((a,b)\) may include \(m,\tau\).
* If they are strict, the \(\tau\)-shore pair \((c,b)\) is \(m,m\), and the opposite pair \((a,e)\) is \(\ell,\ell\) or \(\tau,\tau\). This is the other possibility of the equal actual cut type at both terminals, and necessarily \(\delta=2m^2-m^4\). The marked type in either strict case is \(\ell,\ell\).

## 4. The actual pivot exit cannot attain \(d\)

With the true pivot \(AX=D\) and \(UB=1\), the same-side identity gives
\[
       \delta_{\rm exit}=2az\cos(\arcsin r_a+\arcsin(z/(2D))) . \tag{4}
\]
It would equal \(\delta\) if \(UX=d\). This expression increases strictly in \(z\) for \(0<z\le\tau\): differentiate as in [3242 §3][pivot]; \(r_a<.703<\sin(\pi/4)\) and \(z/(2D)<.233<\sin(\pi/12)\), so the sum angle is below \(\pi/3\) and the factor \(z/\sqrt{4D^2-z^2}<1/4\). In the equal-pair case, at \(z=b\) its angle is greater than the cut angle for \(Q(a,b)\). Precisely
\[
  \arcsin r_a-\arcsin(a/2)\ \ge\
    \frac{(D-1)(D+1-a^2)}{2Da}\
   >\frac{(D-1)b}{\sqrt3D}\
   \ge\arcsin(b/2)-\arcsin(b/(2D)).
\]
The first step uses the actual difference of arguments, the strict middle step \(a,b\le\tau<.466\sqrt{10/9}<1/2\), and the last uses the arcsine derivative bound on arguments at most \(1/2\). Thus in an equal-pair case with \(z\le b\) the requested equality fails.

**Equal near pairs of first-two type.** The only remaining possibility is \(z=\ell,b=m\). If the mark is \(m,\ell\), then \(a=b=m,p=2m^2\). Put \(\alpha=\arcsin(m/(2D)),\eta=\arcsin(\ell/(2D)),\rho=\arcsin r_m\). Then \(\rho-\alpha\ge p/(2Dm)\) and \(\sin(\alpha+\eta)>(9/10)m/D\). The angles stay below \(\pi/2\) by the preceding scalar bounds, so subtract cosines by integrating sine to get
\[
              p-\delta_{\rm exit}>(9/10)p m\ell/D^2
                                         >m^4=p-\delta .
\]
If the mark is \(\ell,\ell\), put \(y=\ell^2,\gamma=\arcsin(\ell/(2D))\). Then \(p=2y-y^2/D^2>y\), and (4) at \(z=\ell\) increases in \(a\le\ell\), because \(r_a=(p/a+a)/(2D)\) decreases and the cosine stays positive. At \(a=\ell\), \(r_\ell=\sin3\gamma\) and \(3\gamma<\pi/2\). Thus
\[
     p-\delta_{\rm exit}\ge 2y(\cos2\gamma-\cos4\gamma)
                 =y^2(3-y/D^2)/D^2>2y^2 .
 \tag{5}
\]
The strict bound uses \(y/D^2<.1/1.92\) and \(D^2<10/9\). This beats \(p-\delta=a^2b^2\le y^2\). Thus no equal first-two pair can have this exit.

**Strict \(m,m\) versus \(\ell,\ell\).** Now \(a=\ell,b=m,\delta=2m^2-m^4\), \(p=C(m,\ell)=2\ell^2-\ell^4/D^2\). As \(C(m,\ell)\le2m\ell\), \(m/\ell\ge1-\ell^2/(2D^2)\), giving \(\ell^2-m^2\le\ell^4/D^2\). Therefore \(p-\delta\le \ell^4/D^2+m^4\le2\ell^4\). Monotonicity in \(z\le\ell\) and exactly the upper \(a=z=\ell\) bound (5) again give \(p-\delta_{\rm exit}>p-\delta\).

**Near \(\tau\) types.** If reflected with \(a=m,b=\tau\), the inequality \(z\le\ell<b\) already excludes the exit. If reflected with \(a=\tau,b=m\), the case \(z=m\) is excluded by the same angle comparison. For \(z=\ell\) we have \(r_a\le (m+\tau/2)/D<.457\) by \(p\le2\tau m\), and \(z/(2D)<.117\); the cosine in (4) is \(>3/5\) (bound each square root below by one minus the square). Since \(\ell/m>1.92\), this gives \(\delta_{\rm exit}>2\tau m\ge\delta\). In the remaining strict case \(a=\tau,b=m\) as well, but \(\delta=2m^2-m^4\). For either \(z=m,\ell\) the same cosine bound gives \(\delta_{\rm exit}>(6/5)\tau m>2m^2\) since \(\tau/m>1.92^2\). This excludes the exit in the last possible original type.

All matching two-jump rows under the theorem have now been excluded. Since the diameter is already rare in a putative failure, the stated two-distance conclusion follows. \(\square\)

**Scope ledger.** Matching with two cuts in one jump reduces to the public rank-two-side theorem. For the actual one-singleton-per-jump matching, the true bare middle or asymmetric exterior-bare rows are public [3243][prior]; the present bare-confinement, actual middle target, and full-armed balanced near-side comparison handle all remaining matching rows. A two-occupied arrangement containing any shared cut is not resolved here. One-occupied sectors are separate.

**Reproduction.** Run `sha256sum -c 3253.sha256` and `python3 -IB verify.py | diff -u replay.txt -` for exact scalar and near-side type checks, original arm-placement gates, and the middle \(P_3\) rank-prefix case. No planar sampling or computational census is asserted.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[ranktwo]: https://github.com/blakestone-x/math/blob/fa6222660285ff071729502f41e448b6bd8e11a3/Erdos-132-convex-lattice/rank-two-cut-polygon-20-orders25-and26-3221/theorem.md
[pivot]: https://github.com/blakestone-x/math/blob/ba50ad967611ba42c2d759ad7badfd3907ceae77/Erdos-132-convex-lattice/both-third-smallest-side-shores-balanced-cut-polygon-20-three-and-four-components-3242/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/67f0bd78376688a37d25a68ecdbe4a804516ddb8/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-three-components-reductions-3243/theorem.md
