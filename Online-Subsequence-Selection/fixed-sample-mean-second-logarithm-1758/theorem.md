# A second logarithm in the optimal fixed-sample online increasing-subsequence mean

## 1. Statement

Observe $n$ independent uniform marks on $(0,1)$ in order and accept or reject each irrevocably, with accepted marks strictly increasing. Let $V_n(x)$ be the optimal expected number of further acceptances from current lower bound $1-x$, $0\le x\le1$. Let $v(t)$ be the optimal initial mean instead with rate-one Poisson arrivals over known time $t$, the count not announced. All logarithms are natural. Use
$$
 s=nx,\quad z=\sqrt s,\quad u(z)=v(z^2),\quad
 \kappa=\frac{\sqrt2}{8},\quad
 c_*=\lim_{s\to\infty}\big(v(s)-\sqrt{2s}+\tfrac1{12}\log s\big).
$$

**Theorem.** A universal constant $C$ exists such that, uniformly for $0<x\le1$ as $nx\to\infty$,
$$
 V_n(x)-v(nx)=\frac zn\left[
 \kappa\log z+C-\frac{\log z+1+4\sqrt2 C}{48z}
 +O\left(\frac{1+\log z}{z^2}+\frac zn\right)\right].              \tag{1}
$$
In particular,
$$
 V_n(1)=\sqrt{2n}-\tfrac1{12}\log n+c_*+
 \frac{(\sqrt2/16)\log n+C+\sqrt2/144}{\sqrt n}
 -\frac{\log n}{96n}+O(n^{-1}).                                  \tag{2}
$$
There is no assertion here of a constant term at order $1/n$ in (2). The explicit constant at order $1/n$ **inside the comparison** in (1), after multiplication by $z/n$, is separated from its error if $x\to0$ and $nx\to\infty$, not for fixed $x>0$.

The proof constructs a continuous function $U$ by a linear evolution, gives $C$ as a convergent limit, and proves the uniform comparison
$$
 V_n(x)=v(nx)+\frac{U(nx)}n+O(x/n)\qquad(nx\ \text{sufficiently large}). \tag{3}
$$
This is an error estimate for optimal means. There is no use of equality of discrete and continuous optimal policies.

