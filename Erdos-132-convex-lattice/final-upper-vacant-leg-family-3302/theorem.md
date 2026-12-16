# Completion of the original upper missing-vacant-leg family

**Theorem.** At \(n=25,26\), let \(D>1>d\) be the three largest distances; set \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). Assume original minimum at least \(\sqrt{D^2-1/4}-\sqrt3/2\), original diameter forest with \(h\ge4\) nontrivial components and a retained path of order \(R\ge8\), and \(p-2\sigma^2\le\delta<p\). If all true original switches and occupied arms are present, no pins or hidden leaves occur, and the only possible missing marks are genuine vacant crossed legs, then two distances occur on at most \(n\) original pairs each, for either actual cut status and any number of missing legs. This finishes the specifically stated upper vacant-leg family of 3297–3301. It does **not** cover absent switches or occupied arms in general, pin/hidden configurations, shorter paths, or unrestricted Erdős #132.

## Saturation, charge identity, and chart notation

It remains by 3301 only \(h=5,R=8,b=3\), where \(b\) counts missing vacant legs. The exact 3297 original ledger forces \(B=4,\ g=q,\ f=0\), so there are four true bare components plus the actual \(P_8\); every vacancy has one actual ordinary double. Here \(q\) is the number of occupied jumps, \(g\) counts cut components, \(f\) counts empty vacancies, \(c\ge2q\) is the actual cut population and \(q_2\) is the number of occupied jumps with both cut lists singletons. The exact number of true singles is \(e=n-21-(c-q)\). There are no other single centers than those damaged by a missing leg. The four true strict interior columns are idle by 3297. If \(c>2q\), then \(q\ge1,\ e\le3,\ q-q_2\ge1\); the 3298 forest rebate and \(k\le e\), with \(k\) counting extra exterior columns, close that case. The forest is nonempty because a real vacant leg exists and all vacancies are filled. Hence \(c=2q,\ q_2=q,\ e=n-21-q\), and only \(k\ge3\) is relevant. The possible \((n,q)\) are \((25,0),(25,1),(26,0),(26,1),(26,2)\).

A column counted in \(k\) has an actual single, and both original flank slots are charged by genuine singles (not necessarily the same single), by original exterior compatibility in 3297. Call such a column **full**. If a full center has exactly one single, that single pays both flanks. The 3300 short marked-flank test, long-pivot exclusion (valid on the four-vertex rows of \(P_8\)), and fully marked narrow-shore-to-long-double contact test apply to these unique singles. For an actual center with two or more singles, only its original preceding/following extremes can use a possibly bad bracket in the corresponding direction (3299); any middle site has no internal \(F\)-edge. As in 3301, an unrepresented terminal pivot or bare endpoint with only vacant incident jumps and no selected double at it is a separate idle exterior base.

Let \(j_{\rm dir}\) count saved *vacant direct* missing-leg allowances (one each for the disjoint jumps proved below), \(j_{\rm occ}\) count saved *occupied strip* allowances, and \(I\) count these extra idle exterior bases. For the original \(F\) forest with \(c_F\) components the disjoint 3297 counts give
\[
 \mu(d)-n\le k-4+b-I-j_{\rm dir}-j_{\rm occ}-c_F .
\]
All savings below either remove one disjoint allowance here or remove an impossible candidate edge of \(F\).

## A singly missing vacant leg: an opposite full center saves its direct pair

Use actual terminal cyclic order \(W,N,R,S\). The original diameters are \(WR=NS=D\), and suppose \(NR\) is the only missing crossed leg and actually equals \(d\), with \(WS=1\). Assume the opposite shore \(R,S\) has the actual selected ordinary double \(J\), and the corresponding damaged center \(W\) is full. Thus some true \(W\)-single \(X\) pays the flank \(XN=d\). We show \(XJ>d\), a contradiction within \(F\). Reflections and reversal give the other side/center choices.

