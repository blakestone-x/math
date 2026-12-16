# One missing occupied arm with pins and arbitrary missing vacant legs

**Theorem.** In the original weak-minimum upper band of [3295][arm], at \(n=25,26\), let the original diameter forest have \(h\ge4\) nontrivial components and a true retained path of order \(R\ge8\). There are no hidden leaves, every original switch is marked, and exactly one occupied arm is missing. Assume at least one original pin. Then two original distances are rare, permitting arbitrary genuine missing vacant crossed legs. The regimes with no pins and simultaneous missing vacant legs, other switch defects, or unrestricted Erdős #132 are not asserted.

Use [3316][pins] when no vacant leg is missing. Assume a failure with \(i,b\ge1\) actual pins and missing vacant legs. Normalize the three greatest attained original lengths \(D>1>d\), and put \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). The range is \(p-2\sigma^2\le\delta<p\), with minimum \(\min_{P\ne Q}PQ\ge\sqrt{D^2-1/4}-\sqrt3/2\). As in [3295][arm]/[3297][legs], \(D<26/25\), hence \(p<51/625,\ d^2>574/625\), and there are no selected seams. There is at most one actual ordinary double per vacancy; empty vacancies are allowed.

## A singleton strip does not spend the missing-arm surcharge

If the jump with the one missing arm is nonsingleton, the strip upper bound of [3295][arm] is \(c-q+q_2+1\le c\), since \(q_2\le q-1\). We show the same total bound \(c\) if the deficient jump is singleton. In that closed singleton strip the only three possible \(d\)-pairs are the two original crossed active legs and the missing arm: the other six across the two three-point lists are two diameters, three actual filled arms and the actual cut itself (unit). We show that the three possible pairs cannot all equal \(d\). This conclusion does not depend on any marks at a different jump.

Suppose all three equal \(d\). Name the active cyclic order \(W,N,R',S'\), with actual diameters \(WR'=NS'=D\). The two crossed legs both equal \(d\); put \(WN=z,\ R'S'=w\). These sides give the centered trapezoid \(W=(-z/2,0),N=(z/2,0),R'=(w/2,H),S'=(-w/2,H)\), \(zw=p+\delta\) and \(H^2=d^2-(w-z)^2/4\), by the same squared-length subtraction as in [3302][eight]. Both ordinary sides are at most one. Relabel shores and ends so that \(G\) on the \(WN\)-shore has its two unit arms, while the opposite cut end \(L\) has \(WL=1,\ NL=d\). Then \(G=(0,H-A)\) where \(A=\sqrt{1-w^2/4}\): this is the inward, \(WN\)-side intersection of the \(R',S'\)-unit circles. Put \(u=A-H\). Since \(w\le1\) and \(zw=p+\delta\), \(z>p\); \(p-\delta\le2\sigma^2\) gives \(z^2>2(p-\delta)\). Therefore
\[
  u(A+H)=\frac{z^2}{4}-\frac{p-\delta}{2}=K>0 .
\]
We have \(H>4/5\), since \(H^2\ge d^2-1/4>574/625-1/4>16/25\); also \(A>4/5\). The coordinates \(WL=1,\ NL=d\) give \(L=(\delta/(2z),y)\) and \(y^2=1-(z+\delta/z)^2/4\) (the upper half-plane holds because \(L\) is on the other shore, though only \(y\le1\) is needed). By \(zw=p+\delta\),
\[
 GL^2=1-z^2/4-\delta/2+u(2y+u),\qquad
 y^2-H^2=\frac{p(p+2\delta)}{4z^2}-\frac p2 .
\]
If \(y\le H\), then \(u(2y+u)\le u(2H+u)=K<z^2/4+\delta/2\). If \(y>H\), the second identity gives \(z^2<(p+2\delta)/2<3p/2\), and then
\[
 u(2y+u)-K=\frac{2K(y-H)}{A+H}<
 \frac{K}{4}<\frac{3p}{32}<\frac p2 .
\]
In both cases \(u(2y+u)<K+p/2=z^2/4+\delta/2\). Thus \(GL<1\), contradicting the actual unit cut. At most two \(d\)-pairs occur in this deficient singleton. The unaffected strips have their existing \(c_J-1+\mathbf1_{\rm singleton}\) bounds, so the total is at most \(c\).

## Original outside costs, support graph, and populations

Write \(q,g,c\) for occupied jumps, cut components and cut endpoints, \(B,t=h-B-1\) for bare and other nonbare components, \(f,j,e\) for empty vacancies, actual ordinary doubles and actual singles. \(A,C,F=E\sqcup I\) are original actives, cut endpoints, supported-plus-pin outside sites. Use [3297][legs]'s original vacancy transfer and [3295][arm]'s original arm transfer locally, not their global hypotheses with different flags. Distinct defect charges stay in their own interfaces. Specifically, the actual augmented scan passes the same true units. The missing vacant legs affect only their own direct pairs within the vacant lists, at most \(b\), and a complementary vacant mixed \(XYZ\) leg is bounded by [3297][legs]'s metric Ptolemy substitute, not a fictitious mark. Both genuinely passed units remain marked. In an occupied mixed \(XYZ\) passage the other arm, actual first cut and actual marked turn are the only witnesses used; [3295][arm] pays a separate \(\chi\in\{0,1\}\) exceptional pair only where its own complementary arm is the sole missing occupied arm. The standard exterior columns have the same actual-source predicates, unchanged true strictly interior switches, and no additional fallbacks; the actual slot capacity in [3295][arm]/[3297][legs] thus gives at most \(a-\Lambda+k\) standard exterior pairs, with \(k\le e,\ \Lambda\ge R-4\). The only columns with singles are actual star pivots or the damaged terminal centers of the two types. Each genuine missing vacant leg has its two known possible damage centers as in 3297, and the missing arm one as in 3295. Neither equality in an absent mark nor a global theorem on a reduced site set is invoked. By [3291][fullpins] every pin costs at most two pairs jointly into \(A\cup C\).

