# The cut-open forest on noncut inactive third-distance pairs (2635)

Let \(S\) be a finite set of distinct planar points whose three largest distances are \(D>1>d>0\). A **cut** is a unit pair both of whose endpoints are diameter isolates. Assume at least one cut exists. A **noncut inactive site** is a point with no diameter partner and no incident cut; it may have unit partners among the actives. Let \(Z\) be any subset of the noncut inactive sites. Define \(G_d[Z]\) to have vertex set \(Z\) and an edge for each distance-\(d\) pair in \(Z\). Write \(\kappa(G_d[Z])\) for its number of components, including isolates and taking \(\kappa=0\) for the empty graph.

**Theorem.** Every edge of \(G_d[Z]\) properly crosses **every** cut. In particular \(G_d[Z]\) is a forest, and
\[
                   e(G_d[Z])=|Z|-\kappa(G_d[Z]).
\tag{1}
\]
For a nonempty \(Z\) this is at most \(|Z|-1\), including when the graph has no edges. There is no hypothesis on the diameter graph's components, number of occupied jumps, mark occupancy, minimum ratio, or unit surplus. The statement is about the third-largest distance \(d\), not arbitrary smaller ranks.

A direct use in a pooled pin/singleton-target count is the following. Let \(I\) be pins (sites without diameter or unit partner) and \(T\) any collection of noncut supported singles. Whenever a separate verified injection charges each distinct target \(X\in T\) to one distinct unused local allowance, (1) gives
\[
   e_d(I,I)+e_d(I,T)+e_d(T,T)\le |I|+|T|-\kappa(G_d[I\cup T]).
\tag{2}
\]
After paying \(|T|\), the remaining upper allowance is at most \(|I|-\kappa(G_d[I\cup T])\); where nonempty this saves one from the crude \(|I|\) allowance. This is a transferable local debit, not a conclusion that any higher-deficit research branch or unrestricted Erdős #132 is closed.

## Proof

If \(XY=d\) in \(Z\) and \(C_1C_2=1\) is a cut, \(X,Y,C_1,C_2\) are all distinct because \(Z\) excludes cut endpoints. For **all four** cross pairs \(C_iX,C_iY\), no distance can be \(D\) (all four sites are inactive) or one (an inactive unit partner would make \(X\) or \(Y\) a cut endpoint). Hence each distance is at most \(d\). Both \(C_1,C_2\) are in the closed radius-\(d\) lens of \(X,Y\). Also any pair of \(Z\)-sites is at most \(d\) by the same inactive and noncut test.

Either closed half of this common lens, cut by \(XY\)'s line, has diameter \(d\). To see it normalize \(X=(0,0),Y=(1,0)\) and \(d=1\) by similarity. The two upper boundary arcs are parametrized by
\[
       (1-\cos u,\sin u),\qquad (\cos v,\sin v),\qquad
                    0\le u,v\le\pi/3.
\]
Each same-arc chord has length at most one. A cross-arc squared distance is \(3-2(\cos u+\cos v)+2\cos(u+v)\le1\), since
\(1+\cos(u+v)=2\cos^2((u+v)/2)\) and
\(\cos u+\cos v=2\cos((u+v)/2)\cos((u-v)/2)\).
The upper lens is the convex hull of its two arcs, so distances involving other points preserve the bound. Reflection handles the lower lens.

Since \(C_1C_2=1>d\) in the original scale, the cut endpoints lie in opposite **open** halves of the original lens; an endpoint on the line would put both in a common closed half. Their coordinates along \(XY\) are strictly between \(X\)'s and \(Y\)'s coordinates: the normalized lens has horizontal coordinate in \([0,1]\), and the only points at the extremes are the centers themselves. Therefore \(C_1C_2\) meets the line \(XY\) in the relative interior of both segments; this proves the proper crossing, and conversely the endpoints \(X,Y\) lie in opposite open half-planes of the cut line.

