# Two selections on a connected seven-path: cuts and all four bare switches (3133)

**Abstract.** A unit cut forces a full set of active switch equalities when only two internal pivots are selected. In the resulting alternating path, at least six of seven active sites must have mixed minimum partners. This determines the larger turn and, in the even-pivot case, forces a further strictly subunit distance. An exact two-variable rank test treats the cut case and the corresponding bare no-cut case together.

Let \(S\) be \(n\) distinct planar sites with greatest two distinct distances \(D>1\) and one. Let \(m\) be the minimum. A realized length is rare if at most \(n\) unordered pairs realize it, and a failure has fewer than two distinct rare lengths. Suppose the diameter graph apart from isolates is one tree. Its active sites are the vertices of this tree. Suppress only the true leaves strictly intermediate in the original diameter fans; the retained path is assumed to be \(P_0,\ldots,P_6\). A cut is an actual unit pair of diameter-isolates. A selection at an original pivot \(U_0\) is an original diameter-isolate unit from two distinct diameter mates of \(U_0\). Assume **exactly two** selected pivots.

**Theorem.** With at most eleven distinct lengths, two rare lengths exist in either case:

1. There is at least one cut, with no restriction on suppressed leaves or the number of cut components.
2. There is no cut, the original tree is the bare path, and \(P_jP_{j+3}=1\) for \(0\le j\le3\).

When \(n\le24\), no palette assumption is needed in either case. This is not a theorem for every uncut two-selector tree. The two remaining no-cut rosters after the reductions below are listed in §1.

## 1. The original unit and minimum ledgers

Suppose there is a failure. Since the diameter graph is a tree apart from isolates, the diameter is rare and every other length has multiplicity at least \(n+1\). If \(n\le24\), twelve or more distinct lengths would need \(6+11(n+1)>\binom n2\) pairs. In general take the stated eleven-length bound. By [1319][1319] each consecutive distance ratio in the **whole original set** is at most two.

An isolate without a unit partner anywhere is a pin. Let \(i\) count pins, \(u\) suppressed true leaves, \(a=7+u\) active sites, and \(N=n-a-i\) supported isolates. A selecting disk covers its whole diameter fan; the two tight mates are its genuine extremes. By [2265, §§1–2][2265] and [2946, §1][2946], a selected pivot \(P_j\) has one selecting site \(Y_j\), unit from \(P_{j-1},P_{j+1}\). These sites are distinct because an isolate has at most two active unit supports. Original counts give \(u+i\le2\), or \(u+i\le1\) with a cut, as follows.

**Cut.** There is a single ordinary jump and it is occupied. Let \(g\ge1\) count components of the cut graph on its incident isolates, \(k\ge0\) the missing switch and outer-arm slots, and \(j_E\) the number of isolates with two active unit partners and no incident cut. The original [1960, identity (1)][1960] reads
\[
                1\le\mu(1)-n=j_E+1-g-i-u-k .
\]
The straight-step defect is \(u\), since a fan of degree \(d\ge2\) contributes \(d-2\) intermediate leaves. As in [2946, §1][2946], every site counted by \(j_E\) occupies a selected internal junction: an ordinary junction's support endpoints lie on opposite sides of the line of an actual cut, whereas both disjoint unit edges to a noncut double would have to cross the cut. Thus \(j_E\le2\) and \(g+i+u+k\le2\).

**No cut.** Let \(e_0\) count active unit pairs and \(J\) count two-support isolates. The four switch candidates and two closing legs, and the two ordinary junctions in addition to the two internal selections, give
\[
  n+1\le\mu(1)=e_0+N+J,\qquad
  e_0\le6,\quad J\le4,\quad e_0+J\ge8+u+i .                         \tag{1}
\]
A switch candidate uses the two original flanking spokes, not automatically a retained three-edge chord after suppression.

**Common minimum.** Put \(\sigma=D-1,\ w=\sqrt{D^2-1/4}-\sqrt3/2\). Since \(i\le2\), both thresholds of [2956][2956] at retained order seven apply to \(m<\sigma\) and \(m=\sigma\), respectively, giving a contradiction in either case. Thus \(m>\sigma\). For either actual selection the displacement \(q=P_jY_j\) is the near intersection at span \(x=P_{j-1}P_{j+1}\in(0,1)\):
\[
             q=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}
                 <w<2\sigma/\sqrt3<\sqrt2m .
