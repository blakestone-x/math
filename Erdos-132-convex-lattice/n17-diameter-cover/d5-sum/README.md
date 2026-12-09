# Five-chord sum chamber: every true crossing reveals both novel distances

**Proposition.** In the degree-four short-arc setup, suppose the successive gaps are \(x,y,z\) with \(z=x+y\) and \(x\ne y\). If a true crossing belongs to a set with at most eight distances, its two lists of anchor incidences must reveal **two distinct** novel lengths outside the five known anchor chords and the diameter. This includes all zero-, one-, and two-contact flags. It does not treat the cases \(x=y\) or \(y=z\), and it does not exclude the remaining two-novel sum-chamber crossing itself. Reversing the arc gives the reflected case \(x=y+z\).

Write \(s=x+y=z\). The four arc offsets are \(0,x,s,2s\), and the old nonunit angleified labels are \(x,y,s,s+y,2s\). The label \(2s\) is \(\delta<\pi/3\). The only orders to consider are \(x<y\) and \(y<x\). The crossing endpoints \(P,Q\) are respectively before and after the anchor sector, with four increasing labels for \(P\) and four decreasing labels for \(Q\) in anchor order. Only the far slots can be unit contacts.

## 1. No novel incidence: an elementary exclusion

Use strict angular contraction between any two consecutive slots, with gaps \((x,y,s)\) for \(P\), and \((s,y,x)\) in \(Q\)'s increasing near-to-far order.

* A contacting, all-old \(P\) is impossible. Its last nonunit tag must be \(>s\) by contraction to the unit label, so it must be \(s+y\) or \(2s\). If it is \(s+y\), its predecessor is \(\le s\), giving a change at least \(y\) over gap \(y\). If it is \(2s\), the predecessor must be \(>2s-y=s+x\), hence \(s+y\) with \(y>x\). Reaching that predecessor from any earlier old tag would require a change at least \(y>x\) over gap \(x\).
* A noncontacting, all-old \(Q\) is impossible. If \(x<y\), each of the four-old lists ending before or at \(2s\) either has a middle change at least \(y\), or a final change at least \(y>x\) over gap \(x\). More explicitly, omitting \(x,y,s\), or \(s+y\) from the ordered five yields a middle change respectively \(y,y,s,x\); in the fourth list the last change is \(s\), and omitting \(2s\) gives last change \(y\). If \(y<x\), the middle changes after omitting \(y,x,s,s+y,2s\) from \((y,x,s,s+y,2s)\) are respectively \(y,y,2y,y,y\), all inadmissible for middle gap \(y\).
* Thus \(P\) is noncontact and \(Q\) contact. The last nonunit \(Q\)-label must exceed \(2s-x=s+y\), so is \(2s\). Its predecessor must exceed \(2s-y=s+x\), so is \(s+y\) and \(y>x\). Its first tag must then be \(>y\), and less than \(s+y\), hence \(s\). For \(P\) in this order \(x<y\), the only four-old list satisfying contraction is \((x,y,s,s+y)\), with \(y<2x\): omitting \(x\) makes first change \(x\), omitting \(y\) makes it \(y>x\), omitting \(s\) makes middle change \(s>y\), and omitting \(s+y\) makes final change \(s\). This leaves exactly \(p=(x,y,s,s+y)\), \(q=(\pi/3,2s,s+y,s)\).

