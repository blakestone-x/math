# A single third-rank shore in a balanced weak 20-site cut polygon (3241)

Let \(S\) consist of \(n=25\) or \(26\) distinct planar points with three greatest realized distances \(D>1>d\). A length is rare if at most \(n\) original unordered pairs attain it. Let \(A\) be the original diameter endpoints, \(C\) the endpoints of original unit pairs between nonactives (cuts), and \(H=A\cup C\) in original strict convex order. Retention suppresses only strictly intermediate original diameter fan leaves in the description.

**Theorem.** Suppose the original minimum \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\), the number \(h\) of edge-bearing diameter components is three or four, and some retained diameter path has order at least eight. Suppose the unique actual cut has nine original actives on each open shore in \(H\). If exactly one shore contains an original active–active side of the third-smallest actual length \(\tau\), then \(S\) has two distinct rare distances. The case with an actual \(\tau\) side on **both** shores is not asserted; neither are shared or additional cuts.

## 1. Original roles, six induced headings, and the one shore condition

Suppose failure. By [2199][forest] and [3200][population], the original diameter is rare, all other realized distances are rich, the diameter graph is a forest, and no original diameter isolate is unit to two true mates of one pivot. There are exactly twelve distances
\[
 \lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots<\lambda_{10}=d
                   <\lambda_{11}=1<\lambda_{12}=D .
\]
Set \(p=D^2-1,\ \delta=1-d^2\), so \(0<\delta<p\). Here \(|H|=20\), and the no-rank low-deficit corollary of [3221][ranktwo] gives \(\delta>2p/3\). Its scope includes the actual weak cut and this long retained path regardless of the side ranks. The original local two-junction comparison [3202 §3][smalloutside] then gives at most one actual double per vacancy; the occupied jump has none by original cut crossing. With \(j\) actual doubles, \(\beta\) original multiedge components, \(u\) original omitted fan leaves, \(b\) original missing active switch/leg flags, \(w\) missing genuine occupied arms and \(i\) pins, [1960][cuts] gives
\[
         1\le j+1-\beta-u-b-w-i,\qquad j\le h-1,\qquad
                          \beta+u+b+w+i\le h-1 .                   \tag{1}
\]
In particular \(b\le h-2\), so a real switch is marked among the long retained path's at least five genuine switches. These are the actual changes between runs of original single-coordinate advances [3207 §1][vacancy]; no unit is inserted when a run is described by its retained extremes.

For \(h=4\), take three induced real long-path edges \(01,34,67\) and one from each of three other components. For \(h=3\), (1) gives \(\beta+u\le2\). If \(\beta=1\), the long retained order is \(14-u\ge13\) and we take four induced edges there and the two bares. Otherwise \(\beta=2,u=0\), and the two retained orders sum to 16 with one bare. If the larger is at least 11, take four induced edges in it and one in each other component; else take three in the long path (at least eight), two in the other (at least six) and the bare. Retained edges and the chosen matching are induced in the original graph. The six exchanged-head projective comparison [3207 §1][vacancy] gives
\[
       x:=p/D^2\le(2-\sqrt3)/4<67/1000,\qquad D^2<27/25 .      \tag{2}
\]

Every open shore has nine true active sites. By [2444 §1][arc], nested chord lengths strictly grow under proper interval inclusion within a shore and through either endpoint (not both): actual original opposite diameter mates supply the needed witnesses. Thus every original active–active polygon side has rank at most three. If an interval on the unique \(\tau\) shore contains a genuine \(\tau\) side and not both cut endpoints, its rank at span \(k\) is exactly \(k+2\): from the rank-three side take \(k-1\) strict inclusions, and to bound above extend strictly to a span-nine chord ending at a single cut endpoint with rank at most 11. In particular this shore forces two real unit arms at different terminal cells of the single occupied jump. The opposite shore has only first-two original active–active sides. No shared cut endpoint is present or used in these rank comparisons.

