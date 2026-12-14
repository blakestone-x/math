# An equal-turn obstruction in the cut-free sole retained eight-path at order 22 (3008)

Normalize the two greatest distinct distances of 22 distinct planar sites to \(D>1\) and one. A distance is **rare** if at most 22 unordered pairs realize it. A diameter-isolate has no partner at distance \(D\); a **pin** is a diameter-isolate with no unit partner. A **cut** is a unit pair of diameter-isolates. In describing retained paths suppress only the true leaves strictly intermediate in a fan of diameter mates. A selected seam is a diameter-isolate unit from the two original extreme diameter mates of a pivot; its span \(x\) is the distance between those mates.

**Theorem.** Suppose the original diameter graph is a forest with precisely two components containing edges, one a star (possibly a single edge) and the other a nonstar retaining an eight-vertex path. Suppose there are no cuts, there are at least two pins, and an actual selected seam has span
\[
                         x^2=D(D-1).
\]
Then two different realized distances are rare.

This is the equality case, not a strict-span result. It does not cover arbitrary diameter graphs or the unrestricted problem. The single-pin theorem [2989] and the strict-wide retained-eight part of [2991] have different hypotheses. The argument below needs no search over geometric placements: the equal turns impose concentric circles, and a small angular remainder controls the first departure from them.

## 1. Original scale and angular remainder

Suppose the conclusion fails. By the original normal form [2965] there are exactly ten realized positive lengths; all except \(D\) occur at least 23 times each. At least one actual selection is in the nonstar, and all selections have the same span \(x\) and the same displacement from their own pivot, namely the true minimum
\[
 m=q(D,x)=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}>1/13.
\]
In particular \(D>1.076\): the function \(q(D,\sqrt{D(D-1)})\) increases with \(D\) on the relevant range, by monotonicity in both arguments, and at \(1.076\) it is below \(1/13\). Every original mate span is below \(2-D<1\) by the exterior-diameter comparison in [2965, §1][2965]. Thus full fan turns and their original atomic portions lie in \((0,\pi/3)\).

Use the actual lifted diameter half-period of [1964] and [2870, §1][2870]. Put
\[
 \psi=\arccos(1/D),\qquad \tau=\arccos((D+1)/(2D)).
\]
The two original intercomponent jumps together cost at least \(4\psi\): at each, the sum of the facing oriented diameter vectors is a sum of two exchanged-head vectors of length at most one. For any simple three-edge diameter path let \(A,B\) be the two internal angles between its spoke pairs. The outer diameters cross, and the end chord is at most one since another diameter would close a cycle. Ptolemy gives
\[
 4D^2\sin(A/2)\sin(B/2)\ge D(D-1)=4D^2\sin^2(\tau/2).
\]
Since the left-hand sine product is at most \(\sin^2((A+B)/4)\), we have \(A+B\ge2\tau\).

Index the six full home turns \(1,\ldots,6\). At each of the three disjoint boundaries \(1|2,3|4,5|6\), take the **last original atomic turn** in the first fan and **first original atomic turn** in the second. These are the two turns of an actual simple three-edge path through the shared diameter: use the immediately bordering spoke on each side, including an intermediate true leaf if present. Thus the three pairs cost at least \(6\tau\). They use just one atom in each home fan. Every additional atom, whether in a split home fan or in a multiedge exterior star, is disjoint from them and the two jumps. Its mate chord is at least \(m\), so it costs at least \(m/D\).

It follows that \(4\psi+6\tau\le\pi\). At \(D=1.078\), the two angles exceed \(.382,.2695\), respectively, and four and six copies exceed \(22/7\). At \(D=1.076\) the angles exceed \(.378,.266\). By monotonicity these checks give
\[
 1.076<D<1.078,\qquad
 0\le\pi-4\psi-6\tau<.035<\frac{1}{13D}<\frac mD .
\]
Consequently there are no additional atoms: the **original** home is bare \(P_8\), and the exterior is just an edge. The same seam formula at \(1.078\) gives \(m<.079\). By the rich-minimum gap [1319] the second smallest actual length is at most \(\sqrt{2+\sqrt3}\,m<.153\). Hence **nine distinct lengths above \(.153\)** would contradict the ten actual ranks.

All decimals in the proof are rationals. For the two seam upper checks at \(D=t\) with target \(a\), compare the positive \(t^2-1-a^2\) with \(a\sqrt{4-t(t-1)}\) by squaring. For angle lower checks at \(z\) use the lower cosine polynomial \(1-z^2/2+z^4/24-z^6/720\) on \([0,1]\). The accompanying script spells out every comparison.

## 2. A short word forced by original incidences

