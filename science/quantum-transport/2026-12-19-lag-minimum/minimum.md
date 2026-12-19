---
title: "Strict local minimum of delay at one part per million"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** Among normalized rational switches of at most 42 determinant poles with power fraction $R\ge0.999999$, one design has peak proper delay $D_0$ satisfying
$$
 \boxed{1630.21974336114085<D_0<1630.21974336114087.}
$$
Its loss equals the allowed one part per million **exactly**. In an open neighborhood of its normalized power profile, every other feasible power profile has strictly greater delay. This allows asymmetric spectra, nonreal numerator zeros, and arbitrary phase choices. It requires no commutation assumption on competitors.

The earlier [sharpened peak certificate](../2026-12-19-delay/peak.md) gave an example near $1635.64$ and a lower bound of $2697.15$ for all optimal-power shapes meeting the same specification. The improvement here is a little over five normalized delay units. The main result is local optimality even against changes that break symmetry. The peak is over 39.5% below the latter comparison bound. The global minimum among all feasible shapes remains open.

# Model and coordinates

We use the [normalized delay model](../2026-12-19-delay/README.md). At real energy $x$ a rational four-port $S$ has two off-diagonal two-by-two unitary blocks, and zero diagonal blocks. A transmission block has powers $W,1-W$ in the first row and $1-W,W$ in the second. Analyticity and contractivity hold above the axis. Our example has the transpose block in reverse, but the lower bound also permits independent phases in the reverse block. Use the largest eigenvalue of $-iS^\dagger S'$ and take its supremum on the whole real line.

An unnormalized coordinate is useful. Write $M_k=\int x^k W(x)\,dx$ and
$$
 a=\sqrt{3\left(\frac{M_2}{M_0}-\frac{M_1^2}{M_0^2}\right)},\qquad
 R=\frac{M_0}{2a}.
$$
Standardization replaces $x$ by $M_1/M_0+a x$. Thus $D$ is the unnormalized peak multiplied by $a$. Both $R$ and $D$ are invariant under positive affine changes of the initial coordinate.

Write $W=N/(C+N)$ with $C,N$ nonnegative on the real line. They have degrees at most $42,38$, respectively. Indeed each block determinant is scalar all-pass. The pole counts add and one block has at most 21 poles. Its inverse is analytic below the real line by reflection. Multiplying the adjugate of the inverse by the determinant bounds the poles of any entry by those of the determinant with multiplicity. Taking its modulus squared gives the degree bound 42. The finite second moment requires four degrees of decay. We take the reduced denominator monic.

Our candidate uses $C=P^2$, $N=Q^2$ with simple disjoint real polynomial roots. In the following coordinate system, $P$ is monic and has degree 21. Near the candidate allow
$$
 \begin{aligned}
 C(x)&=\prod_{i=1}^{21}\left((x-r_i)^2+b_i\right),\\
 N(x)&=c^2\left((1+\omega x)^2+b_{40}x^2\right)
        \prod_{i=22}^{39}\left((x-r_i)^2+b_i\right),\quad c>0.
 \end{aligned} \tag{1}
$$
The 41 unrestricted real coordinates are $r_1,\ldots,r_{39},\omega,c$. The other 40 coordinates $b_i$ are nonnegative. At the candidate $b_i=0$, $\omega=0$ and
$$
 P=\prod_{i=1}^{21}(x-r_i),\qquad Q=-c(1+\omega x)\prod_{i=22}^{39}(x-r_i).
$$
Use these definitions of $P,Q$ on the whole face $b=0$. Here $b$ is the vector of 40 coordinates.

These coordinates include all nearby profiles. Each double zero of $C,N$ separates into a conjugate pair or stays double, by nonnegativity. For the factor at infinity of $N$ use the double zero at the origin of $t^{38}N(1/t)$. This gives precisely the last quadratic in (1) after reversal. The nearby parameters can be chosen continuously. Conversely the integrals and local pole formulas below are smooth through $b=0$, even allowing signed $b$ in a neighborhood for differentiation. The denominator remains nonzero on the real line there, with positive monic leading term.

