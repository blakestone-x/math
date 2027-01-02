# No finite number of Riemannian or Radon points forces a Hilbert geometry to be hyperbolic: Schottky chord graphs in every dimension

## 1. Statement and exact historical scope

For a bounded open strictly convex domain \(D\subset\mathbb R^d\), the infinitesimal Hilbert norm at \(p\in D\), in a tangent direction \(v\ne0\), is
\[
     F_D(p,v)=\frac12\left(\frac1{t_+(p,v)}+\frac1{t_-(p,v)}\right),
\tag{1}
\]
where \(p+t_+v\) and \(p-t_-v\) are the two boundary endpoints with \(t_\pm>0\). For unit \(v\), twice this expression is exactly the \((-1)\)-chord function at \(p\). A point is *Riemannian* when the square of this norm is a positive quadratic form; in dimension two it is then also a *Radon point*, where the corresponding infinitesimal perpendicularity is symmetric.

Árpád Kurusa, *Hilbert geometries with Riemannian points*, Annali di Matematica Pura ed Applicata 199 (2020), 809–820, DOI 10.1007/s10231-019-00901-5, asks explicitly in equation (5.1), printed p.819, how many Radon points are needed to deduce hyperbolicity of a Hilbert geometry. Direct actual source https://link.springer.com/content/pdf/10.1007/s10231-019-00901-5.pdf#page=11 . His Theorem 4.4 proves that two Riemannian points in the Hilbert plane imply a hyperbolic domain when the boundary is twice differentiable at the two endpoints of their common line. His Theorem 5.2, citing Falconer, produces nonellipsoidal domains with exactly two Riemannian points and with the twice-differentiability restriction failing precisely at those line endpoints. The antecedent is K. J. Falconer, *On the equireciprocal point problem*, Geom. Dedicata 14 (1983), 113–126, DOI 10.1007/BF00181619, especially Theorems 3–4; its two-point results are explicitly stated in the directly inspected Kurusa primary. The original Falconer article is cited for its prior results; full primary access will be recorded if obtained.

We prove a negative answer to the finite-cardinality question with no twice differentiability hypothesis, even for \(C^{1,1}\) strictly convex boundary and even when all the chosen norms agree with those of the same hyperbolic ball.

**Theorem.** Let \(d\ge2\) and \(N\ge1\). There exist \(N\) distinct points \(p_1,\ldots,p_N\) in the Euclidean unit ball \(B\subset\mathbb R^d\), which may be chosen in affine general position, and a bounded open strictly convex nonellipsoidal domain \(D\subset\mathbb R^d\) with \(C^{1,1}\) boundary, containing all these points, such that
\[
                         F_D(p_i,v)=F_B(p_i,v)
             \qquad (1\le i\le N,\ v\in\mathbb R^d).
\tag{2}
\]
The domain can be made arbitrarily close to \(B\) in radial \(C^{1,1}\) norm after the centers are chosen. In particular the homogeneous gauge of \(D\) has uniformly positive definite tangential Hessian almost everywhere. The domain is a non-hyperbolic Hilbert geometry with at least \(N\) Riemannian points, and in dimension two at least \(N\) Radon points. Hence no finite number of those points alone implies hyperbolicity in the \(C^{1,1}\) class, answering the finite-number aspect of Kurusa's (5.1). Also no finite cardinality alone guarantees that interior-point \((-1)\)-chord data determine a convex body, even if the points are in general position.

The centers are constructed, near finitely many separated boundary directions; the theorem does not assert that arbitrary preassigned interior centers admit these counterexamples. We do not claim the same result for twice differentiable boundary, nor answer Kurusa's distinct two-Radon-point conjecture under that regularity assumption.

## 2. The exact disk-data involutions

Let \(B\) denote the open Euclidean unit ball. For fixed \(p\in B\), its Hilbert norm \(F_B\) is explicitly
\[
 F_B(p,v)=
 \frac{\sqrt{(p\cdot v)^2+(1-|p|^2)|v|^2}}{1-|p|^2}.
\tag{3}
\]
Indeed solve \(|p+tv|=1\) for its two signed roots, then evaluate (1). In particular \(F_B(p,\cdot)^2\) is positive definite quadratic.

