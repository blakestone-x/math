# The sole shared third-rank cut staircase at four original components (3246)

Let \(S\) consist of \(n=25\) or \(26\) distinct planar sites with three greatest realized distances \(D>1>d\). A distance is rare if at most \(n\) original unordered pairs attain it. Let \(A\) be the original diameter endpoints, \(C\) the endpoints of original unit pairs between nonactives (cuts), and \(H=A\cup C\) in its original strict polygon order. Retention suppresses only strictly intermediate original diameter fan leaves in the description.

**Theorem.** Suppose \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\) for the original minimum, \(|H|=20\), there are exactly four original edge-bearing diameter components with a retained path of order at least eight, and all actual cuts are in one occupied jump of the original diameter word. Suppose some two actual cuts share an original endpoint, and the largest original active–active side has the third-smallest actual length \(\tau\). Then \(S\) has two distinct rare distances. No multiple-occupied-jump theorem or presumed fourth-rank exclusion is used.

## 1. The actual 9/10 forced staircase

Suppose failure. By [2199][forest] and [3200][population], the original diameter graph is a forest, \(D\) is rare and all other lengths are rich, no original isolate is unit to two actual diameter mates of one pivot, and the exact distances are
\[
  \lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots<\lambda_{10}=d
                         <\lambda_{11}=1<\lambda_{12}=D .
\]
Put \(p=D^2-1,\delta=1-d^2\); then \(0<\delta<p\). The no-rank low-deficit corollary of [3221][ranktwo] gives \(\delta>2p/3\) in this actual cut and long-path scope. Thus each genuine vacancy has at most one original ordinary double by [3202 §3][smalloutside], and the occupied jump has none. The genuine \(j\) doubles satisfy \(j\le3\). With \(g\) original cut components, \(\beta\) original multiedge components, \(u\) original omitted leaves, \(b\) missing genuine original active flags, \(w\) missing real arms, and \(i\) pins, the original [1960][cuts] unit ledger gives
\[
          1\le j+2-g-\beta-u-b-w-i,\qquad g+\beta+u+b+w+i\le4 .
 \tag{1}
\]
Counting original retained vertices (and original omissions) gives \(|A|\ge R+8+\beta+u-3\ge14\). Here \(3\le c=|C|\le6\).

Let the two actual advancing gap lists of the sole occupied jump be \(G_0,\ldots,G_{a-1}\) and \(Z_0,\ldots,Z_{b_0-1}\), using counts \(a,b_0\) only in this section. The genuine cyclic order is
\[
     W,G_0,\ldots,G_{a-1},N,\ldots,R,Z_0,\ldots,Z_{b_0-1},S,\ldots,W,
\]
where \(WR,NS\) are the two original terminal diameters. An actual cut cell \((r,s)\) is the unit pair \(G_rZ_s\). The cells are coordinatewise ordered [1960 §1][cuts]. The first–first and last–last cells are actual: if either were absent, the actual incident cells at its two end sites would be strictly inverted. In indices with \(G_0=0,Z_0=K\), the oriented span of a cell is \(K+s-r\in\{9,10,11\}\) by [2444 §1][arc]. The active–active original polygon sides all occur in one of the two actual active blocks \(N,\ldots,R\) and \(S,\ldots,W\); no side in the theorem crosses a real cut endpoint. If a cut has span 9, its ten-open long shore contains the entire second active block, so that block has only first-two sides by strict open rank growth. Thus its short active block \(N,\ldots,R\) contains every genuine \(\tau\) side. A span-11 cut would force every \(\tau\) side into the other true active block, impossible. If all cuts had span 10, the fixed antipodal formula would give at most one cut mate per endpoint, contrary to a shared endpoint. Exchange the two oriented lists if needed, so the complementary cyclic spans give all real spans 9 or 10, at least one 9, and all genuine \(\tau\) sides are in \(N,\ldots,R\).

