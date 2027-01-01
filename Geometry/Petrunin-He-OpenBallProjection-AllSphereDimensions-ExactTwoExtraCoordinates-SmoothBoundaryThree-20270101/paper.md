# Smoothly embedded balls with open projection onto every sphere: exact two-coordinate threshold

Blake Stone — January 1, 2027

## 1. The dimension classification and exact prior

Let \(D^k\) be the closed Euclidean unit ball in \(\mathbb R^k\) and \(S^n\) the unit round sphere in \(\mathbb R^{n+1}\). Consider an embedding
\[
 E:D^{n+m}\longrightarrow S^n\times\mathbb R^m,\qquad
 P=\operatorname{pr}_{S^n}\circ E.
\]
We require \(P\) to be open for the relative topology of the closed domain and the topology of the entire sphere. Because the domain is compact and the sphere connected, any such open map is automatically surjective.

**Theorem A.** For integers \(n\ge1,m\ge0\), an embedding with this open-projection property exists if and only if \(n\ge2\) and \(m\ge2\). In the existence range it can be chosen to be a smooth embedding of the actual standard closed smooth ball, not a product of disks with corners. Two vertical coordinates suffice in every sphere dimension, and one never suffices.

**Theorem B.** Topologically, the exact same dimension range as in Theorem A admits an embedding with both ball and boundary projections open. If \(n\ge2,m\ge3\), one can in addition make the restriction of \(P\) to the smooth boundary \(S^{n+m-1}\) open (and hence a smooth open surjection, null-homotopic by its extension over the ball). This conclusion at \(n=m=2\) is precisely the stronger theorem already proved by Zixuan He; we do not assert the extra **smooth** boundary property for \(n\ge3,m=2\). The topological assertion in that range follows by suspending He's original embedded four-ball with its open boundary projection.

