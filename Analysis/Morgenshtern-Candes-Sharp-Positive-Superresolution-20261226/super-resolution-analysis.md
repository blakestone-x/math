# Positive super-resolution on a circle, independent proof and endpoint obstruction

26 December 2026. This is a blind derivation before seeing the PI's proof. I checked Definition 1, Theorem 1 and Sections 2.2.2, 2.2.4–5 of Morgenshtern [arXiv:2005.06756](https://arxiv.org/abs/2005.06756). Theorem 1 uses the flat discrete low-pass projection and a sampled Fejér kernel, assumes minimum distance $2\lambda_{\rm hi}$ and $\kappa=1.87$, $f_{\rm lo}\ge128r$, $\mathrm{SRF}>12$. Section 2.2.4 explicitly asks whether one can dispense with the high-resolution separation. Section 2.2.5 discusses improvement of the density constant. Section 2.2.2 gives an information-theoretic lower exponent $2r-1$. The conclusions proposed by the PI hold. In fact $\kappa=1$ itself fails, even when both laws obey strict separation in their respective layers and the ratio of resolutions is fixed larger than 12.

## Main estimate

Let $P=f_{\rm lo}$ be an integer. Use coordinates scaled by $P$ so the circle has circumference $P$, with shortest distance $d_P$. Write $\mathcal T_j$ for the polynomials with frequencies $n/P$ in cycles per unit length, $|n|\le j$. Each sparse measure has support a union of at most $r$ sets with mutual distance at least $\kappa r$ within each set, $\kappa>1$. Take $P\ge\kappa r$. Nonnegative finite measures need not have equal masses.

Let $\sigma=\mu-\nu$ and suppose there is a signed measure $Y$ with the same Fourier coefficients as $\sigma$ for $|n|\le P$. Take $s=2r$ when only $\mu$ is sparse, and $s=2r-1$ when both are sparse. Then
\[
  \left|\int g\,d\sigma\right|
       \le C_{\kappa,r}\|g\|_{C^s}\|Y\|_{\rm TV}.
  \tag{1}
\]
The derivatives are in the scaled coordinate, full variation is used, and constants are independent of $P$, grid, number of true sites and distances across layers.

Even an occupancy bound of $r$ sites per arc of length $\kappa r$ suffices. Lift all measures to the circle of length $rP$ by taking $r$ copies of mass $1/r$ times the original. The number of support sites of each sparse lift is a multiple of $r$, so cyclically coloring by position modulo $r$ gives the required separation. Only Fourier indices divisible by $r$ survive, so frequency agreement holds through $rP$. Apply (1) to the periodically repeated $g$ and descend.

### 1. A bounded interpolating factor for one separated layer

Set $\kappa_0=\min(\kappa,1.87)$, $d=\kappa_0r$, $B=(1+\kappa_0^{-1})/(2r)$ and $\Delta=1-rB>0$. Thus $B>1/d$. For now assume $P\ge\max(8d,10r/\Delta)$, in particular true for $\kappa=1.87$, $P\ge128r$.

Here is a direct Ingham-type estimate. On the real line take $u(x)=\cos(\pi x/d)$ for $|x|\le d/2$ and zero elsewhere. The continuous compactly supported function
\[
 V=B^2(u*u)+\pi^{-2}(u'*u')
\]
has support in $[-d,d]$, vanishes at the endpoints and satisfies
\[
 V(0)=(B^2-d^{-2})d/2>0,\qquad
 \widehat V(\xi)=(B^2-4\xi^2)|\widehat u(\xi)|^2
\]
with phase $-2\pi ix\xi$. The weak derivative $u'$ is odd and piecewise smooth. Since $\widehat u(\xi)=O((1+|\xi|)^{-2})$, the periodization of $V$ has absolutely convergent Fourier series. On any $d$-separated set $T$ of the circle its matrix is $V(0)I$. Dropping nonpositive Fourier terms and bounding positive ones by a constant gives
\[
 \sum_{|n|\le BP/2}
       \left|\sum_{z\in T}a_z e^{2\pi i n z/P}\right|^2
           \ge c_{\kappa,r} P\sum_{z\in T}|a_z|^2.
 \tag{2}
\]
Thus arbitrary data of $\ell^2$ norm one on $T$ have an interpolating polynomial $G$ of degree $\lfloor BP/2\rfloor$ with coefficient $\ell^2$ norm at most $C/\sqrt P$. Solve the interpolation matrix equation using its adjoint times the inverse Gram matrix. Cauchy–Schwarz gives uniform bounds on $G$ and all fixed derivatives.

