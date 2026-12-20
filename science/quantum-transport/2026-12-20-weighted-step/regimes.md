---
title: "Weighted transitions with large and sparse pole budgets"
date: "20 December 2026"
geometry: margin=0.80in
fontsize: 11pt
---

## 1. Results

Use the scalar or two-port model, target, weight and notation of [weighted.md](weighted.md). In particular $\nu_i>0$ includes the possible algebraic tail jump at infinity, $L=\log(1/\varepsilon)$, $\mathcal A=\sum_i1/\nu_i$ and $k$ counts distinct poles in one half-plane. Let $d_k$ be the least degree counting multiplicity in that half-plane. Set $c=\mathcal A/(2\pi^2)$.

**Proposed large-budget theorem.** Whenever $k/L\to\infty$,
$$
                 d_k=\max\{cL^2,2cL^2-k\}+o(L^2).                 \tag{1}
$$

**Proposed sparse theorem.** Whenever $k/\sqrt L\to\infty$ and $k/L\to0$,
$$
                 d_k\sim\frac{kL}{4e}\exp\left(\frac{\mathcal A L}{2k}\right).
                                                                    \tag{2}
$$
In (2) only, if the tails have different targets and the superpolynomial alternative is used to omit a jump at infinity, additionally assume $\int_{|x|>W/3}\omega\le\varepsilon^2$ for some $W\ge L^2$ with $\log W=o(k)$. This holds for compact windows and exponentially decaying weights.

Both constructions preserve the optimal order of peak delay from [weighted.md](weighted.md). They generalize the [simple and repeated pole construction](../2026-12-19-repeated-poles/splice.md) and the [sparse construction](../2026-12-19-polarization/sparse.md). The main additional synthesis issue in (1) is obtaining the required attenuation at the beginning of a repeated-pole band for every exponent, without spoiling boundedness inside that band or outside it.

## 2. Preparations for a large budget

The lower estimate follows immediately from the [semicircle bound](../2026-12-19-repeated-poles/semicircle.md), with the local chart and negative weight exponent extension of [weighted.md](weighted.md), Section 4. That proof gives
$$
                  d+k_{\rm actual}\ge (2c-o(1)) L^2 .
$$
Use $k_{\rm actual}\le\min(k,d)$.

For the upper bound use local gates at all listed cuts and the rational partition of [weighted.md](weighted.md), Section 3. Fix a cut and write $\nu=\nu_i$, $\xi$ for the working loss, $\ell=\log(1/\xi)$, $a=\xi^{1/\nu}$, $W\ge\ell^2$ with $\log W=o(\ell)$ as in that paper, $V=\log(W/a)$ and $u=\log(|x|/a)$ in the local coordinate. We aim for
$$
 h(x)\le C_\nu e^{-\nu u}(2+u)^{-12}+C_\nu\xi^2,\qquad
                       a\le|x|\le W/2.                            \tag{3}
$$
Let $0<\alpha<1$ be fixed. Split at $b=\sqrt\alpha\,\ell/\nu$, with $R_0=ae^b$. The gate below $R_0$ will use simple poles. The gate above $R_0$ will use repeated poles. Write $c_i=1/(2\nu\pi^2)$.

For both gates fix a lattice of spacing $h>0$ with mass $1/S(h)$ at each site, using the [lattice notation](../2026-12-19-polarization/lattice.md). We take $h$ small, so $G(1/h)=1/(hS(h))$ is close to $2/\pi^2$. In both applications below the construction in [weighted.md](weighted.md), Section 2, produces multiplicities $m_j$ at $v_j$ on a finite interval $[s,t]$, with widths $\gamma_j=a e^{v_j}$ and potential
$$
 \Psi(v)=\sum m_j f(v-v_j)\ge F(v)=A v+C\log(2+v)+B ,
                 \qquad s\le v\le t.