For this remaining row use the [unit-triangle rotor inequality](../diameter-degree-four-d6-one-contact-near-reveal.md#1-exact-rotor-pruning): when \(Q A_0=1\) and the noncontact-side endpoint \(P\) has near tag \(a\), a \(P\)-incidence no greater than the chord from \(A_0\) to its anchor at offset \(u>0\) requires \(a+u>\delta\). The same sign argument holds even if \(P\) also contacts the opposite extreme. Here \(P A_2=\ell_s\) is the chord at offset \(s\); it would require \(x+s>2s\), impossible. An independent nine-cell support replay is supplied for this same row, without using the last rotor inequality.

## 2. Exactly one distinct novel label in the two lists

Strict monotonicity implies that the one novel label \(n\) occurs once in total, or once at each endpoint. The checkers cover these two possibilities separately. For each order of \(x,y\) and the four contact flags, choose increasing old tags, insert \(n\) once in each designated list, append the unit tag on the contacting side, and reverse \(Q\)'s array.

Enforce positive, strictly contracted consecutive nonunit differences. At a final unit contact impose the weaker necessary tests that the preceding tag plus its gap exceeds both \(\delta\) and \(n\). Use the rotor inequality just stated for each actual contact and each opposite endpoint incidence whose old tag is at most its anchor offset; if the opposite endpoint is \(Q\), measure offsets back from \(A_3\). The near tag in this test can itself be the novel label. All these are strict rational linear inequalities in the gaps and \(n\). Eliminate \(n\) by comparing each of its linear lower bounds with each upper bound. Normalize \(x+y+z=1\); because \(z=x+y\), the entire ratio domain is the segment from \((0,1/2,1/2)\) to \((1/2,0,1/2)\). Intersect the strict allowed subintervals exactly.

For each shared pair of labels (include \(n\) when both endpoints reveal it), compare the two angular spans by the [inverse derivative formula](../diameter-degree-four-d6-zero-contact-sole-reveal.md#1-profile-and-radius-completeness). Their difference has the sign dictated by the radius order, or is zero at equal radius. Test each strict branch and the equality branch separately on the ratio segment, retaining an admissible isolated equality point. When the ordered tags include the unit label at both endpoints, the same derivative formula up to \(\pi/3\) applies.

## 3. Directed exact geometry

There are at least two untouched anchors. The scale range \([1/2,22/21]\) is safe: if there is no contact, each untouched anchor has two old nonunit incidences at most \(\ell_\delta\), so \(1<2\ell_\delta<2\delta\). If there is a contact, a prior old nonunit incidence on that same endpoint exists, and contraction to the unit label gives \(\pi/3<2\delta\). The projected angle interval for \(n\) uses the resulting harmless homogeneous bound \(0<n<(44/21)\delta\).

Use diameter coordinates \(P=0,Q=1\), anchors above the real axis. From squared tags \(u,v\), an unchanged anchor has \(X=(1+u-v)/2,\ Y=\sqrt{u-X^2}\). Use the first and last untouched anchors \(B,B'\) with span \(\gamma\), \(V=e^{-i\gamma}-1\), \(\Delta=B'-B\); then
\[
 |\Delta|^2=|V|^2,\qquad VO=BV-\Delta,\qquad VA(t)=BV+\Delta(e^{-it}-1).
\]
Offsets from \(B\) are signed. An alternate enclosure uses the full span and the projected novel interval wherever an extreme anchor has a novel tag. Test all remaining assigned old incidences, the common novel interval, the correct half-planes, and the radii and their comparison. When both endpoints reveal the same novel tag at the same slot \(i\), require \(2\operatorname{Re}(VA_i\bar V)=|V|^2\). At distinct novel slots \(i,j\) of \(P,Q\), require instead
\[
 2\operatorname{Re}\bigl((VA_i+VA_j)\bar V\bigr)
 =|V|^2(2+S_{p_j}-S_{q_i}),
\]
which cancels the shared unknown squared label. The checks use directed fixed-point trigonometric Taylor intervals, exact rational subdivision, and outward square roots. They do not assume anything about \(|OP|\) and \(|OQ|\) beyond the radii and their ordering, and in particular do not assume those labels are already among the revealed ones. No later-point or enlargement condition is invoked.

## Replay

| Reveals of the one novel label | Raw contraction rows | After rotor | Order/span exclusions | Exact closures | Directed cells |
|---|---:|---:|---:|---:|---:|
| Occurs at one endpoint | 26 | 14 | 4 | 10 | 296 |
| Occurs at both endpoints | 102 | 82 | 59 | 23 | 927 |

The largest interval depth is 17. The independently repeated all-old geometric check uses nine cells at depth three. All scripts use standard Python 3, no packages. An unresolved limit causes a replay failure.

`python diameter-degree-four-d5-sum-old.py | diff -u diameter-degree-four-d5-sum-old-replay.txt -`

`python diameter-degree-four-d5-sum-single-incidence.py | diff -u diameter-degree-four-d5-sum-single-incidence-replay.txt -`

`python diameter-degree-four-d5-sum-duplicate-novel.py | diff -u diameter-degree-four-d5-sum-duplicate-novel-replay.txt -`
