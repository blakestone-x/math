# Both nonstar diameter components with one pin and small common seam span at order 21 (2836)

Let \(S\) be 21 distinct planar sites. A realized positive distance is **rare** if it occurs on at most 21 unordered pairs. Normalize the two greatest realized lengths to \(D>1\) and one, and write \(m\) for the minimum and \(\sigma=D-1\). A pin is a diameter-isolate with no unit partner. A selected seam is a diameter-isolate \(Y\) unit from two original diameter mates \(L,R\) of a pivot \(U\); its mate span is \(LR\).

**Theorem.** Suppose the original diameter graph has two components containing edges, neither a star, and there is exactly one pin. If some selected seam has mate span \(\ell\) with \(\ell^2<D\sigma\), then there are two distinct rare distances.

There is no all-support, no-cut, bare-path or fan-size hypothesis. Unit cuts may occur at either, both, or neither ordinary jump. The strict span inequality is essential to the stated method; no equality, larger-span, sole-nonstar, or multiple-pin case is asserted.

## 1. Original support and blocked-pivot count

Assume failure. Public [2795][seams] and [2803][span] give an original diameter forest, ten actual distances, and
\[
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad
 \sigma<m<w<\ell<1,\qquad
 f=\sqrt{1-\ell^2/4},\quad H=\sqrt{D^2-\ell^2/4},\quad m=H-f.
\]
All selected seams share that \(\ell\), and their displacement is \(m\). Public [2812, §1][short] gives the original scale \(D<7/6,\ 1/13<m<1/5\); that section's original scale has no pin or matched-run hypothesis. In particular \(2m<D\). Both nonstars have retained path orders \(t_1,t_2\ge4\), with the original fan suppression of [1964][word]: only intermediate true leaves are omitted and every retained diameter is original. A true leaf is an original diameter vertex of degree one.

Call a retained pivot **blocked** if no original isolate is at distance \(m\) from it. Whenever a pivot is not blocked, every span between two of its original diameter mates is at most \(\ell\), by [2803][span]. Two adjacent retained pivots lie in an actual retained three-edge diameter path. Its two turn spans \(x,z\) satisfy \(xz\ge D(D-1)\): the outer diameter edges properly cross, and Ptolemy bounds \(xz\) below by \(D^2-D\) since the endpoint chord is at most one (an additional diameter there would close a cycle). Hence \(\ell^2<D\sigma\) forbids two adjacent nonblocked pivots. In particular there are at least
\[
                         B=\lfloor(t_1-2)/2\rfloor+\lfloor(t_2-2)/2\rfloor               \tag{1}
\]
blocked pivots; selected pivots likewise form an independent set in each retained path.

Let \(P\) be the unique pin and \(C\) the number of its supported minimum neighbors (a supported isolate has a unit partner). Write \(e\) for the number of true-leaf sibling runs which both contain a minimum match to a supported isolate and contain a true leaf at distance \(m\) from \(P\). By [2809][twoattach], an isolate at distance \(m\) from two actives has exactly two such active neighbors; with \(2m<D\), they are true leaves with different, adjacent original diameter mates. In particular at most one pin-contact can occur in each true-leaf roster, even if that roster has several different sibling runs. Always \(e\le2\).

We use the **local supported-hull** argument of [2819, §§1–4][allruns], not its global pin-free theorem. Every active–active minimum joins true siblings by [2787][siblings], and every active–supported minimum is in the matching of [2797][mixed]. That paper also bounds every active end by one mixed minimum, counting pins too. Take the supported hull of all supported original isolates, excluding only \(P\). There are at least six such sites: the nine rich nondiameter ranks leave at most twelve original diameter edges, hence at most fourteen actives in the two trees. Its sites are strictly exposed by their unit partners, and all their mutual minimum pairs are hull sides by the local argument of [2249, §2][normal], since \(D+m<\sqrt3\). The actual family of unit disks used to trace the arc between two consecutive supported matches of a true-leaf run is unchanged: all original isolates are in it, and its unique supporting points are those of the supported hull. The argument of [2819, §§1–3][allruns] depends on those two actual partners, intervening supported hull sites, and the original palette and leaves only; it forces a missing supported hull side in each such interval. Those charged sides are distinct even across two fans, by [2812, §3][short] (two different unit centers would otherwise have two common isolates farther than one apart). No assertion that \(P\) is exposed, or that the smaller retained set has any rich rank, is used.

