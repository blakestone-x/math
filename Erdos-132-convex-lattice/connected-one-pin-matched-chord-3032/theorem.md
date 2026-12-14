# One pin and a long connected diameter tree: two matched chords and a single break (3032)

Let \(S\) have \(n\) distinct planar sites. A positive length is **rare** if at most \(n\) unordered pairs realize it. Normalize the largest two lengths to \(D>1\) and one. Suppose the diameter graph apart from isolates is one tree. Call its vertices active; an isolate is supported if it has any unit partner, and a pin otherwise. Suppress only strictly intermediate true leaf mates in original diameter fans, obtaining a retained path on \(r\) vertices [1964, §1][1964]. All sites and pairs are still counted.

**Theorem.** If
\[
       r\ge8,\qquad 21\le n\le r+15,\qquad
       S\text{ realizes at most ten lengths}
\]
and there is at most one pin, then two different lengths are rare. In particular this conclusion holds at orders 21 and 22 **without** a palette hypothesis. Arbitrary original leaf decorations and unit pairs between isolates (cuts) are allowed.

This completes the one-pin span range in these orders and roles. It does not cover several pins or unrestricted sets. The proof uses the connected sibling charges of [2962] and the matched-order and projection ideas of [2989], but not the latter's two-component population, exterior jump count or absence of cuts. The two-chord comparison below uses an error of \(4\sqrt2m\) under partner displacement, rather than a general enclosing-body perimeter error.

## 1. Original count and scale

Suppose failure. The original tree makes the diameter rare, so each nondiameter label has at least \(n+1\) pairs. At 21 or 22 points eleven labels would need \(7+10(n+1)>\binom n2\) pairs, justifying the stated qualification.

Write \(m\) for the least positive length, \(\sigma=D-1\), \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Let \(u\) be the number of original suppressed leaves. A selected pivot has a genuine original isolate unit from its two extreme diameter mates. Apply [2962, theorem and §§1–2][2962] and [2946, §§1,2,5][2946] to the original set. There is exactly one pin; there are \(b\ge u+1\) distinct selected pivots. Indeed the original no-cut inequality is \(b\ge u+i\) with \(i=1\) pin, and the original occupied-jump inequality with cuts is stronger. We have
\[
 D>16/15,\quad w/\sqrt2<m<w,\quad m>\sigma,\qquad
 m=q(D,x):=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},
 \qquad D\sigma\le x^2,\quad w<x<2-D .                      \tag{1}
\]
Here \(x\) is the common span of the actual selected pivots; every actual selecting displacement is \(m>1/13\). In [2962, §2][2962] the bound \(x<2-D\) uses a **remote edge of this same tree**: the exchanged diagonals for the selected span and the remote diameter have lengths at most one. None of these transfers needs a cut-free assumption.

In the forward rolling order orient alternate path edges oppositely, so their bearings increase over a half-period. The positive full turns \(t_j\) are the angles between extreme mate rays at the internal pivots, including every original intermediate fan step. Put
\[
  \tau=\arccos((D+1)/(2D)),\qquad \psi=\arccos(1/D).
\]
By [2849, §1][2849],
\[
             \sum t_j+2\psi\le\pi,\qquad t_j t_{j+1}\ge\tau^2 .        \tag{2}
\]
The first follows by exchanging heads at the wrap (two nondiameter chords); the second uses Ptolemy on three successive diameter edges. We will also use these bounds on a chosen path obtained by replacing one or both terminal leaves by other true leaves at the corresponding pivots. Its ends only shorten the extreme turns, so the wrap still holds. Each adjacent product follows afresh on the actual three-edge path: for consecutive spans \(z,z'\), Ptolemy gives \(zz'\ge D(D-1)\) since the two outer diameters cross and the end chord is a nondiameter by acyclicity. With \(z=2D\sin(t/2)\), the angle product follows by concavity of \(\log\sin(e^s/2)\) for \(0<e^s<\pi/3\), or as in [2849]. These are actual edges, not a new normalized configuration.