The original topological question for \(n=m=2\) was asked on MathOverflow in 2011, [question 54568](https://mathoverflow.net/questions/54568/open-map-d%E2%81%B4-%E2%86%92-s%C2%B2), and restated in Anton Petrunin, *A gallery of open problems in geometry that keep me puzzled and amused*, §14, [arXiv:2510.11908v2](https://arxiv.org/pdf/2510.11908v2#page=9), Arnold Mathematical Journal 12(3) (2026), 102–121, DOI 10.56994/ARMJ.012.003.004. That two-dimensional target problem is **not new here**. Zixuan He's *A smoothly embedded four-ball with open ball and boundary projections*, December 10, 2026, WRS-P007272, [actual primary PDF](https://worldresearchstate.com/research/papers/WRS-P007272/v/1/paper.pdf), Theorem 1, gives both open projections for the four-ball by a rotating stereographic embedding. He explicitly credits an earlier rotating-cap topological construction in Open Math Agents public PR177459, and the smooth-boundary question discussed by G. Meigniez in the linked MathOverflow thread. We have read He's actual two-page paper and use exactly its stereographic mechanism with the two-dimensional rotation plane retained even for higher-dimensional targets. The new theorem is the full all-dimensional classification of the ball projection with minimal extra dimension, the topological boundary extension by suspension, and the universal three-coordinate smooth boundary extension. We do not claim priority for the original four-ball problem, the rotating construction, or He's stronger \(n=m=2\) theorem.

## 2. The elementary obstructions

If \(m=0\), the open projection is simply an embedding of \(D^n\) in \(S^n\), with image open, compact, and nonempty. The image must be \(S^n\). This would be a homeomorphism, contradicting the sphere's noncontractibility.

If \(n=1\), for every \(m\) a continuous map \(P:D^{1+m}\to S^1\) lifts to a continuous real-valued function \(\widetilde P\) because the ball is simply connected and locally path-connected. The lift attains a maximum on the compact domain. Choose a neighborhood of a maximizer on which the lift varies by less than \(\pi\). Its image under \(P=\exp(i\widetilde P)\) omits one neighboring arc direction at the maximum. Thus \(P\) cannot be open, whether or not it comes from an embedding. The same elementary lifting obstruction was noted by André Henriques in the original MathOverflow discussion for a disk-to-circle map.

Suppose \(m=1\). Let \(X=E(D^{n+1})\) and write \(F_x=\{t:(x,t)\in X\}\) for each \(x\in S^n\). The fibers are nonempty compact subsets of a common bounded real interval. The function
\[
 a(x)=\min F_x
\]
is continuous. To check this directly, if \(x_j\to x\), compactness of \(X\) implies that every convergent subsequence of minimizers \(a(x_j)\) has its limit in \(F_x\), so \(\liminf a(x_j)\ge a(x)\). Conversely any relatively open neighborhood of \((x,a(x))\) within \(X\), of vertical radius \(\epsilon\), projects onto a neighborhood of \(x\) by openness. Hence \(F_{x_j}\) has a point less than \(a(x)+\epsilon\) for all large \(j\), proving \(\limsup a(x_j)\le a(x)\). Therefore \(x\mapsto(x,a(x))\) is a continuous section of the projection. After identifying \(X\) with the ball, \(S^n\) would be a retract of a contractible space and therefore contractible: compose the ball's contraction with the section and projection. This contradicts \(H_n(S^n;\mathbb Z)\ne0\). All impossible cases of Theorem A are established.

The one-coordinate obstruction actually works for any noncontractible compact connected target and any compact contractible embedded domain, not just the particular sphere and ball.

## 3. The explicit smooth construction

Let \(n\ge2,m\ge2\). Split \(v=(z,w)\in\mathbb R^2\oplus\mathbb R^{m-2}\) and use \(u\in\mathbb R^n\) for the other coordinates of the domain
\[
 D^{n+m}=\{(u,v):|u|^2+|v|^2\le1\}.
\]
Set \(A=10\), \(N=e_{n+1}\in S^n\) and let
\[
 C(u)=\left(\frac{2Au}{1+A^2|u|^2},\
               \frac{A^2|u|^2-1}{1+A^2|u|^2}\right).
\tag{1}
\]
This scaled inverse stereographic map is a diffeomorphism of \(\mathbb R^n\) onto \(S^n\setminus\{N\}\).

For \(z\in\mathbb R^2\), define the skew-symmetric operator
\[
 L_z(a,b)=\big(b(z,0_{n-2}),-\langle (z,0_{n-2}),a\rangle\big)
 \quad (a,b)\in\mathbb R^n\oplus\mathbb R.
\]
Let \(R_z=\exp L_z\). This is a smooth orthogonal rotation, acting only in the fixed three-dimensional span of \(e_1,e_2,N\). In particular, with \(s=|z|\),
\[
 \psi(z):=R_zN=\frac{\sin s}{s}(z,0_{n-2})+\cos s\,N,
\tag{2}
\]
using the smooth limiting value at \(s=0\). Define
\[
 E(u,v)=\big(R_z C(u),v\big).
\tag{3}
\]
On the whole \(\mathbb R^n\times\mathbb R^m\), this is a diffeomorphism onto the open subset of \(S^n\times\mathbb R^m\) obtained by removing the graph \(x=\psi(z)\): its inverse rotates back by \(R_z^{-1}\) and uses inverse stereography in the first coordinate, while leaving \(v\) unchanged. Consequently (3) restricts to a genuine smooth embedding of the closed ball and its smooth boundary.

For \(0\le r=|v|\le1\), set
\[
 h(r)=1-\frac{2}{1+A^2(1-r^2)},\qquad
 g(x,v)=x\cdot\psi(z)-h(r).
\tag{4}
\]
At fixed \(v\), the allowed \(u\)-disk has radius \(\sqrt{1-r^2}\); its stereographic image after rotation is precisely the spherical slice \(x\cdot\psi(z)\le h(r)\), with strict inequality when \(r<1\) and \(|u|<\sqrt{1-r^2}\). This follows from (1), whose last coordinate is strictly increasing in \(|u|^2\). Therefore
\[
 X=E(D^{n+m})=\{(x,v):|v|\le1,\ g(x,v)\le0\}.
\tag{5}
\]
For \(r<1\), points with \(g<0\) are interior in the ambient product and those with \(g=0\) are on the embedded sphere boundary. At \(r=1\), the slice consists of the single point \(x=-\psi(z)\) (the \(u=0\) tip); it is on that same boundary. Near \(r=1\), extend (4) smoothly across \(r=1\): its denominator is positive in a sufficiently small interval and \(h(r)<-1\) for \(r>1\) there. Thus the boundary is locally just \(g=0\), including at the tips, and \(g=0\) itself forces \(r\le1\).

## 4. Strict signs in a small vertical neighborhood

For a point \((x,v)\in X\) on the boundary, we will exhibit points \(v'\) arbitrarily close to \(v\) with \(|v'|<1\) and \(g(x,v')<0\). This is more than is needed for the ball projection to be open. When \(m\ge3\) we also exhibit points with \(g(x,v')>0\) (in a small ambient vertical neighborhood, not necessarily inside \(|v'|\le1\)). These two strict signs imply openness of the boundary projection as in He's §2: fix a sufficiently small product neighborhood around \((x,v)\) included in the desired relative boundary neighborhood, choose the two test vertical points inside its vertical open ball, and use continuity to retain the signs for every nearby first coordinate \(x'\). On the joining vertical line segment, a zero of \(g(x',\cdot)\) occurs by the intermediate value theorem. It remains in that small product neighborhood and belongs to the boundary by (5) and the observation just after it. Thus the projected relative neighborhood contains an open neighborhood of \(x\).

Here are all the sign checks.

### 4.1. The tips \(r=1\)

At \(r=1\), \(x=-\psi(z)\). On replacing the full \(v\) by \((1-\epsilon)v\), the smoothness of the unit-vector function \(\psi\) gives
\[
 x\cdot\psi((1-\epsilon)z)=-1+O(\epsilon^2).
\]
Indeed the first derivative of the scalar product with the original unit vector vanishes. On the other hand \(h(1)=-1\) and \(h'(1)=-4A^2<0\), so
\[
 h(1-\epsilon)=-1+4A^2\epsilon+O(\epsilon^2).
\]
Their difference is negative for sufficiently small \(\epsilon>0\). On replacing \(v\) by \((1+\epsilon)v\), the extension has \(h<-1\), so \(g>0\). Both strict signs hold.

### 4.2. The center \(r=0\)

Here \(x\cdot N=h(0)=(A^2-1)/(A^2+1)>0\). If the projection of \(x\) onto \(\operatorname{span}(e_1,e_2)\) is nonzero, then \(g(x,\cdot)\) has nonzero first derivative in that plane at zero, since \(h'(0)=0\) and the derivative of \(\psi\) there is the inclusion. Thus both signs occur.

If that horizontal projection is zero, move in any unit direction of the \(z\)-plane to radius \(s>0\). The scalar product becomes \(h(0)\cos s\), so the second derivative of \(g\) at zero along this line is
\[
 -h(0)-h''(0)=-\frac{A^2-1}{A^2+1}+\frac{4A^2}{(1+A^2)^2}<0\qquad(A=10).
\tag{6}
\]
This gives the negative sign. If \(m\ge3\), instead move in a nonzero extra \(w\)-direction while fixing \(z=0\): now the scalar product stays \(h(0)\), while \(h(r)\) strictly decreases for \(r>0\). This gives the positive sign.

For \(n=2\) the zero horizontal projection cannot occur at \(r=0\), because a unit vector with horizontal projection zero has vertical coordinate \(\pm1\), whereas \(h(0)\in(-1,1)\).

### 4.3. Interior radii with a nonzero extra component

For \(0<r<1\), \(h'(r)=-4A^2r/[1+A^2(1-r^2)]^2<0\). If \(w\ne0\), the derivative of \(g\) in the \(w\)-variables is \(-h'(r)w/r\ne0\). Thus both signs occur inside \(r<1\).

### 4.4. Remaining interior radii

It remains to consider \(0<r<1\), \(w=0\), so \(r=|z|\). Put \(e=z/r\). In an orthonormal basis \((e,e^\perp)\) of the \(z\)-plane write the horizontal projection of \(x\) as \(ae+be^\perp\) and put \(c=x\cdot N\). These are three coordinates of a unit vector, so
\[
 a^2+b^2+c^2\le1,
\tag{7}
\]
with equality when \(n=2\). In particular we do not assume that \(x\) belongs to the fixed great two-sphere. At fixed \(r\) and rotated azimuth \(\theta\) relative to \(e\), (4) takes the form
\[
 g=a\sin r\cos\theta+b\sin r\sin\theta+c\cos r-h(r).
\tag{8}
\]
At the original point \(g=0,\theta=0\). If \(b\ne0\), the azimuthal derivative \(b\sin r\) is nonzero. If the radial derivative \(a\cos r-c\sin r-h'(r)\) is nonzero, that derivative likewise gives both signs. We can therefore assume both derivatives vanish. Then \(b=0\) and the two equations solve exactly to
\[
 a=h(r)\sin r+h'(r)\cos r,\qquad
 c=h(r)\cos r-h'(r)\sin r.
\tag{9}
\]
Together with (7), this implies \(h(r)^2+h'(r)^2\le1\).

The key point, different from the original four-dimensional situation where equality holds in this last inequality, is that (9) always gives \(a>0\) for a possible stationary point. To see this, put
\[
 \alpha(r)=\arccos h(r)=2\arctan\!\left[\frac1{A\sqrt{1-r^2}}\right]\in(0,\pi).
\]
The exact derivative is
\[
 \alpha'(r)=\frac{2Ar}
 {\sqrt{1-r^2}\,[1+A^2(1-r^2)]}.
\tag{10}
\]
Since \(h'=-\alpha'\sin\alpha\), the inequality \(h^2+h'^2\le1\) implies \(\alpha'\le1\). Expression (10) is strictly increasing on \(0<r<1\) (its positive numerator increases and both positive denominator factors decrease). At \(r=17/20=0.85\), \(A=10\), its value is \(1360/(115\sqrt{111})>1\), as verified by squaring. Consequently a stationary point necessarily has \(r<17/20\). Writing \(D=1+100(1-r^2)>115/4\), we have \(h=(D-2)/D>0\) and
\[
 \frac{-h'(r)}{h(r)}=\frac{400r}{D(D-2)}
 <\frac{6400}{115\cdot107}\,r<r<\tan r.
\tag{11}
\]
The last strict inequality holds for \(0<r<17/20<\pi/2\). Multiplying (11) by \(h(r)\cos r>0\) proves \(a>0\) in (9).

Now a small nonzero azimuthal change at the same radius gives, exactly by (8) with \(b=0\),
\[
 g(x,v')=a\sin r(\cos\theta-1)<0.
\tag{12}
\]
This is the required negative sign even for a target point outside the rotation three-plane. If \(m\ge3\), fixing \(z\) and adding an arbitrarily small nonzero extra coordinate increases \(|v|\) while keeping it less than one; \(\psi(z)\) is unchanged and \(h\) strictly decreases. Thus \(g>0\) there. This completes every sign case.

## 5. Open projection and the distinction between the two thresholds

For the ball projection, let \(U\) be any relatively open neighborhood of \((x,v)\in X\). If the point is interior, the ambient product projection is already open. At a boundary point choose a product neighborhood \(O\times V\) of \((x,v)\) such that \(X\cap(O\times V)\subset U\). The preceding section gives \(v'\in V\), \(|v'|<1\), \(g(x,v')<0\); by continuity, every \(x'\) in a small open neighborhood of \(x\) within \(O\) satisfies \(g(x',v')<0\). Hence \((x',v')\in U\). This proves \(P(U)\) is a neighborhood of each of its points, completing the existence part of Theorem A. The construction is dimension-independent in the two active vertical coordinates and already smooth on the closed ball.

When \(m\ge3\), §4 provides both signs at every boundary point. The two-sign intermediate value argument stated at the beginning of that section proves Theorem B. Compactness and connectedness imply its surjectivity, and its null-homotopy is given by the explicit extension to the closed ball.

The missing positive sign at some points in the case \(n\ge3,m=2\) is a genuine feature of this particular symmetric construction: take \(v=0\) and a target point with vertical coordinate \(h(0)\) and zero projection onto \(\operatorname{span}(e_1,e_2)\), possible because there are other horizontal coordinates. Formula (6) gives \(g(x,v')<0\) for every sufficiently small nonzero \(v'\), in all azimuths. To see the boundary projection itself is not open there, pick target points \(x_j\to x\) with zero active horizontal projection and \(x_j\cdot N<h(0)\). For small \(|v'|\), \(\cos|v'|>0\), so
\[
 g(x_j,v')<g(x,v')\le0
\]
throughout a small vertical neighborhood. There is no nearby boundary lift of these \(x_j\). This does not disprove the possible existence of another boundary-open embedding with \(m=2\) for \(n\ge3\); it only identifies exactly why our construction needs a third coordinate to prove boundary openness uniformly. The true two-coordinate ball classification is unaffected.

## 6. Topological boundary openness also uses exactly two coordinates

Here is an elementary suspension consequence of He's original theorem, to distinguish the exact topological threshold from the smooth threshold in Theorem B. Suppose
\(E=(F,G):D^{n+2}\hookrightarrow S^n\times\mathbb R^2\)
is a continuous embedding with \(F\) open both on the ball and on its boundary. Define on
\[
 D^{n+3}=\{(u,t)\in\mathbb R^{n+2}\oplus\mathbb R:|u|^2+t^2\le1\}
\]
the suspended map, for \(|t|<1\),
\[
 E'(u,t)=
 \left(\left(\sqrt{1-t^2}\,F\!\left(\frac{u}{\sqrt{1-t^2}}\right),\,t\right),
        \sqrt{1-t^2}\,G\!\left(\frac{u}{\sqrt{1-t^2}}\right)\right).
\tag{13}
\]
At the two poles \(u=0,t=\pm1\), use the corresponding target sphere poles with vertical coordinate \(0\). This is continuous at the poles because \(F\) takes unit vectors and \(G\) is bounded on the compact original ball. It is injective: the last sphere coordinate recovers \(t\), and at nonpole levels rescaling recovers the original embedded pair. Compactness and the Hausdorff target now give a topological embedding.

For \(|t|<1\), the domain and target sphere product coordinates identify the new first projection with \(F\times{\rm id}\) on \(D^{n+2}\times(-1,1)\) and \(S^n\times(-1,1)\); this is open. On the new boundary and away from the poles, the same statement uses \(F|_{\partial D^{n+2}}\times{\rm id}\). At a pole, any relative neighborhood in either domain contains all its corresponding latitude levels with \(t\) sufficiently close to \(\pm1\); this follows from the Euclidean bound \(|u|\le\sqrt{1-t^2}\). Because \(F\) and its boundary restriction are surjective, the projections of these full levels cover a spherical neighborhood of the target pole. Thus both new projections are open. Iterating (13) from He's smooth \(D^4\to S^2\times\mathbb R^2\) gives the topological boundary-open embedding for every \(n\ge2,m=2\). For \(m\ge3\) the smooth construction above already does so. The obstructions in §2 prove exact topological necessity. No smoothness of the suspension at either pole is claimed.

## 7. Prior check and scope

The original two-dimensional-target question is affirmatively answered by Zixuan He's 2026 cited theorem, which is stronger than merely ball openness; the proof itself explicitly credits the earlier topological rotating-cap construction. The actual WRS-P007272 PDF states and proves only the four-ball result \(D^4\to S^2\times\mathbb R^2\). Our formula (3) is its natural dimension extension, not an independent claim to the rotating-cap idea. The distinct quantitative issue is the exact minimal vertical dimension uniformly for all target sphere dimensions, together with smooth existence and the extra-coordinate sign mechanism proving boundary openness in the larger range. Targeted current searches for the all-dimensional open ball projection/minimal coordinates did not yield a matching theorem; the raw WRS catalog (14,045 entries) and AIRR catalog (5,189 entries) gave the exact He paper as the relevant match under the original MO ID, source ID and open projection terms, but no higher-dimensional classification. The current Left to Solve page for MO54568 still displays the original four-ball target, while historical user activity and He's primary paper already document earlier solutions; the original four-ball result is therefore credited rather than treated as open. The topological boundary extension in §6 is explicitly a suspension corollary of He, not an independent priority claim. We assert neither a first solution of MO54568 nor a classification of smooth boundary-open embeddings for \(n>2,m=2\).