$$
Use any fixed positive constants $A,C$, $B\ge1$, and round to a prescribed fixed even multiple. Override the lattice on the first $\sqrt\ell$ units starting at $s$ by a fixed unit lattice. The argument there uses only the Lipschitz bound on $F$, here at most $A+C/2$. It gives
$$
 \sum m_j=\frac{A G(1/h)}2(t^2-s^2)+o(\ell^2),
 \qquad
 \sum m_j(1+v_j-s)e^{s-v_j}\le C_0(1+B+s),                     \tag{4}
$$
and $O_h(\ell)$ sites. Indeed the override now costs $O_{A,C,B}((1+s+\sqrt\ell)\sqrt\ell)=o(\ell^2)$. In the second estimate the fixed initial lattice suffices, since the later pattern is exponentially discounted. Thus $C_0$ can be independent of $h,\alpha,B$ for sufficiently large $\ell$ with fixed choices. There is a site at $v=s$ by endpoint padding.

## 3. Simple poles on the inner band

Apply (4) on $[0,b+\log 2]$ with $A=\nu/2$, $C=7$. Set
$$
 U(x)=\prod_j(x+\gamma_j)^{m_j},\qquad
 V_1(x)=\prod_j(x-\gamma_j)^{m_j},\qquad
 w_s=\frac{U^2}{U^2+V_1^2}.
$$
The error for $a\le|x|\le 2R_0$ is at most $e^{-2\Psi(u)}$, giving (3) there. All lower poles are simple and imaginary. Indeed $V_1/U$ has modulus strictly below one for $\Re x>0$ and above one for $\Re x<0$, allowing poles in the latter assertion. On the positive imaginary axis the accumulated phase change in magnitude
$$
                \Phi(y)=2\sum_j m_j\arctan(y/\gamma_j)
$$
increases strictly from zero to $\pi\sum m_j$. Hence the roots of $U^2+V_1^2$ there are given by $\Phi(y)=(l-1/2)\pi$ for $1\le l\le\sum m_j$, with conjugates below. By (4), $\Phi(y)\le C y/a$, so the first root is at least $c_0 a$. The number through $y$ is at most $2\Phi(y)/\pi$. Integrating that count against $dy/y^2$ from $c_0a$ and using $\arctan(y/\gamma)\le\min(y/\gamma,\pi/2)$ gives a reciprocal width sum bounded by
$$
             C\sum_j m_j(1+\log(\gamma_j/a))/\gamma_j=O(1/a).
$$
This constant is independent of $h,\alpha$ for sufficiently large $\ell$. The degree and count are both
$$
                  \frac{\nu G(1/h)}4 b^2+o(\ell^2).              \tag{5}
$$
For later use the largest width is at most $C\sum m_j\gamma_j=O_h(\ell^2 W)$ since at the last root $\pi/2=2\sum m_j\arctan(\gamma_j/y)$.

## 4. Repeated poles starting at positive log distance

Take $q=\lfloor(\nu+1)/2\rfloor$, $r=\max(1,q)$ and $\delta_0=2q-\nu\in(-1,1]$. Use (4) on $[b,V]$ with $A=\nu$, $C=30+2q$, $B$ sufficiently large and multiples of $2r$. The degree of the pole list is
$$
                 \frac{\nu G(1/h)}2 (V^2-b^2)+o(\ell^2).         \tag{6}
$$
Form $A_0(x)$ and $B_0(t)=1/A_0(it)$ by the formulas for $A,B_0$ of [weighted.md](weighted.md), Section 2, for this list. Put $P=\sum m_j/(r\gamma_j)$. By (4),
$$
         1/R_0\le P\le C_\nu(1+B+b)/R_0 .
$$
We have $0\le A_0(x)\le\min(P^{2q},|x|^{-2q})$. For $0<t<R_0$, $B_0(t)\le P^{-2q}$ by the same logarithm estimate as there. For $R_0\le t\le W$, $v=\log(t/a)$, use
$$
           B_0(t)\le C_\nu e^{-B}a^{2q} e^{\delta_0 v}(2+v)^{-30-2q}.
                                                                    \tag{7}
