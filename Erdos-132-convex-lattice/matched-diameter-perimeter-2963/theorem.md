# Matched diameters, missing minimum sides and a support-perimeter obstruction (2963)

We count unordered pairs in the **original** finite set of \(n\) distinct planar sites. Its two largest realized distances are scaled to \(D>1\) and one. Write \(m\) for the minimum, \(\mu\) for multiplicity, and
\[
    \sigma=D-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad D^2-1=w^2+\sqrt3w .
\]
A contact has length \(m\). A diameter endpoint is active; other sites are diameter-isolates. An isolate with a unit partner anywhere is supported, otherwise it is a pin. Write \(B\) for the set of supported isolates, \(b=|B|\), and \(i\) for the number of pins. Unit pairs between isolates are allowed throughout.

The results below combine a pin bound not requiring a diameter forest, a perimeter budget for two nonstar components, and a scoped consequence for ten or fewer distances. The perimeter argument measures support sites belonging to the full set; it never assumes multiplicity bounds for a subset.

## 1. A mixed pin has at most two supported contacts

**Lemma.** Suppose \(D\le4/3\), \(m\le w\). If a pin \(P\) has a contact to any active \(X\), then it has at most two contacts to supported isolates.

**Proof.** Take \(P=0\) and a diameter mate \(T=(r,0)\) of \(X\). Since \(m\le w<2\sigma/\sqrt3<7\sigma/6\) (substitute into the defining quadratic) and \(w<.371\) at \(D\le4/3\),
\[
                1>r\ge D-m>1-m/7>.947.
\]
Any supported contact \(Y=m(\cos\phi,\sin\phi)\) satisfies \(TY\le1\), so
\[
  \cos\phi\ge\frac{r^2+m^2-1}{2rm}>
  t=\frac{m-2/7}{2r},\qquad |\phi|<\gamma=\arccos t<2\pi/3.
\]
Suppose three such rays are ordered in this interval. Their consecutive gaps are at least \(\pi/3\) by the minimum and each is less than \(\pi\) by the total span. Take the middle ray \(Y\) and one unit partner \(R\) of \(Y\). Then \(N=Y-R\) strictly exposes \(Y\) among all isolates: all are within one of \(R\), with the tangent at \(Y\) meeting that disk only at \(Y\).

Therefore the normal angle \(\nu\) lies strictly between the two adjacent angular bisectors. Indeed, lift it within \(\pi/2\) of the middle ray by exposure against \(P\); comparison with the preceding and following contacts gives these strict inequalities by the cosine difference formula. Thus \(|\nu|<\gamma-\pi/6\). Since \(TR\le D\),
\[
\begin{aligned}
 (D+m)^2&\ge|T+N|^2=1+r^2+2r\cos\nu\\
 &>1+r^2+\tfrac{\sqrt3}{2}(m-2/7)+r-\frac{(m-2/7)^2}{4r}.
\end{aligned}
\]
Here \(T+N=T-R+Y\) and we used \(\sqrt{1-t^2}\ge1-t^2\). The last expression exceeds \((4/3+m)^2\): replace \(r\) by \(.947\) and the signed linear term by \(.866m-.867(2/7)\). After subtraction the resulting concave quadratic exceeds \(1/100\) at both \(0\) and \(.371\). This contradiction proves the lemma. In particular it does not require \(X\) to be a true leaf, in contrast with the more specialized wing test in [2836, §3][2836].

## 2. The perimeter budget

Assume the original diameter graph is a forest with exactly two components containing edges, **both nonstars**. A pivot is a vertex of diameter degree at least two. Keep the two extreme mates of each pivot in the original rolling order. Only strictly intermediate true leaves are suppressed, and the retained components are paths of orders \(t_1,t_2\ge4\); see [1964, §1][1964]. Put \(A=t_1+t_2\) and let \(u\) be the number of suppressed sites. There are \(A+u\) active sites. A pivot is selected at the minimum if it has an isolate at distance \(m\) unit from both its original extreme diameter mates.