Define the following map in a neighborhood of the sphere:
\[
                  J_p(x)=p-\frac{x-p}{\,2F_B(p,x-p)-1\,}.
\tag{4}
\]
At any \(x\in S^{d-1}\) its denominator is \(1/t_-(p,x-p)>0\) by (1), since the forward endpoint is at parametric value one. It has a positive uniform lower bound on the sphere for a fixed \(p\) by compactness and continuity of (3). Thus on a sufficiently small open collar of the sphere, (4) is smooth and well defined.

In fact (4) is a smooth involution on the open set \(\{x:2F_B(p,x-p)>1\}\). Write \(s=2F_B(p,x-p)>1\); by homogeneity and evenness, \(2F_B(p,J_p(x)-p)=s/(s-1)>1\), and substitution into (4) yields \(J_p(J_p(x))=x\). It sends \(x\) to the opposite ray from \(p\) on the same line, with a reciprocal-length constraint. Specifically if \(x=p+t v\) for \(t>0,v\ne0\), then
\[
         J_p(x)=p-\frac{t}{2tF_B(p,v)-1}\,v
                =p-t'v,\qquad
        \frac1t+\frac1{t'}=2F_B(p,v).
\tag{5}
\]
It sends the unit sphere to itself by this same endpoint identity. If the boundary of an arbitrary convex domain containing \(p\) is invariant under \(J_p\), and lies sufficiently close to the sphere, its two ray endpoints satisfy (5) by uniqueness, and hence its Hilbert norm at \(p\) agrees exactly with \(F_B(p,\cdot)\).

The map (4) is the chord-involution formula already used in Kurusa's (3.1), for general data instead of the disk data here. Our contribution will be an invariant boundary for arbitrarily many of these maps at once.

### Projective conjugacy and the transverse multiplier

Use the Lorentz form on \(\mathbb R^{d+1}\),
\[
               \mathcal L((x,t),(y,s))=x\cdot y-ts.
\]
For \(p=r e\) with \(0<r<1\), \(|e|=1\), write \(x=x_\perp+x_\parallel e\), and define the Lorentz transformation
\[
 L_p(x,t)=
   \left(x_\perp+\frac{x_\parallel-r t}{\sqrt{1-r^2}}e,\
                     \frac{t-r x_\parallel}{\sqrt{1-r^2}}\right).
\tag{6}
\]
It preserves \(\mathcal L\), and in projective affine coordinates its map \(G_p(x)\) is the spatial component of \(L_p(x,1)\) divided by its last component. The latter is positive on the closed unit ball and a sufficiently small collar. The map preserves the ball and sends \(p\) to zero; \(G_p^{-1}\) is defined on a corresponding collar.

The involutions in (4) are projectively natural:
\[
                     J_p=G_p^{-1}J_0G_p
                         \quad\text{near }S^{d-1}.
\tag{7}
\]
For clarity, this follows from the reciprocal-length identity directly. An invertible projective map \(G\) near an affine point \(p\) has on the line \(p+t v\) the exact fractional-linear parameter formula
\[
     G(p+t v)=G(p)+\frac{t}{1+\gamma t}DG(p)v
\tag{8}
\]
for a constant \(\gamma\) depending on \(p,v,G\); this is obtained by writing each coordinate as the ratio of two affine functions and subtracting its value at \(t=0\). For the maps in (6) their denominators stay positive along the relevant chords, so the signed parameters keep their signs. If the opposite endpoints have signed parameters \(t>0\) and \(-t'<0\), their reciprocal sum is \(1/t-1/(-t')\); under (8) both reciprocals acquire the same additive \(\gamma\), so their difference is unchanged when the direction is transformed to \(DG(p)v\). Since \(G_p\) also maps the reference ball to itself, this verifies (7) by uniqueness of the opposite point in (5). At zero, \(F_B(0,v)=|v|\), and in radial coordinates \(x=\rho u\), \(|u|=1\), (4) becomes
\[
                  J_0(\rho u)=\frac{\rho}{2\rho-1}(-u).
\tag{9}
\]

