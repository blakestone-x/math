# Sharp full-partition stability for a finite bubble in a simplex fan

## Abstract

Consider a standard partition of $\mathbb R^n$ with one finite chamber of arbitrary positive volume and $m$ infinite chambers, $2\le m\le n+1$. For compact perturbations in any radius-$R$ ball preserving the finite volume, the square of the full labeled mismatch modulo isometries is bounded by $C(n,m)R^{n+1}$ times the excess perimeter. The same estimate holds for the simplex fan alone, without a finite chamber. Both exponents are sharp. The proof combines sector tests supported on the wrong labels, skew moments of a transport map, and local calibrations at all strata of the finite boundary. It controls arbitrary locally finite-perimeter competitors, not just regular infinitesimal variations. No classification with different asymptotics at infinity is asserted.

## 1. Reference and statement

Let $n\ge2$, $2\le m\le n+1$, $d=n-1$. Choose a centered unit-edge regular simplex of $m$ points $s_i\in\mathbb R^n$. Set
$$
 H=\operatorname{span}\{s_i\},\quad
 C_i=\{x:s_i\cdot x\le s_j\cdot x\text{ for every }j\},\quad
 K=\bigcap_{i=1}^m\overline B_1(s_i),\quad k=|K|.
$$
We have $\dim H=m-1$, $s_i\cdot s_j=(\delta_{ij}-1/m)/2$. Each cone shares with each other cone a face of dimension $d$ with unit normal $N_{ij}=s_i-s_j$ pointing from $i$ to $j$: one can prescribe all the scores $s_i\cdot x$ modulo a common constant, by rank. Write $\rho^2=1-|s_i|^2=(m+1)/(2m)$. In particular $K$ contains a ball about zero. On $C_i$ the farthest center is $s_i$, so the finite boundary there is a cap of its unit sphere.

For $V>0$ set $\lambda=(V/k)^{1/n}$. The reference is
$$
      \mathcal L=(\lambda K,\ C_1\setminus\lambda K,\dots,C_m\setminus\lambda K).
$$
We also allow $V=0$, omitting the finite chamber: the reference is then the fan $\mathcal C=(C_1,\dots,C_m)$.

Let $\mathcal X=(E,A_1,\ldots,A_m)$ be a partition into sets of locally finite perimeter, $|E|=V$ (with $E$ omitted when $V=0$). Assume that after an isometry it agrees with the reference off a compact subset of $\mathbb B=B_R(x_*)$ for some center $x_*$ and radius $R>0$. Use this alignment. Perimeter $P$ counts each pairwise interface once with unit cost. Write
$$
 \delta=P(\mathcal X;\mathbb B)-P(\mathcal L;\mathbb B),\qquad
 \Delta=\inf_U \frac12\sum_i|\mathcal X_i\triangle U\mathcal L_i|,
\tag{1}
$$
where all labels, including the infinite ones, are counted, $U$ ranges over Euclidean isometries, and $\mathcal L=\mathcal C$ if $V=0$. Null sets are disregarded.

By locality the excess can be evaluated in any larger bounded open neighborhood. A reference placement at finite mismatch must have the same labeled cones at infinity, since a change of solid angle costs infinite volume. Its orthogonal part thus preserves the cones, fixes every oriented $N_{ij}$ and fixes $H$ pointwise. Any translation not in $H^\perp$ shifts some facet hyperplane in its normal direction, giving infinite mismatch on a strip over a subcone in the relative interior of that facet, far from the other faces. Conversely rotations fixing $H$ pointwise preserve $K$, and translations along the spine $H^\perp$ preserve the cone partition. The finite insertion costs the same relative to the fan under all these translations, by translation invariance of the fan and locality. Thus (1) is independent of the initial alignment and the infimum reduces to translations of the finite solid along the spine.

**Theorem.** For every $V\ge0$ and $R>0$,
$$
                     \boxed{\ \Delta^2\le C(n,m) R^{n+1}\delta\ } .
\tag{2}
$$
The supremum of $\Delta^2/\delta$ for positive excess is at least $c(n,m)R^{n+1}$ uniformly in $V$. No exponent smaller than two in a lower bound on $\delta$ by a power of $\Delta$ works even at fixed $V,R$.

### Standardness and scope