Write \(P_0,\ldots,P_7\) for the home path and \(\theta_j\) for its turn at \(P_j\). Let \(b\) count selected home pivots, \(i\) the pins, and \(L\) missing internal unit switches. In this bare case an internal switch at \(j|j+1\) is the potential unit chord \(P_{j-1}P_{j+2}\) of the three successive diameters [1964]. The original no-cut count of [2965, §1][2965], also [2991, §1][2991], is
\[
 \mu(1)-22=b+J-M-1-i-L .
\]
Here \(J-M\) is the number of ordinary doubles less missing crossed legs at the two actual vacancies, at most two. There is no exterior selector and there are no suppressed leaves. As \(\mu(1)\ge23\),
\[
                             L+2\le L+i\le b.                   \tag{1}
\]

Write \(T\) for an angle equal to \(\tau\) and \(F\) for any other angle. Every selected pivot has type \(T\), since \(2D\sin(\tau/2)=x\). Not every \(T\) need be selected. At a \(T,F\) or \(F,T\) boundary the \(F\) angle is **strictly greater** than \(\tau\) by the pair-sum bound above. Each such boundary is missing, as is a boundary between two angles both greater than \(\tau\). Indeed the three-edge end chord has square
\[
 D^2-\mathcal H(A,B),\qquad
 \mathcal H(A,B)=8D^2\sin(A/2)\sin(B/2)\cos((A+B)/2)
\]
by expanding the alternating three diameter vectors. On \((0,\pi/3)^2\) this function increases strictly in each argument (the derivative in \(B\) has the sign of \(\cos(B+A/2)\)), and \(\mathcal H(\tau,\tau)=D^2-1\). Thus the indicated chords are strictly below one.

The possibilities reduce to these four windows:

1. All six turns are \(T\).
2. Five consecutive turns are \(T\), with at least two selected.
3. Four consecutive turns are \(T\), with at least three selected.
4. Three turns at a true end are \(T\), at least two selected, immediately followed by \(F\) reading inward.

To see this, suppose an \(F\) occurs. With \(b=2\) there is no allowed transition by (1), impossible. With \(b=3\) there can be just one transition, leaving one terminal \(T\)-block of length three, four or five containing all selections. For \(b\ge4\) there are at most two \(F\)'s. Just one \(F\) leaves a longest terminal \(T\)-block of length at least three. If that length is three the other block has length two, leaving at least two selections in the longer block; if four it has at least three; if five all selections are there.

Two \(F\)'s force \(b=4\) with every \(T\) selected, and \(L\le2\). If separated, the two \(F\)'s must be the two terminal positions or they already cost at least three transitions. If adjacent at an end, the other four positions form the required block. If adjacent in the interior, both \(F\)'s face a \(T\), so both exceed \(\tau\). Their mutual boundary is therefore also missing, costing three in all. This excludes in particular \(TTFFTT\) with selections \(110011\); assuming the central boundary marked there would be invalid.

## 3. The two circles on an equal-turn window

Renumber a uniform window locally, starting at vertex zero, with its first step \(D\) along the positive real axis and reflection if necessary. Let \(r=-e^{\mathrm i\tau}\), \(Z=D/(1-r)\). In the rolling order the consecutive increments are \(D r^j\), so
\[
 P_j=Z(1-r^j),\qquad R=|Z|=\frac D{2\cos(\tau/2)}.
\]
An actual selector \(Y_j\) at an internal pivot is displaced by \(m\) along the inward bisector of the two diameter spokes. This is the direction of \(Zr^j\): the two spoke vectors are \(-D r^{j-1}\) and \(D r^j\). The near intersection of the two unit circles gives that displacement by [2965]; the other intersection cannot be an isolate here. Hence \(Y_j=Z(1-\rho r^j)\), where \(\rho=1-m/R\).