We give exact rules for the actual arms. For any reference cut, every open-shore interval strictly increases under proper inclusion by original diagonal comparison [2444 §1][arc]; an original active has an actual opposing diameter witness, and an open cut site has a unit witness outside that open interval (possibly at one of the cut endpoints). **When attaching one cut endpoint to an open interval, attach it last.** The other endpoint of the actual reference cut is a strict exterior witness: the four vertices consisting of the two former open extremes and both real cut endpoints are convex, and every distance to that witness is at most one, while its distance to the added endpoint is one. Thus the endpoint extension is strict. This argument does not require that the selected open extreme has another mate when it shares a cut endpoint.

* A span-10 cell has nine open vertices in its forward shore through \(N,\ldots,R\). A genuine \(\tau\) side grows, within the open sequence, to either appropriate open prefix or suffix; attaching the endpoint last makes both span-nine endpoint extensions rank at least 11, hence real units. In cell terms the forced true units are \(Z_sG_{r+1}\) if \(r<a-1\) (otherwise \(Z_sN\)), and \(G_rZ_{s-1}\) if \(s>0\) (otherwise \(G_rR\)). A forced cut-cell neighbor therefore has span 9.
* A span-9 cell has ten open vertices in the other, longer shore through \(S,\ldots,W\). In it every open span-\(k\) chord has rank \(k\) or \(k+1\), so every open side is \(m,\ell\). Its full open chord has upper rank 10, for otherwise all spans would have exact lower rank, making the first nine sites an equal-turn circular chain with sides \(m\) and span-two length \(\ell\). Strict growth from spans 7 to 8 gives the half-turn \(\alpha<\pi/15\), and \(\ell/m=2\cos\alpha>2\cos(\pi/12)=\sqrt{2+\sqrt3}\), impossible by the rich minimum [1319][gap]. Thus both endpoint extensions reach rank 11, actual units. In cell terms these are \(G_rZ_{s+1}\) if \(s<b_0-1\) (otherwise \(G_rS\)), and \(Z_sG_{r-1}\) if \(r>0\) (otherwise \(Z_sW\)). These forced cut-cell neighbors have span 10.

In particular from an actual span-9 cell, unless already last, the next cell is \((r,s+1)\). It exists if \(s<b_0-1\), and if \(s=b_0-1\) there can be no later cell with increased \(r\) (its span would be below 9). Similarly after a span-10 cell the next is \((r+1,s)\), unless already last (increasing \(s\) alone at the last row would give span 11). The unit coordinate steps are consecutive because no strictly intermediate ordered cell can fit between them. Starting from the actual \((0,0)\) gives one connected alternating staircase through all endpoints, no simultaneous cut step, and \(g=1\). This is a statement about actual cut incidences, not an inference from \(a+b_0\) alone. Its first and last real cells give one present arm at each original terminal (through \(R\) or \(W\) at the first, and \(N\) or \(S\) at the last). They are two of the four literal original outer arm slots in [1960 §2][cuts]; an internal cut endpoint never supplies an extra active unit. Hence \(w\le2\).

## 2. Marked scales and the two-missing-arm branch