Under the stereographic definition of [NPT, Definition 3.1] the positive-volume references are **all** standard partitions with one finite and $m$ infinite labels, up to isometries and dilation. To check this, at $\lambda=1$ use the least scores
$$
                         s_i\cdot x,\qquad (|x|^2-\rho^2)/2 .
$$
The finite score minus the $i$th score is $(|x-s_i|^2-1)/2$. Under inverse stereographic projection $(2\rho x,|x|^2-\rho^2)/(|x|^2+\rho^2)$ these scores after a common positive factor are scalar products with $(s_i,0)$ and $(0,\rho)$. These vectors are equidistant; subtract their centroid, negate and scale to unit length to recover nearest-point cells on the sphere.

Conversely, use least scalar products with equidistant vectors in $\mathbb R^{n+1}$, rescaled to mutual distance one, and put the pole of projection at the north pole. The labels of minimum last coordinate are exactly the infinite cells. Indeed a strict gap makes a projected cell bounded, and each tied label wins in an open cone of directions at infinity since the tied horizontal vectors form an affine simplex. Subtract the centroid of the tied vectors from all scores' vectors. They now have the form $(s_i,0)$ and $(w,a)$ with $a>0$. Unit distances give $w\perp H$ and $|w|^2+a^2=\rho^2$. The projected least scores, in the usual unit-scale chart, are
$$
                 s_i\cdot x,\qquad w\cdot x+a(|x|^2-1)/2 .
$$
The change of variables $y=ax+w$ and multiplication by $a$ give the preceding normalized scores in $y$. With no finite label all last coordinates are equal and the same argument gives the fan alone.

For $m=2,\ V>0$ use [L] at unit tensions. For $m=2,\ V=0$ one can also argue directly: write $e$ for the normal of the reference plane from 1 to 2, $x_\perp$ for orthogonal projection onto that plane. Constant flux gives $\delta=\frac12\int_{\Sigma_{12}}|\nu_1-e|^2\,dS$, using the notation below. If $\delta<R^d$ the interface in $\mathbb B$ has area $O(R^d)$. Test the two wrong half-space regions against $Y=x_\perp-(x_*)_\perp$, whose divergence is $d$ and plane flux is zero. The resulting sum is bounded by $R\int_{\Sigma_{12}\cap\mathbb B}|\nu_1-e|\,dS$, giving (2) by Cauchy–Schwarz. The half-space cuts can be approximated by functions of the normal coordinate vanishing on the plane. If $\delta\ge R^d$ use the volume of the ball.

Assume from now on $m\ge3$. In the positive-volume case normalize $\lambda=1$: both sides of (2) scale by the same factor. Write $dS=d\mathcal H^d$, $\Gamma_i=\partial^* E\cap\partial^* A_i$, $\Sigma_{ij}=\partial^* A_i\cap\partial^* A_j$ and $\nu,\nu_i$ for the outer normals of $E,A_i$. We use the reduced-boundary decomposition into such interfaces up to surface-null sets.

## 2. The two defects and skew transport

When $V=k$ put $w=s_i+\nu$ on $\Gamma_i$. Then
$$
 \begin{split}
 \delta&=\frac12\sum_{i<j}\int_{\Sigma_{ij}}|\nu_i-N_{ij}|^2\,dS+D,\\
 D&=\int_{\partial^* E} w\cdot\nu\,dS-nk
                           \ \ge\ P_K(E)-nk\ \ge\ 0 .
 \end{split}
\tag{3}
$$
For the empty finite label take $D=0$. To see the identity, test each exterior chamber against $s_i$ and subtract the corresponding cone flux on a large ball containing the entire change from the fan. The fan perimeter is the sum of the $N_{ij}\cdot\nu_i$ integrals on the actual exterior contacts there minus the $s_i\cdot\nu$ integrals on $\Gamma_i$. In the reference $w=x$ on the finite boundary; divergence gives its perimeter increment over the fan as $nk$. Subtraction yields (3). Here $P_K$ uses the support function of $K$, bounded above at $\nu$ by $1+s_i\cdot\nu$ for every $i$. The last bound is Wulff's inequality.

In the positive-volume case [FMP, Theorem 1.1] gives $b\in\mathbb R^n$ with
$$
                      |E\triangle(b+K)|\le C\sqrt D .