If \(d\) occurs within \(Z\), it is its diameter. At each diameter endpoint the tangent to the diameter disk at its mate strictly exposes that endpoint. Therefore disjoint distance-\(d\) edges properly cross one another: otherwise they are opposite sides of a strict convex quadrilateral and its crossing diagonals have strictly larger total than \(2d\), impossible. Thus the graph on its participating vertices is a geometric (straight-line) thrackle, meaning two edges meet only at a shared endpoint or at one proper crossing. It has no even cycle by [Woodall, Theorem 2, as stated and used in Aichholzer–Kynčl–Scheucher–Vogtenhuber–Valtr, §3](https://arxiv.org/html/2109.10705v2#S3); that theorem places any cycle in an odd cycle with leaves. The line of **one fixed original cut** is a bipartition of the participating vertices, by the proper crossing above. Hence there is no odd cycle either.

There is also a direct proof here without the general thrackle theorem. Ignore isolated vertices for the moment. The two open half-planes of the fixed cut divide the strictly convex polygon of participating endpoints into two chains. List each chain in the same cyclic sense, obtaining orders \(U_1,\ldots,U_r\) and \(V_1,\ldots,V_s\), so the cyclic order is these two lists concatenated. If two edges have different first indices \(a<a'\), their second indices cannot be reversed \(b>b'\), since then \(U_aV_b\) and \(U_{a'}V_{b'}\) would not cross. Sorting the cells \((a,b)\) lexicographically therefore makes both indices nondecreasing. At each new cell at least one index strictly increases and that endpoint is new to the preceding edges; adding such an edge cannot create a cycle. The cases of zero, one or two participating vertices are immediate. Reinsert isolated vertices, each increasing both the vertex and component counts by one. This gives (1) including all limits, ties and empty graphs. Equation (2) follows by taking \(Z=I\cup T\).

## Exact sharp local pool with one blocker and two pin edges

For rational \(r\) write \(\operatorname{Rot}(r)\) for the rotation with cosine \((1-r^2)/(1+r^2)\) and sine \(2r/(1+r^2)\). Use these nine sites:
\[
\begin{array}{lll}
 W=(0,0),& N=(4/5,0),& R=(19/25,67/100),\\
 G=(27/100,-19/100),& L=(27/100,81/100),& X=(4/25,-13/100),\\
 S'=N+\operatorname{Rot}(51/50)R,&
 P=X+\operatorname{Rot}(-3/100)(R-G),&
 Q=X+\operatorname{Rot}(7/1000)(P-X).
\end{array}
\]
All comparisons below are exact rational squared-distance checks. The only two diameter pairs are \(WR,NS'\) with \(D^2=10265/10000\); the unit pairs are \(GL,XR\); and the third-length pairs are \(XP,XQ,RG\) with \(d^2=9797/10000\). The cyclic order \(W,X,G,N,R,L,S'\) is strictly convex. The site \(X\) is a noncut single inserting in the occupied \(WN\) gap, and \(P,Q\) are pins. Thus \(I=\{P,Q\},T=\{X\}\) give exactly a three-vertex \(d\)-path, attaining (2) with two pairs and one component. The one blocker \(WL\) has squared length \(729/1000<d^2\), while the target's own different arm \(RG\) equals \(d\). In particular the two pin edges do not each have a separate blocker, and the one-component debit in (2), not two, is attained. For scale comparison the minimum is \(PQ\), with \(13/1000<PQ<14/1000<\sqrt{D^2-1/4}-\sqrt3/2\) and \((1-d^2)/PQ+PQ<17/10\). No surplus or selected seam premise holds or is needed for this local fixture.

## Reproduction

Run \(\texttt{python3 -IB verify.py}\) and compare to \(\texttt{replay.txt}\). It checks the rational fixture, all 36 length classes and all proper crossings of its pooled edges with the cut. The classification and both combinatorial proofs above are analytic; the checker does not cover mathematical realizations generally. No claim of priority or external review is made.
