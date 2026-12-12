# Erdős #132: a nine-edge diameter tree has at most one nonempty isolated second-distance component

**Theorem.** Suppose a 17-point planar set is a counterexample to Erdős Problem [#132](https://www.erdosproblems.com/132): at most one pairwise distance occurs on at most 17 unordered pairs. If the global diameter graph has a single nontrivial component, a tree with **nine edges**, then the graph of pairs at the **second-largest** distance whose endpoints are both diameter-isolated has **at most one nonempty component**. This eliminates the full saturated \((m,c)=(9,2)\) family, not the general 17-point problem. The cases of zero or one such component remain outside this result.

## Inputs and notation

By [batch 803](../altman-isolated-chords-803.md) there are at most two components; in the purported equality case each is a single spoke. Use the [fourteen-hull theorem](../saturated-hull-817/proof.md), the [active-corner/turn reduction](../nine-corners-828/proof.md) and the [separate exact ear/ray certificate](../nine-edge-incidence-826/proof.md) for this fourteen-hull. In particular:
* The four isolated hull endpoints have coordinates \(X_1=(0,a/2),\ X_2=(0,-a/2),\ Y_2=(h,b/2),\ Y_1=(h,-b/2)\). The second distance is 1, the global diameter \(D>1\), the third \(t\), the fourth \(s\), with \(h^2=1-(a+b)^2/4,\ t^2=1-ab\). Interchange the two ends of the strip if necessary to take \(a\ge b>0\).
* The circular hull order is \(A_1,\ldots,A_5,X_1,X_2,B_1,\ldots,B_5,Y_1,Y_2\). All four far corner choices are 1: the upper corners \(P=A_1,\ Q=A_5\) and the lower corners \(B_5=\sigma P,\ B_1=\sigma Q\), with \(\sigma(x,y)=(x,-y)\), satisfy \(|PX_2|=|QY_1|=1,\ |PX_1|=|QY_2|=s\). The active pairs \(P,\sigma Q\) and \(Q,\sigma P\) have distance \(D\).
* At least one nonextreme site \(Z\) has two second-distance neighbors in the same active bank sharing an active diameter neighbor \(W\) in the other bank. In fact all three are such doubles by the full structural reduction; only existence of one is needed below. The diameter-neighbor assertion comes from the ear/ray certificate, not from the strict Monge inequality alone. The two partners are in one bank because any 1-pair involving an active bank point and \(Z\) must cross each isolated spoke.
* There are at most seven nondiametral labels including 1. The cross-distance matrix of the two extended banks, in ordinary lengths, satisfies the strict crossing-diagonal sum inequality.

The proof of all-four corners and existence of a double needs only \(e+T\ge10\), not the extra exclusion of seven realized turns. Indeed the hull core has at most \(2+e+T\le13\) second-distance pairs, so at least five more must touch the three nonextreme sites; the ear/ray bound makes each degree at most two and requires common diameter neighbors for each double. Thus the conclusion below does not depend on the separate ten-cocircular turn refinement.

## A short length forced by a nonextreme double

Set \(F=1-t^2=ab,\ H=1-s^2>F,\ u=|P\,\sigma P|=H/a,\ v=|Q\,\sigma Q|=H/b\). These formulas follow by subtracting the two squared anchor distances of each corner; both corners are above the horizontal axis. The two vertical active pairs have row/column indices \((1,5),(5,1)\). Neither can be a diameter: the path would start with four steps in the same direction. Nor can they be turn cells: either end cell being at second distance would require a diameter in its adjacent cell toward the start of the path, reached by three first steps in the same direction. The same argument after interchanging the two banks handles the other end cell. Three consecutive same steps leave at most five turns, contrary to $T\ge6$. Thus \(u,v\le t\), and \(b\le t\) as before.

Put \(p=|PY_2|\) and \(q=|QX_1|\), both positive. Since \(X_2Y_2\), \(X_2P\) and \(Y_2\,\sigma Q\) all have unit length and the horizontal leads are positive, define the angles in \((0,\pi/2)\) measured from the positive horizontal by
\[
 \sin\phi=(a+b)/2,\qquad
 \sin\psi_P=(a+u)/2,\qquad \sin\psi_Q=(b+v)/2 .
\]
Here \(\psi_Q\) describes the vector \(\sigma Q\to Y_2\). Since \(a+u-(a+b)=H/a-b>0\), and
\(b+v-a-u=(a-b)(H/(ab)-1)\ge0\), we have \(\phi<\psi_P\le\psi_Q\), with the last inequality strict if \(a>b\). Moreover \(t^2=1-ab\le1-b^2\) implies
\[
   \sin\psi_Q=(b+v)/2\le (b+\sqrt{1-b^2})/2\le1/\sqrt2.
\]
Thus both angles are at most \(\pi/4\). Their chord lengths give \(0<p=2\sin((\psi_P-\phi)/2)\le q=2\sin((\psi_Q-\phi)/2)<1\), with strict \(p<q\) for \(a>b\).

The displacement \(Y_2\to P\) has direction \(\pi/2+(\phi+\psi_P)/2\). Summing it with the unit vector \(\sigma Q\to Y_2\) gives
\[
 D^2=1+p^2+2p\sin\bigl(\psi_Q-(\phi+\psi_P)/2\bigr)
 \ \le\ 1+p^2+\sqrt2\,p
 \ <\ (1+\sqrt3\,p/2)^2 .
\]
The last strict inequality follows from \(p<1\) and \(\sqrt3-\sqrt2>1/4\).

Let \(\ell\le1\) be the distance between the two 1-neighbors of \(Z\). Their distances to the common source \(W\) are \(D\). The altitudes of $W,Z$ over the partners' chord are $\sqrt{D^2-\ell^2/4}$ and $\sqrt{1-\ell^2/4}$. They cannot be on opposite sides: both lie on the perpendicular bisector, so their distance in that case would be the sum of those altitudes, exceeding $D$. Indeed $D-\sqrt{D^2-\ell^2/4}$ decreases for $D\ge1$, so the sum is at least $D+2\sqrt{1-\ell^2/4}-1\ge D+\sqrt3-1$. This justifies taking the difference. In particular \(Z\ne W\) and their distance is the nondiameter length
\[
 \eta=\sqrt{D^2-\ell^2/4}-\sqrt{1-\ell^2/4}
 \le \frac{2}{\sqrt3}(D-1)< p.
\]
The derivative of \(\sqrt{x^2-\ell^2/4}\) is at most \(2/\sqrt3\) for \(x\ge1,\ \ell\le1\). This proves the existence of a genuinely shorter length than the smaller of the two corner gaps.

## Rank contradiction when \(a>b\)

The two near lower-anchor distances are
\[
 \rho_R=|PY_1|=\sqrt{p^2+b u},\qquad
 \rho_L=|QX_2|=\sqrt{q^2+a v}.
\]
The formulas are obtained by changing from upper to lower anchor on one fixed vertical side. If \(a>b\) then \(q>p,\ av>bu\), giving **four** distinct nondiametral labels
\(\eta<p<\rho_R<\rho_L\). They are nondiametral because the involved anchors are isolated and \(\eta<p<1\).

On the other hand the list \(|A_iX_2|,\ i=1,\ldots,5\), decreases **strictly** from 1 to \(\rho_L\). For consecutive active rows choose any active diameter column for the earlier row. The strict diagonal-sum inequality with the boundary column \(X_2\) then forces the later boundary entry to be smaller (the earlier active entry already equals \(D\)). Hence three additional distinct distances are strictly between \(\rho_L\) and 1. Counting 1 as well yields at least eight nondiametral distances, impossible.

## The symmetric alternative also fails

If \(a=b\), then \(p=q,\ u=v,\ \rho_R=\rho_L=\rho\). The first three distinct nondiametral lengths are forced to be \(\eta<p<\rho\): the decreasing boundary list still requires three distinct values between \(\rho\) and 1, and 1 itself is another. These seven named slots exhaust the budget; in particular the three intermediate numerical values are unique as an ordered list. Write them \(l_1<l_2<l_3\). The other boundary column gives a strictly **increasing** list \(|A_iY_1|\) from \(\rho\) to 1, by the same crossing inequality with a diameter in the *later* row. Thus the ordered radius pairs about \(X_2,Y_1\) across the upper bank are
\[
 (1,\rho),\ (l_3,l_1),\ (l_2,l_2),\
 (l_1,l_3),\ (\rho,1).
\]
The two centers are now on one horizontal line, the upper sites are strictly above it, and an ordered pair of radii determines at most one point in that halfplane. Reversing the radius pair reflects its point across \(x=h/2\), so vertical reflection sends \(A_i\) to \(A_{6-i}\). The lower bank, read backwards and reflected into the upper half-plane, has the same endpoints, the same centers, and the same increasing and decreasing radius lists by the identical boundary-row argument for \(B_i\). Thus it coincides point by point with the upper bank. Horizontal reflection sends \(A_i\) to \(B_{6-i}\); combining with vertical reflection gives an isometry interchanging \(A_i\) and \(B_i\) for every index.

Consequently the active diameter matrix is invariant under transpose. Its nine global diameters form a monotone unit-step path from \((1,1)\) to \((5,5)\). Its first move must take exactly one of \((1,2),(2,1)\); it cannot contain both, as they are incomparable. Transposition would force both. This final contradiction rules out the symmetric case and completes the claimed restricted theorem.