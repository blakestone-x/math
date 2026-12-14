# High-ratio minimum rarity for a one-cut bare path and edge (2619)

Let \(n\) distinct planar sites have, apart from isolates, the diameter graph \(P_1,\ldots,P_t\) (a bare path on \(t\ge5\) vertices) and a separate edge \(AB\). Normalize the largest two distinct distances to \(D>1\) and \(1\). Write \(d<1\) for the third-largest distance, \(m\) for the minimum, \(\mu\) for unordered multiplicity, and set
\[
 p=D^2-1,\quad \delta=1-d^2,\quad s=\delta/m,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\quad \lambda=\mu(1)-n .
\]
A cut is a unit pair of diameter isolates. The jumps are the two opposed pairs of ordinary gaps between the path and the edge in the active diameter-cell order; a jump is occupied when its gaps are joined by a cut. Assume exactly one jump is occupied. A selected seam is an inactive site unit to both diameter mates of a path pivot; write \(j_s\) for its count. Call a site with neither a diameter nor a unit partner a pin.

**Theorem.** If there is a pin, \(\lambda=j_s-1>0\), and \(s+m>\sqrt3\), then \(\mu(m)\le n\). Thus \(D,m\) are two different rare distances. There is no palette, order or hull-size cutoff. The conclusion concerns the **minimum**, not necessarily the third-largest distance \(d\).

The proof gives a precise additional sufficient test for the same one-occupied-jump geometry. If there is a selected seam and \(s+m>\sqrt3\), let \(i\) be the number of pins, \(j\in\{0,1,2\}\) the number of actual noncut ordinary doubles at the vacant jump, and \(e_I,\tau_I\) the edge count and minimum vertex-cover number of the graph of minimum pairs on the pins. Then the minimum is rare whenever \(2i+e_I-\tau_I\le t+j\). This does not assert the conclusion for arbitrary retained deficits.

## 1. Scale and the exact word

Use [1960 §§1–2][ledger], [2579 §1][path] and the original-site geometry of [2597 §1][seam], before any surplus or ratio split in those statements. A cut opens the actives and cut sites into two strict rows. For some parity permutation \(a_0,b_0\) of \(1,2\), the opposed lists at the occupied jump are \((A,G,P_{a_0})\) and \((B,L,P_{b_0})\), with nonempty cut lists \(G,L\); at the vacancy the opposed ordinary sides join each end of \(AB\) to the end of its own path row. All cut pairs go between \(G,L\); an active unit arm for a cut endpoint can only go to an end of the **opposite** list. A noncut supported isolate is a single or a double at a junction of consecutive active centers; these doubles are exactly the selected seams and the at most two ordinary vacancy doubles. The two ordinary occupied sides cannot have their junction selected: their ends are separated by a cut, but both hypothetical unit arms would have to cross it. The word and these support restrictions do not require unit richness or assume the selected seams absent. In particular the selected seams have just their two active unit supports and are not cut endpoints by [2597 §1][seam].

The cut separates the two actives of each diameter; same-row two-step chords are below one, so \(d\) exists. All four cross lengths between the occupied terminal diameter of the path and \(AB\) are at most \(d\): the same-row legs are below one, and the two other lengths are not unit slots at an occupied jump. Comparing the summed squared cross lengths with the sum at coinciding centers gives \(D\le\sqrt2d\). The three diameters \(P_1P_2,P_{t-1}P_t,AB\) are an induced matching; orient each adjacent pair in projective direction order across its gap \(\theta\). Exchanging heads bounds \(2D\cos(\theta/2)\le2\). At least one of the three gaps is at most \(\pi/3\), so \(D\le2/\sqrt3\). A selected seam has distance less than \(w\) to its pivot, by the monotone difference of the two circle heights on its mate chord of span below one. Hence all needed numerical bounds are
\[
 1<D\le2/\sqrt3,\qquad d^2\ge D^2/2>1/2,\qquad 0<m<w<9/50 .
 \tag{1}
\]
The last strict comparison uses \(w^2+\sqrt3w=p\le1/3\) and \((9/50)^2+(17/10)(9/50)>1/3\).

