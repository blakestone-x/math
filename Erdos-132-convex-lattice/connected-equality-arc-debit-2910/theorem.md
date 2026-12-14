# The exact short-minimum boundary for connected diameter trees (2910)

Let \(S\) be a finite set of \(n\) distinct planar sites. Normalize the two largest realized distances to \(D>1\) and one. Write \(m\) for the minimum, and suppose the original diameter graph is one tree apart from isolates. In its extreme-mate reduction let \(r\ge7\) be the number of retained path vertices and \(u\) the number of strictly intermediate true leaf mates. All \(u\) sites remain in every original count. A supported isolate has an original unit partner anywhere in \(S\); a pin has none. Write \(i\) for the number of these true pins. A cut is an original unit pair between two diameter-isolates. Call a realized distance rare if at most \(n\) unordered original pairs realize it.

Put \(K_0=0,K_1=3,K_2=6,K_3=10\) and \(K_i=4i-1\) for \(i\ge4\).

**Theorem.** Suppose \(m=D-1\). If \(r\ge8\) and \(r\ge K_i-i+2\), or if \(r=7\) and \(i\le2\), then \(S\) has two distinct rare distances. This allows any number of actual cuts and has no order or palette hypothesis. In particular \(i\le2\) always suffices for the stated retained orders, and \(i=3\) suffices at \(r\ge9\).

For sufficient conditions that do not constrain the pin count, \(3u\ge 2r-5\) suffices with no cut at \(r\ge8\), while \(3u\ge2r-8\) suffices when at least one cut exists. At \(r=7\) these sufficient omission bounds are \(u\ge3\) and \(u\ge2\), respectively. The second rare distance may be the unit in any of these formulations.

## 1. Original population and angular bounds

The diameter is rare by the tree edge count. If the unit is rare, we are finished. Assume henceforth that it is rich. The original no-cut count in [2900 §1][strict] gives
\[
 u+i\le r-2. \tag{1}
\]
With a cut, use [1960 equation (2)][cut]. The original connected component has at least two edges, so the number of half-period separators is one, the number \(b\) of multiedge components is one, and the number of occupied separators \(q\) is one. The actual cut graph has \(g\ge1\) components and the unused mark count \(k\) is nonnegative. Its \(i\) counts precisely the original isolates with neither a diameter nor a unit partner, including interior sites. Its straight-step defect equals \(u\): within the ordered component, a fan of degree \(d\ge2\) has its \(d\) incident cells consecutive, making \(d-1\) consecutive steps of one repeated axis, of which \(d-2\) repeat the previous single step. The cut-open end delimiter is a separator and cannot add a repeat. The \(d-2\) strictly intermediate mates are exactly those suppressed in that fan, and each is a true leaf of just that one fan. Thus with \(a=r+u\) original actives, (2) gives
\[
             g+i+k\le a-2-2u=r-u-2,\qquad u+i\le r-3. \tag{2}
\]
No identification of true pins with cut-only supported sites is made.

For clarity the angular computation from [2900 §1][strict] is independent of that paper's strict minimum and no-cut assumptions. In the original rolling order of [2265 §§1–2][word], the retained path \(P_0,\ldots,P_{r-1}\) has oriented edge directions \(E_k=(-1)^k(P_{k+1}-P_k)/D\), with full successive turns \(x_1,\ldots,x_{r-2}\). These directions turn positively and by less than a half-period in total: in the two original strictly convex rows each successive chord advances one endpoint forward, strictly rotating it in that direction; all later directed chords stay on the same strict angular side of the first by signed heights over \(P_0P_1\). This is the geometric first paragraph of [2265 §3][word], independent of its later marked-switch hypothesis. Each pair of adjacent turns has product at least \(\tau^2\), where \(\tau=\arccos((D+1)/(2D))\), by Ptolemy on the actual three-edge path and log-sine concavity as in [2849 §1][angle]. The wrap contributes at least \(2\psi\), \(\psi=\arccos(1/D)\): the vector \(D(E_0-E_{r-2})\) is the sum of two nondiameter path chords, each of length at most one. For even \(r\) these are \(P_1-P_{r-1}\) and \(P_{r-2}-P_0\); for odd \(r\) they are \(P_{r-1}-P_0\) and \(P_1-P_{r-2}\). This proves \(\sum x_j+2\psi\le\pi\) with or without a unit cut.

At \(r\ge8\), three disjoint adjacent pairs imply \(6\tau+2\psi\le\pi\); evaluating at \(D=1.143\) gives \(\tau>.3555,\psi>.5055\) and contradicts \(\pi<22/7\). Thus \(D<1.143\), \(m<.143\), and \(D+3m<\sqrt3\). At \(r=7\), use weights \(1/3,1/6,1/6,1/3\) on the products of adjacent turns. The odd and even geometric means have product at least \(\tau^2\), so their weighted sum gives \(\sqrt{24}\tau+2\psi\le\pi\). At \(D=1.194\) the lower bounds \(\tau>.4058,\psi>.578,\sqrt{24}>4.898\) contradict \(\pi<22/7\). Hence \(D<1.194\), \(m<.194\), \(D+2m<\sqrt3\). Throughout \(D^2<D+1\).

