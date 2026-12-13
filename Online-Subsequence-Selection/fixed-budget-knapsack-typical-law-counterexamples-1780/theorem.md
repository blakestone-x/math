# A logarithmic optimality gap for reoptimization at a thin transition

**Abstract.** We construct a fixed continuous density in Arlotto and Xie's 2020 typical class for which the optimal online knapsack policy beats their reoptimized policy by order $\log n$ on a subsequence. The two leading losses have different constants, with bounded remainders. The optimal constant is a matching root for two half-line differential equations. Even for a density asymptotic to a pure power, nondecreasing near zero and of any prescribed finite smoothness, a gap of order $\sqrt{\log n}$ is possible. The proof is by direct one-step comparison, not a diffusion-limit assumption.

## 1. Problem and headline examples

Items have unit reward and iid positive sizes with cdf $F$ and density $f$. One item appears in each period; accept or reject it when observed. An acceptance subtracts the size from the available capacity and must leave the capacity nonnegative. Let $V(k,x)$ be the maximal expected number accepted online with $k$ periods left and capacity $x$, including the current decision. Put
$$
 m(y)=\int_0^y w f(w)\,dw,\qquad Q(y)=\int_0^y w^2 f(w)\,dw.
$$
Let $D(k,x)$ be the expected count under the reoptimized policy of [Arlotto–Xie (2020), §4, (18)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=9): accept exactly when the size is at most $\min\{x,\sup\{y:m(y)\le x/k\}\}$. Write $H(k,x)=kF(m^{-1}(x/k))$ for the fluid upper bound when the load $x/k$ is small, with $H(k,0)=0$.

