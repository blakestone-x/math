# A diameter square cannot have even one side-parallel singleton

**Theorem.** In the 17-point Erdős–Pach setting, suppose the diameter graph consists of four disjoint edges with midpoint partition \(2+1+1\). Suppose the paired midpoint's four diameter endpoints form a square. If either singleton diameter is parallel to a square side, the configuration is not a counterexample. The case of a square with both singleton diameters oblique is not treated here.

A counterexample would have at most seven nondiameter squared levels from the \(132\) nondiameter pairs, hence a palette of at most eight squared levels. Normalize the square to \((\pm1,\pm1)\), put \(r=\sqrt2\), and call \(H\) a side-parallel singleton (take it horizontal). The [preceding square module](../two-one-one-square-two-side-parallel/README.md) proves that \(H\) has an axial center; it also excludes both singletons being side-parallel. Thus take the other singleton \(Q\) to be oblique. We use \(B_\pm=4\pm2r\), \(\kappa_\pm=r\pm1\), and call the positive absolute shift of \(H\) by \(t\). From the preceding module, \(0<t<1/4\) for a longitudinal center (along \(H\)) and \(0<t<1/2\) for a transverse center.

## 1. Square ears and the split of the two new levels

Any diameter endpoint is extreme, by maximizing the dot product in the direction determined by its mate (Cauchy–Schwarz gives a unique maximum). Thus a singleton endpoint does not belong to the square. It is in one of four ears such as the east ear \(x>1,|y|<1\): opposite-corner squared distance would otherwise be at least \(8\). The endpoint's *major* coordinate \(X>1\) is its unsigned coordinate along its ear direction, and its signed minor coordinate is the other Cartesian coordinate, in \((-1,1)\). Every singleton segment crosses both square diagonals, by the strict convex quadrilateral inequality for disjoint diameters given in the preceding module. Endpoints in adjacent ears have the same strict sign with respect to one diagonal, and endpoints in the same ear cannot cross both. Hence the two endpoints of \(Q\) are in opposite ears.

For an ear endpoint with major \(X\) and absolute minor \(Y\), its two near and two far squared distances to the square have the forms
\[
 (X-1)^2+1+Y^2\pm2Y,\qquad
 (X+1)^2+1+Y^2\pm2Y .
\]
The farthest square distance is \(<8\), so the maximum near value is \(<8-4X<4\); the minimum far value is \(>4\). Their pair gaps both equal \(4Y\). At \(Y=0\) each pair is a singleton label. We say such an endpoint is axial; otherwise it is nonaxial. Distinct off-square pairs of labels will be called *novel* if they did not already occur from \(H\) to the square.

There are already two near and two far levels from \(H\):
\[
 \begin{array}{c|c|c}
 &\text{near}&\text{far}\\ \hline
 \text{longitudinal}&B_-+t^2\pm 2\kappa_-t&B_++t^2\pm2\kappa_+t\\
 \text{transverse}&B_-+t^2\pm2t&B_++t^2\pm2t
 \end{array}
\]
in addition to square side 4 and diameter 8. Thus there is room for at most two novel labels. In fact **there is exactly one novel near label and one novel far label.** To prove this, suppose one band has no novel label. The full old pair in that band fixes the major and unsigned minor of any nonaxial endpoint in the band, by its mean and its gap. If both endpoints of \(Q\) are nonaxial, they therefore have equal majors and equal unsigned minors; either they form a side-parallel segment (same signed minor) or their midpoint is the square center (opposite signed minors). Both are forbidden. Two axial endpoints also give a side-parallel segment. There must be one axial and one nonaxial endpoint.