\tag{4}
$$
We also use two facts in the proof of the planar case [R]. Let $T$ be the Brenier map from $E$ to $K$ for Lebesgue measure, extended as a bounded convex gradient with values in $K$ a.e. Its derivative is a symmetric positive semidefinite matrix measure, $\det\nabla T=1$ a.e. in $E$, and the inner BV trace $T_*$ on $\partial^*E$ belongs to $K$. By [FMP, §2, especially (2.16)–(2.18), (2.24)–(2.27)],
$$
 nk\le\int_E\operatorname{tr}\nabla T\,dx
 \le\operatorname{Div} T(E^{(1)})
   =\int_{\partial^* E} T_*\cdot\nu\,dS
$$
where $E^{(1)}$ denotes the density-one set. Since $|T_*-s_i|\le1$, on $\Gamma_i$ we have $|w-T_*|^2\le2(w-T_*)\cdot\nu$. Also for **every skew matrix** $Q$, $\operatorname{Div}(QT)=0$ as a measure by symmetry of $DT$. Hence
$$
 \int_{\partial^* E}|w-T_*|^2\,dS\le2D,\qquad
 \int_{\partial^* E} x\,(QT_*\cdot\nu)\,dS
               =Q\int_E T\,dx=Q\int_K x\,dx=0.
\tag{5}
$$
For the second identity apply the same BV divergence formula to $x_\ell QT$ componentwise. Both applications use cutoffs equal to one near $E$, which is bounded up to null sets. The last equality holds by simplex permutation symmetry on $H$ and reflection on $H^\perp$.

It suffices to treat $\delta<R^d$ by $\Delta\le|\mathbb B|$. The reference area in the ball is $O(R^d)$ for any radius since it lies in finitely many hyperplanes and fixed spheres. Thus the actual area there is also $O(R^d)$. Write
$$
                    \mathcal D= R^{1+d/2}\sqrt\delta .
$$
All implicit constants below depend only on $n,m$.

## 3. Divergence tests for all exterior sectors

### 3.1. A max-gap field

For each fixed $i$ index $j,k$ over labels other than $i$, and put
$$
 t_j=N_{ij}\cdot x,\qquad r_{ij}=-2(s_i+s_j),\qquad
 Y_i^\epsilon(x)=
    \sum_{j\ne i} r_{ij}\,\psi_\epsilon(t_j)
         \left(t_j-\max_{k\ne i,j}t_k\right)_+ ,
\tag{6}
$$
where $\psi_\epsilon$ is Lipschitz, between zero and one, vanishing on $(-\infty,0]$ and equal to one on $[\epsilon,\infty)$. The maximum is nonempty since $m\ge3$. The simplex identities give
$$
       r_{ij}\cdot N_{ij}=0,\qquad
       r_{ij}\cdot N_{ik}=-1\quad(k\ne i,j).
$$
In particular $r_{ij}\in C_i$. The fields are locally Lipschitz, have size at most $C|x|$, take values in $C_i$ and vanish on $C_i$. Where the $t_j$ have distinct values only the largest can contribute. Differentiation along its $r_{ij}$ kills the derivative of the cutoff and gives one on the gap. Ties lie in a finite union of hyperplanes, and there is no jump measure there: the positive gap vanishes at a top tie, and a lower-order tie only changes the slope of the continuous maximum. Consequently
$$
 \operatorname{div}Y_i^\epsilon=\psi_\epsilon(\max_{j\ne i}t_j)
                         \longrightarrow 1_{\mathbb R^n\setminus C_i}
     \ \text{a.e.},\qquad
 (Y_i^\epsilon-Y_j^\epsilon)\cdot N_{ij}\le0 .
\tag{7}
$$

There is also a crucial one-sided bound at the finite contact. Write $\eta=|w-T_*|$ and $a_\ell=\nu\cdot s_\ell$. For all $\ell\ne i$, on $\Gamma_i$,
$$
 |\nu+N_{i\ell}|=|w-s_\ell|\le1+\eta,\qquad
 a_\ell\ge a_i+1/2-C\eta ,
$$
since $\eta$ is bounded. If $a_i\ge-1/2$, summing this over $\ell\ne i,j$ gives $-a_i-a_j\ge-C\eta$. If $a_i<-1/2$, unit length gives $a_j\le a_i+1$ and hence $-a_i-a_j>0$. In both cases $\nu\cdot r_{ij}\ge-C\eta$. Thus
$$
                        Y_i^\epsilon\cdot\nu\ge-C|x|\,\eta
                         \quad\text{on }\Gamma_i .