For clarity, closeness can be imposed on just **81 values** of the normalized profile at any 81 distinct finite real arguments. At the candidate the coefficient recovery equations, with denominator monic of degree 42 and numerator degree at most 38, give an invertible 81-by-81 linear system. Indeed the difference after cross multiplication has degree at most 80. Vanishing at every argument implies polynomial equality, and coprimality with exact denominator degree gives uniqueness. A nearby profile of lower degree could be padded to degree 42 in more than one way by a common monic factor, which is impossible by continued invertibility. Thus the nearby coefficients are close and have full degree. The initial conversion between the candidate's standardized and unstandardized coordinates is a fixed affine change.

# A delay bound without phase variables

Let $Z$ be the 21 upper roots of $C+N$. They are simple and separated at our candidate. For
$$
 \ell=\tfrac12\log(C/N),\qquad g=\partial_x\ell,
$$
the derivatives use any local branch away from the zeros. At $x$ near $\pm1$ put
$$
 \Phi(x)=\operatorname{Im}\sum_{z\in Z}\frac1{x-z}
                  + |g(x)|\sqrt{W(x)(1-W(x))}.
 \tag{2}
$$
Each block determinant must have all 21 conjugate lower poles since the profile has full degree, and hence exactly these poles. The first term in (2) is half the trace of its delay matrix. For any unitary column giving power $W$, the bound
$$
 |W'|\le(d_{\max}-d_{\min})\sqrt{W(1-W)}
$$
follows by subtracting the midpoint of the two eigenvalues from the Hermitian generator of the column and subtracting $W$ times the identity from the through projector. The first factor in the resulting norm estimate is half the gap and the second is $\sqrt{W(1-W)}$. Differentiation supplies the factor two. Since $W'=-2gW(1-W)$, the largest block delay is at least $\Phi(x)$.

On the face $b=0$ equality holds for the commuting realization with block
$$
 T=(i Q I+P X)/\Delta ,
$$
where $X$ interchanges the two modes and $\Delta$ is the monic lower factor of $P^2+Q^2$. This is the [canonical construction](../2026-12-19-delay/delay.md) with phase derivatives given by the two scalar all-pass channels $(P\pm iQ)/\Delta$. Each upper zero contributes $2\operatorname{Im}(1/(x-z))$ to just its own channel. The absolute difference of the two phase derivatives is $2|g|\sqrt{W(1-W)}$. The channel with numerator $P-iQ$ is larger near each of $\pm1$ in the neighborhood used below.

Define the sampled lower bound and its penalized version
$$
 G=\frac{\Phi(1)+\Phi(-1)}2,\quad J=aG,\quad
 F=J+10^9\mu(0.999999-R).
 \tag{3}
$$
For any fixed $\mu>0$ every feasible switch has $D\ge J\ge F$. All functions here are smooth near the candidate. This bound controls the phase freedom of all competitors, including those off the real-root face.

# Exact candidate and certificate statements

Use the numbers in `seed.json`, scaled by $10^{-70}$. The 21 entries in its state field approximate the ten positive roots of $P$, the nine positive roots of $Q$, $c$ and $\mu$. On the symmetric face reflect the two root lists in reverse order, inserting 0 between the two halves for $P$. Keep $\omega=b=0$. The exact candidate is the unique zero of the 21 first derivatives of $F$ in the cube of radius $10^{-35}$ about the supplied center, in these symmetric coordinates including the multiplier. In particular $R=0.999999$. The root of the nonlinear system defines the design. Simply using the printed decimals as exact filter parameters is unnecessary.

The standard-library script `proof.py` checks the statements below. Details of the formulas and interval operations follow.

1. The stationary root exists, is unique in that cube, and has $\mu>0$. The sampled delay $J$ is within the theorem's stated interval.
2. On $b=0$ the 41-by-41 Hessian of $F$ in the unrestricted coordinates, with $\mu$ fixed, has exactly two negative eigenvalues and 39 positive ones at the root. There is one negative pivot in each of the two reflection subspaces.
3. Each of the 40 one-sided derivatives $F_{b_i}$ at the root exceeds 11.
4. The canonical larger channel is strictly concave on $|x-1|\le0.0002$ before normalization. On the remainder of $x\ge0$ its normalized delay is below 1620. The other channel's normalized delay is below 500 on all of $x\ge0$.

