# Fully occupied diameter forests and the exterior selected-fan scale (3195)

Normalize the second-largest distance in a finite planar set to one and write D for the diameter. A length is rare if it occurs on at most the number of sites unordered pairs. Retention suppresses only original true leaves strictly intermediate in their diameter fan. It does not delete any site from the full-set geometry or counts. An occupied ordinary jump of a diameter forest is an original intercomponent gap with an actual unit pair of diameter isolates crossing its two facing gaps, as in [1960][ledger].

**Theorem A.** Suppose a planar set has at least 25 sites, at most twelve realized lengths, and at least five edge-bearing diameter components, each with at least two edges. If every original ordinary jump is occupied, then there are two rare lengths. At 25 or 26 sites no palette hypothesis is needed. This does not settle arbitrary disconnected cases.

**Theorem B.** In a diameter forest suppose there is an actual selected fan (an isolate Y unit from two extreme diameter mates L,R of a pivot U) in one component and a retained path on at least eight vertices in a different component. Put M=1/|UY|. Then \(M>64/5\), without a hypothesis on the number of sites, the palette, or richness. In the selected-fan frame with U at the origin, Y on the positive horizontal axis, and L,R on opposite sides of that axis, every diameter edge of the other component has its endpoints at strictly opposite signed ordinates.

## 1. Two facts for the original geometry

In the rolling diameter order use the genuine half-period, including the wrap with interchanged endpoints. Each component is a block; intercomponent jumps and within-fan turns have disjoint interiors. Write \(\rho^2=1-1/D\), \(\psi=\arccos(1/D)\), and \(\tau=\arccos((1+1/D)/2)\), so \(\psi\ge\sqrt2\,\rho\) and \(\tau\ge\rho\). The exchange of the heads of facing opposite edges at each original jump gives angular cost at least \(2\psi\) [3190, §2][atlas]. At an occupied jump the cost is at least \(2\gamma\), where \(\cos\gamma=(3-D^2)/(2D)\). Indeed apply the *local* cut insertion of [2870, §1][cut] to that one jump: choose an actual cut between the two open gaps. In cyclic order its endpoints are inserted between the two facing pairs. The two cut-to-diameter exchanges have both new chords of length at most one and force both inserted angles at least \(\gamma\). The angles add to the original jump angle. This is a per-jump argument, including the wrap; inserting a cut at each true occupied jump charges disjoint original angles, regardless of how many components there are. Since \(\sin(\gamma/2)=\rho\sqrt{D+3}/2\), it gives \(2\gamma\ge4\rho\).

