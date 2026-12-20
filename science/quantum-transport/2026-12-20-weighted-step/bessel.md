---
title: "A Bessel formula for the bandlimited step constant"
date: "20 December 2026"
geometry: margin=0.78in
fontsize: 11pt
---

## 1. The formula

Use the transform with phase $e^{-2\pi i t\xi}$ and fix $\nu>0$. Let $\mathcal E_\nu$ be the infimum of
$$
     \int_{\mathbb R}|t|^{\nu-1}|F(t)-\mathbf1_{t>0}|\,dt
$$
over continuous $0\le F\le1$ with distributional Fourier support in $[-1,1]$. This is the sole variational constant in the [fixed-count theorem](fixed.md). Write $\mu=(\nu-1)/2$ and use standard Bessel functions. Then
$$
       \boxed{\displaystyle
        \mathcal E_\nu=\frac{2}{\pi^{\nu+1}}
            \int_0^\infty u^{\nu-1}\frac{K_\mu(u)}{I_\mu(u)}\,du .}       \tag{1}
$$
In particular $K_{1/2}(u)/I_{1/2}(u)=\pi/(e^{2u}-1)$ gives $\mathcal E_2=1/12$ as in the [one-location paper](../2026-12-19-single-site/constant.md). The argument uses classical Fourier–Bessel quadrature and interpolation. We make no priority claim for this extremal problem or the quadrature identity.

Put
$$
       A(z)=\Gamma(\mu+1)\left(\frac{2}{\pi z}\right)^\mu J_\mu(\pi z),
       \qquad
       H(z)=\frac{2z}{\pi}\int_0^\infty
               \frac{1-A(z)^2/A(is)^2}{z^2+s^2}\,ds .             \tag{2}
$$
An extremizer is $F=(1+H)/2$. Its values are zero at the negative real zeros of $A$ and one at the positive ones.

## 2. Admissibility

The even entire function $A$ has $A(0)=1$. Since $\mu>-1/2$, the Poisson integral for $J_\mu$ expresses $A$ as the average of $e^{i\pi z t}$ under the probability density proportional to $(1-t^2)^{\mu-1/2}$ on $[-1,1]$. This also follows by the beta integral and termwise expansion. Hence $|A(z)|\le e^{\pi|\Im z|}$, $|A'(z)|\le\pi e^{\pi|\Im z|}$ and $A(is)\ge1$ for real $s$. The last function grows exponentially as $s\to+\infty$, already by restricting the integral to $t<-1/2$.

The quotient in (2) is entire in $z$ for fixed $s$ by evenness and extends jointly continuously also at $(0,0)$ by the series in $z^2$. The integral converges locally uniformly by a quadratic tail bound. For $|z|\ge2$ and $|s-|z||\ge1$ use $|z^2+s^2|\ge||z|^2-s^2|$ and the bounds on $A$. This part of $H$ is bounded by a polynomial in $|z|$ times $e^{2\pi|\Im z|}$. For $|s-|z||<1$, factor the denominator as $(z-is)(z+is)$. The larger factor has modulus at least $|z|$. For the other factor, subtract $A(\pm is)^2$ in the numerator and integrate the derivative on the segment to the nearer root. The quotient there costs at most
$$
           C e^{2\pi\max(|\Im z|,s)}/(|z| A(is)^2).
$$
Here $A(is)\ge c e^{\pi s}(1+s)^{-\mu-1/2}$ by integrating over $-1<t<-1+1/(1+s)$ in the Poisson formula. The same polynomial times exponential bound follows. Thus $H$ is odd entire with Fourier support in $[-1,1]$ by the Paley–Wiener theorem for compactly supported distributions.

For real $t>0$, $0\le A(t)^2/A(is)^2\le1$. Hence $0\le H(t)\le1$, and $H(t)=1$ at the positive zeros of $A$. Also
$$
        1-H(t)=\frac{2t}{\pi}A(t)^2\int_0^\infty
                    \frac{ds}{(t^2+s^2)A(is)^2}
                   =O(t^{-\nu-1})\quad(t\to\infty)
$$
by $A(t)=O(t^{-\nu/2})$ from the standard real Bessel asymptotic. The claimed probability therefore has finite weighted error.

## 3. Positive quadrature

