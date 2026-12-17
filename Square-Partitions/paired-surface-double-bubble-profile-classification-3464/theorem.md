# Which small double-bubble profiles occur on a closed surface?

## Abstract

We classify normalized small-area perimeter germs at fixed shares on closed surfaces with nondegenerate simple-spectrum global scalar maxima. We prescribe two smooth responses simultaneously in each conformal class. At equality this gives arbitrary open sets of areas with extra unequal-share transitions while preserving the entire equal-share perimeter. The proof uses a regular-singular Volterra system and a rescaling estimate at the moving separator.

## 1. Setup and results

Let \(M\) be a connected smooth closed surface, not assumed orientable. We minimize perimeter of finite-perimeter partitions into two chambers of areas \((1-p)V,pV\) and their exterior, with all tensions one and interfaces counted once. Write
\[
 J_g(V,p)=I_g(V,p)/\sqrt V
\]
for the normalized minimum. The share \(p\in(0,1/2]\) is fixed unless explicitly varied. Interchanging chamber names handles the other half. Germs at zero are from \(V\ge0\); smooth means smooth up to zero and \([V^j]\) denotes a Taylor coefficient. Each realization is an equality on some positive interval reaching zero, not only equality of jets. No simultaneous prescription at different fixed shares is meant.

Assume every global maximum of scalar curvature \(S_g\) is nondegenerate, with two distinct eigenvalues \(0<h_1<h_2\) of \(-\nabla^2S_g\). This is the **simple-peak hypothesis**; there may be several such maxima. At each peak choose a unit \(h_1\)-eigenvector \(X\), and let \(Z\) be a perpendicular unit vector. Let \(F_\pm(p,r)\), \(r=\sqrt V\), be the two local normalized stationary lengths, with limiting axis from the first outer center toward the second along \(\pm X\). They are defined by the local critical systems recalled in §2. Suppress the peak index when unambiguous. At a single peak put
\[
 \begin{split}
 A(V)&=\tfrac12(F_+(p,r)+F_-(p,r)),\\
 B(V)&=\begin{cases}
 (F_+(p,r)-F_-(p,r))/r^5,&p<1/2,\\
 -2\partial_p F_+(1/2,r)/r^5,&p=1/2 .
 \end{cases}
 \end{split} \tag{1}
\]
The derivative at equality uses the smooth labeled branch through that share, not the minimum over the branches. At equality,
\[
 B(V)=\frac{2(P_1-P_2)}{V^2}, \tag{2}
\]
where \(P_i\) are the physical pressures on the positive branch relative to the exterior, in the convention length variation equals the pressure-weighted sum of area variations. Thus the second datum is measurable from that branch even though the two lengths agree. Reversing \(X\) exchanges the signs and negates \(B\).

Here are the four constants needed to test a proposed first germ \(A\). For the standard unit-area planar double bubble with these shares let \(P_*\) be its perimeter, and \(c_i,R_i\) its two outer centers and radii. Put
\[
 f_p(y)=\min\left(0,\frac{|y-c_1|^2-R_1^2}{2R_1},
 \frac{|y-c_2|^2-R_2^2}{2R_2}\right),
 \qquad \beta=-\tfrac12\int_{\mathbb R^2} f_p(y)\,dy .
\]
The constant \(\gamma\) is the quadratic coefficient of the normalized standard shot in constant **scalar** curvature, specified by the two area integrals and length integral in [S, §3, (5)]. The topological datum is \(\chi(M)\), the Euler characteristic. Call \(A\) admissible at \(p\) if it is smooth and, for some real \(S\),
\[
 A(0)=P_*,\qquad [V]A=-\beta S,\qquad [V^2]A>\gamma S^2,
 \qquad
 \begin{cases}
 S>0 &\text{if }\chi(M)\ge0,\\
 S\text{ arbitrary} &\text{if }\chi(M)<0 .
 \end{cases} \tag{3}
\]

**Theorem 1 (paired inverse at one peak).** In every smooth conformal class on \(M\), among simple-peak metrics with a unique scalar maximum, the pairs in (1) are exactly
\[
 A\text{ admissible},\qquad
 B\text{ any smooth real germ}.
\]
When constructing the initial metric one may require any prescribed \(a=\nabla^3 S_g[X,X,X]>0\) at the peak, so that the choice of \(X\) can be made intrinsic. If a given single-peak metric already has the desired two Taylor series, one can instead keep its full peak jet and prescribe the exact germs by a conformal change flat at that peak, supported in any neighborhood of it and arbitrarily small in the smooth topology.

**Theorem 2 (the perimeter germs).** With a unique simple peak the possible \(J_g(V,p)\) are precisely
\[
 \begin{cases}
 A(V)-\tfrac12 V^{5/2}|B(V)|,&0<p<1/2,\\
 A(V),&p=1/2,
 \end{cases} \tag{4}
\]
with (3) and \(B\) arbitrary smooth. Allowing any finite number of global maxima under the simple-peak hypothesis gives exactly the finite minima of expressions (4) whose \(A\)'s have the same Taylor coefficients through order two. In fact a list of length \(q\) with that common jet can be realized at \(q\) tied peaks, with the corresponding \(B\)'s prescribed even in the equal case. No uniqueness of the representation is asserted.

**Theorem 3 (phase changes invisible on the equal-share slice).** In Theorem 1 at \(p=1/2\), choose \(a>0\) and \(B(0)=0\). At every sufficiently small \(V>0\):

* The minimum \(I_g(V,p)\) as a function of the share has a first-derivative jump of magnitude \(V^3|B(V)|\) at equality if \(B(V)\ne0\). When \(B(V)=0\) it is \(C^2\) but not \(C^3\) there.
* On the side \(p<1/2\) near equality there is exactly one share giving two minimizing partitions if \(B(V)<0\) and none otherwise. Whenever present this unequal coexistence is a genuine corner in the share, with non-isometric minimizers. For each fixed \(\delta>0\) there are no further such unequal shares on \([\delta,1/2)\) once \(V\) is sufficiently small.

In particular the extra transition can occur on **any relatively open set** of small positive \(V\), as a germ. For a fixed admissible \(A\), all these examples can have the same equal-share perimeter germ and the same infinite metric jet at the peak. At precisely equal areas the two labeled minimizers are a single partition after forgetting labels. There is no claim uniform as a share vanishes.

## 2. Local branch facts and necessary jets

We use the public frame reduction [R], its recentering and moment expansion [S], the parity and triangular calculation [G], and the critical-shot stationarity test in [P, §5.3]. The two-scale argument below will explain the coordinate details at equality. In particular we do not apply [P]'s unequal-share inverse theorem at equal shares.

