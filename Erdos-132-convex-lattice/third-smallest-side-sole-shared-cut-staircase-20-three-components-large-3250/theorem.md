# Three-component weak 20-site polygons with one large shared cut staircase (3250)

Let \(S\) consist of \(n=25\) or \(26\) distinct planar sites, with its three longest realized distances normalized to \(D>1>d\). A length is rare if at most \(n\) original unordered pairs attain it. Let \(A\) be the original diameter endpoints and \(C\) be the endpoints of original unit pairs between nonactives (cuts), with \(H=A\cup C\) in its strict original polygon order. A jump is an original simultaneous two-coordinate advance between edge-bearing diameter components. It is occupied when a real cut joins its advancing gaps. Retention suppresses only strictly intermediate original fan leaves in the description.

**Theorem.** Suppose \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\) for the original minimum, \(|H|=20\), there are exactly three original edge-bearing diameter components including a retained path of order at least eight, and there is one occupied jump with actual shared cut endpoints and \(|C|\ge4\). If the largest original active–active side has the third-smallest realized length \(\tau\), then two distinct distances are rare. The three-cut-endpoint case is already [3243 §3][prior]; two occupied jumps are outside this theorem.

## 1. Original geometry and the shared rank tapes

Suppose failure. By [2199][forest] and [3200][population], the original graph is a forest, the diameter rare, every smaller length rich, with twelve actual distances
\[
   \lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots<
                 \lambda_{10}=d<\lambda_{11}=1<\lambda_{12}=D ,
\]
and no original isolate unit to two actual mates of a pivot. Set \(p=D^2-1,\delta=1-d^2\). The no-rank low-deficit part of [3221][ranktwo] applies to the original long path and actual cut, so \(2p/3<\delta<p\). By [3202 §3][smalloutside], at most one original ordinary double can be selected at either of the two genuine vacancies; none is selected at an occupied jump by actual cut crossing. With \(g\ge1\) original cut components, \(\beta\) original multiedge diameter components, \(u\) original omitted fan leaves, \(b\) original missing active flags, \(w\) missing genuine outer arms, \(i\) pins and \(j\) doubles, [1960][cuts] gives
\[
      1\le j+2-g-\beta-u-b-w-i,\qquad j\le2,\qquad
                     g+\beta+u+b+w+i\le3.                      \tag{1}
\]
Thus \(w\le1\) and some genuine terminal has both actual arms; \(b\le1\) and some actual switch is marked among the long retained path's at least five original switch positions [3207 §1][vacancy]. In particular, neither fact uses an assumption on the other component's tree.

We use the **local cut staircase and rank tapes** of [3246 §1 and §3][stair], with their original geometric inputs verified here. A cut cell between the actual \(G_r,Z_s\) advancing lists has forward span \(K+s-r\in\{9,10,11\}\) by [2444 §1][arc], with \(K\) the first–first span. Each active–active side is in one of the two actual active blocks between the lists, and the ten-open arc of an asymmetric cut has only \(m,\ell\) sides by strict open nesting. Hence all genuine \(\tau\) sides lie in one actual short active block; span 9 and span 11 cannot both occur. Some asymmetric cut exists because the cuts share an endpoint, whereas all span-10 pairs would be a matching. Exchange the oriented lists if needed to normalize spans 9 and 10. In an actual span-10 cell the short \(\tau\) side forces the two span-nine unit arms by strict nesting in the open interval and then attaching the cut endpoint with its actual opposite witness. Whenever the adjacent outer point there is a cut endpoint, these are exactly the neighbor cells \((r,s-1),(r+1,s)\), both span 9. A span-9 cell's ten-open long arc has genuine full span-nine chord \(d\); rank nine instead would make a true nine-site regular subchain with \(\ell/m>\sqrt{2+\sqrt3}\), by the open rank tape and rich minimum. Its endpoint extensions are unit, giving the required neighboring cells \((r-1,s),(r,s+1)\) of span 10 whenever those sites are cut endpoints. First–first and last–last cells are real by [1960 §1][cuts]. Thus, from the first cell to the last, these unit neighbor steps exhaust the cut graph in one connected alternating staircase as in [3246 §1][stair]; in particular \(g=1\). This uses only original incidence, rank order and real crossing, not the h4 conclusion, its marked scalar bounds, or its two-missing-arm census.

At each of the two actual terminals, this same rank tape has one genuine arm directed from its corresponding actual cut cell to the real next outer active. In the span-9 terminal case it is a long arm with a true \(d\) exit one active before its unit target: the relevant nine-site open prefix/suffix contains an upper-rank chord, since otherwise its regular-chain \(\ell/m\) contradicts the rich gap [3246 §3][stair]. In the span-10 terminal case it is a short arm; its genuine span-eight exit is \(d\) whenever its interval contains an actual \(\tau\) side. This follows by attaching the reference endpoint last for the lower rank and extending one more to the actual active arm target for the upper rank as in that local tape. Among all genuine \(\tau\) sides the omitted position of a short exit is at most the one active–active side directly before that true terminal's arm target. In particular if that terminal is a genuine bare, the omitted side is its next true vacancy base, not a fan side. Nothing here presumes strict growth to a repeated unit at a shared cut site.