Any six consecutive turns give \(6\tau+2\psi\le\pi\), hence \(D<1.143\), \(m<.162\), \(D+3m<\sqrt3\). When \(D\ge1.1285\), the selected full turn \(\alpha\) satisfies \(\alpha<.65\): take six consecutive turns including it and pair them disjointly. Its pair spends at least \(\alpha+\tau^2/\alpha\). Since \(\tau>.339\), \(\psi>.4818\), if \(\alpha\ge.65\) the total with the other pairs and wrap exceeds
\[
                  .65+.339^2/.65+4(.339)+2(.4818)>22/7 .
\]
Here \(z+.339^2/z\) increases for \(z\ge.65\). Thus in that upper band \(x=2D\sin(\alpha/2)<.743\).

For use below define
\[
 C=1/m-1/D,\quad L=(1+x/D)/C,\quad U=(2+x/D)/C,\quad
 A=x(1/m-2/D).
\]
The exact scalar checks of §5 give on this domain
\[
\begin{split}
 2+2\sqrt{D^2-1}&>(14+4\sqrt2)m,\\
 J:=2(D-2m)\sin\psi/m-2x/D&>4,\qquad LU<D(D-1),\\
 A\le3\quad&\Longrightarrow\quad A>2,\qquad C D(D-1)/x-x/D>1 .
\end{split}                                                       \tag{3}
\]
Both conclusions on the last line are conditional on \(A\le3\).

## 2. Supported sides and the one available loss

Let \(a=r+u\), and \(B=n-a-1\) be the number of supported isolates. A match means a minimum pair between an active and a supported isolate. These form a matching; each unit support of a matched site is a diameter mate of its active partner [2797, parts 1–2][2797], since the actual tree contains a six-edge path and \(m<w\). In particular a matched site cannot be a cut endpoint. We still count **all** actual cut endpoints in \(B\).

The pin is incident to at most three minimum edges in total. Indeed [2849] permits at most one active neighbor at the minimum. When there is such a neighbor, [2963, §1][2963] permits at most two supported neighbors since \(D<4/3,\ m<w\). Without an active neighbor use the three-supported-neighbor bound of [2249, §2][2249]. The local normal facts in that section also place all supported sites in strict convex position and every supported–supported minimum on a hull side. They use \(D+3m<\sqrt3\): at a supported \(Y\), its outward unit normal \(N=Y-T\) at any actual unit partner \(T\) has \(N\cdot(Y-W)\ge|Y-W|^2/2\) against every other isolate \(W\), even when \(T\) is an isolate.

An active–active minimum joins two true sibling leaves by [2787 A][2787]. It is consecutive in the fan, since the shorter arc chord strictly increases with angle there. At most one true leaf per fan is retained, so at most \(u\) such pairs occur. Already \(n+1\le u+2B+3\) by the matching and the trivial supported edge bound \(B\) (also valid for \(B\le2\)), so \(B\ge r-1\).

Group each nonleaf active separately and the true leaves into runs of consecutive minimum sibling chords in their original fans, including singletons. Let \(d\) count groups with no match. In each run with \(f\) leaves and \(l\) matches there are \(f-1+l\) active-involved minimum pairs excluding the pin. For each successive pair of matched leaves in the run charge one distinct nonminimum supported hull side on their partner interval, as proved in [2962, §3][2962]. This is the original connected argument with all unit disks, even cut-only supports: the partners are on the unit circle at the common mate, the short boundary arc is feasible in all disks, and the all-minimum intermediate chain is excluded there using the ten-length palette. Its inputs \(m=q(D,x)>\sigma,\ w<x<2-D,\ D<7/6,\ m<1/5\) and the original sibling chord bound from [2962, §2][2962] hold here. The arc proof concerns matched leaves and supported sites only; it does not need the pin itself to be absent.

For \(k\) sibling steps between these matched leaves assign that charged side integer cost \(k+1\). Its length is at most \((k+1)m\): the leaf step is \(\delta=2\arcsin(m/(2D))\), and the angular shift of each partner at the common mate has magnitude \(\theta<\delta/2\), \(\sin\theta=xm/(2D)\), by (1) and the cosine rule. The partner interval is shorter than \((k+1)\delta<\pi\) since \(k\delta\le\pi/3\), so its chord is at most \(2(k+1)\sin(\delta/2)\). The disjoint sibling step ranges have sum at most \(u\). Minimum sides cost one. Call the remaining nonminimum sides free breaks and write \(F\) for their number.