At a real marked switch on its genuine local fan sides \(a,b\), and for actual vacant bases \(z,z'\), the true three-diameter identity and Ptolemy respectively give [3207 §2][vacancy]
\[
         p=2abv,\qquad v=\cos(\arcsin(a/(2D))+\arcsin(b/(2D)))>1/2,
         \qquad p\le zz'.                                       \tag{3}
\]
The genuine same-shore sides in each comparison are original active–active sides on opposing shores. Let \(M=2+\sqrt3\). Rich gaps [1319][gap] give \(\ell/m\le\sqrt M<97/50\), \(\tau/m\le M\) and \(\tau<2\ell\). Since \(M+M^{-1}=4\), sine addition implies \(v(1-v^2)\le6x/8\). The values of \(z-z^3\) at \(1/2,97/100\) exceed \(3(67/1000)/4\), so concavity gives \(v>97/100\). At every vacancy \(p\le\tau\ell\); therefore a marked \(\tau\) side would give \(p\ge2\tau m v>\tau\ell\), a contradiction.

## 2. Two missing arms or a completed terminal

There are at most two missing arms. If \(w=2\), (1) rules out \(h=3\), and at \(h=4\) forces \(\beta=1,u=b=i=0,\ j=3\), the original \(P_{12}\) and three bare edges with \(R=12,c=2\). The two actual present arms are exactly one per terminal. The marked types are first-two, so \(2v m^2\le p\le2M m^2\) and
\[
   \delta/m+m<(\sqrt{2M}+1/\sqrt{2v})\sqrt p <1
\]
using \(\sqrt{2M}<11/4,\ 1/\sqrt{2v}<3/4,\ \sqrt p<11/40\) from (2). These are exactly the original local gates for the h4 \(R=12,c=2\) attachment in [3221][ranktwo]; only its local rows are used, not its rank-two side requirement. For precision there is no hidden leaf, no pin, and no unavailable real active flag beyond the occupied crossed legs. The strip cost is \(1+w=3\) on the original cut. The active high-flank, strict mate comparisons and local optional low-sum exclusions use actual diameter cells and real unit flags, \(\delta<p,\ D^2<2d^2<1+d^2\) by (2), and the true sum sign. The joint outside computation uses the original protected arm brackets, the exact flank ratio above, and the original crossing rule on disjoint supported pairs. These are also spelled out in [3233 §3][six] for the same local method. All actual double orientations and original singles are in the immutable local h4 role replay. Thus \(\mu(d)\le n\), a contradiction in this row.

If \(w\le1\), some original terminal has its actual full arm pair. With its two near sides \(a_0,b_0<1\), the centered identity [3207 §2][vacancy] gives
\[
        p=2a_0b_0\cos(\arcsin(a_0/2)-\arcsin(b_0/2))\ge2m^2.   \tag{4}
\]
The square-root form is increasing in both variables on \((0,1)\), and equals \(2m^2\) at \(m,m\). Thus a true \(m,m\) mark, giving \(p=2m^2-m^4/D^2\), is impossible. Fix a real \(m,\ell\) or \(\ell,\ell\) marked type. If mixed, the cut expression at \(m,\ell\) is strictly greater than the corresponding marked expression: its angle difference is at most \((\ell-m)/\sqrt3<(\ell+m)/(3\sqrt3)\), below the mark sum \(\ge(\ell+m)/(2D)\). Monotonicity then forces \(a_0=b_0=m\), hence \(p=2m^2\) and \(m/\ell=v\). If the mark is \(\ell,\ell\), its identity gives \(p=2\ell^2-\ell^4/D^2>2(97/100)\ell^2\). In either case
\[
          p/\ell^2>2(97/100)^2>1,\qquad
       m/D<23/125,\quad \ell/D<19/100,\quad \tau/D<19/50 .       \tag{5}
\]
Use (2), \(p\ge2m^2\), and \((\ell/D)^2<(67/1000)(100/97)^2/2\) or \((67/1000)/(2\cdot97/100)\), together with \(\tau<2\ell\). Hence every vacancy has \(\tau\) on the unique \(\tau\) shore and its other side \(m\) or \(\ell\).

## 3. Real exits and original vacancy adjacency

There are \(h-1\ge2\) distinct actual \(\tau\) vacancy sides. Each of the two span-eight endpoint intervals on their shore excludes only one of the eight genuine interior side positions, so both intervals contain a \(\tau\) and therefore both are literally \(d\). We claim neither occupied terminal can be bare. For a bare terminal \(AB=D\), let \(B\) be on the \(\tau\) shore, \(U\) the cut source near its other end \(A\) with true arm \(UB=1\), and \(X\) the next actual active beyond \(B\) on its \(d\) exit. Thus \(UX=d\); \(X\) is across a true vacancy, so \(AX\le1\). Set \(a_0=AU,z=BX\), \(z'\) the actual opposite base. The inward cosines on \(AB\) are
\[
  r_a=(p+a_0^2)/(2Da_0),\qquad r_X=(D^2+z^2-AX^2)/(2Dz)
                 \le z/(2D)+z'/D .
\]
For the last inequality put \(B=(0,0),X=(z,0)\), use the opposite real mate of \(X\)'s crossed distance at most unit to \(B\), then its distance \(z'\) to \(A\). This does not presume mark completeness. The near cut side \(a_0\le\tau\) by the strict original nine-step prefix through the real opposite endpoint (rank at most 11); hence \(r_a\le(p/m+\tau)/(2D)<(\sqrt M+1)\ell/D<14/25\). Also \(r_X<19/50\) since \(z\le\tau,z'\le\ell\). They are on the same strict side of \(AB\), by original order. In coordinates \(A=(0,0), B=(D,0)\), subtract squares to obtain
\[
 UX^2=AX^2-p-2a_0z\bigl(\sqrt{1-r_a^2}\sqrt{1-r_X^2}-r_a r_X\bigr).
\]
The parenthesis is positive because \((14/25)^2+(19/50)^2<1\). Thus \(UX^2<1-p<d^2\), contradicting the actual exit.

Both ends of the occupied gap are now nonbare, so \(\beta\ge2\). Among the \(h-2\) interior components of the opened physical component cycle there is at most one other nonbare when \(h=4\), and none when \(h=3\), by (1). For \(h=3\) the two vacancies surround a true bare, both with full legs because \(b=0\). For \(h=4\) the three vacancies form a run of three or runs \(2+1\), linked through actual bare components, with at most one singleton. Since \(b\le1\) there are at least two full vacancies. Thus the genuine same pattern exists in either order: a full vacancy adjacent to another original vacancy through one actual bare component.

## 4. The two genuine non-\(\tau\) bases at that bare

A full vacancy has \(p=\tau r\) for its actual non-\(\tau\) base \(r=m\) or \(\ell\) (subtract squared distances with one base horizontal; the two opposed mates have equal heights and difference \(p/\tau\), as in [3207 §3][vacancy]). At the common bare from §3 the two actual non-\(\tau\) base rays point on opposite sides of the bare's one true diameter, by strict original convex order. If their positive cosines toward that diameter ray are \(r_1,r_2\), the exterior turn is \(\arcsin r_1+\arcsin r_2\): the two interior angles from that ray are their arccosines. We compute the actual non-\(\tau\)-shore span-two chord \(L\) from the two bases.

### 4.1 Full non-\(\tau\) base \(m\)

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

The full vacancy cosine is \(r_0=(\tau+m)/(2D)\). If the neighbor's non-\(\tau\) base \(z=m\), it is full by Ptolemy equality, with the same cosine. For \(z=\ell\) the two actual crossed squared deficits sum to at most \(2\tau\Delta\) by Ptolemy and the geometric–arithmetic mean inequality. For the projection in question use its own actual crossed deficit \(\varepsilon\) in \((p+\ell^2+\varepsilon)/(2D\ell)\). Substituting \(p=\tau m\), this lies in \([r_0-\Delta/(2D),r_0+2\Delta/D]\). Thus both actual cosines are below \(3/10\) by (5) and \(\Delta/\ell<3/100\). The exterior turn \(\Theta\) is below 1 and is greater than \((29/10)\xi\) by \(\arcsin t\ge t\), (6), and \(3-\xi^2-\Delta/(2m)>29/10\) using \(\xi<23/125,\Delta/m<3/97\).

The two actual sides \(m,z\) have an acute turn, so \(L^2>2m^2>\ell^2\). Conversely \(1-\cos\Theta\ge(11/24)\Theta^2\) for \(0\le\Theta\le1\). Since \(4m\Delta+\Delta^2<3m^2\xi^2\), we obtain
\[
 L^2\le (2m+\Delta)^2-2m^2(1-\cos\Theta)
  <4m^2+\bigl(3-(11/12)(29/10)^2\bigr)m^2\xi^2
  < (2m-m\xi^2)^2\le\tau^2 .
\]
So \(\ell<L<\tau\), impossible for consecutive actual ranks.

### 4.2 Full non-\(\tau\) base \(\ell\)

Now \(p=\tau\ell\), hence every original vacancy is full with non-\(\tau\) base \(\ell\), by Ptolemy. The two real bare-adjacent bases both have inward cosine \((\tau+\ell)/(2D)<3/10\). Thus their chord is \(L=2\ell\sqrt{1-(\tau+\ell)^2/(4D^2)}>\ell\). With an \(\ell,\ell\) mark, \(\tau=2\ell-\ell^3/D^2\), and \(\tau>\ell\) gives \(L<2\ell(1-\ell^2/(2D^2))=\tau\). With an \(m,\ell\) mark, \(p=2m^2\) and \(m/\ell=v\) give \(\tau/(2\ell)=v^2\), \((\tau+\ell)/D=(2v+1/v)\xi\). The same true angle sum in §4.1 gives
\[
  \frac{(2v+1/v)^2}{4}\xi^2 >
      \frac{(147/50)^2}{4}\xi^2 >
      2(19897/19400)^2\xi^2 >
      1-v^4 .
\]
The last bound uses \(1-v^4=(1+v^2)\sin^2(\alpha+\eta)\le2(\alpha+\eta)^2\), and the first uses \(v>97/100\). Hence again \(L<\tau\). Both comparisons use exactly the true bare and original crossed legs; they do not depend on how other components meet the cut. This is a contradiction in each full-vacancy tier. Therefore the single-\(\tau\)-shore balanced case has two distinct rare distances as stated. \(\square\)

**Reproduction.** Run `sha256sum -c 3241.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The verifier checks the literal nine-open tape, six-heading constants and original run/role cases, and replays the unmodified 3221 h4 local attachment. No planar numeric sampling is used.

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
