# Symmetric four-point anchors: degree 12 by independent sum rows and cancellation

**Theorem.** Every symmetric gap ratio \(t=b/a\) in a planar set with at least 17 points and at most eight distances is a zero of a nonzero integer polynomial of degree at most 12 and coefficient \(\ell_1\)-norm at most \(30{,}000C^3\), where \(C=35\,389\,440\). This uses the exact certificates of the [degree-24 reduction](symmetric-affine-projection-degree24.md) and [finite-field exclusion](symmetric-four-finite-algebraic.md), but requires no new computation.

If there is any five-point line, even away from the symmetric anchors, the [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) makes the ratio the square root of a quotient of two positive integer squared lengths at most 16. The resulting quadratic has norm at most 32. Otherwise assume a ratio \(\tau\) avoids all the asserted polynomials. In particular it is outside the 941 low-rank and pairwise affine ratios, so the palette flat has full rank. It is outside the [14 low-color exceptions](symmetric-moving-colors.md) and any nonzero quadratic of coefficient norm at most 270.

## Two independent sum rows

Denote the four old squared lengths \(A=1,B=t^2,C_0=(t+1)^2,D=(t+2)^2\). For a tuple, let \(V\) be the integer coefficient vector indexed by all eight palette labels in \(r_0+r_3-r_1-r_2\). The sum equation is equivalent to
\[
 K\cdot {\bf r}=0,\qquad K=2V-e_D+e_B,
\]
because \(D-B=4(1+t)\). Both \(V\) and \(K\) have coordinate sum zero. The map from known-color coefficient vectors of sum zero to polynomials in \(t\) is injective: the only linear relation among \(1,t^2,(t+1)^2,(t+2)^2\) is proportional to \((-2,1,-2,1)\), whose coordinate sum is nonzero.

Assume the variable portions of the sum rows have rank at most one. Each noncentral tuple uses at least two new colors outside the 14 exceptions. Its variable portion is nonzero and has all nonzero entries of magnitude 2 in \(K\): in a strict tuple the four colors are distinct, and at either tied midpoint the repeated color cancels, leaving a difference of two colors. Centered tuples using no new color are already excluded; otherwise their nonzero variable entries in \(K\) have magnitude 4. For two parallel variable coefficient rows the proportionality \(\lambda\) is thus \(\pm1\) between noncentral tuples, and \(\pm2\) from a noncentral tuple to a centered one. The known-color part of \(K'-\lambda K\) gives a polynomial of degree at most 2 and norm at most \(9(10+2\cdot10)=270\). Compatibility at \(\tau\) makes it vanish, so it must vanish identically. Injectivity on sum-zero coefficient vectors gives \(K'=\lambda K\) on all eight labels. The coordinates at \(B,D\) are odd in every \(K\); thus \(\lambda=\pm2\) is impossible and there is no centered profile.

There is at least one noncentral tuple: otherwise all 13 off-line points would lie on the perpendicular bisector, contrary to no five collinear. The preceding reduction shows all noncentral tuples lie in at most two classes, with full sum vectors \(V,V'\), where in the opposite class
\[
 V+V'=e_D-e_B.
\]
A fixed strict sum vector gives at most one noncentral orbit: the two outer colors and the two inner colors are specified, and their orders are fixed by being on the right half-plane. A fixed tied sum vector gives at most two noncentral orbits, one per tied midpoint, since its two specified radii determine the remaining radius at each midpoint. If both opposite classes are tied, both vectors are single differences. Their nonzero variable parts cancel, so the classes must be \(e_U-e_B\) and \(e_D-e_U\) for one unknown \(U\). For \(V=e_U-e_B\) the farther tied midpoint is impossible: \(r_1=B=t^2\), but at this midpoint \(r_1-r_2=t(t+1)\), giving \(r_2=-t\). Therefore even in the two-tied-class case at most three noncentral orbits survive. Any class absent only reduces the count. With at most four points per orbit and no centered profiles this gives at most twelve off-line points, contradiction.

Hence at least two variable sum rows are independent. Choose both in a full-rank Cramer basis of four rows. They have constant variable coefficients and degree-2 right-hand sides; at most two remaining rows are difference rows with degree-1 variable coefficients and degree-3 right-hand sides. The pivot determinant \(\Delta\) has degree at most 2, every palette numerator over \(\Delta\) has degree at most 4, and every horizontal numerator over \(2\Delta\) has degree at most 4, including reflected profiles.

## The stationary edge polynomial

For one pair of points write their first squared radii \(r=R/\Delta,\ s=S/\Delta\), horizontal coordinates \(x=X/(2\Delta),\ y=Y/(2\Delta)\), and an assigned palette color \(c=E/\Delta\). The respective squared heights are \(h=r-x^2,\ k=s-y^2\). The necessary edge square condition
\[
\big((x-y)^2+h+k-c\big)^2=4hk
\]
has the following numerator after canceling the terms \(4x^2y^2\) and clearing \(\Delta^3\):
\[
 P=\Delta\big((R+S-E)^2-4RS\big)-(R+S-E)XY+RY^2+SX^2.
\]
Its degree is at most 12. The bounds from the earlier Cramer proof, \(\|\Delta\|_1\le C\), \(\|R\|_1,\|S\|_1,\|E\|_1\le9C\), and \(\|X\|_1,\|Y\|_1\le25C\), give
\[
 \|P\|_1\le(1053+16875+11250)C^3=29178C^3.
\]
Hence actual equality forces \(P\equiv0\) under our assumption on \(\tau\).

There is no lost sign condition. Lift the actual positive square-root signs into the rational-function extension, as in the earlier proof. If the square identity is identically true, its two sign branches are distinct at \(\tau\), since both actual heights are strictly positive. The branch matching the actual equality must therefore hold identically for the chosen roots. Thus every assigned pair distance transfers to the certified finite-field overcount, which has no survivors. This contradiction proves the claimed degree and norm bounds.
