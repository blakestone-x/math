# A duplicate-frequency penalty and Jovovic's partition asymptotic (A403226)

**Source and scope.** [OEIS A403226](https://oeis.org/A403226), Vladeta Jovovic, December 4, 2026, counts ordinary unordered partitions of $2n$ in which the **distinct positive multiplicities** sum to $n$. The indexed entry explicitly conjectures the equivalent and constant below; the prediction is Jovovic's, not ours. The entry lists a term table, not a proof. Targeted searches for the identifier, constant and statistic did not locate a prior derivation of the equivalent; this is not a priority claim. In particular, we do not address the composition analogue A403228.

Let $a(n,k)$ count partitions of $n+k$ whose distinct multiplicities sum to $k$. Write $p(n)$ for the ordinary partition number. Put

$$
t=\pi/\sqrt{6n}, \qquad b=\tfrac12\log(1/t)-\tfrac32(1-\gamma)
$$

where $\gamma$ is Euler's constant. We prove, for any positive integers $k=k(n)$ with $tk/\log(1/t)\to\infty$,

$$
a(n,k)\sim p(n)e^{-b}\sim
\frac{\sqrt\pi\, e^{3(1-\gamma)/2}}{4\,2^{1/4}3^{3/4}}\,
n^{-5/4} e^{\pi\sqrt{2n/3}}.
$$

This includes $k=n$, with constant $0.30820228959781559073\ldots$. The second equivalent uses [Hardy and Ramanujan (1918)](https://doi.org/10.1112/plms/s2-17.1.75). We prove the local estimate needed for the first one below.

## 1. The transformed count

For an ordinary partition with part frequencies $X_j$ ($j\ge1$), define

$$
N=\sum jX_j,\quad L=\sum X_j,\quad
D_m=\#\{j:X_j=m\}\ (m\ge1),\quad
S=\sum_{m\ge1}m\,1_{D_m>0},\quad R=L-S.
$$

For any fixed nonnegative integer $r$, let $B_r(n)$ count partitions with $N+rR=n$. Our stronger family of estimates is

$$
B_r(n)\sim p(n)e^{-rb}.
$$

To link $B_1$ to $a(n,k)$, remove all $u$ ones from a partition counted by $a(n,k)$ and decrease each other part by one. Its image has $N+L+u=n+k$. If $u>0$ and $D_u=0$, then $k=S+u$ and $N+R=n$; otherwise $k=S$ and $N+R+u=n$. Conversely these conditions reconstruct the original by increasing each part and adjoining $u$ ones. For $L<k/2$ the second case is impossible, and every image with $N+R=n$ has exactly one lift, since $u=k-S>L$. In the exceptional range $L\ge k/2$, each image with $N\le n$ has at most one lift for fixed $n,k$ by the total-size equation.

Use independent geometric variables with
$\Pr_t(X_j=m)=(1-e^{-tj})e^{-tjm}$ for $m\ge0$. Each partition has probability $e^{-tN}/Z$, with $Z=\prod_{j\ge1}(1-e^{-tj})^{-1}$. Conjugation preserves this law and interchanges length and largest part, so $\Pr_t(L\ge k/2)\le e^{-tk/2}/(1-e^{-t})$. Hence

$$
|a(n,k)-B_1(n)|\le Ze^{tn}\frac{e^{-tk/2}}{1-e^{-t}}
=o(Ze^{tn}t^A)
$$

for every fixed $A$. It remains to compare

$$
B_r(n)/(Ze^{tn})=\mathbb E_t[e^{-rtR}1_{\{N+rR=n\}}]
$$

to $p(n)/(Ze^{tn})=\Pr_t(N=n)$. Below all probabilities and expectations use this geometric law.

## 2. The penalty and the constant

We show $tR-b\to0$ in probability, and for every fixed $s\ge0$,

$$
e^{s(b-tR)}\longrightarrow 1 \quad\text{in }L^1.
\tag{1}
$$

Write $f(x)=(e^x-1)^{-1}$. The expected occupancy
$\lambda_m=\mathbb E D_m=f(tm)-f(t(m+1))$ is at most $1/(tm^2)$ since $-f'(x)=1/(4\sinh^2(x/2))\le x^{-2}$. For fixed $Y>0$ put $M=\lfloor Y/\sqrt t\rfloor$ and $R_M=\sum_{m\le M}m(D_m-1_{D_m>0})$. Independence over $j$ gives $\mathbb E\binom{D_m}{2}\le\lambda_m^2/2$, so
$\mathbb E[t(R-R_M)]\le\sum_{m>M}tm\lambda_m^2/2=O(Y^{-2})$ as $t\to0$.

Telescoping and $f(x)=1/x+O(1)$ near zero give

$$
t\sum_{m\le M}m\lambda_m
=t\sum_{m\le M} f(tm)-tM f(t(M+1))
=\tfrac12\log(1/t)+\log Y+\gamma-1+o(1).
$$

For $y=m\sqrt t$ bounded away from zero and at most $Y$, $\lambda_m=y^{-2}+o(1)$ uniformly by the derivative formula, and $\max_j\Pr(X_j=m)\le\max_{x\ge0}xe^{-mx}=1/(em)$. Thus the product of avoidance probabilities is $\exp(-y^{-2})+o(1)$ uniformly there, by expanding its logarithm. The interval $y<\eta$ contributes at most $O(\eta^2)+o(1)$ to the next sum. Riemann summation yields

$$
t\sum_{m\le M}m\Pr(D_m>0)\to I(Y)=\int_0^Y y(1-e^{-1/y^2})\,dy.
$$

With $a=Y^{-2}$, integration by parts gives
$2I(Y)=(1-e^{-a})/a+\int_a^\infty e^{-u}du/u=1-\gamma+2\log Y+o(1)$ as $Y\to\infty$ (integrate $e^{-u}\log u$ and use $\Gamma'(1)=-\gamma$). Consequently
$\lim_{Y\to\infty}\lim_{t\to0}(\mathbb E[tR_M]-b)=0$.

Here is a quantitative lower-tail check, needed because the weights in (1) can grow polynomially. Fix $Y$ and any $\epsilon>0$. The first term of $tR_M$ is the sum of independent $tX_j1_{X_j\le M}$, each in $[0,tM]$, with summed variances at most
$t^2\sum_{m\le M}m^2\lambda_m\le tM$. Bernstein's inequality gives probability $O_{\epsilon,Y}(\exp(-c_{\epsilon,Y}/\sqrt t))$ for deviations larger than $\epsilon$. Infinite sums follow by finite truncation and convergence in mean.

For its second term $t\sum_{m\le M}m1_{D_m>0}$, discard $m\le\eta/\sqrt t$ with $\eta>0$ sufficiently small for deterministic error below $\epsilon/8$. In the remaining range ignore indices $j>J=\lceil t^{-3/4}\rceil$. The chance this changes anything is at most
$\sum_{j>J} e^{-j\eta\sqrt t}=O_\eta(t^{-1/2}e^{-\eta t^{-1/4}})$, and the entire term is bounded by $tM(M+1)/2$, so the change of mean tends to zero too. Changing one of the first $J$ variables changes the truncated term by at most $2tM$. The bounded-differences inequality thus gives tail $2\exp(-c_{\epsilon,Y}t^{-1/4})$ for deviations from its mean by $\epsilon/2$, since $J(2tM)^2=O_Y(t^{1/4})$. Together these estimates show that deviations of $tR_M$ from its mean by any fixed positive amount have probability smaller than every power of $t$.

Choose $Y$ large enough for the limiting mean error to be smaller than $\epsilon/2$. Since $R\ge R_M$, $\Pr(tR<b-\epsilon)=o(t^A)$ for every fixed $A$. For the upper tail the limsup is $O(1/(\epsilon Y^2))$ by the discarded expectation and Markov's inequality, hence zero by letting $Y$ increase. This proves convergence in probability. On the lower-tail event the exponential in (1) is at most $e^{sb}=O_s(t^{-s/2})$; off that event it is bounded by $e^{s\epsilon}$. This proves (1).

## 3. A weighted lattice estimate

Write $W=e^{r(b-tR)}$, $H=N+rR$, and $\Phi(\theta)=\mathbb E[W e^{i\theta(H-n)}]$. For fixed real $z$,

$$
\Phi(t^{3/2}z)\to e^{-Vz^2/2},\qquad V=\pi^2/3.
\tag{2}
$$

Indeed (1) lets us replace $W$ by one with $o(1)$ additive error, and $t^{3/2}R\to0$ in probability, so it suffices to consider $N$. We have

$$
\mathbb E N=t^{-2}\pi^2/6+O(t^{-1})=n+O(t^{-1}),\qquad
t^3\operatorname{Var}N\to \int_0^\infty x^2(-f'(x))\,dx=V.
$$

These follow by Riemann sums, using monotonicity of $xf(x)$ for the mean error, and expanding $f(x)=\sum_{\ell\ge1}e^{-\ell x}$ in the integrals. The centered third absolute moments of $jX_j$ sum to $O(t^{-4})$: the raw third moments are bounded by $6j^3 e^{-tj}/(1-e^{-tj})^3$, with the scaled integrand bounded at zero and exponentially decaying up to a polynomial. Centering costs at most a constant factor. Thus the Lyapunov ratio is $O(\sqrt t)$ and the normal limit follows (one can truncate at $j\le t^{-2}$ with exponentially small tail).

We now show that no other Fourier arcs contribute at order $t^{3/2}$. Uniformly for $|\theta|\le\pi$,

$$
|\Phi(\theta)|\le C_r\exp\left(-c_r\min\{\theta^2/t^3,1/t\}\right).
\tag{3}
$$

Take the block $I=\{j:1/t\le j\le2/t\}$. Reveal everything outside this block and within it reveal whether $X_j\in\{0,1\}$, revealing the exact value if not. The unrevealed set $U$ has independent membership indicators of probabilities $1-e^{-2tj}$ bounded below by an absolute constant. The conditional unrevealed variables are independent Bernoulli with odds $e^{-tj}$.

Let $R_0$ denote the penalty with all unrevealed variables set to zero. Replace $R$ temporarily by
$\widetilde R=R_0+\sum_{j\in U}X_j$. This is exact whenever some site outside $I$ has multiplicity one; otherwise it overcounts by at most one. The exceptional event has probability $O(e^{-c/t})$ by considering independent sites $3/t\le j\le4/t$, each having probability bounded away from zero of multiplicity one. Since both weights are at most $e^{rb}$, this substitution in weight and phase costs $O_r(t^{-r/2}e^{-c/t})$, uniformly in $\theta$.

With $\widetilde W=e^{r(b-t\widetilde R)}$, let $A$ be its conditional mean given the revealed information. After normalizing by $A$, the conditional weighted law on $U$ has Bernoulli odds $e^{-t(j+r)}$, hence success probabilities bounded away from zero and one for fixed $r$ and small $t$. The frequency coefficient for each such variable in $N+r\widetilde R$ is $j+r$. By $|1-p+pe^{ix}|^2=1-4p(1-p)\sin^2(x/2)$, the absolute conditional transform is bounded by

$$
A\exp\left(-c_r\sum_{j\in U}\sin^2((j+r)\theta/2)\right).
$$

Crucially, $\mathbb E A^2\le\mathbb E\widetilde W^2\le\mathbb E W^2=1+o(1)$ by Jensen and (1) with $s=2r$. Cauchy–Schwarz and independent membership therefore bound the averaged transform in modulus by
$C_r\exp(-c'_r\sum_{j\in I}\sin^2((j+r)\theta/2))$, using $1-e^{-cx}\ge(1-e^{-c})x$ on $[0,1]$. This step does not assume independence between $A$ and $U$.

For $|\theta|\le t/4$ the sine-square sum is $\gg\theta^2/t^3$ by the small-angle bound. For $t/4\le|\theta|\le 20t$ its product with $t$ converges uniformly, with $v=|\theta|/t$, to $\int_1^2\sin^2(vx/2)\,dx$, positive on this compact interval of $v$. Finally, for $20t\le|\theta|\le\pi$ the geometric sum gives a lower bound $|I|/2-1/(2|\sin(\theta/2)|)\ge |I|/2-\pi/(2|\theta|)\gg1/t$. Absorbing the exponential substitution error proves (3).

By integer Fourier inversion, (2) and (3),

$$
\mathbb E[W1_{\{H=n\}}]\sim \frac{t^{3/2}}{\sqrt{2\pi V}}.
$$

In detail, restrict first to $|\theta|\le t$, rescale by $t^{3/2}$, and use the integrable Gaussian bound in (3); the remaining integral is $O(e^{-c_r/t})$. Taking $r=0$ gives precisely the same equivalent for $\Pr(N=n)$. Dividing and undoing the normalization proves the claimed family $B_r(n)$, and Section 1 now proves the two-parameter result. $\square$

## Finite verification

Run `python3 check.py` without optimization. The two independent enumerations check all 703 pairs $n,k\ge0$ with $n+k\le36$. The transformed recursion checks all 54 terms displayed in the indexed OEIS entry, including the empty partition. For $k>n$ only the new-multiplicity lift is possible since $S\le N\le n$, hence $a(n,k)\le B_1(n)$; for $k>2n$ every image lifts. The checker samples these two bounds and evaluates the constant. These finite checks are not the asymptotic proof.