Their [§9, (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) conjectures a bounded difference of the two expected online values for a large class. The examples here show why a positive result cannot simply quantify over their whole 2020 typical class, or just assume that a density is asymptotic to a power. This does not negate a statement about an unspecified large class. We do not use any stronger 2026 definition of typical.

**A. A fixed law with logarithmic loss.** Fix a smooth nondecreasing step $\theta$ equal to zero on $(-\infty,0]$ and one on $[1,\infty)$, for instance the normalized integral of a positive smooth bump on $(0,1)$ flat at both ends. Put $s_j=2^{-j}$, $j\ge1$, and on $s=s_j\le t<2s$ set
$$
        g(t)=\frac s2\left(1+\theta((t-s)/s^2)\right).
$$
Set $g(0)=0$, extend to $t\ge1$ by $\tfrac12(1-\theta(t-1))$, and normalize $f=Cg$ to integrate to one. This continuous density is nondecreasing near zero, so $F(\alpha t)\le\alpha F(t)$ for $0<\alpha<1$ there and $t^3 f(t)$ is nondecreasing. Both conditions in Arlotto–Xie's Definition 1 hold.

For fixed unit capacity and $n=n_j=\lfloor1/m(s_j)\rfloor$, as $j\to\infty$,
$$
\begin{split}
 H(n,1)-D(n,1)&=\tfrac7{60}\log(1/s_j)+O(1),\\
 H(n,1)-V(n,1)&=\tfrac7{90}\nu(2)\log(1/s_j)+O(1),                    \tag{1}
\end{split}
$$
where the root $\nu(2)$ is defined in §4. In particular
$$
 \lim_{j\to\infty}\frac{V(n_j,1)-D(n_j,1)}{\log n_j}
      =\tfrac7{270}\,[3/2-\nu(2)]>\tfrac1{504}.                         \tag{2}
$$

**B. Arbitrarily high finite smoothness and an ordinary power asymptotic.** For every integer $h\ge0$ there is a compactly supported $C^h$ density, nondecreasing near zero and satisfying $f(t)\sim C t^{d-1}$ at zero with $d=2h+2$, for which at the same dyadic choice $n_j=\lfloor1/m(s_j)\rfloor$,
$$
              V(n_j,1)-D(n_j,1)\sim\frac{(\log2)^2}{8(d+2)}\sqrt j.
                                                                            \tag{3}
$$
The law does not change with the horizon. Section 8 gives this construction and a more general criterion for vanishing transition heights.

## 2. A local transition theorem

Here are sufficient conditions used in proving both examples. Assume $f$ is continuous and $f(t)\asymp t^{d-1}$ near zero for a fixed $d\ge2$. Along a sequence $s\downarrow0$ use
$$
 n=\lfloor 1/m(s)\rfloor,\quad q=1/n,\quad a=q/s,\quad
 \sigma^2=Q(s)/(qs).
$$
Thus $q\asymp s^{d+1}$, $a\asymp s^d$, $\sigma^2\asymp1$ and $m(s)/q=1+O(q)$. Suppose for constants $c_+,c_->0$, allowed to depend on $s$ but uniformly bounded above and away from zero, with $1\le r=c_-/c_+\le2$, the density of $T=W/s$ satisfies
$$
 \frac{s f(st)}a=\frac1{c_\pm}+O(|t-1|+s)
       \quad\text{for } C_1s<\pm(t-1)<c_1,                             \tag{4}
$$
for fixed $C_1,c_1>0$. It is bounded above and below there and through the omitted transition by power comparability (shrink $c_1$ if necessary). The plus sign is on the **larger-size** side.

**Local theorem.** Under these assumptions, uniformly along the sequence,
$$
 H(n,1)-D(n,1)=\lambda_D\log(1/s)+O(1),\qquad
 H(n,1)-V(n,1)=\lambda_V\log(1/s)+O(1),                                \tag{5}
$$
where
$$
          \lambda_D=\frac{\sigma^2(c_++c_-)}4,\qquad
          \lambda_V=\frac{\sigma^2 c_+}2\,\nu(r).
$$
We prove this with no claim that the optimal rule is itself reoptimization, or that its state converges to a stationary diffusion.

### A preliminary bound for terminal states

For $0<x\le1$ and $u=x/k$ small, put $y=m^{-1}(u)$ and $h_0(u)=F(y)$. Then
$$
 h_0(u)\asymp u^p,\quad h_0'(u)=1/y,\quad
 -h_0''(u)=1/(y^3 f(y))\asymp u^{p-2},\qquad p=\frac d{d+1}.
$$
The deterministic dual price $1/y$ gives $H(k,x)=k h_0(u)\ge V(k,x)$. We need
$$
          0\le H(k,x)-D(k,x)\lesssim 1+\log^+(k u^p).                   \tag{6}
$$
First, for all sufficiently large $k$, the one-step expected loss in $H$ under reoptimization, including the current reward, is $O(1/k)$. Indeed if $Y$ is the size used and $v=(x-Y)/(k-1)$, split the loss into the lost immediate net reward relative to the cutoff $y$ at price $1/y$, and
$$
              (k-1)\mathbb E[h_0(u)+h_0'(u)(v-u)-h_0(v)] .
$$
The first is zero unless $x<y$, in which case $ku^p\lesssim1$ and it is at most $h_0(u)$. In the second term the bracket is $O(u^{p-2}(v-u)^2)$ for $0\le v\le2u$: Taylor for $v\ge u/2$, and the size bound $O(u^p)$ otherwise. Use $\mathbb E Y^2\le Q(y)=O(u^{2-p})$. At zero capacity the loss vanishes.

To sum this bound, fix initial load $u=x/k$, and stop at $k_*=\lceil u^{-p}\rceil$ periods left, or immediately if $k\le k_*$. Take the initial load small enough that $k_*$ exceeds the preceding fixed cutoff. Clipping at any intervening state with $i$ periods left occurs only for current load $v\lesssim i^{-1/p}$. The expected increase in load in one step is $(v-\mathbb E Y)/(i-1)$, zero without clipping and otherwise at most $C i^{-1/p}/(i-1)$. Thus the expected terminal load is at most $u+O(k_*^{-1/p})=O(u)$. Jensen and $h_0(v)\lesssim v^p$ bound the expected remaining fluid value by $O(1)$, and the sum until then proves (6). If stopping immediately, $ku^p$ is bounded already.

## 3. Anchor price, state and limiting equations

Define the static dual and scaled coordinates
$$
 \mathcal H(k,x)=x/s+k\,\mathbb E(1-T)_+,\qquad
 L=ka,\qquad z=(x/s-L)/\sqrt L.
$$
Thus $L\le1/s$ for $k\le n$. For $R=\mathcal H-V$ or $\mathcal H-D$, the one-step recursion adds the nonnegative loss
$$
 \ell(I,T)=(1-T)_+-(1-T)I,\qquad
 L'=L-a,\qquad z'=\frac{\sqrt L\,z+a-TI}{\sqrt{L-a}},                  \tag{7}
$$
then uses successor $R(k-1,x-sTI)$. Here $I$ is the feasible acceptance indicator. For $V$ the pointwise minimum is taken after observing $T$; for $D$ the given action is used. Formula (7) follows by subtraction of the two successive static duals and expectation. In particular both regrets relative to $\mathcal H$ are nonnegative.

Write
$$
 g_0(z)=\tfrac12 c_{\operatorname{sgn}z} z^2,\qquad
 g_0^*(p)=\tfrac1{2c_{\operatorname{sgn}p}}p^2,
$$
both zero at zero. These functions are convex conjugates. We will use functions $U=U_V,U_D$ solving respectively
$$
\begin{split}
 \lambda_V&=\tfrac12\sigma^2 U_V''+\tfrac z2U_V'-g_0^*(U_V'),\\
 \lambda_D&=\tfrac12\sigma^2 U_D''-\tfrac z2U_D'+g_0(z).                 \tag{8}
\end{split}
$$
For either solution with $U(0)=0$ we require uniformly
$$
 U'(z)=g_0'(z)+O((1+|z|)^{-1}),\quad
 U(z)=g_0(z)+O(\log(2+|z|)),\qquad
 U''\ \text{bounded and Lipschitz}.                                    \tag{9}
$$
These equations will give the local leading cancellation, and a separate comparison will handle the accumulated errors and all exit states.

## 4. Solving the two equations

For the reoptimized equation take on $z\ge0$
$$
 U_D'(z)= c_+ z + (c_+\sigma^2-2\lambda_D)\,\sigma^{-2}
                \int_0^\infty e^{-(2zt+t^2)/(2\sigma^2)}\,dt .
$$
On $z\le0$ take the negative of the expression at $-z$ with $c_-$ in place of $c_+$. The values agree at zero by (5), and their derivatives agree by (8). Differentiating the integral verifies the equation and bounds (9) directly.

For the optimal equation let
$$
 \phi_v(t)=\int_0^\infty w^{-v}e^{-(t+w)^2/2}\,dw\quad(0<v<1),
 \qquad \phi_1(t)=e^{-t^2/2},\qquad
 \phi_v(t)=-\phi_{v-1}'(t)\quad(1<v<2).
$$
Integration by parts, then differentiation for $v>1$, gives
$$
                   \phi_v''+t\phi_v'+v\phi_v=0.
$$
For $v<1$ the function is positive, tends to zero at both infinities and has negative derivative at zero. At $-\infty$ the limit follows by splitting at $w=|t|/2$ and bounding the second part by a constant times $|t|^{-v}$. Every critical point is a strict maximum, so the peak $b(v)$ is unique and negative. For $v>1$, on $[0,\infty)$ the function is positive with positive derivative at zero and limit zero; define $b(v)$ to be the unique positive peak there. Put $b(1)=0$.

The peak is strictly increasing in $v$. Indeed for $v_2>v_1$ the Wronskian
$$
 e^{t^2/2}(\phi_{v_2}'\phi_{v_1}-\phi_{v_2}\phi_{v_1}')
$$
is strictly decreasing past the larger peak, by the differential equations, and tends to zero. If $b(v_2)\le b(v_1)$ its value at $b(v_1)$ would be nonpositive. For continuity at 1 and the endpoint 2 one may normalize to value one at zero: for $v<1$, as $v\uparrow1$ the divergent factor from $w=0$ leaves $e^{-t^2/2}$ locally uniformly with derivatives. From above at 1 use $-\phi_0'=e^{-t^2/2}$ in the limiting integral. As $v\uparrow2$ normalize instead by $\phi_{v-1}(0)$, giving $t e^{-t^2/2}$, with peak 1. The simple critical points give continuity, including these limits. Set $b(2)=1$.

For $1<r\le2$ there is a unique $\nu=\nu(r)\in(1,r)$ with
$$
                          b(\nu)+b(\nu/r)=0.                             \tag{10}
$$
The left side has strict opposite signs at the endpoints. Set $\nu(1)=1$. In particular $\nu(r)$ and $\nu(r)/r$ range over compact subsets of $(0,2)$ as $1\le r\le2$.

On $t\ge b(v)$ put $p_v=-\phi_v'/\phi_v$. It starts at zero, is positive afterwards and satisfies $p_v'=v-tp_v+p_v^2$. Define
$$
 U_V'(z)=
 \begin{cases}
 c_+\sigma p_\nu(z/\sigma),& z\ge\sigma b(\nu),\\
 -c_-\sigma p_{\nu/r}(-z/\sigma),&z\le\sigma b(\nu).
 \end{cases}                                                             \tag{11}
$$
The zero values match, as do the slopes $c_+\nu=c_-\nu/r$. The Riccati equation proves (8) with (5).

For clarity, as $t\to\infty$,
$$
 p_v(t)=t+(1-v)/t+O(t^{-3})
$$
uniformly over the needed ranges, with the remainder differentiable twice with the corresponding inverse powers. In the integral for $v<1$ set $w=u/t$ to obtain $e^{-t^2/2}t^{v-1}\Gamma(1-v)$ times the expectation of $e^{-X^2/(2t^2)}$ for a unit-rate gamma variable of shape $1-v$. This expectation is $1+O(t^{-2})$ with each fixed number of derivatives of corresponding order, by bounded gamma moments. For $v>1$ differentiate the formula for $v-1$ once. These estimates justify the Wronskian limit as well. On compact intervals of the indicated half-lines, continuity and positivity after the indicated normalizations give the derivative bounds. Thus (9) holds.

A useful **strict separation** follows without any numerical special-function estimates. Test the optimal equation at $Z\sim N(2h,\sigma^2)$. Integration by parts cancels the terms $\sigma^2 U_V''/2-(Z-2h)U_V'/2$ in expectation, giving
$$
 \lambda_V=\mathbb E[(Z-h)U_V'(Z)-g_0^*(U_V'(Z))]
                 \le \mathbb E g_0(\sigma G+h)
