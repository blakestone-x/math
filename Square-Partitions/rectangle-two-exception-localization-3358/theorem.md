# Two exceptional regions concentrate in an interior block

Normalize a free-wall rectangle to short side one. Prescribe \(r\ge2\) ordinary regions of areas at least \(166\) and two exceptional regions, each of area \(2/5\). Minimize internal interface length, counted once, over all labeled finite-perimeter partitions.

In every minimizer, choose any one generic pure transverse cut per ordinary label. The cuts exist by [3357][S], with \(B_2=166\). They divide the rectangle into \(r-1\) interior blocks and two end blocks. Exactly one block contains combined exceptional area at least \(K^{-2}\), where \(K=\sqrt{4\pi/3-\sqrt3}\); that block is interior. The total exceptional area outside it is less than \(26/125\), and it contains more than \(19/100\) of **each** exceptional label. It is the only block with this last property.

## 1. Embedded comparison with two junctions

Set \(M=\pi/3-\sqrt3/2\), \(w=4/5-M>0\), and \(q(y)=\sqrt{1-\min(y,1-y)^2}-\sqrt3/2\) for \(0\le y\le1\). A trial drawing places the two exceptional labels in the band between \(x=-q(y)\) and \(x=w+q(y)\), with its upper and lower halves separated by the segment \(y=1/2,\ 0\le x\le w\). The two neighboring ordinary labels are to its left and right. The arcs are graphs, they are separated by at least \(w\), and extend at most \(1-\sqrt3/2<1\) into the adjacent strips. Each half of the band has area
\[
w/2+2\int_0^{1/2}q(y)\,dy=w/2+M/2=2/5.
\]
Each neighbor's starting strip gains width \(M/2\) to replace what is occupied by the protrusion. The total width is the sum of prescribed areas since the added widths and the central width sum to \(M+w=4/5\). Each of the four arcs has length \(\pi/6\), by the unit-circle arc integral. There are \(r-2\) unmodified ordinary cuts. Thus the trial length is \(r-1+d\), with
\[
d=w+2\pi/3-1=\pi/3+\sqrt3/2-1/5.
\]

![The reflected junctions used for the comparison, not an optimality claim](comparison.svg)

## 2. Localization to one block

Write \(t_j\) for combined exceptional area in block \(j\) and \(\phi(t)=\min(1,K\sqrt t)\). Merge the two exceptional labels in each block and apply the collar bounds of [3352, §2][C]: cost at least \(1+\phi(t_j)\) in an interior block and \(\phi(t_j)\) in an end block. Generic cuts have matching traces and carry no perimeter measure; the separate block costs add. Consequently \(\sum_j\phi(t_j)\le d\). If all \(t_j\le K^{-2}\), then \(\phi(t_j)\ge K^2t_j\), whence the sum is at least \(4K^2/5>d\). Since \(d<2\), exactly one block has mass at least \(K^{-2}\).

Let \(u\) be the combined mass in all other blocks. Subadditivity of \(\phi\) gives \(\phi(u)\le d-1<1\). Hence \(u\le (d-1)^2/K^2<26/125\). Each exceptional area in the dominant block is at least \(2/5-u>19/100\). No other block can contain more than \(19/100\) of both labels because its total mass is at most \(u\).

## 3. An end block cannot be dominant

If the dominant block is an end block, retain both exceptional labels, merge everything else to its ordinary trace color, and add a pure ordinary collar at that cut, so its ordinary area and long side exceed one. No length is added and merging cannot increase length. By the exact three-label theorem [3079, §§1,4–5][P], its length is bounded below by the minimum of the baseline, corner and three-wall scores for the two exceptional masses \(m\le n\). These lie in \([19/100,2/5]\) with \(m+n=4/5-u\); all other blocks cost at least \(r-1+\phi(u)\) altogether by §2. We prove that each available score \(\ell\) satisfies \(\ell+\phi(u)>d\).

* **Baseline.** The strip score is \(2>d\). The cap score plus the remaining mass cost is \(1+K(\sqrt m+\sqrt u)\ge1+K\sqrt{2/5}>d\), because \(m+u\ge2/5\).
* **Corner.** When available it is two quarters, as the ratio \(m/n\ge19/40\) exceeds the crossover in [3079][P]. Since \(K<\sqrt{\pi}\), the corner score plus \(\phi(u)\) is at least \(K(\sqrt m+\sqrt n+\sqrt u)\ge2K\sqrt{2/5}>d\). For the middle inequality, each argument \(v\) is in \([0,2/5]\), so \(\sqrt v\ge v/\sqrt{2/5}\), and the arguments sum to \(4/5\). In both cases \(\phi(u)=K\sqrt u\), including at \(u=0\).
* **Three-wall.** On the sorted box \(19/100\le B\le A\le2/5\) the inverse of [3079, §4][P] exists. Indeed \(S=A+B\in[38/100,4/5]\), the top endpoint is \(S/2\) and the excluded bottom endpoint is at most \(M\cdot(4/5)^2<19/100\), using the exact lower-end formula there. In the chart write \(x,y,z=1-y,\delta\) and \(v_\pm=\pi/6\pm\delta\) as in (7) of [3079]. If \(x\le1/4\), its formula for \(B\) gives \(B\le1/8+(182/1000)(1/4+1/16)<19/100\), using \(0\le\delta,v_-\le\pi/6\) and monotonicity of the segment function. Thus \(x>1/4\). The arctangent bound gives \(\delta\le(2y-1)/\sqrt3\). Concavity of sine yields
\[
p_A=\sin(\pi/6+\delta)/y\le [1/2+(\sqrt3/2)\delta]/y\le1,\qquad
p_B=p_A+\sin\delta/x<3
\]
since \(0\le\delta<\pi/6\). Along the straight segment from \((n,m)\) to \((2/5,2/5)\), both coordinates increase by a total of \(u\). The differential identity (8) of [3079][P] implies \(D(n,m)\ge D(2/5,2/5)-3u\); it applies on the whole segment by the chart inverse, with continuity at equal areas. Since \(u<26/125<K^2/9\), \(\phi(u)\ge3u\). At equal masses the chart has \(y=z=1/2,\ \delta=0\), whence
\[
D(2/5,2/5)=4/5+\pi/3-M/2
=d+1-\pi/6-\sqrt3/4>d.
\]

The three contradictions exclude the end block. This proves the theorem for any choice of generic ordinary cuts. It does not imply that the exceptional labels touch, are connected, or are entirely confined to the dominant block; nor does it assert that the comparison drawing minimizes perimeter.

[S]: https://github.com/blakestone-x/math/blob/f6c69ef0660feca9484bfc8307e30b5da6dbf8cf/Square-Partitions/rectangle-multiple-exceptions-saturation-3357/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[P]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