**Geometric theorem.** Assume
\[
  D\ge1.06731,\qquad \sigma<m<w,\qquad
  \text{at least }u+1\text{ distinct pivots selected at the minimum}.       \tag{1}
\]
No order or palette restriction is used in this theorem. Write \(C\) for the number of contacts involving at least one pin (including active–pin, counting pin–pin once). For \(b\ge3\) put \(P_B=\operatorname{per}(\operatorname{conv}B)\). Set
\[
 \psi=\arccos(1/D),\quad c=\sqrt{1-1/D},\quad g=\pi-2\psi-4c,
\quad H=2D(\sin c+\cos c),
\quad G=D\left(\pi-\frac{g^3+8\psi^3+4c^3}{24}\right).
\]
When \(b\ge3\) there exist nonnegative integers \(d,f\), specified below, such that
\[
 \begin{aligned}
 \mu(m)&=n-i+C-d-f,\\
 P_B&\le f+(n-A-i-f)m,\\
 d\le1&\ \Longrightarrow\ P_B\ge H-2\pi m,\qquad
 d=0\ \Longrightarrow\ P_B\ge G-2\pi m.                    \tag{2}
 \end{aligned}
\]
Without any lower bound on \(b\), if \(i=0\) then \(\mu(m)\le n\); if \(i=1\) and \(\mu(m)>n\) the following necessary bounds hold:
    
| Retained orders | \(D\) strictly below | \(n-A\) at least | \(n\) at least |
|---|---:|---:|---:|
| \(4,4\) | 1.117 | 17 | 25 |
| \(4,5\) | 1.098 | 20 | 29 |
| \(5,5\) | 1.083 | 23 | 33 |
| \(4,6\) | 1.078 | 25 | 35 |

The estimates are not claimed optimal. The bound on \(D\) in each row follows from the retained orders even without \(\mu(m)>n\) or the one-pin hypothesis.

### 2.1. Scale, contacts and original angular order

Use [2870, geometric theorem and §§1–2][2870]. These are the only four possible unordered retained order pairs. The unoriented diameter directions appear in their rolling order on a circle of length \(\pi\); the two component blocks are separated by gaps of at least \(2\psi\) each. The positive full turns in a component are the fan angles from one extreme mate to the other. A suppressed spoke subdivides such a turn. Any two consecutive full turns have product at least \(c^2\), since on the corresponding three-edge path the first and last diameters cross and Ptolemy bounds the product of the two mate spans below by \(D^2-D\). Each span is at most \(D\) times its angle. This argument also holds on any original three-edge path obtained by choosing a different terminal leaf: the angles are then the actual portions used.

A block with \(k=2,3,4\) full turns costs at least \(2c,2\sqrt2c,4c\), respectively. For the middle case a middle angle \(v\) gives total at least \(v+2c^2/v\); for four use disjoint pairs. These costs plus \(4\psi\) are at most \(\pi\), giving the strict bounds in the table by monotonicity (rational checks below). Thus \(D<9/8,\ m<w<.15,\ c>.25,\ \psi>.357\). Also \(u+1\le A-4\), whence \(u\le5\).

Every fan fits in a short arc of angular width at most \(\pi/3\) since the radius is \(D\) and all mutual chords are at most \(D\). Each mate span is actually less than \(2-D\): an exterior diameter crosses both spokes, so that diameter and the span are opposite sides of a strict quadrilateral with both diagonals at most one; use the strict diagonal-sum inequality. All the pivots named in (1) have a common extreme span \(x\) and full angle \(\alpha\), since the two unit-circle intersections give the only possible near distance
\[
         m=q(x)=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4},
         \qquad x=2D\sin(\alpha/2).
\]
The far intersection is outside unit distance from the pivot; the difference on the right is strictly increasing for \(0<x<1\). In particular
\[
            x\le D\alpha\le\frac{D(\pi-4\psi)}{u+1}
                       <\frac{1.93}{u+1}.                            \tag{3}
\]

