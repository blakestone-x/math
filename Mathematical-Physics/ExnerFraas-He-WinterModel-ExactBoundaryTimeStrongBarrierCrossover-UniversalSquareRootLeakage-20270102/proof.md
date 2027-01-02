# The boundary-time crossover for the Winter model and universal short-time leakage

January 2, 2027. Mathematical manuscript.

## Abstract

For a particle initially confined to an interval and separated from the rest of a Dirichlet half-line by a repulsive point interaction of strength \(\alpha\), we study the simultaneous small-time and strong-barrier limit. Let \(a>0\) be the barrier position and \(\psi\) a fixed piecewise \(C^1\) initial wave function on \([0,a]\), extended by zero outside. For \(\alpha(t)\sqrt t\to\beta\in[0,\infty)\), we prove
\[
 \|\psi\|^2-\|P e^{-itH_{\alpha(t)}}\psi\|^2
   =\sqrt t\,|\psi(a-)|^2\,\mathcal C(\beta)+o(\sqrt t),
\]
where \(P=1_{(0,a)}\) and \(\mathcal C\) is a universal, explicit, strictly positive function. Its endpoints are
\[
 \mathcal C(0)=\frac1{\sqrt{2\pi}},\qquad
 \mathcal C(\beta)\sim \frac1{2\beta}\quad(\beta\to\infty).
\]
The convergence is uniform when \(\alpha(t)\sqrt t\) ranges over a fixed compact interval, with \(\mathcal C\) evaluated at the actual scaled strength. The proof separates spatial boundary scaling, a convergent scalar Volterra equation for the boundary trace, and a uniform time-source to space-state estimate. As a companion, the fixed-strength coefficient \(\mathcal C(0)\) is unchanged by *any fixed real finite signed measure potential* of compact support on the half-line, even with point masses at the observation boundary. The previously established positive-time smoothness for the repulsive Winter model is explicitly credited to He; our question is the singular initial-time / strong-barrier phase, not the already answered nowhere-differentiability conjecture.

## 1. Statement and scope

Let \(H_\alpha\) on \(L^2(0,\infty)\) be the self-adjoint Dirichlet Laplacian with a repulsive delta interaction at \(a>0\). Equivalently it is defined by the closed nonnegative quadratic form
\[
  h_\alpha(u)=\int_0^\infty |u'(x)|^2\,dx+\alpha|u(a)|^2,
  \qquad D(h_\alpha)=H^1_0(0,\infty).
\]
We use units in which the differential expression is \(-d^2/dx^2\) and the propagator is \(e^{-itH_\alpha}\). Let \(\psi\) be a complex-valued piecewise \(C^1\) function on \([0,a]\) with finitely many pieces and finite one-sided traces, and extend it by zero for \(x>a\). Neither \(\psi(0)=0\) nor \(\psi(a)=0\) is required; the original initial vector need only belong to \(L^2\). The piecewise \(C^1\) hypothesis can be replaced by bounded variation with a specified left trace at \(a\).

Set
\[
  \mathcal L_\alpha(t)=\|1_{(a,\infty)}e^{-itH_\alpha}\psi\|^2
 =\|\psi\|^2-\|1_{(0,a)}e^{-itH_\alpha}\psi\|^2 .
\]
Equality follows from unitarity.

