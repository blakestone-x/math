# A high-ratio minimum test for cut-open diameter forests (2630)

Let \(S\) be \(n\) distinct planar sites, normalized so their two largest distances are \(D>1\) and \(1\). Assume the diameter graph is a forest with \(k\ge3\) nontrivial components and that there is a **cut**, a unit pair of diameter isolates. Denote the third-largest distance by \(d\) (its existence follows below), the minimum by \(m\), and unordered multiplicity by \(\mu\). Put
\[
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad s=(1-d^2)/m .
\]
Assume \(m\le w\) and \(s+m>\sqrt3\), including the possibility \(m=w\). Write \(\mathcal A\) for the diameter endpoints, \(\mathcal B\) for supported inactive sites (with an active or inactive unit partner), and \(\mathcal I\) for pins (without diameter or unit partner); their sizes are \(a,b,i\). Let \(\ell\) count degree-one diameter vertices, and let \(e_A\) count minimum pairs within \(\mathcal A\). Let \(q\) be the number of occupied component transitions in the cut-open word of [1960 §§1–2][ledger], counting one opposed pair of active gaps per occupied transition, not one per cut. Let \(e_I,\tau_I\) be the number of edges and the minimum vertex-cover size of the minimum-distance graph on the pins.

A noncut supported isolate with two unit supports is a **same-mate double** if these are both diameter mates of some one active vertex. Let \(j_s\) count such doubles and \(j\) count all other noncut doubles; this definition does not need an ordinary-slot classification. A cut endpoint, regardless of its active arms, is not counted by \(j_s\) or \(j\).

**Theorem.** The minimum and diameter are both rare whenever
\[
                 e_A+\ell+2i+e_I-\tau_I\ \le\ a+j+2q .
 \tag{1}
\]
In particular, if every nontrivial diameter component is a path on either two or at least four vertices, then \(e_A=0,\ \ell=2k\), and it suffices that
\[
                         2i+e_I-\tau_I\le a-2(k-q)+j .
 \tag{2}
\]
For these path forests the following do not even need the \(j\) credit: one pin and a cut, at most two pins and at least two occupied transitions, or at most three pins and at least four occupied transitions. The same numeric criteria include zero pins. No signed surplus, palette bound, or richness assumption enters. This is a minimum-rank estimate, not a claim that an arbitrary diameter forest satisfies (1), or that any other distance below the diameter is rare.

## 1. Cut geometry and supports

Use the cut-opening and marked cell conclusions of [1960 §§1–2][ledger]. In that construction each double advance starts a new component, so the \(k\) transitions form the cyclic list of distinct nontrivial components, with the last-first transition included. Every cut joins the two gaps of one such transition, and each open active gap appears in only one transition. An actual cut at an occupied transition separates the ends of any disjoint diameter or unit pair. Its cut endpoints and any cut partners lie on the appropriate two opposed lists; possible active arms of a cut endpoint are only to the two active ends of its opposite gap. The local inactive support bound there is at most two active unit partners for a noncut isolate. Such a site cannot have an inactive unit partner, by definition of cut. These are local word and support facts, not a richness assertion.

Three diameters from different components form an induced matching. Orient each neighboring pair across its projective direction gap \(\theta\); both head-exchange lengths are at most one, giving \(D\cos(\theta/2)\le1\). A gap is at most \(\pi/3\), so \(D\le2/\sqrt3\). At an occupied transition the only unit slots between the two neighboring components are the two crossed corners of the transition, which are blocked by the cut. There is no second transition using the same pair of components, since \(k\ge3\) and the component list is cyclic with each component appearing once. Thus the four cross lengths between the diameters at its two ends are strictly below one: none is a diameter, and a unit edge would have to be one of those blocked marked corners. In particular \(d\) exists, and the cross square sum is at least \(2D^2\) by expansion at the two midpoints. Hence
\[
    1<D\le 2/\sqrt3,\qquad d^2\ge D^2/2>1/2,\qquad
    0<m\le w<9/50.
 \tag{3}
\]
The last comparison uses \(w^2+\sqrt3 w=D^2-1\le1/3\) and \((9/50)^2+(17/10)(9/50)>1/3\).

**Any two unit supports of any site of \(\mathcal B\) are separated by at most \(d\)**. If the site is noncut, both supports are active. Their two unit edges to the site cross any fixed cut, being disjoint from it. Thus the supports lie in the same open half of the cut lens, where every pair of sites other than the cut endpoints is strictly below one (the same-half inequality of [1960 §1][ledger]). If the site is a cut endpoint, its supports lie in the one opposite closed list for its own transition. Two cut vertices of that list cannot form a cut, since a unit cut must use opposite active gaps. A unit pair of a cut vertex and an active end of its own list would violate the arm rule. The two active ends of this list themselves are an ordinary side between the two components at the occupied transition and below one, as just proved. No pair of supports on the opposite list is diametral. This proves the assertion, including cut sites simultaneously first and last on a singleton shore.