In a run of \(F\) true leaves with \(L\ge1\) supported matches (with singleton runs allowed), the \(F-1\) sibling minimum pairs and \(L\) supported mixed pairs are paid by \(F\) slots and the \(L-1\) distinct missing sides. A pin match on that run adds at most one pair and precisely warrants one possible extra \(e\)-charge. With \(L=0\), the same \(F\) slots already pay \(F-1\) sibling pairs and the possible one pin match. Other actives contribute at most one mixed minimum each and blocked pivots contribute none. The original active count plus supported-isolate count is 20 because there is exactly one pin, and the only further inactive minimum pairs are its \(C\) supported contacts. Thus
\[
                              \mu(m)\le 20+C+e-B.                                    \tag{2}
\]
The local normal-cell argument of [2249, §2][normal] also gives \(C\le3\). Its sufficient original scale is satisfied:
\[
        D+3m<7/6+\sqrt{10}-3\sqrt3/2<\sqrt3 .
\]
Indeed normals for supported neighbors of a pin are on one arc of width less than \(120^\circ\); four minimum rays, pairwise separated by at least \(60^\circ\), would require traversing two complete normal cells. The local argument uses neither a cut hypothesis nor the original order of that antecedent.

## 2. A pin with two active minimum neighbors

Rationalize the seam displacement exactly:
\[
 \rho:=m-\sigma
 =\frac{\ell^2}{4}\frac{\sigma+m}{(1+f)(D+H)}
 <\frac{m\sigma}{2}<\frac{m^2}{2}.                                                     \tag{3}
\]
Here \(\ell^2<D\sigma\), \(\sigma<m\), and \((1+f)(D+H)>D\). If a pin \(P\) meets any active \(X\) at the minimum and \(T\) is a diameter mate of \(X\), write \(r=PT\). Then \(1-\rho=D-m\le r<1\), the strict upper bound because \(P\) has no unit or diameter contact. Every supported neighbor \(Y\) of \(P\) at the minimum is an isolate, hence \(TY\le1\). As \(r^2+m^2>1\) by (3), its ray at \(P\) is strictly acute toward \(T\).

If there are two mixed contacts at \(P\), their mates \(T_1,T_2\) are adjacent as above. The angle of their rays at \(P\) is strictly greater than \(60^\circ\): for radii at most one and angle at most \(60^\circ\), their squared chord is at most \(r_1^2+r_2^2-r_1r_2\le1\) by convexity on the radial square, whereas \(T_1T_2=D>1\). The intersection of two open semicircles of rays acute toward their respective directions then has width less than \(120^\circ\) (or is empty). All the supported minimum neighbor rays belong to this intersection, and distinct rays are separated by at least \(60^\circ\), so \(C\le2\). If there are zero or one mixed contacts then \(e\le1\) and \(C\le3\). We have proved \(C+e\le4\) in every case.

## 3. A true-leaf contact gives only two supported neighbors when \(D<11/10\)

Suppose \(PX=m\) with \(X\) a true leaf of mate \(T\). Place \(P=0\), \(T=(r,0)\). The angle of the ray to \(X\) from the outward direction \(-T\) is at most
\[
          \kappa=\arcsin(\ell/2),
\]
because the cosine is \((D^2-r^2-m^2)/(2rm)\), decreasing in \(r\), and at \(r=1\) equals \(f=\sqrt{1-\ell^2/4}\). At \(D<11/10\), the small span gives \(\ell^2<11/100\), \(f>49/50\) and \(H>1\), since \(H^2>D^2-D\sigma=D\). Formula (3) therefore gives \(\rho<m/72\) by \((1+f)(D+H)>99/25\). In particular \(m<72\sigma/71<51/500\), \(r>499/500\), and \(\kappa<1/6\).

