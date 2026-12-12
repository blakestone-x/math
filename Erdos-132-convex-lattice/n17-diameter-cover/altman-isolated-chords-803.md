# A longest-side reduction closes the ten-edge multicomponent isolated-chord case

For Erdős #132, call a planar set a counterexample if at most one distance occurs on at most \(n\) unordered pairs, where \(n\) is the set size. A **strict hull vertex** is an actual vertex of the convex hull, not a point in the interior of a side.

**Results.**
1. Every counterexample of odd size \(n\ge9\) has at most \(n-2\) strict hull vertices. In particular the 17-point problem has at least two nonextreme points in any remaining counterexample.
2. Suppose a 17-point counterexample has one nontrivial diameter component, a tree with \(m\) edges. If its graph of isolated second-distance chords has \(c\ge2\) nonempty components, and the active bank sizes are \(p,q\) with \(p+q=m+1\), then
\[
                  \max(p,q)+c\le7 .
\]
Thus \(c\le\lfloor(13-m)/2\rfloor\). In particular, the entire \(m=10,c\ge2\) case is impossible. For \(m=9,c=2\) the banks are \(5,5\), and for \(m=7,c=3\) they are \(4,4\).
3. In the two saturated cases just listed, every isolated-chord component is a single chord. Any two neighboring representatives have their mixed sides at the third-largest distance and form a cyclic isosceles trapezoid (including a rectangle as a possibility).

These close subcases, not the 17-point problem.

## Excluding a hull with zero or one nonextreme point

