---
title: "Rigidity of the bandlimited transition"
---

The [Bessel profile](bessel.md) $F_*=(1+H)/2$ is the **unique** minimizer in the definition of $\mathcal E_\nu$. This also pins down the limiting shape of every sequence attaining the [fixed-count equivalent](fixed.md).

## 1. Uniqueness

Use the notation of [bessel.md](bessel.md). If $F$ has minimum error, equality holds in the application of positive quadrature to the symmetrization in Section 4 there. Every term in the quadrature is nonpositive. Hence each one vanishes separately, giving $F(x_n)-F(-x_n)=1$ at all positive roots $x_n$ of $A$. Since $0\le F\le1$, necessarily $F(x_n)=1$ and $F(-x_n)=0$ and the derivatives there vanish. This also holds for $F_*$. Both are entire, by their compact Fourier supports.

Consequently $Q=(F-F_*)/A^2$ is entire since the zeros of $A$ are real and simple. It is a polynomial. Indeed $F-F_*$ is bounded by $C(1+|z|)^N e^{2\pi|\Im z|}$ for some $N$, by the Paley–Wiener theorem. On the boundaries of squares $|\Re z|,|\Im z|\le R$ with $\pi R-\pi\mu/2-\pi/4$ an integer multiple of $\pi$, $R\to\infty$, the Bessel asymptotics of Section 3 give
$$
             |A(z)|^2\ge c R^{-\nu}e^{2\pi|\Im z|}.
$$
Use conjugation and evenness for the four quadrants. The Cauchy coefficient estimates therefore give $Q$ degree at most $N+\nu$. But
$$
             \int_1^\infty t^{\nu-1}|A(t)|^2|Q(t)|\,dt<\infty
$$
by finite error. On a fixed positive fraction of each sufficiently large unit interval, $|A(t)|^2\ge c t^{-\nu}$ by the real cosine asymptotic. Any nonzero polynomial $Q$ would then force divergence, even if it were constant. Thus $F=F_*$.

## 2. Consequences at fixed pole count

Use Section 1 of [fixed.md](fixed.md), with a fixed $k$ and $\sigma=e^{-L/\nu}$. For any sequence attaining the degree equivalent, the equality argument there gives $\tau\sigma\to b_\nu/\pi$ for the frequency scale in Section 3. Every locally uniform subsequential limit of $w(t/\tau)$ is therefore an extremizer, by exhaustion of the rescaled error integral. By uniqueness and normality,
$$
              w(t/\tau)\longrightarrow F_*(t)
$$
locally uniformly in the complex plane, and the same holds for all derivatives. At this scale all the weighted error is captured by the limiting profile, since the rescaled total errors have upper limit at most $\mathcal E_\nu$.

For a two-port realization at the same optimal determinant degree, denote the peak proper delay by $D$ and its two delay eigenvalues at zero by $d_+\ge d_-\ge0$. Then
$$
          \liminf_{\varepsilon\downarrow0}\sigma D
                \ge b_\nu\left(1+\frac{H'(0)}{2\pi}\right).
$$
Indeed $d_++d_-=(2\pi+o(1))\tau$ from the determinant poles and their forced scales. One may use the determinant list directly throughout the localization proof, even if some poles cancel in the probability. The generator speed bound
$$
         |w'(0)|\le(d_+-d_-)\sqrt{w(0)(1-w(0))}
$$
follows by writing $S'=iS Q$ with $Q$ the Hermitian delay matrix and using $|Q_{12}|\le(d_+-d_-)/2$. Now $w(0)\to1/2$ and $w'(0)/\tau\to H'(0)/2$. In particular $D\ge d_+\ge(\pi+H'(0)/2+o(1))\tau$.

The formula for $H$ gives
$$
            H'(0)=\frac2\pi\int_0^\infty \frac{1-A(is)^{-2}}{s^2}\,ds>0.
$$
For $\nu=2$ this is $2$ by $A(is)=\sinh(\pi s)/(\pi s)$ and the antiderivative $-1/s+\pi\coth(\pi s)$. Thus the lower constant is $(\pi+1)/\sqrt{12}$, while the degree-optimal construction ensures an upper constant $2\pi/\sqrt{12}$. The optimum under both resources is not determined here.
