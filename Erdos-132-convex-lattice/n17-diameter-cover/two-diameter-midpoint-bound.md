# The midpoint bound for two disjoint diameters

Let \(A_0,A_1,B_0,B_1\) be four distinct planar points such that \(|A_0-A_1|=|B_0-B_1|=1\), and each cross distance \(|A_i-B_j|\le1\). Their two segment midpoints have distance strictly less than \(1/2\). Equivalently the sum of the four cross squared distances is strictly less than 3.

Write \(p\) for the midpoint difference, \(s=|p|^2\), and \(u,v\) for the two directed unit vectors. The four cross displacement vectors, up to sign, are \(p\pm q,p\pm r\), where \(q=(u+v)/2,r=(u-v)/2\). The two half-vectors are orthogonal with squared lengths \(A,B\) satisfying \(A+B=1\). If one is zero, comparing both signs of the other gives \(s=0\). Otherwise use their normalized axes for coordinates \(p=(x,y)\). The four length constraints give
\[
 s+2\sqrt A\,|x|\le B,\qquad s+2\sqrt B\,|y|\le A.
\]
In particular \(A,B\ge s\), and squaring the two bounds and adding gives
\[
 4ABs\le B(B-s)^2+A(A-s)^2
       =(1-s)^2+AB(4s-3).
\]
Thus \(3AB\le(1-s)^2\). Also \(AB-s(1-s)=(A-s)(B-s)\ge0\), so \(3s(1-s)\le(1-s)^2\). Since \(s\le1/2\), division gives \(s\le1/4\).

If \(s=1/4\), both bounds are equalities and one of \(A,B\) is \(s\). For example if \(A=s=1/4\), the second coordinate bound forces \(y=0\) and \(|x|=1/2=\sqrt A\). Then \(p=q\) or \(p=-q\), so one cross distance is zero, contrary to distinctness. The other case is symmetric. Finally the sum of the four cross squares is \(4s+2(A+B)=4s+2<3\).

No angle ordering, cycle theorem, or distance-frequency assumption is needed.