For the selected fan, \(\lvert LR\rvert=x<2-D\) in the presence of an exterior diameter edge by the strict crossed quadrilateral of [3011][outer]. The near unit-circle intersection is forced by the isolate distance bound, giving
\[
Q(D,x)=|UY|=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
In particular \(Q(D,x)<2(D-1)/\sqrt3\), integrating the derivative \(t/\sqrt{t^2-x^2/4}\) on \(1\le t\le D\), because \(x<1\).

## 2. Proof of Theorem A

Suppose failure. The diameter graph is a forest and every nondiameter length is rich [2199][forest]. Let c be the number of original edge-bearing components, and u and i count the original intermediate true leaves and pins. Every component contains at least two edges, and all c original jumps are occupied. They cost at least \(4c\rho\) in the half-turn, whence \(20\rho\le\pi<22/7\). Thus
\[
D-1<121/4779,\qquad D<\sqrt2.
\]
All actual unit cuts are on the original pair of open gaps of some ordinary jump [1960][ledger]. Write g for the number of cut-graph components, so \(g\ge c\); write k for the missing original slots in that ledger. Its exact identity, with \(j_E\) counting double-supported isolates *not* incident to a cut, gives
\[
\mu(1)-n=j_E+c-g-i-u-k.
\]
Strict excess therefore requires \(j_E\ge1\).

Here is why each such original double is a selected fan. The unit lens of the retained active centers has strict interior: the midpoint of the ends of an actual cut has distance strictly less than one from each active center by strict convexity of squared distance. As in [2265, §2][arc], the deleted fan-intermediate disks are strict throughout the retained lens, and every retained disk contributes a positive boundary arc. The latter argument is local, not dependent on one tree: the retained degree is at most two; for a retained center Z choose a retained diameter mate P. If P has only one retained mate, P itself violates only Z's unit disk. If its second mate is R, use \(F=(1-l)P+lR\), \(l=1-1/D\), as in [2265][arc]. Then \(FR=1\), \(FZ>1\), and all other retained disks except Z contain F, since \(1-l+l^2D^2<1\) follows from \(D<\sqrt2\). Move slightly toward strict interior to make every other constraint strict while still violating Z. Joining to interior proves that Z supplies a positive arc. The connected arcs occur in retained cyclic center order, with double supports at exactly consecutive centers [2265][arc], [1867][marks]. In the rolling word, removing intermediate true leaves compresses only consecutive equal one-coordinate steps with the same fixed mate; it never removes an ordinary jump endpoint [1867][marks]. Thus consecutive retained supports either share a pivot as its extremal mates or are the two ends of an original gap at an ordinary jump. At an occupied gap an actual cut strictly separates those two ends, so a noncut double cannot be unit from both: both its unit segments would have to cross the cut [1960][ledger], forcing its two supports to the same side. All ordinary jumps here are occupied. The double supplied by \(j_E\) is therefore an actual selection at a retained fan.

Its displacement q obeys \(0<q<2(D-1)/\sqrt3<2/67\), using the exact integer comparison \((67\cdot121)^2<3\cdot4779^2\). This contradicts the pure radial-cap argument of [3185, §1][frame], [3183, §1][radial]. To check its scope: resize by the actual q, without any eight-path assumption, and use the radial lower scale 33.5. The argument asks for at least 23 sites besides U,Y, valid since \(n\ge25\). If fewer than twelve lengths are realized, pad the first gap with strictly increasing unused values. There are at least four actual lengths because three would allow at most \(2+2\cdot3^2=20\) points by two-center intersections. Padding below or at the gap ending at the third-largest length keeps the actual three largest ranks unchanged and retains the actual minimum. The first quotient remains at most 1.932, all subsequent quotients at most two by [1319][ratio], and the actual third-gap inequality from [2199][forest] still holds. Only the pure radial upper capacity in [3183, §1][radial] is used: every actual signed record remains available in an increased palette, and each actual occupant is still counted at most by the same two-circle capacity and the actual anchor geometry. No multiplicity requirement is placed on an unused length; none of the path predicates or pair-bin quotas is imported. The zero surviving words at floor 33.5 thus contradict the original population.

At 25 or 26 sites there are at least ten diameter pairs. Thirteen lengths would respectively require at least \(10+12\cdot26>300\) or \(10+12\cdot27>325\) unordered pairs in a failure. Thus the above at-most-twelve hypothesis is automatic at these orders. □

## 3. Proof of Theorem B

The six within-path turns of the outside retained eight-path have sum at least \(6\tau\), by the three disjoint adjacent pairs and the adjacent-turn product bound of [3190, §2][atlas]. At least two original component jumps cost another \(4\psi\). The full turn t at the original selected fan lies in a different block from those six turns and is an additional charge. Thus \(t+6\tau+4\psi\le\pi\). Set \(A=7071/5000<\sqrt2\), \(E=539/500\), and \(P=22/7\). The cubic arcsine lower bound gives
\[
6\tau+4\psi\ \ge\ \rho\left[6+4A+(1/4+A/3)\rho^2\right].
\]
At \(w=1-1/E\) the exact test
\[
 w[6+4A+(1/4+A/3)w]^2>P^2
\]
certifies \(D<E\) by monotonicity and the half-turn budget.

Put \(Q_0=5/64\). If \(D\le427/400\), then \(x<1\) and the derivative bound in §1 gives \(q<2(27/400)/\sqrt3<Q_0\). Otherwise, use the original selected full turn bound \(t<P-(6+4A)\rho\), and \(x=2D\sin(t/2)\le Et\). For \(427/400<D\le537/500\), we have \(\rho>1/4\) and \(x<616231/2500000\). For \(537/500<D<E\), we have \(\rho>131/500\) and \(x<29906261/312500000\). In either interval with upper endpoint \(D_{\max}\) and displayed span upper bound \(\bar x\), integrating \(\partial Q/\partial D\) on \(1\le D'\le D\) gives
\[
 q\le (D_{\max}-1)/\sqrt{1-\bar x^2/4}<Q_0.
\]
The last inequality in each row is the exact positive difference \(Q_0^2(1-\bar x^2/4)-(D_{\max}-1)^2\). The rational comparisons for both span bounds are in constants.py. Thus \(M>64/5\) without making the selector a pivot of the long path.

Every diameter edge in the outside component is disjoint from U–L and U–R and crosses both properly, by the strict crossing of disjoint diameter chords [3011][outer]. The two crossings lie at strictly opposite ordinates on the interior of those two spokes. The endpoints of that outside edge thus have strictly opposite ordinate signs. None of this requires the selector to be an internal pivot of the long path. □

**Reproduction.** Run python3 -IB constants.py to verify the rational comparisons. The only inherited finite exclusion is precisely the pure radial precheck pinned above.

[frame]: https://github.com/blakestone-x/math/blob/162d2e61a3bfafa53eee13eb4e0fbe031f0a0827/Erdos-132-convex-lattice/selected-eight-twelve-high-scale-3185/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[ledger]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[outer]: https://github.com/blakestone-x/math/blob/6bf3cebb2dc810cbfaac40ba28cec1d7c208ae9c/Erdos-132-convex-lattice/selected-eight-path-ten-lengths-3011/theorem.md
[atlas]: https://github.com/blakestone-x/math/blob/9515d1b84b313efcd56e7f491539256ba01ba77e/Erdos-132-convex-lattice/selected-eight-15-angular-atlas-3190/theorem.md
[marks]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[arc]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[radial]: https://github.com/blakestone-x/math/blob/a44022c73fd3ffd240feab0c5ee583863b66abed/Erdos-132-convex-lattice/selected-eight-twelve-radial-quotas-3183/theorem.md
