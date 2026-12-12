# The critical prefactor and the square-root count

Consider the [repeated-factor Eulerian transform](theorem.md)
$$
 P_n(x)=\sum_{j=1}^n\binom{n-1}{j-1}\frac{t^{n-j}}{j!}E_j(x),
 \qquad E_j(x)=\sum_{k=1}^j A(j,k)x^k,
$$
where $A(j,k)$ counts permutations with $k-1$ descents. This is **not** an ordinary or weighted Eulerian matrix square. The [transition](transition.md) and [critical upper bound](critical.md) leave open how many nonreal zeros occur at a fixed prefactor of $3^n/n$.

**Theorem.** Fix $\lambda>0$, take $t=\lambda\,3^n/n$, and put
$$
 K=\frac{3\cdot 2^{1/4}}{16}.
$$
Let $D_n$ count nonreal conjugate pairs with multiplicity.

* If $\lambda>K$, then for all sufficiently large $n$ all zeros are simple and real, one at zero and $n-1$ below $-1$.
* If $0<\lambda<K$, then
$$
 D_n\sim\frac{4}{3\pi\sqrt2}\sqrt{n\log(K/\lambda)}.
$$
  The same asymptotic holds counting only simple nonreal conjugate pairs.
* If $\lambda=K$, then $D_n=o(\sqrt n)$. The proof here does not decide eventual real-rootedness in this equality case.

The proof uses real sign changes to bound *all* nonreal pairs from above, and constructs enough distinct simple pairs to match that bound. No numerical zero counts are required.

## 1. Choosing the sign checkpoints

Write $B_j=L_j^{(1)}$ for the Laguerre polynomials and
$$
 y=(1-x)/t,\qquad V(y)=y e^{-y/2}B_{n-1}(y).
$$
By [exterior inversion](asymptotic.md), for $|x|>1$ the zeros of $P_n$ with their multiplicities are the zeros of
$$
 S_n(y)=\sum_{r\ge1} r x^{1-r}B_{n-1}(r y).
 \tag{1}
$$
Indeed the multiplying factor taking $P_n$ to $S_n$ is $nx/[t^{n-1}(x-1)^2]$. We use as checkpoints the $n$ positive zeros of $V'$. The $n$ simple zeros of $V$ on $[0,\infty)$, including zero, force one extremum in each bounded gap and another after the last zero since $V\to0$. This exhausts the degree of the polynomial
$$
 e^{y/2}V'=(1-y/2)B_{n-1}+yB_{n-1}'.
$$
Thus the checkpoints are simple and the signs of $V$ there alternate. Their reciprocals sum to $n-1/2$ by the constant and linear coefficients, so each is greater than $1/n$.

We need a polynomial lower bound at **all** checkpoints. The argument of [the critical bound, §1](critical.md) with its degree index replaced by $n-1$ gives
$$
 V''+Q V=0,\qquad Q=n/y-1/4,
 \qquad F=V^2+V'^2/Q,\qquad F(2n)\ge n/64
$$
for $n\ge4$, with $F$ nondecreasing and $QF$ nonincreasing on $(0,4n)$. Every checkpoint is below $4n$. A positive maximum or negative minimum above $4n$ contradicts the sign of $V''=-QV$, and at $4n$ it would contradict simplicity of the zero of $V'$. For $y\ge2n$ at a checkpoint, $V^2=F\ge n/64$. For $y\le2n$ there, $QV^2\ge n/256$, so $V^2\ge y/256$. Hence at every checkpoint
$$
 |B_{n-1}(y)|=e^{y/2}|V(y)|/y\ \ge\ e^{y/2}/(32\sqrt n).
 \tag{2}
$$

We record a tail bound for real checkpoints and complex neighborhoods. Write $Y=y+z$ with $y>0$ real and $|z|\le M$ for fixed $M$. The generating function
$$
 \sum_{j\ge0} B_j(rY)\xi^j=(1-\xi)^{-2}\exp[-rY\xi/(1-\xi)]