Use the Fresnel tail
\[
  F(z)=(4\pi i)^{-1/2}\int_z^\infty e^{iv^2/4}\,dv,\qquad z\geq0,
  \tag{1}
\]
where the integral is oscillatory and \(\sqrt i=e^{i\pi/4}\). For \(\beta>0\) define
\[
  F_\beta(z)=F(z)-\frac{\beta}{2}\int_0^\infty
                  e^{-\beta u/2}F(z+u)\,du .
  \tag{2}
\]
Put \(F_0=F\). Integration by parts, using \(F'(z)=-(4\pi i)^{-1/2}e^{iz^2/4}\), gives for every \(\beta\geq0\)
\[
 F_\beta(z)=(4\pi i)^{-1/2}\int_0^\infty
          e^{-\beta u/2}e^{i(z+u)^2/4}\,du.
 \tag{3}
\]
For \(\beta=0\) the integral is improper and agrees with (1). Define
\[
  \mathcal C(\beta)=\int_0^\infty |F_\beta(z)|^2\,dz.
  \tag{4}
\]

**Theorem 1 (uniform boundary-time crossover).** For each \(B<\infty\),
\[
 \lim_{t\downarrow0}\ 
 \sup_{0\leq\alpha\sqrt t\leq B}
 \left|
   \frac{\mathcal L_\alpha(t)}{\sqrt t}
        -|\psi(a-)|^2\mathcal C(\alpha\sqrt t)
 \right|=0.
 \tag{5}
\]
The function \(\mathcal C\) is continuous and strictly positive on \([0,\infty)\), and
\[
 \mathcal C(0)=\frac1{\sqrt{2\pi}},
 \qquad \lim_{\beta\to\infty}\beta\mathcal C(\beta)=\frac12 .
 \tag{6}
\]
In particular, for every fixed finite \(\alpha\), the right derivative of the non-decay probability at time zero is \(-\infty\) if \(\psi(a-)\ne0\), whereas positive-time smoothness is the earlier result of He [H].

The large-\(\beta\) limit in (6) is a statement about the *universal boundary-layer function after the scaling limit*. It does not assert (5) uniformly on an unbounded range of \(\alpha\sqrt t\), or interchange both limits. In particular no fixed positive-time infinite-barrier claim is made.

**Theorem 2 (fixed finite measure perturbations).** Let \(\mu\) be any real finite signed Borel measure of compact support in \((0,\infty)\). Let
\[
 h_\mu(u)=\int |u'|^2\,dx+\int |u|^2\,d\mu,\quad
 D(h_\mu)=H^1_0(0,\infty),
\]
and \(H_\mu\) its self-adjoint operator. For the same initial data,
\[
 \|1_{(a,\infty)}e^{-itH_\mu}\psi\|^2
       = \frac{|\psi(a-)|^2}{\sqrt{2\pi}}\sqrt t+o(\sqrt t).
 \tag{7}
\]
The sign of \(\mu\) and the presence of an atom at \(a\) do not affect this coefficient.

Historical context: Exner's 2010 problem sheet [E], subsequently printed as [E12], proposed nowhere differentiability at positive times for the repulsive barrier model with a nonzero edge trace. The motivating Exner–Fraas numerical and asymptotic study [EF] used an initially discontinuous constant-shell wave function and suggested fractal-like behavior. He [H] proves the opposite, positive-time \(C^\infty\) for the compressed propagator in operator norm, expressly leaving initial-time and uniform strong-barrier estimates outside that theorem. We build on this exact distinction; no priority for fixed-\(\alpha\) positive-time regularity is claimed.

## 2. Free propagation and the boundary blow-up

Write
\[
 K_s(x)=(4\pi i s)^{-1/2}e^{ix^2/(4s)},\qquad s>0.
\]
On the line this is the free Schrödinger kernel in the oscillatory sense. On a half-line \((-A,\infty)\) with Dirichlet wall at \(-A\), the free kernel is
\[
 K^A_s(z,y)=K_s(z-y)-K_s(z+y+2A).
 \tag{8}
\]
This follows by odd reflection, or by the Fourier sine transformation.

We use a simple uniform Fresnel estimate. The function
\[
  \int_{r_1}^{r_2}e^{i v^2/4}\,dv
\]
is bounded uniformly in arbitrary real \(r_1<r_2\), because outside \([-1,1]\) integration by parts using \((iv/2)^{-1}\partial_v\) gives a bounded tail. For \(1\leq r_1<r_2\) its modulus is bounded by \(C/r_1\). Thus, for a compactly supported bounded-variation function \(f\), integration by parts in the Stieltjes sense gives
\[
 \left|\int_{\mathbb R} K_s(z-y)f(y)\,dy\right|
       \leq C(\|f\|_\infty+\operatorname{Var} f)
 \tag{9}
\]
uniformly in \(z,s>0\). If \(f\) is supported in \((-\infty,0]\) and \(z\geq0\), the sharper uniform estimate for \(s=1\) is
\[
 \left|\int K_1(z-y)f(y)\,dy\right|
       \leq \frac{C(\|f\|_\infty+\operatorname{Var} f)}{1+z}.
 \tag{10}
\]
To see the normalized form directly, integrate the oscillatory kernel against \(f(-v)\), \(v\geq0\), using the primitive tail from \(z+v\) to \(+\infty\). The same proof gives a tail bound \(C(\|f\|_\infty+\operatorname{Var} f)/(1+z+R)\) if the integral is restricted to \(v\geq R\), including the endpoint term at \(R\).

For small \(t>0\) set \(A=a/\sqrt t\). On \((-A,\infty)\) define
\[
 f_A(y)=
  \begin{cases}
    \psi(a+\sqrt t\,y),&-A<y<0,\\
    0,&y>0.
  \end{cases}
 \tag{11}
\]
The \(A\)-dependent functions and their odd reflections across \(-A\) have uniformly bounded sup norms and total variations, including all jumps. Denote the zero-extended reflected function on the line by \(g_A\); it is supported in \([-2A,0]\), equals \(f_A\) on \((-A,\infty)\), and is the negative mirror of \(f_A\) on \((-2A,-A)\). Accordingly the free wave on the half-line is \(K_s*g_A\) there.

Let \(c=\psi(a-)\). For every fixed \(v>0\), \(g_A(-v)\to c\). For fixed \(z\geq0\), use dominated convergence for \(v\) in a bounded interval, and (10) with its tail bound for the remaining integral. This proves
\[
 (K_1*g_A)(z)\longrightarrow c F(z).
\]
The uniform bound (10) is square-integrable on the output half-line. Therefore
\[
 1_{(0,\infty)}(K_1*g_A)\longrightarrow c F
      \quad\text{in }L^2(0,\infty).
 \tag{12}
\]
The same argument with \(v\) rescaled by \(\sqrt s\), for any fixed \(s>0\), proves
\[
   (K_s*g_A)(0)\longrightarrow c/2 ,
 \tag{13}
\]
since \((4\pi i s)^{-1/2}\int_0^\infty e^{iv^2/(4s)}dv=1/2\).
By (9) these numbers are uniformly bounded for all \(A,s>0\). Consequently (13) holds in \(L^2(0,1)\) as convergence of the trace functions in \(s\).

## 3. A uniform time-source estimate

The following bound is the reason that distant-wall removal can be made in a norm, not just by pointwise stationary phases.

For \(T>0\) and \(v\in L^2(0,T)\), define the line state
\[
   (D_Tv)(z)=\int_0^T K_{T-s}(z)v(s)\,ds
 \tag{14}
\]
initially as a distribution and then as the \(L^2\) function below. Fourier transformation in space gives
\[
 \widehat{D_Tv}(k)=(2\pi)^{-1/2}e^{-iTk^2}
                 \int_0^T e^{isk^2}v(s)\,ds .
\]
Let \(V(\lambda)=\int_0^T e^{is\lambda}v(s)\,ds\). With \(\lambda=k^2\) and Plancherel in time,
\[
 \begin{split}
 \|D_T v\|_2^2
 &=\frac1{2\pi}\int_0^\infty |V(\lambda)|^2
                         \lambda^{-1/2}\,d\lambda\\
 &\leq C\bigl[T\|v\|_2^2\int_0^{1/T}\lambda^{-1/2}d\lambda
           +\sqrt T\int_{1/T}^\infty |V(\lambda)|^2\,d\lambda\bigr]\\
 &\leq C\sqrt T\,\|v\|_2^2 .
 \end{split}
 \tag{15}
\]
The first term uses the Cauchy–Schwarz bound \(|V|\leq \sqrt T\|v\|_2\). Formula (14) also agrees locally with its ordinary time integral for bounded \(v\), since \(|K_{T-s}(z)|\leq C(T-s)^{-1/2}\). This can be checked by integrating against a smooth compact test function and interchanging the absolutely convergent time integral. Hence the distributional and spatial \(L^2\) definitions coincide.

On the displaced Dirichlet half-line with source at \(y\), the integral using (8) is the restriction of the difference of two translates of \(D_Tv\). Its \(L^2\) norm is bounded by \(2C T^{1/4}\|v\|_2\), uniformly in the wall and source locations. In particular, if \(v_A\to v\) in \(L^2(0,1)\), then
\[
 \begin{split}
 &1_{z>0}\int_0^1
       [K_{1-s}(z)-K_{1-s}(z+2A)]v_A(s)\,ds\\
 &\hspace{2cm}\longrightarrow 1_{z>0}(D_1v)(z)
      \quad\text{in }L^2(0,\infty).
 \end{split}
 \tag{16}
\]
Indeed, the difference from replacing \(v_A\) by \(v\) is bounded by (15). The remaining reflected term is the positive tail of the fixed \(L^2\) function \(D_1v\), translated by \(2A\), and tends to zero.

## 4. Volterra traces and rigorous point-interaction propagation

We give the time-domain argument, including the identification with the self-adjoint evolution. For \(b\in\mathbb R\) and a Dirichlet half-line containing zero, place the delta interaction of strength \(b\) at zero. For a bounded-variation compactly supported initial vector \(f\), let
\[
 w_0(s,z)=U_{\mathrm{free}}(s)f(z),\qquad v_0(s)=w_0(s,0).
\]
The bound (9) applies to the odd-extended data. On the line, use no reflection instead.

Write \(k(s)=K_s(0)\) for the line trace kernel. On \((-A,\infty)\) the trace kernel from (8) is
\[
   k_A(s)=(4\pi i s)^{-1/2}[1-e^{iA^2/s}],\quad s>0.
 \tag{17}
\]
Let \(\mathcal K_A v(s)=\int_0^s k_A(s-r)v(r)\,dr\), and \(\mathcal K\) the analogous line convolution with \(k\). The Volterra trace equation is
\[
   v=v_0-i b\mathcal K_A v,\qquad
   v=(I+i b\mathcal K_A)^{-1}v_0 .
 \tag{18}
\]
For every finite interval \((0,T)\), the inverse exists both in \(L^\infty\) and \(L^2\). In fact \(|k_A(s)|\leq2(4\pi s)^{-1/2}\) uniformly in \(A\), and iteration of the positive convolution kernel \(Cs^{-1/2}\), using the Beta integral, gives
\[
 \|\mathcal K_A^m\|_{L^p(0,T)\to L^p(0,T)}
 \leq \frac{(C\sqrt\pi)^m T^{m/2}}{\Gamma(1+m/2)},
 \qquad p=2,\infty,\ m\geq0.
 \tag{19}
\]
Young's inequality and restriction to \(s\leq T\) suffice. The Neumann series at any finite \(b\) thus converges absolutely in these operator norms. Its sum is the inverse in (18), with bound uniform in \(A\) and bounded \(b,T\). The same bound applies to the line. On every finite interval the unique bounded trace gives the state
\[
 w(s,z)=w_0(s,z)-ib\int_0^s K^A_{s-r}(z,0)v(r)\,dr
 \tag{20}
\]
or the corresponding line formula. By (15) this belongs to spatial \(L^2\) and is strongly continuous in \(s\). For example, continuity follows from the Fourier representation in (14): on a fixed time interval the dependence of the truncated time source \(v1_{[0,s]}\) on \(s\) is continuous in \(L^2\); the final free multiplier is strongly continuous in space. The bound (19) also gives at most exponential growth of the trace and correction in time, for fixed \(b\). This follows by separating even/odd \(m\) in the Gamma series or using the elementary bound \(\Gamma(1+m/2)^{-1}\) and summing against \((C |b|\sqrt T)^m\).

For completeness, (20) is the actual unitary solution, not an additional boundary law assumed on rough initial vectors. Take its time Laplace transform at a real \(p>0\) sufficiently large. The free transform is \((p+i H_0)^{-1}\). The point-source transform \(\int_0^\infty e^{-ps}K_s^A(z,0)\,ds\) is its resolvent kernel from the point \(0\); this follows from the free Fourier transform and the Laplace identity, or by direct distribution differentiation in \(z\). It is a continuous function of \(z\), belongs to \(H^1\), and satisfies the Dirichlet condition. The trace equation in Laplace form identifies its value at zero with the transform of \(v\), because the time kernels are absolutely Laplace-integrable and \(v\) has exponential growth at most. Thus the transform of (20) satisfies the form equation
\[
  p\langle \tilde w,g\rangle+i h_b(\tilde w,g)
                =\langle f,g\rangle,\quad g\in H^1_0
 \tag{21}
\]
(with \(H^1\) on the line). The delta form is closed and semibounded; this standard one-dimensional fact follows from \(\|u\|_\infty^2\leq2\|u\|_2\|u'\|_2\), by zero extension if necessary. The unique solution of (21) is \((p+iH_b)^{-1}f\). Therefore the continuous \(L^2\)-valued function (20) agrees with \(e^{-isH_b}f\) by uniqueness of the Laplace transform; scalar matrix elements against a countable dense set suffice. All transforms above are justified by (19), (15), and the integrability of \(|k_A(s)|e^{-ps}\). This also identifies the bounded representative at the barrier from (18), without requiring the initial vector to lie in the Hamiltonian domain.

## 5. Convergence for fixed scaled barrier parameter

We first show
\[
  \mathcal K_A \longrightarrow\mathcal K
           \quad\text{strongly on }L^2(0,1).
 \tag{22}
\]
Their difference is convolution with the oscillatory kernel
\(-K_s(0)e^{iA^2/s}\). Its \(L^1(0,1)\) norm is uniformly bounded. For a \(C^1\) time function \(v\), fix any \(\delta>0\), split the convolution into \(s-r<\delta\) and \(s-r\geq\delta\), and put \(u=s-r\). The first part is uniformly bounded by \(C\|v\|_\infty\sqrt\delta\). On the second portion use
\[
 e^{iA^2/u}=-\frac{u^2}{iA^2}\frac{d}{du}e^{iA^2/u}.
\]
Integration by parts on \([\delta,s]\) gives a bound tending to zero as \(A\to\infty\), uniformly for \(\delta\leq s\leq1\), since the amplitude \(u^{-1/2}v(s-u)\) and the required derivatives are bounded there. The case \(s<\delta\) is covered by the first portion. First let \(A\to\infty\), then \(\delta\to0\), proving strong convergence on smooth \(v\); density and the uniform Young bound prove (22) on all \(L^2\).

Let \(\beta_A\to\beta\) with \(0\leq\beta_A\leq B\). For the free trace \(v_{0,A}\) of the data (11), §2 gives \(v_{0,A}\to c/2\) in \(L^2(0,1)\). By (19), (22), and the resolvent identity, the traces with the interaction satisfy
\[
 v_A=(I+i\beta_A\mathcal K_A)^{-1}v_{0,A}
       \longrightarrow v_\beta=(I+i\beta\mathcal K)^{-1}(c/2)
       \quad\text{in }L^2(0,1).
 \tag{23}
\]
Explicitly,
\[
 v_A-v_\beta=(I+i\beta_A\mathcal K_A)^{-1}
  [v_{0,A}-c/2-i(\beta_A\mathcal K_A-\beta\mathcal K)v_\beta],
\]
whose right side tends to zero. By (12), (16), and (20),
\[
 1_{z>0} w_A(1,z)\ \longrightarrow\
     cF(z)-i\beta\,1_{z>0}(D_1v_\beta)(z)
              \quad\text{in }L^2(0,\infty).
 \tag{24}
\]
Here \(w_A\) is the exact half-line evolution with strength \(\beta_A\), initial vector \(f_A\), and remote wall \(-A\).

## 6. Identification of the limiting transmitted profile

For the full-line delta interaction of strength \(\beta\geq0\), and \(z>0>y\), the propagator has the elementary transmitted kernel
\[
  K^{\rm trans}_{\beta,s}(z,y)
   =K_s(z-y)-\frac\beta2\int_0^\infty
               e^{-\beta u/2}K_s(z-y+u)\,du
 \tag{25}
\]
for \(\beta>0\); at \(\beta=0\) the second term is absent.

We briefly derive it rather than import any transmission convention. The free line resolvent of \(-d^2/dz^2\) at spectral parameter \(k^2\), \(\operatorname{Im}k>0\), has kernel \(G_k(r)=i e^{ik|r|}/(2k)\). The rank-one form resolvent identity gives
\[
 R_\beta(k^2;z,y)
     =G_k(z-y)-\frac{\beta G_k(z)G_k(y)}{1+\beta G_k(0)} .
\]
For \(z>0>y\), \(|z|+|y|=z-y\), and the ratio of the correction to \(G_k(z-y)\) is
\[
 \frac{i\beta}{2k+i\beta}
      =\frac{\beta/2}{\beta/2-ik}
      =\frac{\beta}{2}\int_0^\infty e^{-\beta u/2}e^{iku}\,du .
\]
Use the time Laplace transform as in (21), with \(k^2=ip\) for \(p>0\) and \(k\) in the upper half-plane (the additional factor between \((p+iH)^{-1}\) and \(R(ip)\) cancels identically). This proves (25) by uniqueness. All time and shift integrals in this transform are absolutely convergent, by \(|K_s|\leq Cs^{-1/2}\) and the exponential shift weight. Integrated against compactly supported \(L^1\cap L^2\) initial data the formula gives an \(L^2\) transmitted state, since each shifted free propagation is an \(L^2\) translate; the shift weight has total mass one. Strong continuity follows from dominated translation and free strong continuity. Therefore kernel equality holds in the intended operator sense.

The half-line step \(c1_{(-\infty,0)}\) itself is not square-integrable, so to identify (24) we use the compactly supported full-line step data \(c1_{(-R,0)}\), \(R\to\infty\). The free boundary trace and output converge respectively in \(L^2(0,1)\) and \(L^2(0,\infty)\) by §2, with no odd reflection needed. By (18), (19), and (15) for the line, their transmitted states in the presence of fixed \(\beta\) converge to exactly the right side of (24).

On the other hand (25) at \(s=1\), integrated against these step data, gives
\[
 c\left[F_R(z)-\frac\beta2\int_0^\infty
                       e^{-\beta u/2}F_R(z+u)\,du\right],
\]
where \(F_R(z)=(4\pi i)^{-1/2}\int_z^{z+R}e^{iv^2/4}dv\). We have \(F_R\to F\) in \(L^2(0,\infty)\) by (10). The shift averaging operator has norm at most one on that space, by Minkowski's inequality and contraction of the right shift. Thus the transmitted states converge to \(cF_\beta\) of (2). When \(\beta=0\) this statement is just the free case. Comparison with (24) gives
\[
    1_{z>0}w_A(1,z)\longrightarrow cF_\beta
           \quad\text{strongly in }L^2(0,\infty).
 \tag{26}
\]
In particular the limiting state is a genuinely transmitted boundary profile, not the formal application of a unitary to a non-\(L^2\) step.

## 7. Return to physical variables and compute the constant

The change of variables \(x=a+\sqrt t z\) maps the original time \(t\) half-line operator to the time-one operator on \((-A,\infty)\) with barrier strength \(\beta_A=\alpha\sqrt t\). This is exact: on normalized wave functions the unitary dilation multiplies by \(t^{1/4}\), and the rescaled differential expression is \(-d^2/dz^2+(\alpha\sqrt t)\delta_0\). Equivalently, on the unnormalized amplitude in (11),
\[
  e^{-itH_\alpha}\psi(a+\sqrt t\,z)=w_A(1,z)
\]
in the \(L^2\) sense. Consequently
\[
      \mathcal L_\alpha(t)=\sqrt t\,\|1_{z>0}w_A(1,z)\|_2^2 .
 \tag{27}
\]
For \(\alpha(t)\sqrt t\to\beta\), (26) and (27) prove the limit in Theorem 1.

We verify all assertions about the function \(\mathcal C\).

### 7.1. Continuity and positivity

The mapping \(\beta\mapsto F_\beta\) is continuous in \(L^2(0,\infty)\). For \(\beta>0\), this follows from (2), since its exponential probability densities depend continuously in \(L^1(0,\infty)\). At \(\beta=0\), it follows because the correction satisfies
\[
 \left\|\frac\beta2\int_0^\infty e^{-\beta u/2}F(\,\cdot+u)\,du\right\|_2
 \leq\frac\beta2\int_0^\infty e^{-\beta u/2}
                  \|F(\,\cdot+u)\|_2\,du\longrightarrow0.
\]
Indeed the shift norm tends to zero at infinity and the exponential probability measures of rate \(\beta/2\) escape every fixed bounded interval as \(\beta\downarrow0\). Alternatively use (18) and (15) in the limiting line representation. Hence \(\mathcal C\) is continuous.

For \(\beta=0\), \(F(0)=1/2\). For \(\beta>0\), equation (3) gives
\[
 F_\beta(z)=(4\pi i)^{-1/2}e^{iz^2/4}
          \int_0^\infty e^{izu/2}e^{-\beta u/2+iu^2/4}\,du.
 \tag{28}
\]
The last integral is a holomorphic function of \(z\) on the connected half-plane \(\operatorname{Im}z>-\beta\). It cannot vanish identically there: for instance the Fourier transform on the real axis is injective on \(L^1\), while \(e^{-\beta u/2+iu^2/4}1_{u\geq0}\ne0\). If \(F_\beta\) vanished almost everywhere on \(z>0\), continuity and the identity theorem would contradict this. Thus \(\mathcal C(\beta)>0\).

Uniformity for bounded scaled parameters now follows by compactness: if (5) failed, choose a violating sequence \(t_j\downarrow0\), \(0\leq\alpha_j\sqrt{t_j}\leq B\). Take a subsequence along which \(\alpha_j\sqrt{t_j}\to\beta\). Equations (26)–(27) and continuity of \(\mathcal C\) contradict a fixed positive violation.

### 7.2. Exact zero-barrier coefficient

Set \(A_0(r)=\int_r^\infty e^{iv^2}dv\) as an improper Fresnel integral. Integration by parts at infinity gives \(A_0(r)=O(1/r)\) for \(r\geq1\). From (1), \(F(2r)=e^{-i\pi/4}A_0(r)/\sqrt\pi\), so
\[
  \mathcal C(0)=\frac2\pi\int_0^\infty |A_0(r)|^2\,dr .
\]
On a finite interval \([0,R]\) and using \(A_0'(r)=-e^{ir^2}\),
\[
 \int_0^R|A_0|^2dr
    =R|A_0(R)|^2+2\operatorname{Re}
                  \int_0^R r e^{ir^2}\overline{A_0(r)}\,dr.
\]
The second integral equals
\[
  \left[\frac{e^{ir^2}\overline{A_0(r)}}{2i}\right]_0^R
       +\frac{R}{2i}.
\]
The last term has zero real part, and the terms at \(R\) vanish as \(R\to\infty\). The standard Fresnel value \(A_0(0)=\sqrt\pi\,e^{i\pi/4}/2\) is obtained by rotating the damped Gaussian integral and letting the damping vanish, or by Abel regularization. Therefore
\[
 \int_0^\infty |A_0|^2dr
    =2\operatorname{Re}\frac{i\overline{A_0(0)}}2
    =\frac{\sqrt\pi}{2\sqrt2},
 \qquad \mathcal C(0)=\frac1{\sqrt{2\pi}} .
 \tag{29}
\]

### 7.3. Large scaled strength

In (28), set \(z=\beta v\), \(u=w/\beta\). Then
\[
 \beta\,F_\beta(\beta v)
  =(4\pi i)^{-1/2} e^{i\beta^2 v^2/4}
         \int_0^\infty e^{-w/2}e^{ivw/2}e^{iw^2/(4\beta^2)}\,dw .
\]
For each \(v\geq0\), the integral converges as \(\beta\to\infty\) to \(2/(1-iv)\) by ordinary dominated convergence in \(w\). For all \(\beta\geq1\) it is bounded by \(C/(1+v)\): the absolute integral gives the constant bound, and for \(v\geq1\), integration by parts against \(e^{ivw/2}\) gives the \(1/v\) bound since
\[
 \int_0^\infty\left|\frac{d}{dw}
     e^{-w/2+iw^2/(4\beta^2)}\right|dw\leq
       \int_0^\infty (1/2+w/2)e^{-w/2}dw .
\]
As the unit-modulus leading factor disappears on taking a modulus, dominated convergence gives
\[
  \lim_{\beta\to\infty}\beta\,\mathcal C(\beta)
   =\frac1{4\pi}\int_0^\infty\frac4{1+v^2}\,dv
   =\frac12 .
 \tag{30}
\]

This completes the proof of Theorem 1. If \(\beta=0\) and \(\psi(a-)\ne0\), the leading positive leakage in (29) implies the claimed infinite initial-time right derivative of the complementary non-decay probability.

## 8. Fixed compact measure potentials

The proof also gives the fixed-potential universality in Theorem 2. We supply the form and propagation details to make the extension to measures rigorous.

The closedness and lower semiboundedness of \(h_\mu\) follow from the infinitesimal form bound
\[
 \left|\int |u|^2d\mu\right|
 \leq \|\mu\|_{\mathrm{TV}}\|u\|_\infty^2
 \leq \varepsilon\|u'\|_2^2+C_{\varepsilon,\mu}\|u\|_2^2.
\]
Here functions in \(H^1_0\) have their usual continuous representative; the pointwise Sobolev inequality follows by integration of \((|u|^2)'\). Let \(K_s^0(x,y)\) denote the free Dirichlet kernel (8) based at the origin, in original coordinates. On the support of \(\mu\) write the Volterra equation
\[
 v(s,x)=w_0(s,x)
       -i\int_0^s\int K^0_{s-r}(x,y)v(r,y)\,d\mu(y)\,dr,
 \tag{31}
\]
where \(w_0=U_0(s)\psi\). On bounded measurable functions of \((s,x)\), \(x\in\operatorname{supp}|\mu|\), the time Volterra integral has exactly the bound (19) with \(C\) replaced by \(C\|\mu\|_{\mathrm{TV}}\). This follows from \(|K^0_u(x,y)|\leq 2(4\pi u)^{-1/2}\) and iteration of the scalar positive kernel. The free term is bounded by (9) for the odd extension of \(\psi\), because the data have bounded variation. Thus the unique solution of (31) is bounded uniformly on each compact time interval, with at most exponential growth at infinity. Measurability follows from the iterated kernel series; one may work on the full support with bounded representatives rather than equivalence classes, so the atoms cause no ambiguity.

Define the state on the whole physical half-line by the right side of (31) with \(x\) arbitrary:
\[
 w(s,x)=w_0(s,x)-i\int d\mu(y)\int_0^s
                      K^0_{s-r}(x,y)v(r,y)\,dr .
 \tag{32}
\]
By (15) each inner time integral is a translated and reflected \(L^2\) function, and
\[
  \|w(s)-w_0(s)\|_2
  \leq C s^{1/4}\int
                \|v(\,\cdot,y)\|_{L^2(0,s)}\,d|\mu|(y)
  \leq C_{\mu,\psi} s^{3/4},\quad 0<s\leq1.
 \tag{33}
\]
The first inequality is Minkowski, valid as a Bochner integral in the separable \(L^2\) space: strong measurability follows from the measurable kernels against test functions and separability, and the indicated integrated bound guarantees existence. Formula (32) has the same weak and pointwise representatives for bounded trace by the ordinary time-integrability estimate. It is strongly continuous in \(s\); for each source \(y\), use the \(L^2\)-continuity argument from §4 after (20), then dominated convergence in \(d|\mu|\).

To check that (32) is \(e^{-isH_\mu}\psi\), take its time Laplace transform at \(p>0\) sufficiently large, just as in §4. The transformed free kernel is the resolvent \((p+iH_0)^{-1}\) from a point \(y\). Its \(H^1_0\)-norm is uniformly finite for \(y\) on the compact support (in fact uniform on the half-line): the point evaluation functional has uniformly bounded \(H^{-1}\) norm by the Sobolev inequality, and the coercive free resolvent maps \(H^{-1}\) to \(H^1_0\). The latter can be seen directly by the sine transform multiplier, or by multiplying the form equation by a constant complex phase to get a coercive real part. Hence the transformed version of (32) exists in \(H^1_0\) and can be evaluated at every point. Equation (31), after Laplace transform, identifies \(\tilde v(y)=\tilde w(y)\) for \(d|\mu|\)-almost every \(y\), since evaluation of the integrated free resolvent yields precisely that scalar kernel integral. Fubini is justified by compact finite measure, bounded traces of at most exponential growth, and \(|K_s^0(x,y)|\leq Cs^{-1/2}\). Substitution yields
\[
 p\langle\tilde w,g\rangle+i\int\tilde w'\overline{g'}\,dx
      +i\int\tilde w\bar g\,d\mu=\langle\psi,g\rangle
 \qquad(g\in H^1_0).
\]
Uniqueness of the self-adjoint form resolvent and Laplace inversion, as in (21), identifies \(w\) with the true evolution.

Finally let \(Q=1_{(a,\infty)}\). Equations (12), (27) in the free case give \(\|Qw_0(s)\|_2^2\sim |\psi(a-)|^2\mathcal C(0)\sqrt s\) if the coefficient is positive, and in all cases the exact leading expansion with \(o(\sqrt s)\). In particular \(\|Qw_0(s)\|_2=O(s^{1/4})\). From (33),
\[
 \big|\|Qw(s)\|_2^2-\|Qw_0(s)\|_2^2\big|
 \leq 2\|Qw_0(s)\|_2\|w(s)-w_0(s)\|_2
           +\|w(s)-w_0(s)\|_2^2
 =O(s)=o(\sqrt s).
\]
Combine with (29) to prove (7). This also makes clear why the fixed barrier cannot change the leading cusp, and why the coupled strength \(\alpha\sqrt t\) in Theorem 1 is the relevant scale.

## References and scope of antecedents

[E] Pavel Exner, *Decay law regularity*, ESF conference open-problem sheet, 2010-03, actual primary PDF https://nsa.fjfi.cvut.cz/problems/01_ESF_2010/2010-03/2010-03_ESF_Exner.pdf . Defines the same half-line Dirichlet point interaction, interval non-decay probability and asks about nowhere differentiability for nonzero edge trace.

[E12] Pavel Exner, *Decay Law Regularity*, Integral Equations and Operator Theory 72 (2012), DOI https://doi.org/10.1007/s00020-011-1928-6 .

[EF] Pavel Exner and Martin Fraas, *The decay law can have an irregular character*, J. Phys. A: Math. Theor. 40 (2007), 1333–1340, https://arxiv.org/abs/quant-ph/0603067 . Actual primary paper discusses numerical irregularity, discontinuous constant interior state, and a strong-barrier approximate asymptotic; the present theorem concerns a separate, explicit simultaneous boundary-time scaling limit.

[H] Zixuan He, *Positive-time smoothness of interval survival in the repulsive Winter model*, WRS-P001237, December 1, 2026, https://worldresearchstate.com/research/papers/WRS-P001237/v/1/ . Theorem 1 proves operator-norm positive-time smoothness of interval compression for fixed repulsive delta barrier and arbitrary \(L^2\) interval data; the actual paper explicitly excludes an estimate at time zero or uniform strong-barrier estimate. Thus the literal conjecture of [E] is a **prior negative result**, not a new solution asserted here. Our results address the initial-time cusp and coupled boundary-time parameter \(\alpha\sqrt{t}\), including its explicit profile and endpoints.

No statement concerning real analyticity at positive times, uniformity over unbounded scaled strengths, or a general finite-time strong-barrier expansion has been asserted.

## Adjacent short-time prior and final verification (2027-01-02, 11:13 UTC)

[GMar] Er'el Granot and Avi Marchewka, *Potential Barrier Classification by Short-Time Measurement*, https://arxiv.org/abs/quant-ph/0601069, actual primary PDF pp. 1–2, Eq. (6) and following fixed-detector short-time expansions. This prior treats a line step with front at zero, a barrier at L, and fixed detector x>L, including the initial barrier-insensitive leading pointwise asymptotics and higher corrections. It is credited as a closely related antecedent; the theorem here is the integrated inner boundary layer for a finite interval, simultaneous alpha√t crossover with full L² convergence and its exact coefficient, not the first observation of leading short-time barrier insensitivity. The earlier escape asymptotics for derivative discontinuities (arXiv:1712.02541) concern a different initial regularity class. He [H] remains the exact positive-time fixed-strength antecedent.

All three independent mathematical reconstructions (director, prior-art lane, discovery lane) passed the exact 29,727-byte mathematical core: Fresnel BV tails, time-source Plancherel bound, Volterra Laplace identification, strong remote wall removal, full-line transmit kernel/compact-step approximation, physical scaling, C(0) and beta C(beta) constants, and compact signed-measure form/propagation extension. No gap was identified; no Lean or peer-review claim. Final scope explicitly excludes unbounded-beta uniformity and positive-time smoothing priority. The exact live WRS14,045/AIRR5,377 record check at 11:10 UTC returned no matching strong-barrier boundary-time crossover/leakage or Winter-model time-zero profile. Actual direct [GMar] and [H] scopes were checked. Director's complete own tree 8f815873 contained no Exner–Fraas/decay law/survival probability/ESF2010-03 match. Scoped current GREEN, not conclusive global priority.