$$
for standard normal $G$. At $h=0$ the last expression is $\lambda_D$, its derivative is $-(c_--c_+)\sigma/\sqrt{2\pi}$ and its second derivative is at most $c_-$. Minimizing the quadratic upper bound gives
$$
                 \lambda_D-\lambda_V\ge
            \frac{(c_--c_+)^2\sigma^2}{4\pi c_-}.                        \tag{12}
$$

## 5. Local estimates at the moving price

Write $B=1+|z|$, and work for large $L$ and $|z|\le\varepsilon\sqrt L$, with $\varepsilon>0$ sufficiently small. All estimates below hold with the same constants up to $2\varepsilon$ by reducing the allowed $\varepsilon$. We always have $s\le1/L$.

For $t$ near 1 put $M_s(t)=m(st)/q$ and let $I_t=1_{T\le t}$. By (4),
$$
\begin{split}
 M_s(1+v)&=1+v/c_{\operatorname{sgn}v}+O(v^2+s),\\
 k\mathbb E\ell(I_{1+v},T)&=\frac{L v^2}{2c_{\operatorname{sgn}v}}
                               +O\big(L(|v|^3+s|v|)\big).                \tag{13}
\end{split}
$$
Indeed the respective integrands from 1 involve the scaled density times $t$ and $|t-1|$, and the exceptional strip has length $O(s)$. At $v=0$ the leading terms with ambiguous signs are zero. The reoptimized threshold in $T$ units, denoted $t_D$, is not clipped because $x/s=L+z\sqrt L\gg1$. It solves $M_s(t_D)=1+z/\sqrt L$. The inverse of the piecewise-linear term is Lipschitz; the exact slopes are bounded above and away from zero. Consequently
$$
 t_D=1+g_0'(z)/\sqrt L+O(B^2/L),\quad
 k\mathbb E\ell(I_{t_D},T)=g_0(z)+O(B^3/\sqrt L).                        \tag{14}