### 2. Local anchor weights

Fix a center $c$. Call sites within $R=d/4$ of $c$ near and the others far. There is at most one near site per layer. In each layer $T_l$ interpolate by (2) on
\[
  \{c\}\cup\{z\in T_l:d_P(z,c)\ge d\},
\]
taking value one at $c$ and zero elsewhere. Attach the at most two omitted far sites with $R<d_P(z,c)<d$ by multiplying by factors
\[
 \frac{e^{2\pi i(x-z)/P}-1}{e^{2\pi i(c-z)/P}-1}.
\]
Let $\Phi_l$ denote the resulting product. Each factor is bounded by $C(1+d_P(x,c))$ because its denominator has size at least $4R/P$ and its numerator is at most $2\pi(d_P(x,c)+d)/P$. Positive-order derivatives are uniformly bounded. Hence $\Phi_l(c)=1$, $\Phi_l$ vanishes on all far sites in the layer, and all fixed jets grow at most like $C(1+d_P(x,c))^2$.

Take a nonnegative smooth Fourier bump supported in $[-\Delta/4,\Delta/4]$ and positive at zero. Periodize its inverse transform and divide by the value at zero. This value is bounded away from zero by the Fourier Riemann sum, with the zero term sufficient on a bounded range of $P$. Square its modulus to obtain a nonnegative polynomial $\Psi$ of degree at most $\Delta P/2$, equal to one at zero, with all fixed jets decaying faster than any power in circle distance by periodization.

For one sparse law use $W(x)=\Psi(x-c)\prod_{l=1}^r|\Phi_l(x)|^2$. For two take all $2r$ layers together and use $W(x)=\Psi(x-c)\prod_{l=1}^{2r}\Phi_l(x)$. Both have degree at most
\[
       rBP+4r+\Delta P/2\le P-r .
\]
The weight is nonnegative in the one-sided case, exactly one at $c$, zero on the relevant far sites. All fixed derivatives have rapid decay away from $c$ uniform in $P$. In particular $|W|\ge1/2$ when $d_P(x,c)\le2\eta$ for fixed $0<\eta<R/4$. Accidental additional zeros are harmless.

### 3. Local polynomial comparison

Write $C(x)=\cos(\pi(x-c)/P)$, $V_1(x)=(P/\pi)\sin(\pi(x-c)/P)$ and $v(x)=V_1(x)/C(x)$ in the lift $|x-c|<P/2$. The coordinate $v$ is increasing, with uniformly bounded derivatives on the near arc. The expression $C^{2m}p(v)$ is a trigonometric polynomial of degree at most $m$ for any algebraic polynomial $p$ of degree at most $2m$.

First suppose only $\mu$ sparse, with $m\le r$ near sites $b_i$. For a test $g$ supported in $d_P(x,c)\le\eta$ set $G(v(x))=g(x)/(W(x) C(x)^{2m})$ for $d_P(x,c)<2\eta$, extending by zero off this arc. Its $C^{2m}$ norm is at most $C_{\kappa,r}\|g\|_{C^{2m}}$. Hermite interpolate at the $v(b_i)$, each twice, by $p$ of degree at most $2m-1$. Its coefficients are bounded by $C_{\kappa,r}\|g\|_{C^{2m}}$ since the nodes stay bounded and divided differences are bounded by derivatives divided by factorials. The remainder on the full real line is bounded by this constant times $\prod_i|v-v(b_i)|^2$. Thus
\[
   A=W C^{2m}p(v),\qquad
   D=W\prod_{i=1}^m(V_1-v(b_i)C)^2
\]
have degree at most $P$, $D\ge0$ vanishes on all of $\operatorname{supp}\mu$, and $|g-A|\le C_{\kappa,r}\|g\|_{C^{2m}}D$ even at the cut by continuity. For empty near support use $A=0,D=W$. Both $|A|/\|g\|_{C^{2m}}$ and $D$ have rapid decay away from $c$, since $|V_1(x)|\le d_P(x,c)$. Positivity gives
\[
 \left|\int g\,d\sigma\right|
 \le\left|\int A\,dY\right|
     +C_{\kappa,r}\|g\|_{C^{2m}}
          \left|\int D\,dY\right|,
 \tag{3}
\]
as $\int D\,d\nu=-\int D\,d\sigma$.

