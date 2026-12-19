# Faster edge density on the reflected grid

Use the [standardized switch model](../2026-12-19-delay/README.md) and the companion proof [A reflected grid trades linear pole overhead for peak delay](mirror.md). Write $d$ for determinant poles counted with multiplicity and $D$ for peak proper delay. Let $d_{\min}(\varepsilon)$ be the least pole count for $R\ge1-\varepsilon$ without a delay ceiling and $L=\log(1/\varepsilon)$.

**Proposed bound.** There is a constant $0<C<2.24267$ such that, for every fixed $\eta>0$, switches with $R\ge1-\varepsilon$ can attain
$$
 \boxed{\begin{aligned}
 d &=d_{\min}(\varepsilon)+\eta L+o(L),\\
 \lim_{\varepsilon\downarrow0}\varepsilon D^2
  &=\frac{C}{1-\exp(-\pi^2\eta/2)} .
 \end{aligned}}
$$
Consequently $\limsup_{D\to\infty}D^2(1-\mathcal R(D))\le C<2.24267$ at free rational order. The first two orders of the pole count and the order of the delay are necessary separately. No optimality claim is made about the constant or the overhead tradeoff.

The construction changes the initial quantile positions and raises the slope of the limiting density. A cap ensures that the additional cumulative mass still has the required large-scale behavior. The proof of the new numerical bound uses only the rational grid parameters and the replay **check_grid.py**.

## 1. Grid and asymptotics

For fixed $B$, large $M$ and $b=\log M-B$ use
$$
 \rho(v)=\frac{2v+\min(v,b)}{\pi^2},\qquad 0\le v\le M .
$$
Reflect at $M$, and extend by zero outside $[0,2M]$. Let $H$ be its integral from $-\infty$. Select $M$ so $m=H(M)$ is an integer. Here
$$
 \pi^2m=M^2+Mb-b^2/2.
$$
This is strictly increasing for large $M$, and successive admissible values of $M$ have differences tending to zero.

Before reflection, choose the quantiles $v_i=H^{-1}(i)$ for $13\le i\le m$. For the first twelve use the following fixed values both in this grid and its limit:
$$
\begin{array}{rrrr}
 2.48638593&3.58089555&4.40986045&5.10513898\\
 5.71605529&6.26745453&6.77394789&7.24499469\\
 7.68713626&8.10511993&8.50252125&8.88211650.
\end{array}
$$
These are increasing, with last value below $V_{13}=\pi\sqrt{26/3}$. For $i\ge13$ the limiting positions are $V_i=\pi\sqrt{2i/3}$, and $v_i\ge V_i$ with equality eventually for each fixed $i$.

Use $a_i=\operatorname{sech}(M-v_i)$, and the same rational switch as in the reflected-grid paper,
$$
 P=x^2\prod_{i=1}^m((1+a_i)x^2-(1-a_i)),\qquad
 Q=\prod_{i=1}^m((1+a_i)-(1-a_i)x^2),\qquad
 W=\frac{Q^2}{P^2+Q^2}.
$$
The lower spectral factor $\Delta$ of $P^2+Q^2$ gives the commuting block with entries $iQ/\Delta$ on the diagonal and $P/\Delta$ off it, with the through links assigned power $W$. There is one central $a_i=1$. The count is $d=4(m+1)$ and
$$
 \pi\sqrt d=2M+\log M-B+o(1).
$$

Here are the precise changes in the asymptotic estimates of the companion proof. Set $f(t)=\log\coth(t/2)$ for positive $t$, $f(0)=+\infty$, and
$$
 S_M(u)=\sum_{i=1}^m[f(|u-v_i|)+f(2M-u-v_i)],\qquad
 S(u)=\sum_{i\ge1} f(|u-V_i|).
$$
The new density is still 1-Lipschitz. Thus $S_M(u)\ge\pi^2\rho(u)/2-O(1)$ on $0\le u\le M$ by the same quantile comparison. For clarity, first apply that proof to the unedited grid. On $u\ge12$ the twelve removed quantiles and their reflections contribute a bounded amount, since their unedited positions are eventually $\pi\sqrt{2i/3}<9$. For $u<12$ use nonnegativity and bounded density. On $[M^{2/3},M-M^{2/3}]$ the density still has slope $2/\pi^2$ throughout a growing neighborhood. The edits and reflections perturb the unedited sum there by $o(1)$, and the local expansion of the companion proof gives
$$
 S_M(u)=\pi^2\rho(u)/2-\log(2|\sin(\pi H(u))|)+o(1)
$$
uniformly off exact hits, extending to the hits after exponentiation with multiplier $-2$.

For the transformed exterior energy $e^{u-M}=(x-1)/(x+1)$, the moment error after multiplication by $e^{2M}$ is now dominated on $0\le u\le M$ by a constant times $\max(e^{-u},e^B/M)$. This follows from $e^{2u-\pi^2\rho(u)}$. The region $u<0$ retains the integrable bound proportional to $e^{2u}$. For fixed $u$, $S_M(u)\to S(u)$ by $v_i\ge V_i$ and the vanishing reflected tail. The central portion and terminal strip therefore give the same asymptotic decomposition as before,
$$
 I=\int_{\mathbb R}\frac{e^{2u}}{1+e^{2S(u)}}\,du,\qquad
 e^{2M}(1-R)\longrightarrow 24I+48e^B.