For a supported neighbor \(Y\) of \(P\) at \(m\), its ray angle \(\phi\) from \(+T\) satisfies \(|\phi|<\pi/2\) by (3). We show \(|\phi|\le\pi/6\) impossible. If so, \(TY^2=r^2+m^2-2rm\cos\phi<1\), so no unit support of \(Y\) is \(T\). Take one actual support \(R\ne T\). The unique diameter mate of the true leaf \(X\) is \(T\), so \(XR\le1\) exactly. Set \(N=Y-R\) (unit),
\[
 A=(Y-X)/|Y-X|,\qquad L_0=|T-Y|>112/125,\qquad Z=(T-Y)/L_0.
\]
Squaring \(XR\le1\) gives \(N\cdot A\ge|Y-X|/2\). The direction of \(A\) bisects the two equal-radius vectors \(Y,-X\), both within one open half-plane from \(+T\). Their absolute angles from \(+T\) are at most \(\pi/6\), \(\kappa\) respectively, so the angle of \(A\) and their half-separation are at most \(\pi/12+\kappa/2<29/84\). In particular \(N\cdot A >\cos(29/84)/13\) because \(m>1/13\). The vector \(Z\) has positive first coordinate and makes angle \(<57/1000\) with \(+T\): its sine is \(\le m/(2L_0)<51/896<\sin(57/1000)\). Hence the angle of \(A,Z\) is less than \(403/1000\). Resolving \(N\) parallel and perpendicular to \(A\) gives
\[
 N\cdot Z\ \ge (N\cdot A)\cos\angle(A,Z)-\sin\angle(A,Z)
 >\frac{1}{13}\left(1-\frac{(29/84)^2}{2}\right)
             \left(1-\frac{(403/1000)^2}{2}\right)-\frac{393}{1000}
 >-\frac{327}{1000}.
\]
Finally \(L^2-(327/500)L\) is strictly increasing on \(L\ge112/125\), so
\[
 RT^2=1+L_0^2+2L_0(N\cdot Z)
   >1+(112/125)^2-(327/500)(112/125)
   > (11/10)^2 ,
\]
contrary to the original diameter. This excludes the central closed \(60^\circ\) cone. The only supported minimum rays are in the two **open** wings \((-\pi/2,-\pi/6)\) and \((\pi/6,\pi/2)\); each has width \(60^\circ\) and contains at most one by minimum separation. Thus \(C\le2\). The proof covers equality on the inner cone boundary and has not assumed any direction of the support \(R\) except its actual unit incidence.

## 4. Complete two-nonstar roster

Since \(t_1,t_2\ge4\), (1) gives \(B\ge2\). If \(B\ge3\), (2) and \(C+e\le4\) already make \(m\) rare. Thus a counterexample has \(B=2\), both \(t_i\in\{4,5\}\), and \(C+e=4\).

Let \(u\) count omitted original true leaves and \(j_s\) count selected internal seams. An \(e\)-charge requires two true leaves of its pivot, one supported and one matched to the pin. In a nonstar at least one other mate of that pivot is a nonleaf; otherwise the whole component is a star. Since an intermediate mate is a true leaf, at most one of the two charged true leaves is retained at such a pivot, so the charge consumes an omitted leaf. Distinct charged pivots consume distinct omitted leaves. Hence \(e\le u\). The original unit ledger of [2788, §1][ledger], using its local all-minimum-scope first section only, gives \(i\le j_s+1-\beta-u\), with \(i=1,\beta=2\), so \(j_s\ge u+2\). No cut occupancy is fixed by that original bound. Here each seam corresponds to a distinct selected pivot (the two extreme mates specify a unique inward unit-circle intersection); by (1) and its adjacent-span proof the selected pivots are independent.

* If both path orders are four, each has at most one selected pivot. Thus \(u=0\), then \(e=0\) and \(C+e\le3\), contradiction.
* If the orders are four and five, they allow at most three selected pivots in total; hence \(u\le1\), so \(e\le1\).
* If both orders are five, \(u\le2\). To have \(e=2\), two different pivots would each have exactly one omitted leaf, so each charged run would also contain a retained true leaf. On a retained path of order five, those pivots can only be its two terminal internal vertices. They are not adjacent (whether in one path or across components), contradicting the adjacency of the pin's two actual diameter mates from [2809][twoattach]. Thus \(e\le1\) here as well.

For either roster with a five-vertex retained path, we have \(D<11/10\) before using the acute-wing lemma. The original half-turn word gives \(4\psi\) for the two intercomponent gaps, \(\psi=\arccos(1/D)\), even when occupied, by the exchanged-head length bound in [2812, §1][short]. The other component gives a disjoint two-turn contribution at least \(2\sqrt{1-1/D}\). The five-vertex path's three turns give a disjoint contribution at least \(2\sqrt{2(1-1/D)}\); each adjacent turn-product is at least \(1-1/D\) by the same Ptolemy comparison. The total is at least \(4\psi+(2+2\sqrt2)\sqrt{1-1/D}\). At and above \(D=11/10\), \(\psi>213/500\), \(\sqrt{1-1/D}>3/10\), and \(\sqrt2>7/5\), making this exceed \(22/7>\pi\). This proves the scale claim with all occupancies allowed.

Now \(C+e=4\) and \(e\le1,C\le3\) force exactly \(C=3,e=1\). The pin then has an actual minimum to a true leaf, so §3 forces \(C\le2\), a contradiction. This completes the theorem. The diameter is rare from the original forest, and \(m\ne D\).

The proof is analytic. The short exact diagnostic checks the scalar inequalities and the three finite retained-order counts. Run `python3 -IB verify.py | diff -u replay.txt -` with stdlib Python 3.

[twoattach]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[allruns]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[short]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[seams]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
