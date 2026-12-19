# An elliptic formula for the optimal alternating height

**Proposed theorem.** With the established scalar normalization, define
$$
 K(m)=\int_0^{\pi/2}\frac{dv}{\sqrt{1-m\sin^2 v}},\qquad
 \frac{K(1-m)}{K(m)}=\sqrt{n/2},\qquad 0<m\le1/2 .
$$
The parameter here is the squared elliptic modulus. The unique alternating height at order $n\ge2$ is
$$
 \boxed{\displaystyle \tau_n=\frac{2m\sqrt{1-m}}{(2-m)^2}.}
$$
Equivalently $m$ is the modular lambda value at $i\sqrt{n/2}$. The height measures the oscillation of $(x^2-1)PQ/(P^2+Q^2)$, where $W=Q^2/(P^2+Q^2)$ is the optimal normalized transmission. It is distinct from the power fraction $R_n$. The proof derives a contour identity in a family of elliptic curves and evaluates the two resulting real periods.

## 1. Phases from the optimizer

Use the structure, spectral identity and alternating comparison. In particular $P$ is monic of degree $n$ with parity $n$, $Q$ is even with $Q(0)>0$, and the zeros of $P$ are strictly inside $(-1,1)$ while those of $Q$ are strictly outside $[-1,1]$. Let $\Delta$ be the monic degree-$n$ factor of $P^2+Q^2$ with all roots below the real line and $\Delta^\#(z)=\overline{\Delta(\bar z)}$. Put
$$
 B=z^2-1,\qquad \kappa=2\tau_n\in(0,1),\qquad
 R=\frac{P^2-Q^2}{P^2+Q^2}.
$$
In this proof $R$ is the signed difference of reflection and transmission probabilities. On the real line the spectral identity gives a strictly increasing phase $t(x)$ with
$$
 e^{it(x)}=T(x)=\lambda\Delta^\#(x)/\Delta(x),
 \qquad \kappa\sin t(x)=B(x)\frac{2P(x)Q(x)}{P(x)^2+Q(x)^2}.
 \tag{1}
$$
Choose $t(1)=0$. This choice is consistent since the right side has positive derivative at $1$ and the phase of $\Delta^\#/\Delta$ is strictly increasing. The total phase increase is $2n\pi$. There are $n+1$ alternating extrema between $-1$ and $1$, so $t(-1)=-(n+1)\pi$. The identity $\Delta(-\bar z)=(-1)^n\overline{\Delta(z)}$ follows by monicity and spectral factor uniqueness. Thus $t'$ is even, $t(0)=-(n+1)\pi/2$, $t(+\infty)=(n-1)\pi/2=:t_\infty$, and $\lambda=e^{it_\infty}\in\{1,-1,i,-i\}$.

Write $a=\sqrt{1-\kappa}$, $b=\sqrt{1+\kappa}$. Every finite extremum has $|B|>\kappa$. Indeed equality would require $P^2=Q^2$, so the derivative of $2PQ/(P^2+Q^2)$ would vanish, whereas $B'=2x\ne0$, contradicting extremality. Here $a>0$ since there are multiple central extrema. The interlacing of zeros and extrema in (1) gives $-\pi/2<t(a)<0<t(b)<\pi/2$. The positive roots of $P$ are below $a$, and those of $Q$ are above $b$. Thus $P,Q$ are positive on $[a,b]$. On $[0,a]$, $R<0$, and on $[b,\infty)$, $R>0$. This follows from $|2PQ/(P^2+Q^2)|\le\kappa/|B|$ away from the transition interval and the presence of a central $P$ root and the limit at infinity. In particular neither endpoint can have $R=0$.

## 2. An analytic integral in the first quadrant

For $\operatorname{Re} z,\operatorname{Im}z>0$ we have $\operatorname{Im} B>0$. Use the compact two-sheeted curve
$$
 y^2=B^2 u^2+\frac{\kappa^2}{4}(u^2-1)^2,
 \qquad \omega=\frac{du}{i y}.
 \tag{2}