Apply the local pin placement and supported-forest arguments of [3316][pins]. Their actual occupied two-arm obstruction uses no missing-vacancy assumption at other jumps. At a vacancy use [3314][mixed]'s original placement: an outside supported target needs both genuine crossed legs missing; when filled only the actual opposite double is possible. The \(E\) graph remains a forest on the true original supported sites: an empty vacancy has at most its one actual bridge; at occupied jumps two missing distinct arms would be required for a different-component bridge, so none arises from the sole defective arm. Actual valid same-component nominations, true double shortcuts and the long-path open host are unchanged. This transfers the local analysis, not the global all-vacant-legs-marked claim. Write \(L\) for a nonnegative savings below the \(s=|F|\) internal count. The strip bound just proved yields
\[
 \mu(d)-n\le k+b+2i+\chi-\Lambda-L. \tag{1}
\]

The original unit ledger is \(1\le B-f-(g-q)-b-i-1\), and \(j=h-q-f\). Thus \(B\ge b+i+2,\ f\le h-t-b-i-3,\ q\ge1\). With \(a\ge R+2(h-1)+t,\ c\ge2q\),
\[
 n=a+c+j+e+i\ge R+2h+2t+b+2i+1+q+e
       \ge R+3b+4i+7+4t+q+e. \tag{2}
\]
Since \(n\le26\), we must have \(i=1,\ b\in\{1,2\}\).

For \(b=2\), (2) forces \(n=26,\ R=8,\ q=1,\ t=e=0,\ h=6,\ B=5,\ c=2,\ f=0\), so \(j=5\). At most one vacancy has both marks missing, and it is filled, so the sole pin has at most one supported target. The nonempty supported forest plus that one pair saves \(L\ge1\). Then (1) is at most \(0+2+2+1-4-1=0\).

For \(b=1\), the pin has no supported target and \(L\ge1\) even when \(E\) is empty; with \(E\ne\varnothing\) the supported forest gives \(L\ge2\). If \(E=\varnothing\), \(k=0\) and (1) closes. Otherwise (2) gives \(t=0,e\le3\), so (1) reduces to at most \(k+\chi-3\). Only \(k=3,\chi=1\) can be positive. Equality in the size constraints forces \(n=26,R=8,h=5,B=4,q=1,c=2,f=0\), and \(e=3\). With three distinct full columns, each contains exactly one actual single. The available damage centers are exactly the two possible vacant-leg damage centers and the one arm damage center, as \(t=0\) and no star is possible. Any overlap reduces their count and already gives the required rebate. Thus the arm-damaged column must be full with one single.

## The last long pivot cannot be full

The actual exceptional mixed word paid by \(\chi\), up to reflection and transpose, is \((P,U),(Q,U),(Q,V),(E_0,F_0)\) from [3295][arm]. The absent arm is \(VE_0\); \(Q\) is precisely the arm-damaged column. It is a nonstar terminal pivot of the long \(P_8\): \(V\) is terminal and \(U\) has both actual diameter mates \(P,Q\). Its original other flank is its inward neighbor on the same row, with an intact switch unit to the true mate \(V\). The ordinary flank of \(Q\) is \(E_0\), the first same-row cut endpoint. The actual \(QF_0=1\) is the crossed arm, not a flank. The absence of \(VE_0\) implies \(VE_0\le d\), because \(E_0\) is diameter-isolated. Therefore a full unique \(Q\)-single meets the exact [3300][nine] same-row narrow-flank bound \(z_{\rm in}<6p/5\): its original inside angles and two ray cosines use only the damaged mate distance \(\le d\), true marked mate distance \(1\) on the inward flank, and actual single flank distances \(d\). The damaged neighbor being a cut site does not change those cosine comparisons. The alternating-gap length test of [3300][nine], applied to the original \(P_8\) with its two four-vertex rows as in [3302][eight], forbids that narrow inward chord. Hence \(Q\) is not full with one single and the last positive allowance is impossible.

Thus \(\mu(d)\le n\), and the original diameter forest also makes \(D\) rare.

[arm]: https://github.com/blakestone-x/math/blob/e4671b9d047539ac043439ebb384dd815d5b528c/Erdos-132-convex-lattice/upper-middle-one-missing-occupied-arm-3295/theorem.md
[pins]: https://github.com/blakestone-x/math/blob/17ae30e4d19efffc674c670db298780c34858dce/Erdos-132-convex-lattice/upper-one-occupied-arm-with-pins-3316/theorem.md
[legs]: https://github.com/blakestone-x/math/blob/d263eb833810a0e4854989ad37f4347cc06fc3b2/Erdos-132-convex-lattice/upper-middle-missing-vacant-legs-3297/theorem.md
[eight]: https://github.com/blakestone-x/math/blob/54cd44d8f433892b872dc08e79aa7bb980241726/Erdos-132-convex-lattice/final-upper-vacant-leg-family-3302/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/b87a42ebd57f64957a04a311a697cf009227e466/Erdos-132-convex-lattice/upper-mixed-order-eight-closure-3314/theorem.md
[fullpins]: https://github.com/blakestone-x/math/blob/b3b3fa494240c942db63b8c51f4299213f12e99b/Erdos-132-convex-lattice/fully-marked-pins-upper-rebate-3291/theorem.md
[nine]: https://github.com/blakestone-x/math/blob/34dd0a146af4af22435fc2772191372e7086a277/Erdos-132-convex-lattice/order-nine-upper-vacant-legs-3300/theorem.md
