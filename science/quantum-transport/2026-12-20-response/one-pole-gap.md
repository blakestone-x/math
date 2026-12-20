# Why one resonance can miss a complex source defect

Use the [bounded-order theorem](two-poles.md) at a single fixed drive frequency $q>0$, with $a=q/2$, $w=w_q$ and chemical phase covariance. Here the response to temperature may have a phase lag, so its harmonic coefficient $r$ need not be real.

**Proposed sharpness result at the harmonic level.** There exists a bounded complex $r$ with finite fourth absolute moment, $r\ne yw$ on a set of positive measure, such that the quadratic Clausius coefficient is strictly positive for every nonzero pair of amplitudes $(m,b)$ and every scalar one-pole inner filter, of arbitrary positive width and arbitrary center. Thus two poles are the minimal general test order under these spectral moment assumptions. The example can be realized by positive contractive covariance families on the prescribed harmonic drives.

The scope is the sign test at one fixed drive frequency. No causal construction over arbitrary drive histories or passivity for amplitudes uniformly bounded away from zero is claimed. The all-moments or real-valued cases in the bounded-order theorem still require only a single pole.

## 1. Constructing the defect

Use $\widehat f(\xi)=\int e^{-i\xi y}f(y)\,dy$. Choose a nonzero real nonnegative smooth function $\varphi$ supported in $[-1,1]$. Set $d=\varphi^{(5)}$ and define $k$ by
$$
     \widehat k(\xi)=\frac{i}{4\pi}e^{-ia|\xi|}\widehat d(\xi),
        \qquad r(y)=y w(y)+\delta k(y)
$$
for a sufficiently small positive $\delta$. This $k$ is nonzero and bounded. Its transform is rapidly decreasing on either half-line and is $C^5$ at zero since $\widehat d$ vanishes to order five. The sixth derivative is piecewise integrable with no boundary mass. Six integrations by parts give $k(y)=O((1+|y|)^{-6})$, sufficient for the fourth absolute moment.

For a one-pole test of width $\gamma$ write $K=K_{a,\gamma}$ as in [Equation (2)](two-poles.md), and put
$$
    p_\gamma(x)=\frac{\gamma}{\pi(x^2+\gamma^2)},\qquad
    t_\gamma(x)=\frac{x}{\pi(x^2+\gamma^2)}.
$$
Then the defects in the mixed coefficient and the thermal diagonal before multiplication by $\delta$ are
$$
 \begin{aligned}
      D(R)&=(K*k)(R)=\frac{ia}{a+i\gamma}(p_\gamma*d)(R),\\
      L(R)&=\Re[K*(y k)] (R)=R\Re D(R)-a(t_\gamma*d)(R).
 \end{aligned}                                                     \tag{1}
$$
The first identity follows by direct multiplication in frequency. For the second,
$$
       \widehat{K*(y k)}
         =i\widehat D'+(a+i\gamma)\operatorname{sgn}(\xi)\widehat D.
$$
Use $\widehat{t_\gamma}=-i\operatorname{sgn}(\xi)e^{-\gamma|\xi|}$, also obtained by differentiating $\widehat{p_\gamma}$.

## 2. Positivity uniformly over all one-pole filters

Let $P=\Re K$, so
$$
 P(x)=\frac{8a^2\gamma}
        {[(x-a)^2+\gamma^2][(x+a)^2+\gamma^2]} .
$$
The quadratic form is
$$
  \int P(R-y) w(y)|m+yb|^2\,dy
      +\delta\Re(\bar m b D(R))+\delta |b|^2 L(R).                 \tag{2}
$$
Set $M=1+|R|+\gamma$. The integral alone is at least
$$
                  c_a\frac{\gamma}{M^4}(|m|^2+|b|^2)
$$
for some fixed $c_a>0$, by restricting to $|y|\le1$ and using strict positivity of $w$ there.

When $M\ge10$, moving five derivatives to the rational kernels gives
$$
 |p_\gamma*d|\le C\gamma M^{-7},\qquad
 |t_\gamma*d|\le C M^{-6}.
$$
Here $|R-y|+\gamma\ge M-2$ on the support of $\varphi$. Moreover for $0<\gamma\le1$ in this range,
$$
 (t_\gamma*d)(R)=-\frac{120}{\pi}
     \int\varphi(y)\Re(R-y+i\gamma)^{-6}\,dy\le0.
$$
Indeed $|R-y|\ge7$, so the argument differs from an integer multiple of $\pi$ by less than $\pi/12$. The last term of $L$ is therefore favorable. For $\gamma\ge1$ its absolute value is at most $C_a\gamma M^{-6}$. Thus in both cases the negative contribution of the perturbation to (2) is bounded in magnitude by $C'_a\delta\gamma M^{-6}(|m|^2+|b|^2)$.

On $M\le10$ include the endpoint $\gamma=0$ by continuity. The unperturbed integral tends to
$$
 2\pi\sum_{\pm} w(R\pm a)|m+(R\pm a)b|^2 .
$$
Convergence is uniform for bounded amplitudes and $R$, by Fourier inversion using (2) of the bounded-order proof and the rapid decay of the transforms of $w,yw,y^2w$. The limit is positive definite since $a>0$. Hence the unperturbed matrix has a uniform positive lower eigenvalue on this compact set. The two convolutions in (1) stay bounded up to $\gamma=0$ by integrability of $\widehat d$. One fixed sufficiently small positive $\delta$ therefore works in both ranges.

All one-pole inner functions differ from a tested one only by a constant phase. Degree zero gives zero. The two-pole theorem now forces a strict sign failure for at least one two-pole test.

## 3. A covariance on the harmonic experiments

Here is one realization of the linearized data. Write $\lambda>0$ for the small drive scale, so the complex amplitude of the temperature harmonic is $z=\lambda b$. Start from the stationary Fermi multiplier $F(E)$. If $z\ne0$, add the operator in frequency coordinates
$$
      (B_z f)(E)
        = z\, r(E-q/2)\,
           \mathbf 1_{\{|E-q/2|\le L\}} f(E-q),\qquad
      L=\tfrac12\log(1/|z|),
$$
and its adjoint. For $z=0$ add zero. The sum of the perturbations is supported on the subspace $|E|\le L+q/2$ on both sides. Its norm is at most $2|z|\|r\|_\infty$, whereas the spectral margins from zero and one on that subspace are at least $F(L+q/2)$, of order $|z|^{1/2}$. Hence the sum with the stationary multiplier is a positive contraction at all sufficiently small amplitudes. Apply chemical phase conjugation to this whole source.

The cutoff tends to infinity, and the discarded weighted $L^1$ norm tends to zero. Thus at the tested harmonic the first covariance variation has exactly the specified amplitudes and the first kernel derivatives converge uniformly after division of the temperature perturbation by $\lambda$. Phase conjugation contributes the ordinary $m w$ term from the stationary sea. Its action on the small temperature contribution leaves that contribution unchanged to first order. Smooth harmonic phases have bounded derivatives and the phase variation is uniformly small since the chemical potential has zero mean. As in [the source test](source_obstruction.md), the common stationary reference is subtracted before taking kernel differences. The rational convolution preserves the needed bounds. Simultaneous period averaging gives a stationary covariance, which commutes with every scalar all-pass, so the mean energy transfer vanishes. This checks the required harmonic flux assumptions. The source is independent of the tested filter.

The spectral cutoff is part of this construction. The harmonic profile has only finite-order decay and the family is specified for the fixed-frequency experiments. The example establishes sharpness under the stated linearized hypotheses, without asserting that all such profiles can be prepared by a local thermal bath.