After paying its \((l-1)_+\) charges, the run contributes \(f-\mathbf1_{l=0}\) against the initial supported-side budget \(B\). The nonleaf groups each pay at most one, zero if unmatched. Thus
\[
                   n+1\le\mu(m)\le a+B+3-d-F=n+2-d-F,
                   \qquad d+F\le1 .                              \tag{4}
\]

## 3. No break: two surviving diameter chords

If \(F=0\), the supported hull has perimeter at most
\[
                       (B+u)m=(n-r-1)m\le14m.
\]
For each terminal leaf of the retained path, use a matched true leaf in its run if available. Along this chosen \(r\)-path at most one vertex lacks a match, by (4). Within the first eight vertices numbered \(0,\ldots,7\), normally use the diameter edges starting at indices \(0,6\). If either of the first two vertices is unmatched replace index 0 by 2; if either of the last two is unmatched replace index 6 by 4. The two edges are fully matched and separated by at least four turns. Their alternating signed vectors \(v,w'\) thus have angle \(\Delta\) between \(4\tau\) and \(\pi-2\psi\), by (2). Since \(2\tau\ge\psi\) by comparing cosines, \(\Delta\in[2\psi,\pi-2\psi]\).

For two vectors \(s,t\) joining disjoint pairs of four hull vertices, the perimeter is at least \(|s+t|+|s-t|\). If the pairs are the diagonals, the two sums of opposite side lengths bound these two norms by the triangle inequality. If the pairs are opposite sides, orient them around the quadrilateral: one norm is bounded by those sides' own lengths and the other by the two remaining sides. Reversing a vector merely interchanges the norms. The full hull perimeter dominates the inscribed quadrilateral's.

Take \(s,t\) joining the matched partners, oriented as \(v,w'\). The vector errors \(h=s-v,\ k=t-w'\) have norms at most \(2m\), so
\[
 |h+k|+|h-k|\le2\sqrt{|h|^2+|k|^2}\le4\sqrt2m.
\]
The supported perimeter is therefore at least
\[
 2D(\cos(\Delta/2)+\sin(\Delta/2))-4\sqrt2m
 \ \ge\ 2+2\sqrt{D^2-1}-4\sqrt2m>14m
\]
by (3), impossible.

## 4. One break: a weighted matched path

Now \(F=1,\ d=0\). Make the terminal replacements just described, giving \(r\) matched actives in an actual diameter path. At most \(u\) terminals were replaced, since each change uses a distinct omitted leaf. At most that many selected pivots have changed a neighbor. As \(b\ge u+1\), **some actual selected pivot still has both original neighbors**, so a full turn of the chosen path has span \(x\).

### Why the supported landmark order is unchanged

For each chosen active \(X\) with matched partner \(Y_X\), choose a unit support \(T_X\) of \(Y_X\). By [2797] it is an actual diameter mate of \(X\). Hence \(X-T_X\) strictly exposes \(X\) on the active hull, and \(Y_X-T_X\) strictly exposes \(Y_X\) on the supported hull. The bearing shift has magnitude \(\theta<\delta/2\), as in §2. To control the wrap use the full periodic list of oriented active diameters [1964, §1][1964], before discarding any leaves. The two cyclic endpoint indices increase weakly, each transition changing one or both by one. The directions follow their strict angular order: shared-end successive cells use the fan order; disjoint successive diameters have alternating endpoints, with positive oriented determinant in the forward order. Equivalently the directions at a given endpoint lie in its outward normal cone and order there by the other endpoint.

Each shared-end angular step is at least \(\delta\) by the minimum separation on the \(D\)-circle. At a disjoint step neither exchanged chord can be a diameter (its cell would intervene). The sum of the two directed diameters equals the sum with exchanged heads and has norm at most two. Thus \(2D\cos(\phi/2)\le2\) and \(\phi\ge2\psi>\delta\), the last from \(m<w<\sqrt{D^2-1}\). These comparisons concern the periodic list including the origin crossing. Thus the small shifts cannot reorder the chosen directions, and strict exposure implies the marked supported partners occur in the cyclic order of the chosen actives. This is the local order argument of [2989, §4][2989]; unmatched supported sites, including every cut endpoint, are allowed between landmarks.

### Spending intervals

On the chosen path alone follow its successive alternating directed diameters over one half-period, including the last transition to the reverse of the first. There are \(r-2\) shared-end turns and one simultaneous wrap, called the jump. Indeed the half-period on a path with \(r-1\) edges has \(r-1\) transitions and total coordinate increment \(r\), so exactly one changes both coordinates; successive incident edges form the path block [1964]. Both coordinates together traverse each of the \(r\) successive landmark intervals once. The jump angle is at least \(2\psi\) by (2). Exactly one transition contains the free break and is called broken.

Give each interval baseline one, even on the broken transition. The unbroken intervals' combined surplus of side costs over baseline is at most
\[
                    B-r+u=n-1-2r\le14-r\le6.                       \tag{5}
\]
Indeed every interval contains at least one side, and all charged extras total at most \(u\). On an unbroken interval, endpoint separation divided by \(m\) is at most its integer cost.

For clarity, the projection argument [2989, §5][2989] is as follows. At a transition of angle \(\phi\), the difference of the directed diameters projects to \(2D\sin(\phi/2)\) perpendicular to their bearing bisector. At either end the displacement toward its supported partner has size \(m\) and makes angle at most \(\arcsin(x/(2D))\) with the ray to **any** diameter mate, by the unit-disk inequality and (1). Its projection has magnitude at most \(m(\sin(\phi/2)+x/(2D))\) by angle addition. A shared end cancels exactly. Charge two errors per changing coordinate; the resulting projected difference is bounded by the sum of the corresponding partner separations. Therefore:

* An unbroken jump has total cost at least \(2(D-2m)\sin(\phi/2)/m-2x/D\ge J>4\), hence surplus at least three for its two intervals.
* An unbroken home turn with mate span \(z=2D\sin(\phi/2)\) has cost at least \(Cz-x/D\). Two adjacent unbroken turns have surplus at least two together. Indeed if one has no surplus its span is at most \(L\), so its neighbor exceeds \(U\) by Ptolemy and (3), and costs at least three.
* An adjacent unbroken pair containing the preserved span \(x\) has surplus at least **three**. The cost at \(x\) is at least \(A\). If \(A>3\) this alone suffices. Otherwise (3) gives \(A>2\) and the neighbor has cost at least \(C D(D-1)/x-x/D>1\). Their two integral costs sum to at least five.

If the jump is broken, choose six consecutive turns containing the preserved selection and pair them disjointly. They require at least \(3+2+2=7\) surplus. If a home turn is broken, choose six consecutive turns containing it. The remaining left and right pieces have five turns in total, hence supply two disjoint adjacent pairs. Together with the intact jump they require at least \(2+2+3=7\). Both violate (5). This finishes the proof.

## 5. Exact checks

Run `sha256sum -c 3032.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The script checks the rational margins and finite six-turn and eight-vertex choices, not an enumeration of configurations.

For (3) split the two \(D\)-bands at \(1.1285\) into 512 closed bins each. On \([d,e]\), take \(X=2-d\) capped at \(.743\) in the upper band, and \(M\) an upper bound for \(q(e,X)\) by directed square roots with denominator \(10^{11}\). Monotonicity gives \(x\le X,m\le M\). Thus \(C\ge1/M-1/d\); substitute these bounds outward for the perimeter, jump and product tests. For the conditional last line use \(A\le3\) to tighten \(X\) to \(\min(X,3/(1/M-2/d))\), recompute \(M\), and repeat for three passes altogether. Then \(x\ge\sqrt{d(d-1)}\) gives the lower bound for \(A\); use \(X\) in both denominator and subtracted term for the neighbor's lower bound. The comparisons retain all bin endpoints and equality \(x^2=D(D-1)\). The angular guards use the degree-six alternating lower cosine polynomial and \(\pi<22/7\).

[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2249]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2962]: https://github.com/blakestone-x/math/blob/3b3a3c0655ca99f5d10a1cbdeb39533175ba73b2/Erdos-132-convex-lattice/order-free-connected-pin-free-one-pin-2962/theorem.md
[2963]: https://github.com/blakestone-x/math/blob/b5e4de3d6f1fb2986feb7c7f49ea7b35b4e72ebb/Erdos-132-convex-lattice/matched-diameter-perimeter-2963/theorem.md
[2989]: https://github.com/blakestone-x/math/blob/703ae4d835bdbc103a5e93846778f5c16818bf8e/Erdos-132-convex-lattice/n22-cut-free-matched-boundary-one-pin-2989/theorem.md
