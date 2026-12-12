# Equality at the Eulerian critical prefactor: one pair or none

For the [repeated-factor Eulerian transform](theorem.md)
$$
 P_n(x)=\sum_{k=1}^n\binom{n-1}{k-1}\frac{t^{n-k}}{k!}E_k(x)
$$
take exactly $t=K\,3^n/n$, $K=3\cdot 2^{1/4}/16$, the equality case of the [fixed-prefactor theorem](prefactor.md). As there, $E_k(x)$ counts permutations by one plus the number of descents. This is not an ordinary or weighted Eulerian matrix square.

**Theorem.** For every sufficiently large $n$, the number $D_n$ of nonreal conjugate pairs with multiplicity is at most one. The set of degrees having one such pair has natural density
$$
 \frac{\sqrt{705}}{18\sqrt2\,\pi}.
$$
In particular this one pair, when present in large degree, is simple. The complementary degrees have all roots real. The proof of the pointwise upper bound does not discard any exceptional degrees; only the density argument uses a margin about a phase boundary.

## 1. Terms, scales and the corrections of order $1/n$

Use notation and estimates from [the fixed-prefactor proof](prefactor.md), especially §§1–3. With $B_j=L_j^{(1)}$, set
$$
 x=1-tY,\quad V(Y)=Y e^{-Y/2}B_{n-1}(Y),\quad
 S_n(Y)=\sum_{r\ge1}r x^{1-r} B_{n-1}(rY).
$$
On $|x|>1$ this sum equals $nxP_n(x)/(t^{n-1}(x-1)^2)$. For $Y=nv+z$ with $v$ real near $v_0=8/3$, multiply $S_n$ by $-Y e^{-Y/2}/(\sqrt n A(v))$ and call the result $M_n(v,z)$. The first term is $V(nv+z)/(-\sqrt n A(v))$. Recall
$$
 \theta=2\arcsin(\sqrt v/2),\quad c=\sqrt{4/v-1},\quad
 A(v)=\sqrt{2/(\pi c)},\quad f(v)=\theta+vc/2,\quad
 k(v)=f'(v)=c/2,\quad \psi_n(v)=nf(v)+\pi/4 .
$$
Use a fixed small closed interval $J$ about $v_0$ inside $(2,3)$. All estimates on $J$ are uniform. For bounded complex $z$ the normalized sum over $r\ge3$ is exponentially small by (3) there.

