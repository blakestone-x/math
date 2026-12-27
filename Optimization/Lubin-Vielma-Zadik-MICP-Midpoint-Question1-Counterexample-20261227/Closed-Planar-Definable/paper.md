# The midpoint criterion is sufficient for every closed planar tame set

27 December 2026. Two independent internal mathematical/source audits passed. Companion to the general counterexample to Lubin–Vielma–Zadik's Conclusion Question1, but establishing an exact affirmative classification on a large natural restricted class, including **all closed semialgebraic subsets of the plane, not necessarily bounded**, and all closed sets definable in an o-minimal expansion of the real field. Priority provisional. No high-dimensional unrestricted claim.

## 1. Source and theorem

Lubin, Vielma, Zadik, *Mixed-integer convex representability*, [arXiv:1706.05135](https://arxiv.org/pdf/1706.05135), Mathematics of Operations Research (2022). Definition1.1 defines MICP-representable sets by projection onto x of a closed convex feasible body intersected with integer auxiliary coordinates; no rationality condition. Definition4.2 printed p11 and Midpoint Lemma4.1 printed p12 define w-strong nonconvexity by a w-point set with all distinct-pair midpoints outside S and exclude MICP for arbitrarily large such finite sets (including infinite sets). Conclusion §7 item1 printed p33 asks whether the lemma's necessary condition is sufficient. Our other companion answers the general question negatively even for a compact planar star-shaped regular-closed set with a bipartite midpoint graph. Its countably many infinitely accumulating bumps are nondefinable in any o-minimal expansion of the real field, as follows in particular from the present theorem.

A distinct prior result by Xu–Wei–Yu, [arXiv:2612.03152v2](https://arxiv.org/pdf/2612.03152v2), December 3, 2026, Theorem2.1, characterizes **compact** MICP sets as finite unions of compact convex sets, without formulation rationality. This solves LVZ Conclusion Question2 and is not our result. Here we need not use it: LVZ original Proposition4.2 printed pp10–11 already gives binary MICP representability for finite unions of arbitrary closed convex sets, including differing recession cones, by an additional continuous lift. The new point is deriving the finite convex cover from midpoint compatibility for every closed planar tame set, compact or unbounded.

Let S⊆R² be closed and definable (with parameters) in any o-minimal expansion of the real ordered field; semialgebraic sets are the basic examples. Define the midpoint-incompatibility graph G(S) on vertex set S, with edge between distinct a,b precisely when (a+b)/2∉S. An incompatibility clique is a set all of whose distinct-pair midpoints are outside S.

**Theorem.** For every such S, the following are equivalent:

(i) S is MICP-representable with arbitrary finite integer and continuous auxiliary dimensions and no rationality restriction.

(ii) G(S) has finite chromatic number.

(iii) G(S) has bounded finite clique number (some finite uniform bound on the size of incompatible subsets, exactly the source necessary midpoint condition).

(iv) G(S) has no infinite clique.

(v) S is a finite union of closed definable convex sets.

(vi) S is binary MICP-representable.

Moreover, either these properties hold or S contains a nondegenerate **definable C² arc** E such that, for any distinct a,b∈E, the *entire open segment* (a,b) is disjoint from S. Thus failure has a continuum-sized clique witnessed by a single smooth local boundary arc, not just arbitrarily large finite incompatible configurations. In the semialgebraic case the convex cover or arc can be taken semialgebraic. If S is compact, the pieces in (v) are compact, and a compact pure binary formulation requires no continuous auxiliary variables, as in the earlier LVZ bounded case/recent Xu–Wei–Yu theorem.

The result includes mixed-dimensional sets (isolated points, vertical intervals, curves, bands and their arbitrary closed unions), and the empty set (all statements trivially true with empty cover). There is no nonempty interior/regular-closed requirement. It holds in R¹ as well by o-minimality, and in any higher ambient dimension for sets lying in an affine subspace of dimension at most two by an affine identification. It does not claim the result for full-dimensional definable sets in R^N, N≥3, for arbitrary nonclosed sets, or for nondefinable sets.

## 2. The finite cylindrical description is prior

We use the standard **finite C² cylindrical definable cell decomposition** adapted to a given definable set in R². A directly accessible reference is Michel Coste, *An Introduction to O-minimal Geometry*, [arXiv:2611.32426](https://arxiv.org/pdf/2611.32426), lecture notes originally from 1999, Theorem6.6 printed p71 (finite C^k cylindrical cell decomposition adapted to finitely many definable sets); Corollary6.5 printed p70 gives finite piecewise C^k regularity of definable univariate functions. The underlying cell-decomposition theorem and tame geometry are standard prior, not discoveries here. Theorem6.6 applies for finite k=2 to arbitrary o-minimal expansions of the ordered real field; C∞ decomposition is not needed.

Thus there are finitely many exceptional x-coordinates, and on each complementary open interval I (including unbounded intervals), the vertical cylinders are partitioned by finitely many ordered definable C² real functions
```
f_1(x)<...<f_m(x),    x∈I
```
into graph sections and open sectors between consecutive graphs (including unbounded lower and upper sectors). S is a union of selected cells of this partition. For each fixed x∈I the same sequence of selected sections and sectors describes the vertical fiber S_x={y:(x,y)∈S}.

Since S is closed, each S_x is closed. Thus any selected open sector with a finite endpoint must have the corresponding endpoint graph selected. Merge consecutive selected sectors and endpoint graphs as appropriate. The entire portion of S in the slab I×R is consequently a *finite disjoint union of vertically ordered bands*
```
B={ (x,y): x∈I, f(x)≤y≤g(x) },
```
where f,g are among the real finite C² functions, or f=-∞/g=+∞ to denote absent lower/upper constraints. We permit f=g a single graph section (an isolated singleton within every fiber over I), and the full slab f=-∞,g=+∞. Distinct consecutive components in any fiber have strictly positive gaps (the endpoint graphs are strictly ordered); their finite bounding functions are continuous, so there is a uniform positive separation on any small neighborhood of any fixed interior x-coordinate. A slab may have no selected cells. Over each exceptional singleton x-coordinate the closed definable fiber is the finite union of closed intervals, rays and/or singletons by the defining one-dimensional o-minimal property.

This description is an exact decomposition inside the slab, not merely a cover by arbitrary CAD cells. Grouping adjacent selected sections/sectors is important: a graph inside a filled vertical interval imposes no geometric boundary and need not satisfy any curvature sign.

## 3. The key curvature obstruction

Assume (iv), absence of an infinite midpoint clique. Consider a selected merged band over I with finite lower endpoint f(x). We prove f is convex.

Suppose instead f''(x0)<0 for some x0∈I. By C² continuity there is a small open interval J about x0 where f''<0, so f is strictly concave there. Since f is the actual lower endpoint of a maximal selected component, continuity and strict separation in the cylindrical description allow a rectangle R around (x0,f(x0)), with x-range contained in I, such that no other selected component intersects the part of R below the graph of f. More explicitly, if there is a preceding selected band, its finite upper endpoint h satisfies h(x0)<f(x0); choose a vertical window of radius less than one third of this gap and a small horizontal interval where h lies below the window while f lies in the window. If no preceding band, no vertical fiber points occur below f at all. All following bands have lower endpoint greater than f for each x. Shrink J further so the entire graph arc E={(x,f(x)):x∈J} lies in R.

For any distinct x,x' in J and any 0<t<1 let q=(1-t)(x,f(x))+t(x',f(x')). Its x-coordinate x_t∈J because J is an interval. Strict concavity gives q_y<f(x_t). Since both endpoints lie in the rectangle R, so does q, and the gap property ensures q∉S. Thus E is an uncountable all-pair incompatible set, contradicting (iv). Therefore f''≥0 throughout I, and f is convex on I by elementary calculus.

Analogously, if a finite upper endpoint g has g''(x0)>0 anywhere, choose a rectangle excluding the next selected band above g and a small interval of strict convexity. Then any nontrivial convex combination of two graph points of g lies above g but in the rectangle, hence outside S. This is again an infinite incompatibility clique. Therefore g''≤0 throughout I and g is concave.

If the band is a single graph f=g, it has gaps both below and above (unless none exist on that side, in which case the gap is infinite). The same reasoning in both directions forces f''=0 on I, hence f is affine. This handles one-dimensional components without requiring them to be parts of the boundary of a two-dimensional region. Infinite endpoints impose no curvature condition.

In any failure case a graph arc from the relevant finite endpoint has all open chords outside S. A nondegenerate smaller compact interval in J may be taken if desired; then this gives a compact continuum clique. The parameterization x↦(x,f(x)) or x↦(x,g(x)) is injective and has nonzero derivative because its first component is x.

## 4. Constructing the convex cover

Under (iv), every merged band over an open interval I has convex lower endpoint and concave upper endpoint whenever finite. For any two points in that band and any convex combination, the x-coordinate remains in I and the y-coordinate is no smaller than the lower endpoint there (by convexity of f), and no larger than the upper endpoint (by concavity of g). Infinite endpoints simply remove these constraints. Thus each band is convex; isolated graph sections are affine convex sets; the full slab is convex as well.

These pieces may omit their finite x-endpoints. Take their ordinary closures in R². The closure of a convex set is convex, and the closure is still contained in S because S is closed. It is definable: the closure of a definable set is definable by the distance/quantifier characterization, or standard cell closure properties. In a compact S every such closure is automatically compact. No continuity or finite endpoint limits of the graph functions need be assumed at x-interval boundaries. In an unbounded S any piece closure may be unbounded, as permitted.

Add the finitely many closed vertical intervals, rays and singletons from the exceptional x-coordinates. They are already definable and convex. Every point of S belongs either to an open slab or an exceptional fiber; all added pieces lie within S. We obtain exactly the finite union (v), not only containment or approximate representation.

The proof gives a finite geometric test on any adapted C² cell decomposition: inspect signs of second derivatives of the finite **outer endpoints of merged selected fiber components**. If every lower endpoint has f''≥0 and every upper endpoint g''≤0 on its base interval, the above construction gives a finite convex decomposition. Conversely if any sign fails, the rectangle/arc construction proves nonrepresentability. In the semialgebraic case of rational or real algebraic input polynomial coefficients this is an effective exact decision/construction procedure using real algebraic CAD and quantifier elimination for derivative signs (no efficiency/complexity bound). Derivative graphs and sign tests are semialgebraic by differentiability limits expressed in the first-order ordered-field language. A violating x-coordinate and compact subarc can be found by real-algebraic sampling/refinement. The closure of each piece is again semialgebraic. This is a model-existence result allowing arbitrary convex lifted constraints as in LVZ, not a guarantee of a conic or MILP representation with a specified computational complexity.

## 5. Closing the equivalences and prior formulation step

(i)⇒(ii): choose one integer witness z(a) for each a∈S from the putative closed convex representation, and color by its coordinatewise parity vector; there are at most 2^d colors if d integer coordinates. Same-color distinct a,b have integer mean witnesses, so their midpoint is in S by convexity of the lifted set. This is exactly the familiar argument of LVZ Midpoint Lemma4.1, with color rather than clique phrasing.

(ii)⇒(iii)⇒(iv) are immediate graph implications. We proved (iv)⇒(v). For (v)⇒(vi) use original LVZ Proposition4.2, printed pp10–11, with q=0: a finite union of nonempty closed convex sets in R² is binary MICP-representable, even if their recession cones differ, by adding one continuous epigraph-lift coordinate. This is prior and is applicable to unbounded pieces. The empty set can be represented by an infeasible closed convex constraint. In the compact case the compact convex hull of distinct binary-labeled pieces proves the stronger pure-binary representation: label vectors are extreme vertices of the cube, thus an integer label receives only convex combinations from its own piece. Finally (vi)⇒(i) holds by definition. This completes all equivalences.

When any equivalent property fails, not all endpoint signs can hold (because otherwise §4 gives (v)). Section3 then constructs the all-open-chord-incompatible arc explicitly. Conversely such an arc is incompatible with (iv). Therefore the dichotomy really gives a continuum-sized witness and exact finite cover alternative.

## 6. Priority and limitations

Source LVZ original Conclusion Question1 general midpoint sufficiency is false by separate disk-bump construction with essential credited Xu–Wei–Yu recent compact classification. This companion establishes precisely a big affirmative restricted class and explains why those counterexamples require more than o-minimal geometry. The compact Xu–Wei–Yu characterization is not claimed here as new; the closed unbounded planar characterization follows instead from the original finite disjunctive representation theorem plus the local curvature argument. Prior geometric literature on m-convex sets decomposes closed planar sets when at least one **whole segment** among each m-point subset is contained in S (e.g. A Decomposition for Sets Having a Segment Convexity Property, Can. J. Math. 1980 DOI10.4153/CJM-1980-002-7). That premise is strictly stronger than the midpoint condition for arbitrary closed sets, and our proof does not assume it. Quasiconvex tame decompositions (Kurdyka–Parusiński, 2006) concern intrinsic-distance comparability and are not decompositions into convex sets. Prior standard cell decomposition used explicitly above.

Current direct conventional queries for semialgebraic/o-minimal MICP representability midpoint criterion, finite convex decomposition absence infinite pairwise midpoint bad, tame planar convex cover/invisibility found original LVZ, standard tame decomposition, classical geometric segment m-convex theory, and recent Xu–Wei–Yu compact theorem, no exact planar definable midpoint characterization. Indexed specialist queries also found no exact match; no guarantee of priority. Live repo exact "MICP" "o-minimal", "midpoint lemma" "semialgebraic", "convex representability" "semialgebraic", 2611.32426 midpoint yielded no hits before freeze; related general counterexample newly pending internal. No external priority or contact claim. Do not infer a higher-dimensional classification merely from 2D CAD, whose base domains cease to be intervals and may be nonconvex.
