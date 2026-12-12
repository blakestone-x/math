# Minimum-distance charges at the isolated second-distance seam

Use the 17-point planar Erdős #132 diameter-forest residual of [batch 785](isolated-d-chord-seam-785.md), with one nontrivial diameter tree on \(m+1\) vertices, \(7\le m\le10\). Normalize diameter to \(1\). Let \(d\) be the second-largest and \(s\) the smallest distance. A chord at length \(d\) whose two endpoints have no diameter edge is called *isolated*. Define
\[
 Q=2\arccos((1+d)/2),\qquad H=2\arccos d,
\]
and let \((A,B)\) be \((2,0),(1,1),(0,2),(2,1)\) for \(m=7,8,9,10\), respectively. The previous staircase bound gives span \(T>AQ+BH\). Set
\[
 \beta_s=\arccos\left(\min\left\{\frac{3d^2-1}{2d},\ d-\frac{s^2}{d}\right\}\right),\quad
 \sigma=2\arcsin\!\frac{s}{2d},\quad \tau=2\arctan\!\frac{s}{d}.
\]
Orient each isolated chord as the left boundary of the open half-plane containing the oriented diameter staircase vectors, as in batch 785. If there are \(\ell\ge1\) such chords, sort their lifted directions. Let \(J\) count neighboring directions in this sorted list whose chords are disjoint. Then
\[
                  AQ+BH+2\beta_s+(\ell-1-J)\sigma+J\tau<\pi .
\]
The new seam charge exceeds the old one whenever \(s^2>(1-d^2)/2\); the disjoint charge exceeds the old incident charge for every \(0<s\le d\). If there is any disjoint pair, there is also the bound \(AQ+BH+2\beta_s+\tau<\pi\), without checking whether the pair neighbors in sorted order. These are restrictions in the stated residual, not an exclusion of all 17-point configurations.

## A minimum-distance constraint next to a unit edge

Take an extreme oriented unit vector \(u\) and its adjacent boundary chord vector \(v\) of length \(d\). For the right boundary use the reversed chord vector, exactly as in batch 785. Write \(\delta\) for their angular separation and \(w\) for their midpoint difference. All four endpoints are distinct because neither endpoint of the length-\(d\) chord has a diameter edge. The two crossed displacement lengths are \(|(u+v)/2\pm w|\), at most \(d\) because each involves an isolated endpoint. The two same-role lengths are \(|(u-v)/2\pm w|\), at least \(s\). Put \(F=(u+v)/2\), \(G=(u-v)/2\). Squaring both pairs gives
\[
 |F|^2+|w|^2+2|F\cdot w|\le d^2,\qquad
 |G|^2+|w|^2-2|G\cdot w|\ge s^2.
\]
The first inequality gives the old bound \(\cos\delta\le(3d^2-1)/(2d)\). Together they give \(s^2\le d^2+|G|^2-|F|^2=d^2-d\cos\delta\). Thus both boundary gaps for each isolated chord are at least \(\beta_s\). This places every chord direction in an interval of length \(\pi-T-2\beta_s\).

## Stronger separation for disjoint chords

Any two disjoint isolated chords cross and are strict double normals, by batch 785. Let their oriented angle separation be \(\delta\in(0,\pi)\). For \(\delta\ge\pi/2\) the bound \(\delta\ge\tau\) follows since \(s\le d\), so assume \(\delta<\pi/2\). Put the crossing at the origin. Write their endpoints as \(-a u,(d-a)u\) and \(-b v,(d-b)v\) for unit vectors \(u,v\) and \(0<b\le a<d\), after swapping chord labels if necessary. Put \(r=a-b\), \(c=\cos\delta\). The projection of \(-au\) onto the second chord's direction is strictly past that chord's initial endpoint, so \(b>ac\). The projection of \((d-b)v\) onto the first chord is strictly before that chord's terminal endpoint, so \(d-a>(d-b)c\). Consequently
\[
 r<(1-c)\min(a,d-b)\le (1-c)(d+r)/2,\qquad
 r<d\frac{1-c}{1+c}=d\tan^2(\delta/2).
\]
The squared distances of the two same-role endpoint pairs are \(r^2+4ab\sin^2(\delta/2)\) and \(r^2+4(d-a)(d-b)\sin^2(\delta/2)\). The smaller of \(ab,(d-a)(d-b)\) is at most \((d^2-r^2)/4\): their expressions in \(a+b\) are \(((a+b)^2-r^2)/4\) and \(((2d-a-b)^2-r^2)/4\). Thus
\[
 s^2\le r^2+(d^2-r^2)\sin^2(\delta/2)
       <d^2\tan^2(\delta/2).
\]
This proves \(\delta\ge\tau\); for \(\delta<\pi/2\) the bound is strict. Equivalently, this bound can be read as a distance obstruction between same-role endpoints of two nearby crossing strict normals.

If the chords share an endpoint, the old \(\delta\ge\sigma\) remains valid. When \(\delta<\pi/2\) they cannot have opposite roles at that endpoint, since the other endpoint of one would be outside the other's strip; with the same role, the two other endpoints have distance exactly \(2d\sin(\delta/2)\). For \(\delta\ge\pi/2\) the estimate follows directly from \(s\le d\). In fact \(\tau>\sigma\) for \(x=s/d\in(0,1]\), since \(\sin(\arctan x)=x/\sqrt{1+x^2}>x/2\). Their lifted directions are distinct because an incident parallel pair would be identical, while disjoint parallel strict normals cannot cross. Summing the consecutive separation bounds and using \(T>AQ+BH\) proves the stated bound. Using a single disjoint pair instead gives the other inequality.

The extra disjoint-pair condition holds whenever the isolated chords do not all share an endpoint. In the two-bank ordering from batch 785, the first and last chord then differ in both indices, since both coordinates are weakly increasing. For an illustration of the stronger obstruction, take the ten-edge parameters (d=0.94,s=0.25) and two disjoint isolated chords. The old left side is approximately (2.94324), below \(\pi\); the new left side is approximately (3.21533), above it. This compares constraints on a parameter pair, not assertions of a geometric realization.