\]
The strict bound on \(w\) follows from \(w^2+\sqrt3w=D^2-1\). The short-pair estimates of [2946, §§3–4][2946] prior to any turn-dependent debit give
\[
   \#\{\text{pairs at most }q\}
               \le u+(2(n-a)-3+i)+2a=2n-3+u+i\le2n-1 .
\]
Indeed by [2787, Theorem A][2787] short active pairs join true sibling leaves, and none skips an intermediate leaf since the skipped chord is at least \(\sqrt3m\). The original short isolate graph is straight-line planar (a crossing forces a diagonal at least \(\sqrt2m\)); all supported isolates are exposed by unit disks. For collinear isolates the bound follows from \(n-a\ge2\), provided by the two selectors. At each active site the short mixed directions fit within an arc of width \(2\arcsin(1/(2D))<\pi/3\) about a mate ray, while their mutual cosine is at most \(1-m^2/(2q^2)<3/4\). Thus at most two mixed pairs occur there. These estimates use \(q<w,\ q<\sqrt2m\), not any lower guard on \(q\). If \(q>m\), the two rich lengths alone need \(2n+2\) pairs. Hence both selections have \(q=m\).

**Removing the pin-free cases.** If \(i=0\), a pivot has at most \(1+u\le3\) true leaf mates, since at most one of its retained neighbors is a true leaf. At least one of the two selected pivots is noncentral. The second hypothesis of [2942][2942] therefore gives a rare minimum, impossible. It follows that \(i\ge1\).

With a cut this forces \(i=1,\ u=0,\ g=1,\ k=0\), with all four actual switch candidates marked. They are the literal bare three-edge chords. Without a cut, if \(u=0,\ i=2\), (1) forces \(e_0=6,\ J=4\). This gives the bare path with all three-edge chords and both same-row closing legs unit, both actual ordinary junctions, and a selector at either of the two marked pivots. The local calculation in [3132, §§3 and 5][3132] on these ten sites alone gives at least fifteen distinct lengths. Its [checker][3132verify] uses only those bare active equalities, the two ordinary support pairs and **one** actual selected support pair; additional selectors do not change any interval or rank already measured. Neither its single-selection ledger nor its population argument is used.

Thus in both cases of the theorem we are left with
\[
                u=0,\quad i=1,\quad P_jP_{j+3}=1\ (0\le j\le3).     \tag{2}
\]
For clarity the **uncut** rows not covered by (2) or the preceding exclusions are:
* \(u=0,\ i=1\) with exactly three switch units, both closing legs and both ordinary junctions;
* \(u=1,\ i=1\) with all four original switches, both closing legs and both ordinary junctions.

These follow directly from (1). They are not tested by the alternating bare charts below.

## 2. Six mixed contacts and one forced extra rank

By [2956, §1][2956], \(D<1.194\), hence \(m<w<.219,\ 2m<D,\ D+2m<\sqrt3\). In (2) there are no active minimum pairs by [2787][2787]. There are at most \(N\) minimum pairs between supported isolates, and at most three between the lone pin and those isolates. To recall the local arguments of [2249, §2][2249], choose for each supported isolate \(Z\) an actual unit partner \(R_Z\). The unit normal \(n_Z=Z-R_Z\) strictly exposes \(Z\) among isolates, with \(n_Z\cdot(Z-W)\ge |Z-W|^2/2\) for any other isolate \(W\). Two supported sites at distance at most \(2m\) have normal chord at most \(D+2m<\sqrt3\). A supported minimum chord skipping vertices on both sides would force over \(120^\circ\) on each intervening normal arc, since the angle at a skipped vertex is at most \(60^\circ\). Thus these chords are hull sides (the case of at most two sites is immediate). The normals of supported contacts of a single pin lie in one arc shorter than \(120^\circ\), since every pair's smaller angle is below \(120^\circ\). Four or more such contacts would require traversing two full direction cells between their extreme normals: contact rays have separations at least \(60^\circ\), and each normal strictly prefers its own ray over the others. The two full cells, bounded by adjacent gap bisectors, have total width at least \(120^\circ\), impossible. This uses the local tests only, not the order-specific conclusion of [2249].

Write \(r\) for the number of active–isolate minimum pairs. Since \(N=n-8\), we get
\[
                  n+1\le\mu(m)\le N+3+r,\qquad r\ge6 .
\]
By [2809][2809] these minimum pairs form a matching on the bare path, **including the pin**: the only possible shared isolate when \(m<w,\ 2m<D\) would require two true leaves whose mates are adjacent, impossible here.