$$
The quartic has four simple roots, since degeneracy would require $B=0$ or $B=\pm\kappa$. The differential is holomorphic, including at branch points and above infinity. Mark the points
$$
 p_0=(1,B),\qquad
 p=\left(T(z),\lambda B(z)\frac{P(z)^2-Q(z)^2}{\Delta(z)^2}\right).
$$
The second coordinate equals $TBR$ as a rational identity. Equation (1) proves $p$ lies on the curve, and both sections are holomorphic including at zeros of $T$.

Define $\Psi(z)$ by integrating $\omega$ from $p_0$ to $p$ along a continuously chosen path class. Specify the class near infinity by taking $u$ along the unit circle from $1$ to $\lambda$ with total angle $t_\infty$, then by a short segment to $T(z)$. Use the sheet $y/(Bu)\to1$. This works uniformly for large $|z|$ throughout the closed quadrant, since the arc avoids zero and $R(z)\to1$. It gives
$$
 \Psi(z)=O(|z|^{-2}).
$$
The class continues throughout the open quadrant, producing a single-valued holomorphic $\Psi$. To justify continuation, locally keep the integration path off the moving branch values in the $u$-plane except possibly at an endpoint. Use the local square-root coordinate on the smooth curve there. This continues every integral germ holomorphically, and the same argument covers crossings of infinity using $1/u$. Along a compact parameter path the distinct branch points remain separated on the sphere. The surfaces and marked paths can therefore be transported continuously, for example by moving disjoint small neighborhoods of each branch point and lifting the resulting sphere isotopies, then joining the moving endpoints by short arcs. Paths in the same relative homotopy class have equal integrals. Equivalently one may use the smooth proper family of compact curves and relative path transport. Since the open quadrant is simply connected, the monodromy theorem gives the claimed single value. The same continuation holds locally through any boundary point with nonsingular fiber.

### Imaginary axis

At $z=i v$ for $v\ge0$, $B=-(1+v^2)$ and $T/\lambda$ is real. Complex conjugation twisted by $\lambda^2$ gives the antiholomorphic involution
$$
 (u,y)\longmapsto(\lambda^2\bar u,\lambda^2\bar y).
$$
It fixes $p$ by the polynomial parities. It also fixes the endpoint $p_1$ of the arc of angle $t_\infty$ from $p_0$ on the sheet
$y=B u\sqrt{1-(\kappa/B)^2\sin^2 t}$, $u=e^{it}$. The differential on its fixed locus is purely imaginary, since the involution pulls it back to $-\bar\omega$. The short path from $p_1$ to $p$ near infinity can be chosen within that locus. The path continues there as $v$ decreases to zero, since the real loci of this smooth family with the stated involution vary by smooth deformation. Explicitly the fixed locus consists of $u,y$ both real when $\lambda^2=1$, or both purely imaginary otherwise. In either coordinate its real points form smooth compact curves without singularities for $B\le-1$. On any compact parameter interval one may transport paths by a smooth lift of the parameter vector field, averaging it with its involution image, and connect the two endpoints locally in the fixed locus. This preserves the chosen path class. It follows that
$$
 \operatorname{Re}\Psi(i v)
 =\frac1B\int_0^{t_\infty}\frac{dt}{\sqrt{1-(\kappa/B)^2\sin^2 t}}
 =-\frac{n-1}{1+v^2}K\left(\frac{\kappa^2}{(1+v^2)^2}\right).
 \tag{3}
$$

### Positive real axis

For $x>b$ the arc with angle $t(x)$ gives
$$
 \Psi(x)=\frac1B\int_0^{t(x)}
        \frac{dt}{\sqrt{1-(\kappa/B)^2\sin^2 t}},
 \tag{4}
$$
on the sheet $R>0$. On $[a,b]$ put $s(x)=2\arctan(Q(x)/P(x))\in(0,\pi)$. Here $\sin t=(B/\kappa)\sin s$, $R=\cos s$, and $s(b)<\pi/2<s(a)$. Near $b$ substitution of this sine relation in (4) gives a nonsingular alternative continuation
$$
 \Psi(x)=\frac1\kappa\int_0^{s(x)}
        \frac{ds}{\sqrt{1-(B/\kappa)^2\sin^2 s}} .
 \tag{5}
