# Asymmetric weak 20-site cut polygons with three or four diameter components (3240)

Let \(S\) have \(n=25\) or \(26\) distinct planar sites and top three realized distances \(D>1>d\). A length is rare if at most \(n\) original unordered pairs attain it. Write \(A\) for the original diameter endpoints, \(C\) for the endpoints of original unit pairs between nonactives (cuts), and \(H=A\cup C\) in its original strict polygon order. Retention suppresses only strictly intermediate original fan leaves in the description.

**Theorem.** Suppose the original minimum satisfies \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\), and the number \(h\) of edge-bearing original diameter components is three or four, one having a retained diameter path of order at least eight. Suppose there is exactly one actual cut, with eight and ten original actives on its two open shores in \(H\). If the largest original active–active polygon side is the third-smallest actual length \(\tau\), then \(S\) has two distinct rare distances. No claim is made here for a fourth-rank side, balanced cuts, or more cut endpoints.

This is a direct six-heading proof. Its original occupancy and numerical gates do not invoke the separate five-component packet.

## 1. Original order, occupancy, and the two long exits

Suppose failure. By [2199][forest] and [3200][population], the original diameter graph is a forest, its diameter is rare, all other realized lengths are rich, the palette is exactly
\[
 \lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots<\lambda_{10}=d
                     <\lambda_{11}=1<\lambda_{12}=D,
\]
and no original isolate is unit to two real diameter mates of one pivot. Put \(p=D^2-1\), \(\delta=1-d^2\). Thus \(0<\delta<p\). The original \(|H|=20\) no-rank low-deficit corollary of [3221][ranktwo] gives \(\delta>2p/3\); it applies with an actual cut, \(h\ge3\), and \(n-20\le6\). A vacant jump cannot have two real ordinary doubles, by [3202 §3][smalloutside]; no ordinary double is selected at the original occupied jump by cut crossing. Write \(\beta,u,b,w,i,j\) for the original counts of multiedge diameter components, omitted original fan leaves, missing genuine switches or vacant crossed legs, missing real occupied arms, pins, and doubles. The one-cut [1960][cuts] ledger is
\[
    1\le j+1-\beta-u-b-w-i,\qquad j\le h-1,\qquad
                       \beta+u+b+w+i\le h-1 .                  \tag{1}
\]
Hence \(b\le h-2\le2\) and some true long-path switch is marked among at least five actual switches. These are the original changes between runs of single-coordinate advances, as in [3207 §§1–2][vacancy]. Each component takes its original sites; nothing is removed when counting units.

We obtain six induced matching edges in the original diameter graph. If \(h=4\), choose \(01,34,67\) in a retained eight-vertex path and one real edge in each of three other components. If \(h=3\), (1) gives \(\beta+u\le2\). For \(\beta=1\), the sole multiedge retained path has \(R=14-u\ge13\) vertices (two real bare components use four of the original 18 actives); take four induced edges there and both bares. For \(\beta=2\) there is no omission, and the two real path orders sum to 16 after the sole bare is removed from the count. If the larger is at least 11, take four induced edges there and one in each companion. Otherwise the larger is at least eight and the other at least six, so take three, two, and one. One can use path edges with starts \(0,3,6,9\) as needed; the retained vertices induce the actual original path. The exchanged-head inequality at a nearest projective heading [3207 §1][vacancy] gives
\[
       x:=p/D^2\le (2-\sqrt3)/4 <67/1000,\qquad D^2<27/25.       \tag{2}
\]
The opposite exchanged distances are at most unit because the chosen matching is induced, and the triangle inequality compares their sum to \(2D\cos(\pi/12)\).