Write \(n=2k+1\). A counterexample has at most \(k\) distance labels: \(k+1\) labels would require at least \(k(n+1)+1>\binom n2\) pairs. [Altman's bound and odd equality theorem](https://doi.org/10.4153/CMB-1972-060-0), and [Fishburn's even equality theorem](https://doi.org/10.1016/0925-7721(94)00020-V), describe convex polygons attaining \(\lfloor h/2\rfloor\) labels, where \(h\) is the number of their vertices. They apply to the strict hull polygons here.

If \(h=n\), equality forces a regular odd \(n\)-gon. Every one of its circular-step distances has multiplicity \(n\), contradicting the counterexample assumption. If \(h=n-1=2k\ge8\), the hull already has \(k\) distance labels, so equality forces a regular \(2k\)-gon or a regular \((2k+1)\)-gon with a vertex removed. In the latter case, each distance occurs \(2k-1=n-2\) times on hull pairs: deleting one vertex removes exactly two pairs of each circular step. In the former case, the antipodal length occurs \(k\) times and each other length occurs \(2k=n-1\) times.

Let \(O\) be the hull-circle center and \(Z\) the extra point. If \(Z\ne O\), any circle about \(Z\) meets the hull circle in at most two points. In the deleted-vertex case all hull distances therefore stay at multiplicity at most \(n\). In the regular-even case the antipodal distance remains at most \(k+2\le n\), and a non-antipodal length can exceed \(n\) only if \(Z\) contributes at least two pairs at that length. But this case is impossible directly: \(Z\) cannot make an antipodal (diameter) pair, because all diameter endpoints are strict hull vertices. It has exactly \(2k\) distances to the hull vertices and must fit them into its \(k-1\) non-diameter labels, each occurring at most twice, an impossibility. If \(Z=O\), at most one hull label increases at all, so at least two remain rare (as \(k\ge4\)). This proves the hull bound without a separate cocircularity classification.

## The longest-side chain

Use [Altman 1963, Lemma 1](https://doi.org/10.1080/00029890.1963.11990057). If \(A_1,\ldots,A_h\) are ordered convex vertices and their side \(A_1A_h\) has maximum length \(D\), then for \(i<y\le x<j<h\) one of \(A_iA_x,A_yA_j\) is strictly shorter than \(A_iA_j\). If \(A_1A_{h-1}<D\), start with that diagonal, and at each step take \(y=i+1\), \(x=j-1\). Each step drops index span by one and strictly drops length, down to span one. Thus the diagonal starts a chain of \(h-2\) distinct lengths below \(D\), and the longest side supplies one more. The identical statement holds starting from \(A_2A_h<D\) by reversing the polygon order.

## Applying the chain to the isolated-chord seam

Normalize diameter to \(1\), write \(d<1\) for the second-largest distance. In a counterexample all nonunit labels number at most seven. The \(d\)-chords with isolated endpoints are strict double normals, as in [batch 785](isolated-d-chord-seam-785.md). They cross every diameter edge. For one connected diameter tree, all such chords give the same split into active banks up to reversal, by uniqueness of the bipartition, and their endpoints are in the two interbank gaps. All endpoints used below are strict hull vertices.

Choose one representative per isolated \(d\)-chord component and omit all other isolated vertices. The selected hull vertices have cyclic order
\[
 A_1,\ldots,A_p,\ X_1,\ldots,X_c,\ B_1,\ldots,B_q,\ Y_1,\ldots,Y_c
\]
with chords \(X_iY_i\); disjoint chords cross, so the matching of the two gaps preserves cyclic order. The two halves cut off by \(X_1Y_1\) have respectively \(p+c+1\) and \(q+c+1\) vertices. Each half has the chord as a side of maximum length \(d\): any unit edge crosses it, and its endpoints are isolated. The near-full diagonals \(Y_2X_1\) and \(X_2Y_1\) are below \(d\); a \(d\)-pair would join the two components. The longest-side chain now gives at least \(p+c\) and \(q+c\) different nonunit distances in those halves. Both are at most seven.

For comparison the general hull bound also implies \(m+k_D+2c\le15\) in **any** 17-point diameter forest, where \(k_D\) is the number of nontrivial diameter components. Its diameter edges have \(m+k_D\) active endpoints, all strict hull vertices; selecting one isolated \(d\)-chord per component uses \(2c\) further strict hull vertices. In particular the earlier ten-edge three-chord witness bounds, which were conditional, now lie in an empty case.

## Rigidity when both half bounds are tight

In the saturated \((m,c)=(9,2)\) and \((7,3)\) cases, both bank sizes equal \(7-c\). Each half of any chosen representative chord therefore has eight vertices. If \(X_iY_i,X_{i+1}Y_{i+1}\) are neighboring representatives, their mixed pairs \(X_iY_{i+1}\) and \(X_{i+1}Y_i\) are near-full diagonals of the respective halves at the cut \(X_iY_i\). Each is strictly shorter than \(d\). The chain from each has six distinct lengths below \(d\), exhausting the full palette below \(d\). Thus both mixed lengths are the third-largest distance \(t\). This applies to every choice of the two representatives in their components, using the monotone ordering of [batch 792](isolated-endpoints-792.md).

For clarity, in the four-point order \(X_i,X_{i+1},Y_i,Y_{i+1}\), the equal diagonals have vectors \(u,v\) pointing from \(X\) to \(Y\); let \(w\) be their midpoint difference. The equal mixed lengths give \(w\cdot(u+v)=0\). Since \(|u|=|v|\), also \(u-v\) is perpendicular to \(u+v\). Thus the same-bank sides, with displacement vectors \(w\pm (u-v)/2\), are parallel. This convex trapezoid has equal diagonals, hence is cyclic and isosceles, including the rectangular case.

If a component contained incident chords \(XY,XY'\) with \(Y\ne Y'\), fix a representative \(X'Y_0\) from a neighboring component. The two cyclic quartets share three noncollinear points \(X,X',Y_0\), so \(Y,Y'\) lie on the same circle with them. Both \(X\) and \(X'\) are equidistant from \(Y,Y'\), at lengths \(d,t\), respectively. Their line is the perpendicular bisector of \(YY'\), hence it contains the circle center and \(X,X'\) are antipodes. Their distance is at least \(d\), a contradiction: as isolated endpoints in different components their distance is strictly below \(d\). Exchange the banks if the shared endpoint was in the other bank. A connected chord graph with more than one edge has an incident pair, so every component is a single chord. Exactly three diameter-isolated points lie outside those chords in either saturated case. For every neighboring quartet, Ptolemy's identity gives the exact additional palette condition \(|X_iX_{i+1}|\,|Y_iY_{i+1}|=d^2-t^2\).


## The fifteen-hull, ten-edge case: a forced isolated path

Suppose now \(h=15,m=10\) and the diameter graph has one nontrivial component. Number the strict hull vertices \(0,\ldots,14\) cyclically. For any diameter edge, the larger hull cap at that edge uses it as a side of maximal length. [Altman 1963, Lemma 2](https://doi.org/10.1080/00029890.1963.11990057) gives at least \(h'-2\) distances in such a cap of \(h'\) vertices. Since there are at most eight distances, \(h'\le10\), so the unit edge must have smaller cyclic step 6 or 7. A step-6 edge \((i,i+6)\) has a ten-vertex larger cap, and both near-full diagonals of that cap must be unit by the longest-side chain: these are \((i,i+7)\) and \((i-1,i+6)\), indices modulo 15.

Relabel the 15 vertices in the cyclic star order \(k=13i\bmod15\). Step-7 unit edges join consecutive star positions. A step-6 edge goes from \(k\) to \(k+3\); the two forced unit edges show that \(k+1\) and \(k+2\) are active as well. Thus every edge has both endpoints in a single component of the graph of consecutive active star positions. Connectivity of the diameter tree implies the 11 active vertices form one interval in the star order; its four inactive hull vertices form the complementary interval. Returning to the original order and rotating yields inactive hull vertices \(\{0,1,7,8\}\). The remaining two inert points of the 17-point set are not strict hull vertices and cannot be endpoints of an isolated \(d\)-chord.

Any isolated \(d\)-chord crosses every unit edge, so the longer cap on the strict hull has no unit lengths. It has at most seven distances and therefore at most nine vertices by Altman's longest-side lemma. The chord must have cyclic step 7. Among \(\{0,1,7,8\}\) the possibilities are \((0,7),(0,8),(1,8)\). The larger cap has nine vertices in each case. Both near-full diagonals must have length \(d\); otherwise the longest-side chain gives eight distances below or equal to \(d\). The larger cap of \((0,8)\) forces \((0,7)\) and \((1,8)\); either of these flanks forces \((0,8)\). In addition the flanks force the two active–isolated pairs \((7,14)\) and \((1,9)\) to have length \(d\). Therefore if any isolated \(d\)-chord exists, the entire isolated-chord graph is exactly the three-edge path \(7-0-8-1\). Single-chord and two-edge isolated graphs cannot occur at this hull size.


There is a further exact geometric restriction in this configuration. For any hull cap with a maximal side, the diagonal from its second to penultimate vertex is strictly shorter than that side: the two pairs are disjoint and do not cross, whereas two maximal pairs on a convex set with four distinct endpoints must cross. Applying Altman's descent to that interior diagonal gives \(h'-3\) distinct lengths starting there.

Consequently, for each of the three nine-vertex \(d\)-caps above, that diagonal has length \(t\), since its six descended lengths exhaust all labels below \(d\). In the cyclic star order the six vertices
\[
             9,\ 1,\ 8,\ 0,\ 7,\ 14
\]
therefore form a five-edge \(d\)-equilateral chain whose three successive three-edge displacement lengths are all \(t\). Its four consecutive directed turning angles \(\alpha_1,\ldots,\alpha_4\) belong to \((0,\pi)\): each consecutive triple advances by two positive steps of seven in the cyclic order of 15. Comparing consecutive triples of edge vectors in the equal-distance identity gives
\[
 \cos(\alpha_i+\alpha_{i+1}/2)
       =\cos(\alpha_{i+2}+\alpha_{i+1}/2),\qquad i=1,2.
\]
The unequal-angle alternative would be \(\alpha_i+\alpha_{i+1}+\alpha_{i+2}=2\pi\), making the first and fourth step-7 segments parallel. Such segments have alternating hull endpoints and cross, impossible. Hence the turns alternate \(\alpha,\beta,\alpha,\beta\), with
\[
 t^2/d^2=3+2\cos\alpha+2\cos\beta+2\cos(\alpha+\beta).
\]

In fact all 15 successive star-order distances are either \(1\) or \(d\). The five slots touching the inactive block are the five \(d\)-edges displayed above. Within the linear run of 11 active vertices, if a consecutive star slot is not itself a unit edge, the connected unit tree must span that cut by a step-three star edge. The required outer unit slots of a step-three edge imply it can only bypass its own middle slot. In the corresponding ten-vertex unit cap the second-to-penultimate diagonal is exactly that middle slot: it is below \(1\) and starts seven distinct smaller values, so it is \(d\).

The [independent finite scan](verify-hull15-unit-types-803.cjs) records all 20 compatible ten-edge, connected subcubic combinatorial unit graph types modulo the dihedral group, from 555 labelled graphs. It uses only the step restriction, the two forced unit edges, and the crossing rule for disjoint unit pairs. These are candidate types, not claims of realizability. In each graph the unused hull positions and possible isolated chords agree with the analytic argument above.

For an equivalent short count, fix the active run as star positions \(0,\ldots,10\). A bypass replaces one of the middle slots numbered \(1,\ldots,8\) by the length-three star chord centered on that slot. Two bypass centers cannot differ by 1 (their outer slots must be unit) or by 3 (their chords share a vertex at which both adjacent unit slots are present, giving degree four). Conversely those two exclusions suffice for the stated combinatorial tests: each bypass connects the consecutive active segments on its two sides, so the graph is a tree. In the 15-point cyclic order two long star edges cross when disjoint; a bypass crosses every disjoint long edge other than its missing middle slot; two bypasses either cross or meet unless their centers differ by 1. These last checks follow directly from the hull map \(i=7k\bmod15\). There are \(1,8,16,10,2\) valid selections with \(0,1,2,3,4\) bypasses, hence 37 for each active run. Reflection reverses the slot numbers and fixes exactly \(\varnothing,\{1,8\},\{2,7\}\) among these selections, giving \((37+3)/2=20\) types. This is a graph-type reduction, not an exclusion of the whole fifteen-hull case.


### A related palette fact from the literature

The computer-assisted Theorem 1 in [Amit and Claude, *The Largest Planar Seven-Distance Sets*, v3](https://hexagonmath.org/pdf/2610.00534v3) gives a maximum of 16 points for a seven-distance planar set. If imported, this supplies exactly eight distinct distances in the 17-point counterexample, not merely at most eight. Its diameter is the one rare label by the classical planar diameter bound of \(17\) pairs. Thus with \(m\) diameter pairs the seven other multiplicities are \(18+e_i\) with nonnegative integers \(e_i\) summing to \(10-m\); at \(m=10\) all equal \(18\). The longest-side exclusions above do not depend on that imported computation.