\tag{8}
$$

### 3.2. Wrong labels

Let $W=\sum_i|A_i\setminus C_i|$. In the positive-volume case, for every $b_0\in H^\perp$,
$$
                 \Delta\le W+|E\triangle(b_0+K)|.
\tag{9}
$$
First suppose $V=k$, $R\ge R_0$ for a fixed small dimensional constant chosen in §5, and $\overline{\mathbb B}$ meets $K$. Then $\Omega=B_{C_0R}(0)$ contains $\overline{\mathbb B}$ and $K$ in its interior for a fixed $C_0$, and the total actual perimeter there is $O(R^d)$. Suppress $\epsilon$ temporarily. Test the exterior chambers against $Y_i$ and subtract the reference. The reference fields vanish on their closed sectors, hence all reference terms vanish. The partitions agree near the boundary. We obtain
$$
 \sum_i\int_{A_i\cap\Omega}\operatorname{div}Y_i\,dx
     =\sum_{i<j}\int_{\Sigma_{ij}\cap\Omega}
                        (Y_i-Y_j)\cdot\nu_i\,dS
       -\sum_i\int_{\Gamma_i}Y_i\cdot\nu\,dS .
\tag{10}
$$
Equivalently test with a compact cutoff one near the change, whose gradient terms cancel. By (3), (7), the field bound and Cauchy–Schwarz the first term is bounded **above** by $C\mathcal D$. For the second use (5) and (8) to obtain the same upper bound. Letting $\epsilon\downarrow0$ on the left side gives
$$
                                 W\le C\mathcal D .
\tag{11}
$$

Now suppose $V=0$, or that $\overline{\mathbb B}$ misses $K$. In the latter case $E=K$ by volume preservation. For these cases there is no finite contact in $\mathbb B$ and we prove (11) for **all** radii. One must center the fields without changing the local fan even when $|x_*|\gg R$. Put $u_i=s_i\cdot x_*-\min_j s_j\cdot x_*$. Choose $z_0\in H$ satisfying
$$
                       s_i\cdot z_0=\min(u_i,2R)+c
$$
for a common $c$ making the right sides sum to zero. This linear system on $H$ is invertible onto zero-sum vectors, so $|z_0|\le CR$. At $x=x_*+y$, $|y|<R$, replacing $x$ by $z_0+y$ in the scores preserves every winning label: the clipped scores were and remain strictly above a minimizing center score since $|(s_i-s_j)\cdot y|<R$. Thus $Y_i^\epsilon(x-x_*+z_0)$ vanishes on the corresponding $C_i$ in the ball and has size $O(R)$ there. Apply (10) in $\mathbb B$ with these fields and no finite term, using agreement in a collar. This proves (11). Since the finite chamber did not change, (2) follows for these cases.

## 4. Transverse anchoring

It remains in this section to treat $V=k,\ R\ge R_0$ when the ball meets $K$ in its closure. Write $S(x)=s_i$ in the interior of $C_i$, ignoring ties. With the same $\Omega$ as before, test the exterior chambers **against the full fan without a finite chamber**, using fields $x_\ell Qs_i$ for each coordinate $\ell$ and fixed skew $Q$ of operator norm at most one. The cone fluxes vanish since $QN_{ij}\cdot N_{ij}=0$. Combining coordinates gives
$$
 \sum_i\int_{\mathbb R^n}(1_{A_i}-1_{C_i})Qs_i\,dx
   =\sum_{i<j}\int_{\Sigma_{ij}\cap\Omega}x\,(QN_{ij}\cdot\nu_i)\,dS
                -\sum_i\int_{\Gamma_i} x\,(Qs_i\cdot\nu)\,dS .
\tag{12}
$$
The left side is $-Q\int_E S(x)\,dx+O(W)$. The first sum on the right is $O(\mathcal D)$ by (3). Since $Qs_i\cdot\nu=Qw\cdot\nu$, (5) bounds the second by $C\mathcal D$ as well: replacement by the transport trace costs $O(\mathcal D)$ and the resulting integral is zero. Testing with the elementary coordinate-plane skew rotations controls every component, even in odd dimension. It follows using (4), (11) and $R\ge R_0$ that
$$
                         \left|\int_{b+K}S(x)\,dx\right|\le C\mathcal D .