## 2. The bare-terminal exclusion with five headings

The five-edge induced matching (three retained edges \(01,34,67\), one in each other original component) gives \(p/D^2\le(3-\sqrt5)/8<.096\) by [3207 §1][vacancy]. At an actual marked switch the identity
\[
          p=2xy v,\qquad v=\cos(\arcsin(x/(2D))+\arcsin(y/(2D)))>1/2
 \tag{2}
\]
uses the two actual fan sides on opposite original shores. The rich successive gaps give \(\ell/m\le\sqrt M,\ \tau/m\le M=2+\sqrt3,\ \tau<2\ell\) [1319][gap]. Sine addition with \(M+M^{-1}=4\) bounds \(v-v^3\le6(p/D^2)/8<.075\). Concavity at \(1/2,24/25\) gives \(v>24/25\). Every vacancy has its true opposite base at most \(\ell\) on the original long active block, giving \(p\le\tau\ell\) by Ptolemy. A full terminal actually exists by (1); its centered coordinates [3207 §2][vacancy] give \(p\ge2m^2\) as the cut expression is increasing and equals \(2m^2\) at \(m,m\). Consequently no \(m,m\) mark is possible.

If any actual mark uses \(\tau\), the fan side at \(\tau\) is genuinely in its own component. Thus for any occupied bare terminal the short exit (if that is its type) contains that \(\tau\) side, because the only omitted true side there is the bare's adjacent vacancy base. The long exit instead is actual without an anchor near the bare. If no actual mark uses \(\tau\), the marked type is \(m,\ell\) or \(\ell,\ell\). For a mixed mark the actual full-terminal cut expression at \(m,\ell\) is strictly greater than the genuine marked expression at those same lengths: the cut angle difference at most \((\ell-m)/\sqrt3<(\ell+m)/(3\sqrt3)\) is less than the mark sum \(\ge(\ell+m)/(2D)\). Coordinatewise monotonicity forces the full terminal's two actual near lengths to be \(m\), so \(p=2m^2,\ m/\ell=v\). Thus \(p>\ell^2\) (use \(2v^2>1\)). For the other type \(p=2\ell^2-\ell^4/D^2>2(24/25)\ell^2\). Therefore both vacancies have genuine \(\tau\) bases in the short active block. For any bare terminal its short exit then contains at least one of them, and its long exit remains actual without that condition.

In either case any occupied bare terminal would give the **genuine bare exit across its adjacent real vacancy** bounded in [3243 §1][prior]. The bounds there use a five-edge induced matching, at least one real full terminal, a true marked switch, the original rich gaps and \(p\le\tau^2\); all hold here. More explicitly, \(AB=D\) is this true bare, \(U\) the actual source near \(A\) with \(UB=1\), \(X\) the next actual active beyond \(B\) across a genuine vacancy, so \(AX\le1\). The true cyclic order puts \(U,X\) on the same side of the actual diameter. Its inward cosines are \(r_a=(p+AU^2)/(2D\,AU)<.703\), \(r_X\le z/(2D)+z'/D<.699\) for actual next base \(z\) and opposite base \(z'\). Those constants in [3243 §1][prior] follow respectively from convexity on \([m,1]\) and the uniform \(\tau/D<.466\) with the five-edge estimate and true marked/full-terminal alternatives. The original projection identity gives \(UX^2<1-p<d^2\) because \(.703^2+.699^2<1\). This contradicts the forced real exit. It does not require an actual unit from \(A\) to \(X\).

Hence both occupied ends are nonbare. Then (1) forces \(\beta=2,\ u=b=w=i=0\). There are two true original paths and their sole bare companion is interior between both genuine vacancies of the original opened cycle. Both vacancies are full and every original switch is marked.

## 3. A true marked \(\tau\) is impossible

Suppose such a mark exists. Since \(p\le\tau\ell\), (2) forces its type to be \(\tau,m\) and \(\ell/m\ge2v>48/25\): a \(\tau,\ell\) or \(\tau,\tau\) mark already exceeds \(\tau\ell\). All original marked types must then be \(\tau,m\). A true \(m,m\) is ruled out by the full terminal; \(m,\ell\) is strictly below the \(\tau,m\) switch value (the function \(2xy\cos(\arcsin(x/(2D))+\arcsin(y/(2D)))\) increases strictly in each argument \(<1\), by the derivative with both half-turns \(<\pi/6\)). If an \(\ell,\ell\) type were marked, \(p=2\ell^2-\ell^4/D^2>(48/25)\ell^2\), so \(\ell^2/D^2<.1/(48/25)\). Its normalized marked value would then be
\[
         p/\ell^2>2-.1/(48/25)>M/(48/25)>\tau/\ell,
\]
using \(M<187/50\), a contradiction. These are all actual marked types.