Write the five actual turns of the alternating diameter vectors in order. Each is in \((0,\pi/3)\), and the vectors turn in one sense. The marked pivots have the same turn \(t\) by strict monotonicity of the near displacement in the mate span. For a mixed minimum from \(P_j\), the direction towards its partner must be within \(t/2\) of **each** mate ray: the cosine bound from the mate's unit disk is \((D^2+m^2-1)/(2Dm)=\cos(t/2)\). Thus at an internal pivot with a mixed contact its turn is at most \(t\). Equality forces the bisector, with both mate distances exactly one, so this is an actual selection, not a pin contact. Every unselected internal contact therefore has turn strictly smaller than \(t\).

All four three-edge chords are unit. The three-edge square is
\[
    D^2\{1-8\sin(\alpha/2)\sin(\gamma/2)\cos((\alpha+\gamma)/2)\}
\]
for adjacent turns \(\alpha,\gamma\), strictly decreasing in either variable here. Thus the turns alternate. Equality of all five would leave at most two internal and two terminal mixed contacts. More generally among the three unselected internal pivots at least two have contacts, since there are at least six matched actives. Consequently the two selections must be on one parity of the alternating word, with the larger turn \(t\); denote the smaller turn by \(s\).

* Odd selected parity: the pair is \(1,3\), \(3,5\), or \(1,5\).
* Even selected parity: the pair is \(2,4\). At least two of \(P_1,P_3,P_5\) have mixed minimum partners. They are distinct by the matching; at most one can be the lone pin. Thus at least one is supported. It cannot be either counted selector, already matched at its own pivot. By [2797, part 1][2797] its unit partner is a diameter mate of its active endpoint, hence one of the two actual neighboring path sites. It is not unit from both, since \(s<t\). Its distance to the **other** mate is strictly below one. We measure this value, \(G\) in squared diameter units below, without assuming it is distinct from all existing subunit lengths.

## 3. The measured two-variable charts