\tag{13}
$$

For the projection $b_H$ onto $H$ we claim
$$
                         \left|\int_{b+K}S(x)\,dx\right|
                                 \ge c\min(|b_H|,1).
\tag{14}
$$
The integral over $K$ vanishes by simplex symmetry, and the shift in $H^\perp$ has no effect. Write $b_H=r v$ with $v$ a unit vector in $H$. The integrand $v\cdot(S(x)-S(x+rv))$ is nonnegative and nondecreasing in $r\ge0$ away from ties, by concavity of $\min_i s_i\cdot x$ on each such line. This comparison holds for a.e. $x$ for any two fixed radii. For a uniform linear lower bound at small $r$, choose a pair with $|v\cdot N_{ij}|\ge c_0>0$ using the finite spanning set of normals. On each pair's common facet fix a closed $d$-disk $J$ of positive radius strictly inside an inner ball of $K$ and away from all other facets. For small $r>0$ the strip
$$
                       x=y-\tau v,\qquad y\in J,\quad 0<\tau<r
$$
lies in $K$ and crosses only the given facet under $x\mapsto x+rv$. Its volume is $r\mathcal H^d(J)|v\cdot N_{ij}|$, and on it the integrand equals $|v\cdot N_{ij}|$. The finitely many disks give a uniform choice of small radius. This proves (14) by monotonicity.

Now take $b_0=b-b_H$ in (9). By the BV translation bound and the crude bound $2k$,
$$
          |(b+K)\triangle(b_0+K)|\le C\min(|b_H|,1)\le C\mathcal D .
$$
Together with (4), (9) and (11) this gives (2) for $R\ge R_0$.

## 5. Local calibration at arbitrary multiple junctions

Suppose $V=k$ and $R<R_0$. If the closed ball misses $K$, §3 applies; if it lies in the interior of $K$, volume preservation allows no change. Otherwise it meets $\partial K$.

### 5.1. Reference charts and calibrated normals

At $p\in\partial K$ let $I$ be the active indices, those with $|p-s_i|=1$, and $\ell=|I|$. Put
$$
 c=\ell^{-1}\sum_{i\in I}s_i,\qquad a_i=s_i-c\quad(i\in I),\qquad
 u=(p-c)/|p-c|.
$$
The $a_i$ form a centered simplex with $|a_i|^2=(\ell-1)/(2\ell)$, perpendicular to $p-c$ by equidistance; $|p-c|^2=1-|a_i|^2>0$. In particular $\ell\le n$. Use $x=c+s u+y$ with $y\perp u$. In a chart about $p$ the inactive labels are absent and
$$
 K=\{s\le F(y)\},\qquad F(y)=\sqrt{1-\max_{i\in I}|y-a_i|^2}.
\tag{15}
$$
The active exterior labels outside the solid are given by minimizing $a_i\cdot y$. These facts follow from the strict slack of the other spheres at $p$ and the positive $s$ coordinate there. The chart can be chosen with $F$ bounded below by a positive constant and uniformly Lipschitz, smooth off the tie planes. For $\ell=1$ take it so small that $|F(y)u+y-u|\le1/4$. Choose a finite cover of the boundary by smaller charts whose closures stay inside the indicated charts. By compactness $R_0>0$ can be chosen so every ball under consideration has closure inside one of the original charts. The simplex is fixed up to isometry, so all these constants depend only on $n,m$.

Define fields
$$
        X_E=F(y)u+y,\qquad X_i=a_i\quad (i\in I).
$$
Give each absent label the constant field zero if $\ell\ge2$ and $u/2$ if $\ell=1$. All differences $X_J-X_L$ have norm at most one. They equal the actual outward normals from $J$ to $L$ on the corresponding reference interfaces: for the graph this is the radius vector from the active sphere center. Every pair involving an absent label has norm **strictly below one with uniform margin**. Indeed for $\ell\ge2$, averaging $|X_E-a_i|^2\le1$ gives $|X_E|^2\le1-(\ell-1)/(2\ell)$; also $|a_i|<1$. For $\ell=1$ use the $1/4$ chart bound.

