# Symmetric nonregular diameter pentagons: both minimum-site leaves must be mirror mates

**Theorem.** Let a planar set of diameter one determine at most eight distances, with a nonregular symmetric diameter five-cycle trunk in the **maximum fixed-deficit** half. Suppose both of its minimum-deficit sites support a diameter leaf. Then those two leaves are reflected copies across the trunk's axis. In particular, opposite orientations of the same unordered spoke gaps are impossible. No size or cover-number assumption is needed once both leaves are present.

By the [shape reduction](../c5-nonregular-shape-and-finite-support.md) the trunk, in diameter-edge order, is
\[
 X_0=(0,0),\ X_1=(C,T),\ X_2=(h,-1/2),\ X_3=(h,1/2),\ X_4=(C,-T),
\]
where \(T_*=(\sqrt5-1)/4<T<1/2\), \(C=\sqrt{1-T^2}\), \(k=1/2+T\), \(w=\sqrt{1-k^2}\) and \(h=C-w\). The minimum deficit \(\beta\in(0,\pi/5)\) occurs at \(X_2,X_3\), with \(\cos\beta=k,\ \sin\beta=w\). Old nonunit squares in increasing order are \(B=1-2T,\ D_c=h^2+1/4,\ D_0=4T^2\). By the mandatory consecutive three-leaf witness, this theorem applies in particular when the diameter vertex-cover number is at least four and the fixed site has no leaf.

## 1. The short spokes force mated gaps

Write the two leaves as
\[
 M=(h+\sin x,\,-1/2+\cos x),\qquad
 N=(h+\sin y,\,1/2-\cos y),\qquad 0<x,y<\beta .
\]
Each lies in the open arc between its two unit spokes. The two spoke-gap angles at \(X_2\) are \(x,\beta-x\); the pair at \(X_3\) is \(y,\beta-y\). All four lengths are strictly below the smallest old one. Write also
\[
 R(x)=|M-X_0|^2=D_c+1+2h\sin x-\cos x,\qquad
 L(x)=|M-X_4|^2=1+B-2w\sin x-B\cos x.
\]
The corresponding \(N\) squares are \(R(y)\) and \(L(y)=|N-X_1|^2\). On \((0,\beta)\) the first function increases strictly from \(D_c\) to 1. The second decreases strictly from 1 to \(D_0\): its derivative is \(-2w\cos x+B\sin x<0\), since \(\cos x\ge k,\ \sin x\le w\) and \(B<2k\). In particular each \(L\) value is a novel *long* label.

If the two unordered gap sets share a length, they are equal since each angular pair sums to \(\beta\). With neither leaf axial, disjoint gap sets would spend four novel short labels, leaving no space for even one long \(L\). With one axial and one nonaxial their short sets would be disjoint, spending three novel short labels. Then both long values would have to coincide, which by strict monotonicity forces \(x=y\) and both axial, a contradiction. Both axial is an equal pair already. Thus either \(y=x\) (genuine mirror mates) or \(y=\beta-x\) with \(x\ne y\).

## 2. Complementary orientation is impossible

Exchange the two sites by reflection to suppose \(x<y=\beta-x\). Here \(L(x)>L(y)>D_0\) are distinct novel long values and the two short labels are distinct. Thus the entire eight-label palette is measured. We have the useful strict inequality
\[
 R(t)<L(\beta-t)\qquad(0<t<\beta).
\]
Indeed \(L(\beta-t)-R(t)\) has cosine coefficient \(4k^2-2k-1>0\) and sine coefficient \(2(2kw-C)<0\). For the latter sign, \((2kw)^2-C^2=-4k^4+5k^2-k-3/4\), which is zero at the regular endpoint \(k_*=(1+\sqrt5)/4\) and strictly decreasing for \(k\ge k_*>4/5\) (differentiate twice, noting its first derivative is already negative at \(4/5\)). Both signs give a strictly negative derivative on \((0,\beta)\), and the difference vanishes at \(t=\beta\). This proves the inequality.

Now \(D_c<R(x)<L(y)<L(x)\), so **\(R(x)=D_0\)** is its only possible measured label. Next \(D_0<R(y)<L(x)\), forcing **\(R(y)=L(y)\)**. Put \(K=D_c+1-D_0\) and \(U=1+4h^2\). From \(\cos x-2h\sin x=K\), the choice \(\sin x+2h\cos x>0\) gives
\[
 J=\sqrt{U-K^2},\qquad
 \cos x=(K+2hJ)/U,\qquad \sin x=(J-2hK)/U.
\]
This reconstructs \(x\) as directed intervals without any degenerating denominator. Angle subtraction gives \(y=\beta-x\). Test \(R(y)=L(y)\), the strict angular domain, and
\[
 |M-N|^2=(\sin x-\sin y)^2+(\cos x+\cos y-1)^2
\]
against the complete palette \(B,D_c,D_0,1,S_x,S_y,L(x),L(y)\).

To certify the upper boundary without subtracting a vanishing gap, \(x<\beta/2\) requires \(R(\beta/2)>D_0\). With \(p=\cos(\beta/2)\), direct cancellation gives
\[
 \frac{R(\beta/2)-D_0}{w}
 = w\left(\frac{6T+4}{3/2+T}+\frac{1}{2(1+p)(3/2+T)}\right)-2C+\frac{h}{p}.
\]
Here \(w>0\) in the open domain, and the right-hand side is nonsingular when \(T\) approaches \(1/2\). Thus the checker may reject a box when this outward expression is nonpositive, retaining all other boxes for the root/membership tests. The exact directed cover takes **125 cells** at maximum depth 8 and rejects all of them. No complementary pair survives.

## Corollary for a nonaxial mirror pair

The two shared-short and two long squares of a nonaxial mirror pair actually fill the palette even without complementary orientation. Indeed for \(y=x\),
\[
 |M-N|^2=(2\cos x-1)^2>D_0,\qquad |M-N|^2>L(x)
\]
for \(0<x<\beta\). The latter difference is \(2w\sin x-(4\cos x+B)(1-\cos x)\). With \(t=\tan(x/2)\), the function \((4\cos x+B)t\) is strictly increasing on \(0<t<\tan(\pi/10)<1/3\): after multiplying by the positive denominator, its derivative is \((4+B)+(2B-16)t^2+(B-4)t^4>0\). At \(x=\beta\) its value is \(2w\). The difference is consequently positive throughout the open arc. Thus the two distinct new long squares \(L(x),|M-N|^2\), together with the two shared novel shorts, give all four new labels.

## Replay

Place the directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The short-middle file contributes only digest-pinned directed arithmetic. A surviving box at the depth limit is a hard failure. No sampling or assumed algebraic root isolation is used. The theorem gives mate constraints, not an exclusion of all mirror-pair configurations.