Let $x_n$ be the positive zeros of $A$ in increasing order. For any continuous real even $D$ of bandwidth at most one with $\int_{\mathbb R}|t|^\nu |D(t)|\,dt<\infty$,
$$
    \int_0^\infty t^\nu D(t)\,dt
       =\sum_{n\ge1}
          \frac{2x_n^{\nu-1}}{\pi^2 J_\mu'(\pi x_n)^2}D(x_n).   \tag{3}
$$
Here bandwidth at most one means Fourier support in $[-1,1]$.

We give a contour proof for clarity. Use the principal branch and set
$$
                  Z(z)=z^\nu\frac{H_\mu^{(1)}(\pi z)}{J_\mu(\pi z)}
$$
in the first quadrant, with the Hankel function $H_\mu^{(1)}=J_\mu+iY_\mu$. There are no zeros of $J_\mu(\pi z)$ inside that quadrant. Indeed for any nonzero zero the function $u(t)=A(zt)$ satisfies
$$
           (t^\nu u')'+\pi^2 z^2 t^\nu u=0,\qquad u(1)=0 .
$$
Multiply by $\bar u$ and integrate on $(0,1)$. The boundary term vanishes at zero because $u'(t)=O(t)$, so $z^2$ is real positive. Nonzero roots are simple by uniqueness for the differential equation.

We use classical identities and fixed-order asymptotics for Bessel functions, for example [DLMF §§10.5, 10.7, 10.17, 10.21 and 10.27](https://dlmf.nist.gov/10). In particular
$$
    \Re Z(t)=t^\nu \quad(t>0,\ A(t)\ne0),\qquad
    Z(is)=\frac2\pi s^\nu \frac{K_\mu(\pi s)}{I_\mu(\pi s)}
                           \quad(s>0).                              \tag{4}
$$
The latter follows from $H_\mu^{(1)}(iu)=2e^{-i\pi\mu/2}K_\mu(u)/(\pi i)$ and $J_\mu(iu)=e^{i\pi\mu/2}I_\mu(u)$. Here $\nu=2\mu+1$ fixes the phase. Near zero, $Z(z)=O(|z|^{\min(\nu,1)}(1+|\log |z||))$. At $x_n$ the Bessel Wronskian gives
$$
             \operatorname{Res}_{x_n} Z
                 =-\frac{2i x_n^{\nu-1}}{\pi^3 J_\mu'(\pi x_n)^2}.
$$

First take $D$ the inverse Fourier transform of an even real smooth function supported in $[-b,b]$ for $b<1$. Integrate $Z D$ on a positively oriented first-quadrant square, indenting by small upper semicircles at all the positive real poles. On the outer top and right sides with side length $R\to\infty$ chosen so $\pi R-\pi\mu/2-\pi/4$ is a multiple of $\pi$, we have
$$
       |Z(z)|\le C |z|^\nu e^{-2\pi\Im z}.
$$
Indeed the fixed-order asymptotics give $|H_\mu^{(1)}(\pi z)|\le C |z|^{-1/2}e^{-\pi\Im z}$, while $J_\mu(\pi z)$ has leading term proportional to $z^{-1/2}\cos(\pi z-\pi\mu/2-\pi/4)$ with error $O(|z|^{-3/2}e^{\pi\Im z})$. The cosine has modulus at least $c e^{\pi\Im z}$ on these sides. The rapid horizontal decay bound $|D(z)|\le C_N(1+|z|)^{-N}e^{2\pi b|\Im z|}$ follows by integration by parts. Thus the outer sides vanish in the limit. The imaginary axis contributes zero real part by (4) and evenness. The clockwise semicircles contribute $-i\pi$ times the corresponding residues, giving exactly the negative of the sum in (3) upon taking real parts. The origin contributes nothing. This proves (3) for those tests.

For general $D$, the assumptions and continuity imply $D\in L^1$. Let $\psi$ be real even Schwartz with smooth Fourier transform supported in $[-1/2,1/2]$ and $\psi(0)=1$. Use $D((1-\delta)t)\psi(\delta t)$ for $0<\delta<1/2$. These are tests of the preceding class by Fourier convolution. The integral converges after a change of variable by dominated convergence. For the sum, the $x_n$ are separated and the weights are $O((1+x_n)^\nu)$ by the standard asymptotics of Bessel zeros and derivatives there. Express $D$ as its convolution with a Schwartz kernel $K$ whose transform is one near $[-1,1]$. For $s\in[1/2,1]$ we have
$$
 \sum_{x_n>M}(1+x_n)^\nu |D(sx_n)|
 \le\int_{\mathbb R}|D(y)|
       \sum_{x_n>M}(1+x_n)^\nu|K(sx_n-y)|\,dy .
$$
The inner sum is at most $C(1+|y|)^\nu$ by separation and rapid decay, and tends uniformly in $s$ to zero for each fixed $y$ as $M\to\infty$. Thus the sampled tails are uniformly negligible and (3) follows.

## 4. Optimality and evaluation

Given a competitor of finite error, symmetrize it with $1-F(-t)$. This preserves both its error and admissibility. Its signed version $H_c=2F-1$ is then odd. The even function
$$
                              D(t)=\frac{H_c(t)-H(t)}{t}
$$
is continuous at zero because all these functions are smooth as inverse transforms of compactly supported distributions. Its absolute integral with weight $|t|^\nu$ is finite by the two weighted errors. In particular $D\in L^1$ and has bandwidth at most one. Indeed the derivative of its transform vanishes off $[-1,1]$ by the equation for $tD$, and the transform tends to zero at both infinities. At each $x_n$, $D(x_n)\le0$. Formula (3) now gives $\int_0^\infty t^\nu D(t)\,dt\le0$. The left side is the weighted error of (2) minus the weighted error of the competitor. This proves optimality.

Finally for $s>0$ one has
$$
       \int_0^\infty \frac{t^\nu A(t)^2}{t^2+s^2}\,dt
           =s^{\nu-1} A(is)^2 \frac{K_\mu(\pi s)}{I_\mu(\pi s)}.   \tag{5}
$$
For a direct verification integrate $Z(z)A(z)^2/(z^2+s^2)$ in the same first quadrant. All real poles cancel. The numerator is a constant times $zJ_\mu(\pi z) H_\mu^{(1)}(\pi z)$ and is bounded at infinity in the quadrant by the asymptotics used above. Thus the outer integral vanishes. Along the imaginary axis indent into the right half-plane around $is$. The straight pieces contribute no real part. The clockwise semicircle contributes $-i\pi Z(is)A(is)^2/(2is)$, which by (4) is the negative of the right side of (5). Taking real parts gives the identity.

In the error integral $\int_0^\infty t^{\nu-1}(1-H(t))dt$, substitute Section 2's positive integral for $1-H$, interchange the two integrations by Tonelli and apply (5). The change $u=\pi s$ gives (1). All constants here use the stated Fourier convention.

This is an AI-assisted mathematical derivation for independent review.
