# Three-component weak 20-site polygons with two occupied jumps and a shared cut (3255)

Let \(S\) consist of \(n=25\) or \(26\) distinct planar sites, with its three greatest realized distances normalized to \(D>1>d\). A distance is rare if at most \(n\) original unordered pairs attain it. Write \(A\) for original diameter endpoints, \(C\) for endpoints of original unit pairs between nonactives (cuts), and \(H=A\cup C\) in original strict convex order. A jump is an original simultaneous advance between edge-bearing diameter components; it is occupied when a genuine cut joins its two advancing gaps. Retention suppresses only strictly intermediate original true fan leaves in the description.

**Theorem.** Suppose \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\) for the original minimum, \(|H|=20\), there are exactly three original edge-bearing diameter components with one retained path of order at least eight, exactly two original jumps are occupied, and at least two actual cuts share an original endpoint. If the largest original active–active polygon side has the third-smallest actual length \(\tau\), then two distinct lengths are rare.

The matching two-jump sector is [3253][matching]. See [coverage.md](coverage.md) for the literal join of the present theorem with separate public results; this paper does not assert an all-occupied or unrestricted result.

## 1. Original cut roles and the one true \(\tau\) vacancy base

Suppose failure. By [2199][forest] and [3200][population], the original graph is a forest, \(D\) is rare and every smaller realized length is rich. There is no selected fan seam, and
\[
   \lambda_1=m<\lambda_2=\ell<\lambda_3=\tau<\cdots
      <\lambda_{10}=d<\lambda_{11}=1<\lambda_{12}=D .
\]
Set \(p=D^2-1,\delta=1-d^2\). The no-rank low-deficit corollary in [3221][ranktwo] gives \(2p/3<\delta<p\), so [3202 §3][smalloutside] rules out two original ordinary doubles at the lone genuine vacancy. An occupied jump has no ordinary double by actual cut crossing. For the original cut-component count \(g\ge2\), multiedge count \(\beta\), omissions \(u\), missing original active flags \(b\), missing actual arms \(w\), pins \(i\) and doubles \(j\), [1960][cuts] gives
\[
       1\le j+4-g-\beta-u-b-w-i,\qquad j\le1,\qquad
                            \beta+u+b+w+i\le2 .                 \tag{1}
\]
In particular \(w\le1,b\le1\); some real original switch is marked among the long path's at least five. A genuine full terminal (both of its own actual occupied arms) exists, and its centered coordinate formula has \(p\ge2m^2\) [3207 §2][vacancy].

