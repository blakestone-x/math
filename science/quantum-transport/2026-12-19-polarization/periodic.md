# Rational switches from arbitrary periodic coverings

This is the construction for a number of distinct pole locations proportional to the logarithm of inverse loss. It uses the same kernel as the [semicircle lower bound](../2026-12-19-repeated-poles/semicircle.md) and adapts the integral step and unitary realization in the [large-budget construction](../2026-12-19-repeated-poles/splice.md). All statements below are per switch until the final section.

## 1. The synthesis rule

Write $\xi$ for a working power loss, $\ell=\log(1/\xi)$, $a=\sqrt{\xi}$, $W=\ell^2$. Use
$$
 f(u)=\log\frac{1+e^{-|u|}}{1-e^{-|u|}},\qquad f(0)=+\infty .
$$
A periodic covering of period $T>0$ consists of $n$ sites in $[0,T)$ carrying positive real weights of total mass $M$. Repeat these sites and weights periodically on the entire line to give a measure $\mu$ with $f*\mu\ge1$ everywhere.

Partition $0\le r\le1/2$ into finitely many intervals. On each interval choose any one periodic covering, writing $n,T,M$ for the resulting piecewise constant data. We construct a two-port rational inner gate with real energy coordinate $x$ centered at its desired change. Its ideal routing is identity on the left and exchange on the right, ignoring phases. Its wrong probability $h$ satisfies
$$
 h(x)\le C e^{-2u}(2+u)^{-12}+C\xi^2,\qquad
          u=\log(|x|/a),\qquad a\le |x|\le W/2.                   \tag{1}
$$
Use the trivial bound one elsewhere. Its location count $k$, determinant degree $d$ and peak proper delay $D$ satisfy
$$
 \begin{aligned}
 k&\le\ell\int_0^{1/2}\frac{n}{T}\,dr+o(\ell),\\
 d&\le\ell^2\int_0^{1/2}2r\frac{M}{T}\,dr+o(\ell^2),\qquad
 D\le C/a.                                                        \end{aligned}\tag{2}
$$
The constants $C$ in (1)–(2) can be chosen independent of the partition and coverings once $\ell$ is sufficiently large for those fixed choices. This uniformity permits diagonal limits of increasingly accurate finite choices.

## 2. From periodic real masses to finite pole counts

Put $v=\log(\gamma/a)$ for a pole width $\gamma$. Our intermediate goal is a finite set of $v_j\in[0,V]$, $V=\log(W/a)$, with positive even integer multiplicities $m_j$ such that
$$
 \begin{aligned}
 \Psi(v)&:=\sum_j m_j f(v-v_j)\ge G(v)
       :=2v+12\log(2+v)+B \qquad (0\le v\le V),\\
 P&:=\sum_j m_j/\gamma_j\le C_0(1+B)/a,
          \qquad \gamma_j=a e^{v_j}.                              \end{aligned}\tag{3}
$$
Here $B\ge1$ will be a large absolute constant, and $C_0$ is independent of $B$. We require the count and total multiplicity to obey the first two bounds in (2).

Multiply the partition endpoints by $\ell$ and extend the last interval to $V=\ell/2+2\log\ell$. On $[0,\sqrt\ell]$ override the first pattern by a fixed covering, for instance the unit lattice of weight $1/f(1/2)$ per site. This leading interval costs only $O(\sqrt\ell)$ sites and $O_B(\ell)$ mass. Its purpose is uniform control of the narrowest poles.

Here is the finite construction on one scaled interval $[b,c]$ with its own periodic measure $\mu$. Extend $G$ constantly to the negative axis, so it is 8-Lipschitz. The number
$$
 H_\mu=8\sup_v\int |v-w| f(v-w)\,d\mu(w)
$$
is finite by periodicity, exponential tails and $|s| f(s)\to0$ as $s\to0$. Assign mass $G(w)+H_\mu$ times the original weight at each repeated site $w$. The new infinite potential at $v$ is at least
$$
          (G(v)+H_\mu)(f*\mu)(v)-H_\mu\ge G(v).
$$
At a site use the infinite potential directly. Retain the sites in $[b,c]$. Move all omitted sites $w<b$ to $b$ with their new weights multiplied by $e^{w-b}$ and all $w>c$ to $c$ with weights multiplied by $e^{c-w}$. These two padding masses are finite. On the whole target interval this only increases the potential since
$$
          f(t+s)\le e^{-s} f(t)\qquad (t,s\ge0),
$$
by the positive odd exponential series. Round each resulting mass **up** to the next even integer, retaining exact even integers. Combine coincident sites by addition. This proves the first inequality in (3).

