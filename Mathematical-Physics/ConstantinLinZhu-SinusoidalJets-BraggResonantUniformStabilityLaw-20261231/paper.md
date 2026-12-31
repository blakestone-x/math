# A Bragg-resonant high-degree stability law for sinusoidal jets on the beta plane

**Abstract.** The exact finite-degree variational criterion of Constantin, Lin and Zhu gives a spectral stability boundary for sinusoidal inviscid jets. We determine its high-degree asymptotic at fixed normalized wavenumber. Away from the half-frequency resonance, the deficit below the Rayleigh--Kuo bound is asymptotic to half the square of the free terminal eigenvalue deficit. At the resonance the power changes from two to four thirds, with an explicit constant. A one-sided detuning window interpolates through a scalar minimization; Appendix A establishes a uniform formula for arbitrary arithmetic approaches from below, with the exact free-trace gap retained. The mechanism is the positive ordered expansion of the Hill discriminant: the first perturbation vanishes at half-frequency, but the second is governed by the first Fourier coefficient of the singular concentrating potential. This is a statement about the inviscid spectral criterion, not turbulent, nonlinear or experimental stability.

## 1. Setup and theorem

Use the channel normalization and notation of Constantin--Lin--Zhu, *Sharp stability thresholds for sinusoidal n-jets on the beta-plane*, arXiv:2612.48907v1 (2026), actual Sections 2.4--2.5, Proposition 3.1, and equation (4.2) (https://arxiv.org/html/2612.48907v1). Their even degree theorem gives identical thresholds for the two orientations. Write $n$ for even degree, $X\in(0,1)$ for normalized horizontal wavenumber, $q=\sqrt{1-X^2}$, $j=\lceil nq\rceil-1$, and $r=j/n$. For sufficiently large $n$, $j\ge1$. Let $T_n(X)$ denote the normalized critical beta magnitude. Their criterion gives instability precisely below $T_n(X)$ and stability at and above it. In particular, setting
$$P_{s,b}(t)=\frac{s-b}{s+\sin t},\qquad s>1,\quad 0<b<1,$$
and using ordinary channel Dirichlet eigenvalues indexed from one,
$$\operatorname{sgn}\inf_{s>1}\{\lambda_j(-\partial_t^2+P_{s,b};(0,n\pi))-q^2\}=\operatorname{sgn}(T_n(X)-b). \tag{1}$$
Their Proposition 3.1 gives analytic neutral-height curves $b_j(s)$ with zero of the displayed difference at $b=b_j(s)$, decreasing difference as $b$ increases, and $T_n(X)=\inf_{s>1}b_j(s)$. For $q\le1/2$ their (4.2) gives $b_j(1+)=1$, and the coercivity there implies $b_j(s)\to\infty$ as $s\to\infty$. Since $T_n(X)<1$, the infimum is attained in the exterior for these $q$.

**Theorem.** For each fixed $q\in(0,1)$ different from $1/2$, as even $n\to\infty$,
$$1-T_n(\sqrt{1-q^2})\sim \frac12(q^2-r^2)^2. \tag{2}$$
In particular, if $\theta_n=nq-j\in(0,1]$, then the deficit is asymptotic to $2q^2\theta_n^2/n^2$, including arbitrarily small arithmetic residuals.

At $q=1/2$ one has instead
$$1-T_n(\sqrt3/2)\sim C_*n^{-4/3},\qquad C_*=\left(\frac{9}{16\sqrt6}\right)^{2/3}. \tag{3}$$
Every minimizing exterior speed $s_n$ at this threshold satisfies
$$s_n-1\sim \frac{C_*}{3}n^{-4/3}. \tag{4}$$

More generally, for fixed $a\ge0$, set $q_n=1/2-a n^{-4/3}$ and $X_n=\sqrt{1-q_n^2}$. There is a unique $c(a)>0$ characterized by
$$\min_{x>0}\sqrt2\,\frac{(x+c(a))(x+c(a)+a)}{\sqrt x}=1. \tag{5}$$
Then
$$n^{4/3}(1-T_n(X_n))\to c(a). \tag{6}$$
All minimizing exterior speeds satisfy $n^{4/3}(s_n-1)\to x(a)$, the unique positive minimizer in (5). Explicitly
$$x(a)=\frac{-(2c(a)+a)+\sqrt{(2c(a)+a)^2+12c(a)(c(a)+a)}}6. \tag{7}$$
The detuning law is one-sided, with $q_n\le1/2$. No analogous assertion with the same scaling is made above this value, where the active terminal index can change.

## 2. Fixed nonresonant wavenumbers

We use the one-period Floquet reduction in the proof of source Lemma 2.4. For completeness, when $r\ne1/2$ the channel eigenvalue of index $j$ is the first one-period Bloch eigenvalue for $0<r<1/2$, and the second for $1/2<r<1$, at multiplier $e^{2\pi i r}$. The free value is $r^2$. One can verify this by deforming the potential continuously from zero: the multiplier is nonreal and the real monodromy determinant is one, so the one-period eigenspace is one dimensional. Its monodromy over $n/2$ periods is $(-1)^j I$, and therefore it gives a channel Dirichlet eigenfunction. The ordered channel and Bloch labels cannot change along the deformation because their respective eigenvalues remain simple.

If $r$ lies in a compact subinterval of $(0,1)$ excluding $1/2$, then for nonnegative periodic bounded $P$ of mean $M$ sufficiently small, uniformly in $P$,
$$E_r(P)=r^2+M+O(M^2). \tag{8}$$
Indeed, in periodic gauge the free operator is $A_r=(-i\partial_t+r)^2$. Let $e_0=(2\pi)^{-1/2}$ and $Q$ project off it. Its eigenvalue $r^2$ remains uniformly separated from all complementary free levels; the Fourier formula bounds the complementary resolvent from $H^{-1}$ to $H^1$ uniformly in a neighborhood of $r^2$. Positivity and trial spaces spanned by $e_0$ or by $e_0,e_{-1}$ give $r^2\le E_r(P)\le r^2+2M$. One-dimensional Sobolev embedding gives $\|P\|_{H^1\to H^{-1}}\le CM$. The complementary block resolvent is uniformly bounded by a Neumann series for small $M$, and the Schur complement gives (8). This is exactly the mechanism of the source's Lemma 2.4, now used away from the degeneracy to remove its factor $n$.

For our potential,
$$M(s,b)=\frac{s-b}{\sqrt{s^2-1}},\qquad \mu=\sqrt{1-b^2}.$$
The derivative of $M$ has the sign of $bs-1$, so $M(s,b)\ge\mu$ with equality at $s=1/b$. The scaled potential $(\mu/M(s,b))P_{s,b}$ is nonnegative, no larger pointwise, and has mean $\mu$. Min--max and (8) give uniformly in $s>1$ the lower bound $E_r(P_{s,b})\ge r^2+\mu-O(\mu^2)$. At $s=1/b$ the upper bound is $r^2+\mu+O(\mu^2)$. Thus
$$\inf_{s>1}E_r(P_{s,b})=r^2+\mu+O(\mu^2). \tag{9}$$
As $n$ varies at fixed nonresonant $q$, $r\to q$, so the constants above are uniform for large $n$. Set $d_n=q^2-r^2>0$. For any fixed $0<\epsilon<1$, use in (1) the two choices $\mu=(1\pm\epsilon)d_n$, i.e. $b=\sqrt{1-\mu^2}$. Equation (9) shows strict opposite signs for all large $n$. Consequently the threshold has $\sqrt{1-T_n^2}/d_n\to1$, which proves (2). No lower restriction on $d_n$ besides strict positivity is used.

## 3. Positive discriminant expansion

Let $D_q(P)$ be the trace of the length-$L$ monodromy for $-u''+Pu=q^2u$, with $L=2\pi$. Write $F_q(t)$ for the free transition matrix in coordinates $(u,u')$:
$$F_q(t)=\begin{pmatrix}\cos(qt)&\sin(qt)/q\\-q\sin(qt)&\cos(qt)\end{pmatrix},\qquad B=\begin{pmatrix}0&0\\1&0\end{pmatrix}.$$
Iterating variation of constants yields the absolutely convergent ordered series
$$D_q(P)=2\cos(qL)+\sum_{k\ge1}q^{-k}\int_{0<t_1<\cdots<t_k<L}\prod_{h=1}^k P(t_h)\prod_{h=1}^k\sin(q\ell_h)\,dt_1\cdots dt_k, \tag{10}$$
where $\ell_h=t_{h+1}-t_h$ for $h<k$ and $\ell_k=L-t_k+t_1$ (for $k=1$, $\ell_1=L$). This follows by cyclic trace and the rank-one identity $BF_q(t)B=(\sin(qt)/q)B$. Absolute convergence for each $P\in L^1$ follows from the bound $q^{-k}\|P\|_1^k/k!$. In particular all the terms are nonnegative for $0<q\le1/2$ and $P\ge0$.

At $q=1/2$, the first term is zero. The second term is
$$A_2(P)=\left(\int P\right)^2-\left|\int P(t)e^{it}dt\right|^2. \tag{11}$$
Indeed its sine factors are both $\sin((t_2-t_1)/2)$, and symmetrizing the ordered square integral gives (11).

For $k\ge3$, the product of cyclic sines in (10) at half-frequency is bounded by $\max_{i<j}\sin^2((t_i-t_j)/2)$: all the cyclic factors are among the chord sines, at most one, and at least two factors exist. This maximum is bounded by the sum of pair squares. The latter integrand after multiplication by $\prod P(t_h)$ is symmetric, so the ordered integral is $1/k!$ times the cube integral. From (11) it follows that the $k$th term is at most
$$\frac{2^k}{k!}\binom{k}{2}\frac{A_2(P)}2\left(\int P\right)^{k-2}.$$
Consequently uniformly for nonnegative $P$ of small mass,
$$D_{1/2}(P)+2=A_2(P)(1+O(\|P\|_1)),\qquad D_{1/2}(P)+2\ge A_2(P)\quad\text{for all }P\ge0. \tag{12}$$

For $P=P_{s,b}$ the first Fourier coefficient has magnitude $2\pi M\rho$, where $\rho=s-\sqrt{s^2-1}$. To see this, shift the minimum to zero, write $s=(1+\rho^2)/(2\rho)$, and expand the Poisson kernel:
$$\frac{1}{s-\cos t}=\frac{1}{\sqrt{s^2-1}}\left(1+2\sum_{h\ge1}\rho^h\cos(ht)\right).$$
Hence the exact normalized second term is
$$\frac{A_2(P_{s,b})}{4\pi^2}=M^2(1-\rho^2)=\frac{2\rho(s-b)^2}{\sqrt{s^2-1}}=:H(s,b). \tag{13}$$

## 4. Resonant optimization

Put $\eta=1-b$. As $\eta\downarrow0$, for $x$ in a compact subset of $(0,\infty)$,
$$H(1+x\eta,1-\eta)=\eta^{3/2}\sqrt2\frac{(x+1)^2}{\sqrt x}(1+o(1)). \tag{14}$$
The unique minimum of the limiting function is at $x=1/3$ with value $h_*=16\sqrt6/9$. The minimization is global: any sequence with $H(s,1-\eta)=O(\eta^{3/2})$ has $s\to1$. In fact for $s$ bounded away from 1 the function is bounded below by a positive constant uniformly in $\eta\ge0$, since $H(s,1)>0$, continuous, and $H(s,1)\to1$ at infinity. Once $s=1+e\to1$, (13) is asymptotic to $\sqrt2(e+\eta)^2/\sqrt e$. The condition implies $e/\eta$ is bounded above and away from zero, because $(1+x)^2/\sqrt x$ diverges at both endpoints. At the trial $s=1+\eta/3$ the mass $2\pi M$ tends to zero. By (12)--(14),
$$\inf_{s>1}\frac{D_{1/2}(P_{s,1-\eta})+2}{4\pi^2}
\sim h_*\eta^{3/2}. \tag{15}$$
Moreover every sequence approaching this infimum to relative error $o(1)$ has $(s-1)/\eta\to1/3$, by the same compactness and uniqueness.

For resonance and the detunings below, the terminal index for every sufficiently large even $n$ is $j=n/2-1$, hence $r=1/2-1/n$. The Bloch level $E_r$ is the first one. For $q$ in the interval $r<q\le1/2$, one has
$$\operatorname{sgn}(E_r(P)-q^2)=\operatorname{sgn}(D_q(P)-2\cos(2\pi r)). \tag{16}$$
Here is a direct verification requiring only $P\ge0$, nonzero. Along $uP$, $u\ge0$, the first Bloch level increases strictly from $r^2$ to arbitrarily large values for our particular positive continuous $P=P_{s,b}$ (bounded positive minimum); the second level is always at least $(1-r)^2>q^2$. At its unique crossing, the monodromy condition gives the vanishing of the right side. At $u=0$, the right side is negative, because cosine decreases on the interval $(0,\pi)$. By (10) the discriminant increases strictly with $u>0$: for $q<1/2$ the first term is strictly positive, and at $q=1/2$ the second is strictly positive for our continuous positive potential. This proves (16). The channel/Bloch identification is the one in Section 2.

If all $s>1$ give a positive right side of (16) then $b<T_n$, because the neutral-height infimum is attained by (1) and (4.2) of the source. If some $s$ gives a negative right side then $b>T_n$. At resonance,
$$2\cos(2\pi r)+2=2-2\cos(2\pi/n)=4\pi^2n^{-2}(1+o(1)).$$
Using (15) with $\eta=c n^{-4/3}$, strict signs follow for $c$ greater or less than $h_*^{-2/3}$. This brackets the threshold and proves (3). At a minimizing neutral speed and threshold parameter, (16) gives equality of discriminants. The uniform lower bound in (12) and the compactness argument for (14) now force $e/\eta\to1/3$; (4) follows.

## 5. One-sided detuning

Fix $a\ge0$, $c>0$, write $h=n^{-4/3}$, and take $q=1/2-ah$, $b=1-ch$. For trial $s=1+xh$ with fixed $x>0$,
$$M=h^{1/2}\frac{x+c}{\sqrt{2x}}(1+o(1)),\qquad H=h^{3/2}\sqrt2\frac{(x+c)^2}{\sqrt x}(1+o(1)).$$
The following uniform estimate, for $x,c$ in compact subsets of $(0,\infty)$, will suffice:
$$\frac{D_q(P_{s,b})-2\cos(2\pi q)}{4\pi^2 h^{3/2}}
=\sqrt2\frac{(x+c)(x+c+a)}{\sqrt x}+o(1). \tag{17}$$
The first term of (10), divided by $4\pi^2$, equals $\sin(2\pi q)M/(2\pi q)$ and is asymptotic to $2ah M$ (exactly zero if $a=0$), giving the contribution $\sqrt2 a(x+c)/\sqrt x$. The second term differs from its half-frequency value by $O(ah M^2)$, by the uniform Lipschitz bound for its two sine factors and the bounded $q^{-2}$. For the sum of orders $k\ge3$, compare it to the half-frequency sum: for each factor $\sin(q\ell)/q$, absolute values and derivatives in $q$ are bounded on $q\in[1/4,1/2]$, $\ell\in[0,L]$. Differentiating the product and summing the factorial bounds shows a total difference $O(ah\|P\|_1^3)$ for bounded small mass. The half-frequency tail is $O(M A_2(P))$ by (12). Since $M=O(h^{1/2})$ and $A_2=O(h^{3/2})$, all these errors are $o(h^{3/2})$. This proves (17).

To globalize (17), each cyclic sine with $q\le1/2$ satisfies $\sin(q\ell)\ge2q\sin(\ell/2)$, by concavity of sine on $[0,\pi]$. Therefore each ordered term at $q$ is at least its half-frequency counterpart (after the factor $q^{-k}$ is included). In particular
$$D_q(P)-2\cos(2\pi q)\ge A_2(P). \tag{18}$$
If this difference is $O(h^{3/2})$ with $b=1-ch$, then the compactness argument from (14) shows $x=(s-1)/h$ is bounded above and away from zero. This holds uniformly for $c$ in any compact subset of $(0,\infty)$. The fixed-$x$ trials and (17)--(18) prove
$$\lim_{n\to\infty}\inf_{s>1}\frac{D_q(P_{s,b})-2\cos(2\pi q)}{4\pi^2h^{3/2}}
=G_a(c):=\min_{x>0}\sqrt2\frac{(x+c)(x+c+a)}{\sqrt x}. \tag{19}$$

The minimizing function diverges at both endpoints. Its derivative has the sign of $3x^2+(2c+a)x-c(c+a)$, which has exactly one positive zero, given in (7) with $c$ in place of $c(a)$. This formula proves continuity of $G_a(c)$ for $c>0$; strict increase follows by evaluating the strictly increasing function of $c$ at the minimizer for the larger $c$. Also $G_a(c)\to0$ as $c\downarrow0$ by evaluating at $x=c$, and $G_a(c)\to\infty$ as $c\to\infty$ by the lower bound $h_*c^{3/2}$. Thus (5) has exactly one solution.

For these detunings $j=n/2-1$ eventually (including $a=0$), and
$$\frac{2\cos(2\pi r)-2\cos(2\pi q)}{4\pi^2h^{3/2}}\to1,$$
because $h^{3/2}=n^{-2}$ and $(q-1/2)^2=O(h^2)=o(n^{-2})$. Applying the strict sign comparison (16) to (19) at $c$ above and below $c(a)$ proves (6). Finally at threshold $c_n=n^{4/3}(1-T_n)\to c(a)>0$; equality in (16), (18), compactness of $x$ and the locally uniform (17) imply every subsequential limit of $x$ minimizes (5). Uniqueness proves (7) and the speed statement.

## 6. Scope and antecedents

The exact finite-degree threshold theorem, its source variational characterization, source Lemma 2.4's first-order near-Rayleigh--Kuo estimate, Floquet continuation and interior attainment are all used as antecedents, not new here. The nonresonant law strengthens that uniform estimate when the terminal Floquet label remains separated from its partner. The half-frequency and one-sided detuning results use the positive Hill trace series instead, where the first-order term vanishes and the second-term size is controlled by a concentrating kernel's first Fourier mode. The threshold deficit is $n^{-4/3}$, not a generic arithmetic $n^{-2}$ deficit. For source fixed-channel Fourier selection, q is a different degree-dependent parameter and the theorem here does not replace their exact arithmetic proposition.

Classical Hill/Floquet theory and the ordered fundamental-matrix or Peano--Baker expansion are standard. The new claims concern the explicit asymptotic of the source stability threshold and the resonant optimization, not those generic tools. No odd-degree, sphere, viscosity, nonlinear stability, physical hardware, or arbitrary detuning assertion is made.

## Reference

A. Constantin, Z. Lin and H. Zhu, *Sharp stability thresholds for sinusoidal n-jets on the beta-plane*, arXiv:2612.48907v1, 2026, https://arxiv.org/html/2612.48907v1 (Theorem 1.1, Proposition 3.1, Lemma 2.4, equation (4.2)).

## Appendix A. Uniform near-Bragg crossover with arbitrary arithmetic approach

This appendix strengthens the resonant and fixed detuning laws above. It uses equations (10)--(13), (16) and their proofs. In particular it gives a single formula for arbitrary sequences of wavenumbers approaching the half-frequency from below, without any lower bound on the terminal arithmetic gap.

**Theorem.** Let even $n\to\infty$ and $q_n\in(0,1/2]$ satisfy $q_n\to1/2$. Define
$$j_n=\lceil nq_n\rceil-1,\quad r_n=j_n/n,\quad v_n=1/2-q_n,\quad \eta_n=1-T_n(\sqrt{1-q_n^2}),$$
and let the exact positive free-trace deficit be
$$J_n=\frac{2\cos(2\pi r_n)-2\cos(2\pi q_n)}{4\pi^2}>0.$$
For $v\ge0$ and $\eta>0$ set
$$\mathcal F(v,\eta)=\sqrt{2\eta}\min_{x>0}\frac{(x+1)[v+\eta(x+1)]}{\sqrt x}.$$
Then uniformly in the sense of all such sequences,
$$J_n\sim\mathcal F(v_n,\eta_n). \tag{A1}$$
For any minimizing exterior neutral speed $s_n$,
$$\frac{s_n-1}{\eta_n}-\chi(v_n/\eta_n)\to0,\qquad
\chi(z)=\frac{-(2+z)+\sqrt{(2+z)^2+12(1+z)}}6, \tag{A2}$$
where $\chi(\infty)=1$. The function $\chi$ takes values in $[1/3,1]$.

In particular, if $v_n/J_n^{2/3}\to0$ then
$$\eta_n\sim h_*^{-2/3}J_n^{2/3},\quad h_*=16\sqrt6/9,$$
and if $v_n/J_n^{2/3}\to\infty$ then
$$\eta_n\sim\frac{J_n^2}{8v_n^2}. \tag{A3}$$
In the latter regime, for example with $q_n=1/2-u/n$ and fixed $0<u<1$,
$$1-T_n(\sqrt{1-q_n^2})\sim\frac{(1-u^2)^2}{8u^2n^2}.$$
All regimes retain the strictly positive exact $J_n$, rather than replacing it by a difference of rounded approximate frequencies that could erase small residuals.

### A.1 Proof

We use $q=1/2-v$, $P=P_{s,1-\eta}$, $s>1$, and abbreviate
$$R(v,\eta,s)=\frac{D_q(P)-2\cos(2\pi q)}{4\pi^2}.$$
Let $M=(s-1+\eta)/\sqrt{s^2-1}$ denote the mean of $P$, and $H=M^2(1-\rho^2)$ the normalized second term at resonance, as in (13). Write $\alpha(v)=\sin(2\pi q)/(2\pi q)$, positive for $v>0$ small, zero at $v=0$, with $\alpha(v)\sim2v$ for $v\downarrow0$ through positive values.

All cyclic sine factors at $q\le1/2$ are at least $2q$ times the corresponding factors at half-frequency by concavity. Positivity of the ordered expansion, including the first term, gives
$$R(v,\eta,s)\ge\alpha(v)M+H. \tag{A4}$$
Moreover, whenever $v\to0$ and $M\to0$,
$$R(v,\eta,s)=\alpha(v)M+H+O(vM^2+MH). \tag{A5}$$
Indeed the second term differs from its half-frequency counterpart by $O(vM^2)$, since the two normalized sine factors are uniformly Lipschitz in $q\in[1/4,1/2]$. For orders at least three, the difference of their sums from the half-frequency sum is $O(vM^3)$ by differentiating the products and summing factorial bounds. The half-frequency tail is $O(MH)$ from (12). These constants depend neither on $s$ nor on $\eta$. In particular the absolute error in (A5) is $O(M)$ times $\alpha(v)M+H$ (for sufficiently small $v$). At zero $v$ this follows directly from (12).

Take any sequences $v\to0$, $\eta\downarrow0$. With $s=1+\eta$ as trial, (A5) gives
$$\inf_s R(v,\eta,s)\le C\sqrt\eta(v+\eta).$$
For any candidate satisfying this upper order (e.g. a minimizing sequence), (A4) forces $H\to0$, hence $s=1+e\to1$ because $H(s,1-\eta)\ge H(s,1)$ and the latter is bounded below away from $s=1$. Write $x=e/\eta$. Expansions in $e$ alone give
$$M=(1+o(1))\frac{\sqrt\eta(x+1)}{\sqrt{2x}},\qquad
H=(1+o(1))\sqrt2\,\eta^{3/2}\frac{(x+1)^2}{\sqrt x}.$$
The relative errors tend to zero uniformly for every $x=e/\eta$, including sequences tending to zero or infinity, so long as $e\to0$. Thus the lower bound in (A4), divided by $\sqrt\eta(v+\eta)$, is asymptotically bounded below by a constant times the minimum of $(x+1)/\sqrt x$ and $(x+1)^2/\sqrt x$. Both diverge at each endpoint. It follows that $x$ lies in a fixed compact subset of $(0,\infty)$ for all such candidates. On this compact set $M=O(\sqrt\eta)$, and (A5) consequently gives
$$R(v,\eta,1+\eta x)=(1+o(1))\sqrt{2\eta}\frac{(x+1)[v+\eta(x+1)]}{\sqrt x}, \tag{A6}$$
with relative error uniform over the compact set and over arbitrary $v/\eta$.

The normalized minimization in (A6), after division by $\sqrt{2\eta}(v+\eta)$, is the minimization of
$$f_w(x)=w\frac{x+1}{\sqrt x}+(1-w)\frac{(x+1)^2}{\sqrt x},\qquad w=\frac{v}{v+\eta}\in[0,1].$$
For $w<1$ set $z=w/(1-w)$. The derivative has the sign of $3x^2+(2+z)x-(1+z)$, so the unique minimum is $\chi(z)$. The roots lie in $[1/3,1]$ by substitution of the endpoints and continuity. For $w=1$ the unique minimum is $x=1$, and $\chi(z)\to1$ as $z\to\infty$ by dividing the root equation by $z$. Thus the minimizer is continuous in $w\in[0,1]$. Uniform compactness of near-minimizers just established, continuity and uniqueness imply that all relative near-minimizers in (A6) have distance tending to zero from $\chi(v/\eta)$: otherwise take a converging subsequence of $w$ and $x$ and contradict uniqueness of the limiting function's minimum. We have now proved
$$\inf_{s>1}R(v,\eta,s)\sim\mathcal F(v,\eta)$$
for every joint approach $v\to0$, $\eta\downarrow0$, with the stated minimizer localization.

Apply this to the actual thresholds. For all sufficiently large $n$, $0<r_n<q_n\le1/2$. The first Bloch eigenvalue and discriminant sign test (16) remain valid (the proof uses only $r<q\le1/2$). The source Eq.(4.2) gives interior attainment. At $b=T_n$, the discriminant difference is at least $4\pi^2J_n$ for every $s$, with equality at every minimizing neutral speed, by (16). Also $\eta_n\to0$: for any fixed small $\eta>0$, the lower bound $H(s,1-\eta)$ has positive global infimum, because it diverges at $s\downarrow1$, tends to one at infinity, and is strictly positive continuous. Since $J_n\to0$ and (A4) holds, the discriminant sign test gives $1-\eta<T_n$ eventually. Thus the asymptotic minimization applies with the actual $\eta_n$, proving (A1) and (A2).

Finally, because $\min_x f_w(x)$ is continuous and bounded above and away from zero on $[0,1]$, (A1) implies $J_n\asymp\sqrt{\eta_n}(v_n+\eta_n)$ with absolute positive comparison constants. If $v_n/J_n^{2/3}\to0$, this forces $v_n/\eta_n\to0$: otherwise along a subsequence $z=v_n/\eta_n$ is bounded below, and $v_n/J_n^{2/3}\asymp z/(1+z)^{2/3}$ would not vanish. Similarly if $v_n/J_n^{2/3}\to\infty$, then $v_n/\eta_n\to\infty$. Taking the limiting minimizer $x=1/3$ or $x=1$ respectively yields the two assertions because the limiting coefficients are $h_*$ and $2\sqrt2$. For $q_n=1/2-u/n$, $0<u<1$, one has $r_n=1/2-1/n$ and $J_n\sim(1-u^2)/n^2$ by the cosine expansion; thus $v_n/J_n^{2/3}\to\infty$ and (A3) gives the example.

The exact reference, antecedents and scope are as in the preceding sections. This is a uniform strengthening of their asymptotic formulas, not a new finite-degree stability theorem or an extension above the half-frequency.