We may invoke the public local original scale in [3243 §1][prior]. Five genuine induced real edges (three on the retained long path and one in each companion) give \(p/D^2\le(3-\sqrt5)/8<.1\), \(D^2<10/9\). An actual marked switch on true fan sides \(x,y\) has \(p=2xyv\), where
\[
             v=\cos(\arcsin(x/(2D))+\arcsin(y/(2D)))>.96 .
 \tag{2}
\]
Every actual vacancy gives \(p\le z z'\) by Ptolemy on its genuine bases and two crossed legs at most one. With \(M=2+\sqrt3\), the original rich gaps give \(\ell/m\le\sqrt M,\ \tau/m\le M,\ \tau<2\ell\) [1319][gap]. The public bare projection gates of [3243 §1][prior] are
\[
   (p+s^2)/(2Ds)<.703\quad (m\le s\le1),
   \qquad \tau/D<.466 .                                        \tag{3}
\]
They require only the five genuine headings, an actual full terminal, an actual mark, rich gaps and \(p\le\tau^2\), all present here. They do not assume \(2v>\ell/m\).

By [3243 §4][prior] the true intervening component of the two occupied jumps is not bare. From (1), \(\beta\le2\), so at least one exterior component is a genuine bare. We next isolate the real cut roles. Within any reference cut, strict open intervals use true opposite diameter or cut mates, and an endpoint can be attached **last** with strict comparison using its real opposite cut mate [2444 §1][arc], [3246 §1][stair]. The endpoints of a cut in a different occupied group are disjoint and its true cut crosses the reference, so these added witnesses are strictly opposite. Each open shore has at most ten sites. An asymmetrical cut has a ten-open long shore with all one-step open sides first-two, so every genuine \(\tau\) side is in its short active block. The other cut sites, including in another group, are never called active–active \(\tau\) sides.

For each occupied gap, its original cut cells are coordinatewise ordered, and first–first and last–last cells are real [1960 §1][cuts]. Their signed spans (cyclic difference of their positions in \(H\) in the order of the two advancing lists) are in \(\{9,10,11\}\). Within a group, a span-9 and a span-11 cut would put every genuine \(\tau\) side in two disjoint actual active blocks, so do not coexist. If needed orient the lists for that group so the spans are 9 or 10 and \(\tau\) is on the forward short block. Use the local forced-neighbor tape of [3246 §1][stair] in that group:
* A span-10 cell grows a genuine \(\tau\) side inside its nine-open shore first; attaching its cut endpoint last forces its two real span-nine unit arms. If the candidate arm target is a cut endpoint of the group, the actual required neighbor is respectively \((r+1,s)\) or \((r,s-1)\), span 9.
* A span-9 cell has its actual ten-open span-nine long chord \(d\): an upper-rank chord must occur, or a nine-site true lower-rank regular chain violates the rich minimum. Its two real long arms are unit by attaching the appropriate cut endpoint last. The required cut neighbors, if present in the lists, are respectively \((r,s+1)\) or \((r-1,s)\), span 10.

These are local strict comparisons on genuine open intervals and actual endpoints only; they do not assume a 20-site graph with a single occupied jump. All exterior cut sites in these lists have the actual opposite witnesses just noted. Consequently each multicut group is a single connected alternating staircase, allowing a singleton as a length-one staircase. An all-span-10 group with more than one cell is impossible: it starts at a true first–first cell and any increase in both coordinates would require the actual preceding or following span-9 neighbor forced above. In a shared group some asymmetric cut therefore exists.

A first or last cell of type 9 forces the terminal long arm and its actual span-nine \(d\) exit, by the same nine-open upper-rank prefix/suffix. A type-10 cell forces a \(d\) exit through its true short arm whenever its span-eight interval contains a genuine \(\tau\) side; it omits only the one genuine interior side just beyond the actual arm target. These are the explicit genuine terminal labels of [3246 §3][stair], and strict upper rank here comes from advancing one more to the **actual active** arm target. For a balanced singleton the rule applies on each shore containing a real \(\tau\) side.

Apply these actual exit tapes to an exterior bare at its bounding cut group. Its next real site beyond its arm target is active across the lone **vacant** jump. Any forced \(d\) exit through the bare is impossible by [3243 §1][prior]: the actual cut source unit to the bare end and this actual next active are on the same side of its bare diameter, \(AX\le1\), and their positive inward cosines are \(<.703\) and \(<3(.466)/2=.699\) by (3) and the opposite-base projection; their squared sum is below one. This is exactly the original vacancy version, requiring no crossed leg mark. In a shared staircase its bounding terminal must therefore have type 10 and every actual \(\tau\) side must lie at that terminal's sole omitted genuine side (its real adjacent vacancy base). If the bounding cut is singleton and asymmetric its long exit is likewise impossible, and if balanced, the same confinement applies on each shore separately. Since there is some shared group and hence an asymmetric cut, both vacancy bases cannot be \(\tau\) (one lies on that cut's ten-open long shore). Thus **there is exactly one true \(\tau\) side, one actual base of the lone vacancy**. Every actual fan side at a switch and every original side in the intervening middle component is \(m\) or \(\ell\). In particular
\[
                             p\le\tau\ell .                    \tag{4}
\]

## 2. The two exits into the middle have real active targets

Align both groups in the original half-period order, starting at the actual vacancy. Equivalently the strict polygon goes through the exterior, middle and other exterior blocks of the first coordinate, then through those of the second coordinate; the actual vacancy exchanges coordinates in the half-period close [1960 §1][cuts]. The unique \(\tau\) vacancy base lies in the forward shore of every cut in this orientation (choose the list order accordingly), since the forward shore of either cut includes the same cross-list vacancy base. Hence **all** actual signed spans of both groups in these lists are 9 or 10. At either terminal bounding the original middle component, there is a true \(d\) exit into the middle: the long type-9 exit always exists; the type-10 short exit interval contains the genuine \(\tau\) vacancy base because its one omitted side is at the middle end of the scan, not at the exterior vacancy. These are the genuine opposite cell arm and exit ranks in §1, for the original two bounding extreme cells.