**Oscillatory term.** For real $v\in J$,
$$
 \frac{V(nv)}{-\sqrt n A(v)}
 =\cos\psi_n(v)+\frac{b(v)}n\sin\psi_n(v)+O(n^{-2}),
 \qquad
 \frac{V'(nv)}{-\sqrt n A(v)}=-k(v)\sin\psi_n(v)+O(n^{-1}),
 \tag{1}
$$
with $b$ real and bounded. Its value will not be needed.

Indeed use the integral for $V(nv)$ in §2 there. With smooth cutoffs, away from the two stationary points integration by parts can be repeated three times, giving $O(n^{-3})$ for that part of the integral. The reciprocal phase derivative has a double zero at the singular point $\alpha=0$, so each resulting smooth amplitude divided by the phase derivative vanishes there. The end terms at $-\pi,\pi$ cancel by periodicity for integral $n$. At a stationary point use the same signed quadratic coordinate and real smooth amplitude $b_0(s)$, compactly supported with uniformly bounded derivatives of each fixed order. For the positive stationary point the quadratic integral after removing the central phase is
$$
 \sqrt{2\pi/n}\,e^{-i\pi/4}
 \left[b_0(0)-\frac{i}{2n} b_0''(0)+O(n^{-2})\right].
$$
For example, Fourier inversion with $\widehat b_0(\xi)=\int b_0(s)e^{-i\xi s}\,ds$ gives the bracket as the integral of $\widehat b_0(\xi)e^{i\xi^2/(2n)}$ against $d\xi/(2\pi)$, by first damping the Gaussian and then passing to the limit. Expand the exponential, using the uniform bound on $\int |\xi|^4|\widehat b_0(\xi)|\,d\xi$ from the smooth cutoffs. The other stationary point contributes the conjugate with symmetric cutoffs. Thus the first correction is a sine term only. The derivative estimate follows by the two-sample ODE argument in §2 there: the values at $nv,nv+1$ now have normalized error $O(n^{-1})$, as does the transfer matrix compared with that for constant $k(v)^2$, and $\sin(k(v))/k(v)$ is bounded away from zero. These estimates can be taken on a slightly enlarged interval to cover the second sample.

**Exterior term.** Let $a\in(0,1)$ solve $2va=(1+a)^2$, and put
$$
 d=(1-a)/(1+a),\qquad H(v)=-\log a+\frac{2va}{1+a}-v/2-\log3,
 \qquad K(v)=\frac1{2v}\sqrt{c/d}.
$$
Define
$$
 q_j=\left.(w\partial_w)^j\frac{2vw}{1+w}\right|_{w=a},
 \qquad C(v)=\frac{q_4}{8d^2}-\frac{5q_3^2}{24d^3}.
$$
Here $q_1=1,q_2=d$.
For $|z|\le M/\sqrt n$, $M$ fixed, the second term of $M_n(v,z)$ is
$$
 (-1)^{n-1}\frac{K(v)}K e^{nH(v)+H'(v)z}
 \left(1+\frac{C(v)}n+O_M(n^{-3/2})\right).
 \tag{2}
$$

To verify (2), start from the coefficient integral (5) and the negative-radius saddle leading to (6) in [the fixed-prefactor proof](prefactor.md). On $\xi=-a e^{i\alpha}$ the exponent without the shift, after removal of its constant, is
$$
 n\left[\frac{2va e^{i\alpha}}{1+a e^{i\alpha}}-\frac{2va}{1+a}-i\alpha\right].
$$
Its real part is at most $-\eta n\alpha^2$ uniformly for some $\eta>0$. With $s=\sqrt n\,\alpha$, the part $|s|>n^{1/20}$ is negligible to every polynomial order after scaling. On the remaining part, after factoring out $e^{-ds^2/2}$ the exponential is
$$
 1-\frac{iq_3 s^3}{6\sqrt n}
 +\frac1n\left(\frac{q_4 s^4}{24}-\frac{q_3^2s^6}{72}\right)
 +O\!\left(n^{-3/2}(1+|s|^9)\right).
$$
This follows by Taylor expansion through degree four of the phase and degree two of the remaining exponential, since $|s|^3/\sqrt n=o(1)$ there. The shift factor after removing $e^{2az/(1+a)}$ is $1+i b_1(v)zs/\sqrt n+O_M(n^{-3/2}s^2)$ with bounded $b_1$. Its linear term integrates to zero against the centered Gaussian, as does the displayed cubic, and their product costs $O_M(n^{-3/2})$ after integration. Gaussian moments $3/d^2,15/d^3$ give $C(v)$. The remaining relative error from the rational prefactors is $O_M(n^{-3/2})$ since $z/(nv)=O_M(n^{-3/2})$ and $1/(tY)$ is exponentially small. This proves (2).

At $v_0$ the constants are
$$
 a=1/3,\quad d=1/2,\quad q_3=-1/8,\quad q_4=-5/8,\quad C=-65/192,
$$
$$
 k_0=k(v_0)=1/(2\sqrt2),\quad K(v_0)=K,\quad
 (\log K)'(v_0)=-15/16,\quad H=H'=0,\quad H''=-9/32.
$$
In particular with $\delta=nv-nv_0$ bounded, (2) becomes
$$
 (-1)^{n-1}\left(1+\frac{p(\delta)}n+O_M(n^{-3/2})\right),
 \quad
 p(\delta)=-\frac{9\delta^2}{64}-\frac{15\delta}{16}-\frac{65}{192}
 =\frac9{64}\left(R^2-(\delta-\delta_*)^2\right),
 \tag{3}
$$
where $\delta_*=-10/3$ and $R=\sqrt{705}/9$. The error is uniform for any fixed bound on $|\delta|$.

## 2. A bound for every large degree

Use the $n$ positive simple zeros of $V'$ as sign checkpoints, at $Y=nv$, $z=0$. They map to $x<-1$ for large $n$. As proved in §§1 and 3 of the fixed-prefactor argument, all checkpoints outside $J$ keep the alternating signs of the first term. On $J$, equation (1) gives
$$
 \psi_n(v)=j\pi+O(n^{-1}),\qquad
 \frac{V(nv)}{-\sqrt n A(v)}=(-1)^j(1+O(n^{-2}))
 \tag{4}
$$
for an integer $j$, since $k(v)$ stays positive. Multiplication by the common negative real normalizer reverses all signs together and does not affect sign retention.

We first confine possible failures to **bounded** $\delta$. At $z=0$ the log modulus of (2) is at most
$$
 \frac{-c_1\delta^2+c_2|\delta|+c_3}{n}
$$
for fixed $c_1>0,c_2,c_3>0$: use the quadratic upper bound for $H$ on $J$, smoothness of $\log K(v)$ and boundedness of the correction. Choose a fixed bound on $|\delta|$ beyond which this is at most $-1/n$. Then the second term has modulus at most $1-1/(2n)$ for large $n$, insufficient to change (4), even with the exponentially small tail.

For bounded $\delta$, (3)–(4) imply sign retention if $j\not\equiv n\pmod2$, since the two terms then agree in sign. Moreover for each fixed $\epsilon>0$ there is sign retention for $|\delta-\delta_*|\ge R+\epsilon$ since $p(\delta)$ is uniformly negative there. Thus the only possible losses are inside
$$
 |\delta-\delta_*|<R+\epsilon.
 \tag{5}
$$
Choose $\epsilon$ small with $2(R+\epsilon)<\pi/k_0$; this is possible since $R<3$ and $k_0<1/2$. On (5) the continuous argument of $V-iV'/k_0$ has derivative $k_0+o(1)$ uniformly, as in §3 there. Consecutive checkpoints require an argument increment of $\pi$, so (5) contains at most one. Deleting that checkpoint costs at most two of $n-1$ intervening sign changes. Together with the origin, at least $n-2$ distinct real zeros are guaranteed. This proves $D_n\le1$ for all sufficiently large degrees, regardless of proximity to either phase boundary.

## 3. Phase tests with a fixed margin

Let
$$
 \gamma_n=n(f(v_0)-\pi)+\pi/4+k_0\delta_*,
 \qquad b_n=\operatorname{dist}(\gamma_n,2\pi\mathbb Z).
$$
For every fixed sufficiently small $\eta>0$ and all sufficiently large $n$ we prove
$$
 b_n\ge k_0 R+\eta\ \Longrightarrow\ D_n=0,\qquad
 b_n\le k_0 R-\eta\ \Longrightarrow\ D_n=1 .
 \tag{6}
$$

Indeed, uniformly for bounded $\delta$,
$$
 \psi_n(v)-n\pi=\gamma_n+k_0(\delta-\delta_*)+O(n^{-1}).
$$
In the first case take $\epsilon$ in (5) also smaller than $\eta/(2k_0)$. Equation (4) cannot hold in (5) with $j\equiv n\pmod2$. Thus all checkpoint signs are retained and all roots are simple and real.

In the second case there exists a real center $y=nv=nv_0+\delta$ such that
$$
 \psi_n(v)=j\pi,\qquad j\equiv n\pmod2,\qquad
 |\delta-\delta_*|\le R-\eta/(2k_0).
$$
This follows by taking the nearest multiple of $2\pi$ to $\gamma_n$ and using the intermediate value theorem at the ends of the indicated interval. The center need not be a checkpoint. Here $p(\delta)$ ranges in a fixed compact subinterval of $(0,\infty)$. In a bounded complex variable $w$ put $z=w/\sqrt n$. The normalized first term is
$$
 (-1)^n\left(1-\frac{k_0^2w^2}{2n}\right)+O_M(n^{-3/2}),
 \qquad |w|\le M.
$$
In fact (1) gives the initial value to $O(n^{-2})$ and the derivative to $O(n^{-1})$; the equation $V''+(n/Y-1/4)V=0$ gives the second derivative and a uniform third derivative bound after normalization on bounded disks (by the bounded transfer matrices there). Applying (3) with the exponentially small tail therefore gives
$$
 (-1)^n n M_n(v,w/\sqrt n)
 =-k_0^2 w^2/2-p(\delta)+O_M(n^{-1/2}).
$$
The comparison quadratics have two simple imaginary zeros $\pm i\sqrt{2p(\delta)}/k_0$ of bounded height bounded away from zero. Choose a common radius less than half the minimum height, and $M$ large enough to contain both closed disks for every such $\delta$. On their circles the quadratics have a uniform positive lower modulus. Rouché's theorem gives one simple zero per disk and hence a nonreal conjugate pair of $P_n$, since the variable changes and normalization are nonsingular there. The upper bound in §2 now proves the second assertion of (6).

## 4. Density

The phase increment $(f(v_0)-\pi)/(2\pi)$ is irrational. Indeed
$$
 f(v_0)=\theta(v_0)+2\sqrt2/3,\qquad
 e^{i\theta(v_0)}=(-1+2i\sqrt2)/3 .
$$
Rationality would make $e^{if(v_0)}$ algebraic and hence $e^{2i\sqrt2/3}$ algebraic, contradicting the classical Hermite–Lindemann theorem that the exponential of a nonzero algebraic number is transcendental (see e.g. [Eberl's formalization](https://isa-afp.org/entries/Hermite_Lindemann.html)).

Thus $\gamma_n$ is equidistributed modulo $2\pi$ by the irrational rotation theorem (equivalently every nonconstant integer Fourier mode has Cesàro mean zero by the geometric sum). For $0<b<\pi$ the frequency of $b_n\le b$ is $b/\pi$. By (6) the lower and upper natural densities of the degrees with one pair lie between $(k_0R-\eta)/\pi$ and $(k_0R+\eta)/\pi$. Sending $\eta$ to zero gives the asserted density. No individual decision is required in the shrinking boundary strips.

Run `python3 -B equality-check.py` (SymPy 1.14.0) for supplementary exact checks of the constants and correction terms. The uniform asymptotic estimates and phase argument are analytic.
