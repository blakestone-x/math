# Which instability comes first in a cylindrical bubble flower?

**All cyclic modes, odd frustration, and a parity split at buckling**

Research note, 17 December 2026. Equal film tensions, free parallel plates, one ring, $N\ge3$, positive septum length. Second variation only. The rational checks in §7 use the companion file **check.py**.

## Abstract

We determine the first loss of infinitesimal stability of every regular one-ring cylindrical bubble flower. After the planar volume constraints are imposed, only the sign of the central excess pressure decides planar stability. In the nonconstant plate direction there are only two possible winners: the central oscillation and the highest available cyclic frequency. This holds for arbitrary variations, without assuming a symmetry type for the lowest mode. We prove uniqueness of the switch for each of three, four and five petals. With six or more petals the vertical winner is always the petal mode. Its real multiplicity is two for odd counts and one for even counts. At zero central pressure the true odd and even critical heights approach the same limit strictly from opposite sides, with a quadratic spacing law in inverse petal count. In particular the odd seven-petal height differs from the value in Brakke–Morgan's Table 3.

The proof combines an exact rank-one formula for the volume constraints with a monotonicity of the two endpoint costs after the arc variables are eliminated. It also gives a finite inertia rule at **any** height, including heights already beyond the first instability.

## 1. Problem, parameters and result

Use Brakke and Morgan's [BM, §§1–4] model. Between horizontal plates distance $H$ apart, a central chamber of volume $V_c>0$ is surrounded by $N$ identical petals, each of volume $V_p>0$. There is an unbounded exterior. The interfaces are cylinders over a regular circular-arc network, including flat radial septa; the chambers meet at $120^\circ$ and the films meet the plates orthogonally. Count each film once; no plate cost. The pressure outside is zero, tension one. We consider smooth variations respecting the plates and all finite volumes, **not** just symmetric or equilibrium variations. Stability means nonnegative second variation. Kernel and index refer to normal speeds, ignoring tangential reparametrization. Two horizontal translations and rotation around the vertical axis give the three rigid modes.

Use the horizontal section scaled to **height one**. The inner and outer junction radii in this section are $0<r<R$; put $s=R-r$. Actual lengths at height $H$ are divided by $\sqrt H$. Define

$$
\alpha=\pi/N,\quad a=\alpha-\pi/6,\quad b=\alpha+\pi/6,\quad
q=\cot\alpha/\sqrt3,\quad P=1+3q^2=\csc^2\alpha .
$$

The signed curvature from center to petal, curvature from petal to exterior, lengths of the respective arcs, and central excess pressure in the reference section are

$$
k=\frac{\sin a}{r\sin\alpha}=\frac{\sqrt3(1-q)}{2r},\qquad
K=\frac{\sin b}{R\sin\alpha}=\frac{\sqrt3(1+q)}{2R},\qquad
\ell=\frac{2a}{k},\qquad L=\frac{2b}{K},\qquad p=k+K .
\tag{1}
$$

At $N=6$, take $\ell=r$: it is the side of the regular hexagon of circumradius $r$. The actual central pressure is $\sqrt H\,p$. The reference areas are

$$
V_c/N=a/k^2-r/(2k),\qquad V_c/N+V_p=b/K^2+R/(2K),
\tag{2}
$$

with first expression $r^2\sin\alpha\cos\alpha$ at $k=0$. These are the signed sectors plus triangles of [BM, (7)–(13)]. Indeed, on the bisector of each angle $2\alpha$ the two circle centers have signed coordinates $-1/(2k\sin\alpha)$ and $1/(2K\sin\alpha)$; the endpoint chord lengths are $2r\sin\alpha,2R\sin\alpha$. In the inner arc parametrization the radius squared is proportional to $1+1/(4\sin^2\alpha)-\cos(kt)/\sin\alpha$ with arclength $t$ from the midpoint. The outer formula has a plus sign and $K$ in place of $k$. Both arcs are polar graphs: the radial dot products of position with the respective normals are $(1-\cos(kt)/(2\sin\alpha))/k$ and $(1+\cos(Kt)/(2\sin\alpha))/K$, positive (for $a<0$ use $\cos a-2\sin\alpha=-\sqrt3\sin a>0$). Thus inner radii are at most $r$, outer radii at least $R$. The straight case is immediate.

We assume (2) gives $0<r<R$, excluding disappearance of either ring of vertices or the septa. Each right side is a positive constant depending on $N$ times its radius squared. Consequently $V_c/V_p$ decreases strictly with $\rho=R/r$ on $1<\rho<\infty$ and tends to zero at infinity.

**Theorem 1 (complete onset).**

1. The height-independent, planar part is stable exactly for $p\ge0$, equivalently $qs\le r+R$. If $p>0$ its kernel consists just of rigid modes. If $p=0$ there are exactly $N-3$ additional real kernel dimensions, one cyclic block for each $j=2,\ldots,N-2$ with the conjugate pairing understood. If $p<0$ each of these blocks has a negative direction. Only $N\ge7$ can reach $p\le0$; the unstable side has the **smaller** $V_c/V_p$.
2. There is a unique first vertical threshold $H_{\rm v}=(\pi/\tau_{\rm v})^{2/3}$, computed by (6)–(9) below. On the vertically nonconstant part the second variation is positive definite below this height, nonnegative with the described kernel at this height, and has a negative direction above it. Thus full stability holds precisely when $p\ge0$ and $H\le H_{\rm v}$. The planar and vertical kernel dimensions add at a simultaneous threshold.
3. All first vertical modes have the first nonconstant Neumann profile between plates. Their cyclic frequencies are either $j=0$ (central mode, one real dimension) or $j=\lfloor N/2\rfloor$ and its conjugate (petal mode, one real dimension for even $N$, two for odd $N$). At a tie take their direct sum. For $N\ge6$ the petal mode always wins. For each $N=3,4,5$ there is one switch value $\rho_* \in (1,\infty)$ defined by (9). Petal wins for $\rho<\rho_*$, central for $\rho>\rho_*$; equality is exactly the tie.