When both laws are sparse let $m\le2r$ count their distinct near sites. If $m=0$ the local integral is zero. Otherwise use $G=g/(W C^{2r})$ on the central arc and zero outside, as a function of $v$. Interpolate at the $m$ distinct nodes once each by $p$ of degree at most $m-1$. Coefficients need derivatives only through $m-1\le2r-1$. Then $A=W C^{2r}p(v)$ has degree at most $P$, is rapidly localized and equals $g$ on the entire union. Formula (3) holds without the second term. A smooth partition in arcs of radius $\eta$ with uniformly comparable spacing and derivative bounds proves (1) by summing the rapid envelopes.

### 4. Optional bounded cutoffs

For $\kappa r\le P<\max(8d,10r/\Delta)$ all dimensions and diameters are bounded in terms of the class parameters. Each sparse support has at most $P$ points by circular packing. In the one-sided case use the product over all far sites $z$ of
\[
          \left(\frac{\sin(\pi(x-z)/P)}
              {\sin(\pi(c-z)/P)}\right)^2 .
\]
Its degree is at most $P-m$. All derivative bounds are uniform because the denominators are bounded away from zero. The preceding one-sided construction works unchanged.

On two sparse supports take the product of unsquared ratios over all distinct far sites of their union, say $l$ factors. This may be anti-periodic. For $m>0$ distinct near sites choose $j=m-1$ or $m$ so $l+j$ is even. Interpolate $g/(W C^j)$ and use $A=W C^j p(v)$. Its degree is at most $(l+j)/2\le P$ since $l+m\le2P$. All estimates use only $m-1$ derivatives of $g$.

## Original discrete model

For the flat projection $Q$ to $|n|\le P<N/2$ on the unit $N$-grid and signed vector $h$, take $Y$ with masses $Qh$ at the scaled grid points. The discrete Fourier identity gives the required coefficient agreement and $\|Y\|_{\rm TV}=\|Qh\|_1$. For the continuous Fejér polynomial $F_H$ of degree $H=f_{\rm hi}$ the sampled high-resolution convolution uses $F_H/N$. Its $\ell^1$ norm on $h$ is the supremum of pairings against
\[
 g(x)=\frac1N\sum_{j=0}^{N-1} v_j F_H(j/N-x/P),
            \qquad |v_j|\le1 .
\]
For integer $P<H\le N$ one has $\|g\|_\infty\le1+2/(N+1)$ by nonnegativity and the grid average Fourier identity. At $H=N$ the modes $\pm N$ alias zero, a harmless endpoint correction to (8) in the reference. Otherwise the upper bound is one. Bernstein's inequality gives $\|g\|_{C^s}\le C_s(H/P)^s$. Thus
\[
     \|k_{\rm hi}\star h\|_1
              \le C_{\kappa,r}(H/P)^s\|Qh\|_1 .
\]
For $h=\widehat x-x$ in either unrestricted positive CVX or constrained residual minimization over the Rayleigh class, feasibility of $x$ gives $\|Qh\|_1\le2\|z\|_1$. The second procedure need not be convex. On a fixed grid, admissible supports give a finite union of closed positive cones and the zero mode bounds the fitted mass. The proof also covers gridless finite positive measures with continuous low- and high-pass norms.

## Sharpness of both powers

Write $s=2r$ or $2r-1$. Take any fixed sufficiently large $P$, let $H/P\to\infty$ with $H$ even and $N=4H$, and use the signed vector
\[
         2^{1-s}\sum_{i=0}^s (-1)^i {s\choose i}\delta_{i/H}
\]
in the unit circle. The odd sites are the true law of $r$ points and the even sites a comparison probability with $r+1$ points when $s=2r$ or $r$ when $s=2r-1$. All required sparse supports are admissible even with within-support separation $2/H$. The signed DFT modulus is $2^{1-s}|1-e^{-2\pi i n/H}|^s$. Thus $\|Qh\|_1=O_{P,r}((P/H)^s)$ by summing over the low modes, whereas the high norm is bounded below by a positive constant using Fourier mode $H/2$.

To make the constants independent of $P$ repeat with equal weights at centers $j/J$ for $0\le j<J$, $J=\lfloor P/(2\kappa r)\rfloor\ge1$, taking $H$ a multiple of $2J$ and $H/P$ sufficiently large. Assign one color to each within-cluster position. Each color has spacing $1/J\ge\kappa r/P$. Only multiples of $J$ survive in the low DFT, leaving $O_{\kappa,r}(1)$ terms. The same high mode survives.

For the unrestricted positive program take the observation to be the exact flat projection of the even alternative. Its unique positive preimage is the even law. Any such preimage integrates to zero the nonnegative product of squared half-angle sines vanishing at the even sites, of degree at most $P$ by construction. It is therefore supported on those sites and a square Vandermonde system fixes its masses. This proves the algorithmic lower exponent $2r$ without tie-breaking. For the two-sided choice both laws are admissible, so the $2r-1$ bound is also minimax by taking their midpoint data and using the triangle inequality.

