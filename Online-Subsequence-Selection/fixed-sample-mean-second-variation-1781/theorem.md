# A moving-cutoff correction to the optimal online increasing-subsequence mean

## 1. Results

Observe $n$ independent uniform marks in $(0,1)$ sequentially, retaining a strictly increasing subsequence by irrevocable decisions. Write $V_n(x)$ for the optimal expected number of additional retentions from last mark $1-x$, $0\le x\le1$. Let $v(t)$ be the optimal initial mean for a rate-one Poisson arrival process over known time $t$, where the count is not announced. These are different optimization problems. Set
$$
 s=nx,\qquad z=\sqrt{s},\qquad h=1/\sqrt2,\qquad
 \kappa=\sqrt2/8,\qquad L=1+\log z\quad(z\ge1).
$$
All logarithms are natural. For the proofs and definitions of earlier constants we use:

* [M: fixed versus Poisson mean, 1741](https://github.com/blakestone-x/math/blob/a4c371eb36ae85f7b3c44e598de0025c1bab1e5f/Online-Subsequence-Selection/fixed-sample-poisson-clock-mean-1741/theorem.md), SHA-256 aa687c4bfac77e50d61d958acc070692609ee7b5a9b3f5d2d8386f12378685b2, especially the Bellman equations, localization (9), delay lemma (11) and estimates (13)–(14).
* [F: first variation, 1758](https://github.com/blakestone-x/math/blob/6e7f9e4f24fe904c1574a118b0a491326da8583d/Online-Subsequence-Selection/fixed-sample-mean-second-logarithm-1758/theorem.md), SHA-256 748ac5d3da989f1a5eabd92984805cc802359bd6bebdac4e5e81b4892b5dba62, especially the uniform remainder (3), linear evolution (4), delay equation (10) and expansion (13).

Put
$$
 u(z)=v(z^2),\quad g(z)=U(z^2)/z,\quad
 c_*=\lim_{z\to\infty}(u(z)-\sqrt2 z+\tfrac16\log z),\quad
 C=\lim_{z\to\infty}(g(z)-\kappa\log z),
 \quad P=P(z)=\kappa\log z+C ,
$$
where $U$ is the first variation of [F], recalled below.

**Theorem.** There is a continuous second variation $Z$ defined by (6)–(7) below. Uniformly over $0<x\le1$ as $nx\to\infty$,
$$
 V_n(x)=v(s)+\frac{U(s)}n+\frac{Z(s)}{n^2}
                 +O\left(\frac{z^3}{n^3}\right).                       \tag{1}
$$
With $k(z)=Z(z^2)/z^2$, the limit $C_2=\lim_{z\to\infty} k(z)$ exists. The three functions have expansions
$$
\begin{aligned}
 u(z)&=\sqrt2 z-\frac{\log z}{6}+c_*+
                 \frac{\sqrt2}{144z}+\frac1{1728z^2}+O(z^{-3}),\\
 g(z)&=P-\frac{h(P+\kappa)}{6z}-\frac{P}{144z^2}+O(L/z^3),\\
 k(z)&=C_2+\frac{-hP^2/2+P/8+\kappa/16-2hC_2/3}{z}
                      +O(L^2/z^2).
\end{aligned}                                                         \tag{2}
$$

In particular the initial optimal mean is
$$
\begin{aligned}
 V_n(1)={}&\sqrt{2n}-\tfrac1{12}\log n+c_*\\
 &+\frac{(\sqrt2/16)\log n+C+\sqrt2/144}{\sqrt n}\\
 &+\frac{-\tfrac1{96}\log n+C_2-\tfrac{35}{1728}-C/(6\sqrt2)}{n}\\
 &+\frac{-\tfrac1{256\sqrt2}\log^2 n+
           (\tfrac{17\sqrt2}{2304}-C/16)\log n}{n^{3/2}}
      +O(n^{-3/2}).                                                 \tag{3}
\end{aligned}
$$
Thus the constant at order $1/n$ is specified by convergent limits, and a nonzero squared logarithm occurs at the following scale. This is **not** a formula for the nonlogarithmic constant at order $n^{-3/2}$, or a claim that it exists.

The earlier mean question is discussed in [Seksenbayev (2021), §4, p. 24](https://link.springer.com/content/pdf/10.1007/s10440-021-00424-3.pdf#page=24). For the Poisson expansion through the inverse square-root term see [Gnedin–Seksenbayev, Theorem 5](https://arxiv.org/pdf/1904.11213v2#page=11). We go one term further for that reference function. The additional issue for the fixed sample is a second-order perturbation at a moving endpoint, including the first loss of full acceptance. Source checks 13 December 2026; no claim of priority or external review.

## 2. The second variation on a compact interval

Fix $T>0$. For $0\le s\le T$ and $0\le a\le1$ use the functions and operators
$$
\begin{aligned}
 (\mathcal L f)(s)&=\int_0^s (1+f(y)-f(s))_+\,dy,\qquad w(a,s)=v(as),\\
 (A_a f)(s)&=\int_0^s\mathbf1_{\{1+v(ay)-v(as)>0\}}(f(y)-f(s))\,dy,\\
 \partial_a w&=\mathcal L w,\qquad
 \partial_a W=A_a W-\tfrac12\partial_a^2 w,\qquad W(0,s)=0,\qquad
 W(a,s)=U(as)/a\quad(a>0).
\end{aligned}                                                        \tag{4}
$$
The exact values $V_j(s/N)$ for $N\ge T$ start at zero and are the explicit Euler steps of $\mathcal L$ at times $j/N$; see [M] (3) and [F] §2. Since $v'>0$ and $v$ is unbounded there is exactly one $t_*>0$ with $v(t_*)=1$. Write $\alpha(t)=v^{-1}((v(t)-1)_+)$. At $a>0$ the lower active endpoint in (4) is $\alpha(as)/a$. The identities at unit time give
$$
 t v'(t)=(\mathcal L v)(t),\quad
 tU'(t)-U(t)=(A_1 U)(t)-t^2 v''(t)/2 .                               \tag{5}
$$

Define, away from $t_*$,
$$
\begin{aligned}
 J(t)&=\mathbf1_{\{t>t_*\}}\frac{(U(\alpha(t))-U(t))^2}{2v'(\alpha(t))},\\
 F(t)&=J(t)-\frac{t^2 U''(t)-2tU'(t)+2U(t)}2-\frac{t^3v'''(t)}6,\\
 W_2(a,s)&=\int_0^a\left\{(A_b W_2(b,\cdot))(s)+b^{-3} F(bs)\right\}\,db,
 \qquad Z(s)=W_2(1,s).
\end{aligned}                                                        \tag{6}
$$
Use the limiting integrand at $b=0$ and either one-sided source value at the switching point; its assignment at one instant has no effect. We will have
$$
 W_2(a,s)=Z(as)/a^2\quad(a>0),\qquad
 t Z'(t)-2Z(t)=(A_1 Z)(t)+F(t)\quad(t>0,\ t\ne t_*).                  \tag{7}
$$

Here are the necessary regularity details. On the full-width range $0\le t\le t_*$,
$$
 v'(t)=\frac{1-e^{-t}}t,\qquad
 U(t)=\frac{1-(1+t)e^{-t}}2.
$$
The first follows by differentiating the first equality in (5) with full interval. The second follows by direct substitution into (4) on this range and uniqueness, taking the continuous values at zero. Thus $F(t)=O(t^3)$ at zero, since $U$ starts in degree two and the second-derivative combination in (6) annihilates that degree. The source $b^{-3}F(bs)$ extends analytically near $bs=0$.

By [F] §2, $v''$ and $U'$ are Lipschitz on compact intervals (for $U'$ away from zero use $W(a,s)=U(as)/a$ at a fixed larger $s$). On either side of $t_*$, $v'''$ and $U''$ are bounded and Lipschitz up to the one-sided endpoints on compact intervals. Indeed $\alpha$ is zero on the left and $\alpha'=v'(t)/v'(\alpha)$ on the right, bounded and Lipschitz there. Differentiate $t v'(t)$ once to get $1-(t-\alpha)v'(t)$; differentiating again away from the switch expresses $t v'''$ using only $v',v'',\alpha,\alpha'$. Differentiating the second equation of (5) once uses at most these functions, $v'''$, $U$ and $U'$, including the endpoint term. Near zero the displayed formulas suffice. Hence $b^{-3}F(bs)$ is bounded and jointly Lipschitz on each side of the switching curve, with a possible jump.

Its time integral is jointly Lipschitz. In fact the switching times $\min(1,t_*/s)$, set equal to one at zero, are Lipschitz in $s$, so the interval on which two arguments are on opposite sides has length $O_T(|s-s'|)$. The operators $A_b$ are continuous in $b$ with operator norm bounded by $2T$ by [F] §2. Picard iteration of the integral equation now gives a unique continuous $W_2$, consistent on nested compact intervals and Lipschitz in time uniformly in $s$. At a fixed $s$ the time derivative away from the switch is Lipschitz up to the endpoints of each side, uniformly, since $A_b$ is Lipschitz in operator norm. For $0<c\le1$, the functions $c^2 W_2(ca,s)$ and $W_2(a,cs)$ satisfy the same integral equation after changing variables in the latter's space integral. Uniqueness gives (7), including differentiability there by fixing a larger $s$. As a check, on the full-width range the solution is
$$
 Z(t)=\frac{(3t^3+t^2+2t+2)e^{-t}-2}{24},
$$
by substitution into (6)–(7) and the zero initial condition for $W_2$.

## 3. The crossing step cannot be estimated by a uniform smooth Taylor expansion

We prove for each fixed $T$
$$
 \sup_{0\le s\le T}
 \left|V_N(s/N)-v(s)-\frac{U(s)}{N}-\frac{Z(s)}{N^2}\right|
       =O_T(N^{-3}).                                                \tag{8}
$$
Write $\Delta=1/N$, $a_j=j\Delta$, and $\Psi=w+\Delta W+\Delta^2 W_2$. Call a step at $s$ exceptional if $|a_js-t_*|\le C_T\Delta$ for a sufficiently large fixed $C_T$. For a nonexceptional step, the time interval stays on one side, and
$$
 (\mathcal L\Psi)(s)=(\mathcal L w)(s)
 +\Delta(A_a W)(s)+\Delta^2\big((A_a W_2)(s)+a^{-3}J(as)\big)
 +O_T(\Delta^3),\qquad a=a_j.                                     \tag{9}
$$
All functions on the right are taken at time $a$, with the zero convention for the last source at $a=0$.

To verify (9), below the switch all gains remain positive: the unperturbed minimum is $1-v(as)$, bounded below by a constant times $t_*-as$ when close, while the perturbation costs $O_T(\Delta)$. Above the switch let $b=\alpha(as)/a$. The original gain $1+v(ay)-v(as)$ increases with derivative at least a fixed positive constant depending on $T$, since $a\ge t_*/T$. Near the lower zero the perturbation thus affects the sign only on $|y-b|\ll_T\Delta$. For $C_T$ sufficiently large this strip stays away from both endpoints, since the gain at zero is then below $-c_T C_T\Delta$ and the gain at $s$ is one. Within the strip the original gain equals $a v'(\alpha(as))(y-b)+O_T(\Delta^2)$, and the perturbation equals $\Delta(W(a,b)-W(a,s))+O_T(\Delta^2)$ by the Lipschitz bound in space for $W$ from its explicit scaling. Thus the integral of the error after subtracting the original positive part and the linear term on $y>b$ is the area of a triangle, up to $O_T(\Delta^3)$. In general, for $p>0$ and real $q$,
$$
 \int_{\mathbb R}\big((p u+q)_+-(p u)_+-\mathbf1_{\{u>0\}}q\big)\,du
       = q^2/(2p).
$$
Taking $q=\Delta(W(a,b)-W(a,s))$ gives exactly the $J$ term, with either sign of $q$.

Taylor expansion in time in a nonexceptional step yields
$$
 \Psi(a+\Delta,s)-\Psi(a,s)-\Delta(\mathcal L\Psi(a))(s)=O_T(\Delta^4).
$$
The coefficients of $\Delta$ and $\Delta^2$ cancel by (4); the next coefficient cancels since $\tfrac12\partial_a^2 W+\tfrac16\partial_a^3 w=a^{-3}(J(as)-F(as))$. The one-sided Lipschitz derivative bounds above give the stated error. At an exceptional step the residual is still $O_T(\Delta^3)$: expand only through order two, using the global Lipschitz bounds for $\partial_a^2w,\partial_a W,W_2$ in time and [F] (5), the uniform quadratic remainder after first variation of $\mathcal L$.

Let $e_j(s)=V_j(s/N)-\Psi(a_j,s)$. Pointwise in $s$,
$$
 |e_{j+1}(s)|\le |e_j(s)|+2T\Delta\|e_j\|_\infty+C'_T\Delta^4
       +C'_T\Delta^3\mathbf1_{\{|a_js-t_*|\le C_T\Delta\}} .
$$
For any **fixed** $s$ there are $O_T(1)$ exceptional steps: one such step requires $s\ge t_*/2$ for large $N$, and each step increases $a_j s$ by $s\Delta$. Sum this inequality at fixed $s$ before taking the supremum. As $e_0=0$ this gives $\|e_j\|_\infty\le C''_T\Delta^3+2T\Delta\sum_{i<j}\|e_i\|_\infty$, proving (8) by discrete Gronwall. Taking a supremum of the exceptional indicator at each step separately would not prove (8).

For any fixed sufficiently large $s$, multiply the expansion (8) by $N^2$ after subtracting the first two functions and apply the uniform estimate [F] (3) at $x=s/N$. Sending $N\to\infty$ gives
$$
 |Z(s)|\ll s,\quad\text{hence } k(z)=O(1),                          \tag{10}
$$
with an absolute bound independent of $s$.

## 4. Large-argument estimates

We use [M] (11) in the following form. For delays on $[0,K]$ with bounded nonnegative measurable kernel, if
$$
 f'(z)=\int_0^K b(z,y)(f(z-y)-f(z))\,dy+O(L^j z^{-p}),\quad p>1,\quad j=0,1,2,
$$
then $f'=O(L^j z^{-p})$ and $f$ has a limit with error $O(L^j z^{1-p})$. Indeed the proof in [M] contracts oscillation by a fixed factor on consecutive bounded blocks up to the size of the new forcing; the geometric convolution has this same order by splitting at half the block index, and the derivative bound is integrable. All uses below concern sufficiently large arguments only.

**Poisson term.** In $R=\sqrt2 z$ write $v(R^2/2)=\bar u(R)$. Its equation is
$$
 \bar u'(R)=2\int_0^R(1+\bar u(R-y)-\bar u(R))_+(1-y/R)\,dy .
$$
Compare it with the trial $R-(\log R)/6+1/(72R)+b/R^2$, extended boundedly near zero. Both positive gains vanish beyond a fixed delay for large $R$, by [M] (9) and the trial slope. With $t=1/R$, the trial gain on bounded $y$ is
$$
 1-y+yt/6+(y^2/12+y/72)t^2+(y^3/18+y^2/72+2by)t^3+O(t^4).
$$
Its zero is $1+t/6+t^2/8+O(t^3)$ by substitution and the slope bound. Using the displayed terms of the zero as upper endpoint costs $O(t^6)$ in the integral of the signed gain. Integrating the gain times $2(1-yt)$ gives
$$
 1-t/6-t^2/72+(2b-1/216)t^3+O(t^4).
$$
Matching the trial derivative gives $b=1/864$. The difference of positive parts is a multiple in $[0,1]$ of the difference of gains, so the delay estimate with $p=4$ applies to the error. Its limit after changing back to $z$ is fixed by the definition of $c_*$. This proves the first line of (2), together with
$$
 u'(z)=\sqrt2-\frac1{6z}-\frac{\sqrt2}{144z^2}-\frac1{864z^3}+O(z^{-4}).
$$

Let $H=H(z)$ be the actual radial width, $u(z)-u(z-H)=1$, and put $\Delta_y f=f(z-y)-f(z)$. Then
$$
 H=h+\frac1{12z}+\frac{h}{16z^2}+O(z^{-3}),\qquad H'=O(z^{-2}),
$$
by integrating $u'$ over the width and using $H'=1-u'(z)/u'(z-H)$. Differentiating the Poisson equation as in [M] (14) gives
$$
 u''=4\int_0^H\left[\Delta_y u'(1-y/z)+(1+\Delta_y u)y/z^2\right]dy
     =\frac1{6z^2}+\frac{\sqrt2}{72z^3}+O(z^{-4}).                 \tag{11}
$$
For example the integrand before the factor four through order $z^{-3}$ is
$y(5/6-\sqrt2 y)/z^2+y(y/6-\sqrt2/72)/z^3$; the endpoint shift in the leading coefficient must also be included. Differentiating this integral **before** estimating gives $u'''=O(z^{-3})$: $\Delta_y u''=O(z^{-3})$ by (11), and the endpoint integrand is $O(z^{-2})$ with $H'=O(z^{-2})$. The formula for $H'$ now gives $H''=O(z^{-2})$. Another differentiation gives $u''''=O(z^{-2})$, more than sufficient here. Indeed the second derivative of the integrand involves at worst bounded multiples of $\Delta_y u'''$, $\Delta_y u''$, $z^{-2}\Delta_y u'$ and $O(z^{-4})$, and its first derivatives in $z,y$ at the endpoint are bounded. The differentiations are legitimate at sufficiently large arguments by the moving interior endpoint with $u'$ bounded away from zero and successive differentiation on the bounded history interval.

**First variation.** For $i=2,3$ use
$$
 \mathcal D_i f=4\int_0^H(1-y/z)^i \Delta_y f\,dy.
$$
By [F] (10), $g'=\mathcal D_2 g+B g+S$, where
$$
\begin{aligned}
 B&=(1-2H^2)/z+4H^3/(3z^2)=h/(3z^2)+1/(36z^3)+O(z^{-4}),\\
 S&=u'/(4z)-u''/4=\sqrt2/(4z)-1/(12z^2)-\sqrt2/(192z^3)+O(z^{-4}).
\end{aligned}
$$
For $f=P-h(P+\kappa)/(6z)+(aP+b)/z^2$, Taylor expansion gives
$$
 \mathcal D_2 f=-J_1 f'+J_2 f''-J_3 f'''+O(L/z^4),
 \qquad J_j=\frac4{j!}\int_0^H(1-y/z)^2 y^j\,dy ,
$$
with
$$
 J_1=1-h/z+1/(18z^2)+O(z^{-3}),\quad
 J_2=h/3-1/(6z)+O(z^{-2}),\quad J_3=1/24+O(z^{-1}).
$$
Substitution gives
$$
 f'-\mathcal D_2 f-Bf-S
 =\frac{-4aP-P/36+\sqrt2 a/4-4b+\sqrt2/576}{z^3}+O(L/z^4).
$$
Set $a=-1/144$, $b=0$. By [F] (13), $B(g-f)=O(L/z^4)$ and $g-f\to0$. Thus the delay lemma gives $g-f=O(L/z^3)$ and $g'-f'=O(L/z^4)$, proving the second line of (2).

We also need
$$
 g''=-\kappa/z^2+O(L/z^3),\qquad g'''=O(L/z^2).                    \tag{12}
$$
For the first, differentiate the equation for $g'$. The derivative of the delayed difference is $\Delta_y g'=\kappa y/z^2+O(L/z^3)$ from the proved derivative estimate. Its integral with the kernel gives $\kappa/z^2+O(L/z^3)$. The moving-end and differentiated-kernel terms are $O(z^{-3})$, since $\Delta_y g=O(z^{-1})$. Also $B'=O(z^{-3})$ by its formula and $S'=-2\kappa/z^2+O(z^{-3})$ by (11) and the bound on $u'''$. This proves the first bound. For the second, differentiate again: $B''=O(z^{-3})$, $S''=O(z^{-2})$ by the bounds on $H'',u''''$, the new integral uses $\Delta_y g''=O(z^{-2})$, and all differentiated endpoint terms are $O(L/z^2)$ or smaller.

**Second variation.** Change the variable of integration in (7) to $(z-y)^2$. This gives
$$
\begin{aligned}
 k'&=\mathcal D_3 k+B_2 k+2 F(z^2)/z^3,\\
 B_2&=(2-4H^2)/z+4H^3/z^2-H^4/z^3
             =4h/(3z^2)+O(z^{-3}).                                \tag{13}
\end{aligned}
$$
For the source, with $s=z^2$ we have
$$
\begin{aligned}
 U(\alpha(s))-U(s)&=-h(P+\kappa)+O(L/z),\\
 (2v'(\alpha(s)))^{-1}&=(z-H)/u'(z-H)=hz+O(1),\\
 (s^2 U''-2sU'+2U)/z&=(z^2g''-3zg'+3g)/4
                                  =(3P-4\kappa)/4+O(L/z),\\
 s^3v'''/z&=(z^2u'''-3zu''+3u')/8=3\sqrt2/8+O(1/z).
\end{aligned}
$$
The first estimate integrates $(zg)'=P+\kappa+O(L/z)$ over the width. Since $h^3=h/2$ and $\kappa/2=\sqrt2/16$, the last two constant contributions cancel, giving
$$
 \frac{F(z^2)}z=\frac h2(P+\kappa)^2-\frac38 P+O(L^2/z).           \tag{14}
$$
Moreover $(d/dz)F(z^2)=O(z L^2)$: differentiate the defining terms in (6), not the remainder in (14). The switch difference and its derivative are $O(L)$, the reciprocal slope is $O(z)$ with bounded derivative, and after multiplication by $z$ the last two expressions just displayed have derivatives $O(z L)$ and $O(z)$ by (11)–(12) and the higher derivative bounds.

By (10), (13) and (14) the forcing for the delay equation is $O(L^2/z^2)$. Hence $k=C_2+O(L^2/z)$ for a finite limit $C_2$ and $k'=O(L^2/z^2)$. Differentiating (13) also gives $k''=O(L^2/z^2)$, using the derivative of the source, $B_2'=O(z^{-3})$ and the first derivative bounds in the integral.

Take $f=q(\log z)/z$ where $q$ is a polynomial of degree at most two. Then $\mathcal D_3 f=-f'+O(L^2/z^3)$ since the first moment of the kernel is $1+O(1/z)$. To match (13) through order $z^{-2}$ we need
$$
 2(q'(\log z)-q(\log z))=\frac{4h}3 C_2+h(P+\kappa)^2-\frac34 P.
$$
Using $h\kappa=1/8$ gives exactly $q=-hP^2/2+P/8+\kappa/16-2hC_2/3$. Subtract $C_2+f$ in (13). The term $B_2(k-C_2)$ is already $O(L^2/z^3)$ and the difference tends to zero. The delay estimate now yields the last line of (2).

## 5. Uniform transport of the second variation

Write
$$
 T_n(x)=v(s)+U(s)/n+Z(s)/n^2,\qquad
 \mathcal B f(x)=f(x)+\int_0^x(1+f(y)-f(x))_+\,dy .
$$
The desired local residual is
$$
 |\mathcal B T_n(x)-T_{n+1}(x)|\ll z^2 L^3/n^4                     \tag{15}
$$
uniformly for $z$ sufficiently large, $z^2\le n$.

In the gain integral use $y=w^2/n$ and write $\mathcal U(w)=U(w^2)$, $\mathcal Z(w)=Z(w^2)$. Both the Poisson and trial gains are negative on $0\le w\le z-2$ for large $z$: the Poisson drop exceeds two and the total perturbation is $O(zL/n+z^2/n^2)=o(1)$ uniformly there by the compact bounds and (2). On $[z-2,z]$ the derivatives of $\mathcal U,\mathcal Z$ are respectively $O(L),O(z)$ by the preceding estimates. Thus the trial value has positive radial derivative, and the lower zero of its gain differs from $b=z-H$ by $O(L/n)$, since only differences of the corrections enter.

Let $a=\mathcal U(b)-\mathcal U(z)$. Within the switching strip $|w-b|\ll L/n$, the original gain equals $u'(b)(w-b)+O(L^2/n^2)$, and the perturbation equals $a/n+O((L^2+z)/n^2)$. After subtracting the linear perturbation on the original active interval, the remaining positive-part error is supported there. By the triangle identity after (9), and with density $2w/n$, its integral is
$$
 \frac{b a^2}{n^3 u'(b)}+O(z^2 L^3/n^4)
       =\frac{J(s)}{n^3}+O(z^2 L^3/n^4).
$$
In fact the gain errors on the strip cost $O((z/n)(L/n)(L^2+z)/n^2)$, and replacing $w$ by $b$ in the density there costs $O(L^3/n^4)$. It follows that
$$
 \mathcal B T_n-T_n=\frac{s v'(s)}n
       +\frac{(A_1 U)(s)}{n^2}
       +\frac{(A_1 Z)(s)+J(s)}{n^3}+O(z^2 L^3/n^4).               \tag{16}
$$

At fixed $x$ the next argument is $s+s/n$. Taylor expansion gives
$$
\begin{aligned}
 T_{n+1}-T_n={}&\frac{s v'(s)}n+
 \frac{s^2 v''(s)/2+s U'(s)-U(s)}{n^2}\\
 &+\frac{s^3 v'''(s)/6+(s^2 U''(s)-2s U'(s)+2U(s))/2+s Z'(s)-2Z(s)}{n^3}\\
 &+O(z^2 L^2/n^4).
\end{aligned}
$$
Indeed throughout the expansion interval the bounds of §4 yield $s^4v''''=O(z^2)$, $|s^j U^{(j)}|=O(z^2 L)$ for $0\le j\le3$ and $|s^j Z^{(j)}|=O(z^2 L^2)$ for $0\le j\le2$, by $s\partial_s=(z/2)\partial_z$. Use (5)–(7) to match (16), proving (15).

It remains to show that the step errors accumulate at the scale asserted in (1), rather than just summing their pointwise maxima. Write $r=\sqrt x$. For either the true or trial maximizing width $d$ at step $n$ in the coordinate $r$ we have
$$
 d=(1+O(z^{-1/8}))/\sqrt{2n},\qquad \sqrt n\,d\le2 ,
$$
by [M] (9) and the trial cutoff bound just proved. For
$$
 K_d f(r)=(1-2rd+d^2)f(r)+\int_{r-d}^r2w f(w)\,dw
$$
and $E_n(r)=V_n(r^2)-T_n(r^2)$, the next error less the signed residual in (15) is bounded below by $K_d E_n$ using the trial width, and above by $K_d E_n$ using the true width. Indeed using the same decision on both values cancels the immediate reward, and optimizing gives these comparisons in the stated directions. The weights in $K_d$ are nonnegative.

Set
$$
 Q_n(r)=\frac{z^3}{n^3}f(z)=\frac{r^3}{n^{3/2}}f(z),
 \qquad f(z)=1-z^{-1/16}.
$$
For either width,
$$
 Q_{n+1}-K_d Q_n=\frac{z^3}{n^4}\left[z f'(z)+O(z^{-1/8})\right]
       \ge \frac{z^3}{32n^4}z^{-1/16}                             \tag{17}
$$
for all sufficiently large $z$. To check it, the fixed-$r$ time step $Q_{n+1}-Q_n$ has bracket $-3f/2+zf'/2+O(1/n)$. At fixed $n$ the first radial derivative is $r^2 n^{-3/2}(3f+zf')$, the second $O(r n^{-3/2})$ on the interval. The first and second moments of the radial drop in $K_d$ are $rd^2-2d^3/3$ and $O(rd^3)$ respectively. Thus $K_d Q_n-Q_n$ has bracket $-3f/2-zf'/2+O(z^{-1/8})$. Subtraction gives (17).

Choose a large fixed $z_0>3$ for these estimates. On $z_0\le z\le2z_0$, (8) at $T=4z_0^2$ gives $|E_n|\le C'Q_n$, including the finitely many smaller $n$ by compactness and positivity of the barrier. Increase $C'$ so its multiple of (17) dominates (15), possible since $z^2 L^3=o(z^{3-1/16})$. Induct in $n$ on $z\ge z_0$. For $\sqrt{n+1}\,r>2z_0$, the scaled predecessor radii are all at least $2z_0-1-2\ge z_0$ for either width. The positive comparisons with (17) prove the inductive bound, completing (1).

At $x=1$, $V_n(1)=u(z)+g(z)/z+k(z)/z^2+O(z^{-3})$. The order $z^{-3}$ logarithmic terms are those of $-hP^2/2+17P/144$. Inserting $z=\sqrt n$ and the previous terms in (2) gives (3).

## Reproduction

With Python 3 and SymPy, run **python3 -IB verify.py** and compare with **replay.txt**. The symbolic test uses $R=\sqrt{2nx}$ and matches the original Euler increment against the conditional gain integral, including the quadratic triangle at the moving endpoint. It separately checks the small-argument formulas against the exact full-width Bellman polynomials. These are diagnostics, not proofs of the uniform remainder bounds.