To check the target is active, let \(f,g_0\) be the actual middle component sizes on the two ordered lists. If \(e_1\) is the last span of its preceding group and \(e_2\) the first span of its following group, then
\[
                        e_2-e_1=g_0-f.                         \tag{5}
\]
Indeed advancing from the former cell to the latter moves across exactly \(f+1,g_0+1\) positions in their actual lists, the same literal middle-block convention as [3243 §4][prior]. If the middle is the long component, each shore contains at least four true actives and the next vertex beyond its terminal arm target is active. If not, it is nonbare by [3243 §4][prior] and each shore has at least two actives except possibly an original \(P_3\): the long exterior plus this multiedge component force \(\beta=2,u=0\) in (1), and the true retained paths are original paths. For a genuine \(P_3\), its shore sizes are 1 and 2. The two middle exits from the left and right go into the second and first list respectively for \(e_1=9,e_2=9\); changing a terminal to span 10 reverses its scanned shore. Formula (5) now shows that when \(g_0=f+1\) the spans are \(9,10\) and both exits go through the second (two-leaf) shore, and when \(f=g_0+1\) the spans are \(10,9\) and both go through the first two-leaf shore. Thus even at a true \(P_3\) the next target is its other real leaf, never a cut endpoint or an asserted auxiliary vertex.

Consider such a real terminal \(AB=D\) of the middle, with \(A\) on the source side, true unit arm \(UB=1\), and \(X\) the real next active beyond \(B\) giving \(UX=d\). If \(A\) is a real leaf, \(AX\le1\). In this case \(B,X\) are genuine consecutive mates of a suitable true opposite site \(A'\) on the fan farther into the same original component. From \(A\) to \(A'\) in that original advancing list there are at most \(u+1\le2\) consecutive fan sides: the departure from the terminal leaf and at most the one actual original intermediate mate counted in \(u\). All actual fan sides here are \(\le\ell\), since the sole \(\tau\) side is the vacancy base. With \(z=BX\le\ell\), projection first onto \(BA'\) gives inward cosine \(z/(2D)\), and changing direction to \(BA\) adds at most \(AA'/D\le2\ell/D\). The marked first-two formulas with a full terminal give \(\ell/D<.234\): for a mixed mark \(m,\ell\) use the cut-vs-mark monotonicity at \(m,\ell\) (as in [3243 §1][prior]) to get \(p=2m^2,\ell/m=1/v\); for an \(\ell,\ell\) mark use \(p>1.92\ell^2\). Thus \(r_X<.585\) and \(r_a<.703\) by (3). By original convex order \(U,X\) lie on the same side of the genuine diameter \(AB\), so the actual coordinate subtraction
\[
 UX^2=AX^2-p-2az\bigl(\sqrt{1-r_a^2}\sqrt{1-r_X^2}-r_a r_X\bigr),
 \quad a=AU,
 \tag{6}
\]
gives \(UX^2<1-p<d^2\). Here their squared cosine sum is less than one; no unit \(AX\) is assumed. This rules out any leaf opposite an actual middle exit. Thus at both middle exits \(A\) is a true pivot and \(B\) its actual terminal leaf; the first genuine advance beyond \(B\) gives another actual mate \(X\) of \(A\), hence \(AX=D\). This includes an original hidden leaf if the next site is one.

Since \(w\le1\), at least one of the two distinct middle terminal arm pairs is **complete**, independently of which exterior terminal or other slot lacks an arm. Choose that middle terminal and its genuine terminal cut cell \(UV\). We will only use this one cut's four literal sites and its actual exit; we will not identify the other terminal geometrically with this one.

## 3. The actual \(p,\delta\) comparison at that terminal

The source \(U\) of either forced middle exit is degree **one** in its local staircase of cuts. To verify it: at a first type-9 cell its source is the \(Z\) endpoint and the next forced single step advances \(Z\); at a first type-10 cell the source is \(G\) and the next step advances \(G\). At a last type-9 cell the source is \(G\) and it is introduced by the previous single \(G\) step, and at a last type-10 cell it is \(Z\) introduced by the previous \(Z\) step. A singleton trivially has degree one. Thus no other reference-shore cut vertex has \(U\) as mate. Also \(B\) is the only possible active arm target in its scanned open shore: an additional active arm of the same source, possible at the other terminal if that gap list is singleton, is on its opposite shore. These are the original active-to-cut slots of [1960 §2][cuts].