$$

Let $M$ be the smallest even integer with $M\log 2\ge\nu b+12\log(2+b)$. Modify the factors by
$$
 A_1(x)=A_0(x)\left(\frac{x^2-R_0^2}{x^2+R_0^2/2}\right)^M,\qquad
 B_1(t)=B_0(t)\left(\frac{t^2-R_0^2/2}{t^2+R_0^2}\right)^M .
$$
They are nonnegative on the line with $B_1(t)=1/A_1(it)$. Then $A_1\le2^M A_0$ everywhere and $A_1\le A_0$ on $|x|\ge R_0$. Also $B_1\le B_0$ everywhere and $B_1\le 2^{-M}B_0$ for $0\le t\le R_0$.

Form the integral $H_0$ of [weighted.md](weighted.md) using $A_1,B_1$ with the same $g(x)=W/\sqrt{x^2+W^2}$. The same polynomial division applies, adding a denominator factor of width $R_0/\sqrt2$ and multiplicity $M$. For $x>0$ split $E=g-H_0$ at $t=R_0$ into $E_-$ and $E_+$. On the lower part $A_1 B_1\le1$ so $E_-\le g$. For $R_0\le x\le W/2$,
$$
 E_-\le C 2^{-M}(R_0/x)^{2q+1}
        \le C_\nu e^{-\nu u}(2+u)^{-12}.
$$
Indeed $2^{-M}\le e^{-\nu b}(2+b)^{-12}$ and $2q+1>\nu$.

On that same middle range and on $x>W/2$, the estimates for $E_+$ in (9) of [weighted.md](weighted.md) hold unchanged since $A_1\le A_0$, $B_1\le B_0$, and (7) holds on the integration interval. For $0<x<R_0$, the kernel below $W/2$ costs at most $C(x/R_0)e^{b-v}dv$ in the variable $v$. On $[W/2,W]$ it integrates to $O((x/R_0)e^{b-V})$. Since $\delta_0\le1$ we get
$$
 E_+\le C_\nu e^{-B}\, 2^M P^{2q}a^{2q} e^{\delta_0 b}
                             (2+b)^{-29-2q}
         \le C_\nu e^{-B}(1+B)^{2q}.
$$
Here $2^M\le4e^{\nu b}(2+b)^{12}$, so the exponential powers cancel exactly. For large enough fixed $B$, $E_+\le g$ everywhere. Therefore $|H_0|\le g$ globally. The same truncated compensation gives a bounded probability $w_r$ satisfying (3) on $R_0\le|x|\le W/2$. The extra compensation and shifted factors cost $O(\ell)$ degree and at most two sites. Their reciprocal width sum is $O(M/R_0+\ell/W)=O(1/a)$, and the base sum is $rP=O(1/a)$.

## 5. Joining and meeting the large budget

Use the convex combination $w=M_0 w_s+(1-M_0)w_r$ with
$$
      M_0=\frac1{1+(x/(\sqrt2R_0))^{2n}},\qquad n=\lceil4\ell\rceil .
$$
The wrong coefficient is at most $2^{-n}$ both below $R_0$ and above $2R_0$, giving (3). The $n$ extra lower poles have heights $\sqrt2R_0\sin((2j+1)\pi/(2n))$, $0\le j<n$, and reciprocal height sum $O(n\log(n+1)/R_0)=o(1/a)$ for fixed $\alpha>0$.

After assembling all cuts by the rational partition, use the common denominator in the two-port factorization. For a possible jump at infinity take $W=\ell^2$ in that gate. Under inversion, an imaginary pole of width $\gamma$ contributes $\gamma$ to the new reciprocal width sum. The simple pole widths there are $O_h(\ell^2 W)$, and the repeated ones at most $W$. Each mask pole $z$ near that cut contributes $|z|^2/|\Im z|$ under inversion, so all mask poles together cost $O(R_0 n\log(n+1))$. The resulting polynomial delay cost of the entire infinity gate is negligible against the scale at any finite cut. This proves the simultaneous delay claim at fixed $h,\alpha$, with constants independent of them once the threshold is passed.