Introduce smooth collar coordinates \((u,z)\in S^{d-1}\times(-\delta,\delta)\), with \(x=\sqrt{1-z}\,u\) and \(z=1-|x|^2\). A projective Lorentz map \(G(x)=Y/T\), where \((Y,T)=L(x,1)\), satisfies exactly
\[
                     1-|G(x)|^2=\frac{1-|x|^2}{T(x)^2}.
\tag{10}
\]
Its boundary restriction is conformal of factor \(a(u)=1/T(u)\). Here is a direct proof: for a boundary tangent \(v\perp u\), the derivative of \(L(u,1)=T(u)(g(u),1)\) in direction \(v\) equals \(D_vT(g(u),1)+T(u)(Dg(u)v,0)\). The vector \((g(u),1)\) is Lorentz-null and its Lorentz product with \((Dg(u)v,0)\) is zero because \(g(u)\) lies on the sphere. Preservation of the Lorentz length of \((v,0)\) gives \(T(u)^2|Dg(u)v|^2=|v|^2\). Equation (10) gives the transverse derivative of its collar \(z\)-coordinate as \(1/T(u)^2=a(u)^2\) at \(z=0\). The derivative of the new \(z\) in tangential directions is zero there.

The restriction of \(J_0\) to the sphere is the antipodal isometry, and by differentiating (9) its transverse derivative in the \(z\)-coordinate is \(-1\) at zero. Thus for \(J_p\), written in collar coordinates as
\[
                 (u,z)\mapsto (\Theta_p(u,z), Z_p(u,z)),
\]
its boundary map \(g_p(u)=\Theta_p(u,0)\) is the hyperbolic half-turn \(G_p^{-1}(-I)G_p\) restricted to the sphere. By the chain rule and (7), (10),
\[
     Z_p(u,0)=0,\quad
     D_u Z_p(u,0)=0,\quad
     D_u^2 Z_p(u,0)=0,\qquad
         \partial_z Z_p(u,0)=-a_p(u)^2,
\tag{11}
\]
where \(a_p\) is the conformal factor of \(g_p\) in the round metric. The minus sign comes solely from (9); the product of the two positive squared conformal multipliers is the square of that of \(g_p\).

## 3. Choose finitely many Schottky half-turns

Choose \(N\) distinct unit directions \(e_1,\ldots,e_N\); if desired choose them in affine general position (this is possible by avoiding finitely many proper linear/affine conditions on the sphere). For \(N=1\) the following construction also applies. Set \(p_i=r e_i\) with one common \(r\in(0,1)\) sufficiently near one. Use maps \(J_i=J_{p_i}\) and \(g_i=g_{p_i}\).

Compute the boundary conformal scale from (6). If \(A(x,t)=(-x,t)\), the Lorentz matrix of the half-turn is \(L_p^{-1} A L_p\). In the axial spatial coordinate and the \(t\)-coordinate it sends
\[
      (x_\parallel,t)\longmapsto
           \frac{(2rt-(1+r^2)x_\parallel,\ (1+r^2)t-2rx_\parallel)}{1-r^2},
\]
and sends \(x_\perp\) to \(-x_\perp\). Therefore its last component at \((u,1)\) yields
\[
                    a_i(u)=\frac{1-r^2}{1+r^2-2r\, e_i\cdot u}.
\tag{12}
\]
The closed spherical cap
\[
                     I_i=\{u:e_i\cdot u\ge r\}=\{a_i\ge1\}
\tag{13}
\]
is the isometric cap of this involution. Since \(g_i^2=I\), conformal derivative factors satisfy \(a_i(g_i(u))a_i(u)=1\); hence \(g_i\) interchanges the exterior of \(I_i\) and its interior, preserving its boundary. Taking \(r\) close to one makes all caps pairwise disjoint with positive separations. For every \(j\ne i\), \(g_i\) maps \(I_j\) strictly into \(\operatorname{int}I_i\), and \(a_i\) can be made uniformly smaller than some fixed \(\lambda<1\) on all these other caps, by (12) and separation of the \(e_i\).

Choose a closed spherical ball \(J\) of small positive radius, disjoint with positive separation from all the caps and lying in their exterior, such that their exterior minus \(J\) contains a nonempty open set. For example choose its center away from the finitely many \(e_i\), then shrink its radius and take \(r\) sufficiently near one. The factors \(a_i\) are also uniformly at most \(\lambda<1\) on \(J\), by the same formula. Fix these data once and for all. The finite union
\[
                      \mathcal D_i=J\ \cup\!\bigcup_{j\ne i} I_j
\tag{14}
\]
is compact, and \(a_i\) is bounded above by \(\lambda<1\) and below by a positive constant there. Every \(g_i\) takes each of these components into the interior of \(I_i\).