Order the scanned actual open shore from \(U\) to \(V\) as \(U',\ldots,B\). Its first open site \(U'\) is the real arm target of \(V\) on this shore (as forced by the same tape), and \(B\) is the arm target of \(U\). The span-eight \(\tau\)-bearing open chord at type 10, or the span-nine maximum long-open chord at type 9, gives the actual \(U'B=d\). These are **real sites**; \(U'\) can be a genuine cut site, not an invented auxiliary arm. Since every subsequent open vertex has its actual opposite witness distinct from \(U\) (cut sites by degree one, actives by true diameter mates), the prefix distances from \(U\) strictly grow to \(UB=1\) in that open shore. Put \(s=UU'\). Thus \(s\le\ell\) at type 9 (ten ranks in the prefix, top rank 11), and \(s\le\tau\) at type 10 (nine ranks). For a type-10 **shared** terminal, the opposite near side \(a=AU\le\ell\) is in the ten-open long list of the adjacent actual forced type-9 cut cell, as in [3246 §3][stair]; at a type-10 **singleton** \(a\le\tau\) by its own opposite nine-step prefix. These facts distinguish the actual source side \(a\) from the actual scanned near side \(s\).

Let \(b_0=BV\) be the actual other terminal near cut side. From the actual completed terminal \(UA=a,\ VB=b_0,\ UB=VA=UV=1,\ AB=D\) and actual scanned extreme \(UU'=s,\ VU'=1,\ UB=1,\ BV=b_0,\ U'B=d\), direct coordinates with \(U,V\) unit apart give
\[
 \begin{split}
 p &= C(a,b_0)
       :=2ab_0\cos(\arcsin(a/2)-\arcsin(b_0/2)),\\
 \delta &= Q(s,b_0)
       :=2s b_0\cos(\arcsin(s/2)+\arcsin(b_0/2)).
 \end{split}                                                     \tag{7}
\]
The first uses the two opposite side branches and the latter the two same-side branches, as in the usual unit-cut coordinates. Thus there is no assumed reflection, no asserted \(a=s\), and no alternate original unit count. The actual cut vertex \(U'\) can be a real neighbor sharing a mate with another endpoint. The near lengths \(a,b_0,s\) are at least \(m\) and strictly below one; for \(a,b_0\) this follows also from the same-advancing-list arm rule.

The centered expression \(C\) increases in each variable, and \(Q\) does likewise on \((0,1)\): for the latter the first derivative after division by its positive \(2t\cos(\arcsin(s/2)+\arcsin(t/2))\) is \(1-\frac{s}{\sqrt{4-s^2}}\tan(\arcsin(s/2)+\arcsin(t/2))>0\). As \(AX=D\) and \(z=BX\le\ell\) (Tau only at vacancy), the actual pivot exit would require
\[
           \delta_{\rm exit}
              =2az\cos(\arcsin r_a+\arcsin(z/(2D)))=\delta .      \tag{8}
\]
The expression in (8) is increasing in \(z\) for \(z\le\tau\): its positive-cosine derivative factor is \(1-\frac{z}{\sqrt{4D^2-z^2}}\tan(\arcsin r_a+\arcsin(z/(2D)))\); use \(r_a<.703<\sin(\pi/4)\), \(z/(2D)<.233<\sin(\pi/12)\), and the other factor \(<1/4\). We will also use that for \(z=b_0\le\tau\) the angle in (8) exceeds the cut angle for \(Q(a,b_0)\):
\[
 \arcsin r_a-\arcsin(a/2)
  \ \ge\ \frac{(D-1)(D+1-a^2)}{2Da}
  \ >\ \frac{(D-1)b_0}{\sqrt3 D}
  \ \ge\ \arcsin(b_0/2)-\arcsin(b_0/(2D)).
 \tag{9}
\]
In the only use with large \(a\) it is \(a=\tau<.466\sqrt{10/9}<1/2\) and \(b_0=m<1/2\); otherwise both arguments are first-two lengths. This suffices for the strict middle bound. The last inequality is the arcsine derivative bound on arguments at most \(1/2\).

## 4. Exact pivot comparison for the two actual marked types

A genuine mark exists and is first-two, not \(m,m\) by the full terminal. In the mixed marked type \(m,\ell\), \(C(m,\ell)\) strictly exceeds the actual marked value there (cut angle difference below mark sum, as in [3243 §1][prior]). Since \(C\) increases, (7) forces \(a=b_0=m\), \(p=2m^2,\ m/\ell=v\). Thus \(\delta=Q(s,m)\ge Q(m,m)=2m^2-m^4\). In (8) it suffices by monotonicity to use \(z=\ell\). Put \(\alpha=\arcsin(m/(2D)),\eta=\arcsin(\ell/(2D)),\rho=\arcsin r_m\). Then \(\rho-\alpha\ge p/(2Dm)\), \(\sin(\alpha+\eta)>(9/10)m/D\), and integration of sine on \([\alpha+\eta,\rho+\eta]\) gives
\[
         p-\delta_{\rm exit}>(9/10)p m\ell/D^2>m^4.
\]
The angles are acute by (3), (8)'s bounds. Hence \(\delta_{\rm exit}<Q(m,m)\le\delta\), contradiction.

If the actual marked type is \(\ell,\ell\), put \(y=\ell^2\); \(p=2y-y^2/D^2>1.92y\). By \(p=C(a,b_0)<C(\ell,\ell)=2y\) and monotonicity, at least one of \(a,b_0\) is \(m\), so their type is \(m,t\). If \(t\le\ell\), then \(p\le2m\ell\) implies \(m/\ell\ge1-y/(2D^2)\), so \(y-m^2\le y^2/D^2\). By \(\delta=Q(s,b_0)\ge Q(m,m)\),
\[
                    p-\delta\le y^2/D^2+m^4\le2y^2 .
\]
But (8) increases in \(a\le\ell\) at fixed \(z\), since \(r_a=(p/a+a)/(2D)\) decreases there and its cosine is positive. At \(a=z=\ell\) one has \(r_\ell=\sin(3\gamma)\) for \(\gamma=\arcsin(\ell/(2D))\), so
\[
       p-\delta_{\rm exit}\ge 2y(\cos2\gamma-\cos4\gamma)
                      =y^2(3-y/D^2)/D^2>2y^2 ,
\]
by \(D^2<10/9,\ y/D^2<.1/1.92\). This is again impossible.

It remains \(t\ge\tau\). The algebraic test pair \(m,\tau\) has \(C(m,\tau)\le p\) by monotonicity; hence \(m\tau<\ell^2\). To see this without assigning those lengths to any fictitious arm, suppose \(m\tau\ge\ell^2\). The inequality of \(C(m,\tau)\) with the marked value \(2\ell^2 v\) then gives \(\ell^2/(m\tau)>\sqrt3/2\); the cut-test angle difference is at most \(\sqrt{2m\tau/3}\) by the ratio \(M\), while the mark sum is at least \(\ell/D>\sqrt{2m\tau/3}\) since \(D^2<10/9\). The test cosine is strictly larger, contradicting that inequality. From \(p\le\tau\ell\) and \(p>1.92\ell^2\) we now have \(\tau/\ell>1.92,\ \ell/m>1.92\). Also \(m<.13\), since \(\ell/D<.234,\ D^2<10/9\). All these are actual rank lengths except for the explicit algebraic test.

* If \(a=m,b_0=t\ge\tau\), then \(\delta=Q(s,t)\ge Q(m,t)>(3/2)mt>2m\ell\), using \(m<.13,t<1\) in the half-angle cosine, while \(\delta_{\rm exit}\le2m\ell\). Contradiction.
* If \(a=t,b_0=m\) and \(z=\ell\), the cosine in (8) exceeds \(3/5\): \(\sqrt{1-.703^2}>.71,\sqrt{1-.117^2}>.99\) and \(r_a<.703,\ z/(2D)<.117\) in (3). Thus \(\delta_{\rm exit}>(6/5)t\ell>2t m\ge Q(s,m)=\delta\), since \(s\le\tau\le t\).
* If \(a=t,b_0=m,z=m\) and \(s\le\ell\), the same bound gives \(\delta_{\rm exit}>(6/5)tm>2\ell m\ge Q(s,m)=\delta\).
* Finally \(a=t,b_0=m,z=m,s=\tau\) can only be a type-10 **singleton**: a span-9 source has \(s\le\ell\), and a type-10 shared terminal source has \(a\le\ell\). At that singleton \(a=t\le\tau\) by its strict nine-step opposite prefix, hence \(a=t=s=\tau\). Therefore \(\delta=Q(a,m)\) and the actual angle comparison (9) gives \(\delta_{\rm exit}<\delta\).

This exhausts true pivot exits without any reflection assumption or extrapolated sites. The original diameter and some smaller realized length are rare as asserted. \(\square\)

**Reproduction.** Run `sha256sum -c 3255.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The checker verifies the exact original occupancy, terminal source and prefix tapes, and the scalar comparisons; the proof does not sample coordinates or invoke a hidden-case search.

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
[matching]: https://github.com/blakestone-x/math/blob/8b511574402b2ff8c47ca8cff88d827dfea12a6b/Erdos-132-convex-lattice/third-smallest-side-two-matching-cuts-20-three-components-3253/theorem.md