$$
Specifically the integral up to $M^{2/3}$ contributes $24I$ by first truncating at fixed positive $u$ and bounding the remaining integral by the displayed envelope. On the interior interval $e^{2u-2S_M}=4e^B\sin^2(\pi H(u))(1+o(1))/M$ and the oscillatory square has mean $1/2+o(1)$. The terminal strip costs $O_B(M^{-1/3})$.

Define $Y_j$ by $\Psi(Y_j)=(j-1/2)\pi$, where
$$
 \Psi(y)=2\sum_{i\ge1}\arctan(ye^{-V_i}),\qquad
 A=\sum_{j\ge1,\ j\ {\rm odd}}1/Y_j.
$$
The proper-delay calculation gives $e^{-M} D\to A$. Indeed, in the companion proof the required facts about the positions are $v_i\to V_i$ for fixed $i$, $v_i\ge V_i$, and $O(1+t)$ limiting positions per unit interval $[t,t+1]$. All hold here. Thus the scaled positive pole heights converge to $Y_j$, with a summable bound on the reciprocal heights. At the positive edge the larger scalar channel contains the odd-indexed peaks. The scaled peak and scaled value at one have the same limit $A$, including standardization.

Finally select the first admissible large $m$ attaining the prescribed loss. Consecutive loss ratios tend to one by the moment equivalent and the spacing of $M$, so $2M=L+\log(24I+48e^B)+o(1)$. Subtracting the fixed-order minimum $\pi\sqrt{d_{\min}}=L+\log L+\log24+o(1)$ gives
$$
 \frac{d-d_{\min}}{L}\to\frac{2}{\pi^2}\log(1+I/(2e^B)).
$$
Use $e^B=I/[2(e^{\pi^2\eta/2}-1)]$ to obtain the theorem with $C=24A^2 I$. For free order, at fixed $\eta$ choose $\varepsilon$ equal to any strictly larger constant than the displayed delay limit divided by $D^2$. Then let that constant decrease to the limit and $\eta\to\infty$ successively. There is no uniformity assumption in $\eta$.

## 2. Enclosing the delay constant

Run `python3 check_grid.py` with assertions enabled. The program uses integer and rational operations and correctly rounded decimal exponentials. It proves $C<2.24267$ as follows.

For $t\ge12$ the counting function of the limiting positions is $\lfloor3t^2/(2\pi^2)\rfloor$. In particular
$$
 \sum_{V_i>t}e^{t-V_i}
 \le \int_0^\infty e^{-s}\left[1+\frac{3}{2\pi^2}(2ts+s^2)\right]ds
 \le 2+0.31 t .
$$
Thus the first 410 positions through 52 suffice for an upper phase bound with omitted sum at most $19e^{-52}$ before multiplication by $2y$. Also, for $r\ge25$,
$$
 \#\{j:Y_j\le e^r\}\le\tfrac12+\Psi(e^r)/\pi
 \le\tfrac12+3r^2/(2\pi^2)+(2/\pi)(2+0.31r)\le1+r^2 .
$$
The list `logs` gives 49 lower witnesses for $10^8\log Y_{2j+1}$, $0\le j\le48$. Verify $\Psi(e^t)<(2j+1/2)\pi$ at each listed $t$. The last witness equals $25$ in unscaled log units. Sum the first 48 reciprocal bounds and add $\int_{25}^\infty(1+r^2)e^{-r}dr$ for the tail. This gives $A<0.19031073$.

All logarithmic positions are enclosed on the integer scale $S_*=10^{70}$. Machin's alternating series bounds $\pi$ to one unit at this scale. Integer square roots then give the unedited positions to less than 25 units. Each exponential of an exact decimal argument is rounded at precision 96 and enlarged by one adjacent decimal on either side. The floor on scale $S_*$ is used only when both enlarged endpoints have the same floor. For the phase, round the exponential numerator up and the denominator down. Reduce each arctangent to an argument between zero and $1/2$ by the reciprocal and $\pi/4$ identities. The 20-term alternating sum has positive omitted term at most $1/(41\cdot 2^{41})$. Fixed-point power multiplication by a number in $[0,1]$ adds less than one unit of error at each step, so the allowance of 1000 units covers all term and division roundings.

## 3. The integral tail

On $u<-16$ use the bound $e^{-32}/2$ for the integral. For $u\ge32$ set $p=3u/\pi^2>9.7$, $r_j=(j-3u^2/(2\pi^2))/p$. The regular-grid estimate in the reflected-grid paper gives
$$
 \sum_{j\in\mathbb Z} f(|r_j|)\ge\pi^2p/2-\log2-1/(3p).