$$
The latter follows from (13), since the quadratic on the two sides is continuously differentiable with derivative bounded by a constant times the distance from 1. Also $\mathcal H-H=k\mathbb E\ell(I_{t_D},T)$ exactly, as this cutoff spends the prescribed mean. The current load is $u=q(1+z/\sqrt L)$ and $ku^{d/(d+1)}\asymp L$. In particular in this region, for either regret,
$$
             R(k,x)=g_0(z)+O(B^3/\sqrt L+1+\log L)                       \tag{15}
$$
by (6).

For a real $p$ with $|p|\le C_2 B$, the minimum over decisions of
$$
       k\mathbb E\ell(I,T)+p\sqrt L(1-\mathbb E[TI]/a)                   \tag{16}
$$
is $-g_0^*(p)+O(B^3/\sqrt L)$, for small enough $\varepsilon$ and large enough $L$. The minimizing cutoff is $t_p=(1-p/\sqrt L)^{-1}$ and is feasible. Substitution of $t_p-1=p/\sqrt L+O(B^2/L)$ in (13) gives the assertion. For the reoptimized cutoff the same expression is $g_0(z)-zp+O(B^3/\sqrt L)$.

## 6. A cubic comparison, including the action minimization

Use $U,\lambda$ for the appropriate solution and constant. Put $P(z)=(1+z^2)^{3/2}$, and define trial regrets indexed by $\eta=\pm1$:
$$
       J_\eta(L,z)=\lambda\log L+U(z)
              +\eta K\,\frac{P(z)-C_0}{\sqrt L}.                        \tag{17}
