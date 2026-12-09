# Nonregular subcubic diameter five-cycles: exact shape and finite leaf completion

Assume that a planar set \(S\) of diameter one has a diameter \(C_5\), maximum diameter degree at most three, diameter vertex-cover number at least four, and at most eight distances. The cycle is called the **trunk**. This note gives exact shape and extension reductions for the remaining nonregular \(C_5\) sector; it does **not** claim nonregular \(C_5\) impossible at seventeen points. The [regular pentagon exclusion](c5-regular-three-leaf-mates.md) handles the regular branch separately.

## 1. Any deficit repetition forces reflection

Traverse the five-cycle in diameter-edge order. Its turns are all \(\pi-\theta_i\) with \(0<\theta_i<\pi/3\) and \(\sum_i\theta_i=\pi\), where \(\theta_i\) is the deficit (the smaller angle between the two incident diameter spokes). The [odd-trunk angle argument](diameter-odd-trunk-two-deficits.md) proves the common turn orientation and excludes a nonregular \(C_5\) with at most two distinct deficits. Strictness at \(\pi/3\) also follows because equality creates a third unit side in a triangle, a chord of this trunk.

A directed chain of equal-length edges with a palindromic word of signed turns is reversed by reflection in the perpendicular bisector of its end-to-end chord, provided the endpoints are distinct. To see this, write its edge directions as real angles along the chain. The first plus last, second plus penultimate, and subsequent paired angle sums are all the same by the turn palindrome. The corresponding linear reflection can thus send each directed edge to the *negative* of the reversed directed edge. Their sum goes to its negative, so the chord is perpendicular to the axis. Place the axis through the chord midpoint to reverse the whole chain.

Any pair of equal deficits in the five-cycle has cyclic distance one or two. In the first case the three-edge chain containing the two equal successive turns has a turn palindrome. Its unused fifth vertex is unit from both endpoints of the chain and lies on their perpendicular bisector, so the chain reflection preserves the whole trunk. In the second case the four-edge chain containing the equal turns at distance two has turn palindrome \((\pi-\theta_i,\,\pi-\theta_{i+1},\,\pi-\theta_i)\). Its reflection preserves the chain and the remaining closing edge. Again it is a symmetry of the trunk.

A reflection that nontrivially reverses a five-cycle fixes one vertex and exchanges two pairs. Its deficits therefore consist of a singleton and two equal pairs. The two-deficit theorem forces precisely three different values in a nonregular symmetric trunk. Consequently a nonregular diameter pentagon has either **all five different deficits**, or **exactly three in pairs-plus-singleton and a reflection**. In particular the exactly-four-deficit sector is empty, as is a three-occurrence deficit in a nonregular example.

### Explicit one-real-parameter family

For a symmetric trunk choose origin at the fixed vertex \(X_0\) and midpoint axis as the \(x\)-axis. In trunk order put
\[
 \begin{aligned}
 X_0&=(0,0),\\
 X_1&=(C,T),& X_4&=(C,-T),\\
 X_2&=(h,-1/2),& X_3&=(h,1/2),
 \end{aligned}
 \qquad
 C=\sqrt{1-T^2},\quad h=C-\sqrt{1-(1/2+T)^2},\quad 0<T<1/2 .
\]
The unit neighbors of \(X_0\) give the parameter \(T=\sin(\theta_0/2)\). The nonneighbor pair is reflected and at unit distance, hence its ordinates are \(\pm1/2\). The crossing orientation pairs \(X_1\) with the lower \(X_2\) and \(X_4\) with the upper \(X_3\). Their unit distance gives the displayed square root. The radius below one and the outside ray at \(X_2\) force \(h<C\), so the negative branch is the only one.

The three old nonunit squares are
\[
 D_0=4T^2,\qquad D_c=h^2+1/4,\qquad D_b=1-2T.
\]
They are respectively the squared chords at the fixed vertex, at each of \(X_1,X_4\), and at each of \(X_2,X_3\). The unique regular value is \(T_*=(\sqrt5-1)/4\), where \(D_0=D_b\) forces the regular trunk by the two-deficit result. More generally an equality of any pair would leave at most two deficits, so the labels cannot cross elsewhere. By continuity and the limits at \(T=0\), their order is \(D_0<D_c<D_b\) for \(0<T<T_*\). Near \(T=1/2\), \(D_b\to0\) while \(D_c,D_0\to1\), and
\[
 D_c-D_0=(1/2-T)(6T+4)-2C\sqrt{(1/2-T)(3/2+T)}<0
\]
for sufficiently small positive \(1/2-T\). Thus \(D_b<D_c<D_0\) for \(T_*<T<1/2\) by the same no-crossing argument. The family is real throughout the stated interval: \(h>0\) since \(C^2-[1-(1/2+T)^2]=1/4+T>0\); \(h\) strictly increases to \(\sqrt3/2\), as \((1/2+T)C>T\sqrt{1-(1/2+T)^2}\). Hence all three nonunit squares lie strictly below one and the displayed five edges realize the diameter trunk.

## 2. A three-leaf witness always exists, with consecutive hosts