$$
For $|r_j|\le p/2$ all the indices exceed 12 and correspond to unedited positions. On the right the increasing density makes the true distance no larger than $r_j$. On the left, put $s=|r_j|$. The mass on $[u-1.11s,u]$ is $1.11ps-3(1.11s)^2/(2\pi^2)\ge ps$. Thus $q=u-V_j\le1.11s$ and $q-s=3q^2/(2\pi^2p)\le0.19s^2/p$. Convexity of $f$ bounds the short-grid loss by $0.19$ times the shifted Riemann sum of $s^2/\sinh s$ of mesh $1/p$ on the positive ray. This sum is at most $4.375+2.45/p$ by the integral and variation bounds of the companion paper. The dropped grid tail is at most $6(1+p)e^{-p/2}$ by geometric decay. Together with $1/(3p)$ the total error is below 2 for $p\ge9.7$. Therefore
$$
 S(u)\ge 3u/2-\log 2-2,\qquad
 \int_{32}^{\infty}\frac{e^{2u}}{1+e^{2S(u)}}\,du\le4e^{4-32}.
$$

## 4. The finite integral

Omitting all factors after $V_{410}$ increases the positive integrand. The resulting function is
$$
 g(u)=e^{2u}\frac{P_0(u)^2}{1+P_0(u)^2},\qquad
 P_0(u)=\prod_{i\le410}\tanh((u-V_i)/2).
$$
Use the analytic extension to each disk of radius one centered on $[-16,32]$. For $z=x+iy$ there,
$$
 |\tanh((z-V_i)/2)|^2=
 \frac{\cosh(x-V_i)-\cos y}{\cosh(x-V_i)+\cos y}<1 .
$$
Choose the nearest $V_i$ at distance $h$. Since $\cos y>1/2$, $1/(1-|P_0|^2)\le \cosh h+1$. For $0\le x\le33$, $h<3$ by the checked positions and spacings. For $-17\le x<0$, $h<20$. Thus $|g(z)|<10^{31}$ on these disks. Cauchy's estimate gives $|g^{(40)}(u)|/40!\le10^{31}$.

Integrate the degree-39 interpolating polynomial on each panel of length $1/8$ with 40 equally spaced closed nodes. The product of distances to the nodes is at most $39!/(39\cdot8)^{40}$, since in spacing units on the interval from $i$ to $i+1$ the product is bounded by $(i+1)!(39-i)!\le39!$. Hence the absolute integration error is at most
$$
 48\cdot10^{31}\frac{39!}{39^{40}8^{40}}.
$$
The weights are exact rational integrals of the Lagrange basis on a unit panel. Their absolute sum is checked below $10^{12}$.

At real nodes, compute each factor as $(x-b)/(x+b)$ with $x=e^u$, $b=e^{V_i}$. The exponential enclosures and integer floors give relative errors below $10^{-62}$ for $x$ and $100/S_*$ for $b$, using $x\ge e^{-16}$, $b>1$. The code encloses the nonterminating decimal node arguments between adjacent decimals before exponentiating. The hyperbolic tangent has derivative bounded by one on the real line, so each factor changes by at most $3\cdot10^{-62}$ by the logarithmic form. All factors have modulus at most one. Each multiplication has a further floor error below $1/S_*$. The real function $p^2/(1+p^2)$ is one-Lipschitz. Using $x^2\le e^{64}$ and including the rounding of $x^2$ and final division gives a total node error below $10^{-24}$. Thus the integrated rounding error is at most $48\cdot10^{12}\cdot10^{-24}$. Adding the tails and interpolation error proves $I<2.580038$. The script uses the unrounded rational upper bounds for the final comparison. See **check_grid.txt** for the replay output.

## 5. How the positions were chosen

The optional script **tune_grid.py** uses NumPy and SciPy for a finite floating-point search. Let $z_j=\log Y_j$, $w(u)=(1+e^{2S(u)})^{-1}$. For an edited position $V_i$ the gradients used are
$$
 \frac{\partial I}{\partial V_i}
 =-2\int_{\mathbb R}\frac{e^{2u}w(u)(1-w(u))}{\sinh(u-V_i)}\,du,
 \qquad
 \frac{\partial z_j}{\partial V_i}
 =\frac{\operatorname{sech}(z_j-V_i)}
 {\sum_k\operatorname{sech}(z_j-V_k)} .
$$
The first formula follows by differentiating the integrand. Its apparent singularity is removable because $w$ vanishes quadratically at the edited point. For positions in a small compact neighborhood one can use the same large-$u$ tail bound from Section 3, since all the local quantiles there have indices larger than twelve. The negative tail is bounded using $e^{2u}$. The second formula follows by implicit differentiation of the strictly increasing phase. Its values lie in $[0,1]$, so differentiating the sum $A=\sum_{j\ {\rm odd}} e^{-z_j}$ is justified by the reciprocal-height bound, uniform for the finite edits under consideration.

The search keeps 400 positions, integrates over $[-22,24]$ and uses the corresponding truncated collection of phase roots. It adjusts the twelve initial coordinates with a quasi-Newton method. The recorded example in **tune_grid.txt** gives a diagnostic coefficient near $2.24266154$ and a small truncated gradient. The proof uses the displayed eight-decimal grid and the independent bounds in Sections 2–4. It requires neither convergence of the search nor a claim that the positions are optimal.
