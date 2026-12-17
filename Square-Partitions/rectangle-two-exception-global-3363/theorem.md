# The exact rectangle minimum for two exceptional areas of 2/5

In a free-wall rectangle with short side one, prescribe \(r\ge2\) ordinary regions of areas at least \(166\), and two exceptional regions of area \(2/5\) each. Minimize internal interface length, counted once, over all labeled finite-perimeter partitions, with no connectedness or topology assumption. Put
\[
K=\sqrt{4\pi/3-\sqrt3},\qquad J=\frac45+\frac{\pi}{3}+\frac{\sqrt3}{2}.
\]

**Theorem.** The exact minimum is
\[
r-2+J.
\]
Up to null sets, all minimizers are the following drawings. Order the ordinary labels along the long direction, choose one pair adjacent in that order, and replace its transverse cut by the reflected two-junction cluster of [3358][L]. Its two exceptional regions occupy the middle, one against each long wall, separated by a mid-height horizontal segment of length \(4/5-(\pi/3-\sqrt3/2)\). The exterior arms are unit-circle arcs. All other cuts are straight full-height cuts. Either assignment of the exceptional labels to the two halves is allowed, and the ordinary widths are adjusted at the chosen cut as in [3358][L]. There is no exceptional spill into other blocks.

## 1. Localization, merging, and a strip comparison

The trial in [3358][L] gives length \(r-2+J\). For the lower bound and equality, take any minimizing partition, in the regular piecewise-smooth representative of [2673][R]. Choose trace-good pure transverse cuts, one per ordinary label, from [3357][S]; they may also avoid junctions, since those form a finite set. By [3358][L] there is one dominant interior block with combined exceptional mass \(m+n=4/5-u\), where \(m\le n\) and \(0\le u<26/125\). Each exceptional mass in the dominant block is between \(2/5-u\) and \(2/5\). The other blocks together have cost at least \(r-2+K\sqrt u\) by merging exceptional labels within each block, applying the one-exception collar bounds of [3352][C], and using subadditivity of \(\min(1,K\sqrt{\cdot})\).

Attach pure ordinary collars to the short ends of the dominant block and merge all ordinary labels there to a single exterior label. This does not increase length, and the two exceptional labels are absent near the ends. Extend the exterior to the whole infinite height-one strip. Reflect the resulting double bubble across the long walls to a circumference-two cylinder and scale lengths by \(1/2\) to obtain a circumference-one cylinder with enclosed areas \(m/2,n/2\). The length on that cylinder equals the length in the merged block: reflection doubles the length, scaling halves it, and matching traces introduce no seam. All resulting competitors are piecewise smooth (possibly disconnected). By [Corneli et al., Corollaries 6.3–6.5][T], the minimum on the unit cylinder is one of four types: planar standard bubble, standard chain, band lens, or double band. Write \(D(m,n)\) for that minimum. The original rectangle length is at least \(r-2+D(m,n)+K\sqrt u\).

## 2. Large spill is excluded directly

Set \(c=\sqrt{\pi/2}\). For the merged height-one strip competitor, [3360, §1][E] bounds the relative perimeters of \(A,B,A\cup B\) below by \(\min(2,\sqrt{2\pi v})\) at their respective areas \(v\). Half the sum of those three perimeters equals its cluster length. The same bounds apply to \(D(m,n)\), because a minimizing cylinder double bubble can be reflected-quotiented to a minimizing height-one strip competitor of these areas (with the inverse scaling described in §1), by [T]. Thus
\[
D(m,n)+K\sqrt u\ge
\min\{1,c\sqrt{4/5-u}\}
+c\big(\sqrt{2/5}+\sqrt{2/5-u}\big)+K\sqrt u.              \tag{1}
\]
Here the minimum of \(\sqrt m+\sqrt n\) at the given sum and upper bound \(2/5\) occurs at an endpoint. The right side of (1) is concave in \(u\). On \([1/100,26/125]\) both endpoint values exceed \(J\), as certified by the rational guards. Hence \(u<1/100\) and \(39/100<m\le n\le2/5\).

## 3. Exact comparison of the four strip types

All cylinder computations below use circumference one, with chamber areas \(m/2,n/2\) and cylinder perimeter equal to strip perimeter.

**Planar standard double bubble.** Unroll it into the plane and add one remote disk of area \((n-m)/2\) to the smaller label. The resulting equal-area competitor has area \(n/2\) in each label. Put \(G=2\pi/3+\sqrt3/4\). The planar equal-area minimum [Foisy et al.][F] is \(4\sqrt{G n/2}\), by evaluating its two equal outer arcs and straight separator. The disk adds length \(\sqrt{2\pi(n-m)}\). Thus using \(n\ge79/200\), \(n-m\le u<1/100\) and \(K<\sqrt{2\pi}\),
\[
D(m,n)+K\sqrt u
\ \ge\ 2\sqrt{(79/100)G}-\frac{\sqrt{2\pi}-K}{10}\ >\ J .
\]