In the theorem's retained-surplus case only, delete the \(j_s\) selected seams for counting units; **all minimum counts below remain in the original set**. The cuts, their components, the pins, and all slots and ordinary doubles remain unchanged. Let \(g\ge1\) count the components of the cut graph on its endpoints, and let \(\ell,b,k\) count missing vacant legs, switches and cut arms. The exact census [2579 (3)][path], now on the seam-deleted set as in [2597 §1][seam], gives
\[
 \lambda-j_s=j-\ell-b-k-(g-1)-i .
 \tag{2}
\]
It counts the \(t-3-b\) internal switches, \(2-\ell\) vacant legs, \(4-k\) arms, the cut cells \(c-g\) for \(c\) cut endpoints, and the single/double contributions. Thus \(\lambda-j_s=-1\) gives \(i\le j+1\). No minimum inequality about the seam-deleted set is used.

## 2. Minimum neighbors and the supported-side debit

Write \(\mathcal A,\mathcal B,\mathcal I\) for the active sites, supported inactive sites, and pins, with respective sizes \(a,b',i\), where \(a=t+2\). A unit support of \(X\in\mathcal B\) is any site at unit distance from \(X\), whether active or inactive.

First, there is no minimum pair within \(\mathcal A\), and an active site has at most one minimum neighbor, by [2106 Theorem 1 and §1][min]: \(D<5/4\), \(m\le w\), and there is no pair of sibling leaves in \(P_t\) or \(AB\). Here a sibling pair is two degree-one diameter neighbors of the same pivot. Moreover there is no active-to-pin minimum pair. Put \(\sigma=D-1\). Since
\[
 \frac{\sigma}{w}=\frac{\sqrt{D^2-1/4}+\sqrt3/2}{D+1}\ge \sqrt3/2,
\]
we have \((D-d)/m=\sigma/m+s/(1+d)>\sqrt3-m/2>1\). Thus a minimum neighbor of an active site must see each of its diameter mates at distance greater than \(d\); since it is inactive the distance is at most one, and so is one. At an interior path pivot this forces a selected seam. Each such neighbor corresponds to at most one interior pivot, because it has exactly two active unit supports and the path does not repeat a mate pair. The only other active sites are the two leaves of the path and the two ends of \(AB\), so
\[
 e_m(\mathcal A,\mathcal B)\le j_s+4 . \tag{3}
\]

Any minimum pair \(X,Z\in\mathcal B\) shares a unit support. Otherwise choose respective supports \(U,V\). Then \(UZ,VX\le d\) since the other endpoint of each pair is inactive. Subtracting the squared cross distances in the direction \(XZ\) gives \(|UV|\ge \delta/m=s>D\), impossible. Explicitly if \(X=0,Z=m e\) with \(e\) unit, then \(U\cdot e\ge (m+s)/2\) and \(V\cdot e\le (m-s)/2\). The strict ratio \(s>D\) follows from (1) and \(s>\sqrt3-m\).

For every \(X\in\mathcal B\), **any two distinct unit supports of \(X\) have separation at most \(d\)**. For a seam or an ordinary double its support pair is a same-row seam or ordinary vacant side, respectively, below one. For a cut endpoint all its cut partners are on the opposite list, and its possible active supports are the ends of that same list. Two inactive sites on that list cannot form a cut (the cut joins opposed gaps), an active-to-cut unit arm cannot stay on one list, and the two active ends on that list form an ordinary occupied side below one. No pair of supports on the opposite list is diametral: no cut vertex is active, and the two ends are in different components. This also covers first and last cut endpoints when a shore is singleton and has both possible arms. Thus every distinct pair of supports is below one, and hence at most \(d\).

If \(X\) has more than one support, it is isolated in the minimum graph on \(\mathcal B\). Otherwise let \(Z\) be a minimum neighbor there, select one shared support \(U\) and another support \(V\) of \(X\), and put \(x=UV\le d\). The two distinct intersections of the unit circles at \(U,V\) are at distance \(2\sqrt{1-x^2/4}>1>m\); hence \(VZ\le d\). In coordinates \(U=(-x/2,0),V=(x/2,0),X=(0,\sqrt{1-x^2/4})\), the unit condition \(UZ=1\), with \(Z=X+m e\), gives
\[
 e_x\le \sqrt{1-x^2/4}\sqrt{1-m^2/4}-mx/4 .
\]
Here equality is the branch with the larger first coordinate, obtained by resolving \(e\) along and perpendicular to \(X-U\). Since \(1-VZ^2=2xm e_x\), putting \(u=x^2\) yields
\[
 s\le \sqrt{4u-u^2}-mu/2\le \sqrt{4d^2-d^4}-md^2/2
 \le \sqrt3-sm/\sqrt3-md^2/2<\sqrt3-m .
\]
For the second inequality the derivative on \(0<u\le1\) is at least \(1/\sqrt3-m/2>0\); the third is the concave tangent at \(u=1\), using \(1-d^2=sm\). Finally \(s/\sqrt3+d^2/2>1-m/\sqrt3+1/4>1\) by (1). This contradicts the strict high ratio. It proves isolation even when the shared support is a cut vertex.

The remaining supported sites are singleton groups with a common unique support. Any minimum edge between them stays in one group by shared support. A group lies on the unit circle at its support, in an arc shorter than a semicircle: intersect that circle with the unit disk at any distinct site, which contains every group member because they are inactive. A minimum chord joins consecutive group members in angular order, since an intervening member would be strictly closer than \(m\). Hence each nonempty group of size \(r\) contributes at most \(r-1\) edges. A multiply supported site (isolated) costs its own debit, and a singleton group costs one group's debit.

The \(j_s\) seams and \(j\) ordinary doubles give individual debits. In addition fix **one actual cut** with endpoints \(X_0,Z_0\). Each endpoint yields an additional debit: if multiply supported use its own isolation, and otherwise use its singleton group. If both are singleton these groups are different since their support centers are \(Z_0\) and \(X_0\), distinct. A group debit is not the individual debit of its support center; only group members are counted. Neither endpoint is a seam or ordinary double. Therefore the debit sources are all distinct, giving
\[
                   e_m(\mathcal B,\mathcal B)\le b'-j_s-j-2 .
 \tag{4}
\]

## 3. The pin degree and adjacent saturation obstruction

For each pin \(Y\), its neighbors \(X\in\mathcal B\) at minimum distance have directions from \(Y\) in an arc of length strictly less than \(\pi\). To see this choose a support \(R\) for each such \(X\), write \(X=Y+m e\) and \(P=R-Y\). Since \(Y\) has neither a diameter nor a unit partner, \(1-m\le |P|\le d\). The vectors \(P\) differ by at most \(D<\sqrt2(1-m)\): indeed \(D^2\le4/3<2(41/50)^2\). Therefore their pairwise smaller angular differences are strictly less than \(\pi/2\) by the cosine rule; all fit in an arc shorter than \(\pi/2\). In general the corresponding arc assertion holds for smaller-angle bounds \(c\le2\pi/3\), by lifting around one of the directions to \((-c,c)\); the extreme separation is less than \(2c\le2\pi-c\), so it cannot use the long way around to be less than \(c\).

Now the identity \(|P-m e|=1\) gives
\[
 e\cdot(-P/|P|)\ge(s-m)/(2d)>1/\sqrt2 .
\]
For the first inequality use \(1-|P|^2-m^2\ge sm-m^2>0\); for the second use \((s-m)^2-2d^2=s^2+m^2-2>0\), as \(s>\sqrt3-9/50>38/25>\sqrt2\). Each \(e\) lies within \(\pi/4\) of the opposite support ray, and consequently the claimed open semicircle contains all the contact rays. Directions of sites on the same minimum circle have separation at least \(\pi/3\), so \(Y\) has at most three \(\mathcal B\)-neighbors.

Call a pin saturated if it has three. We prove that saturated pins form an independent set at minimum distance. Suppose pins \(Y,Z\) are a minimum pair, each saturated. For each of their at most six \(\mathcal B\)-contacts \(X\) choose a support \(R\) and its outward unit normal \(N_X=X-R\). Shared contacts may use the same support. These normals fit together in an arc of length strictly less than \(2\pi/3\), since the norm of any pairwise vector difference is at most \(3m+D<27/50+7/6=128/75<\sqrt3\) by (1). Let \(v\) be the midpoint direction of a common such arc.

For any other inactive site \(T\) the unit disk at \(R\) yields \(N_X\cdot(X-T)\ge |X-T|^2/2>0\). For the three contact rays about \(Y\), write their open-semicircle lifts as \(0,\alpha,\Lambda\) with \(\Lambda<\pi\), \(\alpha,\Lambda-\alpha\ge\pi/3\), hence both inner gaps less than \(2\pi/3\). This strict supporting inequality places each contact normal in the interior of its own angular nearest-ray cell. The two inner cell boundaries are \(\alpha/2\) and \((\alpha+\Lambda)/2\); the outer boundary is \(\pi+\Lambda/2\). The latter is more than \(2\pi/3\) from the entire middle cell, since the distances to its two ends around the two directions are \(\pi-(\Lambda-\alpha)/2\) and \(\pi-\alpha/2\). The common normals arc contains the middle normal and therefore avoids the outer boundary. It crosses both inner boundaries to reach the first and last normals. Its midpoint \(v\) lies within strictly less than \(\pi/6\) of \(\Lambda/2\), because it is within strictly less than \(\pi/3\) of both inner boundaries and both inner gaps are at least \(\pi/3\).

The ray \(YZ\), of length \(m\), cannot enter either inner gap of width less than \(2\pi/3\): otherwise it is closer than \(\pi/3\) to a contact ray, forcing a pair shorter than \(m\). It is distinct from those rays and at least \(\pi/3\) from each endpoint, so its smaller angular distance to \(\Lambda/2\) is at least \(\Lambda/2+\pi/3\ge2\pi/3\). It is therefore strictly obtuse to \(v\). Repeating at \(Z\) uses the **same** common normal arc, and would make \(ZY\) strictly obtuse to \(v\) too. That is impossible. All strict margins remain valid at \(D=2/\sqrt3\); the equality \(s+m=\sqrt3\) is not included.

The nonsaturated pins thus cover every minimum edge in their induced graph, so there are at least \(\tau_I\) of them. In particular
\[
              e_m(\mathcal B,\mathcal I)+e_I\le3i+e_I-\tau_I . \tag{5}
\]
This uses neither the existence of \(d\)-partners for pins nor an inheritance lemma with a third diameter component.

## 4. Finish the count

There are no active-to-active or active-to-pin minimum edges. Combining (3)–(5),
\[
   \mu(m)\le b'+2-j+3i+e_I-\tau_I
       \le (t+2)+b'+i=n
   \quad\hbox{if}\quad 2i+e_I-\tau_I\le t+j .
\]
This proves the stated sufficient test. In the theorem, \(1\le i\le j+1\le3\) by (2). For \(i=1,2\) we have \(e_I-\tau_I=0\). For \(i=3\), a graph on three vertices has \(e_I-\tau_I\le1\) (the two-edge path and the triangle attain one); then \(j=2\) and \(t+j\ge7\) covers the maximum. The diameter has just \(t\) pairs in the forest, so it and the minimum are distinct and rare.

The support-circle contribution and the pin-neighbor deficit are independent: one counts only pairs entirely in \(\mathcal B\), the other counts pairs incident with \(\mathcal I\). No mark, switch, arm or leg is assumed full. No conclusion about the no-cut case, other diameter graphs, or unrestricted Erdős #132 is made. The reduction uses the angular-cell idea also present in [2202 §§3–4][prior], which has a different bound on \(D\) and different mixed hypotheses; we reprove the exact angular claims here. It does not import the multi-component assumptions of [2120][threshold]. No novelty priority or external review is claimed.

[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[min]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[path]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/16272f5fbd0f0cc9cb2674e95f70a389c41fad43/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/c3b9a4b41384b6dfe559e36c1d1c74a9c9114a1e/Erdos-132-convex-lattice/strict-gap-mixed-minimum-and-nonagon-2202/mixed.md
[threshold]: https://github.com/blakestone-x/math/blob/c3b9a4b41384b6dfe559e36c1d1c74a9c9114a1e/Erdos-132-convex-lattice/sqrt-three-mixed-minimum-edge-threshold-2120/theorem.md

## Reproduction

Run \(\texttt{python3 -IB verify.py}\) and compare stdout to \(\texttt{replay.txt}\). This small diagnostic checks rational margins, the three-pin edge/cover table, retained-surplus incidence projection, and the distinct cut charges. It does not certify angular geometry or realization; the proof above is analytic.