Use squared distances divided by \(D^2\), so the diameter gives 1 and the original unit gives \(U=1/D^2\). Put
\[
 T=\tan(t/2),\quad W=\tan(s/2),\quad \theta=(t+s)/2,\quad
 p=1+T^2,\quad r_0=1+W^2,\quad g=p r_0.
\]
We have \(0<W<T<1/\sqrt3\). The three-edge formula and half-angle identities give
\[
 e=1-U=\frac{8TW(1-TW)}g,\qquad
 C=4\cos^2\theta=\frac{4(1-TW)^2}g .
\]
The scaled squared spans of turns \(t,s\) are \(X=4T^2/p,\ Y=4W^2/r_0\), respectively, with \(X>Y\). As in [2265, §3][2265], the two parity rows rotate through \(2\theta\) in each two-step advance; about their common center they have angular positions given by \((-1)^j e^{ij\theta}\), up to rotation and reflection, with one radius per parity. This uses only the four three-edge equalities: the rotation advances every displacement by two steps, and the positive-sign alternative for the odd row would make the three-edge chord longer than the diameter. The radius of the selected parity in diameter units is
\[
                   R=\frac{\sin(s/2)}{\sin\theta}
                    =\frac{W\sqrt p}{T+W},
\]
because its two-step chord spans a smaller turn. The other radius is \(R'=\sin(t/2)/\sin\theta\). Hence the remaining active entries include
\[
 X_4=CX,\quad Y_4=CY,\quad
 A_5=U-e(C-2),\qquad
 A_6=(C-1)^2
 \begin{cases}
 X &\text{odd selection},\\
 Y &\text{even selection}.
 \end{cases}                                                        \tag{3}
\]
Here \(X_4,Y_4\) use lags four, \(A_5,A_6\) lags five and six. For \(A_5\), the squared difference from the lag-three value is \(2RR'(\cos5\theta-\cos3\theta)\), whereas \(e=2RR'(\cos\theta-\cos3\theta)\). For lag six use \(\sin3\theta/\sin\theta=4\cos^2\theta-1\) on the even row, which starts at \(P_0\).

Set \(\delta=m/D,\ d=\delta^2,\ B=1+\sqrt{1-ep}\). From the selecting intersection,
\[
          \delta=\frac{e\sqrt p}{B},\quad
          d=\frac{e^2p}{B^2},\qquad
          \lambda=1-\frac{\delta}{R}
                 =1-\frac{8T(T+W)(1-TW)}{gB}.                       \tag{4}
\]
Indeed \(\delta=\cos(t/2)-\sqrt{U-\sin^2(t/2)}\). A selecting site is obtained by multiplying its pivot vector about the common center by \(\lambda\), since the mate midpoint is on the opposite radius. The mixed squared distance from such a site to a same-row path site is \(d+\lambda A\) for original squared chord \(A\). For an opposite-row site the difference from the mixed lag-one square \(U\) is \(\lambda\) times the difference of the path square from 1. Thus
\[
 C_2=d+\lambda Y,\qquad C_4=d+\lambda Y_4,\qquad C_3=U-\lambda e .
\]
At least one selected index has room for lag four, and lag three and lag two also occur. Since \(C_3\le U\), we have \(\lambda\ge0\); equality would make the two selecting sites coincide, so \(\lambda>0\). For odd selections at least one index is 1 or 5, supplying \(C_5=U-\lambda(1-A_5)\). The selector–selector square is \(Z=\lambda^2Y\) for lag two and \(\lambda^2Y_4\) for lag four.

In the even case, use the additional supported partner from §2. The minimum ray makes angle \(t/2\) with its actual supporting mate ray. Since it must lie in both cones, it turns toward the other mate ray, making unsigned angle \(|t/2-s|\) there. Thus the further measured square is
\[
    G=1+d-2\delta\cos(t/2-s)
     =U-\frac{4e W(T-W)}{r_0B}<U.                                   \tag{5}
\]
This is the same value whichever of the two mates supplies the unit support. The strict inequality is used even for interval boxes in which the enclosures of \(G,U\) overlap. No other new-rank assumption is made.

## 4. Exact rank test

The [verifier](verify.py) uses all the following actual entries in each row:
\[
  1,\ U,\ X,\ Y,\ X_4,\ Y_4,\ A_5,\ A_6,\ d,\ C_2,\ C_3,\ C_4,\ Z,
          \qquad C_5\text{ (odd) or }G\text{ (even)} .
\]
Apart from the diameter they are in \([d,U]\). The checker uses \(U\ge1/2\), immediate from \(D<1.194\), and intersects their enclosures with the outward bounds of this range. Empty ranges, nonpositive squared distances, a strictly negative upper radicand in (4), and nonpositive upper \(\lambda\) are impossible. The square root clips a negative lower endpoint to zero.

For each pair of entries \(j,k\) with lower bound \(l_j\) strictly above upper bound \(h_k\), the original rank of \(j\) exceeds that of \(k\) by at least the least integer \(v\ge1\) such that \(4^v h_k\ge l_j\). This is the squared ratio bound of §1. The same rule applies unconditionally for \(X>Y,\ X_4>Y_4\) and, when present, \(U>G\). Starting ranks at one and repeatedly raising the lower bound for \(j\) to the bound for \(k\) plus \(v\) preserves valid rank lower bounds by induction. A bound of twelve rejects the entire box. No conclusion is drawn from failure to reach twelve in a bounded number of passes.

The starting square contains \([0,3/5]^2\) and thus every permitted pair. The grid unit is \(2^{-44}\). All calculations use integer endpoints, products with all four endpoint pairs, division via outward reciprocals of positive intervals, and integer square root with one upper unit added. On the diagonal test \(W<T\), the enclosing box is restricted only by lowering the upper \(W\) to at most the upper \(T\) and raising the lower \(T\) to at least the lower \(W\), rejecting if \(\inf W\ge\sup T\). The remaining scalar formulas have no division by an angle coordinate, including at zero. A live box bisects its longer original side (first on ties) at the floor midpoint, retaining both closed children. Work, depth or precision exhaustion raises an error.

| Selected pivots | Extra entry | Nodes | Maximum depth | Unresolved |
|---|---|---:|---:|---:|
| \(2,4\) | \(G\) | 1,939 | 21 | 0 |
| \(1,3\) or \(3,5\) | \(C_5\) | 1,049 | 18 | 0 |
| \(1,5\) | \(C_5\) | 1,069 | 18 | 0 |

This closes (2) in either original ledger and proves the theorem. \(\square\)

**Reproduction.** Run `python3 -IB verify.py | cmp - replay.txt` using the standard library. The [replay](replay.txt) gives terminal counts per parity and separation. The [antecedents](antecedents.tsv) include the separately replayable saturated-path calculation.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2942]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/original-pinfree-retained-seven-2942/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2956]: https://github.com/blakestone-x/math/blob/0a953cb285ab3647033e753c3e7b9f6d476abc9c/Erdos-132-convex-lattice/connected-half-path-pin-threshold-2956/theorem.md
[3132]: https://github.com/blakestone-x/math/blob/c20cfbcc064bccdd1435dbf530fb44ca61c6793b/Erdos-132-convex-lattice/connected-seven-single-selected-pivot-3132/theorem.md
[3132verify]: https://github.com/blakestone-x/math/blob/c20cfbcc064bccdd1435dbf530fb44ca61c6793b/Erdos-132-convex-lattice/connected-seven-single-selected-pivot-3132/verify.py