$$
The constants $C_0$ and then $K\ge1$ will be fixed large, and only then will we reduce $\varepsilon$ and increase the minimum $L$. Estimates written with constants independent of $K$ apply once $K B/\sqrt L\le c_2$ for a sufficiently small fixed $c_2$.

At an interior state $|z|\le\varepsilon\sqrt L$, consider first the minimum of the trial recursion
$$
          k\,\mathbb E[\ell(I,T)+J_\eta(L',z')-J_\eta(L,z)]               \tag{18}
$$
over feasible actions whose successor stays in $|z'|\le2\varepsilon\sqrt{L'}$. Rejection is always allowed. We later treat any other successor for the lower comparison. For all allowed accepted offers $T>2$ the extra immediate loss $T-1$ exceeds any saving in successor trial regret: the derivative bound from (9), (17) gives
$$
 \sup_{|w|\le2\varepsilon\sqrt{L'}}
       |\partial_z J_\eta(L',w)|/\sqrt{L'}\le1/4.
$$
Here and below we impose the smallness condition on $KB/\sqrt L$ in this enlarged region too. For $T\le2$, acceptance is feasible and the successor remains in the enlarged band; the successor change relative to rejection is at most $C_3 T B/\sqrt L$, since both states differ from $z$ by $O(1/\sqrt L)$. Thus the minimizer agrees with $I_1$ outside $|T-1|\le C_4 B/\sqrt L$. The cutoff minimizing (16) for $p=\partial_z J_\eta(L,z)$ and the cutoff in (14) have this same localization after enlarging $C_4$. All these constants can be chosen independently of $K$.

For any such localized action put $Y=TI$ and $\Delta=z'-z$. We have
$$
 \mathbb E Y=O(a),\quad \mathbb E Y^2/a=\sigma^2+O(B/\sqrt L),
 \quad \mathbb E |Y|^3\lesssim a,
$$
since the change from $I_1$ is confined to a strip of mass $O(a B/\sqrt L)$. Directly from (7),
$$
\begin{split}
 k\mathbb E\Delta
    &=z/2+\sqrt L(1-\mathbb E Y/a)+O(B/k+\sqrt L/k),\\
 k\mathbb E\Delta^2&=\sigma^2+O(B/\sqrt L),\qquad
 k\mathbb E|\Delta|^3\lesssim L^{-1/2}.                                  \tag{19}
\end{split}
$$
For example $\Delta=((1-1/k)^{-1/2}-1)z+(a-Y)/\sqrt{L-a}$. In the second moment the centered-around-$a$ square gives $\mathbb E Y^2/a+O(a+1/k)$, and the other contributions are $O(B^2/k+B a/\sqrt L)$. We use $a=O(s^d)$, $s\le1/L$.

Write $p=\partial_zJ_\eta(L,z)$, $p'=\partial_{zz}J_\eta(L,z)$. They are bounded by $C_5 B,C_5$ respectively, independently of $K$ under the chosen restriction. Taylor expansion in $z$, followed by the change of the scale in (17), gives the following expression for (18):
$$
\begin{split}
 -\lambda+\frac z2p+\frac{\sigma^2}2p'
   +\eta\frac{K}{2\sqrt L}(P-C_0)
   + k\mathbb E\ell(I,T)+p\sqrt L(1-\mathbb E Y/a)
   +O(B^3/\sqrt L)+O_K(B^3/L).                                         \tag{20}
\end{split}
$$
In detail, the second derivative has Lipschitz constant $O(1+K/\sqrt L)$ by (9) and bounded $P'''$, giving the Taylor remainder using (19). The moments in (19) give errors $O(B^3/\sqrt L)$ or smaller in the linear and quadratic terms. Also $k\log(1-1/k)=-1+O(1/k)$, and the factor $L^{-1/2}$ changes by $L^{-1/2}(1/(2k)+O(k^{-2}))$. Replacing $\mathbb E P(z')$ in the latter contribution by $P(z)$ costs $O_K(B^2/L)$ by the pointwise size of $\Delta$. This proves (20) uniformly, so minimizing it is valid: both the exact minimizer and the minimizer of the action-dependent part are localized.

For the optimal recursion take the minimum in (16), expand $g_0^*(p)$ at $U'(z)$ using its Lipschitz derivative, and use (8). For the reoptimized recursion use (14)–(16) at its prescribed action and the second equation in (8). In each case (20) reduces to
$$
 \eta\frac K{\sqrt L}
    \left[\frac{P-C_0}{2}+b_0(z)P'+\frac{\sigma^2}2 P''\right]
  + O(B^3/\sqrt L)+O_K(B^3/L)+O(K^2 B^4/L),                              \tag{21}
$$
where $b_0(z)=z/2-(g_0^*)'(U'(z))$ for the optimal recursion and $b_0(z)=-z/2$ for the reoptimized one. The last error is the quadratic Taylor bound for $g_0^*$ and is absent in the latter case. By (9), $b_0(z)=-z/2+O(1/B)$ in either case. Hence the bracket before subtracting $C_0/2$ equals $-|z|^3+O(1+|z|)$ at infinity. Choose $C_0$ uniformly so the bracket is at most $-c_3 B^3$ everywhere for some $c_3>0$.

Choose $K$ sufficiently large to absorb the first error in (21) and the $B^3/\sqrt L$ errors in (15), then $\varepsilon$ sufficiently small and $L$ sufficiently large. The last two errors in (21) are absorbed, since their ratios to $K B^3/\sqrt L$ are $O_K(L^{-1/2})$ and $O(KB/\sqrt L)$. Thus (18) is **nonpositive** for $J_+$ and **nonnegative** for $J_-$, taking the restricted minimum in the optimal case and using the prescribed action in the reoptimized case.

## 7. Boundary comparison and induction

In the outer band $\varepsilon\sqrt L\le |z|\le2\varepsilon\sqrt L$, (9) and (15) give $J_-\le R\le J_+$ for all sufficiently large $L$. Indeed $P/\sqrt L\gtrsim \varepsilon^3 L$ there, dominating the logarithms, and the cubic error has already been absorbed by $K$. Fix $L_0$ sufficiently large so this holds for $L\ge L_0$ and the interior estimates hold there. For $L_0\le L\le2L_0$ throughout the enlarged band we can use $J_--C_6\le R\le J_++C_6$ with fixed $C_6$: the potentials are bounded and $0\le R\le\mathcal H=O(L)$ there since $\mathbb E(1-T)_+\le F(s)=O(a)$.

Use induction in $k$ for $L>2L_0$. For $R\le J_++C_6$, the restricted minimizer is an available action (or use reoptimization itself), so the upper recursion comparison suffices. For $R\ge J_--C_6$ we must also check every feasible successor outside the enlarged band in the optimal recursion. Such a successor requires acceptance with $T\ge\varepsilon L/2$, by (7); rejection remains within the band. This action costs at least $\varepsilon L/2-1$ immediately and its true continuation regret is nonnegative. The rejection continuation lower bound $J_-(L',z'_{\rm reject})-C_6$ is at most $C_7\varepsilon^2 L+O_K(1+\log L)$ by (9) and (17), where $C_7$ is independent of $K,\varepsilon$. Take $\varepsilon$ small enough and $L_0$ large enough to make this no larger than $\varepsilon L/2-1$. Therefore adding these actions cannot reduce the expected lower bound obtained by the restricted comparison. This proves both inductions without an assumption on the paths of optimal policies.

Initially $L=1/s$, $z=0$, so (17) yields $R=\lambda\log(1/s)+O(1)$. Also $\mathcal H(n,1)-H(n,1)=O(L^{-1/2})$ by (14). This proves the local theorem.

## 8. Evaluation and regularity

For example A, compare the density to the exact dyadic step of height $Cs$ on $[s,2s)$. The smoothing error on this interval is $O(s)$ over length $s^2$. Summing the scaled moments on the smaller dyadic intervals gives
$$
 \frac{m(s)}{Cs^3}=\frac32\sum_{\ell\ge1}2^{-3\ell}+O(s)
      =\frac3{14}+O(s),\qquad
 \frac{Q(s)}{Cs^4}=\frac73\sum_{\ell\ge1}2^{-4\ell}+O(s)
      =\frac7{45}+O(s).
$$
Thus (4) holds with $c_+=a/(Cs^2)=3/14+O(s)$, $c_-=2c_+$, $\sigma^2=98/135+O(s)$. Substitution proves (1), since $s\log(1/s)$ is bounded. As $\log n=3\log(1/s)+O(1)$, (12) gives a limiting ratio at least $7/(1080\pi)>1/504$ (use $\pi<22/7$). This proves (2).

To treat small relative jumps let $\delta=r-1\downarrow0$. We claim
$$
              \nu(1+\delta)=1+\delta/2-\tfrac14(\log2)\delta^2
                                      +O(\delta^3).                      \tag{22}
$$
Indeed the derivative-to-value ratio at zero of $\phi_v$, writing $e=v-1$, is
$$
          \frac{e}{\sqrt2}\,\frac{\Gamma((1-e)/2)}{\Gamma(1-e/2)}
          =\sqrt{\pi/2}\,e(1+e\log2+O(e^2)).
$$
The ratio follows by integrating the powers in §4 at zero on either side of 1, using $\Gamma(t+1)=t\Gamma(t)$. The linear term in the gamma quotient follows from the duplication identity $\Gamma(t)\Gamma(t+1/2)=2^{1-2t}\sqrt\pi\,\Gamma(2t)$ differentiated logarithmically at $t=1/2$. After normalizing to value one, the differential equation gives second derivative $-v$ and third derivative $O(e)$ at zero. The peak is a smooth function near 1 by the implicit function theorem (smooth parameter dependence follows also by the linear equation with these smooth initial data), hence
$$
              b(1+e)=\sqrt{\pi/2}\,[e+(\log2-1)e^2]+O(e^3).
$$
Equation (10) has nonzero derivative in $\nu$ there; substitution gives (22).

For example B, fix the integer $h$, $d=2h+2$, and take any sequence
$$
       0\le\delta_j\le[32(1+\|\theta'\|_\infty)]^{-1},\qquad
                        \delta_j\longrightarrow0.
$$
On each $s=s_j\le t<2s$ use
$$
       g(t)=t^{d-1}
         \left[1+\delta_j\,\theta((t-s)/s^2)\,
                             \theta(4(7/4-t/s))\right].
$$
Extend by zero at and below zero, and by $t^{d-1}(1-\theta(t-1))$ at $t\ge1$; again normalize to $f=Cg$. Junctions at positive dyadic endpoints are smooth. Each derivative of order $i\le h$ is $O(s^{d-1-2i})$ on its dyadic interval, tending to zero, so the extension is $C^h$ by successive use of the mean value theorem. On $(0,1)$ the rising factor can only help monotonicity, and the falling factor costs at most $8\delta_j\|\theta'\|_\infty t^{d-2}$ in the derivative. Thus this law also meets the 2020 typical conditions. Clearly $f(t)\sim Ct^{d-1}$.

For small $s=s_j$, (4) now holds with
$$
 c_-=\frac a{Cs^d},\qquad c_+=\frac{c_-}{1+\delta_j}.
$$
In fact on the left of 1 in the scaled coordinate the previous bump has ended, and on the right after the rising strip the multiplier is $1+\delta_j$. By the pure-power asymptotic, $c_+\to1/(d+1)$, $\sigma^2\to(d+1)/(d+2)$. Subtracting (5) and using (22),
$$
 V(n_j,1)-D(n_j,1)
      =\left(\frac{(\log2)^2}{8(d+2)}+o(1)\right)j\delta_j^2+O(1).        \tag{23}
$$
In particular the gaps along this sequence of horizons are bounded **if and only if** $\sup_j j\delta_j^2<\infty$. Take $\delta_j=j^{-1/4}$ for all sufficiently large $j$ to obtain (3). This is an if-and-only-if for these laws along the chosen horizons, not a criterion over all distributions or all horizons.

## 9. Prior work and checks

Sources checked 13 December 2026. The principal comparison is with [Arlotto–Xie, 2020, Definition 1, Theorem 1, (18), (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf). Their logarithmic upper bound allows our logarithmic example. The narrower class of [Arlotto, Kuo and Xie, 2026, Definition 1](https://arxiv.org/pdf/2611.37827#page=9) includes a power-rate condition on inverse elasticity; our claims do not contradict their fluctuation results. [Chen, Chen, Wang and Zhang, 30 November 2026, Theorem 4.1](https://cc8029.github.io/papers/chen_chen_wang_zhang_resource_allocation_26.pdf#page=15) prove bounded online gaps uniformly over compact interior load sets with local regularity. Here the initial load tends to zero and every new scale can encounter a thinner transition. The static-dual comparison is made at that moving transition, not at a fixed interior load. No priority claim, formal verification or external peer review is implied.

Run **python3 -IB verify.py** and compare **replay.txt** for separate exact-arithmetic diagnostics. All asymptotic conclusions above use the analytic proof, not numerical matching of differential equations.