$$
It agrees on a neighborhood on the right of $b$ and extends through $b$ because $s(b)<\pi/2$. The expression continues through $a<x<b$, including $B=0$. These local real analytic expressions define holomorphic germs in neighborhoods, so they also give the quadrant boundary values with the original branch. In particular $\Psi$ is real on $(a,\infty)$.

Near $a$ on the transition side split (5) at $\pi/2$ and use $\pi-s$ in the other part. The result is
$$
 \Psi(x)=\frac{2}{\kappa}K((B/\kappa)^2)
     -\frac1B\int_0^{t(x)}
        \frac{dt}{\sqrt{1-(\kappa/B)^2\sin^2 t}} .
 \tag{6}
$$
The second term, using the phase continued without reducing it modulo $2\pi$, is regular at $a$ since $|t(a)|<\pi/2$. It remains real and regular on $0\le x<a$. The first term continues across $a$ from the upper $z$-plane, hence through the **lower** half-plane of the argument $(B/\kappa)^2$. For real $m'>1$,
$$
 \operatorname{Im} K(m'-i0)=-\frac1{\sqrt{m'}}K(1-1/m').
$$
Indeed the imaginary part comes from $\sin v>1/\sqrt{m'}$ in the defining integral. Use $\cos v=\sqrt{1-1/m'}\sin w$ on that part. The local singularity of $K$ at one is logarithmic by the complete elliptic integral expansion, so the indentation at $a$ is harmless. We obtain
$$
 \operatorname{Im}\Psi(x)=
 -\frac2{1-x^2}K\left(1-\frac{\kappa^2}{(1-x^2)^2}\right)
 \quad(0\le x<a).
 \tag{7}
$$

Integrate around the first quadrant. Equating imaginary parts in
$\int_0^\infty\Psi(x)\,dx=i\int_0^\infty\Psi(i v)\,dv$ yields
$$
 2\mathcal A=(n-1)\mathcal B,
 \qquad
 \begin{aligned}
 \mathcal A&=\int_0^{\sqrt{1-\kappa}}
 K\left(1-\frac{\kappa^2}{(1-x^2)^2}\right)\frac{dx}{1-x^2},\\
 \mathcal B&=\int_0^\infty
 K\left(\frac{\kappa^2}{(1+v^2)^2}\right)\frac{dv}{1+v^2}.
 \end{aligned}
 \tag{8}
$$

## 3. Period evaluation

Write $w=\kappa^2\in(0,1)$, and define $m$ initially by
$$
 w=\frac{16m^2(1-m)}{(2-m)^4},\qquad 0<m<2\sqrt2-2 .
$$
This map grows strictly from zero to one in $w$, since $dw/dm=16m(m^2+4m-4)/(m-2)^5$ and $1-w=(m^2+4m-4)^2/(m-2)^4$. We prove
$$
 \mathcal B=(1-m/2)K(m)^2,\qquad
 \mathcal A=(1-m/2)\left(K(1-m)^2-\tfrac12 K(m)^2\right).
 \tag{9}
$$

### The differential equation

Let $\vartheta=w\,d/dw$ and put
$$
 \mathcal L=\vartheta^3-w(\vartheta+1/4)(\vartheta+1/2)(\vartheta+3/4).
$$
Both periods solve $\mathcal L y=0$. For $\mathcal B$ expand $K$ by its elementary binomial integral and integrate the powers of $(1+v^2)^{-1}$ to obtain
$$
 \mathcal B=\frac{\pi^2}{4}\sum_{j\ge0}
 \frac{(1/4)_j(1/2)_j(3/4)_j}{(j!)^3} w^j.
$$
Here $(d)_j$ denotes the rising factorial. The coefficient ratio gives the differential equation.

For $\mathcal A$ set $u=(1-x^2)^2$ in (8). Its Mellin transform on $0<w<1$ for $s>0$ is
$$
 \begin{aligned}
 \widehat{\mathcal A}(s)
 &=\int_0^1 w^{s-1}\mathcal A(w)\,dw\\
 &=\frac14\int_0^1 \frac{u^{s-1}}{\sqrt{1-\sqrt u}}\,du
       \int_0^1 y^{s-1}K(1-y)\,dy\\
 &=\frac{\pi^{3/2}}4\,
   \frac{\Gamma(2s)}{\Gamma(2s+1/2)}
   \frac{\Gamma(s)^2}{\Gamma(s+1/2)^2}.
 \end{aligned}
$$
All integrands are positive. The first integral is twice the beta integral with parameters $2s,1/2$. For the second, integrate the series of $K(1-y)$ termwise, giving $\pi/(2s)$ times the Gauss series $\,_2F_1(1/2,1/2;s+1;1)$. Euler's beta integral evaluates it as $\pi\Gamma(s)^2/(2\Gamma(s+1/2)^2)$ including the prefactor. Consequently
$$
 (s+1/4)(s+1/2)(s+3/4)\widehat{\mathcal A}(s+1)
 =s^3\widehat{\mathcal A}(s).
$$
This proves the differential equation even without endpoint differentiation. The formal adjoint of $\vartheta$ is $-\vartheta-1$. The recurrence implies $\int_0^1 \mathcal A\,\mathcal L^*p=0$ for each polynomial $p$, by using positive integer $s$ and $p=w^{s-1}$. Approximate smooth compactly supported tests and their first three derivatives uniformly by polynomials, for example by approximating their third derivatives and integrating three times. Since $\mathcal A$ is integrable, the equation holds distributionally on $(0,1)$ and hence classically there by regular ordinary differential equation theory.

### Three solutions

The functions
$$
 f=\sqrt{1-m/2}\,K(m),\qquad h=\sqrt{1-m/2}\,K(1-m)
$$
solve
$$
 [\vartheta^2-w(\vartheta+1/8)(\vartheta+3/8)]y=0 .
$$
Indeed on substituting $y=\sqrt{1-m/2}\,Y(m)$, the left side divided by $\sqrt{1-m/2}$ becomes
$$
 \frac{m(1-m)}{(2-m)^2}
 [m(1-m)Y''+(1-2m)Y'-Y/4].
$$
The bracket vanishes for both complete elliptic integrals by their usual differential equation, which also follows from the power series and symmetry under $m\mapsto1-m$. Differentiating products now shows $f^2,fh,h^2$ solve $\mathcal L y=0$. Explicitly for a solution of $\vartheta^2 y=p\vartheta y+q y$ set $p=w/(2(1-w))$, $q=3w/(64(1-w))$. A product $Y$ of two solutions satisfies
$$
 \vartheta^3Y=3p\vartheta^2Y+
   (\vartheta p+4q-2p^2)\vartheta Y+(2\vartheta q-4pq)Y,
$$
which gives exactly $\mathcal L$. These three solutions are independent by their different logarithmic orders at $w=0$.

### Constants at zero

Put $T=\log(1/w)$. As $w\downarrow0$,
$$
 f=\pi/2+O(\sqrt w),\qquad h=T/4+\log4+O(\sqrt w(1+T)).
$$
This uses $m=\sqrt w+O(w)$ and $K(1-m)=\log(4/\sqrt m)+O(m\log(1/m))$. The finite value of $\mathcal B$ at zero gives $\mathcal B=f^2$. To identify $\mathcal A$, the gamma formula gives
$$
 \widehat{\mathcal A}(s)=\frac1{8s^3}
  +\frac{\log4}{2s^2}
  +\frac{(\log4)^2-\pi^2/8}{s}+O(1).
$$
For example the first two derivatives of $\log(8s^3\widehat{\mathcal A}(s))$ at zero are $4\log4,-2\pi^2$ by the gamma duplication formula and $\psi'(1)=\pi^2/6$. These three coefficients agree with the Mellin principal part of $h^2-f^2/2$ restricted to a neighborhood of zero, since $1,T,T^2$ give $1/s,1/s^2,2/s^3$ respectively. The difference is a linear combination of $f^2,fh,h^2$ with all three logarithmic coefficients zero, so it vanishes. This proves (9).

Finally (8) implies $2(K(1-m)/K(m))^2-1=n-1$, giving the formula in the theorem. The elliptic ratio decreases strictly from infinity to one on $(0,1/2]$, so the positive solution is unique. In particular
$$
 \tau_n\sim 8e^{-\pi\sqrt{n/2}}.
$$