Write the ten-open long shore as \(P_1,\ldots,P_{10}\), with real cut endpoints \(P_0,P_{11}\). By [2444 §1][arc], its open intervals strictly grow in distance under proper inclusion; an extension to one cut endpoint is also strict using the actual opposing diameter mate of every active. Thus a span-\(k\) open chord has rank \(k\) or \(k+1\) (ten low ranks). Each nine-active open prefix/suffix contains an upper-rank chord: otherwise, all sides of that nine-chain equal \(m\) and all span-two chords equal \(\ell\). Strict convexity gives equal directed turns, hence a circular chain with half-step \(\alpha>0\), \(8\alpha<\pi\), and monotonic spans 7,8 imply \(\alpha<\pi/15\). Thus \(\ell/m=2\cos\alpha>2\cos(\pi/12)=\sqrt{2+\sqrt3}\), excluded by the rich minimum [1319][gap]. Therefore the long open span nine is \(d\), its two span-ten endpoint extensions are actual unit arms, and \(P_0P_9=P_2P_{11}=d\): each span-nine endpoint interval contains an upper-rank chord from its own prefix/suffix so is at least rank ten, and extends strictly to its own actual unit arm. In particular there is a literal \(d\) exit through either long extreme.

These two arms are at distinct original terminals. If \(w=2\), then (1) is impossible at \(h=3\). At \(h=4\), it forces \(\beta=1,u=0\), so the original graph is a true \(P_{12}\) and three bare edges. Every diameter crosses the cut and each component's two shore classes are its bipartition; this gives exactly \(6+3=9\) active vertices on each open shore, not 8/10. Thus \(w\le1\). In particular some genuine terminal has both actual arms.

## 2. Marked types and projection scale