For index separation \(k\), let \(A_k\) denote the length between two path sites, \(B_k\) between a selector and a path site, and \(C_k\) between selectors, whenever the actual named sites occur. Then
\[
 A_k=R|1-r^k|,\qquad B_k^2=m^2+\rho A_k^2,\qquad C_k=\rho A_k .
\]
In particular a \(C_k\) with positive separation does concern distinct sites. Expanding \(r\) with \(\cos\tau=(D+1)/(2D)\) gives the following **uniform** values and strict bounds, except the exact value one:
\[
\begin{array}{c|c|c}
 &\text{formula}&\text{range}\\\hline
 A_1&D&(1.076,1.078)\\
 A_2&x=\sqrt{D(D-1)}&(.285,.291)\\
 A_3&1&\{1\}\\
 A_4&(1+1/D)x&(.548,.562)\\
 A_5&1+1/D-D&(.849,.854)\\
 A_6&(2/D+1/D^2)x&(.770,.800)\\
 A_7&2/D+1/D^2-D-1&(.637,.647)
\end{array}
\]
The values of \(A_k\) use the geometric sum, equivalently \(A_k=2R|\sin(k(\pi+\tau)/2)|\); before taking absolute values the even and odd subsequences separately obey the two-step recurrence \(a_{k+4}=(1+1/D)a_{k+2}-a_k\), from \(a_0=0,a_2=x\) using \(\sin(k\tau/2)\) for the even subsequence and \(a_1=D,a_3=1\) using \(\cos(k\tau/2)\) for the odd subsequence, both scaled by \(2R\). The displayed positive bounds fix the signs. Since \(.990<\cos(\tau/2)<.992\), we get \(.854<\rho<.859\). Direct substitution, squaring for \(B_k\), gives
\[
\begin{array}{c|ccccc}
 & B_2&B_3&B_4&C_1&C_2\\\hline
 \text{range}&(.274,.282)&(.927,.931)&(.512,.527)&(.918,.927)&(.243,.250)
\end{array}
\]
All twelve bands are mutually disjoint, notably \(C_1<.927<B_3\). They are all above \(.153\).

* **Six \(T\)'s.** The original eight path sites give \(A_1,\ldots,A_7\). Any selected internal pivot has a path endpoint at index separation at least four, so both \(B_2,B_3\) occur. This is nine lengths.
* **Five \(T\)'s.** The seven path sites give \(A_1,\ldots,A_6\). At least one of the two or more selected pivots is noncentral, giving \(B_2,B_3,B_4\) toward the farther end.
* **Four \(T\)'s.** The six path sites give \(A_1,\ldots,A_5\). Among three or more selections in four positions there is a terminal pivot of the window, giving \(B_2,B_3,B_4\), and a consecutive pair giving \(C_1\).

None of these counts requires a selection at a pivot merely because its turn equals \(\tau\).

## 4. A controlled departure from the two circles

Reverse the true path if needed so the fourth window type has \(\theta_1=\theta_2=\theta_3=\tau\) and \(\theta_4\ne\tau\). Then \(\theta_4>\tau\), and \(\theta_5+\theta_6\ge2\tau\) by the actual pair-sum inequality. The two jumps and all six original turns fit in \(\pi\), so
\[
                 0<\theta_4-\tau\le\pi-4\psi-6\tau<.035 .
\]
The first five sites give \(A_1,\ldots,A_4\). The two or more selections in the first three pivots include a terminal one in that window, giving \(B_2,B_3\), and a pair giving \(C_1\) or \(C_2\). These are seven distinct lengths above \(.153\).

For the comparison only, put the fifth diameter step at turn \(\tau\) rather than \(\theta_4\), keeping \(P_0,\ldots,P_4\) fixed. The position of \(P_5\) changes by at most \(D|\theta_4-\tau|<.038\). The **actual** end chord \(P_2P_5\) is strictly below one by the missing \(3|4\) switch, and differs from uniform \(A_3=1\) by less than \(.038\). The actual \(P_0P_5\) differs from uniform \(A_5\) by less than \(.038\). Thus
\[
           .962<|P_2P_5|<1,\qquad .811<|P_0P_5|<.892 .
\]
The latter band lies strictly above \(A_2,A_4,B_2,C_2\) and strictly below \(C_1,B_3,A_3,A_1\). The former lies strictly above \(A_2,A_4,B_2,C_2,C_1,B_3\) and strictly below \(A_3,A_1\). They are disjoint from each other. The uniform comparison \(A_5\) is **not** counted here. The two actual chords therefore supply the eighth and ninth lengths above the cap, the last contradiction.

## Reproduction and scope

Run `sha256sum -c 3008.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The companion verifies the rational inequalities and separately checks the six-position word implication using only the stated lower bounds on missing switches. It is not a search for Euclidean configurations. All multiplicity and gap inputs refer to the original 22 sites throughout. Only public antecedents are used.

[1319]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2870]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[2965]: https://github.com/blakestone-x/math/blob/94c0745c2ba1ae9232c6998b49ca1d3962dcf921/Erdos-132-convex-lattice/n22-one-nonstar-normal-form-2965/theorem.md
[2989]: https://github.com/blakestone-x/math/blob/703ae4d835bdbc103a5e93846778f5c16818bf8e/Erdos-132-convex-lattice/n22-cut-free-matched-boundary-one-pin-2989/theorem.md
[2991]: https://github.com/blakestone-x/math/blob/12fa6f69e15367fcb798fff97861b08617e0e771/Erdos-132-convex-lattice/n22-no-cut-p6-multipin-wide-equality-2991/theorem.md