Reflection of the energy reverses the signs of the root locations and of $\omega$, permuting the labels of opposite roots. The objective is invariant. Hence the stationary root has zero first derivatives in all 41 unrestricted real coordinates. The 20-dimensional symmetric subspace moves opposite roots by opposite amounts and varies $c$. The 21-dimensional antisymmetric subspace moves opposite roots by equal amounts and varies the central root and $\omega$. Their mixed Hessian block vanishes by symmetry.

# Why two negative eigenvalues prove local minimality

Use a positive affine change $x\mapsto t+s x$ near $(t,s)=(0,1)$. The factor $a$ becomes $a/s$ and the unnormalized expression (2) becomes $s\Phi(t+sx)$. Therefore along this two-dimensional orbit the objective equals
$$
 \frac a2\left(\Phi(t+s)+\Phi(t-s)\right)+10^9\mu(0.999999-R).
 \tag{4}
$$
At $b=0$ the orbit stays on that face. Stationarity gives $\Phi'(1)=\Phi'(-1)=0$. The strict concavity and remote bounds now show that these are the only two global maxima of the realized delay. The canonical peak equals $J$. In particular the two negative curvatures of (4) are strict.

For every nearby profile one can choose $t,s$ smoothly so that the new $\Phi$ is stationary at both $\pm1$. Indeed the original two nearby critical points are simple by strict concavity, and there is a unique affine map sending $-1,1$ to them. Call this set of aligned profiles the slice. The affine change preserves the face $b=0$ and nonnegativity of $b$ in (1). The two defining equations for the slice have invertible derivative along the affine orbit, so the original local coordinates split smoothly into two orbit coordinates and the remaining slice coordinates. Equivalently, one can solve for two of the real variables by the implicit function theorem, retaining all 40 variables $b$ on the slice.

For every aligned profile, the two orbit derivatives in (4) vanish. Their mixed second derivatives with slice coordinates are therefore zero at the candidate. On the real-root face the unrestricted first derivatives of $F$ vanish, so the Hessian under this coordinate change transforms by congruence. Its negative index is exactly two. Both negative directions are already accounted for by (4), and there is no kernel. Hence the Hessian on the 39 unrestricted slice directions is strictly positive definite.

The first derivatives in the $b_i$ on the slice are unchanged because first derivatives in the real variables vanish. They remain strictly positive on a small neighborhood by continuity. Holding the other slice coordinates fixed and integrating along the segment from $0$ to $b$ proves a strict increase whenever $b\ne0$ is nonnegative. On the face itself strict increase follows from the positive Hessian. Thus $F$ has a strict local minimum on the slice for the fixed multiplier. Applying (3) there proves the stated local theorem because $D$ and $R$ are invariant under the alignment. The only profiles identifying with the candidate under this alignment have the same standardized power profile. In fact any switch with that profile and at most 42 determinant poles differs from the canonical switch only by constant row and column phases in the two blocks. To see this, divide each block entry by the corresponding canonical entry. Both are polynomials of degree at most 21 divided by the same lower spectral factor, up to an overall scalar. All zeros of the canonical numerator are real, so the modulus constraint on the line forces every one of those roots with its multiplicity. The numerator degrees agree by the same modulus constraint at infinity. Thus each ratio is constant. Orthogonality implies that the product of the diagonal ratios equals the product of the off-diagonal ones, giving the claimed phase factorization.

# The local tradeoff as the target varies