At a true switch with genuine same-shore fan sides \(a,b\), and at a genuine vacancy with original bases \(z,z'\), respectively, [3207 §2][vacancy] gives
\[
         p=2ab v,\qquad
 v=\cos(\arcsin(a/(2D))+\arcsin(b/(2D)))>1/2,\qquad p\le zz'.
 \tag{3}
\]
The last inequality is Ptolemy with both real crossed legs at most one. The fan and vacancy sides lie on opposite shores in their original word. Long open sides have rank at most two, all original active–active sides have rank at most three, and so every vacancy gives \(p\le\tau\ell\). Put \(M=2+\sqrt3\). Rich successive gaps [1319][gap] give \(\ell/m\le\sqrt M<97/50,\ \tau/m\le M,\ \tau<2\ell,\ \lambda_4<2\tau\), with \(M+M^{-1}=4\). For the actual marked angles sine addition and (3) give \(v(1-v^2)\le6x/8\). The concave function \(z-z^3\) is greater than \(3(67/1000)/4\) at \(z=1/2,97/100\), so \(v>97/100\). A real mark containing \(\tau\) would give \(p\ge2\tau m v>\tau\ell\), impossible.

At a true full terminal the centered two-arm formula [3207 §2][vacancy], on its original adjacent cut sides \(a_0,b_0<1\), is
\[
 p=2a_0b_0\cos(\arcsin(a_0/2)-\arcsin(b_0/2))\ge2m^2.
 \tag{4}
\]
In its square-root form it is coordinatewise increasing and equals \(2m^2\) at \(m,m\). A true marked \(m,m\) has \(p=2m^2-m^4/D^2<2m^2\), impossible. Fix an actual marked type, either \(m,\ell\) or \(\ell,\ell\). For the mixed type, the right side of (4) at \(m,\ell\) exceeds the mark expression at those lengths: its absolute angle difference is at most \((\ell-m)/\sqrt3<(\ell+m)/(3\sqrt3)\), less than the mark's sum at least \((\ell+m)/(2D)\). Monotonicity in (4) then forces \(a_0=b_0=m\), regardless of how large a short cut endpoint side could have been. Thus for this marked type \(p=2m^2\) and \(m/\ell=v\). For the other type \(p=2\ell^2-\ell^4/D^2>2(97/100)\ell^2\). In both cases
\[
  p/\ell^2>2(97/100)^2>1,\qquad
  m/D<23/125,\quad \ell/D<19/100,\quad \tau/D<19/50 .           \tag{5}
\]
Use \(p\ge2m^2\) for the \(m\) bound, \((\ell/D)^2<(67/1000)(100/97)^2/2\) or \((67/1000)/(2\cdot97/100)\) for the \(\ell\) bound, and \(\tau<2\ell\). Hence all original vacant jumps have short base \(\tau\) and long base \(m\) or \(\ell\).

## 3. A full vacancy really is linked through a bare to another vacancy

First exclude a bare at an occupied terminal. For true bare \(AB=D\) there, with \(A\) short and \(B\) long, let \(U\) be the actual adjacent short cut endpoint, \(UB=1\) the established original long arm, and \(X\) the next original long vertex beyond \(B\). Thus \(UX=d\) is one of the real exits. The bare role ensures \(X\) is across the next genuine vacancy, so \(AX\le1\). In coordinates \(A=(0,0),B=(D,0)\), the true polygon order places \(U,X\) on the same strict side of \(AB\). Write \(a_0=AU,z=BX\) and \(z'\) for that original opposite vacancy base. The positive inward projections are \(r_a=(p+a_0^2)/(2Da_0)\), \(r_X=(D^2+z^2-AX^2)/(2Dz)\). For \(r_X\le z/(2D)+z'/D\), take \(B=(0,0),X=(z,0)\) instead: the real mate of \(X\) has first coordinate at most \((z^2-p)/(2z)\) since its crossed leg to \(B\) is at most one, and it is at distance \(z'\) from \(A\). This does not assume a filled leg. Since \(z\le\ell,z'=\tau\), \(r_X<19/40\). The eight-step prefix from \(U\) on the short shore gives \(a_0\le\lambda_4<2\tau<4\ell\). As \(p/m\le2\sqrt M\,\ell\), we get \(r_a<(\sqrt M+2)\ell/D<3/4\). Subtract squared lengths in the first coordinate frame:
\[
 UX^2=AX^2-p-2a_0z\bigl(\sqrt{1-r_a^2}\sqrt{1-r_X^2}-r_a r_X\bigr).
\]
The parenthesis is positive since \((3/4)^2+(19/40)^2<1\). Thus \(UX^2<1-p<d^2\), a contradiction.

Both components incident to the occupied gap are now genuinely nonbare, so \(\beta\ge2\). Opening the original component cycle at that gap gives \(h-1\) consecutive physical vacancies and \(h-2\) actual intervening components. At \(h=3\), (1) forces \(\beta=2,u=b=w=i=0\); the sole intervening component is an actual bare and both vacancies are full. At \(h=4\), \(\beta\le3\), so of the two intervening components at most one is nonbare. The true bare-connected runs of vacancies have length 3 or lengths \(2+1\) in one order or the other, with at most one singleton. Since \(b\le1\), at least two actual vacancies are full. Thus in either order there is a **full real vacancy adjacent to another real vacancy through a common actual bare**.

## 4. The two genuine long bases at that bare

A full vacancy has \(p=\tau r\) for its actual long base \(r=m\) or \(\ell\) (subtract squared distances with one base horizontal; the two opposed mates have equal heights and difference \(p/\tau\), as in [3207 §3][vacancy]). At the common bare from §3 the two actual long base rays point on opposite sides of the bare's one true diameter, by strict original convex order. If their positive cosines toward that diameter ray are \(r_1,r_2\), the exterior turn is \(\arcsin r_1+\arcsin r_2\): the two interior angles from that ray are their arccosines. We compute the actual long span-two chord \(L\) from the two bases.

### 4.1 Full long base \(m\)

Put \(\xi=m/D\), \(\Delta=\ell-m\). Then \(m/\ell>97/100\): for a mixed mark this is \(v\), and for an \(\ell,\ell\) mark it follows from \(p=\tau m<2\ell m\) and \(p>2(97/100)\ell^2\). Further,
\[
          \tau\ge2m-m^3/D^2,\qquad
                       \Delta/m<(2/3)\xi^2 .                   \tag{6}
\]
For the lower bound, either \(\tau=2m\) or \(2\ell^2-\ell^4/D^2\ge2m^2-m^4/D^2\). With a mixed mark, letting \(\alpha,\eta\) be its actual half-turns, the arcsine derivative is less than \(101/100\) on arguments up to \((100/97)(23/125)/2\). Thus
\[
 \alpha+\eta<\frac{19897}{19400}\xi<\frac{11}{10}\xi,\qquad
 \Delta/m=(1-v)/v\le(\alpha+\eta)^2/(2v)<(2/3)\xi^2.
\]
With an \(\ell,\ell\) mark, \(2\ell^2-\ell^4/D^2=p<2\ell m\) gives instead \(\Delta/m<(\ell/m)^3\xi^2/2<(2/3)\xi^2\).

The full vacancy cosine is \(r_0=(\tau+m)/(2D)\). If the neighbor's long base \(z=m\), it is full by Ptolemy equality, with the same cosine. For \(z=\ell\) the two actual crossed squared deficits sum to at most \(2\tau\Delta\) by Ptolemy and the geometric–arithmetic mean inequality. For the projection in question use its own actual crossed deficit \(\varepsilon\) in \((p+\ell^2+\varepsilon)/(2D\ell)\). Substituting \(p=\tau m\), this lies in \([r_0-\Delta/(2D),r_0+2\Delta/D]\). Thus both actual cosines are below \(3/10\) by (5) and \(\Delta/\ell<3/100\). The exterior turn \(\Theta\) is below 1 and is greater than \((29/10)\xi\) by \(\arcsin t\ge t\), (6), and \(3-\xi^2-\Delta/(2m)>29/10\) using \(\xi<23/125,\Delta/m<3/97\).

The two actual sides \(m,z\) have an acute turn, so \(L^2>2m^2>\ell^2\). Conversely \(1-\cos\Theta\ge(11/24)\Theta^2\) for \(0\le\Theta\le1\). Since \(4m\Delta+\Delta^2<3m^2\xi^2\), we obtain
\[
 L^2\le (2m+\Delta)^2-2m^2(1-\cos\Theta)
  <4m^2+\bigl(3-(11/12)(29/10)^2\bigr)m^2\xi^2
  < (2m-m\xi^2)^2\le\tau^2 .
\]
So \(\ell<L<\tau\), impossible for consecutive actual ranks.

### 4.2 Full long base \(\ell\)

Now \(p=\tau\ell\), hence every original vacancy is full with long base \(\ell\), by Ptolemy. The two real bare-adjacent bases both have inward cosine \((\tau+\ell)/(2D)<3/10\). Thus their chord is \(L=2\ell\sqrt{1-(\tau+\ell)^2/(4D^2)}>\ell\). With an \(\ell,\ell\) mark, \(\tau=2\ell-\ell^3/D^2\), and \(\tau>\ell\) gives \(L<2\ell(1-\ell^2/(2D^2))=\tau\). With an \(m,\ell\) mark, \(p=2m^2\) and \(m/\ell=v\) give \(\tau/(2\ell)=v^2\), \((\tau+\ell)/D=(2v+1/v)\xi\). The same true angle sum in §4.1 gives
\[
  \frac{(2v+1/v)^2}{4}\xi^2 >
      \frac{(147/50)^2}{4}\xi^2 >
      2(19897/19400)^2\xi^2 >
      1-v^4 .
\]
The last bound uses \(1-v^4=(1+v^2)\sin^2(\alpha+\eta)\le2(\alpha+\eta)^2\), and the first uses \(v>97/100\). Hence again \(L<\tau\). Both comparisons use exactly the true bare and original crossed legs; they do not depend on how other components meet the cut. This is the final contradiction. \(\square\)

**Reproduction.** Run `sha256sum -c 3240.sha256` and `python3 -IB verify.py | diff -u replay.txt -` for the exact six-heading scalar checks, original component populations and bare-linked vacancy cases, and the upper-rank interval tape. No finite planar sampling or local 3221 role enumeration is used in this h3/h4 proof.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[ranktwo]: https://github.com/blakestone-x/math/blob/fa6222660285ff071729502f41e448b6bd8e11a3/Erdos-132-convex-lattice/rank-two-cut-polygon-20-orders25-and26-3221/theorem.md