Now $\operatorname{div}X_E=d$ and the other divergences vanish. Integrating the flux differences on the two partitions and using the volume constraint gives
$$
       \delta=\sum_{J<L}\int_{\partial^*J\cap\partial^*L\cap\mathbb B}
                  \big(1-(X_J-X_L)\cdot\nu_J\big)\,dS
\tag{16}
$$
for the actual labels in any fixed order. In particular the area of contacts involving absent labels in the ball is $O(\delta)$. The sum of the integrated squared errors $|\nu_J-(X_J-X_L)|^2$ is at most $2\delta$. Their integrated absolute errors therefore sum to $O(R^{d/2}\sqrt\delta)$.

### 5.2. Wrong contacts and volumes

Let $s_*,y_*$ denote the coordinates of $x_*$. Set $Y=(s-s_*+2R)u$, of divergence one and magnitude between $R$ and $3R$ in the ball. The absent labels there have volume $O(R\delta)$ by testing them with $Y$; they are supported away from the boundary of the ball since the original labels agree in a collar.

For each active $i$ the wrong side is the open set
$$
           B_i=\{x:a_i\cdot y>\min_{j\in I}a_j\cdot y\}
$$
in the chart. Write $W_*=\sum_{i\in I}|A_i\cap\mathbb B\cap B_i|$ and $\mathcal W=\bigcup_{i\in I}(\Gamma_i\cap\mathbb B\cap B_i)$. Test $A_i$ on its wrong side with $Y$. There is no outer term or side flux: multiply by a cutoff equal to one near the compact change and by a bounded Lipschitz approximation to $1_{B_i}$ depending only on $y$ and vanishing off $B_i$. The outer cutoff gradient misses the wrong label volume and the other gradient is orthogonal to $Y$. Let the approximation converge pointwise to the open-set indicator. Active exterior contacts have calibrated normals perpendicular to $Y$; thus their total contribution in absolute value is $O(\mathcal D)$ by (16). Absent-label contacts cost $O(R\delta)$. This yields
$$
       W_*+\int_{\mathcal W}Y\cdot\nu\,dS
                 \le C\mathcal D+CR\delta .
$$
On every such contact $(X_E-X_i)\cdot u=F(y)\ge c_0>0$. Apply (16) again and use $\delta<R^d$ to get
$$
                   W_*+R\mathcal H^d(\mathcal W)\le C\mathcal D .
\tag{17}
$$

### 5.3. Detecting the solid

On any tie plane $(a_i-a_j)\cdot y=0$ with distinct active indices, for $\mathcal H^d$-almost every point of $\partial^*E$ lying on the plane, $\nu$ is parallel to its normal, hence orthogonal to $u$. Indeed the reduced boundary is covered up to a null set by countably many $C^1$ patches with the same approximate tangent a.e.; transverse intersections with a plane have zero $\mathcal H^d$ measure. By (16), since $(X_E-X_i)\cdot u=F\ge c_0$ on any active contact, finite-boundary contacts on all tie planes together have area $O(\delta)$, including the already controlled absent labels.

Use smooth mollifications $F_\epsilon$ converging uniformly to $F$ on the ball's projection with uniformly bounded gradient, using the larger chart. Let
$$
 q_\epsilon=s-F_\epsilon(y),\qquad
 Z_\epsilon=(y-y_*)+\big((y-y_*)\cdot\nabla F_\epsilon(y)\big)u .
$$
Then $|Z_\epsilon|\le CR$, $\operatorname{div}Z_\epsilon=d$ and $Z_\epsilon\cdot\nabla q_\epsilon=0$. Test $1_E-1_K$ against the divergence of
$\zeta\tanh(j q_\epsilon) Z_\epsilon$, with $\zeta$ a smooth cutoff, zero outside a compact subset of $\mathbb B$, between zero and one and identically one near the change. The cutoff derivative drops out by agreement there, and the derivative of the hyperbolic tangent drops out by tangency. At fixed $j$, let $\epsilon\to0$. The reference flux vanishes in the limit because $s=F(y)$ on the reference boundary. On correct active contacts off all tie planes the limiting field is tangent to the level sets of $s-F(y)$, so it is orthogonal to $X_E-X_i=F(y)u+y-a_i$ by differentiating the corresponding branch of (15). The integral over these contacts is bounded in the limit by $CR$ times the integrated normal error, by dominated convergence. On wrong contacts, absent contacts and tie planes use just the uniform size bound. We obtain
$$
 \left|d\int_{\mathbb B}(1_E-1_K)\tanh(j(s-F(y)))\,dx\right|
     \le CR\left(R^{d/2}\sqrt\delta+\mathcal H^d(\mathcal W)+\delta\right)
     \le C\mathcal D .