Moreover \(r=\tau/m>3\). If \(r\le3\), sine addition in (2), with its actual \(\tau,m\) half-turns, gives
\[
         v(1-v^2)\le (r+2+r^{-1})(p/D^2)/8
                      \le (2/3)(p/D^2)<.064 .
\]
But \(24/25<v\le\sqrt M/2=\cos(\pi/12)\), by \(\ell/m\ge2v\) and the first rich-gap bound. The function \(z-z^3\) decreases in that interval. Since \(1-\cos^2(\pi/12)=(2-\sqrt3)/4>267/4000\), the lower bound exceeds \((24/25)(267/4000)=.06408\), a contradiction.

There are now no omitted leaves and all real switches are marked. On the actual long original path the successive fan-side lengths must alternate \(\tau,m\), since every adjacent switch has exactly that marked type. The path parity lists of the ordered true diameter cells give consecutive fan sides on their respective active shores; all genuine \(\tau\) sides are on the short block, so on the long block there are at least three consecutive original \(m\) sides (the path has at least eight vertices). In the original open long shore, a real span-two chord along them is strictly greater than \(m\) and at most \(2m<\tau\), hence equals \(\ell\). The genuine span-three chord is strictly greater than that one and at most \(3m<\tau\), impossible. This eliminates the \(\tau\) marked case by true original rank nesting, not by assuming the stronger six-heading bound \(2v>\ell/m\).

## 4. Two full vacancy bases give a forbidden chord at the real bare

Only first-two marked types remain, so as in §2 both full vacancies have their short base \(\tau\). For either actual full vacancy, subtraction along its true bases gives \(p=\tau r\) where \(r\in\{m,\ell\}\) is the true opposite base [3207 §3][vacancy]. Both therefore have the same opposite base \(r\). Their actual short-side rays on the opposite shore at the genuine interior bare have the equal inward cosine \(r_0=(\tau+r)/(2D)\) to its unique true diameter. They lie on opposite angular sides of that diameter by strict original convex order, so the actual opposite-shore two-step length is \(L=2r\sqrt{1-r_0^2}\). The five-heading scales give \(m/D<.224,\ \ell/D<.234,\ \tau/D<.466\) (for the last two use the mixed case \(p=2m^2,\ell/m=1/v\) or the pure case \(p>2(24/25)\ell^2\), as in [3243 §1][prior]); in particular \(r_0<.35\).

If \(r=m\), \(\ell/m<25/24\): in the mixed type \(m/\ell=v\), in the other type \(p=\tau m<2\ell m\) and \(p>2(24/25)\ell^2\). Also \(\tau=p/m\ge2m-m^3/D^2\), since \(p=2m^2\) in the mixed type and \(2\ell^2-\ell^4/D^2\ge2m^2-m^4/D^2\) in the other. Thus \(L>\ell\), while \(r_0>m/D\) gives \(L<2m\sqrt{1-m^2/D^2}<2m-m^3/D^2\le\tau\).

If \(r=\ell\), \(L>\ell\) by \(r_0<.35\). At a marked \(\ell,\ell\), \(\tau=2\ell-\ell^3/D^2\) and \(r_0>\ell/D\) give \(L<\tau\). At a marked \(m,\ell\), \(p=2m^2,\ m/\ell=v\) give \(\tau/(2\ell)=v^2\); with \(\xi=m/D\) the cosine is \(r_0=(2v+1/v)\xi/2\). The two actual mark half-turns have sum below \((4949/4800)\xi\), by the arcsine derivative bound \(101/100\) on arguments up to \((25/24)(.224)/2\). Then
\[
    r_0^2>\frac{(73/25)^2}{4}\xi^2>
           2(4949/4800)^2\xi^2>1-v^4
\]
using \(v>24/25\) and \(1-v^4=(1+v^2)\sin^2(\text{mark's half-turn sum})\). This also gives \(L<\tau\). Thus a genuine original pair would have length strictly between \(\ell\) and \(\tau\) in either case. This contradiction proves the theorem. \(\square\)

**Reproduction.** Run `sha256sum -c 3250.sha256` and `python3 -IB verify.py | diff -u replay.txt -` for the original population, marked-type, and strict five-heading scalar checks. This proof imports the actual original local staircase and projection identities only, not any original h4 census or geometric sampling.

## Immutable references

[gap]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[population]: https://github.com/blakestone-x/math/blob/41d24f55552971f4358527d16a55f9ca24ae2e69/Erdos-132-convex-lattice/weak-long-retained-path-population-3200/theorem.md
[smalloutside]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/fe2397f45dd11f61a0b3d7bd1dd8974bed48110a/Erdos-132-convex-lattice/saturated-weak-cut-polygon-with-vacancy-3207/theorem.md
[ranktwo]: https://github.com/blakestone-x/math/blob/fa6222660285ff071729502f41e448b6bd8e11a3/Erdos-132-convex-lattice/rank-two-cut-polygon-20-orders25-and26-3221/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/67f0bd78376688a37d25a68ecdbe4a804516ddb8/Erdos-132-convex-lattice/third-smallest-side-cut-polygon-20-three-components-reductions-3243/theorem.md
[stair]: https://github.com/blakestone-x/math/blob/5131b1fb741c6665645f24a405ed2e81266b397e/Erdos-132-convex-lattice/third-smallest-side-sole-shared-cut-staircase-20-four-components-3246/theorem.md
