# Guarded terminal seam restoration through actual leaf slots (2655)

Let \(S\) consist of \(n\) distinct planar sites. Apart from isolates its diameter graph has \(k\ge3\) components, **all actual paths on at least three vertices**, with no suppressed fan mates. Normalize the first and second distances to \(D>1\) and \(1\), write \(d\) for the third, \(p=D^2-1,\delta=1-d^2\), and let \(\mu\) count unordered pairs. A cut is a unit pair of diameter isolates; cuts are optional. Use the original diameter word and jumps of [2602][forest]. A selected seam \(Y\) at \(U\) is the isolate unit to the two diameter mates of \(U\). Let \(j_s\) count the selected seams and set \(r=\mu(1)-n,\ r'=r-j_s\).

A **terminal incidence** of \(U\) is a terminal diameter \(UV\) of its path in which \(U\) is the pivot and \(V\) its terminal leaf, with the jump bordering that diameter. At a three-vertex path a single pivot has two such incidences, with different leaves; at a longer path each terminal pivot has one. Call an incidence guarded if, at an occupied jump, the indicated unit arm from \(U\) to its cut endpoint is actual, or if, at a vacancy, the indicated active leg \(UT\) from \(U\) to the other block is unit. At a vacant incidence this direction of the leg names the opposite ordinary side \(VT\) at the allied leaf \(V\). Define \(E\) to count **selected terminal seam sites**, each counted once, for which at least one of their terminal incidences is unguarded or at least one of their vacant incidences has no actual ordinary double on \(VT\).

**Theorem.** Under \(\delta\le2p/3\), with the structural saving \(\Omega\) of [2602 (3)][forest],
\[
                      \mu(d)\le n-2r'-\Omega-(j_s-E).
\]
In particular \(2(j_s-r)\le\Omega+j_s-E\) suffices to make \(d\) rare; the diameter is a distinct rare distance. If \(E=0\), this gives the full seam credit \(j_s\), although guarded terminal seams can really have a contact at \(d\). No pin, order, minimum or palette hypothesis is imposed. The theorem is for actual path components and does not include hidden fans or deficits larger than the displayed global range.

## 1. Reciprocal obstruction in an original leaf slot

We extend the local reciprocal test of [2609 v2 §4][reciprocal]. Its following statement has no forest or retained-surplus premise. Let \(V,W\) be diameter mates of \(U\), put \(k_0=VW\in(0,d]\), and let \(Y\) be their inward unit junction. Suppose \(1<D\le2/\sqrt3\) and \(0<\lambda_0=\delta/p\le139/200\). The following simultaneous distances are impossible:
\[
             CV=CT=UT=1,\qquad CW=YT=d,\qquad TW\le d,
\]
where \(C\) is strictly on the inward side of the line \(VW\) (the side containing \(U\)).

Indeed use normal and transverse coordinates with
\[
 W=0,\quad V=(0,k_0),\quad U=(\sqrt{D^2-k_0^2/4},k_0/2),
 \quad Y=(\cos\gamma,k_0/2),\quad \gamma=\arcsin(k_0/2).
\]
Subtracting \(CV^2-CW^2=\delta\) gives
\[
 C=(\cos\eta,k_0-\sin\eta),\qquad
           \sin\eta=k_0/2+\delta/(2k_0),\qquad 0<\gamma<\eta<\pi/2.
\]
The positive normal is forced by hypothesis. Let \(q=|Y-C|>0\). The two swapped circles \(TY=d,TC=1\) have candidate points \(C+Y\) and \(\delta(Y-C)/q^2\). The first is obtained by translation from the swapped radii at \(W=0\); reflecting it about the line \(YC\) gives the second. They exhaust the intersection, including coincidence. The first has squared norm at least \(d^2+1-\delta/2>d^2\), since \(C\cdot Y\ge-\delta/4\), so cannot be \(T\).

Write \(M=(\eta+\gamma)/2,\ H=(\eta-\gamma)/2\). In the reflected case \(q=2\sin H,\ \delta=4k_0\cos M\sin H\) and \(T=(2k_0\cos M)(\sin M,\cos M)\). With \(\rho=UY\), the two necessary tests become
\[
  |T|^2=2k_0^2(1+\cos(\eta+\gamma))\le d^2,\qquad
  TU^2=1+p-\delta-2k_0\rho\sin(\eta+\gamma)=1 .
\]
For the second formula use \(T_x=k_0\sin(\eta+\gamma)\), \(TY=d\), and \(\rho^2+2\rho\cos\gamma=p\). Thus if \(TU=1\), the following quantity must be \(1-\lambda_0\):
\[
          S_0=\frac{2k_0\sin(\eta+\gamma)}
                 {\sqrt{D^2-k_0^2/4}+\sqrt{1-k_0^2/4}}.             \tag{1}
\]
When \(k_0\le1/4\), \(S_0\le1/(2\sqrt3)<61/200\le1-\lambda_0\), by a positive square comparison. On \(k_0\ge1/4\) the [exact verifier](verify.py) gives the same contradiction. Its initial **closed** box is \(D\in[1,7/6]\), \(k_0\in[1/4,1]\), \(\lambda_0\in[0,139/200]\), containing every actual case. It uses \(\delta=\lambda_0(D^2-1)\); rational interval square roots with denominator \(10^{12}\) enclose the two angle cosines, and the sine/cosine addition formulas then enclose (1) and \(|T|^2\). A box is excluded only if it exceeds the diameter bound, violates \(k_0\le d\) or \(\sin\eta\le1\), violates \(|T|^2\le d^2\), or has upper \(S_0\) strictly below lower \(1-\lambda_0\). The bisections cover endpoints and include formal \(D=1\) and \(\lambda_0=0\), though neither is needed geometrically; no division by \(D-1\) occurs in the checker. There are 273 nodes, through depth 23, and no open box. The nested \(2/3\) run independently closes in 65 nodes. Thus the reciprocal distances are impossible throughout the required band.

## 2. The original contacts at a nonexceptional terminal seam

Throughout the global argument use \(\delta\le2p/3\). By [2602 §3][forest] a selected seam has at most one original \(d\)-neighbor (there are no hidden leaves here), and every such site is unit to its pivot. By [2652][zero] every interior seam is zero. The same local five-site exclusion in that paper eliminates a marked path-switch flank of **a terminal seam**: whenever \(P_{u+3}\) exists for a seam at \(P_u\), take the window \(P_{u-1},P_u,P_{u+1},P_{u+2},P_{u+3}\) and its unit \(P_uP_{u+3}\). The other switch is at most one, and the two-step and same-path four-step chords are at most \(d\) by the original mark inventory, exactly as in its interior application. The minus case is its reflection. This step uses only the local lemma, not an assertion about terminal degree.

Take a selected terminal seam \(Y\) not counted by \(E\). On the unit circle at \(U\), the actual singles at \(U\) lie between its two supporting brackets in the intersection of the original active unit disks. When \(U\) has a nonordinary side, that bracket is an adjacent virtual seam and is strictly within \(d\) of \(Y\), by the local adjacent-seam calculation of [2609 v2 §4][reciprocal] and \(\delta\le p-2w^2\) (the latter follows from \(w<p/\sqrt3,\ p\le1/3\)). The two remaining types of directions are:

* **An occupied guard.** Its marked U-arm endpoint is in the \(U\) supporting arc, at or beyond every single in the direction of the corresponding virtual ordinary junction. This is the occupied-arm placement of [2594 §4][many]: for the first end in lists \((W,G,N),(R,L,S)\), when \(WL_1=1\), the actual \(L_1\) has unit distance to \(G_1\), whereas every noncut single sees \(G_1\) strictly below one. On the \(W\) unit arc, the ray of \(G_1\) precedes the ray of \(N\) in the angle enlarged by the active/cut polygon; the strict exterior-side rule puts both \(L_1\) and all its singles in that angle, so their distances to \(G_1\) and to \(N\) increase in that same direction. Thus \(L_1\) is farther toward the virtual junction than the singles; reversing or reflecting proves the other roles. This is the appropriate bracket bound, not a statement of full arms along the other shore. The arm endpoint is within \(d\) of \(Y\) since \(Y\) is noncut and both are inactive.
* **A vacant guard.** Name the ordinary sides \(UB\) and \(VT\), where \(TB=D\), \(UV=D\), and the actual marked leg is \(UT=1\). The active point \(T\) lies strictly inside the angle at \(U\) (it is not a polygon neighbor, since sides are low). On the unit ray circle, distance to the neighbor \(B\) strictly increases with angle measured away from \(UB\) inside this angle. The inward junction \(K=J(UB)\) has \(KB=1\), whereas \(TB=D\). Thus \(T\) is strictly **past** \(K\) in the direction away from side \(UB\); it extends the allowed support interval in the proper direction for this bracket. Also \(YT\le d\), since \(T\) is in a different diameter component from both unit supports of \(Y\).

At a fork use exactly its two guarded jump directions. Their replacements remain inside the same polygon angle of width less than \(\pi\), one at or beyond each respective end of the original support interval. Every actual single lies strictly between the two replacement bounds. An actual ordinary double unit to \(U\) also lies strictly between them: on its own vacancy end the replacement extends strictly past that junction, and at the other end a cut partner in the supporting arc is distinct from that noncut double, an adjacent virtual seam junction is the different endpoint of the arc, and a second vacant leg likewise extends past its own endpoint. With both replacement distances at most \(d\), short-arc clipping puts all these actual singles and doubles strictly inside the \(d\)-disk of \(Y\). Other selected seams at unit distance from \(U\) are the adjacent virtual cases already strictly too close, and a pin is never unit to \(U\). Consequently a positive nonexceptional terminal seam has a \(d\)-target only at an actual cut arm endpoint or at an actual vacant active leg endpoint \(T\), at one indicated terminal incidence.

## 3. The retained leaf debit is unspent

For this incidence let \(V\) be \(U\)'s terminal leaf, and \(W\) its other mate at \(U\) (so the two supports of \(Y\) are \(V,W\)). The interior neighbor of \(V\) in the active polygon with inserted cut sites is \(W\), since \(VW\) is an original seam side within one path block. Its exterior neighbor is precisely the \(T\) just identified: the cut endpoint on \(V\)'s shore at the first or last cell if occupied, and the active ordinary-side neighbor if vacant. Thus \(YT=d\) uses the true original slot \(V\to T\) shared by points unit to \(V\). It is on the strict inner side by the exterior-side test, so the cosine rule forbids any retained reuse of this slot.

The local leaf allowance in [2602 (7)][forest] is already \(1+s_V-{\bf1}_{s_V\ge2}\) for \(s_V\) retained singles at \(V\), before any saving asserted here. For \(s_V>0\), no cut-exit or double preset/fallback is eligible (the original angular monotonicity), and at most one of the two single slots survives. Thus there is still at least one additional deficit, **after** the indicated \(L_*\) leaf saving: for \(s_V=1\) the allowance is two, and for \(s_V\ge2\) it is \(s_V\ge2\). We never charge the preexisting \(L_*\) term itself.

Suppose instead \(s_V=0\), so the leaf allowance is one. At an occupied jump a fallback cannot own this leaf (a fallback needs its own vacant jump); the only possible remaining preset would be \(CW=d\) in \(V\to W\), supplied by the actual arm \(CV=1\) of \(T\)'s opposite cut partner \(C\). In this case \(CT=1\) and \(C\) is on the strict inner side of the consecutive \(VW\) side. At a vacant jump, the actual \(J\) on \(VT\) is available by nonexceptionality; it rules out the active fallback at this leaf by the original 2602 leaf test. The only remaining preset is then \(CW=d\) with \(C=J\), which is unit to \(V,T\), and is on the strict inner side of \(VW\) because the exterior-side comparison would otherwise forbid its unit distance to \(V\). In both cases \(TW\le d\): at an occupied jump \(W\) is the other mate of \(U\) and not an arm end of this cut, even if that mate belongs to the other terminal diameter of a fork; at a vacancy the two blocks' only unit candidates are their two actual legs, neither of which is \(TW\). Also \(VW\le d\) is a low original side. We have precisely the distances in §1 (\(YT=d,UT=CT=CV=1,CW=d,TW\le d\)), so this other preset is impossible. The leaf truly saves one of its retained allowance.

Different positively contributing nonexceptional seams debit different leaves: a leaf has exactly one diameter mate \(U\), and each such pivot has at most one selected seam. At a fork its two incidences have different leaves; its one actual \(d\)-target gives at most one debit, not a debit at both. On a four-vertex or longer path the two terminal pivots have disjoint terminal leaves by the actual path word. These debits use actual, now empty leaf capacity, not a missing arm, a vacancy mark, a strip-end allowance, or a previously used hidden/terminal-pivot saving.

Let \(F_G\) count nonexceptional terminal seams with positive original \(d\)-degree; debit \(F_G\) in the retained column sum. In [2602 (1)][forest] let \(Z\) be the original seam zero count (there are no hidden contacts here). The \(F_G\) charged seams are **positive**, so none is in \(Z\). Every selected seam is either in \(Z\), among these \(F_G\), or among the \(E\) exceptions; all interiors are in \(Z\). Thus
\[
 \mu(d)\le n-2r'-\Omega-Z-F_G
             \le n-2r'-\Omega-(j_s-E).
\]
For clarity, in this actual-path setting \(\Omega=k-a_3+b_{\rm sw}+b_{\rm leg}-B_*+2\ell+\sum_{\text{occupied }g}|w_g-2|\), with the notation of 2602: \(a_3\) three-vertex components, missing switches and legs \(b_{\rm sw},b_{\rm leg}\), simultaneous cut steps \(\ell\), missing arms \(w_g\), and \(B_*=\sum_{\text{vacant }g} f_g {\bf1}_{\{i>0,b_g=2\}}\) using pins \(i\), unselected ordinary sides \(f_g\), and missing vacant legs \(b_g\). No terms from its hidden-fan case are involved.

## 4. Exact guarded and failed-guard controls

These are genuine \(P_4+P_3+P_3\) configurations, not a claim about rare-distance failure or positive surplus. They differ only at the cut. Write points as complex numbers, set \(D=1001/1000,\ k_0=1/50,\ \delta=13p/20\), and use
\[
 W=0,\quad V=i k_0,\quad
 U=\sqrt{D^2-k_0^2/4}+i k_0/2,\quad
 Y=\sqrt{1-k_0^2/4}+i k_0/2.
\]
For rational \(q\) let \(u(q)=(1-q^2+2iq)/(1+q^2)\). Set \(X=Du(1/5)\), \(\rho=|U-Y|\), \(\xi=(\delta+\rho^2)/(2\rho)\), and
\[
                         S=U-\xi+i\sqrt{1-\xi^2}.
\]
Then \(UV=UW=WX=D,\ YV=YW=US=1,\ YS^2=1-\delta\). The path is \(V,U,W,X\), with \(Y\) the selected terminal seam.

For the other paths put \(A,B\) at the ends of the vector \(D u(16/25)\) about midpoint \(3/10+8i/25\), directed from \(A\) to \(B\). Set \(A'=B+(A-B)u(1/1000)\). Similarly put \(E_0,F_0\) at the ends of \(D u(21/20)\) about midpoint \(219/500+293i/1000\), directed from \(E_0\) to \(F_0\), and \(E'_0=F_0+(E_0-F_0)u(1/1000)\). These are exactly the additional diameter identities \(AB,A'B,E_0F_0,E'_0F_0\). The active word has half-list
\[
 (V,U),(W,U),(W,X),(A,B),(A',B),(E_0,F_0),(E'_0,F_0),(U,V).
\]
The last cell is the half-period exchange of the first; the cut below is in the ordinary gaps \(E'_0U,F_0V\) of the last advance.

* **Guarded positive:** add \(C=S+3/5-4i/5\). Then \(SC=1\) and the sites \(C,S\) are the two cut ends in those gaps, respectively. Thus \(US=1\) is the actual occupied pivot guard. The positive seam contact \(YS=d\) uses \(V\to S\); the other arm \(CV\) is below \(d\), there are no retained singles at \(V\), and this leaf debit is genuinely spare.
* **Failed guard:** omit \(C\), retaining \(S\), and add \(G,L\) at the ends of \(u(29/20)\) about \(553/1000+317i/1000\), directed from \(L\) to \(G\). Now \(GL=1\), with \(L,G\) in those **same** two cut gaps. Both \(UL,UG<d\), so the guard at \(U\) is missing, and the original target \(S\) at \(d\) from \(Y\) is a noncut single supported at \(U\). This verifies a real failure of the guarded-target conclusion when its hypothesis is absent.

The [interval checker](controls.py) verifies the strict active/cut orders and excludes any additional high class without using interval inclusion as proof of the named identities above. Each fixture has exactly seven diameters, four units, the one third pair \(YS\) with \(0.9993<d<0.9994\), and every other low \(<0.997\); sites are all distinct. In both cases \(\delta/p=13/20\) lies strictly within the global band and above \(1/\sqrt3\).

Run **sha256sum -c 2655.sha256**, **python3 -IB verify.py | diff -u replay.txt -**, and **python3 -IB controls.py | diff -u controls-replay.txt -**. The reciprocal cover tests the closed real parameter box and the second checker certifies the explicit controls. No hidden-fan extension, priority claim, or full-conjecture solution is asserted.

[forest]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[many]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[reciprocal]: https://github.com/blakestone-x/math/blob/2f132939b896b042b51e614617d324c74d8100df/Erdos-132-convex-lattice/bare-path-edge-negative-retained-surplus-full-arms-legs-2609/theorem.md
[zero]: https://github.com/blakestone-x/math/blob/c0958f9e3d5179860253ec4c22f862150682cdf8/Erdos-132-convex-lattice/five-site-interior-zero-seam-multiedge-paths-2652/theorem.md