## 2. Original radial matches and an exact nonresonance interval

By [2787][leaves], every active minimum pair joins consecutive true leaves of one original fan, and at \(m=D-1\) every mixed minimum pairs a true leaf \(A\) with its radial point \(T+(A-T)/D\) on the unit circle of its unique diameter mate \(T\). This isolate has that mate as its sole original unit partner. The mixed pairs form a matching on the original sites: both uniqueness at the leaf and injectivity at the isolate follow from the radial formula and the sole partner. In particular no pin occurs in a mixed minimum pair.

Partition each fan into runs of consecutive minimum leaf contacts, including singletons. Consider successive mixed-matched leaves in one such run. If they are \(t\ge1\) leaf steps apart, then \(t-1\le u\): there are \(u+2\) true leaves in total (the suppressed leaves and the original true endpoints of the retained path), and therefore at most \(u+1\) leaf steps in any run. The minimum angles at radii \(D\) and one are
\[
 \delta=2\arcsin(m/(2D)),\qquad \beta=2\arcsin(m/2).
\]
The radial partners have angular separation exactly \(t\delta\) on their common pivot's minor unit arc. The angle is at most \(\pi/3\): the pairwise minor angles of the original diameter-mate directions are at most \(\pi/3\), and lifting around one direction gives extreme spread at most \(2\pi/3<\pi\), hence at most \(\pi/3\).

We show, in every case used below other than the separately handled no-cut \(r=7,i=0\) case, that
\[
                  (t-1)\beta<t\delta<t\beta. \tag{3}
\]
The arc integral gives \(\beta/\delta\le D/\sqrt{1-m^2/4}\). For \(0<m\le.2\), the expansion
\[
 (1+x/7)^2(1-x/4)=1+x/28-5x^2/98-x^3/196>1,\qquad x=m^2
\]
gives \(\beta/\delta-1<m(1+(1+m)m/7)<21m/20\). At \(r=8\), \((t-1)m\le6m<6(.143)\); at \(r=7\), (1) if \(i\ge1\), or (2) for any cut, gives \((t-1)m\le4m<4(.194)\).

At \(r=9\), use seven turns and product weights \(1/4,1/12,1/6,1/6,1/12,1/4\). Their odd and even geometric means again have product at least \(\tau^2\), so \(\sqrt{48}\tau+2\psi\le\pi\). The inequality \(1-\cos x\le x^2/2\) gives \(\tau\ge\sqrt{m/D},\psi\ge\sqrt{2m/D}\). Since \(\sqrt{48}+2\sqrt2>9.7\) and \(\pi^2<10\), we obtain \(m<5/42\), hence \(7(21/20)m<1\). At \(r\ge10\), the disjoint adjacent-pair bound has coefficient \(2\lfloor(r-2)/2\rfloor+2\sqrt2>r-1/5\) before \(\sqrt{m/D}\). Consequently \(m<10/((r-1/5)^2-10)\). The positive inequality \((r-1/5)^2-10>10.5(r-2)\) holds at \(r=10\) and increases thereafter. With (1) or (2), this proves \((t-1)(\beta/\delta-1)<1\) in all the cases, proving (3).

## 3. Charge only actual supported hull sides

Let \(B\) be the set of all supported isolates, including cut-only supported sites. Every isolate is within unit distance of every site, since it has no diameter mate and one is the second-largest length. Thus every isolate lies in
\[
                 K=\bigcap_{W\in S}\overline{B}(W,1).
\]
Every supported isolate lies on \(\partial K\), since it is at one from its actual unit partner. Each chosen unit partner \(T_Z\) of \(Z\in B\) gives a strict exposing unit normal \(N_Z=Z-T_Z\):
\[
 N_Z\cdot(Z-W)\ge |Z-W|^2/2
 \quad\text{for every other isolate }W.
\]
Consequently the supported hull's vertices are exactly its supported sites.

For two radial partners as in §2 and their shared pivot \(T\), the minor unit-circle arc joining them lies in \(K\). Indeed the admissible arc on \(T\)'s circle in any other original unit disk is of angular width strictly less than \(\pi\), unless it is empty or a singleton; it contains both distinct partners and therefore contains their unique minor connecting arc. The entire minor connecting arc is on \(\partial K\) by the \(T\) disk. If \(|B|\ge2\), \(K\) has interior, as the midpoint of any two distinct points of \(K\) is strictly in each of its finitely many defining disks. For any chord joining two distinct points of \(\partial K\), the other boundary points along the two complementary open arcs lie strictly in the respective open half-planes: no other boundary point can be collinear with the chord, by strict convexity. Thus the order of the vertices of the supported hull agrees with their order along \(\partial K\). In particular the supported hull sites between the radial partners **on this boundary arc** lie on the very same pivot unit circle, even when cut-only supported sites are present.