The classification concerns the **onset** of negative second variation, not nonlinear stability at a neutral point, global minimization, post-buckling equilibria, or dynamical growth rates. In particular one may speak of a vertical threshold even for a flower already planarly unstable.

## 2. From normal speeds to four endpoint variables

Number junction rays by $i$ modulo $N$, counterclockwise. Arc $i$ goes from ray $i$ to $i+1$. Use normal speeds $U_i$ from center to petal, $V_i$ from petal to exterior, and $W_i$ on the radial septum at ray $i$ in the positive angular direction, parametrized from inner to outer. In the local radial and angular frame at a ray the two inner normals, outgoing arc first, are $(\sqrt3/2,\pm1/2)$, the two outer normals $(\sqrt3/2,\mp1/2)$. Compatibility is exactly

$$
U_i(0)-U_{i-1}(\ell)=W_i(0),\qquad
V_i(0)-V_{i-1}(L)=-W_i(s).
\tag{3}
$$

Expand in Neumann cosines $\cos(n\pi z/H)$, $0\le z\le H$, and in cyclic characters $e^{2\pi\mathrm{i}ji/N}$, using $\mathrm{i}^2=-1$. The cosine basis diagonalizes the derivative form on the full $H^1$ interval, not only on functions satisfying a prescribed endpoint derivative. Suppress $i$ on Fourier amplitudes, put $y=\pi j/N$, $d=\sin y$, $c=\cos y$, $m=d^2$, and $\tau=n\pi/H^{3/2}$. Up to a positive common normalization in each block the form is the sum over these three edges of