Index words \(w=i_1\cdots i_\ell\) of symbols from \(\{1,\ldots,N\}\) with no repeated adjacent symbols (reduced words), including the empty word. Write \(g_w=g_{i_1}\circ\cdots\circ g_{i_\ell}\) and \(J_w^{\mathrm{ang}}=g_w(J)\). These angular sets are pairwise disjoint, including their boundaries. Indeed for a nonempty reduced word the image lies in \(\operatorname{int} I_{i_1}\) by (13)–(14). Two words with different initial symbols then have disjoint images. If they share an initial symbol, apply its inverse to both and cancel the common initial segment until the remaining words are either one empty and one nonempty, or have distinct first symbols. The empty image is \(J\), disjoint from all caps. This also proves no nonempty reduced word is the identity on \(J\). All the maps \(g_i\) permute this family by left multiplication on reduced words: prepend the letter if distinct from the initial one, and cancel if it is the same because \(g_i^2=I\). Thus the complement of their union is invariant under all \(g_i\).

These are elementary ping-pong facts for a free product of involutions. We will only need disjointness, their transformation rule, and the finite number of words of bounded length.

## 4. Uniform graph-transform estimates

We give estimates for the full maps \(J_i\), not merely their boundary restrictions. To avoid conflict with the angular sets \(J_w^{\rm ang}\), write these collar maps as \(\Phi_i=(\Theta_i,Z_i)\). All norms and derivatives in this section on the sphere are with respect to the round metric, using its Levi-Civita connection. Shrink a common collar about zero so all \(N\) maps are smooth on it, with bounded derivatives of the orders needed below; this is possible by compactness and finiteness. The angular factors on the relevant \(\mathcal D_i\) have a fixed positive lower bound \(a_{\min}\) and upper bound \(\lambda<1\). All estimates below are uniform on these finitely many compact domains; equivalently one may use finitely many smooth coordinate charts and covariant derivative formulas.

Let \(E\) be any of the angular disks \(J_w^{\rm ang}\) which lies in \(\mathcal D_i\), and \(f:E\to\mathbb R\) a smooth graph that is zero on a neighborhood of the boundary of \(E\). The image graph under \(\Phi_i\) has base and height functions
\[
                  T(u)=\Theta_i(u,f(u)),\qquad Y(u)=Z_i(u,f(u)).
\tag{15}
\]
If \(\|f\|_{C^1}\) is small enough, \(T\) maps \(E\) diffeomorphically onto \(g_i(E)\). To justify the global aspect, extend \(f\) by zero on the rest of the sphere (smooth because it vanishes near the boundary), use (15) globally, and consider \(S=g_i^{-1}\circ T\). This map is \(C^1\)-close to the identity uniformly, because all maps and derivatives are bounded on the common collar, the finite collection of \(g_i^{-1}\) is smooth, and \(T=g_i\) at \(f=0\). Consequently it is a local diffeomorphism; being close to identity it is homotopic to identity by the short spherical geodesic homotopy. It is a global diffeomorphism: a local diffeomorphism of a compact connected sphere is a covering, and its degree here is one with positive local orientation, so its number of sheets is one (this also applies to the circle). It fixes the complement of \(E\) pointwise, and hence preserves \(E\) by bijectivity. Thus \(T=g_i\circ S\) maps \(E\) onto \(g_i(E)\). The resulting height function \(f_{\rm new}\) is smooth on \(g_i(E)\), satisfies \(f_{\rm new}\circ T=Y\), and is zero near its boundary.

Let
\[
      A_f=\|f\|_\infty,\qquad B_f=\|Df\|_\infty,\qquad
      C_f=\|D^2f\|_\infty .
\]
We claim there exist constants \(0<q<1\), \(0<\lambda_1<1\), \(M<\infty\), and small \(\eta>0\), depending only on the fixed maps and domains, such that if \(A_f+B_f\le\eta\), then the transform satisfies
\[
 \begin{split}
 A_{f_{\rm new}}&\le q A_f,\\
 B_{f_{\rm new}}&\le\lambda_1 B_f+M A_f,\\
 C_{f_{\rm new}}&\le (1+M(A_f+B_f))C_f+M(A_f+B_f).
 \end{split}
\tag{16}
\]
Only the first derivative smallness is needed to derive these estimates; the second derivative is not presumed small in the derivation.