Take six induced original diameter edges: three \(01,34,67\) in the actual retained long path and one in each of three other original components. The exchanged-head argument of [3207 §1][vacancy] gives
\[
        x=p/D^2\le(2-\sqrt3)/4<67/1000,\qquad D^2<27/25 .
 \tag{2}
\]
There is a genuine marked switch, since (1) gives \(b\le2\) and the long retained path has at least five switches between actual runs of original single-coordinate advances. At a real marked switch with genuine fan sides \(x_1,x_2\) and a genuine vacancy with original bases \(z,z'\), [3207 §2][vacancy] gives
\[
 p=2x_1x_2v,\qquad v=\cos(\arcsin(x_1/(2D))+\arcsin(x_2/(2D)))>1/2,
 \qquad p\le zz'.                                              \tag{3}
\]
The fan sides and vacant bases are actual active–active polygon sides, on opposite active blocks. Rich gaps [1319][gap] give \(\ell/m\le\sqrt M<97/50,\ \tau/m\le M=2+\sqrt3,\ \tau<2\ell,\ \lambda_4<2\tau\). Since \(M+M^{-1}=4\), sine addition in (3) gives \(v(1-v^2)\le6x/8\), so concavity at \(1/2,97/100\) and (2) imply \(v>97/100\). Every vacancy has at least one base at most \(\ell\) in \(S,\ldots,W\); hence \(p\le\tau\ell\). No genuine marked switch can use \(\tau\), since it would have \(p\ge2\tau m v>\tau\ell\).

If \(w=2\), the two already forced arms give exactly one at each actual terminal. By (1) and \(g=1\), \(\beta+u\le1\), and indeed \(\beta=1,u=b=i=0,j=3\). The sole true long path has \(R=14-c\), with three real bare companions. The original first-two marked identity and (2) give \(2v m^2\le p\le2M m^2\), and
\[
                  \delta/m+m<(\sqrt{2M}+1/\sqrt{2v})\sqrt p<1
 \tag{4}
\]
using \(\sqrt{2M}<11/4,\ 1/\sqrt{2v}<3/4,\ \sqrt p<11/40\). These are exactly the original h4 \(R=14-c,g=1,w=2\) local roles of [3221][ranktwo], with \(3\le c\le6\) and one actual representative staircase for its list sizes. The rank-two side hypothesis of its main theorem is **not** used. Its local active high-flank/mate tests and low-sum optional original-marked exclusions take the literal diameter cells, actual flags, \(\delta<p,\ D^2<2d^2<1+d^2\) by (2), and the true sum sign. The original strip bounds \(c-1+w\) for \(g=1,c\ge3\), and the arm-protected outside bracket, actual slot overlap/deletion and disjoint supported crossing tests take these same real roles and (4). No pin or omitted-leaf charge is needed here, and no ranks are changed in any projected polygon. These are the same local transport gates enumerated for the h6 use in [3233 §3][six]; only original profile, list size, and population change to their exact h4 rows. The public byte-exact local replay gives \(\mu(d)\le n\), impossible.

## 3. Both true terminal exits and a real bare-linked vacancy

If \(w\le1\), one terminal has its two actual arms, so for its original near cut sides \(a_0,b_0<1\) the centered identity [3207 §2][vacancy] gives
\[
      p=2a_0b_0\cos(\arcsin(a_0/2)-\arcsin(b_0/2))\ge2m^2 .   \tag{5}
\]
Its square-root form is increasing in each side. A real \(m,m\) mark gives \(p<2m^2\), so the actual marked type is either \(m,\ell\) or \(\ell,\ell\). In the former, the cut expression at \(m,\ell\) exceeds the mark there: its angle difference \(\le(\ell-m)/\sqrt3<(\ell+m)/(3\sqrt3)\) is less than the mark angle sum \(\ge(\ell+m)/(2D)\). Monotonicity forces \(a_0=b_0=m\), even if a short near cut side elsewhere had rank four. Thus \(p=2m^2\), \(m/\ell=v\). In the other type \(p=2\ell^2-\ell^4/D^2>2(97/100)\ell^2\). Hence
\[
      p/\ell^2>2(97/100)^2>1,\qquad
        m/D<23/125,\quad \ell/D<19/100,\quad\tau/D<19/50 .      \tag{6}
\]
Use (2), \(p\ge2m^2\), and \(\ell/m<100/97\) in the mixed type or \(p>2(97/100)\ell^2\) in the other. Therefore all three original vacancies have genuine \(\tau\) bases on \(N,\ldots,R\), and first-two opposite bases on \(S,\ldots,W\).

We show that the two original arm scans forced in §1 each have an actual \(d\) exit. For the first span-10 cell, the actual arm \(G_0R=1\) extends one step past its genuine \(d\) exit target, the active predecessor of \(R\) in \(N,\ldots,R\). The interval to that predecessor has span eight, and omits at most the last genuine interior active–active side; of the three actual \(\tau\) bases some one is in it. Expand from that side inside the open prefix, attach the reference endpoint last, and bound above by strict extension to the true active \(R\) at unit. The last span-10 cell similarly gives the actual \(d\) exit from \(Z_{b_0-1}\) to the active successor of \(N\). The near source side in either case is at most \(\ell\): \(WG_0\) lies inside the next forced span-9 cut \((1,0)\)'s long open shore, and \(SZ_{b_0-1}\) inside the previous forced span-9 cut \((a-1,b_0-2)\)'s long open shore, respectively. These neighbor cells really exist since \(c\ge3\) and the staircase alternates.

For a first span-9 cell, the real arm \(Z_0W=1\) extends one step past its predecessor in the ten-open long shore. In the nine-open prefix through that predecessor there must be an upper-rank chord \(k+1\); if not it would be the same regular nine-site, rich-gap contradiction as §1. Thus attaching \(Z_0\) last yields rank ten for its span-nine interval; the remaining upper comparison is the actual unit at the true active \(W\). This is the first terminal's original long \(d\) exit. For the last span-9 cell, use the symmetric nine-open suffix, giving the real \(d\) exit from \(G_{a-1}\) just beyond its genuine arm \(G_{a-1}S\). The near source side of such a long exit has rank at most four: from \(Z_0\) on its actual short side no additional open cut endpoint \(G_r\) may be unit to \(Z_0\) when \(r>0\), since its span is below 9. Similarly at \(G_{a-1}\) no earlier \(Z_s\) on its actual short side can be unit to it. Their short prefixes are therefore strictly increasing through eight original sites at most unit, using their true opposite witnesses, giving \(a_0\le\lambda_4<2\tau\) for the near side. In particular a repeated-unit short prefix is not assumed to be strict at a shared cut mate.

A true bare occupied terminal \(AB=D\) is now impossible. Orient \(B\) on the exit shore and let \(U\) be its actual cut source near \(A\) with \(UB=1\), \(X\) the next active beyond \(B\) on the true exit. Its other jump is vacant (the only occupied jump is the shared strip), so \(AX\le1\), and \(UX=d\) by the genuine tapes above. With \(a_0=AU,z=BX\), actual opposite base \(z'\), the positive inward cosines are
\[
       r_a=(p+a_0^2)/(2Da_0),\qquad r_X\le z/(2D)+z'/D .
\]
For the latter, put \(B=(0,0),X=(z,0)\). The real opposing mate of \(X\) has first coordinate at most \((z^2-p)/(2z)\) since its crossed leg to \(B\) is at most one; its real distance to \(A\) is \(z'\). This uses no mark assumptions. The original polygon places \(U,X\) on the same strict side of the genuine bare diameter. Thus the exact expansion in coordinates \(A=(0,0),B=(D,0)\) is
\[
 UX^2=AX^2-p-2a_0z\{\sqrt{1-r_a^2}\sqrt{1-r_X^2}-r_a r_X\}.
\]
For a long exit \(a_0<2\tau<4\ell,\ z\le\ell,z'=\tau\), and \(r_a<(\sqrt M+2)\ell/D<3/4,\ r_X<19/40\). For a short exit \(a_0\le\ell,\ z=\tau,z'\le\ell\), and \(r_a<(\sqrt M+1/2)\ell/D<1/2,\ r_X<19/50\). Here \(p/m\le2\sqrt M\,\ell\) from (3). Both squared bounds sum to less than one. Hence \(UX^2<1-p<d^2\), contradicting the actual exit.

Thus both components incident to the sole occupied jump are nonbare. By \(g=1\) and (1), \(\beta\ge2\) gives \(b\le1,\ \beta\le3\). The true physical opened component cycle has three vacancies and two intervening components, at most one nonbare. The actual bare-linked run lengths are therefore three, or two and one in either order; since at least two vacancies are full, one truly full vacancy shares a bare endpoint with another actual vacancy. The two genuine \(\tau\) bases in this comparison are on \(N,\ldots,R\), and the original actual other bases are on \(S,\ldots,W\).

## 4. The two genuine opposite-shore bases at that bare

A full vacancy has \(p=\tau r\) for its actual opposite-shore base \(r=m\) or \(\ell\) (subtract squared distances with one base horizontal; the two opposed mates have equal heights and difference \(p/\tau\), as in [3207 §3][vacancy]). At the common bare of the present proof the two actual opposite-shore base rays point on opposite sides of the bare's one true diameter, by strict original convex order. If their positive cosines toward that diameter ray are \(r_1,r_2\), the exterior turn is \(\arcsin r_1+\arcsin r_2\): the two interior angles from that ray are their arccosines. We compute the actual opposite-shore span-two chord \(L\) from the two bases.

### 4.1 Full opposite-shore base \(m\)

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

The full vacancy cosine is \(r_0=(\tau+m)/(2D)\). If the neighbor's opposite-shore base \(z=m\), it is full by Ptolemy equality, with the same cosine. For \(z=\ell\) the two actual crossed squared deficits sum to at most \(2\tau\Delta\) by Ptolemy and the geometric–arithmetic mean inequality. For the projection in question use its own actual crossed deficit \(\varepsilon\) in \((p+\ell^2+\varepsilon)/(2D\ell)\). Substituting \(p=\tau m\), this lies in \([r_0-\Delta/(2D),r_0+2\Delta/D]\). Thus both actual cosines are below \(3/10\) by (5) and \(\Delta/\ell<3/100\). The exterior turn \(\Theta\) is below 1 and is greater than \((29/10)\xi\) by \(\arcsin t\ge t\), (6), and \(3-\xi^2-\Delta/(2m)>29/10\) using \(\xi<23/125,\Delta/m<3/97\).

The two actual sides \(m,z\) have an acute turn, so \(L^2>2m^2>\ell^2\). Conversely \(1-\cos\Theta\ge(11/24)\Theta^2\) for \(0\le\Theta\le1\). Since \(4m\Delta+\Delta^2<3m^2\xi^2\), we obtain
\[
 L^2\le (2m+\Delta)^2-2m^2(1-\cos\Theta)
  <4m^2+\bigl(3-(11/12)(29/10)^2\bigr)m^2\xi^2
  < (2m-m\xi^2)^2\le\tau^2 .
\]
So \(\ell<L<\tau\), impossible for consecutive actual ranks.

### 4.2 Full opposite-shore base \(\ell\)

Now \(p=\tau\ell\), hence every original vacancy is full with opposite-shore base \(\ell\), by Ptolemy. The two real bare-adjacent bases both have inward cosine \((\tau+\ell)/(2D)<3/10\). Thus their chord is \(L=2\ell\sqrt{1-(\tau+\ell)^2/(4D^2)}>\ell\). With an \(\ell,\ell\) mark, \(\tau=2\ell-\ell^3/D^2\), and \(\tau>\ell\) gives \(L<2\ell(1-\ell^2/(2D^2))=\tau\). With an \(m,\ell\) mark, \(p=2m^2\) and \(m/\ell=v\) give \(\tau/(2\ell)=v^2\), \((\tau+\ell)/D=(2v+1/v)\xi\). The same true angle sum in §4.1 gives
\[
  \frac{(2v+1/v)^2}{4}\xi^2 >
      \frac{(147/50)^2}{4}\xi^2 >
      2(19897/19400)^2\xi^2 >
      1-v^4 .
\]
The last bound uses \(1-v^4=(1+v^2)\sin^2(\alpha+\eta)\le2(\alpha+\eta)^2\), and the first uses \(v>97/100\). Hence again \(L<\tau\). Both comparisons use exactly the true bare and original crossed legs; they do not depend on how other components meet the cut. This contradicts the rich failure in both tiers. The diameter and a smaller actual length are rare as stated. \(\square\)

**Reproduction.** Run `sha256sum -c 3246.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The verifier checks the exact alternating cut-cell and genuine terminal indices, scalar and bare-link cases and the published original h4 local role replay. No numeric geometry or rank-four hypothesis is used.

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
[tiers]: https://github.com/blakestone-x/math/blob/3b61d3ca3162607cca4f246ed0342f700360dd17/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-asymmetric-three-and-four-components-3240/theorem.md