$$
\int_0^T\Big(|F'|^2+(\tau^2-\kappa^2)|F|^2\Big)\,dt
$$

with $(F,T,\kappa)=(U,\ell,k),(V,L,K),(W,s,0)$, plus

$$
-\frac{k}{\sqrt3}\big(|U(0)|^2+|U(\ell)|^2-2|W(0)|^2\big)
+\frac{K}{\sqrt3}\big(|V(0)|^2+|V(L)|^2-2|W(s)|^2\big).
\tag{4}
$$

Indeed [BM, Theorem 2, (1)–(3)] gives the bulk gradient and curvature terms and the negative junction sum. In its cyclic convention the three signed perpendicular curvatures may be ordered as $(0,k,-k)$ at the inner end and $(0,-K,K)$ at the outer end, septum first. This gives (4), also matching [BM, (29),(30)] on the alternating mode. The plate contributions vanish. In reference coordinates the horizontal derivative and curvature terms gain a factor $\sqrt H$ versus $1/\sqrt H$ for the vertical derivative, giving the stated $\tau$.

For $n>0$ the first-order volume conditions are automatic. For $n=0,j=0$ they are $\int U=\int V=0$. For $n=0,j\ne0$ the central condition is automatic, and the petal condition is

$$
\int V-\int U+(e^{2\mathrm{i}y}-1)\int W=0 .
\tag{5}
$$

Each integral is over its own edge. The sign in (5) uses the right septum as outgoing and the left as incoming to petal $i$.

Here and below smooth compatible separated speeds used for equality or instability are genuine variations. At each triple ray choose the unique horizontal vector value with the specified normal components by (3). Its first horizontal derivative matrix can be chosen to realize the three derivatives along incident edges, after subtracting differentiation of the normals. Indeed the three functionals $B\mapsto \nu_i\cdot B t_i$ on matrices are independent: with consistent quarter-turns of the three outward unit tangents $t_i$ into normals, they evaluate a linear combination of $1,\cos(2\theta),\sin(2\theta)$ at three angles spaced by $120^\circ$. Normal sign changes do not affect independence. Extend these value and first jets by a horizontal affine field near the junction. Each residual trace vanishes to second order along its edge. The product of smooth defining functions for the **other** two arcs restricts there to the square of arclength times a nonvanishing smooth function by transversality. Divide out this product, extend the resulting smooth trace in the desired normal direction, and multiply the product back. Summing these corrections realizes the exact traces. Patch with ordinary extensions away from junctions. All steps are smooth in the vertical variable, with no vertical component, hence tangent to both plates. Finally correct the volumes at order two by the implicit function theorem using disjoint interior-edge bumps on a spanning tree of the chamber adjacency graph, including the exterior: their volume derivative columns are the tree incidences with exterior row omitted, up to nonzero factors. This also explains why the full compatible speed space suffices for the inertia tests.

For endpoint coordinates $X=(u,e,v,f)$ set

$$
\begin{aligned}
U(0),U(\ell)&=e^{\mathrm{i}y}(u\pm\mathrm{i}e)/2,\\
V(0),V(L)&=-e^{\mathrm{i}y}(v\pm\mathrm{i}f)/2,\\
W(0)&=\mathrm{i}w,\quad W(s)=\mathrm{i}z_1,\qquad
 w=du+ce,\qquad z_1=dv+cf .
\end{aligned}
$$

These are exactly all compatible endpoints. The resulting matrices are real symmetric, acting on complex amplitudes; formulas below for real squares mean Hermitian forms on complexification. For the real dimension of an eigenspace or the real index, sum complex dimensions over **all** $j=0,\ldots,N-1$. This counts a non-real character and its conjugate together, and a self-conjugate character once.

## 3. The vertical problem and exclusion of all intermediate frequencies

For either arc take the corresponding triple
$(T,\kappa,b_0)=(\ell,k,-k/\sqrt3)$ or $(L,K,K/\sqrt3)$, the last entry being its junction coefficient in (4). Write

$$
E=\eta\tanh(\eta T/2)+b_0,\qquad
O=\eta\coth(\eta T/2)+b_0,\qquad \eta^2=\tau^2-\kappa^2.
\tag{6}
$$

Use subscripts $i,o$ for inner and outer, not the ray index. For imaginary $\eta=\mathrm{i}\lambda$ use $-\lambda\tan(\lambda T/2)$ and $\lambda\cot(\lambda T/2)$ respectively before adding $b_0$; at zero use $0,2/T$. For $\tau>0$ fixed endpoints have a unique minimizing interpolant, since $|\kappa|T\le\pi$ and the zero-endpoint form is strictly positive by the Dirichlet inequality. The interpolant solves $F''=\eta^2F$. Splitting the endpoint values into even and odd parts about the midpoint and integrating by parts gives the arc contributions $(E_i u^2+O_i e^2)/2$ and $(E_o v^2+O_o f^2)/2$. Each $E,O$ is strictly increasing in $\tau>0$ by evaluating at the higher-frequency minimizer with its nonzero fixed endpoints. Also $O>E$ by the same formulas, since $\eta/\sinh(\eta T)>0$ with the indicated continuations.

Thus the entire vertical block has the index and nullity of the following explicit form on $X$:

$$
\frac12(E_i u^2+O_i e^2+E_o v^2+O_o f^2)
+(D_s+B_i)w^2+(D_s+B_o)z_1^2-2J_s w z_1 ,
\tag{7}
$$

where

$$
B_i=(1-q)/r,\quad B_o=-(1+q)/R,\quad
D_s=\tau\coth(\tau s),\quad J_s=\tau/\sinh(\tau s).
$$

The septum terms follow by the same endpoint calculation. The omitted zero-endpoint directions are positive and orthogonal for the form. In particular (7) is still valid **below** the thresholds where further elimination might be singular. For fixed geometry all four arc coefficients tend to infinity with $\tau$; the pure septum derivative form is nonnegative. Only finitely many vertical wave numbers can contribute to index or nullity. In fact the block form is strictly increasing in the positive-definite order by the fixed-endpoint minimum property.

The symmetric central zero of $E_i$ exists at positive $\tau_c$ precisely if $N<6$: then $k>0$ and the zero is above $k$. Otherwise put $\tau_c=0$. To check this, at zero frequency $E_i=-k\tan a-k/\sqrt3=-2(1-q)/(r(1+3q))$ with the straight limit. The outer symmetric zero $\tau_o$ of $E_o$ always exists and lies in $(0,K)$, since the value at zero is $K(1/\sqrt3-\tan b)<0$ (limit $-\infty$ for $N=3$) and at $K$ it is positive. Both zeros when present are unique. Put

$$
\tau_0=\max(\tau_c,\tau_o),\qquad
m_*=\sin^2\!\left(\pi\lfloor N/2\rfloor/N\right)
=\begin{cases}1&N\ {\rm even},\\ \cos^2(\alpha/2)&N\ {\rm odd}.\end{cases}
$$

Below $\tau_0$ there is a negative symmetric direction by taking $j=0$ and only the corresponding even arc coordinate nonzero. Above $\tau_0$ all four coefficients are positive. With $w,z_1$ fixed, the remaining two scalar minimizations give

$$
g_\nu(\tau,m)=B_\nu+
\frac{E_\nu O_\nu}{2((1-m)E_\nu+m O_\nu)},\qquad
S(\tau,m)=
\begin{pmatrix}
D_s+g_i&-J_s\\
-J_s&D_s+g_o
\end{pmatrix}
\quad(\nu=i,o).
\tag{8}
$$

For example minimize $(E_i u^2+O_i e^2)/2$ subject to $du+ce=w$. At $\tau=\tau_0$, if $E_\nu=0$ use $g_\nu=B_\nu$ for $m>0$, and $g_\nu=B_\nu+O_\nu/2$ for $m=0$ with an extra free even coordinate there. All these choices are continuous in $\tau$ from above for each fixed $m$.

Crucially both costs decrease strictly in $m$ when $E_\nu>0$, since $O_\nu>E_\nu$. Hence the lowest test above $\tau_0$ is at $m=m_*$. The smaller eigenvalue $\mu(\tau,m_*)$ of $S(\tau,m_*)$ is strictly increasing there by the fixed-endpoint argument, continuous down to $\tau_0$, and positive at sufficiently large $\tau$. If $\mu(\tau_0,m_*)<0$, let $\tau_{\rm v}$ be its unique zero above $\tau_0$; if not, take $\tau_{\rm v}=\tau_0$. At a petal zero above $\tau_0$ only the highest cyclic frequency contributes. Its kernel has complex dimension one per character because $J_s>0$ and all discarded directions are strictly positive. The septum endpoints of the kernel are both nonzero. For odd $N$ the characters are the alternating factor $(-1)^i$ modulated by $e^{\pm\mathrm{i}\pi i/N}$, giving the two real phases. The formula does not presume that arbitrary points on an arc have the same modulation phase as its vertices.

### No outer symmetric winner

We show that if $\tau_o\ge\tau_c$ then $\mu(\tau_o,m_*)<0$. First,

$$
\tau_o^2 R^2 < 1+q .
$$

Indeed, $z=\sqrt{1-\tau_o^2/K^2}\in(0,1)$ solves $z\tan(bz)=1/\sqrt3$. For $b<\pi/2$, strict convexity gives $z^2>1/(\sqrt3\tan b)=(3q-1)/(3(1+q))$, proving the bound. For $b=\pi/2$ use $\tau_o<K$ and $K^2 R^2=1+q$.

For every $\tau\ge\tau_c$ with $\tau>0$ we have $g_i(\tau,m_*)<\tau^2 r$. Here are details. We have $m_*\ge3/4$ and $\ell<2r$ since $\ell/(2r)=\sin\alpha\,a/\sin a\le(\sqrt3/2)(\pi/3)<1$. In (8) the correction to $B_i$ is at most $E_i/(2m_*)$. For $q\ge1$ use $\eta\tanh(\eta\ell/2)\le(\tau^2-k^2)\ell/2$ (also true by $\tan x\ge x$ in the trigonometric range). Thus

$$
g_i\le (1-q)(1-1/(4m_*))/r+\tau^2\ell/(4m_*)<\tau^2 r.
$$

For $q<1$ put $\beta=1-q$. At $\tau_c$ the same hyperbolic bound gives
$\tau_c^2 r^2\ge 3\beta^2/4+\beta r/\ell>\beta$, since
$(1+3q)\ell/(4r)=a/\tan a<1$. Above $\tau_c$, the derivative of $\eta\tanh(\eta\ell/2)$ in $\tau^2$ is at most $\ell/2$ by differentiation, using $\tanh x\le x$. Thus the correction is at most $(\tau^2-\tau_c^2)\ell/(4m_*)$ and again $g_i<\tau^2r$.

At $\tau_o\ge\tau_c$ take unit septum values at both ends and use a constant septum as a trial. The resulting cost with the arc variables minimized is

$$
\tau_o^2 s+g_i(\tau_o,m_*)-(1+q)/R<0.
$$

The preceding test excludes even a simultaneous inner and outer symmetric zero as the first vertical onset.

### The unique switch for three to five petals

It remains to consider $N<6$ and $\tau_c>\tau_o$. Here only $E_i$ vanishes at $\tau_0$. Since the outer cost is strictly decreasing in $m$, every smaller $m$ has strictly positive reduced form if $S(\tau_0,m_*)$ is nonnegative: increasing even one diagonal of a singular nonnegative $2\times2$ matrix with nonzero off-diagonal makes it positive definite. The extra free coordinate at $m=0$ is the central mode. If $S(\tau_0,m_*)$ is singular, add exactly the petal kernel, and if it has a negative eigenvalue the petal onset is at a larger $\tau$ as already proved.

Scale $r$ to one in this comparison. Write $A=\tau_c r$, $B=\tau_o R$, constants depending only on $N$, and let $G(t)$ be the fraction in (8) for the **outer** arc with radius parameter $R=1$, $\tau=t$, $m=m_*$. Thus $G(B)=0$ and $G$ is strictly increasing above $B$. We have $A<B$. For completeness, $A^2<3/4<B^2$ as follows.

* With $l=\ell/r\in[1,2)$, the equation for $A$ and $\tanh x\ge x/(1+x^2/3)$ give $A^2\le 3\beta^2/4+\beta/[l(1-\beta l/12)]$. The hyperbolic inequality follows by differentiating $(1+x^2/3)\sinh x-x\cosh x$. For $N=4,5$ use $\beta<1/2$ and $l\ge1$ (the denominator increases with $l$). For $N=3$ use $\beta=2/3$, $l=\pi/\sqrt3>9/5$. Both bounds give $A^2<3/4$.
* From $z\tan(bz)=1/\sqrt3$ and $\tan x\ge x$, we get $B^2\ge (3/4)(1+q)^2(1-1/(\sqrt3 b))$. For $N=4,5$ use $q>1/2$, $b\ge\pi/3$, $\pi>9\sqrt3/5$; for $N=3$ use $q=1/3$, $b=\pi/2$.

For $\rho\ge B/A>1$, test the reduced matrix at the central threshold, holding the outer septum value at one and minimizing the inner one. The first diagonal is then positive because the inner cost is $\beta>0$. The minimized scalar cost multiplied by $\rho$ equals

$$
F(\rho)=
\rho A\,\frac{\beta+A\tanh(A(\rho-1))}{A+\beta\tanh(A(\rho-1))}
-(1+q)+G(A\rho).
\tag{9}
$$

This follows by subtracting $J_s^2/(D_s+\beta)$ from $D_s+g_o$. The fraction increases since $A^2>\beta>\beta^2$. Therefore $F$ is strictly increasing, starts negative by the constant-septum test at $\rho=B/A$, and tends to infinity. Its sole zero gives the asserted switch.

Finally the lowest nonconstant vertical wave number is $\pi/H^{3/2}$. Higher ones are strictly safer at the onset. This proves the vertical assertions including the real multiplicities; in particular it does not suffice to insert a formally alternating mode into an odd ring.

## 4. Exact imposition of planar volume constraints

Now $n=0$. For the moment take $q>1/3$ ($N>3$), so even the outer arc is strictly shorter than its Dirichlet resonance. At $\tau=0$ we have

$$
E_i=-\frac{2(1-q)}{r(1+3q)},\quad
E_o=-\frac{2(1+q)}{R(3q-1)},\qquad
O_i=\frac{2q}{r},\quad O_o=\frac{2q}{R}.
$$

Before the volume conditions the minimized form is $X^t M X$ with

$$
\frac{q e^2+(1-q)w^2-(1-q)u^2/(1+3q)}{r}
+\frac{q f^2-(1+q)z_1^2-(1+q)v^2/(3q-1)}{R}
+\frac{(w-z_1)^2}{s}.
\tag{10}
$$

Set
$$
D_i=r^3 f_i=\frac{2(\tan a-a)}{k^3},\qquad
D_o=R^3 f_o=\frac{2(\tan b-b)}{K^3},
$$
using $\ell^3/12$ for $D_i$ at $k=0$. Both are positive. For an arc of curvature $\kappa$ and length $T$, the zero-endpoint solution of $-g''-\kappa^2g=1$ is
$g(t)=(\cos(\kappa(t-T/2))/\cos(\kappa T/2)-1)/\kappa^2$ with the parabolic limit. Its integral is the corresponding $D_\nu$. By integration by parts, changing the unconstrained interpolant integral by $\Delta$ costs exactly $|\Delta|^2/D_\nu$ at the minimum, by adding $\Delta g/D_\nu$. The septum analogue has $D_s^{\rm vol}=s^3/12$.

Remove the phases of the integrals by multiplying $\int U,\int V,\int W$ by $e^{-\mathrm{i}y},-e^{-\mathrm{i}y},-\mathrm{i}$ respectively. At the unconstrained minimum the resulting three values are

$$
2ru/(1+3q),\qquad 2Rv/(3q-1),\qquad s(w+z_1)/2.
$$

Indeed the odd arc contributions integrate to zero and the even contributions use $\tan a/k$ and $\tan b/K$.

**Axis $j=0$.** The first two integrals must vanish separately. The $e,f$ part of (10) becomes $(R e-r f)^2/(rRs)$, with the one-dimensional rotational kernel. The even $u,v$ parts receive the respective positive corrections $4r^2u^2/((1+3q)^2D_i)$ and $4R^2v^2/((3q-1)^2D_o)$. They become strictly positive definite: the elementary bounds

$$
f_i\le\frac{16}{3(1+3q)^3},\qquad
f_o<\frac{16}{3(1+q)^2(3q-1)}
\tag{11}
$$

give lower bounds $[3(1+3q)^2-4(1-q)]/[4r(1+3q)]$ and $(1+q)/(4R)$ respectively. The inner estimate uses $|\tan x-x|\le|\tan x|^3/3$, immediate by integration or differentiation for $|x|<\pi/2$, and the outer drops $-b$ in $\tan b-b$.

**Other characters.** Here $m\in[1/P,1]$. Condition (5) after the phase change is that the first two integrals plus $2d$ times the third sum to zero. Hence the exact constrained endpoint form is

$$
M+\frac{hh^t}{D},\qquad
h^t X=\frac{2ru}{1+3q}+\frac{2Rv}{3q-1}+d s(w+z_1),\qquad
D=D_i+D_o+ m s^3/3 .
\tag{12}
$$

This is just the least cost of the one required linear combination of three integral corrections. All residual directions with zero endpoints and the corrected integrals are positive. The formulas also reconstruct the minimizing interpolants; explicitly the three phase-removed integral corrections are $-h^tX/D$ times $(D_i,D_o,2d\,s^3/12)$.

## 5. The determinant, a nonsingular volume response, and planar inertia

Here are the key algebraic identities with $q>1/3$, $m\ge 1/P$:

$$
\det M=\frac{qP\,m(Pm-1)(qs-r-R)}{r^2 R^2 s(9q^2-1)},\qquad
M Y=h ,
\tag{13}
$$

where, writing $U_* =-(r+R+3qs)/P$, $E_*=-c(r+R-s/q)/(d P)$,

$$
Y=(r U_*,r E_*,R U_*,R E_*)^t.
$$

In particular the volume-response equation is solvable even when $M$ is singular. For a check of the determinant, if $c\ne0$ use variables $(du,w,z_1,dv)$, with squared Jacobian $m^2(1-m)^2$. The tridiagonal matrix has successive off-diagonals
$-q/[r(1-m)],-1/s,-q/[R(1-m)]$ and diagonal

$$
\begin{aligned}
&[q/(1-m)-(1-q)/(m(1+3q))]/r,\\
&[q/(1-m)+1-q]/r+1/s,\\
&[q/(1-m)-1-q]/R+1/s,\\
&[q/(1-m)-(1+q)/(m(3q-1))]/R.
\end{aligned}
$$

Taking successive leading determinants $D'_0=1$, $D'_1=a_1$, $D'_j=a_jD'_{j-1}-b_{j-1}^2D'_{j-2}$ for these diagonal and off-diagonal entries gives (13) after multiplying by the squared Jacobian. The identity extends to $m=1$ by continuity. For the second identity substitute $Y$ in (10), or check the four first derivatives divided by two, using
$dU_*+cE_*=-[mPs+q(r+R)-s]/(dqP)$.

For $m>1/P$ and $qs\ne r+R$, inertia is constant as $m$ moves up to 1 by (13) (take $c=\sqrt{1-m}$, since changing its sign just negates $e,f$). At 1 the two odd coordinates are positive and uncoupled. For $qs<r+R$ the remaining two have negative determinant and hence one negative eigenvalue. For $qs>r+R$ their determinant is positive and $q>1$; at $u=v=1$ their form is
$3q(1-q)/(r(1+3q))-3q(1+q)/(R(3q-1))<0$, so both are negative.

On either singular locus in (13) the nullity is exactly one. This follows from the tridiagonal recurrence for kernel vectors with all off-diagonals nonzero, and at $m=1$ from the nonzero off-diagonal of the remaining two-variable form. For $qs=r+R$ and $m>1/P$ there is one negative eigenvalue by the just-proved counts on both sides. For $m=1/P$ the negative count is also one: start at $qs=r+R$ (possible for $q>1$) and let $m$ decrease to $1/P$, retaining rank three along that line. Then move on the connected locus $q>1/3,\ r,s>0,\ m=1/P$, again retaining rank three. Here the algebraic interpolation in $q,m$ does not require an actual integer petal count.

To track the volume correction put $\Delta=D+h^tY$. Completing squares in the bordered form with diagonal blocks $M,-D$ and off-diagonal $h$ gives two congruent decompositions:

$$
\left(M+hh^t/D\right)\oplus(-D)
\ \sim\ M\oplus(-\Delta).
\tag{14}
$$

By substitution,

$$
\begin{aligned}
\Delta={}&r^3\left(f_i+f_o-\frac{24q}{(9q^2-1)P}\right)\\
 &+(R^3-r^3)\left(f_o-\frac{4(6q+1)}{3(3q-1)P}\right)\\
 &+(m-1/P)s^2\left(\frac s3-\frac{r+R}{q}\right).
\end{aligned}
\tag{15}
$$

Both parentheses on the first two lines are strictly negative. To see this without numerics use (11) through $q=1$, and for $q\ge1$ replace its outer bound by $16/[3(3q-1)^3]$ from the same cubic tangent inequality, strict here for $b>0$. After inserting the bounds in the first line the resulting parenthesis equals respectively

$$
\frac{8q(q-1)(33q^2+36q+11)}{3(q+1)^2(3q+1)^3P}
\quad\hbox{or}\quad
-\frac{72q(q-1)(q+1)(15q^2+1)}{(3q-1)^3(3q+1)^3P}.
$$

In the second line it is bounded above respectively by

$$
-\frac{4(2q^2+q+3)}{3(q+1)^2P}
\quad\hbox{or}\quad
-\frac{4(18q^3-13q^2-1)}{(3q-1)^3P}.
$$

Thus $\Delta<0$ if $qs\le r+R$ or $m=1/P$. In these cases (14) removes the single negative direction and preserves the nullity. At $m=1/P$, i.e. $j=1,N-1$, these kernel dimensions are accounted for by translations. For $qs>r+R$, $m>1/P$ the corrected index is one if $\Delta\le0$, two if $\Delta>0$, with nullity one precisely for $\Delta=0$. This in particular proves instability, not just the existence of floppy motions at the threshold.

### The three-petal Dirichlet resonance

At $N=3$ the outer arc has length $\pi/K$, so unconstrained zero-frequency Dirichlet elimination on that arc would not be justified. Instead take the limit in the **constrained** endpoint matrices. For fixed endpoints and **fixed integral** on that arc the zero-endpoint, zero-integral remainder is strictly positive even at resonance: equality in the Dirichlet inequality would require the first sine, whose integral is nonzero. The minimizing value and interpolant vary continuously through the limit. Indeed the equation $-F''-K^2F=\text{constant}$ with two prescribed endpoints and one prescribed integral is a three-parameter linear system (two homogeneous solutions and a constant particular solution). Its homogeneous data have only the zero solution by the preceding positivity and integration by parts. The subsequent integral minimization is continuous as well: at $j\ne0$ solve the constraint for the outer integral and minimize over the inner and septum integrals. Their own strictly positive quadratic coefficients remain bounded away from zero, and the outer coefficient tends to zero, not a negative value. At $j=0$ both arc integrals are fixed. This also proves that the omitted directions remain positive in these constrained reductions.

Consequently the axis bounds pass to the limit. For $j=1,2$ we have $m=3/4=1/P$ at the limit. The corrected matrix is nonnegative by continuity from $q>1/3$, holding $m=3/4$ fixed. To rule out increased nullity, allow $m$ to vary in a neighborhood of $3/4$ in the same algebraic formulas. Its determinant before the limit is $(\det M)\Delta/D$ by (14). Now $(3q-1)D\to 16R^3/[3(1+q)^2]$ evaluated at $q=1/3$, positive. Formula (15) has a finite limit: in each of its first two lines the pole of $f_o$ cancels by $f_o=16/[3(1+q)^2(3q-1)]-2b/(KR)^3$. At $m=3/4$ the limiting $\Delta$ is strictly negative by the uniform bound on the second line and vanishing last line. Thus the limiting determinant has a **simple** zero at $m=3/4$ from $Pm-1$ in (13), while the entries are smooth in $m$ there by the constrained system. Nullity is exactly one per character. These are the translations.

This finishes Theorem 1. Equations (7), (10)–(15) and the resonant limit give the stated inertia rule: count one copy for each Neumann wave number and cyclic character. For a direct cutoff in (7), stop once all four arc coefficients exceed $2\max(|B_i|,|B_o|)$, since $w^2\le u^2+e^2$, $z_1^2\le v^2+f^2$ and these coefficients are increasing.

## 6. Parity at the buckling pressure

Take $p=0$, requiring $N\ge7$, and normalize $V_p=1$. Put $h_0=\pi/6$ and $D_0=(\pi/3+\sqrt3/2)^{-1/2}$. Equations (1),(2) give

$$
K=-k=1/D_0,\quad s=\sqrt3\,D_0,\qquad
V_c=\frac{N(\alpha-h_0+\sqrt3(q-1)/4)}{\pi/3+\sqrt3/2}.
\tag{16}
$$

Indeed $r=\sqrt3(q-1)D_0/2$ and $R=\sqrt3(q+1)D_0/2$. Thus the common curvature radius and the septum length do not vary with $N$ in this normalization.

**Theorem 2 (parity split).** At these exact volumes the first vertical heights for even $N=8,10,\ldots$ increase strictly to a common limit $H_\infty$ from below. Those for odd $N=7,9,\ldots$ decrease strictly to $H_\infty$ from above. The leading deviations are nonzero multiples of $N^{-2}$ with opposite signs, given below. For instance the seven-petal height satisfies $1.628107<H_{\rm v}<1.628109$.

**Proof.** Use $\zeta=\tau D_0$, $t=\zeta^2-1$, $\xi=\sqrt t$, and $C_0=1/\sqrt3$. For $1\le\zeta\le1.103$ both arc coefficients $E$ are positive after scaling, so (8) applies. Set

$$
\begin{aligned}
A(x)&=C_0+\xi\tanh(\xi x),\qquad B(x)=C_0+\xi\coth(\xi x),\\
R_0(x)&=1-A(x)/B(x)=1/U(x),\\
U(x)&=(1+\cosh(2\xi x))/2+C_0\,\sinh(2\xi x)/(2\xi),\\
f(x,\epsilon)&=\frac{A(x)}{2(1-\epsilon R_0(x))},\qquad
J=\zeta/\sinh(\sqrt3\zeta).
\end{aligned}
$$

Use continuous limits at $\xi=0$. Write $f_\pm=f(h_0\pm\alpha,\epsilon)$, $\bar f=(f_++f_-)/2$, $v=(f_+-f_-)/2$. The smaller eigenvalue of $D_0 S$ is

$$
M(\zeta,\alpha,\epsilon)
=\zeta\coth(\sqrt3\zeta)-2C_0+\bar f-\sqrt{J^2+v^2}.
\tag{17}
$$

The even branch has $\epsilon=0$; the odd one has $\epsilon=\sin^2(\alpha/2)=1-m_*$. Continue both analytically in $0\le\alpha\le\pi/7$, regardless of the integral parity that will ultimately be used.

At $\zeta=1$, $M<0$ on both branches: $\bar f\le C_0/(2\cdot .949)$ and $\tanh(\sqrt3/2)<.8$ (use $\tanh 1<.8$), so the bound from (17) is negative. For fixed $\zeta>1$ and $\epsilon=0$, $f=A/2$ is strictly increasing and strictly concave in positive $x$. Thus as $\alpha$ increases from zero, $\bar f$ decreases strictly and $v$ increases strictly, so $M$ decreases strictly. For the same $\alpha$ increasing $\epsilon$ increases each diagonal in (8), hence increases $M$. The rational bounds in §7 give $M(1.103,\pi/7,0)>0$ by strict frequency monotonicity. So both branches have unique zeros in $(1,1.103)$, and the even-branch height increases strictly as $\alpha$ decreases. This argument uses the endpoint formula (8) as a continuous function of $m$ even when a given formal value does not occur as a character of that ring.

We prove the strict opposite dependence of $M$ on $\alpha$ along the odd branch at fixed $\zeta$. The following inequalities have slack; terminating decimals are rational. In this range
$$
0\le t<.22,\quad 0\le\alpha<.45,\quad 0<x<1\ \text{on the two-arc interval},
\quad 0\le\epsilon<.051,\quad .577<C_0<.578,\quad J>.32 .
$$
For the last bound, $J$ decreases with $\zeta$ and $\sinh(1.92)<3.4$ as checked in §7. Also $0<R_0\le1$, $-C_0\le R_0'\le0$ and $R_0''\ge0$. In fact $U'>0$, $U''=4tU-2t$. The numerator $2(U')^2-UU''$ of $R_0''$ starts at $2(C_0^2-t)>0$ and has derivative $tU'(8U-6)\ge0$.

Put $Z=1-\epsilon R_0>.949$. We have $C_0\le A\le C_0+t x$, $0\le A'\le t$, $A''\ge-2t^2 x$. Differentiating $f$ gives

$$
\begin{aligned}
|f_x|&<.116,\\
f_{xx}&\ge -t^2x/Z-\epsilon t C_0/Z^2,\\
.12<&\, f_\epsilon<.45,\qquad f_\epsilon\ge C_0(1-C_0 x)/2.
\end{aligned}
\tag{18}
$$

For the first estimate the two terms $A'/(2Z)$ and $\epsilon A R_0'/(2Z^2)$ have opposite signs, and their individual magnitudes are at most $.22/(2\cdot.949)$ and $.051\cdot.798\cdot.578/(2\cdot.949^2)$. For the second, the remaining omitted terms are nonnegative by $R_0''\ge0$. For the third use $f_\epsilon=A R_0/(2Z^2)$ and $R_0\ge 1-C_0 x$.

Now differentiate with respect to $\alpha$ along the odd branch. For $0<\alpha\le\pi/7$, $.48\alpha<\epsilon'=\sin(\alpha)/2<.225$. The contribution to $\bar f'$ from the two moving arguments is the half integral of $f_{xx}$ over $[h_0-\alpha,h_0+\alpha]$, bounded below by $-.034\alpha$ since
$.22^2\cdot.524/.949+.051\cdot.22\cdot.578/.949^2<.034$.
The $\epsilon'$ contribution is at least $\epsilon' C_0(1-C_0h_0)/2>.096\alpha$. Meanwhile
$$
|v|\le .116\alpha,\qquad |v'|\le .116+.225(.45-.12)/2<.154 .
$$
Consequently the total odd derivative satisfies
$$
\frac{d}{d\alpha}M(\zeta,\alpha,\sin^2(\alpha/2))
>(.096-.034-.116\cdot.154/.32)\alpha>0 .
$$
Thus the odd root in $\zeta$ decreases strictly with $\alpha$, the reverse of the even one. The height $(\pi D_0/\zeta)^{2/3}$ reverses the order of the roots.

At $\alpha=0$ the two branches agree. Write $\zeta_\infty$ for the unique root there, so

$$
\zeta_\infty\tanh(\sqrt3\,\zeta_\infty/2)
-\sqrt3/2+\tfrac12 \sqrt{\zeta_\infty^2-1}
\tanh(h_0\sqrt{\zeta_\infty^2-1})=0,\qquad
H_\infty=(\pi D_0/\zeta_\infty)^{2/3}.
$$

The derivative $M_\zeta$ there is strictly positive by differentiation. At $\zeta=\zeta_\infty$, evaluate $f$ and its derivatives at $(h_0,0)$ and put
$$
a_{\rm even}=\tfrac12 f_{xx}-\frac{f_x^2}{2J}<0,\qquad
a_{\rm odd}=a_{\rm even}+\tfrac14 f_\epsilon>0.
$$
These are the quadratic coefficients of (17); positivity of the second follows also by integrating the strict positive linear lower bound for the odd derivative. The analytic implicit function theorem and evenness in $\alpha$ give
$$
H_{\rm v}=H_\infty+
\frac{2H_\infty a_{\rm parity}}{3\zeta_\infty M_\zeta}
\left(\frac{\pi}{N}\right)^2+O(N^{-4}).
$$
This proves Theorem 2.

## 7. Exact seven-petal comparison and reproducibility

Run **python3 -B check.py** (standard library only). No numerical root finder is used. The check uses $\alpha=\pi/7$, (16), and the two diagonal entries and determinant of $D_0 S$ at rational endpoints. With $V_p=1$ it proves $0.041409<V_c<0.041410$ and

| Test | Bracket for $\zeta$ | Bracket for $H$ |
|---|---:|---:|
| Actual $m_*=(1+\cos(\pi/7))/2$ | $(1.0933074,1.0933075)$ | $(1.628107,1.628109)$ |
| Formal $m=1$, unavailable for seven petals | $(1.1012256,1.1012257)$ | $(1.620293,1.620295)$ |

In each row the determinant at the left endpoint is below $-10^{-10}$; both diagonal entries and the determinant at the right exceed $10^{-10}$. The sign of the smallest eigenvalue therefore changes, and strict monotonicity from the endpoint minimization proves the brackets and the upper-end sign used in §6. This monotonicity at a fixed $(\alpha,m)$ uses only (6)–(8), not the conclusions of Theorem 2. The height bounds are obtained by cubing and comparing with $\pi^2/((\pi/3+\sqrt3/2)\zeta^2)$.

Here are the verification details independently of software implementation. With
$$
\mathcal C(x)=\sum_{j\ge0} x^j/(2j)!,\qquad
\mathcal S(x)=\sum_{j\ge0} x^j/(2j+1)!,
$$
evaluate $\cos\alpha=\mathcal C(-\alpha^2)$, $\sin\alpha=\alpha\mathcal S(-\alpha^2)$,
$A(x)=C_0+t x\mathcal S(t x^2)/\mathcal C(t x^2)$,
$B(x)=C_0+\mathcal C(t x^2)/(x\mathcal S(t x^2))$,
$J=1/(\sqrt3\mathcal S(3\zeta^2))$,
and $\zeta\coth(\sqrt3\zeta)=J\mathcal C(3\zeta^2)$.
Use both series through $j=12$ with error at most $2\cdot4^{13}/26!$ for arguments of absolute value at most 4, since the tail ratios are below $1/2$. This also certifies $\sinh(1.92)<3.4$. The script uses exact rational arithmetic with intervals rounded outward to multiples of $10^{-28}$; denominators are tested positive. Bounds on $\sqrt3$ are checked by squaring; those on $\pi$ use Machin's identity and alternating series bounds.

## 8. Scope, sources and what the comparison establishes

* **[BM]** K. A. Brakke and F. Morgan, [*Instabilities of cylindrical bubble clusters*, Eur. Phys. J. E 9 (2002), 453–460](https://doi.org/10.1140/epje/i2002-10103-4). The [introduction, p. 453](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=1) identifies the three instabilities and restricts the alternating calculation to even counts. [Theorem 2, pp. 454–455](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=2) supplies the second variation. [§§4–5, Theorem 3, pp. 456–458](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=4) give the geometry and the even petal calculation. [Remark 3, p. 458](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=6) already describes odd frustration, half-angle modulation and dimension two. [Theorem 5, p. 459](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=7) addresses the central mode. The [all-mode numerical checks and discussion, §§9–10, pp. 459–460](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=8) include four, six, eight and ten petals and propose reduction to vertex quadratic forms. The physical modes, even Rayleigh calculation, half-angle prediction and the proposed general reduction are not claimed here as discoveries.
* **[WCG]** D. Weaire, S. J. Cox and F. Graner, [*Uniqueness, stability and Hessian eigenvalues for two-dimensional bubble clusters*, Eur. Phys. J. E 7 (2002), 123–127](https://doi.org/10.1140/epje/i200101168). Their [p. 125, (2)](https://francois.graner.name/publis/non_uniqueness.pdf#page=3) agrees with (16); [§4, p. 126](https://francois.graner.name/publis/non_uniqueness.pdf#page=4) reports the Hessian calculation and the $N-3$ soft modes. See also S. J. Cox, M. F. Vaz and D. Weaire, [*Topological changes in a two-dimensional foam cluster*, Eur. Phys. J. E 11 (2003), 29–35](https://doi.org/10.1140/epje/i2002-10126-9), [§2](https://users.aber.ac.uk/sxc/WORK/epje02152.pdf#page=2), on the degree-of-freedom explanation, and M. A. Fortes, M. F. Vaz, S. J. Cox and P. I. C. Teixeira, [*Instabilities in two-dimensional flower and chain clusters of bubbles*](https://users.aber.ac.uk/sxc/WORK/multipetal12b.pdf) (2007), on planar single and multiple shells. Here the planar calculation treats the **regular branch itself** also on its unstable side, not the subsequent family of distorted equilibria.

Three distinctions matter for reproducing the comparison.

1. With the full arc convention of [BM, p. 457, (18)–(23)](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=5), the six-petal straight segment is $R_v$, not $R_v/2$ as printed in (23). This follows directly from the regular hexagon geometry. It need not imply a corresponding error in the tabulated calculations.
2. For the ratio $V_c/V_p$, the negative-pressure side is **below** the critical ratio, as in the caption of [BM, p. 458, Table 3](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=6), not above as the wording of Theorem 4 there would suggest. We use (16) derived from the areas, or equivalently [WCG, (2)].
3. At the exact critical volumes of [BM, p. 458, Table 3](https://www.kenbrakke.com/papers/downloads/clusters.pdf#page=6), the printed seven-petal height $1.62029$ is not the first vertical threshold for the seven-petal geometry. The discrepancy in §7 is much larger than rounding of the height. Our certificate uses the exact zero-pressure volume, **not** a rounded central-volume input. The unavailable alternating test agrees to the printed precision. This agreement is not evidence of which procedure the authors actually used beyond the numerical coincidence.

The contribution of this note relative to those sources is an all-character proof with the volume constraints, exact switch and tie rules, and an odd-versus-even comparison with a reproducible discrepancy. A targeted search on 17 December 2026 of the original titles, odd-petal and Rayleigh terminology, flower buckling and Hessian literature, preprint results, and the [Brakke](https://www.kenbrakke.com/papers/default.htm) and [Morgan](https://hub.williams.edu/math/morgan/publications/) publication lists did not identify the same full argument. This is a bounded literature check, not a claim of priority or external review.