Let $p$ be the permitted loss measured in parts per million, replacing $0.999999$ by $1-10^{-6}p$ in (3). There is a real analytic branch of strict local minima $D_*(p)$ on a neighborhood of $p=1$. Indeed the bordered Jacobian $H$ of the symmetric stationary equations, including the multiplier, is invertible by the contraction test below. All equations are analytic locally, so the implicit function theorem applies. The peak bounds, inertia, transverse strict inequalities and multiplier positivity persist by continuity. Reflection and alignment work at every nearby parameter. In particular the branch gives a strictly convex decreasing tradeoff near one part per million, with
$$
 \begin{aligned}
 -1305.9996941480&<D_*'(1)<-1305.9996941479,\\
 4308.23734972&<D_*''(1)<4308.23734973.
 \end{aligned}
$$
To verify the derivatives, let $w$ be the 21 symmetric variables including $\mu$, and $e$ the last coordinate vector. Differentiating the stationary equations gives $w'(p)=10^3H^{-1}e$. On the stationary branch $D_*=J=F$, so $D_*'=-10^3\mu$ and $D_*''=-10^6 e^\top H^{-1}e$. This is the response of a retuned optimum, with the target varied continuously.

# Reproducing the interval proof

Run `python3 -B proof.py` with assertions enabled and `seed.json` alongside. Only the standard library is needed. The output `proof.txt` is diagnostic. For an optional numerical reconstruction use `python3 -B refine.py` with mpmath. It starts with coarse rounded parameters, solves for the upper poles by Newton iteration, and refines the stationary equations with a fixed numerical inverse. Its [log](refine.txt) reproduces every 70-place input. The interval proof is independent of that convergence.

## Pole isolation and moments

For each of the eleven supplied centers $z_j$, starting with index zero, expand $P-(-1)^j iQ$ about $z_j$ in powers of $t$ at $z=z_j+e t$. Compare a lower bound for the modulus of the linear coefficient against the sum of upper bounds for the moduli of all other coefficients. Strict dominance on $|t|=1$ gives one simple root per disk by Rouché. Use $e=10^{-55}$ at the supplied state center and $e=10^{-26}$ uniformly in the state cube. On this entire symmetric cube the positive-side disks have reflected partners with the same sign by parity. The axis disk has an axis root by uniqueness. The 21 upper disks are disjoint. Conjugation gives the rest of the degree. Near this cube real-coordinate perturbations continue these roots smoothly by their simple equations.

At each upper root $z$, $C/N=-1$. Since $(C/N)'=2g C/N$, the residue of $W$ is $-1/(2g(z))$. Closing the contour above gives
$$
 m_k=M_k/\pi=\operatorname{Im}\sum_{z\in Z} z^k/g(z),\qquad k=0,1,2.
$$
The decay is sufficient even when $\omega$ and $b_{40}$ vary. On the face use
$$
 G=\operatorname{Im}\sum_{P(z)=iQ(z),\ z\in Z}
             \left((1-z)^{-1}+(-1-z)^{-1}\right).
$$
This follows from the channel separation verified below. Both formulas hold on a neighborhood of the real-root candidate for all 41 real directions, without requiring symmetry of the perturbations.

## Derivatives