Every contact between two actives joins true leaves of the same pivot by [2787 A][2787], and it cannot skip an intervening mate on the short arc. All active–isolate contacts form a matching, including those at pins. To check the latter assertion, [2797, parts 1–2][2797] gives degree at most one at each active, including its pin contacts. By [2809][2809], since \(2m<D\), a shared isolate could only meet true leaves at adjacent pivots \(T,T'\). Their full fan angles \(a,a'\) satisfy \(a+a'\le\pi-4\psi-2c<1.22\), subtracting the other component. Projection on \(TT'\) separates the leaves by at least
\[
    D(\cos a+\cos a'-1)
      \ge D\{1-\tfrac12(a^2+a'^2)\}
      \ge D\{1-\tfrac{\pi}{6}(a+a')\}>.36D>2m,
\]
impossible. A true leaf matched to a supported isolate has its partner unit from the leaf's unique diameter mate by [2797, part 1][2797].

### 2.2. Missing sides, with a bound on their lengths

All supported isolates are strictly exposed on the convex hull of the isolates by their actual unit partners. For \(b\ge3\) a contact within \(B\) must be a side of its strictly convex polygon. Indeed for two endpoints \(Z,Z'\) at distance \(m\), the unit normals supplied by the actual supports differ by at most \(D+m<\sqrt3\). A skipped vertex on either side sees the shortest chord at angle at most \(\pi/3\), so the normal gap through that side must exceed \(2\pi/3\) by strict exposure at both ends (the sum of the base angles). A skipped vertex on both sides contradicts the normal bound. This is the local side argument of [2905, §1][2905]. Call a side missing if its length exceeds \(m\); let \(\delta_B\) be their number.

Group the true leaves at each pivot into runs linked by sibling contacts; include singleton runs. There are no cycles among these contacts, by their order on a short arc. From now on call an active **matched** only when it has a contact to \(B\), not to a pin. We show the following quantitative refinement of the successor argument in [2819, §1][2819]:

> Two successive matched leaves of the same run, separated by \(t\ge1\) contact steps, pay for one distinct missing side of length at most \((t+1)m\).

Use the angles
\[
 \omega=\arcsin(m/(2D)),\quad \delta=2\omega,\quad
 \beta=2\arcsin(m/2),\quad \varepsilon=\beta-\delta,\quad
 \theta=\arcsin(x\sin\omega).
\]
On the diameter circle about the pivot, take the \(t+1\) leaf directions as \(j\delta\), \(0\le j\le t\). Their endpoint partners on the unit circle have directions \(\eta_0,t\delta+\eta_t\) with \(\eta_0,\eta_t\in\{-\theta,\theta\}\): indeed put \(H_0=\sqrt{D^2-x^2/4}\), \(f_0=\sqrt{1-x^2/4}\), so \(m=H_0-f_0\). By the cosine rule the unsigned angular offset \(\theta'\) at the pivot satisfies
\[
 D\cos\theta'=(D^2+1-m^2)/2=x^2/4+H_0 f_0>0,\qquad
 D^2-(x^2/4+H_0 f_0)^2=x^2m^2/4.
\]
Hence \(\theta'=\arcsin(xm/(2D))=\theta\). Thus \(0<2\theta<\delta\). The retained extreme mates at a selection cannot both be true leaves since the component is not a star. Thus \(x>w>m\) by [2787 A][2787], and \(q(m)<q(x)=m<x\). Now
\[
 \sin(\varepsilon/2)=q(m)\sin\omega<x\sin\omega=\sin\theta
\]
by the sine difference identity. Consequently \(0<\varepsilon<2\theta\).

The unit arc between the partners is positively ordered, of angular length less than \((t+1)\delta<\pi\) since \(t\delta\le\pi/3\). It lies on the boundary of the intersection of the closed unit disks about **all** original sites: both endpoints are feasible, and every other such disk cuts the pivot circle in a short arc containing them. The intersection has interior since the midpoint of an axis-aligned bounding box lies within \(D/\sqrt2<1\) of every site. Each supported isolate lies on this boundary, whose cyclic order induces the convex polygon order of \(B\). Thus all intervening supported vertices on the specified arc really lie on the same unit circle, in that order.

If all intervening sides were at the minimum, there would be a chain of \(p\ge1\) steps of angle \(\beta\), with \(p\le t\) since \(\beta>\delta\). If \(p=t\), then \(t\varepsilon=\eta_t-\eta_0>0\), so \(\eta_0=-\theta\). The first step ends at offset \(-\theta+\varepsilon\) from the second leaf's direction. This has absolute value less than \(\theta\), giving a chord between the two radii shorter than \(m\) by the strict cosine rule. If \(p<t\), then \(2\le t\le u\): each pivot has at most one retained true leaf. Convexity of arcsine and its derivative bound give
\[
 \frac{2\theta}{\delta}\le x,\qquad
 \frac{\varepsilon}{\delta}\le\frac{D}{\sqrt{1-m^2/4}}-1<.14.
\]
For \(u=2,3,4,5\) one has \(1.93/(u+1)+.14(u-1)<1\). By (3), \(t\delta-2\theta>(t-1)\beta\), again impossible.

Choose one missing side on each such interval. The intervals have disjoint interiors at a fixed pivot: all the matched leaves of that pivot are angularly ordered with successive spacing at least \(\delta\), and their shifts are at most \(\theta<\delta/2\). Different runs are disjoint sublists in this order. Distinct pivots cannot charge the same side either, since the two distinct unit circles would then have the same positive boundary subarc. Each chosen side is no longer than
\[
          2\sin((t+1)\delta/2)\le (t+1)2\sin(\delta/2)
                  =(t+1)m/D\le(t+1)m .
\]
This proves the refinement. The charged intervals also have disjoint sets of sibling contact steps, so their \(t\)'s sum to at most the total number \(s\) of sibling contacts.

### 2.3. The two exact budgets

There are \(A-4\) pivots, \(4+u\) true leaves, \(4+u-s\) runs and \(s\le u\), because each retained path endpoint is a true leaf and no pivot can retain two true leaves. Use the groups consisting of individual pivots and whole runs. Let \(d\) count groups with no match, and \(z\) count the matched members after the first in each nonempty matched run, summed over runs. Thus there are \(A+u-s-d+z\) matches. The preceding interval charge gives \(z\) distinct missing sides. Put \(f=\delta_B-z\ge0\). All original contacts are accounted for, once:
\[
 \mu(m)=s+(A+u-s-d+z)+(b-\delta_B)+C=n-i+C-d-f.
\]
The \(f\) remaining missing sides cost at most one each because their endpoints are isolates; the charged sides cost at most \(zm+sm\) in total; all other sides cost \(m\). Hence
\[
                 P_B\le f+(b-f+s)m\le f+(n-A-i-f)m .
\]
If \(b\le2,\ i\le1\), the matching instead gives the direct bound \(\mu(m)\le u+2b+1+1<n\) (at most \(b\) matches, one active–pin, at most one supported–supported and at most \(b\) pin–supported contacts). For \(b\ge3,\ i=0\), (2)'s first identity already gives \(\mu(m)\le n\). For \(i=1\), one active contact to the pin leaves at most two supported contacts by §1. Without an active contact there are at most three supported contacts by [2948 A][2948]: their normals differ pairwise by at most \(D+2m<\sqrt3\), hence lie in one arc of length less than \(120^\circ\) by lifting about any one of them. Thus \(C\le3\). In particular a rich minimum then forces
\[
                            d+f\le1.                               \tag{4}
\]

## 3. Integrating the actual matched directions

For any selection of original diameters **whose two endpoints both have matches to \(B\)**, let \(\lambda_1,\ldots,\lambda_k\) be the circular gaps of their directions modulo \(\pi\), with total \(\pi\). Then
\[
                 P_B\ \ge\ 2D\sum_{j=1}^k\sin(\lambda_j/2)-2\pi m .    \tag{5}
\]
Indeed the width in a direction at angular distance \(t\) from a nearest named diameter is at least \(D\cos t-2m\), projecting the two actual matched partners. Integrating on the half-period gives (5), since a gap contributes \(2\sin(\lambda_j/2)\) to the cosine integral. For a convex polygon the integral of width over a half-period equals its perimeter: the total variation of the projected boundary is twice its width and each side has integral of absolute projection equal to twice its length.

A component in which every group has a match supplies three consecutive path diameters with both endpoints matched. Start from a terminal pivot of the retained path and choose a matched leaf in the run containing its retained terminal leaf. Continue from that pivot to the next two vertices. If the last vertex is the opposite terminal leaf, choose a matched member of that terminal run instead. This uses actual edges, and both internal pivots are matched. By §2.1, the two internal angular gaps \(a_1,a_2\) along the block satisfy \(a_1a_2\ge c^2\). In particular \(s'=a_1+a_2\) lies in \([2c,\pi-2c]\), using the other block. Extra spokes not named in (5) can lie between these directions; their lengths or matches are not assumed.

If \(d\le1\), at least one component has all groups matched. Use its three diameters. Since
\[
   \sin(a_1/2)+\sin(a_2/2)+\sin((\pi-s')/2)
     \ \ge\ \sin(s'/2)+\cos(s'/2)\ \ge\ \sin c+\cos c ,
\]
this proves the \(H\) estimate.

If \(d=0\), take both such triples. Of the six gaps, the two interblock gaps are each at least \(2\psi\); write \(b_1,b_2\) for them. The four remaining gaps occur in two pairs, each satisfying \(a_1a_2\ge c^2\). Write their respective sums as \(s_1,s_2\). For **each** pair,
\[
        a_1^3+a_2^3=(a_1+a_2)^3-3a_1a_2(a_1+a_2)
                    \le(a_1+a_2)^3-6c^3 .
\]
Subject to the minima \((2c,2c,2\psi,2\psi)\) and total \(\pi\), the cube sum of \((s_1,s_2,b_1,b_2)\) is maximized by putting all excess on a largest minimum. This follows by convexity on the simplex and comparison of the four vertices. Here \(\psi=2\arcsin(c/\sqrt2)>c\), so that maximum is \(2(2c)^3+(2\psi)^3+g^3\). Subtracting **both** individual savings yields
\[
                    \sum_{j=1}^6\lambda_j^3\le g^3+8\psi^3+4c^3 .
\]
Thus (5) and \(2\sin(\lambda/2)\ge\lambda-\lambda^3/24\) prove the \(G\) estimate, completing (2).

## 4. The numerical margins

For \(i=1\) and \(\mu(m)>n\), (4) leaves two alternatives. If \(f=1\) then \(d=0\), whereas if \(f=0\) then \(d\le1\). Consequently
\[
 \begin{array}{ll}
 f=1:& G\le1+(n-A-2+2\pi)m,\\
 f=0:& H\le(n-A-1+2\pi)m .
 \end{array}                                                       \tag{6}
\]
Here are the exact upper bounds on \(m\) used in [verify.py](verify.py). A full selected angle \(\alpha\) has an adjacent full angle at least \(c^2/\alpha\), and the other component costs at least \(2c\). So
\[
        \alpha+c^2/\alpha+2c+4\psi\le\pi .
\]
One can also impose **at least one** of the following tests in its row:
\[
 \alpha+h c^2/\alpha+k c+4\psi\le\pi .
\]

| Orders | Possible \((k,h)\) |
|---|---|
| \(4,4\) | \((2,1)\) |
| \(4,5\) | \((2\sqrt2,1),(4,0),(2,2)\) |
| \(5,5\) | \((2+2\sqrt2,0),(2\sqrt2,2)\) |
| \(4,6\) | \((4,1)\) |

For selection in a two-turn block, use its adjacent turn and the whole other block. In a three-turn block selection at either end leaves an adjacent pair; selection in the middle requires both neighbors at least \(c^2/\alpha\). In a four-turn block use the pair containing \(\alpha\) in the disjoint pairing of successive turns; the other pair costs \(2c\). These exhaust the positions. Finally use
\[
        x\le \min(2-D,D\alpha),\qquad
        m=q(x)\le\frac{D-1}{\sqrt{1-x^2/4}} .
\]
The last bound follows by rationalizing \(q\), since \(\sqrt{D^2-x^2/4}\ge D\sqrt{1-x^2/4}\).

The checker covers each row from \(1.0673\) through its upper cutoff by closed rational cells of width \(.0001\), including both grid endpoints. For a cell \([D_-,D_+]\), all lower turn tests use \(D_-\), replacing square roots by lower grid bounds and using
\[
 \psi=2\arcsin(c/\sqrt2)\ \ge\
 \sqrt2\left(c+c^3/12+3c^5/160+5c^7/896\right)
\]
from the positive series. For a test \((k,h)\), put \(V=\pi-4\psi-kc\), bounded above using those lower values and \(\pi<3.14160\). A negative upper value or negative upper discriminant is impossible; otherwise use the upper root \((V+\sqrt{V^2-4hc^2})/2\) rounded upward. Maximize over allowed positions, then intersect with the common upper bound. Use \(D_+\) in \(D\alpha\) and \(D-1\), \(D_-\) in \(2-D\).

For \(G\), the subtracted cube sum is bounded above using \(\pi\) high, \(c,\psi\) low throughout: \(g\ge2\psi>2c\) on the actual domain, and the partial derivatives of that expression with respect to \(c,\psi\) are nonpositive all the way down to the lower inputs. Indeed they are \(12(c^2-g^2)\) and \(6(4\psi^2-g^2)\), respectively. Thus reducing the inputs only increases the upper bound. The leading \(\pi\) uses \(3.14159\) from below; the bracket is positive. For \(H\), \(\sin c+\cos c\) increases here, and \(1-c^2/2+c-c^3/6\) at the lower input is a lower bound. Write \(L\) for the row's proposed lower bound on \(n-A\). The two lower margins
\[
               G-1-(L-3+2\pi)m,\qquad H-(L-2+2\pi)m
\]
are both strictly positive on every nonexcluded cell, contradicting (6) whenever \(n-A\le L-1\). The [exact transcript](replay.txt) reports the smallest rational lower margins rounded down to millionths; all are at least \(3202/10^6\). No numerical search over configurations is used.

## 5. Consequence for the original ten-rank problem

A realized distance is rare if \(\mu\le n\). Suppose \(n\ge21\), there are at most ten distinct positive distances, and the original diameter graph has precisely two components containing edges, both nonstars. If there is at most one pin, failure to have two distinct rare distances requires **exactly one pin and the row's lower bound on \(n\)**. In particular this excludes failure through order 24 in the stated class. The palette assumption is automatic at 21 and 22 in this class, not asserted automatic at larger orders.

Indeed, by [2948 C and its proof][2948], failure gives a forest, \(D>1.06731\), \(\sigma<m<w\), and at least \(u+i+1\) selected seams. These have distinct pivots by its original extreme-mate corner argument and every displacement equals \(m\). Thus (1) applies, and the minimum must be rich since the forest gives a rare diameter. The geometric theorem proves the assertion. For the two automatic orders, six actual diameter edges plus ten hypothetical nondiameter labels with at least \(n+1\) pairs each would exceed the total pair count.

No conclusion for two or more pins is made in this corollary. Neither the geometric theorem nor its application asserts a full solution of the planar conjecture.

## Reproduction

The [source notes](sources.md) pin the exact antecedents and distinguish the new estimates from earlier results. Use Python 3.8+ with no additional packages:

~~~sh
sha256sum -c 2963.sha256
python3 -IB verify.py | diff -u replay.txt -
~~~

[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[2809]: https://github.com/blakestone-x/math/blob/e5d1c0af1c9e3343d59a7c9e1ac34e1c38b07d87/Erdos-132-convex-lattice/shared-mixed-minimum-p4-2809/theorem.md
[2819]: https://github.com/blakestone-x/math/blob/3169cb40ffa95cb904057528ec8fa966844a0dfe/Erdos-132-convex-lattice/n21-no-pins-all-sibling-runs-2819/theorem.md
[2836]: https://github.com/blakestone-x/math/blob/ead423236e32d98d5a926ac25b403d71cc562fe0/Erdos-132-convex-lattice/one-pin-two-nonstars-small-span-2836/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2905]: https://github.com/blakestone-x/math/blob/03582f2d44945e8d4b5e1c09b7a3f0a6b43d2cc4/Erdos-132-convex-lattice/strict-pin-contact-budget-2905/theorem.md
[2948]: https://github.com/blakestone-x/math/blob/e613c212c5d0cda4c2af345c7e331d8106933d95/Erdos-132-convex-lattice/component-oriented-pin-contacts-2948/theorem.md