$$
Finally $j\to\infty$ gives $d|E\triangle K|$ on the left by the sign in (15). Together with (17) and the absent-label volume bound this controls the total label mismatch even in the original alignment. This proves (2) at small radii. Undoing the normalization proves the theorem's upper estimate.

## 6. Sharpness

Fix any $R,V$ and choose a point arbitrarily far along the relative interior of one exterior facet so that the radius-$R$ ball there contains just the two relevant labels separated by a plane. In orthonormal coordinates $(y,z)\in\mathbb R^d\times\mathbb R$ centered there with this plane at zero, replace it locally by
$$
                   z=\epsilon R\phi(y/R)
$$
for a fixed nonzero smooth $0\le\phi\le1$ supported in $B_{1/4}^d$ and $0<\epsilon<1/4$. The finite label, if present, is unchanged. The new strip of the lower label in the upper sector cannot match in any finite-distance placement: those preserve the sectors and can only remove portions of them to insert the solid. The original alignment gives precisely this mismatch. Hence
$$
          \Delta=\epsilon R^{d+1}\int\phi,\qquad
          \delta=R^d\int(\sqrt{1+\epsilon^2|\nabla\phi|^2}-1)
                       \asymp\epsilon^2R^d .
$$
This gives both sharpness assertions. $\square$

## Sources and distinction from other questions

* [FMP] Alessio Figalli, Francesco Maggi and Aldo Pratelli, [*A mass transportation approach to quantitative isoperimetric inequalities*](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf), Theorems 1.1 and 2.3 and §2.
* [NPT] Matteo Novaga, Emanuele Paolini and Vincenzo Maria Tortorelli, [*Locally isoperimetric partitions*](https://arxiv.org/pdf/2312.13709), §3. The standard examples need not exhaust all ends: compare their [*Existence of a non-standard isoperimetric triple partition*](https://arxiv.org/abs/2507.14112) in dimension eight.
* [L] [Removing the volume scale: sharp lens stability at every radius](https://github.com/blakestone-x/math/blob/a540bd301fa407502fb2b86c092da77c9bed75f7/Square-Partitions/weighted-infinite-lens-stability-all-radii-3442/theorem.md) and its [full-partition theorem](https://github.com/blakestone-x/math/blob/9863c6abb4c88f4cf585de3f442641579f21931b/Square-Partitions/weighted-infinite-lens-full-stability-3440/theorem.md). This covers the case of two infinite labels with a finite chamber, even for arbitrary strict isotropic tensions. Our present theorem uses equal tensions.
* [R] [Sharp quantitative stability of the planar Reuleaux partition](https://github.com/blakestone-x/math/blob/82e0db4e9937f2f105b8177b8f54644c8b4b92e3/Square-Partitions/planar-reuleaux-quantitative-stability-3443/theorem.md). The maximum-gap sectors, the collection of skew moments and the active-subfan argument above extend its mechanism to every simplex dimension and junction order.

A literature screen on 2026-12-17 included standard partitions, local isoperimetry, stability of multiple bubbles, the Reuleaux and Brazil-nut partitions and simplex cones. The metric here is of the type in Bonacini, Cristoferi and Topaloglu, [*A stability inequality for planar lens partition*](https://doi.org/10.1017/prm.2025.2), (2.8)–(2.11). The perimeter-deficit inequality for BV competitors is distinct from nonnegative second variation under regular infinitesimal perturbations as in [Milman and Xu](https://arxiv.org/abs/2504.11185). Compare [Milman's survey](https://arxiv.org/pdf/2510.07078#page=21), §9(1), on local minimality. The [Lu–Wang–Xia–Zhang preprint](https://arxiv.org/pdf/2612.11573) states qualitative optimality for ordinary spherical and Euclidean clusters in the full simplex range; combined with [NPT, Corollary 3.4] this gives a route to qualitative local minimality. We do not rely on that preprint or claim priority for qualitative minimality. The present estimate controls perturbations of the stated ends, not changes of asymptotic fan, other ends, or multiple finite chambers.
