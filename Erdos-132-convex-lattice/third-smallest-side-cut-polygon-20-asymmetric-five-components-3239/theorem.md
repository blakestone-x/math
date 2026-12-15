# Five-component weak 20-site polygons: the single cut with 8/10 active shores (3239)

Let \(S\) be \(n=25\) or \(26\) distinct planar sites with top three distances \(D>1>d\). A distance is rare if at most \(n\) original unordered pairs attain it. Write \(A\) for the original diameter endpoints and \(C\) for the endpoints of original unit pairs between nonactives (cuts). The polygon \(H=A\cup C\) is taken in original strict convex order. Retention suppresses strictly intermediate original fan leaves only in the description.

**Theorem.** Suppose the original minimum \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\); there are exactly five edge-bearing original diameter components, at least one having a retained path of order at least eight; and there is exactly one original cut whose two open shores in \(H\) contain eight and ten original actives. If the largest original active–active side length is the third-smallest distance \(\tau\), then \(S\) has two distinct rare distances. This is an independent proof of the asymmetric singleton sector, not an assertion about a fourth-smallest side or all configurations of either order.

## 1. The long shore forces two true unit arms and both real \(d\) exits

Suppose failure. By [2199][forest] and [3200][population] the diameter is rare, all smaller lengths are rich, there are exactly twelve actual distances \(\lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots<\lambda_{10}=d<\lambda_{11}=1<\lambda_{12}=D\), and there is no actual selected fan seam. Write \(p=D^2-1\), \(\delta=1-d^2\). Then \(0<\delta<p\). The no-rank low-deficit corollary of [3221][ranktwo] gives \(\delta>2p/3\) (here \(|A|+|C|=20,\ n=25,26,\ h=5\), and there is a long retained path and a cut). There is exactly one occupied jump and four vacant jumps in the original diameter word. The local [3202 §3][smalloutside] comparison excludes two actual ordinary doubles at one vacancy in this deficit band; no original occupied jump has an ordinary double by cut crossing. Thus the actual double count \(j\le4\).

With \(\beta\) multiedge components, \(u\) original omitted leaves, \(b\) missing original active flags (switches or vacant legs), \(w\) missing original occupied arms and \(i\) pins, the original [1960][cuts] identity gives
\[
  1\le j+1-\beta-u-b-w-i,\qquad j+i\le n-20,\qquad
  \beta+u+b+w+i\le4 .                                         \tag{1}
\]
In particular \(b\le3\) and there is a genuine marked switch, since the long retained path has at least five original switches, and a genuine full vacancy, since there are four vacancies. True switches are changes between original runs of different one-coordinate advances; retaining extremes does not remove such a switch count, by [3207 §1][vacancy]. Some omitted leaves can enter those original flags, and are not removed from any pair count.

Take the three induced original path diameter edges \(01,34,67\) and one edge from each of four other genuine components. The seven edges induce a matching in the original graph. The exchanged-head inequality [3207 §1][vacancy] at the nearest projective headings gives
\[
         x:=p/D^2\le\sin^2(\pi/14)<(11/49)^2,\qquad p<1/15,\quad D^2<16/15.
 \tag{2}
\]
Both exchanged pairs are at most unit, since they are not diameters in the induced matching. The elementary sine comparison uses \(\pi<22/7\); in particular \(p=xD^2<(11/49)^2(16/15)<1/16\).

Label the ten-open long shore \(P_1,\ldots,P_{10}\) and its cut endpoints \(P_0,P_{11}\). By [2444 §1][arc], nested intervals strictly increase in distance on an open shore, and likewise through either actual cut endpoint when only it is included: all ten original vertices are actives with real diameter mates in the opposite open shore. All open chords are below unit, and all endpoint chords are at most unit. The open rank at span \(k\) is \(k\) or \(k+1\) by extending and refining nested intervals through the available ten low ranks. In particular every long open side is \(m\) or \(\ell\).