The first inequality follows from \(Z_i(u,0)=0\), \(|\partial_z Z_i(u,0)|=a_i(u)^2\le\lambda^2\), continuity, and a fixed \(q\in(\lambda^2,1)\) by the mean value theorem on the small collar. The tangent derivatives of \(T\) and \(Y\) in (15) are
\[
         DT=D_u\Theta_i+\Theta_{i,z} Df,\qquad
         DY=D_u Z_i+Z_{i,z} Df.
\tag{17}
\]
They are evaluated at \((u,f(u))\). The inverse \(DT^{-1}\) exists and is bounded uniformly because at \(f=Df=0\), \(DT=Dg_i\) has least singular value \(a_i\ge a_{\min}>0\), and nearby derivatives vary smoothly. Since \(D_uZ_i(u,0)=0\), its size at the graph is at most \(M A_f\). In \(Df_{\rm new}=DY\circ DT^{-1}\), the factor multiplying \(Df\) in norm is \(|Z_{i,z}|\,\|DT^{-1}\|\). At the zero graph this equals \(a_i^2/a_i=a_i\le\lambda\), so for small \(\eta\) it is bounded by \(\lambda_1\in(\lambda,1)\) uniformly. This proves the second inequality.

For the Hessian, use the covariant chain rule for \(f_{\rm new}\circ T=Y\). The coefficients of \(D^2f\) in \(D^2T\) and \(D^2Y\) are respectively \(\Theta_{i,z}\) (a tangent vector at \(T(u)\)) and \(Z_{i,z}\). More precisely,
\[
 \begin{split}
  D^2T &=\Theta_{i,z}D^2 f+\mathcal R_T,\\
  D^2Y &=Z_{i,z}D^2 f+\mathcal R_Y,
 \end{split}
\]
where the remainder tensors involve only \(u,f,Df\) and derivatives of the fixed maps up to second order, with the appropriate connection terms on the sphere. They are smooth in those variables for small heights and slopes. At the zero graph, \(Y=0\), its Hessian is zero, hence \(\mathcal R_Y=0\); consequently \(\|\mathcal R_Y\|\le M(A_f+B_f)\), whereas \(\|\mathcal R_T\|\le M\). The covariant chain rule gives
\[
 (D^2 f_{\rm new})(DT\cdot,DT\cdot)
          =D^2Y-Df_{\rm new}\,D^2T
          =(Z_{i,z}-Df_{\rm new}(\Theta_{i,z}))D^2 f
               +\mathcal R_Y-Df_{\rm new}\,\mathcal R_T .
\tag{18}
\]
Thus the coefficient bound on the old Hessian is
\[
        \big|Z_{i,z}-Df_{\rm new}(\Theta_{i,z})\big|
                                    \,\|DT^{-1}\|^2.
\tag{19}
\]
At the zero graph, \(Df_{\rm new}=0\), \(Z_{i,z}=-a_i^2\), and conformality gives \(\|DT^{-1}\|^2=a_i^{-2}\), so (19) is exactly one. All factors are continuous with locally uniform Lipschitz control in the graph height and slope by smoothness and the positive minimum singular value of \(Dg_i\). (The operator norm is Lipschitz in its entries, and the inverse is smooth on these uniformly invertible maps.) The second inequality of (16) bounds \(\|Df_{\rm new}\|_\infty\) by a constant times \(A_f+B_f\). Hence (19) is at most \(1+M(A_f+B_f)\). The remainder term in (18), after applying \(DT^{-1}\) to its two arguments, is bounded by \(M(A_f+B_f)\) using the same estimates. This proves the last inequality of (16).

This exact balance of a squared transverse multiplier and squared inverse angular stretch is essential. It is what permits uniform second-derivative bounds for arbitrarily long reduced words.

### Iteration of the estimates

Take a nonzero smooth function \(f_\varnothing\) supported in the interior of \(J\), whose \(C^2\) norm is at most \(\epsilon>0\), to be chosen small. For each reduced word define its graph by applying the corresponding sequence of exact collar maps to the seed graph:
\[
 \Gamma_w=\Phi_{i_1}\circ\cdots\circ\Phi_{i_\ell}(\Gamma_\varnothing),
 \qquad
 \Gamma_\varnothing=\{(u,f_\varnothing(u)):u\in J\}.
\tag{20}
\]
By induction every step is a permitted application on \(\mathcal D_i\): the seed lies over \(J\), and for a nonempty suffix the angular image lies in the cap of its initial symbol, which differs from the symbol being prepended. The following common bounds show that the graph transforms are legitimate on the entire word tree, not only finite truncations.