Use probability density \(-f_p/(2\beta)\), centroid \(Y=\mathbb E y\), and centered coordinates \(x,z\) along the ordered center axis and the vertex chord. Write \(\lambda_\parallel=\mathbb E x^2>\lambda_\perp=\mathbb E z^2>0\), \(T_{2m}=\mathbb E[xz^{2m}]\). By [G, §§2–3] and [Q],
\[
 T_{2m}(p)<0\ (p<1/2),\qquad T'_{2m}(1/2)>0\quad(m\ge1),\qquad
 \mathcal R(p)=-\mathbb E[x^3]/T_2(p)\quad(p<1/2).
\]
The quotient increases strictly from 3 to \(R_*\), with the endpoint expansion in [G, (9)]. The endpoint and global quotient facts used in Theorem 3 are computer-assisted through [Q].

At each peak the normalized lengths from [S, (13)] have, for positive and negative small \(r\), four local critical frames near the four signed eigenframes, obtained by [S, (14)]. The diagonal Jacobian blocks at the limiting frames are \(\beta(-\nabla^2 S_g)\) and \(\beta(\lambda_\parallel-\lambda_\perp)(h_2-h_1)>0\). The implicit systems and expansions are local, with no requirement that the peak be the only one or that its cubic be nonzero. They are smooth with a share parameter on compact subintervals of \((0,1)\), as in [G, §2].

Each critical network is stationary and changing its initial vertex gives the same network on the opposite transverse branch. For clarity, the rank argument of [P, §5.3] does not require separation of the two signs by an angular cone: the three parameters are two translations and a rotation at the planar limit. Orient the arcs from one vertex to the other. In an area-preserving variation the three signed normal fluxes are equal, since their differences give the two area derivatives. The first junction is balanced, so the length derivative is the terminal force paired with terminal displacement, minus the sum of signed curvatures times the common flux. The two displacements and that flux are independent in the frame family, since rotation about the terminal point has flux minus half the squared chord length at the limit. Rank persists. Thus terminal balance and zero curvature sum hold, proving stationarity for arbitrary variations with common endpoints. The initial position and one tangent direction are nonsingular parameters near a rigid motion, and reversing the vertex keeps the axial sign. Local shooting and critical-point uniqueness identify the other transverse branch. This proof uses no punctured chart through the middle of the figure and applies also to the straight separator limit.

Consequently there are just the two indicated lengths \(F_+,F_-\) at each peak from these frames. The full minimum is the least of them over the peaks, for all sufficiently small \(r>0\): every minimizing frame limits to one of the indicated frames by [S, Theorem 1], and all the shots are genuine competitors. For one peak, equal lengths mean two minimizing labeled partitions, while the lower of two unequal lengths gives just one, by [R]'s two-frame count. The reversal of signed scale and the label exchange from [G, (3)] give
\[
 F_\sigma(p,-r)=F_{-\sigma}(p,r),\qquad
 F_\sigma(1-p,r)=F_{-\sigma}(p,r).
\]
Stationarity under share variation gives \(\partial_p F_+=r(P_2-P_1)\), since the physical area rates are \(-r^2,r^2\) and the length has been divided by \(r\). This proves (2).