$$
on $|\xi|=a=1/(2r-1)$ gives, for $r\ge3$,
$$
 |B_{n-1}(rY)|\le C_M (2r-1)^n e^{y/2}.
$$
In fact the largest real part of $-\xi/(1-\xi)$ is $a/(1+a)=1/(2r)$ and $r a/(1-a)\le3/4$. Whenever $|1-tY|\ge t/(2n)$, the $r\ge3$ terms in (1) are therefore bounded in total modulus by
$$
 C_M e^{y/2}\sum_{r\ge3}r\left((\sqrt5)^n 2n/t\right)^{r-1}
 = O_M(e^{y/2-\eta n})
 \tag{3}
$$
for some $\eta>0$, since $2r-1\le5^{(r-1)/2}$. This applies with $z=0$ at every checkpoint, and for all bounded shifts when $y/n$ is near $8/3$.

At a checkpoint put $v=y/n$, $v_0=8/3$. If $v\notin[2,3]$, [the Gaussian estimate (3)](critical.md) bounds $|B_{n-1}(2y)|$ by
$2\cdot3^n e^{y/2-7n/2304}$. By (2)–(3) and $|x|\ge t/(2n)$, the first term gives the sign of (1) there for large $n$. The rest of the analysis takes place on $I=[2,3]$, or in a fixed neighborhood of $v_0$ strictly inside it.

## 2. Two uniform asymptotics

For $v\in I$ define
$$
 \theta=2\arcsin(\sqrt v/2),\quad
 c=\cot(\theta/2)=\sqrt{4/v-1},\quad
 f(v)=\theta+(v/2)c,\qquad k(v)=f'(v)=c/2,
$$
$$
 A(v)=\sqrt{2/(\pi c)},\qquad \psi_n(v)=nf(v)+\pi/4.
$$
Then uniformly on $I$ and for bounded complex $z$,
$$
 \frac{V(nv+z)}{-\sqrt n\,A(v)}
 =\cos(\psi_n(v)+k(v)z)+o(1).
 \tag{4}
$$
The assertion also holds after differentiating in $z$.

Here are details of the real and complex limits. Differentiating the exponential in the generating function gives the useful identity
$$
 B_{n-1}(Y)=-\frac nY[\xi^n]\exp[-Y\xi/(1-\xi)].
 \tag{5}
$$
For $Y=nv$ take the radial limit on the unit circle. The integrand before normalization is bounded by $e^{nv/2}$ inside the circle, so dominated convergence for each $n$ gives
$$
 V(nv)=-\frac{n}{2\pi}\int_{-\pi}^{\pi}
 \exp\{-in[\alpha+(v/2)\cot(\alpha/2)]\}\,d\alpha .
$$
The phase in brackets has two stationary points $\pm\theta$ with values $\pm f(v)$ and second derivatives $\pm c$. They are uniformly separated from each other and from $0,\pm\pi$ on $I$. Stationary phase therefore gives (4) at $z=0$, with each integral contribution
$\sqrt{2\pi/(nc)}\,e^{\mp i(n f(v)+\pi/4)}$.

For precision, this calculation is uniform even at the singular endpoint of the phase. Off fixed small neighborhoods of the moving stationary points use smooth cutoffs and integrate by parts on either side of zero; the reciprocal phase derivative extends smoothly with a double zero there and has uniformly bounded derivative away from the stationary neighborhoods. This gives $O(1/n)$. At either stationary point the signed square root of twice the absolute phase difference from its value there is a smooth local coordinate, with positive derivative $\sqrt c$ at the point. Cutoffs give smooth compactly supported amplitudes with uniformly bounded derivatives in that coordinate. The quadratic integral has the stated leading term by the Fresnel integral: subtract the value at zero times a smooth cutoff equal to one near zero; the remainder is the coordinate times a smooth function and costs $O(1/n)$ by integration by parts. The tails from replacing the cutoff by one likewise cost $O(1/n)$.