Choose \(\rho\in(\max(q,\lambda_1),1)\). The first two inequalities of (16) imply for a word of length \(\ell\) the estimates
\[
               A_w\le \epsilon q^\ell,\qquad
               B_w\le M_1\epsilon\rho^\ell
\tag{21}
\]
with a fixed \(M_1\). In detail the derivative recurrence gives
\[
 B_\ell\le\lambda_1^\ell\epsilon
                +M\epsilon\sum_{j=0}^{\ell-1}\lambda_1^{\ell-1-j}q^j
                \le M_1\epsilon\rho^\ell
\]
because both \(q/\rho,\lambda_1/\rho<1\) (bound the sum by a geometric series after factoring \(\rho^{\ell-1}\)). Choose \((1+M_1)\epsilon<\eta\); the initial data and their inductive bounds then verify the smallness condition at every step. For the third inequality of (16),
\[
 C_{\ell+1}+1\le
       (1+M(1+M_1)\epsilon\rho^\ell)(C_\ell+1).
\]
Taking the finite product and bounding by the exponential of the full geometric sum gives
\[
 C_\ell\le(1+\epsilon)
     \exp\left(\frac{M(1+M_1)\epsilon}{1-\rho}\right)-1
                \le M_2\epsilon
\tag{22}
\]
for all \(\ell\), with fixed \(M_2\) for \(\epsilon\) in a sufficiently small range. In particular every graph lies in the fixed collar if \(\epsilon\) is small enough and maps diffeomorphically onto the exact angular set \(J_w^{\rm ang}\) by Section 4. Its height \(f_w\) is zero near the boundary of that angular disk and satisfies (21)–(22). This proves existence and the uniform estimates for all words.

## 5. Gluing the invariant global boundary

Define on the entire sphere
\[
       f(u)=
       \begin{cases}
            f_w(u),&u\in J_w^{\rm ang}\text{ for a reduced word }w,\\
            0,&u\notin\bigcup_w J_w^{\rm ang}.
        \end{cases}
\tag{23}
\]
The closed disks are pairwise disjoint, so this is single-valued, and agrees with zero near each disk boundary from its interior side. Estimate (21) shows that heights and slopes vanish uniformly as word length tends to infinity, and (22) bounds all Hessians uniformly by \(M_2\epsilon\).

We justify the global \(C^{1,1}\) assertion including the complement, which may contain accumulation points of infinitely many disks. For any point in that complement, the finitely many disks of bounded word length are closed and avoid the point; their distance from it is positive, except possibly if the point lies on a disk boundary, in which case \(f_w\) vanishes in a neighborhood of that boundary on its own disk. In a neighborhood of a complement point or disk boundary, therefore, the slopes of all other disks converge uniformly to zero as their word lengths grow. For a point \(u\) inside one disk and a point \(v\) outside it nearby, take the first exit point along a minimizing short geodesic from \(u\) to \(v\). Since the function vanishes at its boundary, integration of the gradient along the segment up to the exit gives
\[
         |f(u)|\le \sup_{J_w^{\rm ang}}|Df_w|\,\operatorname{dist}(u,v).
\tag{24}
\]
Thus at every complement point \(f\) is differentiable with derivative zero (using (21), and the vanishing collars for the finitely many nearby bounded-length disks), and the derivatives from the disks tend continuously to that value. The same reasoning applies at their boundaries, so \(f\) is globally \(C^1\), with the supremum bounds on value and gradient inherited from (21).

The gradient is globally Lipschitz, with norm \(O(\epsilon)\), by the uniform Hessian bound (22). Here are details using parallel transport along a short minimizing geodesic. If two points and the whole connecting geodesic lie in one disk, integrate the covariant Hessian along it. Otherwise, for each endpoint lying in a disk, travel along the geodesic to its first exit from that disk (from the corresponding end), where the gradient is zero. The endpoint gradient norms are bounded by \(M_2\epsilon\) times the respective traveled lengths using (22). If both endpoints are in different disks these two traveled segments are disjoint; if they lie in the same disk but the geodesic exits it, the two segments up to exit and from final entry are also disjoint. If either endpoint is outside all disks its derivative is already zero. The difference of the two endpoint gradients after parallel transport is at most the sum of those bounds, hence at most \(M_2\epsilon\) times the geodesic length. This gives the global covariant Lipschitz bound. In ordinary finite coordinate charts it gives a \(C^{1,1}\) norm \(O(\epsilon)\), using the uniform smooth connection coefficients and the \(C^1\) bound; equivalently one may regard the Lipschitz bound in the Euclidean ambient tangent representation using the extra uniformly bounded curvature of the round sphere. No second derivative matching across a Cantor-like accumulation set is required, and none is claimed.