With \(S=\max S_g\) and \(b=\nabla^3 S_g[X,Z,Z]\), [S, (13)] and [G, (4)–(5)] now yield
\[
 \begin{split}
 A(V)&=P_*-\beta S V+
 \left[\gamma S^2+\tfrac\beta2(\lambda_\parallel h_1+\lambda_\perp h_2)\right]V^2
 +O(V^3),\\
 B(0)&=
 \begin{cases}
 -\frac\beta3 T_2(p)(3b-a\mathcal R(p)),&p<1/2,\\
 \frac\beta3 T'_2(1/2)(3b-aR_*),&p=1/2 .
 \end{cases}
 \end{split} \tag{5}
\]
The odd difference \(F_+-F_-\) vanishes to order at least five in \(r\), including with share derivatives. Thus the quotients in (1) and the even mean are smooth in \(V\) up to zero, by iteration of even smooth division \(u'(r)/(2r)\). Gauss–Bonnet gives \(\int S_g\,dA_g=4\pi\chi(M)\); for \(\chi(M)\ge0\), a nonpositive maximum would be impossible or give identically zero curvature. This proves necessity in (3). All peaks have the same first two coefficients of \(A\); any with strictly larger quadratic coefficient than the least can be discarded, since the competing terms in (4) are \(O(V^{5/2})\). This gives the necessity in Theorem 2 as well.

## 3. Setting the scalar maximum and the Taylor series

### 3.1. Allowed peak heights

Use \(S_{e^{2w}g}=e^{-2w}(S_g-2\Delta_g w)\) with Laplacian the sum of pure second derivatives in Euclidean coordinates. For a positive maximum, first make curvature positive at some point by a cut-off negative quadratic exponent in orthonormal coordinates. For a negative maximum when \(\chi(M)<0\), solve
\[
 \Delta_g w=(S_g-\overline S_g)/2
\]
where the bar denotes area mean; the new curvature is everywhere negative. We use the standard mean-zero Poisson solvability on a connected closed manifold: on the space of mean-zero \(H^1\) functions the Dirichlet form is coercive by Poincaré, giving the weak solution, smooth by elliptic regularity. In either nonzero case use an arbitrarily small conformal perturbation from [G, §4] to make the maximum unique, nondegenerate and simple without losing its sign. A positive constant metric multiple sets the desired height exactly.

For a zero maximum when \(\chi(M)<0\), take a nonnegative smooth \(H_0\) vanishing only at one point with positive definite simple Hessian there. Choose \(d>0\) so \(\int(S_g+dH_0)\,dA_g=0\) and solve \(\Delta_g w=(S_g+dH_0)/2\). The new curvature \(-d e^{-2w}H_0\) has the required maximum, with simple negative Hessian also for the new metric. These constructions give one peak; §8 explains how to prepare several at the same height before applying the remaining local steps.

### 3.2. The strict quadratic range

Choose any \(0<h_1<h_2\) giving the desired coefficient in (5); this is possible by (3), for example by scaling the pair \(1,2\). To change the current eigenvalues \(h_i^0\) at a peak, keep its orthonormal eigenframe and use local coordinates \(w=(\xi,\zeta)\) in those directions. Take the quartic
\[
 P(w)=\big((h_1-h_1^0)\xi^4+(h_2-h_2^0)\zeta^4\big)/48 .
\]
A large cutoff derivative could create a higher maximum. Instead choose \(0\le\chi\le1\) equal to one near zero, zero for \(|w|\ge d_0\), with
\[
 |w|\,|D\chi|+|w|^2|D^2\chi|\le C\eta
\]
on the punctured disk. A fixed smooth cutoff of \(\eta\log(|w|/d_0)\), one below \(-1\) and zero above 0, works for \(0<\eta<1\). For the conformal exponent \(\chi P\), the new scalar curvature is
\[
  S-\tfrac12\Big((1-\chi)H^0[w,w]+\chi H[w,w]\Big)
 +O(\eta |w|^2+|w|^3),
\]
where the two diagonal forms have entries \(h_i^0,h_i\), respectively. Indeed the Euclidean second derivatives of \(P\) give the indicated quadratic change; the nonconstant coefficients of the Laplacian and its first-order terms contribute \(O(|w|^3)\). The constants are independent of the two cutoff parameters. First make \(\eta\) and then \(d_0\) small. The interpolated form is uniformly positive, so there is no competing maximum in the punctured disk. The center and its height are unchanged, and the Hessian is the prescribed one. All modifications can be supported separately at finitely many peaks.

### 3.3. Higher terms

Choose \(a>0\) as desired and then \(b\) to give \(B(0)\) by (5). Exponents \(u\xi^5+v\xi\zeta^4\) near the peak change these two cubic entries by \(-240u,-48v\), independently, as in [G, §4]. For each \(j\ge3\) in increasing order we now use first \(\zeta^{2j}\), then \(\xi\zeta^{2j}\) in the conformal exponent, with separate coefficients.

Here is the precise response on the stationary lengths. A homogeneous term \(P_k\) of degree \(k\ge5\) multiplied by \(u\) and cut off outside a neighborhood of the peak leaves lower powers of \(r\) unchanged, and adds to \([r^k]F_\sigma\)
\[
 2u\beta\,\mathbb E(\Delta P_k)(\sigma x,z) . \tag{6}
\]
Choose either transverse branch, here the positive one. Indeed, differentiate along the conformal path. By stationarity and exact scaled areas the derivative equals the direct scaled length response minus the two scaled pressures times the direct scaled area responses. In coordinates divided by \(r\), the exponent variation is \(r^k P_k\), the arcs tend smoothly to the signed planar figure and the scaled pressures tend to \(R_i^{-1}\). Dividing by \(r^k\) thus gives the limiting integral of \(P_k\) against interface length minus \(2\sum R_i^{-1}\) times the respective cell integrals. This is (6) per unit \(u\), by the planar distributional identity \(\Delta f_p=2\sum_i R_i^{-1}1_{B_i}-\mu\) for the two standard cells \(B_i\) and interface length \(\mu\), translated and reflected accordingly. Equivalently this is the integration by parts of [G, §3]. The limit is independent of \(u\) and the computation holds with share derivatives by smoothness of the local systems. Integrate on the bounded parameter segment. All such changes preserve the peak conditions along that segment by taking the cutoffs sufficiently small in \(C^4\) after multiplication by the monomial.

By (6), the even monomial changes \([V^j]A\) per unit coefficient by \(2\beta(2j)(2j-1)\mathbb E z^{2j-2}>0\). The odd monomial then changes \([V^{j-2}]B\) by
\[
 4\beta(2j)(2j-1)
 \begin{cases}
 T_{2j-2}(p),&p<1/2,\\
 -T'_{2j-2}(1/2),&p=1/2 .
 \end{cases}
\]
This is nonzero in either case. No previously fixed coefficient is altered.

Cut off the two exponents of stage \(j\) on small enough disks so the sum of their \(C^{j+2}\) norms is \(<2^{-j}\epsilon_0\), possible since \(j+2<2j\). Their series converges smoothly, with arbitrarily small total \(C^4\) change. Negative definite peak Hessians and the global scalar bound persist by strict local concavity and compactness off the peak neighborhoods. The coefficients are continuous functions of finite metric jets by the implicit systems of [G, §2]. This gives a baseline \(g_*\) matching the requested two Taylor series. In the last assertion of Theorem 1 we instead take the supplied baseline directly.

## 4. The common nonlinear system

We work at one peak, using [P, §§3, 5, 6.2] for the tame calculus, the two-scale critical coordinates and the weighted contraction estimate. The important differences are that the perturbing function has **Cartesian** arguments, the share is retained as a parameter, and we control two responses. At equal shares the separator passes through the planar centroid, so using [P]'s annular-arc argument there without a change of function space would not be justified.

Fix the share \(p\), using \(P\) as the variable share near it in this and the next sections. Write \(r=st\) with \(s\) an initially signed small number, \(0\le t\le2\), \(N\ge6\) an integer. In a large coordinate box \([-R,R]^2\) let \(\mathcal E\) consist of smooth functions \(f\) zero on the lower half \(w_2\le0\). This is a tame Fréchet space in the \(C^k\) grading by subtracting a fixed tame extension of the lower-side restriction, as in [P, §3]. At the origin each such \(f\) is flat. Take a fixed smooth cutoff \(\chi_0\) one on a sufficiently large smaller box and zero near the boundary. In the coordinate \(v=w/r\), with lengths divided by the physical scale, use the metric matrix
\[
 G(v)=e^{2s^N(\chi_0 f)(tv)}g_*(st v) . \tag{7}
\]
For positive \(s,t\) this corresponds to the single physical exponent \(s^N(\chi_0 f)(w/s)\). We choose the boxes large enough that \(\chi_0=1\) for all tested arcs and enclosed regions after multiplication by \(t\), including the small extra neighborhoods needed to solve the equations.

The local system is as follows.

* Use parameters \((c,\alpha)\) as in [P, §5.1]: the baseline recentered frame is based at \(w=r c\), with angle \(\alpha\) from a signed eigenframe in a local trivialization. Retain in the \(v\)-plane its solved initial vertex and three initial directions, rescaling speeds by the conformal factor. For the new metric solve for three curvatures, three stopping lengths and a free common terminal point by the six endpoint and two area equations. The Euclidean Jacobians are invertible by [R, §4] and the rotation argument of [P], including at a straight internal arc. Unlike in [P], the ODE and area primitive use smooth Cartesian data everywhere, including \(v=0\). The elementary tame implicit and ODE arguments in [P, §3] therefore apply with parameter \(P\).
* For normalized length \(W\), divide the \((c,\alpha)\)-gradient by \(s^4t^4\). At the baseline the leading parameter-dependent part is \(r^4(\beta H[c,c]/2+G_4(o,U_\alpha,P))\) by [S, (13)], with \(G_4\) the quartic frame term and \(H=-\nabla^2 S_{g_*}(o)\). The critical Jacobian is invertible by §2. The perturbation in \(W\) has factor \(s^N\) times a function flat in \(t\): integrate the derivative with respect to an independent amplitude in (7), using flatness of \(f(tv)\) at zero on the bounded chart. It remains flat with the finite parameter derivatives. Thus the division costs only a fixed loss in \(t\), and the critical roots and values are smooth tame through \(s=0\), uniformly for \(0\le t\le2\).
* By the rank test in §2 the critical networks are stationary for \(st\ne0\) with the identity continuing to the axes. Their two transverse choices coincide as networks, and relabeling takes the positive branch at \(P\) to the negative at \(1-P\) when both shares are in the system. Indeed after exchange the same stationary arcs have the signed limiting data of that box; initial-data and critical uniqueness apply. Near equality take the share interval symmetric. Denote these local normalized critical values by \(W_\pm(P,s,t,f)\). For fixed \(s>0,f\), as \(t\downarrow0\) these are the local lengths of §2 for the physical metric, by returning to the initial vertex and terminal chord in its normal coordinates as in [P, §5.3]. The identification holds with the share parameter by local uniqueness, also for a peak that does not win globally.

Write \(\mathcal Z\) for the tame space of smooth functions on \([0,1]\) flat at zero. Use the following map \(\mathcal D(s,f)\in\mathcal Z^2\), now on \(0\le t\le1\), with \(W_\pm\) evaluated at \(P=p\):
\[
 \begin{cases}
  s^{-N}\left(W_+-A(r^2)-r^5 B(r^2)/2,\ W_--A(r^2)+r^5 B(r^2)/2\right),&p<1/2,\\
  s^{-N}\left(W_+-A(r^2),\ -2\partial_P W_+-r^5B(r^2)\right),&p=1/2 .
 \end{cases} \tag{8}
\]
Here \(A,B\) are the desired germs. The map is smooth tame across \(s=0\) and vanishes at \((0,0)\). For \(f=0\) the two unscaled residuals are flat functions of \(st\) by §3. For the change from \(f=0\) differentiate the critical value along the line to \(f\). Critical parameter motions drop out, and the factor \(s^N\) and flatness in \(t\) established above apply before division. This remains true after \(\partial_P\).

For any direction \(\psi\) supported in the region where \(\chi_0=1\), the scaled derivative \(s^{-N}D_f W_\sigma[\psi]\) is
\[
 \int_{\Gamma_\sigma}\psi(tv)\,dl_G
 -2\sum_{i=1}^2\Pi_{i,\sigma}\int_{\Omega_{i,\sigma}}\psi(tv)\,dA_G ,
 \tag{9}
\]
where \(\Gamma_\sigma\) is the network, \(\Omega_{i,\sigma}\) the finite chambers and \(\Pi_{i,\sigma}\) the pressures in scaled units. This is the exact stationary response of [P, (10)] before subtracting signs, including a smooth extension to the axes. The second component at equality is \(-2\partial_P\) of (9) on the positive branch **holding the direction fixed**. We construct a smooth tame linear right inverse on a whole neighborhood for the derivative of (8) in \(f\).

## 5. Lifting a trace into Cartesian controls

On a small closed angular interval \(J\) strictly in the upper half-plane \(n_2(\theta)>0\), \(n(\theta)=(\cos\theta,\sin\theta)\), we use an exposed arc traced as
\[
 v=\lambda(t,\theta)n(\theta),
 \qquad U(t,\theta)=t\lambda(t,\theta).
\]
We only take intervals where rays hit the specified outer arc exactly once and transversely, and the segment up to that arc lies in the larger or first chamber except possibly for a short central part at equal shares. Section 7 includes all such extra traces, even when the separator moves back and forth across the origin. The radius \(\lambda>0\) is smooth tame by the implicit arc equation and is independent of \(t\) at \(s=0\). In a small neighborhood \(\partial_t U\) stays positive. Shrinking \(J\), the inverse \(T(\rho,\theta)\) of \(U(\cdot,\theta)\) exists smoothly up through a fixed radius greater than \(\sup_J U(1,\cdot)\), using \(0\le t\le2\).

For \(b_0\in\mathcal Z\) use a trace lifting
\[
 \psi(\rho n(\theta))=\eta(\theta)\chi(\rho)
 \widetilde b_0(T(\rho,\theta)), \tag{10}
\]
where \(\eta\) is a nonzero smooth nonnegative function supported in the interior of \(J\), \(\widetilde b_0\) is a fixed tame extension through 1, and \(\chi\) equals one through all the tested radii and vanishes before the inverse chart ends. Extend by zero elsewhere. This is a Cartesian member of \(\mathcal E\) since its polar representation is flat at \(\rho=0\). It is linear in \(b_0\).

### A scale estimate

We prove this lifting is smooth tame, a fact not implied by the naive conversion of arbitrary flat polar functions to Cartesian ones. The ordinary conversion is continuous linear with bound in \(C^k\) by a polar \(C^{2k}\) norm, by [P, §7]. Thus the lifting is smooth, with derivatives computed in polar coordinates. To prove tameness, consider \(w=d v'\) on \(1/2\le |v'|\le2\), at small dyadic \(d>0\). In this paragraph the letter \(d\) denotes only this scale.

On a fixed compact interval of positive \(z\)'s, put \(t=dz\) in the shot construction and
\[
 f_d(y)=d^{-4} f(d y).
\]
Enlarge the original box if needed; the new \(y\)-box is fixed and \(d\) small. Flatness gives
\[
 \|f_d\|_{C^k}\le C_k d^{k-4}\|f\|_{C^k} \tag{11}
\]
by applying Taylor's bound to each derivative up to \(k\). In these coordinates the amplitude in (7) is \(s^N d^4\) on \(f_d(zv)\). In the divided critical equations its perturbation has factor \(s^{N-4}z^{-4}\) times the integrated amplitude derivative. There is now no division by \(d\) and \(z\) is bounded away from zero. In particular the entire construction, including \(\lambda(dz,\theta)\), is a smooth tame operation on the independent inputs \(s,d,f_d\) through \(d=0\) on that compact interval. The baseline terms depend on \(sdz\) with removable division as in §4. The same holds for
\[
 T_d(\rho,\theta)=T(d\rho,\theta)/d ,
\]
by solving \(z\lambda(dz,\theta)=\rho\) for \(z\) with \(1/2\le\rho\le2\). A fixed positive compact \(z\)-interval suffices by the uniform upper and positive lower bounds for the radii and for the inverse derivative. The cutoffs are constant at these small radii. All low-norm neighborhoods required for these operations are available uniformly by (11), taking low indices at least four. Equivalently the rescaled equations may first be considered for independent \(f_d\) near zero and \(d\) near zero, and their roots identified with the original ones by uniqueness.

On this annulus the output at \(d v'\) uses \(b_d(z)=\widetilde b_0(dz)\) composed with \(T_d\). For the map and each fixed derivative order in \(s,f\), the rescaled operation is smooth tame and linear in \(b_d\); parameter directions for \(f\) are rescaled by the same rule (11). Its order-\(k\) estimate can therefore be taken of the form
\[
 C_k\left(\|b_d\|_{k+D}+
 \|b_d\|_b\Big(1+\sum\|u_d\|_{k+D}\Big)\right), \tag{12}
\]
with \(b,D\) fixed for that derivative order, \(D\ge4\), and \(u_d\) ranging over \(f_d\) and the rescaled directions. Norms in this display are smooth sup norms through the indicated order. The scalar parameters and directions are locally bounded. To get (12), use a joint tame estimate on a low-norm neighborhood and homogeneity in the linear argument, scaling it to have a bounded small low norm. The argument with a derivative in \(b_0\) replaces it by its direction; higher derivatives in that linear argument vanish.

For \(k+D\ge b\), flatness gives \(\|b_d\|_{k+D}\le C_k d^{k+D}\|b_0\|_{k+D}\). Use this bound for the constant part of (12) as well, but use just the bounded low norm of \(b_d\) in the products with \(u_d\). By (11) the resulting high-norm terms all carry at least \(d^k\). This absorbs the \(d^{-k}\) cost of returning to Cartesian derivatives in \(w\). Cover the punctured neighborhood by these annuli and use the ordinary compact composition estimates away from the origin. This proves smooth tameness of (10) with a fixed additive loss, including all parameter derivatives. The same proof applies to the finite sums and different exposed arcs used below.

## 6. Unequal shares: two strictly delayed traces

Suppose \(p<1/2\). Use the upper near-vertical cone of [P, §4], with small negative axial component. Both signs have only the larger chamber along the rays up to the respective exposed outer arc. In the limiting figures the positive branch reaches strictly farther. Reflect in the vertical axis to get a disjoint upper cone where the negative branch reaches strictly farther. The strict comparisons persist. On each cone use (10) with its own trace variable \(b_\pm\) and the inverse for its **farther** branch. Add the two lifted controls. On the nearer branch the trace is evaluated at
\[
 d(t,\theta)=T(U_{\rm near}(t,\theta),\theta),
 \qquad 0\le d\le c t,\quad 0<\partial_t d\le c<1
\]
as in [P, (11)], since the limiting reaches are constant multiples of \(t\) with strict ratio. On the farther branch the trace argument is \(t\).

For each branch the arc integral in (9) contributes the corresponding trace times its angular speed, integrated against \(\eta\). The two farther contributions are diagonal with strictly positive coefficients, uniformly bounded below. The two nearer ones are delayed. The polar area integrals in each cone are of the form \(\int K(t,\theta,u)b_\pm(u d)\,du\,d\theta\) or with \(t\) in place of \(d\), with \(0\le u\le1\). Indeed set \(t|v|=U_{\rm far}(ud,\theta)\) for the nearer branch and take \(d=t\) for the farther one. The polar Jacobian is
\[
 (d/t)^2 u\,\lambda_{\rm far}(ud,\theta)\,
 \partial_t U_{\rm far}(ud,\theta),
\]
and \(d/t\) extends smoothly and tamely at zero. See [P, (10)–(13)].

Divide by the diagonal and solve on \(\mathcal Z^2\) as in [P, §6.2]. Explicitly, writing the vector \(b=t^L b_1\) and dividing through by \(t^L\), with a large fixed integer \(L\), leaves identity plus integral terms of total absolute coefficient norm at most \(C(c^L+1/(L+1))<1/2\). Their argument derivatives have absolute value at most one. The same proof works with a finite matrix using the induced row norm. The inverse is smooth tame; §7.3 recalls the estimates also for the more delicate signed delays. This gives the required right inverse to \(D_f\mathcal D\) in this case.

## 7. Equal shares: independent Euler responses

### 7.1. Two exposed arcs with distinct logarithmic share derivatives

Now \(p=1/2\), and only the positive branch, with the **variable** share \(P\), is used in (9). In the limiting plane the two equal radii are \(R_1=R_2\), the ordered centers are \((-R_1/2,0),(R_1/2,0)\), and the central separator is vertical. Rays in a compact angular interval in the open upper-left quadrant meet the first exterior arc transversely. For nearby \(P\) let \(\lambda(P,t,\theta)\) be that outer radius on the actual scaled branch. A subscript \(P\) denotes the share derivative at equality. We show that on the limiting figure \(\lambda_P/\lambda\) is not constant in angle on any such open interval.

Before area normalization take outer radii \(1,h\), centers \((0,0),(d,0)\) with \(d=\sqrt{1-h+h^2}\), and let \(\mu(h)\) be the axial mean for the density proportional to
\[
 \max(0,w_1,w_2),\quad
 w_1=(1-u^2-v^2)/2,\quad w_2=(h^2-(u-d)^2-v^2)/(2h).
\]
At \(h=1\), \(\mu=1/2\) and \(\mu'(1)>0\). Indeed differentiating the quotient of moments gives a positive normalizing factor times the integral of
\((u-1/2)\partial_h w_2\) over the second cell. Ties are null, the supports are uniformly bounded, and the score derivatives bounded there. The cell lies in \(u>1/2\) up to its boundary, and
\[
 \partial_h w_2=\tfrac12(1-d'^2)
 +\tfrac12((u-d)/h+d')^2+\tfrac{v^2}{2h^2}>0 .
\]
The share has finite positive derivative in \(h\) by [Q, §2]. In the centered normalized plane the first circle has center \(c_1=(-R_1\mu,0)\). If \(\lambda_P/\lambda\) were constant \(k\) on an arc, its velocity there would be \(k\lambda n\). Differentiating the circle condition and projecting onto the outward circle normals \(N_c\) gives
\[
 (c_1'-k c_1)\cdot N_c+(R_1'-k R_1)=0
\]
on an open set of normals, with primes now in \(P\). Both coefficients must vanish. This contradicts the nonzero derivative of the center-to-radius ratio.

Choose two disjoint small angular intervals \(J_i\), \(i=1,2\), in that quadrant with disjoint ranges of the limiting \(\lambda_P/\lambda\). Use (10) on each with variable \(b_i\) and inverse \(T\) based on \(U(t,\theta)=t\lambda(1/2,t,\theta)\). All inverses, weights and cutoffs are taken separately on each interval. The trace lift is held fixed when differentiating the share; suppress its interval index in intermediate formulas.

Write \(m(v)=\sqrt{\det G(v)}\), \(\ell(P,t,\theta)\) for metric angular speed on the first outer arc, and \(\Pi_j(P,t)\) for scaled pressures. Ignoring for the moment the short central segment, the angular contributions to (9) from the outer arc and the whole first radial segment are
\[
 \eta\left[\ell(P,t,\theta)b_i\big(T(t\lambda(P,t,\theta),\theta)\big)
 -2\Pi_1(P,t)\int_0^{\lambda(P,t,\theta)}
 z\, m(z n)\,b_i\big(T(tz,\theta)\big)\,dz\right].  \tag{11}
\]
Use the extended \(b_i\) as necessary; the upper cutoff is identically one on these tested radii also for nearby shares. At equality the first term is \(\eta\ell b_i(t)\). The integral is a Volterra term evaluated on \(b_i(ut)\) by the substitution of §6. Differentiating the upper limit gives a multiple of \(b_i(t)\). The metric is independent of \(P\); differentiation of the pressure gives another Volterra term. In the second output \(-2\partial_P\) applied to the first term of (11) gives a multiple of \(b_i(t)\) and the derivative term
\[
 -2\eta\ell\,\frac{\lambda_P}{\partial_t U}
 \,t b_i'(t).
\]
Thus the local top rows, after applying \(t\partial_t\) to the first output, have columns
\[
 \begin{pmatrix}
 \int_{J_i}\eta_i\ell\,d\theta\\[2pt]
 -2\int_{J_i}\eta_i\ell\lambda_P/(\partial_t U)\,d\theta
 \end{pmatrix},\qquad i=1,2 . \tag{12}
\]
At \(s=0\), \(\partial_t U=\lambda\), so the determinant is nonzero by the disjoint ranges and positive first entries. Uniform invertibility persists on the whole test interval for small parameters.

For the first row the derivative of a Volterra integral adds **no** undelayed derivative of \(b_i\). Indeed for \(K=K(t,u)\),
\[
 t\partial_t\int_0^1 K(t,u)b_i(tu)\,du
  =K(t,1)b_i(t)+\int_0^1(t K_t-K-uK_u)b_i(tu)\,du ,
\]
by integration by parts. Angular variables may be passive here.

### 7.2. All contributions of the separator

The separator can drift through the origin. In the scaled coordinates, near the origin the separator is a graph \(v_1=g(v_2,P,t)\), the first chamber on the left. At \(s=0,P=1/2\) the graph is zero. For nearby data and the chosen angular intervals there is a small **signed** crossing radius \(k=k(P,t,\theta)\) determined by
\[
 k n_1=g(k n_2,P,t).
\]
The derivative in \(k\) of the left minus right side stays strictly negative since \(n_1\) is bounded away from zero and \(g_{v_2}\) is small. The implicit graph is smooth tame. There are no other separator intersections on a positive ray: off a small central neighborhood the limiting separator is compactly separated from these ray segments. The same separation excludes other outer arcs or junctions. Thus for \(k>0\) the segment \(0<z<k\) belongs instead to chamber two, and for \(k\le0\) there is no such segment.

We may extend \(U(t,\theta)=t\lambda(1/2,t,\theta)\) smoothly to small negative \(t\) using a fixed tame extension of \(\lambda\), retaining a positive derivative. Use its inverse extension \(T\) at small negative arguments and extend \(b_i\) by zero there, smoothly by flatness. Differentiation in \(\theta\) gives
\[
 \partial_\theta k=k L_0,\qquad
 L_0=\frac{g_{v_2} n_2'-n_1'}{n_1-g_{v_2}n_2} ,
\]
where the primes are angular derivatives. Consequently the angular speed of the separator for \(k>0\) is \(k D_0\), with the smooth positive factor \(D_0=|L_0 n+n'|_{G(k n)}\). The exact correction to (11) is
\[
 \eta\left[
 kD_0\,b_i(T(tk,\theta))
 -2(\Pi_2-\Pi_1) k^2\int_0^1
 u\,m(uk n)b_i(T(tuk,\theta))\,du\right]. \tag{13}
\]
For positive \(k\) this includes the added interface and the change of chamber pressure in the radial integral. For nonpositive \(k\) it is zero by the extension. In particular there is no nonsmooth positive-part operation left at \(k=0\).

Let \(a_u=T(tuk,\theta)\), \(0\le u\le1\). Here \(u=1\) includes the boundary term. At equality \(k\) and its \(t\)-derivative tend uniformly to zero as \(s\to0\) in a small parameter neighborhood by the divided systems of §4. Thus at \(P=1/2\)
\[
 |a_u|\le c t,\qquad |\partial_t a_u|\le c<1 \tag{14}
\]
after shrinking, uniformly in the parameters. Also \(a_u/t=uk/\lambda(1/2,a_u,\theta)\) is smooth tame. Both \(t\partial_t\) for the first output and \(\partial_P\) for the second can differentiate the trace argument. These terms are multiples, with bounded smooth tame coefficients, of \((a_u b_i'(a_u))\), not bare derivatives. Indeed
\[
 \begin{split}
 k t\,\partial_t a_u
 &=a_u\lambda(1/2,a_u,\theta)\,T_\rho(tuk,\theta)
 (k+t\partial_t k),\\
 k\,\partial_P a_u
 &=a_u\lambda(1/2,a_u,\theta)\,T_\rho(tuk,\theta)
 \partial_P k .
 \end{split}
\]
Every differentiated trace in (13) has at least the prefactor \(k\). These formulas remain valid at a zero or negative radius. Thus the central segment does not affect (12).

### 7.3. Inverting the Euler–Volterra system

Set \(\mathscr E b=t b'(t)\) componentwise, for the two-vector \(b=(b_1,b_2)\). To match a desired output \((y_0,y_1)\in\mathcal Z^2\), match \((\mathscr E y_0,y_1)\) after differentiating the first row. This is equivalent since the undifferentiated residual vanishes at zero. Multiply by the inverse matrix (12). By (11)–(14) the system now has the form
\[
 \mathscr E b+C(t)b(t)+\int_0^1 K(t,u)b(tu)\,du
 +\sum\int\big(L(t,y)b(d(t,y))+M(t,y)(\mathscr E b)(d(t,y))\big)\,dy
 =h(t), \tag{15}
\]
where \(h\) is the transformed right hand side and each signed delay \(d\) satisfies (14) with \(d/t\) smooth tame. The last integrals are over fixed compact parameter sets and may act on a single component. All coefficients are smooth tame and bounded in low norms on a common neighborhood. Values at negative arguments are zero.

For a large positive integer \(L_*\), use \(\mathscr E b=t^{L_*}w\) as unknown, so
\[
 b=t^{L_*}S_{L_*}w,\qquad
 S_{L_*}w(t)=\int_0^1 v^{L_*-1}w(vt)\,dv .
\]
This recovers the flat solution with no integration constant. Divide (15) by \(t^{L_*}\). The right hand side is flat with only a fixed derivative loss. On the left there is identity on \(w\), plus integrals whose total coefficient norm (sum of integrals of absolute row norms, uniformly in \(t\)) is bounded by
\[
 C(1/L_*+c^{L_*})<1/2 . \tag{16}
\]
Indeed the undelayed \(b\) terms get the integral factor \(1/L_*\); the delayed terms gain \((d/t)^{L_*}\), including when the input is \(\mathscr E b\). All resulting arguments \(\varphi\) are \(vt,uvt,d\) or \(vd\) and have \(|\partial_t\varphi|\le1\), \(\varphi(0)=0\).

Here are details of the inverse estimate including signed delays. In the Banach space of \(C^k\) functions on \([0,1]\) vanishing through order \(k\) at zero, extension by zero to \([-1,0]\) is bounded with the same norm. All terms preserve this space. In derivative order \(i\le k\) the highest unknown derivative in a term \(C_*(t,y)w(\varphi(t,y))\) has the coefficient \(C_* (\partial_t\varphi)^i\), still bounded after integration by the same contraction constant. All other terms involve lower derivatives of \(w\). Thus in the equivalent norm \(\sum_{i=0}^k \varepsilon^i\|w^{(i)}\|_\infty\), for sufficiently small \(\varepsilon\) depending on \(k\) and local coefficient bounds, the nonidentity part is a contraction. The solutions for all \(k\) agree by uniqueness at order zero, giving a smooth flat solution. Continuous dependence follows in every norm by subtracting the equations and applying these locally bounded inverses to the change in data and the operator difference acting on the fixed old solution.

For the tame bound use [P, §6.2] on each component with the zero extensions. Explicitly let \(M_k\) be one plus the sum of the \(C^k\) norms of coefficients and arguments after weighting. On a neighborhood with bounded \(M_1\) and bounded \(C^1\) weighted right hand side, the solution is \(C^1\)-bounded. In order \(k\ge2\), a lower term with \(d_0\) derivatives on the coefficient and \(j\) on \(w\), \(1\le j<k\), has remaining argument derivative orders summing to \(k-d_0\). Interpolation bounds it by a constant times
\[
 M_k^{(\max(d_0-1,0)+k-d_0-j)/(k-1)}
 (1+\|w\|_{C^k})^{(j-1)/(k-1)}.
\]
The exponents sum to at most one and the second is strictly below one. Terms with \(j=0\) cost at most a constant times \(M_k\). Absorb the lower terms by Young's inequality and the highest derivatives by (16), obtaining
\[
 \|w\|_{C^k}\le C_k(M_k+\|h/t^{L_*}\|_{C^k}).
\]
Thus the inverse is continuous tame. The forward weighted family is smooth tame, including composition with the signed delays after the continuous linear zero extension. [Ham, II, Theorem 3.1.1] gives a smooth tame inverse family. This argument also covers §6 with its simple weights and no zero extension. Returning through \(S_{L_*}\) and the Cartesian liftings of §5 gives a smooth tame linear right inverse to \(D_f\mathcal D\) at equality.

## 8. Completing the realization and making tied peaks

### 8.1. The nonlinear step

By §§5–7, on an open neighborhood of \((0,0)\) the derivative of (8) in \(f\) has a smooth tame family of linear right inverses \(R_{s,f}\). For the map
\[
 (s,f)\longmapsto(s,\mathcal D(s,f))
 \quad\text{from }\mathbb R\times\mathcal E
 \text{ to }\mathbb R\times\mathcal Z^2
\]
a derivative right inverse sends \((\dot s,y)\) to
\((\dot s,R_{s,f}(y-\partial_s\mathcal D(s,f)\dot s))\). The spaces are tame and this is a smooth tame family. Hamilton's submersion theorem [Ham, III, Theorem 1.1.3] gives output \((s,0)\) for arbitrarily small positive \(s\). For any desired finite \(C^m\) control, \(m\ge4\), use \(N>\max(m,5)\) from the start, restricting the input neighborhood to bound \(\|f\|_{C^m}\). The physical exponent in §4 then has \(C^m\) size \(O(s^{N-m})\), is flat at the peak and supported in a disk shrinking to it. This allows any smooth neighborhood and preserves the scalar bounds and strict local peak. For one fixed solution, identification with the local stationary branches for all sufficiently small \(t>0\) gives exactly (1) by (8). This proves Theorem 1 and the one-peak assertion of Theorem 2.

### 8.2. Several tied peaks

We give the promised preparation at a prescribed common scalar height, so that the local constructions can be made independently. Start with the one peak of §3.1 at height \(S\), in orthonormal coordinates there with the positive definite form \(H^0=-\nabla^2 S_g\), and put \(Q(y)=H^0[y,y]/2\). Choose a smooth \(\Phi\le0\) on the plane equal to \(-Q\) outside the unit disk, having precisely \(q\) zeros inside, each a strict simple quadratic maximum. For example put a negative definite quadratic with distinct eigenvalues around each of \(q\) distinct centers in the half-unit disk, and interpolate by disjoint cutoffs to a strictly negative background there. In the outer ring interpolate to \(-Q\), which is strictly negative on the ring.

Solve \(\Delta P=-(\Phi+Q)/2\) in the plane by convolution with \((2\pi)^{-1}\log|y|\). This is smooth, with \(P=O(\log|y|)\) and \(\nabla P=O(1/|y|)\) at infinity by compact support of the source. Cut off at radii \(L,2L\) with a fixed rescaled cutoff, \(L\) large and fixed. The extra Laplacian terms are \(O(L^{-2}\log L)\), dominated by the strictly negative background \(-Q\) on the annulus. Thus \(-Q-2\Delta P\) after cutoff has exactly the chosen zero maxima and is strictly negative elsewhere.

For each zero \(y_i\) take a disjointly supported smooth \(P_i\) equal to \(-|y-y_i|^2/8\) near it. Use the physical exponent
\[
 \delta^4\Big(P(w/\delta)+\sum_i u_i P_i(w/\delta)\Big)
\]
in a shrinking chart at the peak, with small \(\delta>0\). Write \(S_{\delta,u}\) for the resulting scalar curvature. On the fixed scaled disk through radius \(2L\),
\[
 \frac{S_{\delta,u}(\delta y)-S}{\delta^2}
 =-Q(y)-2\Delta\Big(P+\sum_i u_iP_i\Big)(y)+O(\delta).
\]
This extends smoothly with parameters across zero by the conformal formula and Taylor expansion; the metric at the peak in these coordinates is Euclidean. At \(\delta=0,u=0\) the \(q\) local maxima continue smoothly and the derivative of their critical values in \(u\) is the identity since \(-2\Delta P_i=1\) near \(y_i\). Choose \(u(\delta)\) by the finite implicit function theorem to keep all those rescaled values zero. Strict concavity in the chosen peak neighborhoods and a compact negative gap off them in the scaled disk exclude any further equal or higher points there. Outside the disk the original curvature is unchanged and strictly below \(S\). The new maxima are simple for small \(\delta\), since the scaled Hessians approach the indicated distinct negative eigenvalues and the metric tends to the Euclidean metric there.

Now use §§3.2–8.1 separately near the \(q\) peaks. The common leading jet in (3) allows the same \(S\) and compatible positive simple Hessians at all of them. Use disjoint supports throughout. The shots for the fixed final metric are local for sufficiently small areas, so none of the other changes affects its prescribed germs. Taking the finite minimum as proved in §2 completes Theorem 2.

## 9. The equal-share phase diagram

Use a unique peak, \(a>0\), \(p=1/2\) and \(B(0)=0\). Then \(3b=aR_*\) by (5). For \(q=1/2-P\) put
\[
 L(q,r)=\frac{F_+(1/2-q,r)-F_-(1/2-q,r)}{q r^5}.
\]
This is smooth and even in both variables, by the parity and divisions in §2, and \(L(0,r)=B(r^2)\). From [G, (9)–(10)], \(\mathcal R(1/2-q)=R_*-\kappa q^2+O(q^4)\) with \(\kappa>0\), so
\[
 L(q,r)=B(r^2)+q^2 C(q,r),\qquad
 C(0,0)=\tfrac13\beta(1/2)T'_2(1/2)a\kappa>0 .
\]
In particular \(\partial_q L/q\) is positive in a fixed neighborhood. The function increases strictly on the positive \(q\) side, and is positive at a fixed sufficiently small positive \(q\) for all small \(r\). There is therefore exactly one unequal root there if \(B(V)<0\), and none otherwise. The root is simple whenever it exists, and
\[
 q=\sqrt{-B(V)/C(0,0)}\,(1+o(1))
\]
along such areas tending to zero. On compact smaller-share intervals away from equality there are no further zeros for small \(r\) by the strict range in [Q] and the leading coefficient [G, (4)]. Exchanging the two branches at an unequal root gives the asserted two minimizers and corner. An isometry cannot exchange them for all sufficiently small scales: it would have to fix the unique peak and its simple eigendirections, and \(a>0\) forces its differential to fix the directed \(X\). Isometries with that fixed point and these differential choices form a finite set. A countersequence would therefore give a fixed isometry reversing the limiting ordered axis. The unequal areas determine the ordering even when the shares tend to equality.

At equality the physical length difference is exactly \(V^3 q L(q,\sqrt V)\). Its order in \(q\) is one if \(B(V)\ne0\), giving the stated derivative jump, and three otherwise, giving matching first and second but unequal third derivatives of the two winning sides. This singularity is in the **share** variable.

Finally, for any relatively open \(U\subset(0,\epsilon)\) choose a smooth \(B\le0\) negative exactly on \(U\), flat off it, including at zero. For instance take countably many nonnegative smooth bumps \(\eta_i\) compactly supported in \(U\) whose positive sets cover it, and use
\[
 B=-\sum_{i\ge1}\frac{2^{-i}\eta_i}{1+\|\eta_i\|_{C^i}} .
\]
With the zero extensions this converges in every smooth norm. For empty \(U\) use zero. Fixing an admissible \(A\), prepare the common baseline for \(A,0\) in §3 and apply the flat part of Theorem 1 for each of these \(B\)'s. All peak jets and the full equal-share minimum germ are shared. This proves Theorem 3.

## Dependencies and scope

* [P] [Prescribing the entire small-area coexistence curve of a surface double bubble](https://github.com/blakestone-x/math/blob/463acbb6933c5b098ebb34a5581dab56e211216d/Square-Partitions/exact-surface-double-bubble-coexistence-prescription-3459/theorem.md), SHA-256 3e8c9bcdf780b87004419ec24ad98df96cc8b4856bc8489c488ac6c7b8c9bb62. We use its tame calculus, critical coordinates, stationarity test and delayed estimates, not its unequal-share conclusion at equality.
* [G] [Generic uniqueness and the coexistence curve of small surface double bubbles](https://github.com/blakestone-x/math/blob/1d5227e179cc1df8bcc77aacd057c6f736323b17/Square-Partitions/generic-small-surface-double-bubble-phase-3454/theorem.md), §§2–5.
* [Q] [A sharp third-moment ratio for planar double bubbles](https://github.com/blakestone-x/math/blob/4a8ce14d2d5f433ec4e02b22c560cca034015af5/Square-Partitions/sharp-planar-double-bubble-moment-ratio-3450/theorem.md), with [interval certificate](https://github.com/blakestone-x/math/blob/4a8ce14d2d5f433ec4e02b22c560cca034015af5/Square-Partitions/sharp-planar-double-bubble-moment-ratio-3450/verify.js).
* [S] [Curvature jets select the axis and the labeled sides of small double bubbles](https://github.com/blakestone-x/math/blob/5835518f3ef024990e4efd7af9e845e47a5a4401/Square-Partitions/curvature-axis-selection-small-double-bubbles-3441/theorem.md).
* [R] [Small double bubbles on closed surfaces: an exact frame-bundle reduction](https://github.com/blakestone-x/math/blob/158c520dbd4c83eedffb03cec2d0f73974c22d51/Square-Partitions/small-surface-double-bubble-frame-reduction-3438/theorem.md).
* [Ham] R. S. Hamilton, [The inverse function theorem of Nash and Moser](https://doi.org/10.1090/S0273-0979-1982-15004-2), Bull. Amer. Math. Soc. (N.S.) 7 (1982), 65–222, II §§1–3, III Theorem 1.1.3.

For a different one-chamber prescribed-profile construction compare Grimaldi–Pansu, [Calibrations and isoperimetric profiles](https://arxiv.org/abs/math/0701203), §8.3, on rotationally symmetric caps. The present inverse concerns two positive chambers, fixed-share germs and a simultaneous branch or pressure observable on closed surfaces. The literature screen of December 17, 2026 included prescribed isoperimetric profiles, Riemannian double bubbles and pressure differentiability. No historical priority, formal verification or external peer review is claimed.