Take \(W=(0,0)\), \(N=(z,0)\), \(z\le d\), and let \(w=RS\le d\). The \(R,S,X\) heights are positive (strict cyclic quadrilateral and true inside support wedge). Ptolemy gives \(zw\ge D^2-d>p\), so \(z>p\). From \(WR=D,NR=d,WS=1,NS=D,WX=1,XN=d\) the abscissas are
\[
 R_x=\frac{z^2+p+\delta}{2z},\qquad S_x=\frac{z^2-p}{2z},\qquad X_x=\frac{z^2+\delta}{2z}.
\]
Let \(\lambda=(p+\delta)/(2p+\delta)<2/3\), and \(Z=\lambda R+(1-\lambda)S\). Then \(Z_x=X_x\); write \(X_y=y\). We have \(y>4/5\): \(a(z)=(z+\delta/z)/2<3/5\) by endpoint convexity on \([p,d]\) using \(p<51/625\). Also \(|S_x|\le1/2\), hence \(S_y>4/5\) and \(Z_y>4/15\). Therefore \(y+Z_y>16/15\), and \(J_y\ge S_y-1>-1/5\).

Because \(JR=JS=1\), \(|R|=D\), \(|S|=|X|=1\), exact expansion gives
\[
 |X-J|^2-d^2=\delta-\lambda p-2(y-Z_y)J_y,\qquad
 Z_y^2-y^2=\lambda p-\lambda(1-\lambda)w^2.
\]
The first two terms satisfy \(\delta-\lambda p> (49/51-2/3)p=5p/17\). If the product is not positive there is nothing to bound. If \(y<Z_y\) and \(J_y<0\), the subtracted term is less than \(2(2/3)p(1/5)/(16/15)=p/4\). If \(y>Z_y\) and \(J_y>0\), then \(w^2>p\) and \(y-Z_y<w^2/(4(16/15))\). Along the \(S\) unit circle, the projections of \(W-S,J-S\) on the unit ray \(S\to R\) are respectively \((w^2-p)/(2w),w/2\), both in \([0,1/2]\). They are on the same inward branch of this circle relative to line \(SR\) (the original inward ordinary junction of the convex quadrilateral). Hence their central angle is at most \((2/\sqrt3)\,p/(2w)\), using the arcsine derivative on that interval. The chord \(|WJ|\) is at most that angle, so \(J_y\le p/(\sqrt3 w)\). The subtracted term is less than \(15p/(32\sqrt3)<9p/32\) using \(w\le1\) and \(\sqrt3>5/3\). All cases leave strictly positive squared difference. The direct missing leg cannot pay when this full opposite center exists.

## A doubly missing vacancy: two further ways to save one direct allowance

Suppose the two missing crossed legs are both actually \(d\). Use the symmetric trapezoid from 3301, with \(zw=p+\delta\), crossed lengths \(d\), and actual diagonals \(D\). The square-root comparison in 3301 used only *one* flank-paying single per shore, with opposite horizontal signs. For the active centers these signs correspond to the two endpoints of a matched actual terminal diameter (the endpoints of the true diagonals have opposite horizontal coordinates, and their singles reverse those signs). Thus if either such terminal diameter has both ends full, the two actual singles from those ends exceed \(d\), regardless of the other two centers. This is the very same inequality with just its used two sites.

It also suffices that a full center is on the **unselected** shore. Let it be the left endpoint of span \(z\), without assuming \(z\le w\). Put that shore at \(y=0\) with endpoints \((\pm z/2,0)\), the selected shore at height \(s=\sqrt{d^2-(w-z)^2/4}\). The selected double is \(J=(0,H)\), where \(t=\sqrt{1-w^2/4}\) and \(H=s-t\); its inward branch may actually lie below the unselected shore. Its flank-paying single \(X=(\delta/(2z),y)\) has \(y=\sqrt{1-((z+\delta/z)/2)^2}\). Put \(u=p-\delta\). Since \(zw=p+\delta\), \(z>p\), \(z^2>p^2>2u\), so \(H(s+t)=u/2-z^2/4<0\). As before \(s,t>4/5\). Also \(y>4/5\): use convexity of \(z+\delta/z\) on \([(p+\delta)/d,d]\), whose lower endpoint value is \((p+\delta)/d+\delta d/(p+\delta)<6/5\) (use \(p<51/625,\ d>4/5\)), and whose upper endpoint value is \(1/d<6/5\) (indeed \(d^2>574/625\)). Direct substitution gives
\[
 |X-J|^2-d^2=(2\delta-p)/2+2H(s-y),\qquad
 s^2-y^2=p/2-p(p+2\delta)/(4z^2).
\]
We have \(|H|<5/32\) and \(s-y<5p/16\) whenever \(s-y>0\). The possibly negative term therefore has magnitude less than \(25p/256\), whereas \((2\delta-p)/2>p/6\). This again exceeds \(d\), so both direct legs cannot pay. Count at most one saved vacant allowance per such doubly missing jump.