On any such interval the site count is at most $(c-b)n/T+O_\mu(1)$. The sum of the retained real masses is
$$
     \frac{M}{T}\int_b^c 2v\,dv+O_{\mu,B}(\ell\log\ell).
$$
Indeed integrating the linear term period by period costs only a bounded discrepancy per complete period, with incomplete periods costing $O_\mu(\ell)$, and the remaining weight per site is $O_{\mu,B}(\log\ell)$. The end masses and rounding cost $O_{\mu,B}(\ell)$. This proves the first two estimates of (2) for these poles, including the negligible initial override and last extension. Each unit interval in $v$ carries at most $C_\mu(1+B+v)$ multiplicity from this pattern, including its two endpoint masses when present. After discount by $e^{-v}$, all patterns except the initial fixed one contribute $o(1)(1+B)$ for any fixed finite choices. The initial one contributes $O(1+B)$ with an absolute constant. This gives the claimed bound for $P$.

## 3. A bounded rational probability

Define on the energy line
$$
 R(x)=\prod_j\left(\frac{x-i\gamma_j}{x+i\gamma_j}\right)^{m_j},
 \qquad A(x)=\frac{2-R(x)-1/R(x)}{4x^2}.
$$
Even multiplicities give $R(0)=1$, so $A$ is regular at zero. For real $x$, a continuous phase of $R$ from zero has derivative $\sum_j 2m_j\gamma_j/(x^2+\gamma_j^2)\le2P$. Thus
$$
                 0\le A(x)\le\min(P^2,x^{-2}),\qquad A(0)=P^2.
$$
The even real rational function $A$ can be written $N(x^2)/D_0(x^2)$ with
$$
 D_0(y)=\prod_j(y+\gamma_j^2)^{m_j}.
$$
The numerator degree in $y$ is strictly smaller than that of $D_0$, by cancellation at zero and decay at infinity. For $t>0$ the even multiplicities imply
$$
 R(it)=\exp[-\Psi(\log(t/a))],\qquad
 B_0(t):=\frac1{A(it)}
       =\frac{t^2}{\sinh^2(\Psi(\log(t/a))/2)}.                    \tag{4}
$$
Use the continuous values $B_0(0)=P^{-2}$ and $B_0(\gamma_j)=0$. In particular $N(-t^2)\ne0$ for $0\le t\le W$. At the widths themselves this follows because $1/R$ has a pole of full order there. The factor $x^{-2}$ in $A$ turns the linear growth $2v$ in (3) into a bound of order $a^2$ on $B_0$ even at large $t$.

For $0<t<a$ use $\log((\gamma+t)/(\gamma-t))\ge2t/\gamma$ for each pole. This yields $\Psi(\log(t/a))\ge2Pt$, so $B_0(t)\le P^{-2}$. The initial padding or the site at zero ensures $P\ge1/a$. For $a\le t\le W$, (3)–(4) give
$$
       B_0(t)\le C_1 e^{-B} a^2(2+\log(t/a))^{-12}.
$$
Choose $B$ so large that $C_1 e^{-B} C_0^2(1+B)^2\le1$. Therefore $0\le A(x)B_0(t)\le1$ for every real $x$ and $0\le t\le W$.

Define
$$
 H_0(x)=\frac{2x}{\pi}\int_0^W
       \frac{1-A(x)B_0(t)}{x^2+t^2}\frac{dt}{\sqrt{1-t^2/W^2}}.
$$
The polynomial $D_0(y)-B_0(t)N(y)$ vanishes at $y=-t^2$ including $t=0$ and each $t=\gamma_j$. Division by $y+t^2$ leaves a polynomial of degree less than $\deg D_0$ with coefficients continuous in $t$. Thus $H_0$ extends to a real odd rational function with denominator $D_0(x^2)$. For $x>0$ the corresponding integral with numerator one equals $g(x)=W/\sqrt{x^2+W^2}$ by $t=W\sin\theta$ and then $s=\tan\theta$. Consequently $0\le H_0(x)\le g(x)$.

For $a\le x\le W/2$ and $u=\log(x/a)$ we obtain
$$
   0\le g(x)-H_0(x)\le C\frac{a^2}{x^2}(2+u)^{-12}.             \tag{5}
$$
Indeed factor out $A(x)\le x^{-2}$. The remaining integral from $0$ to $a$ costs $O(a^2 e^{-u})$ by $B_0\le a^2$. On $[a,W/2]$ use $v=\log(t/a)$ and $x\,dt/(x^2+t^2)\le e^{-|u-v|}dv$. The bound is a constant times
$$
 a^2\int_0^V e^{-|u-v|}(2+v)^{-12}dv\le C a^2(2+u)^{-12}