Take $\xi$ a fixed small multiple of $\varepsilon$. For fixed $\alpha,h$ the location count divided by $L^2$ is at most
$$
            \alpha c\,\frac{G(1/h)}{2/\pi^2}+o(1),
$$
and the total degree divided by $L^2$ at most
$$
            (2-\alpha)c\,\frac{G(1/h)}{2/\pi^2}+o(1),
$$
by (5) and (6). Along subsequences with $k/L^2\to\kappa\in(0,\infty]$, take $\alpha<\min(1,\kappa/c)$ and $h$ small enough for strict count slack. Send $h$ to zero and $\alpha$ up to the endpoint using $G(1/h)\to2/\pi^2$. If $\kappa=0$ use only the local gates of [weighted.md](weighted.md), with constant lattice spacing $h$ on the entire range. Their $O_h(L)$ count fits since $k/L\to\infty$, and they approach degree coefficient $2c$ as $h\downarrow0$. The uniform error and delay constants allow diagonal choices in all cases. This proves (1). For a sequence with varying ratios, one can take a finite mesh of admissible $\alpha$ values with strict count slack at any fixed positive granularity, using the all-repeated choice at its lower end, and refine as the thresholds are reached.

## 6. The sparse regime

We give the changes to the [sparse proof](../2026-12-19-polarization/sparse.md) explicitly. Here $R=\mathcal A L/(2k)\to\infty$, $R=o(\sqrt L)$, $T_i=L/\nu_i$ and $\sum_i T_i=2kR$. In particular $R=o(k)$ and $\sqrt L=o(k)$.

### Lower estimate

Take $d\le kLe^R$ by subsequences. With $A=\sqrt L$ use the semicircle argument as in Section 1 of the sparse proof, replacing the three powers controlling endpoint clearance, disk sizes and angular exclusions by $q_0,q_0^2,q_0^3$ with $q_0=e^{-A/32}$. The log-degree cost is $o(A)$. Use the threshold $\exp(-L+\nu_i s+(|\nu_i-1|+1)A)$ from [weighted.md](weighted.md) on the middle interval and, if necessary, increase the margin constant to keep this threshold small. Thus after contraction each cut has a potential $F_i(u)$ with
$$
 F_i(u)\ge \nu_i u-C\sqrt L\ge c_0 u,\qquad
                  C_0\sqrt L\le u\le T_i-C_0\sqrt L .
$$
All constants may depend on the finite exponent list. The total count is at most $k$ and total mass at most $d+k$.

For fixed small $\delta>0$, let $n_i$ count sites at this cut in $[C_0\sqrt L,\delta T_i)$. The argument of Section 2 there gives
$$
               \delta T_i\le 2Rn_i+O(\delta k\log(1/\delta))+o(k).
                                                                    \tag{8}
$$
Indeed discount exterior sites to endpoints and add at most two sites. If $n_i+2\ge\delta T_i/(2R)$ the estimate is immediate. Otherwise the greedy cover by occupied unit bins uses at most $p\le n_i+2=O(\delta k)$ segments. The local lower bound $c_0u$ implies the covering inequality $u e^{|u-b|}\le C_1(M_b+L)$ of that proof, with $M_b$ the exponentially discounted bin masses, $\sum M_b=O(d+k)$. The positive mass terms in the summed log-length bound cost $O(p\log(1+C k/p))$, and the endpoint terms after the last short initial portion cost at most
$$
 \log L+2\sum_{l=1}^p\log(C_2 k/l)
$$
since $L/(2R)=k/\mathcal A$. Both give the stated error, including $O(\sqrt L+R)=o(k)$ at the ends.

