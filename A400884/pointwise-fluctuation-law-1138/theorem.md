# A400884: the pointwise logarithmic coefficient and the distribution below it

**Scope and prior work.** Use Andrew Howroyd's floor sum as in [OEIS A400884](https://oeis.org/A400884) and [Benoît Cloitre, Eq. (1), Theorem 1, Conjecture 1 and §4](https://oeis.org/A400884/a400884_2.pdf). Cloitre proved the leading term with error $O(n\log n)$ and proposed the coefficient below with remainder $O(n)$. **That remainder has already been refuted**: [@xor2k, PR 139502](https://github.com/lefttosolve2/open-math-agents/pull/139502), [Left to Solve record](https://lefttosolve.com/p/oeis-a400884) (Lean refutation accepted; statement review shown pending). [@siddsg7's Dec 2 note](https://gist.github.com/siddsg7/fe7668d9e9d5541a1031181a389df9bb) credits that earlier filing, proves the averaged coefficient and obtains an absolute log-log limsup lower bound $\alpha/2$ via factorial jumps. Here we prove the coefficient **pointwise** with a weaker remainder, give its natural-density fluctuation law with moment convergence, and obtain **both signs** with constant $\alpha$. No priority claim or formal verification.

For primitive Pythagorean triples $P=(x,y,z)$ with $x<y<z$, put
$$
 w=1/y+1/z,\quad a(n)=\sum_P(\lfloor n/y\rfloor+\lfloor n/z\rfloor)^2,
 \quad K=\sum_P w^2,\quad \alpha=\frac{4\log(1+\sqrt2)+\pi}{\pi^2}.
$$
Write $D(n)=(Kn^2-a(n))/n-\alpha\log n$. Then

1. $D(n)=o(\log n)$ as $n\to\infty$ through **all** positive integers.
2. For $n$ uniform in $1,\ldots,X$, $D(n)$ converges in law and in all fixed positive absolute moments (also all integer moments) to a random variable $C+S$ given below. The law is symmetric about $C$, has unbounded support both ways and finite, strictly positive variance.
3. $\limsup D(n)/\log\log n\ge\alpha$ and $\liminf D(n)/\log\log n\le-\alpha$. These are one-sided bounds, not equalities.

## 1. Two boundary terms and a periodic sum

Define $b(q)=\sum_P w([y=q]+[z=q])$, with brackets denoting indicators. We use
$$
 B(t)=\sum_{q\le t}q b(q)=\alpha t+O(\sqrt t\log(2t)),\qquad b(q)\ll_\epsilon q^{-1+\epsilon}. \tag{1}
$$
Indeed write $u>v>0$ coprime of opposite parity, $z=u^2+v^2$, $y=\max(u^2-v^2,2uv)=z g(\theta)$, $\theta=\arctan(v/u)$, $g=\max(\cos2\theta,\sin2\theta)$. Their planar density is $4/\pi^2$: after imposing opposite parity (density $1/2$), Möbius invert the odd common divisors ($\sum_{d\text{ odd}}\mu(d)/d^2=8/\pi^2$). In a dilate by $R$ of a fixed bounded piecewise smooth sector with piecewise smooth bounded angular weight, the error is $O(R\log(2R))$ for $R\ge1$. For each odd $d\ll R$, parity-grid cell comparison costs $O(1+R/d)$ from boundary cells and the same inside, since angular variation per cell at radius $j$ in grid units is $O(1/j)$ and there are $O(j)$ cells in a unit annulus. The density-series tail costs $O(R)$. For $q=y,z$ the weighted areas with weight $qw$ and cutoff $q\le t$ are **each** $(t/2)\int_0^{\pi/4}(1+1/g)\,d\theta$, giving (1) by elementary integration. The multiplicity bound follows by factoring $u^2-v^2$ or $2uv$, and for $z$ by the classical sum-of-two-squares bound $r_2(q)\le4\tau(q)$ (equivalently factor in the Gaussian integers); use the elementary divisor bound. This counting also gives $\#\{P:y\le t\}\ll t$ and convergence of $K$.

Set $\psi_q(n)=(2(n\bmod q)-q+1)/q$, a mean-zero periodic function of absolute value at most one. For $s,t>0$ put $A=1/s$, $E=1/t$, and
$$
 h(s,t)=(A+E)^2-(\lfloor A\rfloor+\lfloor E\rfloor)^2
 -2(A+E)(\{A\}[A\ge1]+\{E\}[E\ge1]).
$$
Direct expansion gives
$$
 D(n)=n^{-1}\sum_P h(y/n,z/n)
 +\sum_{q\le n}b(q)(1-1/q)-\alpha\log n
 +\sum_{q\le n}b(q)\psi_q(n). \tag{2}
$$
The first term tends to $C_h=(4/\pi^2)\int_{u>v>0}h(y(u,v),z(u,v))\,du\,dv$, with the same homogeneous formulas now on real variables. Indeed near zero $h$ is minus a square of a sum of fractional parts, hence bounded; on compact annuli it is bounded and Riemann integrable (finitely many jump curves); at infinity it is $O((u^2+v^2)^{-2})$. Apply the density argument to Riemann boxes at scale $\sqrt n$; the inner radius $\delta$ costs $O(\delta^2)$ and the outer tail beyond radius $L$ costs $O(L^{-2})$ by dyadic counting, uniformly. The middle difference in (2) tends to a finite $C_b$ by partial summation of (1); in particular $\sum_{q\le T} b(q)=\alpha\log T+O(1)$.

For $X\le n<2X$, set $Y=X^{3/4}$. Uniformly,
$$
 \sum_{Y<q\le n}b(q)\psi_q(n)
 =\alpha\int_Y^n (2\{n/t\}-1)\frac{dt}{t}+o(1)
 = C_*+o(1),\quad C_*=\alpha\int_1^\infty(2\{u\}-1)\frac{du}{u}.
$$
The $1/q$ centering correction costs $O(1/Y)$. On each dyadic block $(T,2T]$ cut at $n$, the integrand weight $(2\{n/t\}-1)/t$ has supremum plus total variation $O((1+X/T)/T)$ including the jumps. Partial summation against (1) therefore costs $O((1+X/T)T^{-1/2}\log(2T))$ per block, summably $o(1)$ here. This bound is unaffected by endpoint conventions since (1) holds for both one-sided limits. The improper integral converges by bounded primitive. Thus, with $C=C_h+C_b+C_*$,
$$
 D(n)=C+\sum_{q\le Y} b(q)\psi_q(n)+o(1). \tag{3}
$$

## 2. Pointwise cancellation in the middle

For each fixed $0<\eta<1/2$, uniformly for $X^\eta\le T\le X^{3/4}$, $T\le T'\le2T$, $X\le n<2X$,
$$
 \sum_{T<q\le T'} b(q)\psi_q(n)=o_\eta(1). \tag{4}
$$
Here are details to ensure uniformity even far below $\sqrt X$. Put $M=\sqrt T$ and $F=n/T$. In the scaled variables $(u/M,v/M)$ the shell for either $q=y,z$ is in a fixed compact annulus. The weight $w$ is $M^{-2}$ times a bounded piecewise smooth function there. It suffices to show cancellation against $e(\ell n/q)$ for every fixed nonzero integer $\ell$, where $e(t)=\exp(2\pi i t)$: continuous periodic upper/lower approximations to $2\{t\}-1$ with arbitrarily small integral gap, then trigonometric approximation, apply since weights are positive with bounded total mass. The extra $1/q$ costs $O(1/T)$.

Truncate odd Möbius inversion at a fixed $d\le L$; the absolute tail is $O(\sum_{d>L}d^{-2})$ by counting pairs with both entries divisible by $d$. For fixed $d$ split into parity classes, i.e. rectangular grids of step $2d$. On any of the three polynomial pieces write the phase as $F f(s,t)$, with $s=u/M,t=v/M$ and $f=\ell/(s^2+t^2),\ell/(s^2-t^2)$ or $\ell/(2st)$ as applicable. Choose an integer $k$ with $k>4/\eta+6$. Discard arbitrarily thin fixed angular neighborhoods of the zero rays of $\partial_s^j f$, $1\le j\le k$. There are finitely many: each derivative is homogeneous rational, not identically zero since the reciprocal is not polynomial in $s$ for fixed $t>0$. On these pieces the denominators are bounded away from zero; the axes can also be discarded. The discarded mass is bounded by a constant times the angular width plus $o(1)$ by ordinary lattice counting. In the remaining sectors these derivatives have constant sign and magnitude bounded above and below by positive constants. A fixed $v$ cuts each sector and shell into boundedly many intervals. The amplitude without $M^{-2}$ has bounded variation there. By partial summation it suffices to bound the unweighted exponential sum on every such subinterval by $o(M)$.

For clarity, the differencing argument for this bound follows. In grid-index units the phase has derivatives of orders $1,\ldots,k$ of constant sign individually and comparable in magnitude to $F M^{-j}$ at order $j$ (constants may depend on the fixed grid). Initially $M^{1/8}\le F\le M^{2/\eta+1}$. When $F\le M^{3/4}$, the first derivative is monotone and of size $F/M=o(1)$, giving $O(1+M/F)$ by summing successive differences of the exponentials divided by $e(\Delta f_{\rm phase})-1$; the successive phase increments are monotone with magnitude comparable to $F/M$, and these reciprocals have total variation $O(M/F)$. Otherwise apply van der Corput differencing with $H=\lfloor M^{1/2}\rfloor$. Explicitly, for a sum of length $O(M)$ its squared modulus divided by $M^2$ is
$$
 \ll H^{-1}+H^{-1}\sum_{1\le h<H}|S_h|/M,
$$
by Cauchy–Schwarz on $H$ translates extended by zero, with $S_h$ the autocorrelation on the overlap. Shifts $h<M^{3/8}$ contribute $o(1)$. Each remaining phase difference has the same derivative conditions through one order less, by integrating the next derivative; its parameter $F'=F h/M$ lies between $M^{1/8}$ and $F M^{-1/2}$. Thus at most $\lceil4/\eta+2\rceil$ differences are needed. Our choice of $k$ ensures at least two derivatives always remain. The estimates are uniform in the shifts by backward induction. Summing the $O(M)$ rows, restoring the weights and then letting discarded widths tend to zero and $L$ to infinity proves (4).

In (3) the range $q\le X^\eta$ costs at most $\alpha\eta\log X+O(1)$ and the other $O(\log X)$ blocks cost $o_\eta(\log X)$ together. Letting $\eta\downarrow0$ proves assertion 1.

## 3. The law at scale n

Let $U$ be a uniform profinite integer: its residues modulo any finite list of moduli are induced by one uniform residue modulo their lcm. One construction uses independent uniform successive digits in the mixed radices $2,3,4,\ldots$, giving uniform residues modulo each factorial. Put
$$
 S=\sum_{q\ge1} b(q)\psi_q(U).
$$
We prove convergence in every finite $L^p$, $p\ge1$. For a possibly shortened block $T<q\le 2T$, $T\ge2$, write $V_T$ for its sum. Then
$$
 \|V_T(U)\|_2\ll_\epsilon T^{-1/2+\epsilon},\qquad
 \|V_T(n)\|_{2,[X,2X)}\ll_\epsilon T^{-1/2+\epsilon}
 (1+T^2\log(2T)/X)^{1/2}. \tag{5}
$$
Here interval norms use normalized counting measure. To see this, expand $\psi_q$ by discrete Fourier inversion. Its constant term vanishes and coefficient $j$, $1\le j<q$, has modulus $2/(q|1-e(-j/q)|)\ll 1/\min(j,q-j)$ by the geometric sum derivative. After grouping equal frequencies $a/d$ in lowest terms the coefficient is bounded by
$$
 \ll_\epsilon \frac{T^{-1+\epsilon}}{\min(a,d-a)}
 \sum_{T/d<m\le2T/d}1/m\ll_\epsilon\frac{T^{-1+\epsilon}}{\min(a,d-a)}.
$$
Thus the squared coefficients sum to $O_\epsilon(T^{-1+2\epsilon})$ by summing first over $a$ then $d\le2T$. Orthogonality gives the first bound. For the second, distinct frequencies are spaced by at least $1/(4T^2)$ on the circle. The normalized geometric sum at a difference $\beta$ is $O(1/(X\|\beta\|_{\mathbb R/\mathbb Z}))$ off the diagonal, so each off-diagonal row has absolute sum $O(T^2\log(2T)/X)$ by spacing. Bound coefficient products by the mean of their squares to finish (5).

Each block is uniformly bounded by (1). Thus interpolation ($|V_T|^p\le\|V_T\|_\infty^{p-2}|V_T|^2$ for $p\ge2$) and dyadic summation prove the claimed convergence on $U$. For integer samples $T\le Y$, (5) with $\epsilon=1/100$ gives $O(T^{-1/8})$, since $X\ge T^{4/3}$. Hence the portion above fixed cutoff $Q$ up to $Y$ tends uniformly to zero in interval $L^p$ as $Q\to\infty$, for every finite $p\ge1$. Each fixed truncation tends in distribution and moments to its profinite version by periodicity. Equation (3), bounded Lipschitz testing and the uniform higher-moment bounds now yield the stated weak and moment convergence on $[X,2X)$, hence on $1,\ldots,X$ by dyadic subdivision (the finitely small initial indices have vanishing weight).

The map $U\mapsto-1-U$ preserves uniform measure and negates every summand. The variance equals
$$
 \sum_{q,t\ge1} b(q)b(t)\frac{\gcd(q,t)^2-1}{3qt}.
$$
Indeed given the residue modulo $g=\gcd(q,t)$ the two residues are conditionally independent by CRT, and their respective conditional means for $\psi$ are $(2(U\bmod g)-g+1)/q$ and the same with denominator $t$. This gives the formula for finite truncations, then use $L^2$ convergence. Terms are nonnegative and the $q=t=4$ term is positive.

## 4. Signed large deviations

Given $U\equiv r\pmod M$, the conditional mean of $\psi_q(U)$ is $(2(r\bmod g)-g+1)/q$, $g=\gcd(q,M)$. Thus at $r=-1$ every mean is nonnegative; at $r=0$ each has the opposite sign. For $M=m!$, already the terms $q\le m$ give magnitude
$\sum_{q\le m} b(q)(1-1/q)=\alpha\log m+O(1)$.
Conditional expectations pass to the limit in $L^1$ for each fixed positive-probability event, proving unbounded support in both directions. In particular arbitrarily large fixed deviations on each side occur with positive lower natural density.

For quantitative extremes take $m=\lfloor\log X/(32\log\log X)\rfloor$ so $M=m!\le X^{1/32}$ for large $X$. On either progression inside $[X,2X)$, integers occupy $\asymp X/M$ sample positions. Up to $Q=X^{1/4}$ the average of each $\psi_q$ differs from the above conditional mean by $O(qM/X)$ since its progression period is $q/g$. The total error is $O(MQ/X)$ by (1). The remaining sum through $Y$ has unconditional interval $L^2$ norm $O(Q^{-1/8})$ by (5) and dyadic summation. Restricting its average to either progression costs at most a factor $O(\sqrt M)$ by Cauchy–Schwarz, still $o(1)$. The error in (3) is uniform. Hence one integer on the $-1$ progression has $D(n)\ge\alpha\log m-O(1)$ and one on the zero progression has $D(n)\le-\alpha\log m+O(1)$. Since $\log m\sim\log\log X$, assertion 3 follows.

## Finite audit

Run `python3 verify.py` (Python 3.9+, standard library). The two independent primitive-triple generators agree, the resulting 1,000 terms match [Rodrigo's b-file](https://oeis.org/A400884/b400884.txt) by normalized digest (directly compared during preparation), and exact rational tests cover (2) with common finite truncation, the progression means and the covariance formula. These tests do not establish the asymptotics.
