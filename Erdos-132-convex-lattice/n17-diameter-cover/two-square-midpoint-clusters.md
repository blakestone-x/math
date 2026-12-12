# Two square midpoint clusters force at least nine endpoint distances

**Proposition.** Suppose the diameter graph induced on eight planar points is exactly four disjoint edges. Suppose their midpoints form two distinct clusters of size two, and the two diameter directions in each cluster are perpendicular. Then the eight points determine at least nine distances. In particular the two-square instance of midpoint partition \(2+2\) cannot occur in the 17-point eight-distance residual. No alignment of the displacement with either square is assumed.

Scale the diameter to 2. Each cluster's four endpoints form a square with unit circumradius, with the diameter edges its two diagonals. Relative to their respective centers, write the two vertex sets as the fourth roots of unity and their rotation by \(\theta\). Relabeling a square cyclically and choosing orientation of the plane permits \(0\le\theta\le\pi/4\). If \(\theta=0\), a pair of parallel diameter directions from the two distinct centers gives cross-difference vectors of the form \(m\pm2u\) with \(|u|=1\) and the nonzero center displacement \(m\). Their mean squared norm is \(|m|^2+4>4\), impossible. Thus \(0<\theta\le\pi/4\).

## Four cross-difference orbits, separated by the old side length

Put \(z=\theta/2\), \(c=\cos z\), and \(s=\sin z\). The differences from one centered square to the other are the four quarter-turn orbits of
\[
 e^{i(\theta+k\pi/2)}-1=2i\,e^{i(z+k\pi/4)}\sin(z+k\pi/4),\qquad k=0,1,2,3.
\]
After using the direction of the \(k=0\) difference as the first axis, the radii of the two axial orbits are \(r_1=2s,r_4=2c\), and those of the two orbits rotated by \(\pi/4\) are \(r_2=\sqrt2(c-s),r_3=\sqrt2(c+s)\). Since \(0<z\le\pi/8\),
\[
 r_1\le r_2<r_3\le r_4.
\]
The difference set is invariant under the symmetries of the axial square, so for counting the cross distances we may take \(m=(x,y)\) with \(x\ge y\ge0\) and \(x>0\). The cross distance to the axial difference \((r_4,0)\) is strictly less than 2. Its horizontal projection gives \(x+r_4<2\), hence \(|m|\le\sqrt2x<2\sqrt2(1-c)\). Also \(s>3(1-c)\), since \(s/(1-c)=\sqrt{(1+c)/(1-c)}\) and \(c\ge\cos(\pi/8)>4/5\). It follows that all cross lengths in the two low orbits are at most \(r_2+|m|<\sqrt2\): indeed
\[
 r_2+|m|<\sqrt2(2-c-s)<\sqrt2 .
\]
All cross lengths in the two high orbits exceed \(\sqrt2\), since
\[
 r_3-|m|>\sqrt2(3c+s-2)>\sqrt2 .
\]
Thus the two bands are disjoint, and the old square side \(\sqrt2\) is absent from both. The diameter 2 is absent from the cross lengths by hypothesis.

## Counting within the bands

Each axial orbit has squared-distance offsets \(\pm2r x,\pm2r y\) about its common base \(|m|^2+r^2\); each rotated orbit instead has offsets \(\pm\sqrt2r(x+y),\pm\sqrt2r(x-y)\). If \(0<y<x\), the axial orbit in each band has four distinct lengths, which is already sufficient.

If \(y=0\), the high axial orbit is an arithmetic triple of squared lengths with consecutive gap \(2r_4x\). The high rotated orbit gives two different squared lengths with gap \(2\sqrt2r_3x\). The ratio of these gaps is \(1+\tan z\in(1,2)\), so the two values cannot both belong to the triple. The high band therefore has at least four lengths, while the low axial orbit has three.

If \(x=y>0\), the high rotated orbit is an arithmetic triple with consecutive gap \(2\sqrt2r_3x\), and the high axial orbit gives two values with gap \(4r_4x\). Their ratio is \(2/(1+\tan z)\in(1,2)\), again preventing containment. Here the low rotated orbit has three lengths. In all cases there are at least seven distinct cross lengths, in addition to the distinct old side length and diameter. This proves the proposition.