By the [odd-trunk structure](diameter-degree-four-structure.md#2-exact-odd-trunk-profiles-when-the-diameter-has-multiplicity-at-most-ten), every diameter edge not on the trunk is a leaf edge incident to it. This unrestricted assertion is used without the numerical multiplicity cutoffs later in that source. Subcubicity gives at most one leaf per site. Let \(J\) be the set of trunk sites with leaves. A minimum vertex cover may include all of \(J\), since a leaf chosen instead of its host can be replaced by its host. Thus the cover number is \(|J|+\tau(C_5-J)\). It is too small if \(|J|\le2\). If \(|J|=3\), it is at least four precisely when the two unsupported sites are adjacent. Thus the three supported sites are consecutive in trunk order. With four or five supported sites one can also choose three consecutive supported sites.

Choose their leaves and all five trunk vertices to make an eight-point witness. At any of these hosts its leaf ray lies strictly between the two trunk spokes. Otherwise one of the trunk neighbors would be an interior spoke of a three-spoke arc, despite having another diameter contact. That is impossible: given three unit anchor rays in a short arc, for any point at radius \(0<r<1\), the interior ray is strictly closer in angular deviation than at least one extreme ray, so its anchor cannot be at distance one if all extreme distances are at most one. This is the same ray argument as in the cited degree-four structure, independent of anchor count.

Thus the witness support takes at most five real parameters in general: two for the trunk and three attached-leaf phases. One explicit general trunk construction chooses the two unit spokes at an origin, and one more vertex at unit distance from its first spoke endpoint. The remaining cycle vertex is the intersection of two unit circles over known centers (at most two choices), faithfully retaining only diameter figures. In the repeated-deficit branch the explicit symmetric family above reduces the witness to at most four parameters. On each unit arc, tangent-half-angle coordinates make the vertex and distance constraints polynomial after lifting the positive radicals, with admissible phases specified by strict inequalities. This is a parameter count and exact representation, not a claim that possible witness phases have already been isolated.

## 3. A finite completion pool without assigning any unknown lengths

Fix the entire eight-point witness geometrically. Let \(m\) be the number of its **trunk** distance levels, including unit. For a nonregular \(C_5\), \(m=4\) or \(6\), by Section 1; the same construction would apply at \(m=5\). Treat only those \(m\) lengths as measured, leaving \(8-m\) possible other lengths unassigned. All eight references are diameter endpoints, hence strict extreme points (the opposite diameter endpoint gives a unique supporting projection); in particular no three are collinear.

Let \(Z\) be any additional point. If it has two or more measured radii to the references, it is a two-circle intersection. If it has exactly one, its other seven radii use at most four unmeasured lengths, so some two are equal. Use that perpendicular bisector and the measured-radius circle. If none is measured, then either three radii are equal, determining the circumcenter of a reference triple, or there are exactly four equal-radius pairs. The latter requires \(m=4\). Unless all four bisectors coincide, two distinct bisectors pin down at most one point. If all four coincide, reflection in their common line exchanges all four disjoint reference pairs. This would be a **fixed-point-free automorphism** of the witness diameter graph preserving its unique five-cycle, which is impossible on that odd set of vertices. This excludes the only potential positive-dimensional exception.

The deterministic list thus uses at most
\[
 2\binom82m^2+2\cdot8\binom72m+\binom83+\mathbf 1_{m=4}\,3\binom84
\]
candidate assignments before discard, at most 4,088. The last term chooses four distinct references and pairs them in one of three ways, omitting coincident or parallel bisectors. From the list, a valid seventeen-point extension must choose nine candidates for which the full union of witness and candidate distance labels has size at most eight. In particular a finite distance-label search suffices once the witness is known, without any numerical choice or guessing of unassigned lengths. Any further restriction on the diameter or the graph may be imposed on these same finite subsets.

## 4. One full-palette shortcut for the symmetric family

Let \(0<T<T_*\), so \(D_0<D_c<D_b\), and suppose the fixed trunk site \(X_0\) has a nonaxial leaf \(L=(\cos\phi,\sin\phi)\), \(0<|\phi|<\arcsin T\). Its two distances to \(X_1,X_4\) are distinct and strictly below \(\sqrt{D_0}\), so both are novel. Its two squared distances to \(X_2,X_3\) are
\[
 1+D_c-2h\cos\phi\ \pm\sin\phi .
\]
Each is strictly between \(D_b\) and one: over the arc from the first extreme to the last they change strictly (the outside-ray monotonicity), with endpoints \(D_b\) and one. They differ since \(\sin\phi\ne0\), and \(D_b\) is the largest old nonunit square in this parameter range. Thus these are two further distinct novel labels. In this subcase the five trunk points and the one leaf **already determine all eight distances**. Every additional leaf or nonleaf is generated by two measured trunk-anchor circles, so the entire extension can be tested with at most \(2\binom52\cdot8^2=1,280\) assignments for fixed \((T,\phi)\), before filtering by the six references and mutual distances.

The reductions above leave the five-distinct-deficit sector and specific symmetric witnesses to be excluded. They do not eliminate either sector by counting the shape of the trunk alone.