## The strict endpoint $\kappa=1$ is necessary

Fix $r$, let $q$ tend to infinity through multiples of $r$, and set $P=q+r$, $H=13P$. Work first in unit-circle coordinates with continuous outputs. The uniform $q$-grid probability
\[
       \mu=\frac1q\sum_{j=0}^{q-1}\delta_{j/q}
\]
has strict within-layer separation $r/q>r/P$ by coloring indices modulo $r$. Perturb it by
\[
       \nu_t=\sum_{j=0}^{q-1}(q^{-1}+t c_j)
                    \delta_{j/q+t d_j},
\]
where real $c_j,d_j$ will be chosen and $\sum c_j=0$. For fixed $q$ and sufficiently small $t$ these are positive probabilities of the same strict separation class. The Fourier derivative of $\nu_t-\mu$ at zero has the form
\[
       T_n=A_l+(n/q)B_l,\quad l=n\bmod q,\quad 0\le l<q,
\]
where $A_l=\sum c_j e^{-2\pi i lj/q}$ and $B_l=-2\pi i\sum d_j e^{-2\pi i lj/q}$. Conversely any Hermitian $A$ with $A_0=0$ and anti-Hermitian $B$ can be realized by real choices.

Let $J=\lfloor q/4\rfloor$ and take the real even sequence
\[
 y_n=\begin{cases}
       1-|n|/(J+1),&r<|n|\le J,\\
       0,&\text{otherwise}.
      \end{cases}
\]
The trigonometric polynomial with these coefficients is a Fejér kernel with at most $2r+1$ central coefficients removed. Its $L^1$ norm is at most $2r+2$. For $1\le l<q$ set
\[
       B_l=y_l-y_{l-q},\qquad A_l=y_l-(l/q)B_l,
       \qquad A_0=B_0=0 .
\]
These have the required symmetries. Then $T_n=y_n$ for $|n|\le P$. The two representatives $l,l-q$ give the interpolation equations, and the additional indices in the $r$-wide end strips vanish because of the deleted central modes.

For $r<s\le J$ one instead has $T_{q+s}=2y_s,\ T_{q-s}=0$. After Fejér smoothing at $H=13P$, the first group remains multiplied by factors at least $1-(q+J)/(H+1)>0.9$. The test
\[
       e^{-2\pi i q x}\sum_{s=r+1}^{J}
                         \frac{\sin(2\pi s x)}s
\]
has uniformly bounded supremum. Split each full initial sine sum at the reciprocal of distance to the nearest integer, bounding the first part by the sine Lipschitz estimate and the rest by Abel summation and the geometric series bound. The test pairing with the smoothed derivative has modulus at least $c\sum_{s=r+1}^{\lfloor J/2\rfloor}1/s$. Thus the high derivative has $L^1$ norm $\gtrsim\log(q/r)$ while the flat low derivative has $L^1$ norm $O_r(1)$.

For fixed $q$ the finite trigonometric polynomials are differentiable uniformly in the spatial variable. Hence actual pairs of probabilities have the same diverging ratio along sufficiently small $t=t(q)$. For each fixed pair approximate the perturbed sites on a common arbitrarily fine even grid of size $N$ divisible by $q$, preserving strict separation, and leave weights unchanged. The low and high polynomials converge uniformly and their discrete output norms are Riemann sums of absolute values, so the same lower ratio holds in the original model. Actual distinct sites on each support also retain separation greater than $2/H$. Midpoint observations obstruct arbitrary estimators. For CVX one may use the exact projection of $\nu_t$ and uniqueness as before.

This disproves any bound with constant independent of $P$ at $\kappa=1$ even at fixed super-resolution factor. It implies growth at least logarithmic in $1/(\kappa-1)$ near the threshold by choosing $\kappa=1+r/(2q)$ and perturbations sufficiently small. For fixed $\kappa<1$ there is even nonidentifiability. Take $q=P+r$ divisible by $r$ with $P$ large. The uniform $q$-grid and its translate by half a mesh have identical low modes, strict within-layer separation $r/q>\kappa r/P$, and the high mode $q$ separates them.

The proof does not optimize $C_{\kappa,r}$ or retain the previous explicit numerical value. It applies to the sampled Fejér kernel and to kernels with appropriate derivative bounds through order $s$ after pairing with bounded tests. It does not automatically apply to general kernels under only two derivative assumptions. I have not established priority for the endpoint proof.