**Dependencies and comparisons.** We use the [fixed-sample/Poisson mean comparison, 1741](https://github.com/blakestone-x/math/blob/a4c371eb36ae85f7b3c44e598de0025c1bab1e5f/Online-Subsequence-Selection/fixed-sample-poisson-clock-mean-1741/theorem.md) (SHA256 aa687c4bfac77e50d61d958acc070692609ee7b5a9b3f5d2d8386f12378685b2), below denoted [M]. Specifically: its Bellman equations (3)–(4), localization (8)–(9), delay lemma (11), Poisson estimates (13)–(14), and first comparison (1). In (1) of [M] the bracket in our notation is $\kappa\log z+O(1)$. The present result identifies the constant and the next logarithmic contribution. The Poisson expansion itself is from [Gnedin–Seksenbayev, Theorem 5](https://arxiv.org/pdf/1904.11213v2#page=11); for the earlier fixed-sample estimates see [Seksenbayev (2021)](https://doi.org/10.1007/s10440-021-00424-3) and for background on de-Poissonization [Arlotto–Nguyen–Steele (2015), §3](https://www.sciencedirect.com/science/article/pii/S0304414915001003). Targeted source check 13 December 2026; no claim of priority.

## 2. First variation of the compact evolution

For a fixed $T>0$ work in the uniform norm on $C[0,T]$, and put
$$
 (\mathcal L f)(s)=\int_0^s(1+f(y)-f(s))_+\,dy,\qquad
 w(a,s)=v(as),\quad 0\le a\le1.
$$
Then $\partial_a w=\mathcal L w$. The grid $a_j=j/N$ with $N\ge T$ gives exactly the forward Euler scheme for $w$ when the $j$th approximation is $s\mapsto V_j(s/N)$. Indeed only the cost interval $[0,s/N]$ can be accepted. For the first correction define
$$
 (A_a h)(s)=\int_0^s\mathbf1_{\{1+v(ay)-v(as)>0\}}\,(h(y)-h(s))\,dy,\qquad
 \partial_a W=A_a W-\tfrac12 s^2v''(as),\qquad W(0,s)=0.           \tag{4}
$$

Here are regularity details, including the capped endpoint. By [M] (4), $v\in C^1$ with $v'$ strictly positive, bounded below on $[0,T]$ by some $m_T>0$. In that equation the gain $1+v(tq)-v(t)$ as a function of $q\in[0,1]$ is at least $1/2$ for $t\le1/2$, and otherwise increases at speed at least $m_T/2$. Differentiation under the integral gives
$$
 v''(t)=\int_0^1\mathbf1_{\{1+v(tq)-v(t)>0\}}\,
                 (q v'(tq)-v'(t))\,dq.
$$
The formula also holds at the first loss of the full interval since the switching set has measure zero; take right derivatives at 0. Boundedness first gives Lipschitz $v'$. The active sets at $t$ and $t'$ differ in length by at most $C_T|t-t'|$, by the same gain bound and uniform Lipschitz dependence on time. Thus $v''$ is Lipschitz on this compact interval.

In (4), for $aT\le1/2$ all gains are at least $1/2$; otherwise their slope in $y$ is at least $m_T/(2T)$. Consequently $A_a$ maps continuous functions to continuous functions (including when the lower cutoff is zero), has norm at most $2T$, and depends Lipschitz continuously on $a$ in operator norm. Moreover
$$
 \|\mathcal L(w(a)+h)-\mathcal L w(a)-A_a h\|
 \le C_T\|h\|^2\qquad(\|h\|\ \text{small}),                     \tag{5}
$$
since the error is supported where the unperturbed gain is within $2\|h\|$ of zero, on a set of length at most $C_T\|h\|$ at each $s$. The linear equation (4) has a unique solution by Picard iteration, with Lipschitz time derivative. Solutions agree on nested intervals by uniqueness.

Let $U(s)=W(1,s)$. Substitution in (4) and uniqueness give
$$
 W(a,s)=a^{-1}U(as)\qquad(0<a\le1):
$$
for fixed $c\in(0,1]$, $c W(ca,s)$ and $W(a,cs)$ solve the same evolution in $a$ on the $s$ interval after changing the integration variable in the second equation. Thus $U$ is continuously differentiable on $(0,\infty)$ (take $s$ fixed and larger than the argument). At $a=1$,
$$
 sU'(s)-U(s)=\int_0^s\mathbf1_{\{1+v(y)-v(s)>0\}}\,(U(y)-U(s))\,dy
                      -\tfrac12 s^2v''(s).                     \tag{6}
$$

Taylor expansion of $w+W/N$ in $a$ with step $1/N$ has local Euler residual $O_T(N^{-3})$: the second-order terms cancel by (4) and (5), using Lipschitz $\partial_a^2w$ and $\partial_a W$. Since $\mathcal L$ is $2T$-Lipschitz and both initial states vanish, summing the errors with amplification at most $(1+2T/N)^N$ gives
$$
 \sup_{s\le T}\left|V_N(s/N)-v(s)-U(s)/N\right|=O_T(N^{-2}).   \tag{7}
$$
For fixed large $z$, put $s=z^2$ and send $N\to\infty$ in (7), using the **uniform** bound in [M] (1). It follows that
$$
 g(z):=U(z^2)/z=\kappa\log z+O(1).                              \tag{8}
$$

## 3. The correction at large arguments

For large $z$ let $H=H(z)$ satisfy $u(z)-u(z-H)=1$. Put $h=1/\sqrt2$ and $L=1+\log z$. By [M] (13)–(14),
$$
 u'=\sqrt2-\tfrac1{6z}-\tfrac{\sqrt2}{144z^2}+O(z^{-3}),
 \qquad u''=\tfrac1{6z^2}+O(z^{-3}),\qquad
 H=h+\tfrac1{12z}+O(z^{-2}),\quad H'=O(z^{-2}).                 \tag{9}
$$
For the cutoff use the integral of $u'$ over the width and then $H'=1-u'(z)/u'(z-H)$. Also $u'''=O(z^{-2})$: differentiate the integral for $u''$ in [M] (14). Its endpoint term has size $O(z^{-2})|H'|$, its derivative terms involve $u''(z-y)-u''(z)=O(z^{-2})$, $u'(z-y)-u'(z)=O(z^{-2})$, and the first two derivatives of $1-y/z$ on bounded $y$. This does not differentiate a bare asymptotic remainder.

In (6) substitute $s=z^2$ and use $(z-y)^2$ as the earlier argument. Then
$$
 \begin{aligned}
 g'&=\mathcal Dg+B g+S,\\
 \mathcal Dg&=4\int_0^H(1-y/z)^2(g(z-y)-g(z))\,dy,\\
 B&=\frac1z\left(1-2H^2+\frac{4H^3}{3z}\right)
    =\frac1{3\sqrt2\,z^2}+O(z^{-3}),\\
 S&=\frac{u'}{4z}-\frac{u''}4
    =\frac{\sqrt2}{4z}-\frac1{12z^2}+O(z^{-3}).
 \end{aligned}                                                   \tag{10}
$$
In particular, the linear coefficient of $g$ outside the delay differences has **no** order $1/z$ term.

The delay lemma [M] (11) applies equally to errors $O(Lz^{-p})$, $p>1$, giving derivative $O(Lz^{-p})$ and a limit with error $O(Lz^{1-p})$: the same geometrically weighted block sum, split at half the index, is $O(Lz^{-p})$, and the derivative integrates on the tail. Our kernel is bounded, nonnegative, with a uniformly bounded delay. Expanding the logarithmic increment in the integral gives
$$
 \mathcal D(\log z)=-1/z+\frac{2}{3\sqrt2\,z^2}+O(z^{-3}).          \tag{11}
$$
Indeed the first terms are $-2H^2/z+2H^3/z^2$. Using (8) and $2\kappa=\sqrt2/4$, subtract $\kappa\log z$ from (10). The remaining forcing is $O(L/z^2)$, so there is a finite
$$
 C=\lim_{z\to\infty}\big(U(z^2)/z-\kappa\log z\big),
 \quad g=\kappa\log z+C+O(L/z),\quad g'=\kappa/z+O(L/z^2).
                                                                    \tag{12}
$$
We also have $g''=O(L/z^2)$: differentiate (10), using $B'=O(z^{-3})$, $S'=O(z^{-2})$ and (9), (12). In the integral, the derivative difference is $O(L/z^2)$ uniformly on the bounded interval, and the kernel derivative and endpoint speed are $O(z^{-2})$.

To refine (12), set $f(z)=(a\log z+b)/z$. On the bounded history $\mathcal D f=-f'+O(L/z^3)$ by Taylor expansion and (9). For the equation of $g-\kappa\log z-C-f$ the forcing through order $z^{-2}$ is
$$
 z^{-2}\left[
 \frac{2\kappa}{3\sqrt2}-\frac1{12}
 +\frac{\kappa\log z+C}{3\sqrt2}-2(a-a\log z-b)\right].
$$
The first two terms cancel; the rest vanish for
$$
 a=-1/48,\qquad b=-1/48-C/(6\sqrt2).
$$
Here replacing $g$ in $Bg$ by $\kappa\log z+C$ costs only $O(L/z^3)$ by (12). Apply the delay lemma again, now with $p=3$. The limit of this difference is zero by (12), proving
$$
 g(z)=\kappa\log z+C-\frac{\log z+1+4\sqrt2 C}{48z}+O(L/z^2).     \tag{13}
$$

## 4. Uniform discrete transport

Write $\widetilde W_n(x)=v(nx)+U(nx)/n$ and let $\mathcal B$ be the exact one-offer update of [M] (3). In this section $s=nx=z^2$, $0<x\le1$, hence $z^2\le n$. We first prove
$$
 |\mathcal B\widetilde W_n(x)-\widetilde W_{n+1}(x)|
          \le C_0 z L^2/n^3                                    \tag{14}
$$
for a fixed $C_0$ and all sufficiently large $z$.

In the gain integral change the residual budget to $w^2/n$, $0\le w\le z$. The unperturbed and perturbed radial values there are $u(w)$ and $u(w)+U(w^2)/n$. Both gains vanish for $w<z-2$: the original drop over the last two units exceeds two by (9) and $u$ increases, while $\sup_{w\le z}|U(w^2)|/n=O(z L/n)=o(1)$ by (8) and continuity. On $[z-2,z]$, the correction has derivative $(g(w)+w g'(w))/n=O(L/n)$ by (12), and the original derivative is bounded below. Both acceptance sets are intervals. Their cutoffs in $w$ differ by $O(L/n)$, since only the **difference** of the corrections at $w$ and $z$ enters. Thus the nonlinear positive-part remainder after linearization in $U/n$ is at most $O(z L^2/n^3)$: the switching interval has length $O(L/n)$, the gain error on it is $O(L/n)$, and the density is $2w/n$. Consequently
$$
 \mathcal B\widetilde W_n-\widetilde W_n
 =\frac{s v'(s)}n+\frac{(A_1 U)(s)}{n^2}+O(z L^2/n^3).
$$
At fixed $x$, expand the exact next trial value at $s+x=s+s/n$:
$$
 \widetilde W_{n+1}-\widetilde W_n
 =\frac{s v'(s)}n+
 \frac{\tfrac12 s^2 v''(s)+sU'(s)-U(s)}{n^2}+O(z L/n^3).
$$
Indeed $s^3 v'''(s)=(z^3u'''-3z^2u''+3zu')/8=O(z)$ by (9) and the bound following it; $|U|+|sU'|+|s^2U''|=O(z L)$ by (12) and its derivative estimates. These bounds hold throughout the expansion interval. Now (6) gives (14).

Use $r=\sqrt x$. The interval widths in $r$ for the true and trial updated values, denoted $d$ below, both obey
$$
 d=(1+O(z^{-1/8}))/\sqrt{2n},\qquad \sqrt n\, d\le2,
$$
by [M] (9) and the cutoff comparison above. For radial tests let
$$
 K_d f(r)=(1-2rd+d^2)f(r)+\int_{r-d}^r2t f(t)\,dt.
$$
These are positive averaging operators. As in [M] (15), for $e_n(r)=V_n(r^2)-\widetilde W_n(r^2)$ the next error is bounded above by $K_d e_n$ using the true maximizing width, and below by $K_d e_n$ using the trial width, in both cases adding the signed residual of (14).

The barrier is
$$
 Q_n(r)=\frac{r^2}{n} f(z)=\frac{z^2}{n^2} f(z),\qquad f(z)=1-z^{-1/16}.
$$
For either width
$$
 Q_{n+1}-K_d Q_n
 =\frac{z^2}{n^3}\left[z f'(z)+O(z^{-1/8})\right]
 \ \ge\ \frac{z^2}{32n^3}z^{-1/16}                               \tag{15}
$$
for all sufficiently large $z$. In detail, $Q_{n+1}-Q_n$ has leading bracket $zf'/2-f$ and error $O(1/n)$ by time differentiation at fixed $r$. The radial derivative is $(r/n)(2f+zf')$ and the second derivative is $O(1/n)$ throughout $[r-d,r]$. The first radial moment is $rd^2-2d^3/3$, the second $O(rd^3)$. Thus $K_d Q_n-Q_n$ has leading bracket $-f-zf'/2$ and error $O(z^{-1/8})$, proving (15). This near-critical barrier has enough surplus because $z L^2=o(z^{2-1/16})$.

Choose $Z>3$ sufficiently large for these estimates. The claim $|e_n|\le C_1 Q_n$ on $Z\le z\le2Z$ follows by (7) with $T=4Z^2$; for the finitely many smaller $n$ use continuity and strict positivity of $Q_n$ on the compact bands. Increase $C_1$ so that its multiple of (15) dominates (14). Induct in $n$ for $z\ge Z$. The base is vacuous; if $\sqrt{n+1}\,r>2Z$, all predecessor radii in either averaging interval have scaled value at least $2Z-1-2\ge Z$. Positivity and the two signed error comparisons then give the bound at the next step. This proves (3).

Substitute (13) into (3) to obtain (1). Adding the Poisson expansion [M] (13) at $x=1$ gives (2). The estimates and definitions are analytic; the coefficient and small-time checks supplied alongside are diagnostics only.
