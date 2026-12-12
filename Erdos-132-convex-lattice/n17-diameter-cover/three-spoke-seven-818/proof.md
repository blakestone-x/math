# The seven-distinct palette of the saturated three-spoke case is impossible

Use the [three-spoke mirror theorem](../saturated-three-spoke-symmetry-818.md). Normalize the second-largest distance to \(d=1\); put \(g=a+b,\ k=\sqrt{4-g^2}\), and reflect and interchange banks to take \(a>b>0\). The six known vertices have the following coordinates:
\[
  X_2=(0,0),\quad Y_2=(1,0),\quad
  X_1,X_3=(ag/2,\ \pm ak/2),\quad
  Y_3,Y_1=(1-bg/2,\ \pm bk/2).
\]
The six-site labels are \(1,t,C,a,b,ka,kb\), with \(t^2=1-ab,\ C^2=1-k^2ab\), and \(C\) is fourth-largest globally. This computation applies when these **seven labels are distinct**; collisions need different allowances for unknown distances.

The diagram immediately gives two facts for faithful filtering. All eleven additional sites are non-diametral to all six isolated sites. No additional site can be at the second distance 1 from either middle site \(X_2,Y_2\): bank sites cannot meet or cross all spokes from a middle site, and the three nonextreme (hence diameter-isolated) sites do not belong to the three single-edge components. Four bank sites lie strictly above the segment \(X_1Y_3\); their mutual distances and their distances to \(X_1,Y_3\) are \(\le C\). Indeed any pair in the common six-vertex cap other than its \(C\)-side \(X_1Y_3\) misses a maximal \(t\)-side of at least one of the two overlapping seven-caps and lies in that cap, so cannot attain \(t\). This last argument applies also to pairs at a single endpoint of the \(C\)-side.

## Compact rectangle

The mirror theorem gives \(g\le\sqrt{2-\sqrt2}<25/32\) when \(ka,kb<t\), as in this case. The four shortest lengths are \(a,b,ka,kb\) in some order. Denote the seven increasing non-diameter lengths by \(L_1,\ldots,L_7\). Use the multiscale gap bounds of the [earlier compactness result](../seven-label-812/proof.md),
\[
  L_{j+1}\le G_jL_j,\qquad (G_1,\dots,G_6)=(3,5,7,9,12,13).
\]
These apply to seven diameter edges as well: every one of the seven nondiameter labels must occur at least 18 times, which is what the cluster bounds require. Here \(C=L_5\le9 L_4=9ka<18a\), and \(C^2=1-k^2ab\ge1-4a^2\). Hence \(a\ge1/\sqrt{328}>1/20\). Also \(a\le L_3\le5L_2\le5kb<10b\), so \(b>1/200\).

## Exact two-parameter cover

Cover \(0\le b\le a\le25/32\) by closed boxes of side \(1/32\), using all diagonal cells that meet the ordered domain. Discard cells outside the stated open conditions; interval-reject only certified impossibility of \(g^2(4-g^2)\le2,\ ka,kb\le C\), or the six sorted scale inequalities. Enclose the seven squared labels on each remaining cell. The two middle anchor distances of an outsider must be drawn from the six labels other than \(d\); for given ordered squared values \(R,S\) relative to \((0,0),(1,0)\) respectively, the site is one of
\[
       x=(1+R-S)/2,\qquad y=\pm\sqrt{R-x^2}.
\]
Retain both sheets, clipping a partially negative radicand at zero; no imprecise test discards a tangency. Each such sign and ordered choice identifies at most one point at fixed parameters. Enclose the four other anchor distances and require each squared distance to reach \(b^2\) and to meet a known squared label. A necessary upper-bank list imposes the oriented chord half-plane and the two endpoint upper bounds \(C^2\). A candidate graph checks whether a pair's distance can reach \(b^2\) and be an old value or, for arbitrary outsiders, possibly exceed 1 (global diameter). The upper-bank graph additionally restricts the squared distance to at most \(C^2\). Candidate descriptions are not geometrically deduplicated. Every true configuration induces a four-clique in the upper bank graph and an eleven-clique in the all-outsider graph. A failed count or clique test rules out the cell; an ambiguous cell is subdivided on its longer side.

The dyadic endpoints use units \(2^{-30}\). Integer additions are guarded; products and quotients are padded by a full unit at each endpoint after outward rounding, with magnitude guards that exceed the maximum binary64 rounding error by more than one unit. Square roots use BigInt integer floor square roots and add one unit to upper bounds. No floating-point approximation of the geometry or of the roots is used as a strict filter. The standard-library Node replay visits 941 boxes, reaches at most six further bisections, and leaves none unresolved.

[Exact two-parameter checker](verify.cjs) · [Replay](replay.txt).