The global boundary graph is invariant under every \(\Phi_i\). For each graph over \(J_w^{\rm ang}\), applying \(\Phi_i\) either prepends the letter \(i\) to give its defined child graph (if the initial letter differs), or cancels it by the exact involutive identity from Section 2, giving the parent graph (if the initial letters agree). The equal angular domain assertion was proved globally in Section 4, so these identities concern the whole graph disks, not just their interior supports. The remaining graph points have \(z=0\); their angular complement is invariant under every \(g_i\) by Section 3, and \(\Phi_i(u,0)=(g_i(u),0)\). Thus each map sends the entire graph onto itself. The composition identities are legitimate: all reduced-word graph values lie in the common collar by (21); when canceling, \(\Phi_i\) is the exact inverse of itself where defined, as verified directly from (4), and the parent graph also lies in that collar.

The global graph is not identically zero because its seed graph is nonzero on the seed disk, unaffected by any other word image. It equals zero on a nonempty open portion of the exterior of the caps outside \(J\), since every nonempty word image is inside a cap and the empty one is \(J\).

## 6. Convexity and exact equality of the Hilbert norms

Return to Euclidean radial coordinates and set
\[
          r(u)=\sqrt{1-f(u)},\qquad
          D=\{\,s u:\ |u|=1,\ 0\le s<r(u)\,\},
\tag{25}
\]
where the origin is included. For small \(\epsilon\), \(r\) is positive and \(C^{1,1}\), with \(r-1\) small in that norm. Its radial graph is precisely the collar graph of Section 5, expressed in the \(x\)-coordinates. By taking \(\epsilon\) still smaller if necessary we ensure \(\min_u r(u)>r_{\rm centers}\), where \(r_{\rm centers}\) is the common radial coordinate \(r\in(0,1)\) of the \(N\) centers chosen in Section 3 (not the radial function in (25)). Thus all these points lie in the interior of \(D\).

We verify strict convexity without making an unjustified smoothness assumption at accumulation directions. Put \(q(u)=1/r(u)\), and extend it homogeneously by
\[
                     p_K(x)=|x| q(x/|x|)\quad(x\ne0),
          \qquad p_K(0)=0 .
\]
Its sublevel \(p_K\le1\) is exactly the radial closed body of (25). The function \(q\) is \(C^{1,1}\) and its distance to 1 in that norm is \(O(\epsilon)\), because composition with the smooth scalar function \((1-f)^{-1/2}\) on a fixed small range preserves the estimates. Hence for sufficiently small \(\epsilon\),
\[
                   \nabla_S^2 q+q I\ \succeq\ \tfrac12 I
                                     \quad\text{almost everywhere}.
\tag{26}
\]
Indeed all weak second derivatives are bounded in norm by the global \(C^{1,1}\) estimates for the perturbation; the constant \(1\) gives the identity. For the homogeneous extension the Euclidean Hessian, at almost every nonzero \(x\), has radial kernel and on the perpendicular directions is the matrix in (26) divided by \(|x|\). These formulas follow by differentiating \(p_K(ru)=r q(u)\) at almost-everywhere twice differentiability points of the angular function; the distributional Hessian agrees with the locally bounded ordinary almost-everywhere Hessian because \(p_K\) is locally \(C^{1,1}\) off zero. Thus the distributional Hessian is positive semidefinite on every open set avoiding zero.

This implies convexity along every segment whose line misses zero, not merely almost all lines. For a compact segment away from zero, convolve \(p_K\) on a small open neighborhood with a smooth approximate identity. Its Hessian is positive semidefinite by the distributional matrix inequality, so it is convex along the segment. Uniform convergence yields convexity of the original restriction. Along a line through zero the positively homogeneous function is linear on each ray with slopes \(-q(-u)<0<q(u)\), giving convexity there as well. Hence \(D\) is convex.