$$
by splitting at $u/2$. On $[W/2,W]$ use the same pointwise bound for $B_0$ and the bounded integral with numerator one. This proves (5) uniformly in the coverings.

With $N_0=\lceil4\ell\rceil$, compensate $g$ by the partial series
$$
 H(x)=H_0(x)\sum_{j=0}^{N_0}\frac{\binom{2j}{j}}{4^j}
               \left(\frac{x^2}{x^2+W^2}\right)^j,\qquad
 q(x)=\frac{1+H(x)}2 .
$$
The full series sums to $1/g(x)$ and all coefficients are between zero and one. Thus $|H|\le1$ on the whole line, and $0\le q\le1$. For $|x|\le W/2$ the omitted series is at most $C 5^{-N_0}=O(\xi^2)$. By oddness and (5) the probability $q$ has the step error (1).

## 4. Realization, motion and the location budget

Take
$$
 \Delta(x)=(x+iW)^{N_0}\prod_j(x+i\gamma_j)^{m_j}.
$$
Both $q|\Delta|^2$ and $(1-q)|\Delta|^2$ are real polynomials of degree at most $2\deg\Delta$, nonnegative on the whole real line. Factor them respectively as $|V_1|^2$ and $|U_1|^2$ by splitting each conjugate root pair and taking half of every real root multiplicity. The gate
$$
 S(x)=\frac1{\Delta(x)}
   \begin{pmatrix} U_1(x)&V_1(x)\\-V_1^\#(x)&U_1^\#(x)\end{pmatrix}
$$
uses coefficient conjugation $\#$. It is unitary on the real line and analytic contractive in the upper half-plane by the maximum principle applied to scalar matrix elements between unit vectors. Its determinant is $\Delta^\#/\Delta$. Thus $N_0$ adds $O(\ell)$ degree and at most one location. The proper delay matrix $-iS^*S'$ is positive semidefinite by differentiating contractivity in the upward direction. Its trace, the phase derivative of the determinant, is at most $2(P+N_0/W)=O(1/a)$. This proves (2).

Use twelve such gates in the directional optimum, with independent choices of patterns. Translate the finished gates with their cuts. Premultiply the far-left permutation by each gate on its exchanging row pair in order of increasing cut. This is the setting of Sections 4–5 of the [degree theorem](../2026-12-19-directional-maximum/cost.md) and Section 6 of [the splice construction](../2026-12-19-repeated-poles/splice.md). On $|x|\le W/2$, (1) gives $\int h\,dx=O(a)$ and $\int |x| h\,dx=O(\xi)$. Outside any fixed collar the pointwise error there is $O(\xi)$. All local bounds apply at once for absolute energy at most $W/3$ since the cuts stay bounded. The remaining far tails cost $o(\xi)$ against all relevant weighted Fermi differences. Within any one collar, replacing the other gates by phased permutations costs $O(a)$ in amplitude. Thus every entry forbidden by both adjacent permutations has probability $O(\xi)$. Row and column sums leave a mixture of the adjacent permutations up to $O(\xi)$, with wrong weight at most $2h+O(\xi)$. The same Brouwer argument in the five price coordinates restores heat and the four probe constraints exactly by shifts $O(a)$. A reward gap vanishing linearly at each ideal cut then gives total loss $O(\xi)$. The constants are independent of the fixed pattern choices. Peak delay of the product is bounded by the sum of the trace bounds, and degree and location counts are at most the respective sums.

For desired loss $\varepsilon$, use $\xi$ equal to a sufficiently small fixed multiple of $\varepsilon$, so $\ell=L+O(1)$ with $L=\log(1/\varepsilon)$. If the sum of the location integrals in (2) is strictly below $\liminf k/L$, the actual integer counts fit for all sufficiently large $L$. To approach the budget boundary, dilate the sites and period of each fixed pattern by a factor $1+\theta$. This strictly decreases location density. The masses can be inflated by a factor tending to one as $\theta\downarrow0$ to retain covering. Indeed on the original period the dilated potential is $\int f((1+\theta)(v-w))d\mu(w)$. Its minimum has lower limit at least one by compactness, lower semicontinuity of $f$ and Fatou's lemma along converging minimizing points. Hence the degree integral changes by $o(1)$.

Any sequence of finite choices approaching an infimum with strict location slack can now be used diagonally. Take increasing thresholds in $L$ so that each choice fits the integer budget, satisfies the uniform error and delay estimates, and attains its degree bound up to a normalized error tending to zero. Use that choice until the next threshold. This retains peak delay $O(\varepsilon^{-1/2})$ without requiring any uniform convergence rate over periodic patterns.

This is an AI-assisted research proposal for independent review.