**Band lens and double band.** The normalized band-lens score is \(2+K\sqrt v\), where \(v\in\{m,n\}\) is the lens mass in strip units, by [T, Proposition 7.3.1]. Since \(v>39/100\), this exceeds \(J\). The double-band score is \(3>J\).

**Standard chain.** Write \(\beta=\pi/6\). For unequal pressures, let \(z=C_1\), \(y=C_2=1-z\), \(x=C_3\), \(\theta_1=\beta-\delta,\theta_2=\beta+\delta\), in [T, Proposition 7.2.1]. The more highly pressurized chamber has \(z<1/2\). The displayed formula for \(C_3\) gives
\[
\tan\delta=\frac{2y-1}{\sqrt3+2yz/x}.
\]
The area and length formulas there are exactly \((A,B,D_0)=(n/2,m/2,D(m,n)/2)\) in [3079, eq. (7)][Y], using that its segment function is twice the unit-chord segment area of [T]. Here \(x<1\), since the sum of the area formulas is \(x\) plus nonnegative terms and \((m+n)/2\le2/5\). The equal-pressure case in [T, Proposition 7.2.2] uses the same chart with \(y=z=1/2,\delta=0\). The chart's ordered areas indeed satisfy \(A\ge B\), by [Y, §4].

The whole sorted box \(39/200\le B\le A\le1/5\) lies in the inverse chart of [Y, §4]: the sum lies in \([39/100,2/5]\), the upper allowed \(B\) is its half, and the excluded lower endpoint is at most \(M(\beta)(2/5)^2<39/200\), where \(M(\beta)=\pi/3-\sqrt3/2<0.182\). Along the straight mass path to \((1/5,1/5)\), one has \(x>1/4\); otherwise the \(B\) formula gives \(B\le1/8+0.182(1/4+1/16)<39/200\). The pressure formula [Y, eq. (8)] yields
\[
p_A=\sin(\beta+\delta)/y\le1,\qquad p_B=p_A+\sin\delta/x<3,
\]
since \(\delta\le(2y-1)/\sqrt3\) and \(\delta<\beta\). Integrating along the path over an increase in total chart mass of \(u/2\) gives \(D(m,n)\ge 2D_0(1/5,1/5)-3u=J-3u\). The final equality follows from the equal-area chart with \(y=z=1/2\), or from [T, Proposition 7.2.2]. Since \(K\sqrt u>3u\) for \(0<u<1/100\), the chain also excludes every positive \(u\) under the trial bound. At \(u=0\) the other three families are strictly excluded and the standard chain has precisely cost \(J\).

## 4. Recovering the original labels and all equality cases

When \(u=0\), all lower comparisons must be equalities. The qualifying cylinder chain is the equal-pressure chain: the inverse in [Y, §4] gives \(y=z=1/2\), hence \(\delta=0\), at equal masses. The original long-wall reflection preserves the two labels separately. On the equal chain the two straight separator chords occur at antipodal heights; a label-preserving reflection whose quotient is the strip fixes the midpoint heights of the two complementary half-circumference intervals, rather than swapping their labels across the chords. Thus its quotient is the reflected two-junction geometry of [3358][L] with one exceptional label at each wall and the common chord at half-height. This is also the standard-chain quotient in [T, Figure 28].

There is zero lost length in merging the ordinary colors. In the dominant collared block the chain's exterior has two connected open components, each meeting its corresponding ordinary collar. Zero lost length implies that each original label is constant almost everywhere on each connected exterior component: otherwise its relative perimeter there would be positive. Thus these components carry exactly the two trace colors. The exceptional labels were never merged in the dominant block. Other blocks have zero exceptional mass, and equality requires each interior block to cost one and each end block zero. As in [3352, §3][C], coarsened and collared interiors then have a single straight full-height cut and ends are monochromatic, with zero merge loss leaving precisely their actual trace colors. Joining along the pure cuts recovers exactly the drawings in the theorem. Conversely every stated drawing attains the trial value with the prescribed areas.

The existing planar, cylindrical, and strip double-bubble classifications and the three-label chart are used with attribution. The additional argument here excludes spill and lifts the strip comparison to all minimizers with the original separate ordinary labels. It makes no claim about arbitrary exceptional areas or historical priority.

[T]: https://arxiv.org/abs/math/0308262
[F]: https://msp.org/pjm/1993/159-1/pjm-v159-n1-p03-p.pdf
[Y]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[L]: https://github.com/blakestone-x/math/blob/5bf8b20768d693d380175fe3c5c61537b4b65890/Square-Partitions/rectangle-two-exception-localization-3358/theorem.md
[S]: https://github.com/blakestone-x/math/blob/f6c69ef0660feca9484bfc8307e30b5da6dbf8cf/Square-Partitions/rectangle-multiple-exceptions-saturation-3357/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[E]: https://github.com/blakestone-x/math/blob/12b1236b01efa046e8c0b6cfb8fc9950c631fbca/Square-Partitions/rectangle-two-exception-interface-3360/theorem.md