## Occupied singleton: a saturated bare single saves one of the two strip allowances

Consider a full bare center with just one true single, damaged at one of its two incident jumps. Suppose its other (marked) flank is at an occupied singleton jump, so that flank is the actual adjacent cut site with the true mate arm at one. If both crossed active legs of this occupied jump are at \(d\), its four active endpoints again form the centered trapezoid with ordinary spans \(z,w\), \(zw=p+\delta\), short or long as either. The two actual cut sites, having all four arms, are the two inward unit junctions of its opposite ordinary shores. In the original convex order these inward branches have coordinates \((0,\sqrt{1-z^2/4})\) and \((0,s-\sqrt{1-w^2/4})\) with \(s=\sqrt{d^2-(w-z)^2/4}\). Their actual mutual distance is one. Write \(A=\sqrt{1-z^2/4},\ B'=\sqrt{1-w^2/4}\). Since \(A+B'-s>0\), this gives \(s=A+B'-1\). Squaring and using \(zw=p+\delta\) yields
\[
 u=p-\delta=4(1-A)(1-B')=(p+\delta)^2/[4(1+A)(1+B')]\ge (p+\delta)^2/16\ge\sigma^2 .
\]
The marked cut flank span \(\rho\) from the bare endpoint to its nearby cut site is at least half its ordinary shore, hence \(\rho\ge(p+\delta)/(2d)\ge2\sigma/d\) and \(\delta/\rho\le d\). The 3300 angular comparison applies to the marked actual cut flank with its true mate unit, even though this span is not an ordinary side. It requires \(\rho<6p/5<1/10\) and the opposing damaged-side angle loss exceeds \(\sigma/2\). But the compensating marked cosine rise is at most
\[
 [\sigma(\rho^2+p)-D u]/(2D\rho)\le(\sigma^2+\sigma\rho^2)/(2D\rho)
 < \sigma(1+6\sigma)/4 .
\]
The last step uses \(\rho^2<(6p/5)^2<6\sigma^2\). Since \(a(\rho)<(1/10+d)/2<3/5\), any positive compensating angle is less than \(5\sigma(1+6\sigma)/16<\sigma/2\). Contradiction. Therefore the occupied strip cannot pay two: among its two opposed closed lists of three sites, the other seven pairs are the two actual diameters and the cut plus four actual arms, so its only candidate \(d\)-pairs were these two crossed active legs. Count one strip rebate per such occupied jump, regardless of how many witnesses it has. This is disjoint from every vacant direct rebate.

## Exhaustive remaining integer chart

Label the \(P_8\) by \(0,\ldots,7\), the four bare edges thereafter, and use the actual alternating two-row order with a row exchange at the final jump, as in 3299. Enumerate the occupied jumps, the three original missing vacant flags, all original single counts at their distinct damaged centers, all proposed full-center subsets of size \(k\), and the actual selected ordinary shore at each vacancy. A full center requires an actual single; a uniquely occupied full long terminal pivot is excluded by 3300. Apply 3300's other marked-side magnitude and short-side contact tests only when there is exactly one saturated bare single. Calculate all the independent idle, vacant direct, and occupied strip rebates above. At an occupied jump both filled actual arms still give good brackets for supported contacts. At a vacant jump its selected ordinary double gives a good bracket. In the relaxed \(F\) graph use both necessary nominations from 3298 (an ordinary bracket or double requires an actual support on the opposite shore, and a seam bracket needs its true pivot). Use only the preceding/following bracket where the other true extremal single clips that direction, as in 3299. These tests and the 3300 short-single/long-double exclusion only delete impossible original edges.

If \(c_*\) is the number of components of this relaxed graph, then \(c_F\ge c_*\). The exact checker shows that every chart has total allowance at most \(c_*\) after the separate rebates, so the original upper bound is nonpositive. The five original rows leave \(110,4,714,84,0\) charts after the initial allowance tests and zero positive rows after components are counted. This is an integer graph exhaustion (no floating-point feasibility claims, no identification of nominal and actual sites). This closes the remaining \(h=5,R=8,b=3\) case. Together with the pinned antecedents it proves the stated upper missing-vacant-leg family, while leaving the unrestricted conjecture open.

[Exact source pins](antecedents.tsv). Reproduce with `node verify.js`.