**Each** of the nine-vertex open intervals \(P_1,\ldots,P_9\) and \(P_2,\ldots,P_{10}\) contains a chord of upper rank \(k+1\). If one did not, its sides would all equal \(m\) and two-step chords equal \(\ell\). Strict convexity fixes equal turns with one sign, making this a nine-site circular chain of angular half-step \(\alpha>0\) with \(8\alpha<\pi\). The strict increase at spans 7,8 implies \(\sin(8\alpha)>\sin(7\alpha)\), hence \(\alpha<\pi/15\). Then \(\ell/m=2\cos\alpha>2\cos(\pi/12)=\sqrt{2+\sqrt3}\), contrary to the rich minimum bound [1319][gap]. Consequently the full long open span nine is \(d\). Its two strict endpoint extensions of span ten, \(P_0P_{10}\) and \(P_1P_{11}\), are the two **real unit arms**. Each span-nine endpoint interval \([0,9]\), \([2,11]\) contains its corresponding upper chord from the nine-vertex open prefix or suffix. Its rank is at least ten by nested inclusion, and at most ten by extension to the real unit arm. So \(P_0P_9=P_2P_{11}=d\) are both actual long exits. These are relative to actual original terminal diameters; no virtual point is counted.

At each true marked switch, on original fan sides \(a,b\), and at each true vacancy on its two original bases \(z,z'\), we have
\[
 \begin{split}
 &p=2ab v,\qquad v=\cos(\arcsin(a/(2D))+\arcsin(b/(2D)))>1/2,\\
 &p\le zz'.
 \end{split}                                                   \tag{3}
\]
These are respectively [3207 §2][vacancy]'s actual signed three-diameter identity and Ptolemy with true crossed legs at most unit, independent of whether they are marked. The real fan sides and vacancy bases are original active–active polygon sides, on opposite shores. By [1319][gap], with \(M=2+\sqrt3\),
\(\ell/m\le\sqrt M<49/25\), \(\tau/m\le M\), \(\tau<2\ell\), and \(\lambda_4<2\tau\); both branches of each next rich-gap bound are strictly below twice the previous length. Since \(M+M^{-1}=4\), sine addition in (3) gives \(v(1-v^2)\le 6p/(8D^2)\). The concave function \(z-z^3\) at \(1/2,49/50\) exceeds \(3(11/49)^2/4\), hence \(v>49/50\) at every genuine mark. Every vacancy has \(p\le\tau\ell\) by the long-side rule. Thus a genuine mark using \(\tau\) is impossible: it would have \(p\ge2\tau m v>\tau\ell\).

## 2. The lower-arm branch uses only the original local role certificate

The two established long arms lie at different original terminal cells, so \(w\le2\). If \(w=2\), (1) gives \(\beta+u\le2\). The original h5 profiles with \(c=2\) in this budget are \((R,T,u)=(10,0,0),(9,0,1),(9,3,0),(8,4,0)\) (where \(T=0\) for no second multiedge path). This follows by counting the original vertices of the retained paths, two per bare component, and the actual omitted leaf. Keeping all four rows is safe even if a particular one is not an 8/10 split.

Some first-two mark exists. Consequently \(2v m^2\le p\le2M m^2\), and by (2) its scales give
\[
  \delta/m+m<\bigl(\sqrt{2M}+1/\sqrt{2v}\bigr)\sqrt p<1 .       \tag{4}
\]
For example \(\sqrt{2M}<11/4,\ 1/\sqrt{2v}<3/4,\ \sqrt p<1/4\) suffice. The **local h5 c2 \(w=2\) rows** of [3221][ranktwo] now apply, not its rank-two hypothesis: the original unit budget is (1), the local strip has cost at most \(1+w=3\), and exactly one actual arm is filled at either terminal. The strict original high-flank and mate comparisons, three low-sum actual-mark exclusions and the joint outside-slot test use precisely those original roles, \(D^2<2d^2<1+d^2\) from (2) and \(\delta<p\), and the unchanged ratio (4), as in [3233 §3][six] for the same local test. The original omitted-leaf charge, if needed in a listed row, is the two-contact comparison of [3215 §3][ranktwo21]. The smaller retained polygon does not change original unit counts. If a pin is present, (1) gives \(j\ge3+b+i,\ i\le1,\ b\le1\); a vacant insertion needs both legs absent, and an occupied insertion both arms absent at one terminal [2678 §5][pins]. Neither is possible, and the original two-contact cap into \(H\) is retained. Thus all necessary sources and their real unit marks are the literal h5 c2 rows of the immutable verifier (with the real cut split); it gives \(\mu(d)\le n\). The proof does not substitute \(m,\ell\) for any low active–active side in these local comparisons.

It remains \(w\le1\). Some terminal's full arm pair is now actually present. For its two near same-shore sides \(a_0,b_0\) the actual cut and terminal diameter give [3207 §2][vacancy]'s centered identity
\[
     p=2a_0b_0\cos(\arcsin(a_0/2)-\arcsin(b_0/2))\ge2m^2 .
 \tag{5}
\]
In its square-root form this is increasing in both \(a_0,b_0\) on \((0,1)\), and equals \(2m^2\) at \(m,m\). Hence no genuine mark is \(m,m\). Fix a real \(m,\ell\) or \(\ell,\ell\) mark. In the first case, the cut expression at \(m,\ell\) is strictly greater than the mark expression there: the cut angle difference is at most \((\ell-m)/\sqrt3<(\ell+m)/(3\sqrt3)\), since \(\ell/m<2\), whereas the mark angle sum is at least \((\ell+m)/(2D)\). Monotonicity in (5) therefore forces both actual near sides at a full terminal to be \(m\), even though a short-side cut neighbor could be larger than \(\ell\). Thus in this marked type \(p=2m^2\) and \(\ell/m=1/v\). In the \(\ell,\ell\) marked type \(p=2\ell^2-\ell^4/D^2>2(49/50)\ell^2\) by (3). Accordingly
\[
         p/\ell^2>2(49/50)^2,\qquad
         m/D<4/25,\quad \ell/D<1/6,\quad \tau/D<1/3.
 \tag{6}
\]
Use (2) and \(p\ge2m^2\) for \(m/D\); in the mixed type use \((\ell/D)^2<(50/49)^2(11/49)^2/2\), and in the other use \(\ell/D<55/343\). The last bound follows from \(\tau<2\ell\). Since \(p>\ell^2\), every original vacancy has its actual short base \(\tau\), and its actual long base is \(m\) or \(\ell\).

## 3. No occupied terminal can be a bare component

Suppose the occupied gap ends at a genuine bare diameter \(AB\), with \(A\) short and \(B\) long. Let \(U\) be the adjacent cut endpoint on the short shore so \(UB=1\) is one of the forced actual long arms. Let \(X\) be the next long active beyond \(B\); the actual long exit gives \(UX=d\). Since the component is a true bare, \(X\) is across its next actual vacancy, so \(AX\le1\). Put \(a_0=AU,\ z=BX\), and let \(z'\) be the true opposite vacancy base. The positive projections onto the inward diameter rays are
\[
 r_a=(p+a_0^2)/(2Da_0),\qquad r_X=(D^2+z^2-AX^2)/(2Dz)
               \le z/(2D)+z'/D .
\]
For the last bound put \(B=(0,0),X=(z,0)\). The far mate of \(X\) has first coordinate at most \((z^2-p)/(2z)\), since its cross leg to \(B\) is at most one; its distance to \(A\) is \(z'\). Substitute \(z\le\ell,z'=\tau\) to get \(r_X<5/12\). The short endpoint prefix contains eight strictly ordered distances at most unit, so its first side \(a_0\le\lambda_4<2\tau<4\ell\). Using \(p/m\le2\sqrt M\,\ell\) from (3) gives \(r_a<(\sqrt M+2)\ell/D<33/50\). These bounds do not assume the other cut arm is filled.

The original order places \(U,X\) on the same side of line \(AB\) (their incidences are along the original arc from \(A\), through cut endpoint \(U\), to \(X\) before terminal \(B\), or the reverse). With \(A=(0,0), B=(D,0)\), direct subtraction gives
\[
 UX^2=AX^2-p-2a_0z\bigl(\sqrt{1-r_a^2}\sqrt{1-r_X^2}-r_a r_X\bigr).
\]
The parenthesis is positive since \((33/50)^2+(5/12)^2<1\). Thus \(UX^2<1-p<d^2\), contradicting the actual exit. This excludes either occupied terminal being bare.

Now \(\beta\ge2\). Counting \(18=|A|\ge R+10+\beta+u-3\) gives \(\beta+u\le3\). Open the physical component cycle at the actual occupied gap. The four actual vacancies are linked through three original interior components. Of these at most one is nonbare (both end components are nonbare). The bare-connected runs therefore have sizes \(4\), \(3+1\), \(2+2\), or \(1+3\); at most one vacancy lies in a singleton run. Equation (1) gives \(b\le2\), so at least two distinct actual vacancies are full. In particular there is a full vacancy with a genuine adjacent vacancy through a common true bare component.

## 4. The exact two-step obstruction at that bare component

A full vacancy has \(p=\tau r\) where \(r\in\{m,\ell\}\) is its actual long base: put its \(\tau\) base on a horizontal axis, subtract squared endpoint distances, and the opposite mates have equal heights and separation \(p/\tau\) [3207 §3][vacancy]. Fix the resulting \(r=p/\tau\); any full vacancy gives this same value. Let an actual full vacancy and its real neighboring vacancy flank the bare chosen in §3. The long shore there uses two consecutive actual vacancy bases through its one bare endpoint. At that endpoint the two rays have positive inward cosines into its one real diameter and are on **opposite** sides of its diameter line, by the original strict polygon order. Therefore the directed exterior turn is the sum of the arcsines of their two inward cosines (their interior angle is the sum of the two arccosines). There is no auxiliary continuous approximation or assumption that any other component is bare.

### 4.1 A full vacancy has \(r=m\)

Put \(\xi=m/D\) and \(\Delta=\ell-m\). In the mixed marked case, \(\ell/m=1/v<50/49\) and \(p=2m^2\). In the other case, \(p>2(49/50)\ell^2\) and \(p=\tau m<2\ell m\), so again \(\ell/m<50/49\). Also
\[
        \tau\ge 2m-m^3/D^2,\qquad \Delta/m<(2/3)\xi^2.          \tag{7}
\]
For the first inequality use \(\tau=2m\) in the mixed marked case, or \(2\ell^2-\ell^4/D^2\ge2m^2-m^4/D^2\) in the other. For the second, in the mixed type write \(v=\cos(\alpha+\eta)\) with the two true mark half-turns. The derivative of \(\arcsin\) is below \(101/100\) for arguments between 0 and \((50/49)(4/25)/2\), so \(\alpha+\eta<(11/10)\xi\) and \(\Delta/m=(1-v)/v\le(\alpha+\eta)^2/(2v)<(2/3)\xi^2\). In the other type, \(2\ell^2-\ell^4/D^2=p<2\ell m\) gives directly \(\Delta/m<(\ell/m)^3\xi^2/2<(2/3)\xi^2\).

The full vacancy has long inward cosine \(r_0=(\tau+m)/(2D)\). If the adjoining actual long base \(z\) is \(m\), both legs are full by equality in vacancy Ptolemy and its cosine is also \(r_0\). If \(z=\ell\), the two actual crossed squared deficits \(\varepsilon_0,\varepsilon_1\) are nonnegative and sum to at most \(2\tau\Delta\): Ptolemy gives
\[
        1+p\le \tau\ell +\sqrt{(1-\varepsilon_0)(1-\varepsilon_1)}
                       \le \tau\ell +1-(\varepsilon_0+\varepsilon_1)/2.
\]
The projection across the actual leg with its own \(\varepsilon\) is \((p+\ell^2+\varepsilon)/(2D\ell)\), so it lies between \(r_0-\Delta/(2D)\) and \(r_0+2\Delta/D\), using \(1<\tau/\ell<2\). These formulas refer only to existing true sides and the literal crossed legs (a missing mark still gives an actual length). By (6) and \(\Delta/\ell<1/50\), both actual cosines are below \(13/50\). The exterior turn \(\Theta\) therefore satisfies \(0<\Theta<1<\pi/2\); by \(\arcsin t\ge t\), (7), and \(\Delta/m<1/49\),
\[
       \Theta\ge 2r_0-\Delta/(2D)>
                       (29/10)\xi .
\]
For example \(3-\xi^2-\Delta/(2m)>29/10\) uses \(\xi<4/25\).

Let \(L\) be the actual long two-step chord on those two adjoining vacancy bases \(m,z\). Since its directed turn is acute and \(z\ge m\), \(L^2=m^2+z^2+2mz\cos\Theta>2m^2>\ell^2\). Conversely, \(1-\cos\Theta\ge(11/24)\Theta^2\) for \(0\le\Theta\le1\), by the fourth-order cosine bound. Hence
\[
 \begin{split}
 L^2&\le (2m+\Delta)^2-2m^2(1-\cos\Theta)\\
    &<4m^2+3m^2\xi^2-(11/12)(29/10)^2m^2\xi^2
       <(2m-m\xi^2)^2\le \tau^2 .
 \end{split}
\]
Here \(4m\Delta+\Delta^2<3m^2\xi^2\) by (7), and \((11/12)(29/10)^2>7\). This gives a real length strictly between consecutive actual ranks \(\ell,\tau\), impossible.

### 4.2 A full vacancy has \(r=\ell\)

Now \(p=\tau\ell\); Ptolemy forces every vacancy to have long base \(\ell\) and both true legs at unit. Thus the two consecutive long bases at the chosen real bare both have length \(\ell\) and inward cosine \((\tau+\ell)/(2D)\). The real two-step chord is
\[
                    L=2\ell\sqrt{1-(\tau+\ell)^2/(4D^2)}>\ell ,
\]
since \((\tau+\ell)/(2D)<1/4\) by (6). If the chosen actual mark is \(\ell,\ell\), then \(\tau=p/\ell=2\ell-\ell^3/D^2\). Because \(\tau>\ell\), the strict square-root bound gives \(L<2\ell(1-\ell^2/(2D^2))=\tau\). If the actual mark is \(m,\ell\), \(p=2m^2\) and \(\ell/m=1/v\). Thus \(\tau/(2\ell)=v^2\), and \((\tau+\ell)/D=(2v+1/v)\xi\), with \(\xi=m/D\). Write \(\alpha,\eta\) for the genuine marked half-turns. The derivative bound of §4.1 gives \(\alpha+\eta<(9999/9800)\xi\). Now
\[
 \frac{(2v+1/v)^2}{4}\xi^2>
       \frac{(74/25)^2}{4}\xi^2 >
       2(9999/9800)^2\xi^2 >
       1-v^4 .
\]
Use \(v>49/50,\ 1/v>1\) and \(1-v^4=(1+v^2)\sin^2(\alpha+\eta)\le2(\alpha+\eta)^2\). This again gives \(L<\tau\), impossible. Both contradictions are strict on the original bare-linked pair of vacancies and concern actual pairs, not an inferred spectrum for an abstract chain.

This exhausts the cases \(w=2\) and \(w\le1\). The original diameter and a smaller actual length are rare. \(\square\)

**Reproduction.** Run `sha256sum -c 3239.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. This checks rank tape and scalar inequalities, original population and physical run coverage, and the unchanged public h5 role replay used only in §2. The argument does not sample coordinates.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[pins]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[ranktwo21]: https://github.com/blakestone-x/math/blob/4c0e68d7724daf263a8b8f811d2b6ec561256baf/Erdos-132-convex-lattice/single-cut-rank-two-weak-polygon-21-orders25-and26-3215/theorem.md
[ranktwo]: https://github.com/blakestone-x/math/blob/fa6222660285ff071729502f41e448b6bd8e11a3/Erdos-132-convex-lattice/rank-two-cut-polygon-20-orders25-and26-3221/theorem.md
[six]: https://github.com/blakestone-x/math/blob/461343e974dcc7d605596fe22c22978de6b11a92/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-six-components-3233/theorem.md