For any diameter vertex \(U\) an inactive minimum neighbor \(Y\) has, from each diameter mate \(V\) of \(U\), distance at least \(D-m>d\). In fact
\[
 \frac{D-d}{m}=\frac{D-1}{m}+\frac{s}{1+d}
 \ \ge\ \frac{\sqrt{D^2-1/4}+\sqrt3/2}{D+1}
            +\frac{s}{1+d}
  >\sqrt3-m/2>1.
\]
Here the first summand is at least \(\sqrt3/2\) and the second \(>(\sqrt3-m)/2\). Thus every such \(VY\) is exactly one, and no pin is a minimum neighbor of an active site.

There is at most one inactive minimum neighbor at an active \(U\). With \(p=D^2-1\) and a fixed mate \(V\),
\[
       \cos\angle VUY \ge \frac{p+m^2}{2 Dm}
                     \ge \frac{p+w^2}{2Dw}
                     =\sqrt{1-\frac{1}{4D^2}}>\frac{\sqrt3}{2}.
\]
Indeed \(p/x+x\) decreases on \((0,w]\) since \(w^2<p\). Two such directions within \(\pi/6\) of \(UV\) would give a pair shorter than \(m\). If \(U\) has at least three mates, no inactive \(Y\) can have unit distances to all of them: they would give at least three intersections of circles centered at the distinct \(U,Y\). If \(U\) has exactly two mates, its minimum neighbor \(Y\) cannot be a cut endpoint because those two unit arms would have active ends in **different** components by the opposite-gap rule, whereas mates of \(U\) are in the same component. Thus \(Y\) is a same-mate double. The same \(Y\) cannot be charged by two such pivots: it has just two supports, and two different common diameter mates of the support pair would form a four-cycle. Including the possible degree-one actives gives
\[
                 e_m(\mathcal A,\mathcal B)\le \ell+j_s.
 \tag{4}
\]
Here and below \(e_m\) counts unordered minimum pairs between the indicated disjoint classes, or inside one class when both arguments agree.

## 2. The supported classes pay for disjoint cut endpoints

Any minimum pair \(X,Z\) within \(\mathcal B\) shares a unit support, because otherwise respective supports \(U,V\) see the other site inside \(d\). Putting \(X=0,\ Z=m e\), these facts give \(U\cdot e\ge(m+s)/2\) and \(V\cdot e\le(m-s)/2\), so \(UV\ge s>D\) by (3) and \(s>\sqrt3-m\), impossible.

Every multiply supported \(X\in\mathcal B\) is isolated in the minimum graph on \(\mathcal B\). Otherwise take its minimum neighbor \(Z\), a shared support \(U\), and another support \(V\) of \(X\). Let \(x=UV\le d\) by §1. The two unit intersections of \(U,V\) are separated by \(2\sqrt{1-x^2/4}>1>m\), so \(VZ\le d\). In the frame \(U=(-x/2,0),V=(x/2,0),X=(0,\sqrt{1-x^2/4})\), write \(Z=X+m e\); the common support at \(U\) gives \(e_x\le\sqrt{1-x^2/4}\sqrt{1-m^2/4}-mx/4\). Since \(1-VZ^2=2xm e_x\),
\[
 s\le \sqrt{4x^2-x^4}-mx^2/2
    \le\sqrt{4d^2-d^4}-md^2/2
    \le\sqrt3-sm/\sqrt3-md^2/2<\sqrt3-m .
\]
The expression increases in \(x^2\in[0,1]\) since its derivative is at least \(1/\sqrt3-m/2>0\); the next comparison is the concave tangent at \(x^2=1\), and the strict final sign is \(s/\sqrt3+d^2/2>1-m/\sqrt3+1/4>1\). This contradicts the assumed ratio, including at \(m=w\).

The remaining singly supported sites split into groups by their unique support. A minimum edge between them must stay in its group. Each group lies on its support's unit circle, in an arc shorter than a semicircle by intersection with the unit disk at any distinct site (group members are inactive). A minimum chord cannot skip a group member in angular order. Summing, each nonempty group gives a unit debit from \(b\) in bounding the \(\mathcal B\)-edge count; each multiply supported isolated member gives another unit debit by itself.