To pass to bounded complex shifts, the differential equation for $V(nv+z)$ has coefficient $Q(nv+z)=k(v)^2+O_M(1/n)$ for $|z|\le M$. Its solutions with initial data $(1,0),(0,1)$ at zero are
$\cos(kz)+O_M(1/n),\sin(kz)/k+O_M(1/n)$, including their first derivatives. This follows by integrating the first-order system along segments and applying the bounded-coefficient Gronwall estimate to the difference. Take the additional real sample at $z=1$. The real-axis estimate just proved applies on a slightly larger compact interval inside $(0,4)$ as well, so $f'=k$ gives the normalized value $\cos(\psi_n+k)+o(1)$ there. Since $\sin(k)/k$ is bounded away from zero, the normalized initial derivative is $-k\sin\psi_n+o(1)$. This proves (4) with its derivative.

For the second term restrict to a small fixed closed neighborhood $J$ of $v_0$ inside $(2,3)$. Let $a=a(v)$ be the unique root in $(0,1)$ of $2va=(1+a)^2$, and put
$$
 d=\frac{1-a}{1+a}=\sqrt{1-2/v},\qquad
 g(v)=-\log a+\frac{2va}{1+a},\qquad g'(v)=\frac{2a}{1+a}.
$$
Uniformly for $v\in J$ and bounded complex $z$,
$$
 B_{n-1}(2(nv+z))
 =\frac{(-1)^{n-1}e^{ng(v)+g'(v)z}}{2v\sqrt{2\pi n d}}\,(1+o(1)).
 \tag{6}
$$
Indeed in (5) integrate on $\xi=-a e^{i\alpha}$. The exponent multiplying $n$, apart from $-\log a$ and the factor $(-1)^n$, is
$$
 \frac{2va e^{i\alpha}}{1+a e^{i\alpha}}-i\alpha.
$$
At zero its first derivative vanishes and second derivative is $-d$. Its real part drops by at least a uniform positive constant times $\alpha^2$ on $[-\pi,\pi]$ by the angular identity of [the Gaussian estimate](critical.md), since $a$ stays in a compact subinterval of $(0,1)$. Thus scaling $\alpha$ by $1/\sqrt n$ gives the Gaussian integral with error $o(1)$ after normalization, uniformly by Taylor expansion on bounded rescaled intervals and the Gaussian bound on their tails. The remaining exponential from $z$ is uniformly bounded and tends on this scale to $e^{g'(v)z}$. Finally $-n/[2(nv+z)]\sim-1/(2v)$, proving (6).

## 3. The ratio and the upper count

Multiply (1) at $Y=nv+z$ by $-Y e^{-Y/2}/(\sqrt n A(v))$. The first term is (4). The second, by (6), becomes
$$
 (-1)^{n-1}\frac{K(v)}{\lambda}
 \exp\!\{n H(v)+(g'(v)-1/2)z\}\,(1+o(1)),
 \qquad K(v)=\frac1{2v}\sqrt{\frac c d},\quad
 H(v)=g(v)-v/2-\log3 .
 \tag{7}
$$
Indeed $-Y/(1-tY)\sim1/t$ and $A(v)\sqrt{2\pi d}=2\sqrt{d/c}$. The remaining terms are $o(1)$ by (3). At $v_0$, $a=1/3$, $c=1/\sqrt2$, $d=1/2$, and
$$
 K(v_0)=K,\qquad H(v_0)=H'(v_0)=0,\qquad
 H''(v)=-1/(v^2d),\qquad H''(v_0)=-9/32 .
$$
In particular $H$ has its strict maximum zero there.

At checkpoints in $I$ the first normalized term is of modulus $1+o(1)$, uniformly, because (4) and $V'=0$ give $\sin\psi_n=o(1)$. On $I$ outside the interior of $J$ the second is exponentially small by the same Gaussian estimate used after (3), since $|v-v_0|$ is bounded below. On $J$ the limsup of its maximum modulus is at most $K/\lambda$ by (7), continuity and the strict maximum of $H$. This proves sign retention at every checkpoint if $\lambda>K$. Their $n-1$ intervening intervals each contain a distinct real zero with $x<-1$; with the origin these exhaust the degree and establish simplicity.

For $0<\lambda\le K$, put
$$
 W=\frac83\sqrt{\log(K/\lambda)},\qquad k_0=k(v_0)=1/(2\sqrt2).
$$
For each fixed $\epsilon>0$ all checkpoints retain their signs for large $n$ except possibly those with
$$
 |y-nv_0|\le (W+\epsilon)\sqrt n.
 \tag{8}
$$
Indeed for $w=(y-nv_0)/\sqrt n$ in a bounded interval the magnitude in (7) at $z=0$ tends uniformly to
$$
 R(w)=(K/\lambda)\exp(-9 w^2/64),
$$
strictly below one for $|w|\ge W+\epsilon$. For unbounded $|w|$ in $J$, $H(v)\le -c_1(v-v_0)^2$ with $c_1>0$, so the bound is uniformly small by taking the bounded interval sufficiently large.

The number of checkpoints in (8) is
$$
 m=\frac{2k_0(W+\epsilon)}{\pi}\sqrt n+o(\sqrt n).
$$
To see this take a continuous argument of $V-iV'/k_0$ on that interval. It never vanishes by uniqueness for the differential equation, and its argument derivative is
$$
 \frac{Q V^2+V'^2}{k_0(V^2+V'^2/k_0^2)}
 =k_0+o(1)
$$
uniformly. Checkpoints occur exactly at multiples of $\pi$. Removing the consecutive block of $m$ such checkpoints costs at most $m+1$ sign changes. Counting remaining real roots and the origin shows $D_n\le(m+1)/2$. Letting $\epsilon\downarrow0$ yields
$$
 \limsup D_n/\sqrt n\le k_0 W/\pi .
$$
In particular the equality case has the claimed sub-square-root bound.

## 4. Matching lower count by simple pairs

Suppose $\lambda<K$ and $0<\epsilon<W$. Select real $y=nv$ with
$$
 |y-nv_0|\le (W-\epsilon)\sqrt n,\qquad
 \psi_n(v)=j\pi,\quad j\equiv n\pmod 2 .
$$
There are $(k_0(W-\epsilon)/\pi)\sqrt n+o(\sqrt n)$ such centers since the derivative in $y$ is $k(v)=k_0+o(1)$. They have mutual spacing at least $\pi/k_0$ for large $n$. For $Y=y+z$, multiply the normalized sum from §3 by $(-1)^n$. Equations (3)–(7) give uniformly on each fixed disk in $z$
$$
 \cos(k_0 z)-R(w)+o(1),
$$
since $g'(v)\to1/2$. Here $R(w)$ ranges in a compact subinterval of $(1,\infty)$. The limiting comparison functions have simple zeros at
$$
 z=\pm i\,\operatorname{arcosh}(R(w))/k_0.
$$
The other zeros are their translates by nonzero integer multiples of $2\pi/k_0$. Hence there is a common positive radius, less than $\pi/(4k_0)$ and less than half the smallest displayed positive imaginary height, such that the two circles centered at these zeros enclose just their respective simple zero and the comparison function has a uniform positive lower modulus on the circles, by compactness. All these circles lie in a fixed bounded shift disk. Rouché's theorem gives exactly one zero counting multiplicity in each, and the disks in $Y$ for different real centers are disjoint. The changes of variable and normalizations are nonsingular there. Conjugation therefore gives a distinct simple nonreal pair per center. Letting $\epsilon\downarrow0$ proves the matching lower bound even for simple pairs. Finally $k_0 W/\pi=(4/(3\pi\sqrt2))\sqrt{\log(K/\lambda)}$, as stated.

Run `python3 -B prefactor-check.py` (SymPy 1.14.0) for supplementary exact checks of the polynomial identities, saddle derivatives, curvature and constants. The uniform limits and counts are proved analytically above.