It is strictly convex. For two distinct boundary points on a line missing zero, their line direction has a nonzero component perpendicular to every radial direction along the segment, bounded uniformly away from zero in a sufficiently small neighborhood of the segment. By (26) the second derivative in that fixed line direction has a uniform positive distributional lower bound throughout that neighborhood; convolving and then passing to the limit gives a strictly convex restriction along the segment. Hence every interior point of the chord has \(p_K<1\). If the line passes through zero, the two distinct boundary points must lie on opposite rays (each positive ray has only its single boundary point), and \(p_K<1\) on the open chord by its piecewise-linear expression. So the boundary contains no nontrivial line segment. In particular the Hilbert metric is the usual strict convex one, and the radial boundary is globally \(C^{1,1}\). Equation (26) is the claimed uniform positive tangential Hessian property.

Now for every chosen \(p_i\in D\) and every nonzero vector \(v\), let \(x=p_i+t v\) be the positive ray endpoint of \(\partial D\), uniquely defined by convexity. By Section 5, the boundary is invariant under \(J_{p_i}\); thus the map sends \(x\) to a point on the opposite ray lying on \(\partial D\), which is its unique negative endpoint. The exact calculation (5), using the unchanged ball function \(F_B\) in the map, gives
\[
                       F_D(p_i,v)=F_B(p_i,v).
\]
For \(v=0\) the equality holds trivially by homogeneity. This is (2), and follows for every direction without a limiting or approximation error. By (3) all \(N\) points are Riemannian.

Finally \(D\) is not an ellipsoid. Its boundary agrees with the unit sphere on a nonempty open patch of directions by Section 5, but differs on the seed patch. If an ellipsoid shared an open patch of the unit sphere, its defining nonzero quadratic polynomial would vanish on that spherical patch and hence on the whole sphere by real analyticity on the connected sphere. Its quadratic polynomial would then be a scalar multiple of \(|x|^2-1\): restrict to antipodal points to remove the linear part and diagonalize/evaluate the quadratic part on unit directions. Thus the ellipsoid would be exactly the unit ball, contradiction. A Hilbert domain is a Cayley–Klein hyperbolic model precisely when it is an ellipsoid (the projective image of the ball), so this is a non-hyperbolic example.

The centers \(p_i=r_{\rm centers} e_i\) remain in affine general position if the \(e_i\) were chosen so, since the scaling is common. In particular in dimension two all triples may be noncollinear; the construction works for arbitrarily large finite \(N\). No number of selected Radon or Riemannian points alone can force hyperbolicity at this regularity. The construction does not contradict the two-point rigidity with twice differentiable endpoints in Kurusa's Theorem 4.4, because only \(C^{1,1}\) regularity is asserted and the second derivative need not extend to accumulation directions.

## 7. Prior distinctions and audit scope

The individual chord involution is classical (Kurusa formula (3.1), building on Falconer's dynamical method); projective covariance of (1), formula (3) for the ball and Lorentz conformality are classical. Falconer's 1983 result and Kurusa's Theorem 5.2 already give two-point counterexamples, specifically with failure of twice differentiability at the two line endpoints. Our new construction imposes exactly the disk data at arbitrarily many selected centers simultaneously by a separated family of hyperbolic half-turns, with a uniform \(C^{1,1}\) graph transform and strict convexity across all accumulation directions. It is distinct from the known \(i>0\) chord-function tomography results and from later tentative external-source two-point X-ray counterexamples. We invoke no assertion about arbitrary prescribed configurations, exact number of Riemannian points, infinite source sets, or twice-differentiable boundaries. The direct historical question answered is the unrestricted finite-cardinality aspect of Kurusa equation (5.1), and its stronger Riemannian-point analogue.

Direct current source: Kurusa (2020), equation (5.1), and Theorems 4.4 and 5.2; Falconer (1983) is credited through Kurusa’s stated antecedent, not by claiming independent inspection of the full Falconer article. The targeted current source screen and the live WRS (14,045 records) and AIRR (5,299 records) exact alias scans at 00:12 UTC on January 2 returned no matching arbitrary-finite-center C¹,¹ construction. The canonical repository tree at 7ea964c3 likewise contained no matching Hilbert Riemannian/Radon or chord-involution construction. Four independent internal cold reconstructions (root, comb, discovery, and prior) verified the complete argument, specifically the chord involution, projective collar multiplier, separated cap dynamics, graph transform, uniformly controlled weak Hessian and convexity, and exact Riemannian norms. This is a scoped prior screen and internal mathematical review, not formal peer review.