The \(j_s+j\) noncut doubles give individual debits. Choose **one actual cut per occupied transition**. The resulting \(2q\) endpoints are all distinct, since an inactive cut endpoint is in one open active gap and each gap belongs to one transition. This remains true when neighboring transitions have an active endpoint in common; the gaps are open and their inactive endpoints are distinct sites. None is a noncut double. Each chosen endpoint gives its own isolation debit if multiply supported, or its singleton-group debit otherwise. In the latter case the unique group key is its chosen cut mate; all these keys are different because the cut pairs are disjoint. If a mate is multiply supported, it is counted as an isolated member, not as a member of the group keyed by it. Thus group and individual debits remain disjoint even in this mixed case. The same-mate and other noncut doubles are a partition by definition; neither class can coincide with a paid cut site or singleton. We obtain
\[
              e_m(\mathcal B,\mathcal B)\le b-j_s-j-2q .
 \tag{5}
\]

## 3. Pins, the criterion, and the path specialization

Apply the local angular argument of public [2619 §3][ang], which only uses the strict ratio, \(d^2\ge D^2/2\), \(m<9/50\) and \(D\le2/\sqrt3\), and the two inactive classes. To make its scope explicit, a pin \(Y\) and each of its supported minimum neighbors \(X\) with support \(R\) give \(P=R-Y,\ X=Y+m e\), with \(1-m\le |P|\le d\). The support directions fit in less than \(\pi/2\) by \(D<\sqrt2(1-m)\), while \(e\cdot(-P/|P|)\ge(s-m)/(2d)>1/\sqrt2\) by \(s^2+m^2>2\). Hence the supported contact rays lie in an open semicircle, and their mutual spacings of at least \(\pi/3\) permit at most three.

The pins with three such neighbors are independent in the minimum graph. In detail, for contacts to two adjacent pins the outward unit normals \(X-R\) fit in an arc shorter than \(2\pi/3\), since their pairwise differences are at most \(D+3m<\sqrt3\). The disk at \(R\) gives strict exposure of \(X\) relative to every other inactive, so each normal lies in its own ray's nearest-direction cell about its pin. If a pin is saturated, write its three ray angles as \(0,\alpha,\Lambda<\pi\), with both inner gaps at least \(\pi/3\) and less than \(2\pi/3\). The outer cell boundary \(\pi+\Lambda/2\) is farther than \(2\pi/3\) from the middle cell. The common normals arc avoids that outer boundary, and crosses both inner boundaries, so its midpoint lies within less than \(\pi/6\) of \(\Lambda/2\). The ray to the other pin is outside both inner gaps by minimal spacing, and has separation at least \(2\pi/3\) from \(\Lambda/2\), so is strictly obtuse to the common midpoint. At two saturated pins this would hold for opposite rays, impossible. The pairwise-angle to common-arc step is valid for bounds at most \(2\pi/3\) by unwrapping around one direction and comparing extremes. All inequalities stay strict at \(m=w\) by (3).

Consequently every pin edge is covered by the nonsaturated pins, and
\[
            e_m(\mathcal B,\mathcal I)+e_I\le 3i+e_I-\tau_I .
\]
Combining with (4)–(5) and the absence of active-to-pin pairs gives
\[
 \mu(m)\le e_A+\ell+j_s+(b-j_s-j-2q)+3i+e_I-\tau_I
        = b+e_A+\ell-j-2q+3i+e_I-\tau_I .
\]
This is at most \(n=a+b+i\) under (1). The diameter is rare by acyclicity, and \(m<D\).

For the stated path forests there are no sibling leaves. The local active-pair lemma of [2106 §1][min] then gives \(e_A=0\) at \(m\le w\): a nondiameter active pair without a common mate is above \(w\) by the no-common-mate alternatives, and with a common mate but a nonleaf neighbor the three-edge argument is above \(w\). This is a local application at \(D<5/4\), not its global full-support theorem. There are exactly two degree-one vertices per path. The sufficient right side in (2) is at least \(2q\) since \(a\ge2k,\ j\ge0\). For \(i\le2\) we have \(e_I-\tau_I=0\); at \(i=3\) this difference is at most one. The stated low-pin corollaries follow. The proof neither handles every pin-rich forest nor claims priority or an answer to general Erdős #132.

[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[min]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md
[ang]: https://github.com/blakestone-x/math/blob/d07f63b0a7256cf1cd27b1017f08220943ad2d96/Erdos-132-convex-lattice/bare-path-edge-high-ratio-minimum-rarity-2619/theorem.md

## Reproduction

Run \(\texttt{python3 -IB verify.py}\) and compare with \(\texttt{replay.txt}\). The auxiliary diagnostic checks the rational scale endpoints, disjoint symbolic cut payments for adjacent components, and the small-pin edge/cover corollary. It does not search plane realizations and is not a substitute for the signed angular or geometric argument.
