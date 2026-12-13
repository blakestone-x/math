# The hinge diagonal at exactly the third distance

This is the $PV=d$ part of the [slot proof](theorem.md). We use the [oriented coordinates and inequalities](geometry.md) there. An inward use $Q\to P$ is by a single $X=X(\theta)\in E$ with $PX=d$, $\theta_0<\theta<\beta$; the reflected inward use $U\to V$ is by $W=Z(\phi_W)$ with $WV=d$, $\phi_0<\phi_W<\alpha$. In the first part we do not assume both uses.

## 1. Each single can give one degree unit

Suppose $XZ=d$ with $Z\in B$ supported by $U$. By (G2), $\phi<\alpha$ since $XZ(\alpha)<d$ by strict convexity on $UP$ ($XU\le d$, $XP=d$). Unless $Z=J'$, we have $ZV\le d$ and $ZP\le d$ by the support order. Also $XV\le d$. Thus $P,V,X,Z$ have all distances at most $d$ and disjoint diameters $PV=XZ=d$, which have to cross strictly. This is impossible. In fact $X$ is on the same open side of $PV$ as $Q,U$: from $Q$ its ray has angle below that of $QV$, with $QP$ above. To meet line $PV$ on this ray one must go past $V$ on that line, where the distance to $Q$ is strictly larger than $D$ by $QV=D>QP$. Likewise $Z$ is on the same open side, by viewing it from $U$.

If $X$ has two $B$ neighbors at $d$, use the middle test M (5) with these and $P$ as targets. A middle $P$ forces both neighbors supported by $U$ ($PU=D$); a middle neighbor requires a unit partner farther than one from $P$, i.e. $U$. The only possible such neighbor is $J'$, and it cannot be middle since $VJ'=1$, $VP=d$ and $V$ sees the other neighbor within one. Hence
\[
                         z_X=2-\deg_{d,B}(X)\ge1.              \tag{E1}
\]
Reflect for $W$. This covers the two ordinary inward charges before the extra payment requested by a selected hinge junction. Simultaneous ordinary debits when only (E1) is used are checked separately in the main proof.

## 2. The extra unit when $J$ and both inward uses are present

Suppose $J,X,W$ are selected. We prove $z_X=2$ and that $X$ does not spend a degree unit on $Q\to R$. Here $J'$ is absent. Any $B$ neighbor $Z$ of $X$ at $d$ must be supported by $V$: a common support $Q$ is excluded by 1963 in the matching restriction, and otherwise $ZQ,ZV\le d$ would put $X(\beta)$ strictly in that $d$-disk, $J$ weakly in it and $X$ strictly in it. For the last assertion, a disk of radius $d<1$ cuts the unit circle in a short arc, and $X$ is strictly between $J$ and $X(\beta)$ on it. Such a $Z$ with $VZ=1$ has $UZ,PZ\le d$ by absence of $J'$ and nonadjacency of $P,V$ as supports.

Here is the promised exclusion:
\[
 \text{if } VZ=1,\quad UZ,PZ\le d,\quad QZ\le1,
 \quad VZ\text{ lies on the }U\text{ side of }VQ,
 \quad\text{then }XZ<d.                                      \tag{E2}
\]
The ray-side condition holds for $C_V$ by clipping and also for the active $R$ by order. The latter additional candidate is important for avoiding a second debit.

Reflect $W$ across the internal bisector of $QU,QV$ to $N$. Thus $VN=1$, $UN=d$, and $VN$ makes angle $\phi_W$ from $VQ$ toward $VU$. The reflection of $X$ is $X'=X(\beta-\theta)$. We claim
\[
                         \theta_0<\beta-\theta<\omega.
\]
For the strict lower end use $PX=PV=d$ and $z=\alpha/2$ to obtain
\[
 \sin(\beta+z)-\sin(\theta+z)
   =\frac{(D-1)(D+1-x^2-\delta)}{2Dx}
   \ge\frac{D-1}{2x},
\]
using $x^2\le d^2=1-\delta$. On this angular interval the derivative of sine is at most $\sqrt{1-x^2/4}$ by $PX=d$. Compare the secant estimate for $\theta_0$ in §1 of the geometry appendix, using $D>x^2$. The upper end follows from $\beta<\omega$. Since $W$ satisfies $WV=d$, reflected (G2) now gives
\[
                     XN=X'W<JW\le d .                           \tag{E3}
\]

At $V$, put $\zeta=\angle QVZ$. From $QZ\le1$ we have $\zeta\le\omega$, whereas $\angle QVU=\pi/2-\beta/2>\omega$. Thus $UZ\le d=UN$ forces $\zeta\ge\phi_W$. Also $P$ is on the opposite side of $VQ$ from $X,Z$ by $\theta<\beta$ and the active order. Both $VP,VX$ are acute to $VQ$ by $PQ<D$ and $XQ<D$. Hence the sums of angles through $VQ$ are the smaller angles, and
\[
   \angle PVZ\le\arccos(1/(2d))
       <\arccos(XV/(2d))=\angle PVX
\]
by $VP=PX=d,\ VZ=1,\ PZ\le d,\ XV<1$. Therefore the rays occur in the order
$VP,VQ,VN,VZ,VX$, possibly $VN=VZ$ as rays. This proves $XZ\le XN<d$ by (E3), completing (E2).

Consequently $X$ has no $B$ neighbors at $d$. A simultaneous ordinary degree charge on $Q\to R$ at this central $X$ would require a good slot ($VR=1$), since a bad one is on the ordinary wing. But (E2) applies also with $Z=R$, as $UR,PR\le d,\ QR\le d$. This proves the claimed two free units. Reflection supplies them at $W$ when $J'$ instead is present.