* For longitudinal \(H\), the axial endpoint must have major \(A=r+\epsilon t\), \(\epsilon=\pm1\), since its fixed-band singleton is old and \((A\pm1)^2+1\) is strictly increasing for \(A>1\). The nonaxial endpoint in the fixed band has \(Y=\kappa t\), \(\kappa=\kappa_-\) if the band is near, \(\kappa=\kappa_+\) if far. From the diameter equation its major is \(X=r-\epsilon t-\delta\), where \(\delta=2r-\sqrt{8-\kappa^2t^2}>0\). The fixed-band mean equation becomes \((2r-\kappa+\epsilon t)\delta=\kappa\epsilon t\), by cancellation of \(\delta^2\) using \(\kappa^2t^2=4r\delta-\delta^2\). The coefficient \(2r-\kappa+\epsilon t\) is positive even if \(\epsilon=-1\), so \(\epsilon=-1\) is impossible. For \(\epsilon=1\), use \(\delta<\kappa^2t^2/5\), because \(2r+\sqrt{8-\kappa^2t^2}>5\) for \(t<1/4\). Then \((2r-\kappa+t)\kappa t<(11/4)(5/2)(1/4)<5\), so the left side is strictly less than \(\kappa t\), again impossible.
* For transverse \(H\), the nonaxial endpoint in the fixed band has \(X=r,\ Y=t\), so its axial mate has \(A=r-\delta\), with \(\delta=2r-\sqrt{8-t^2}<t^2/5\) for \(t<1/2\). In each band its axial label lies just below the base \(B_\pm\), at a distance smaller than \(2(r+1)\delta<t^2\). The lower old label is \(B_\pm-2t+t^2\), whose deficit \(2t-t^2\) is larger than \(t^2\). Thus the mate needs a novel label in both bands, contradiction.

This proves the split. In particular all eight palette levels are saturated by the fixed square-to-endpoint distances, with exactly three near and three far values. Every cross-distance between \(H\) and \(Q\) is an existing label.

We will also use the following simple fact. **A nonaxial ear endpoint cannot share both singleton labels of an axial ear endpoint from its two bands.** These are shape comparisons, so the ears need not be the same. If the nonaxial point \((X,Y)\), with \(0<Y<1<X\), attained the axial point's near and far labels from major \(A>1\), their two equations would be
\[
 (X-1)^2+(1+\sigma Y)^2=(A-1)^2+1,\quad
 (X+1)^2+(1+\tau Y)^2=(A+1)^2+1 .
\]
If \(\sigma=\tau\), subtraction gives \(X=A\) then \(Y=2\) or zero, impossible. If \(\sigma=-\tau\), subtraction gives \(X-A=\sigma Y\) then the first equation gives \(Y=-\sigma A\), also impossible.

## 2. Longitudinal \(H\): complete analytic exclusion

Every nonaxial endpoint of \(Q\) must use the novel label in each band. To check this, if its far pair is entirely old, it has \(Y=\kappa_+t\) and \(X=r-e,\ e>0\), with
\[
 e(2\kappa_+-e)=(\kappa_+^2-1)t^2.
\]
Since \(e<r-1<1/2\), this implies \(e<(21/17)t^2<t\). Its near mean is \(B_-+t^2+4e\); equality between one of its two near values and an old near value forces \(2e=(\mu\kappa_- -\sigma\kappa_+)t\), with signs \(\mu,\sigma\). This is either negative or at least \(2t\), impossible. If instead its near pair is entirely old, \(Y=\kappa_-t,\ X=r+e\) and \(e(2\kappa_-+e)=(1-\kappa_-^2)t^2\); again \(e<(4/3)t^2<t\). Its far mean is \(B_++t^2+4e\), and matching an old far value forces \(2e=(\nu\kappa_+ -\tau\kappa_-)t\), likewise impossible. In either case the other band would need two novel values contrary to §1.

If both endpoints are nonaxial, they must choose different old labels in **each** band; choosing the same old label in one fixes the same \(X,Y\) there and gives a side-parallel segment or midpoint zero. Call the two unsigned minors \(Y_1,Y_2\). In either band, when the novel value lies *outside* the old pair interval, the absolute *difference* of \(Y_1,Y_2\) is \(\kappa_\pm t\) from the old pair gap. When the novel value lies *inside*, their *sum* is \(\kappa_\pm t\). Since \(\kappa_+>\kappa_->0\) and both minors are positive, the only possibility is near outside and far inside; consequently \(\{Y_1,Y_2\}=\{rt,t\}\).