Now split each $[\delta T_i,T_i-C_0\sqrt L]$ into a fixed number $J$ of nearly equal blocks. Use the random internal division shifts, discounting and periodization in Section 3 of the sparse proof. By (8) their total count and length satisfy
$$
 N_*\le(1-\delta)k+O(\delta\log(1/\delta)k/R)+o(k/R),
 \quad H=(1-\delta)\mathcal A L-O(\sqrt L).
$$
The summed projected mass is at most $(1+o(1))(d+k)$ for some divisions by the same averaging argument. For a block $b$ of length $h_b$, write $t_b=(\nu_i\inf b-C\sqrt L)/L$ and $\rho_b$ for its assigned count divided by $h_b$. Periodization gives mass at least $h_b L t_b G(\rho_b)$. In the length-weighted average the term $\log t_b$ converges to
$$
          \frac1{1-\delta}\int_\delta^1\log t\,dt + O_\delta(1/J)
$$
because the same rescaled range occurs at each cut. The upper bound $x_*$ for $N_*/H$ obtained above satisfies $x_*\sim1/(2R)$ and $1/(2x_*)\ge R-O(\delta\log(1/\delta))-o(1)$. The global tangent of $\log x+1/(2x)$ at $x_*$ and $G(x)\ge x e^{1/(2x)}/4-O(x)$ therefore give
$$
 \liminf \frac d{kLe^R}\ge
 \frac{1-\delta}{4}
 \exp\left(\frac1{1-\delta}\int_\delta^1\log t\,dt
        -O(\delta\log(1/\delta))-O_\delta(1/J)\right),
$$
as there. Send $J$ to infinity and then $\delta$ to zero.

### Upper estimate

In the single gate construction of [weighted.md](weighted.md) require $\Psi(v)\ge F_i(v)=\nu_i v+14\log(2+v)+B$ on $[0,V_i]$, $V_i=\ell/\nu_i+\log W$. Here $W$ can be taken with $\log W=o(k)$ by the additional assumption when needed. For the infinity gate take $W=\ell^2$. The widths need not come from a lattice if (6) there holds. Choose the same multiplicity $m$ for every site on every axis, rounding $\ell e^{R+\eta}/(4e)$ upwards to a common multiple of all $2r_i$ with $r_i=\max(1,\lfloor(\nu_i+1)/2\rfloor)$. Here $\eta>0$ is fixed.

At a given cut set $K_i=r_i(B+\nu_i+20)$ and place the first site at $v_1=\log(m/K_i)$. On $[0,v_1]$ it supplies at least $2K_i e^v\ge F_i(v)$. Divide $[v_1,V_i]$ into $J$ equal subintervals, with right ends $b_j$. Include all endpoints and subdivide equally into the minimum number of gaps of length at most
$$
 s_j=2\log(4m/F_i(b_j))=2(R+\eta-1-\log(j/J)+o(1)).
$$
Two neighboring sites supply at least $4m e^{-s_j/2}$ on their gap. Each site is counted just once. For fixed $J$ the minimum gap length goes to infinity, so
$$
        \sum \frac m{r_i\gamma_j}=(1+o(1))K_i/(r_i a)
$$
by the geometric tail after the first site. Thus the delay and error constants of [weighted.md](weighted.md) hold uniformly for large enough $\ell$. For the inverted gate the reciprocal width cost is at most $O((km+\ell)W)=e^{o(\sqrt L)}$, negligible compared with any finite scale $1/a$.

Since $\sum_i(V_i-v_1)=\mathcal A L+o(k)$, summing the gap counts yields
$$
 N\le k-\frac{k}R
      \left(\eta-1-\frac1J\sum_{j=1}^J\log(j/J)+o(1)\right).
$$
All ceilings and the partition and compensation locations cost $O(J+1)=o(k/R)$. Choose $J$ large enough that the parentheses eventually exceed $\eta/2$. This proves feasibility with degree at most $km+O(\ell)$. Use a fixed small working-loss multiplier and let $\eta\downarrow0$ diagonally to obtain (2).

This is an AI-assisted mathematical derivation for independent review.