Were all the intervening supported boundary edges minimum, their angle \(t\delta\) would be an integer multiple of \(\beta\), contradicting (3). Charge one actual missing minimum side along this arc. Intervals of successive matches in one fan have disjoint interiors, also across different runs of that same fan. Different pivot circles cannot charge the same side: if two distinct supported endpoints belonged to both unit circles, the distance between the two intersections would be \(\sqrt{4-|TT'|^2}>1\) since \(|TT'|\le D<\sqrt3\), whereas two isolates are at distance at most one. Interpret a supported hull with two vertices using its one unordered pair; there cannot be two different charged copies by injectivity and the same two-circle argument. A hull of at most one vertex has no possible charge.

The supported minimum chords are hull sides by the local normal argument in [2249 §2][normal], since the angle between normals at minimum separation is below \(120^\circ\) by \(|N_Z-N_{Z'}|\le D+|Z-Z'|\) and the established scale. A run with \(F\) true leaves and \(M\) mixed matches contributes \(F-1+M\) active-involved pairs, but pays \((M-1)_+\) distinct missing supported sides, so its net is at most \(F\). All true leaf sites belong to exactly one run. Therefore the total of supported and active-involved minimum pairs is at most \(|B|+u+2\).

## 4. Original pin charge and conclusion

At \(r\ge8\), apply only the abstract contact theorem of [2905][pinbudget], not its strict-minimum diameter corollary. Its normals hypothesis for every pair of supported sites at separation at most \(3m\) is exactly \(|N_Z-N_{Z'}|<\sqrt3\) on the scale above. It gives pin-related isolate–isolate contacts at most \(4i-1\) for positive \(i\). At \(i=1,2,3\) the local \(2249\) comparison (at most three supported contacts per pin, pins attaining three are independent among pins) gives the sharper or equal \(K_i=3,6,10\). Indeed for two pins any mutual edge costs one supported contact; for three pins one has at most \(3i+h-\tau_P\), where \(h\) is the pin graph's edge count and \(\tau_P\) its vertex-cover number, with \(h-\tau_P\le1\). No mixed minimum pays a pin contact.

At \(r=7\), only the at-most-three contact comparison per pin is needed. It requires the supported contacts of just that one pin to have their normals in an arc shorter than \(120^\circ\), verified by pair separation at most \(2m\), \(D+2m<\sqrt3\), and the open angular-cell argument of [2249 §2][normal]. Thus the crude bounds for \(i=0,1,2\) are \(0,3,7\), respectively. Combining the count with §3 gives
\[
                  \mu(m)\le |B|+u+2+K_i=n-r-i+2+K_i
\]
at \(r\ge8\), and the same formula with the crude bounds at \(r=7\). The stated hypotheses make it at most \(n\). For the remaining no-cut \(r=7,i=0\) case, use [2787 B][leaves] directly: if \(F_v\) is the number of true leaves adjacent to \(v\), the active-involved count is at most \(\sum_v (F_v-1+\lceil F_v/2\rceil)\) over nonempty fans. Here \(\sum_v(F_v-1)\le u\) since the two retained true endpoints have different mates, and \(\sum_v\lceil F_v/2\rceil\le u+2\le r\) by (1). Add the supported bound \(|B|=n-r-u\). Again \(\mu(m)\le n\). The minimum is distinct from the diameter and unit.

The omission-only variants follow from \(r\ge3i+1\) being sufficient at \(r\ge8\) and from the respective rich-unit bounds (1)–(2); at \(r=7\) those bounds give \(i\le2\) as stated. Neither a fixed-order theorem, any spectrum cap, nor separation of cut-only supported sites from the true supported hull is used. The boundary hypothesis \(m=D-1\) is essential to this radial charge proof. This theorem is not an unrestricted Erdős–Pach result.

The proof is analytic. The accompanying exact rational guards can be replayed with:

    sha256sum -c 2910.sha256
    python3 -IB verify.py | diff -u replay.txt -

[strict]: https://github.com/blakestone-x/math/blob/c3e151c6abeda471e4cb31aa399d1c5aa4e96733/Erdos-132-convex-lattice/all-order-connected-no-cut-short-minimum-2900/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[angle]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[leaves]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[pinbudget]: https://github.com/blakestone-x/math/blob/03582f2d44945e8d4b5e1c09b7a3f0a6b43d2cc4/Erdos-132-convex-lattice/strict-pin-contact-budget-2905/theorem.md