Order so \(Y_1=rt\), and let \(\mu,\nu\) be its old near/far signs. Writing \(S=X_1+X_2,\ X_1-X_2=D t\), the differences of far and near means give \(D=(\nu\kappa_+-\mu\kappa_-)/2\). The difference of near means alone gives
\[
 D(S-2)+t=2\mu\kappa_- ,
\]
since \(Y_1^2-Y_2^2=t^2\). The diameter equation gives \(S=2r-\delta\) with \(0<\delta<\kappa_+^2t^2/5\), because the absolute minor difference is either \(\kappa_-t\) or \(\kappa_+t\). If \(\mu=\nu\), then \(D=\mu\), forcing \(t=\mu\delta\), impossible. If \(\nu=-\mu\), then \(D=-\mu r\), forcing \(t=\mu(2-r\delta)\) using \(\kappa_+\kappa_-=1\), also impossible in \(0<t<1/4\).

If one endpoint of \(Q\) is axial, it cannot use both novel levels, by the final fact in §1 and the use of both novel levels by its nonaxial mate. If one of its two labels is old, the axial major is \(A=r+\epsilon t\), and both labels are old. We give the elementary sign check for this case. For the nonaxial mate put \(X=r-\epsilon t-\delta\), \(Y>0\), with \(Y^2=4r\delta-\delta^2\) by the diameter equation. The two old-level requirements are
\[
 (\kappa_+ +\epsilon t)\delta+\sigma Y=(\mu+\epsilon)\kappa_-t,\qquad
 (\kappa_- +\epsilon t)\delta+\tau Y=(\nu+\epsilon)\kappa_+t.
\]
These follow by expanding the ear distances and cancelling \(Y^2\) with \(4r\delta-\delta^2\); all sign variables range over \(\{\pm1\}\). If \(\sigma=\tau\), subtraction and \(\delta>0\) leave just three possibilities for the resulting pair \((\delta,Y/\delta)\):
\[
 (\kappa_-t,\ \kappa_-+t),\quad
 (\kappa_+t,\ \kappa_+-t),\quad
 (2t,\ 2r-t).
\]
They correspond respectively to \((\epsilon,\mu,\nu)=(+,+,-),(-,+,-),(-,-,-)\). If \(\sigma=-\tau\), addition forces \(\epsilon=+1\) and \(\delta=Ct/(r+t)\) for \(C=\kappa_-,\kappa_+,2r\); in these three cases the equations give \(Y/\delta=\kappa_-+t,\ \kappa_++t,\ 2+t/r\), respectively. But every case has \(\delta(1+(Y/\delta)^2)<4r\), contradicting the diameter equation. For example, the same-sign cases bound this product by \((1/8)(1+(3/4)^2),\ (5/8)(1+(5/2)^2),\ (1/2)(1+3^2)\), respectively, all \(<11/2<4r\). The opposite-sign cases bound it by the first of those, \((5/11)(1+(11/4)^2)\), or \((1/2)(1+(2+2/11)^2)\), respectively. These are also \(<11/2\). This finishes longitudinal \(H\).

## 3. Transverse \(H\): two small exact algebraic checks

Normalize \(H\)'s endpoints to \((\pm r,t)\). A nonaxial \(Q\) endpoint using an entire old near or far pair then has \(X=r,Y=t\) and uses both full old pairs. Call it *standard*. Every nonaxial nonstandard endpoint uses both novel values.

There cannot be two standard endpoints in the oblique pair, because equal \(X,Y\) yield either a side-parallel pair or midpoint zero. Nor can there be two nonaxial nonstandard endpoints. They must then choose different old near signs and different old far signs, as in §2. Since both old pair gaps now equal \(4t\), the two novel levels must be either both outside their respective old pair intervals (so \(|Y_1-Y_2|=t\)), or both inside (so \(Y_1+Y_2=t\)); one of each would give an impossible equality of positive minors' sum and difference. With \(\mu,\nu\) the first endpoint's old near and far signs, major difference is \(X_1-X_2=(\nu-\mu)t/2\) from the pair means. The near mean identity is
\[
 (X_1-X_2)(X_1+X_2-2)+Y_1^2-Y_2^2=2\mu t.
\]
If \(\mu=\nu\), this would give \(|Y_1^2-Y_2^2|=2t\), impossible whether both outside or both inside because \(Y_i<1\) and \(0<t<1/2\). Otherwise \(\nu=-\mu\) gives \(|Y_1^2-Y_2^2|=(X_1+X_2)t>2t\), also impossible.