Write $g=\ell_z$, and subscripts $i,j$ for derivatives in a real coordinate at fixed complex argument. At the pole,
$$
 z_i=-\ell_i/g,\quad
 z_{ij}=-\frac{\ell_{ij}+g_i z_j+g_j z_i+g' z_i z_j}{g}.
$$
Here the argument $z$ denotes a single moving pole. Denote total derivatives of $g(z)$ by $u_i=g_i+g' z_i$ and
$$
 u_{ij}=g_{ij}+g_i' z_j+g_j' z_i+g'' z_i z_j+g' z_{ij}.
$$
The code obtains derivatives of $f_k=z^k/g$ by differentiating $g f_k=z^k$. In particular the second derivative in $i,j$ is
$$
 \frac{(z^k)_{ij}-(f_k)_i u_j-(f_k)_j u_i-f_k u_{ij}}{g}.
$$
The derivative of $(x-z)^{-1}$ in $i$ is $z_i/(x-z)^2$. Its second derivative is $z_{ij}/(x-z)^2+2z_i z_j/(x-z)^3$.

At $b=\omega=0$ the basic derivatives of $\ell$ in a root location $r_i$ are $-\sigma_i/(z-r_i)$ and $-\sigma_i/(z-r_i)^2$, where $\sigma_i=1$ for a $P$ root and $-1$ for a $Q$ root. For $\omega$ the derivatives are $-z,z^2$ and for $c$ they are $-1/c,1/c^2$. All mixed second derivatives at fixed argument vanish.

At symmetric states $m_1=0$. Thus the first log derivative of $a$ is half the difference of the log derivatives of $m_2,m_0$. For the second one, including nonsymmetric perturbations, use
$$
 \nabla^2\log a=\tfrac12\nabla^2(\log m_2-\log m_0)
             -\frac{\nabla m_1\,(\nabla m_1)^\top}{m_0m_2}.
$$
The last term accounts for changes in mean. Use $R=\pi m_0/(2a)$ and $J=aG$ for the remaining product rules.

In a transverse direction $b_i$, the first derivative of $\ell$ is $L=\sigma_i/(2(z-r_i)^2)$ for $i\le39$, and $L=-z^2/2$ for $i=40$. Differentiate the pole locations and moments as above. For (2), differentiate the pole sum over all 21 upper roots and use
$$
 \partial_{b_i}\left(|g|\sqrt{W(1-W)}\right)
 =\operatorname{sgn}(g)\sqrt{W(1-W)}
           \left(L'+g(2W-1)L\right).
$$
The checker verifies $xg(x)>0$ and $0<W(x)<1$ at $x=\pm1$.

## Peak, arithmetic and contraction tests

For $z=u+ih$ the kernel $K_z=2h/((x-u)^2+h^2)$ is bounded by $2/h$ everywhere and by $2h/(u^2+h^2)$ for $x\ge0$ when $u<0$. For the first positive pole and $|x-1|\ge w=0.0002$, use $|x-u|\ge w-|1-u|>0$. Inside that interval use
$$
 K_z''(x)=\frac{4h(3(x-u)^2-h^2)}{((x-u)^2+h^2)^3}.
$$
For the first pole $|x-u|\le w+|1-u|$ gives a negative upper bound by replacing the distance by this maximum. For the other poles use $|K_z''|\le4/h^3$, or $12h/(u^2+h^2)^2$ for $u<0$. Summation gives the remote and strict concavity bounds. The other channel has normalized delay below 500, whereas the selected channel at either test energy exceeds 1630. These estimates require no numerical maximization.

Complex balls have centers and Euclidean radii stored in units of $10^{-110}$. For multiplication the radius before rounding is at most $|z|s+|w|r+rs$ for centers $z,w$ and radii $r,s$. For inversion it is at most $r/(|z|(|z|-r))$. Use the sum of absolute components for upper modulus bounds and the larger absolute component for lower bounds. Three extra grid units cover downward rounding of either center coordinate and of the radius. Positive real square roots use integer square roots on the interval endpoints. Machin's formula uses 100 terms in each alternating arctangent series with one grid unit of remainder.

Let $f$ be the 21 projected stationarity equations, $H$ the interval Jacobian on the symmetric cube and $w_c$ its center. For a fixed decimal approximate inverse $U$, the checker verifies
$$
 \|I-UH\|_\infty<1/10,\qquad
 \|Uf(w_c)\|_\infty<10^{-36}.
$$
The matrix norm is the maximum absolute row sum. Thus $U$ is invertible and $w\mapsto w-Uf(w)$ contracts the cube into itself. Numerical inversion only supplies a trial matrix for these integer tests. For the curvature test use $\rho=\|I-UH\|_\infty$ and
$$
 \|H^{-1}e-Ue\|_\infty\le \frac{\rho}{1-\rho}\|Ue\|_\infty
$$
by the geometric series. Finally the two projected real Hessians, without the multiplier variable, are each tested by interval symmetric elimination. Every scalar pivot stays strictly away from zero. The signs give the asserted inertia by congruence.

This is a local lower bound and matching construction. The proof does not quantify the size of the neighborhood or assert finite-temperature, manufacturing or phase tolerances.