### 3a. One standard endpoint

A standard endpoint in a horizontal ear that is not already in \(H\) has minor \(-t\). Its distance to the other fixed \(H\) endpoint would then have square \(8+4t^2>8\). Thus a standard endpoint of \(Q\) is vertical; a reflection in the vertical axis allows its horizontal coordinate to be \(t\). Its distances to \(H\) include \(M=4+2t^2\) whether it is north or south. Since \(4<M<B_++t^2-2t<8\), \(M\) is necessarily the novel far label. Its axial mate would require both novel labels (by the transverse axial-mate calculation in §1), but its far label \((r-\delta+1)^2+1\) with \(\delta<t^2/5\) is larger than \(M\). So its mate is a nonaxial nonstandard endpoint of major \(X\) and minor magnitude \(Y\).

That mate's far pair is \(\{M,B_++t^2+2\nu t\}\) with \(\nu=\pm1\). The gap forces \(Y=(2r-t^2+2\nu t)/4\), and its lower far value equals \(M\). With mate signed minor \(\zeta Y\), \(\zeta=\pm1\), subtract this far equality from the diameter equation \((X+r)^2+(\zeta Y-t)^2=8\) to obtain
\[
 X=\frac{7+(1-Y)^2-M-(\zeta Y-t)^2}{2(r-1)}.
\]
Its near pair contains one old label as well, so \((X-1)^2+(1+\sigma Y)^2=B_-+t^2+2\mu t\) for signs \(\sigma,\mu\). Substitute the formulas for \(X,Y\) in the diameter equation and this old near equation, then take the monic gcd in \(\mathbb Q(r)[t]\) for each of the 16 sign choices. The exact checker returns 12 units, 2 copies each of \(t^2\pm2t-2r\). These quadratics are strictly negative for \(0<t<1/2\), so there is no common root.

### 3b. No standard endpoint

The only remaining oblique choice has one axial endpoint and one nonaxial nonstandard endpoint. The axial endpoint cannot use both novel values as its mate uses both novel values and the final fact of §1 applies. It cannot use both old values either: subtracting the old near mean from the old far mean would give \(A-r=(\nu-\mu)t/2\), and substituting this into its near equality is impossible (if signs agree, \(t^2+2\mu t=0\); if they disagree, \(-\mu(r-1)=\mu\)). Thus exactly one label of the axial endpoint is old, of band \(b\in\{\pm1\}\) (near means \(b=-1\)) and sign \(\mu\). Its major \(A=r+a\) satisfies
\[
 F=a^2+2(r+b)a-t^2-2\mu t=0 .
\]
In the opposite band, the nonaxial mate shares the axial novel value \((A-b)^2+1\), and uses one old value \(B_{-b}+t^2+2\nu t\). Take the signed minor \(y\) for which the novel value is \((X-b)^2+(1+y)^2\); subtracting the two mate values gives \(y=-b a+(\mu-\nu)t/2\). In band \(b\), the mate must take the *other* old label \(B_b+t^2-2\mu t\) to avoid sharing both axial values. If it uses minor sign \(\xi y\) for that old label, subtracting the shared novel value gives \(X=A-b\mu t-\frac b2(\xi-1)y\).

The diameter equation \((X+A)^2+y^2=8\) and shared novel equation \((X-b)^2+(1+y)^2=(A-b)^2+1\) give two polynomials \(D,G\) in \(a,t\). To eliminate \(a\), reduce each modulo the monic quadratic \(F=a^2+B a+C\) to \(v(t)+u(t)a\). If that remainder vanishes at an actual root of \(F\), its norm \(v^2-Bvu+Cu^2\) must vanish (it is the product over the two roots, including multiplicity). The checker computes the gcd of these two norm polynomials for all 16 sign quadruples \((b,\mu,\nu,\xi)\). The gcds are 12 copies of \(t\) and 2 each of \(t(t\pm2r)\); none has an admissible root \(0<t<1/2\).

The checker uses rational pairs \(p+q\sqrt2\) with a common positive denominator and polynomial arithmetic, then Euclidean monic gcds. Its scopes of 16 and 16 sign choices are independent, with no graph, coordinate, or palette search beyond the analytic reductions just given. This finishes the transverse case and the theorem.
