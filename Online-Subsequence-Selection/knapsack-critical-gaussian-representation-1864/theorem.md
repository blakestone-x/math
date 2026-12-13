# Exactly which deficit profiles occur at the square-root boundary?

A bounded error in a power-law lower tail on the relative scale $\sqrt t$ permits persistent oscillations in the expected count packed offline. We describe all possible sequences up to a vanishing additive error. The representing object is a **positive** measure with bounded interval discrepancy. The same sequences occur for discrete, singular continuous and smooth laws.

## 1. Statement

For $n$ iid copies of one fixed positive size $W$, with unit reward and capacity one, write $P_n$ for the offline maximum count. Absence at $+\infty$ is allowed and never selected. Set
$$
 H_n=\sup\{n\mathbb E b(W): 0\le b\le1,\ n\mathbb E[W b(W)]\le1\},
 \qquad \Delta_n=H_n-\mathbb E P_n .
$$
Here $b$ is a measurable selection probability and absence contributes zero. The expected-budget bound splits any boundary atom as necessary. Fix $d>0$, and put
$$
 a_0=\frac d{d+1},\qquad
 \gamma=\frac1{d+1},\qquad a=\frac\gamma2,\qquad
 c=\frac{d+1}{d+2},\qquad \tau_n=\frac{(a_0 n)^a}{a}.
$$
With $Z$ standard normal let
$$
       K(x)=\mathbb E(\sqrt c\, Z-|x|)_+,\qquad
       \int_{\mathbb R}K(x)\,dx=\mathbb E(\sqrt c\,Z)_+^2=\frac c2 .
$$
Call a positive locally finite Borel measure $\mu$ on $\mathbb R$ admissible if
$$
       D_\mu:=\sup_{u<v}|\mu((u,v])-\gamma(v-u)|<\infty.                \tag{1}
$$
All convolutions below are over the **whole real line**. In particular $(K*\mu)(r)=\int K(r-x)\,d\mu(x)$, an absolutely convergent integral by (1) and the Gaussian tail.

**Theorem.** A real sequence $(D_n)$ is of the form $\Delta_n+o(1)$ for some fixed size law satisfying
$$
                     F(t)=t^d(1+O(\sqrt t))\qquad(t\downarrow0)         \tag{2}
$$
if and only if for some admissible $\mu$,
$$
                     D_n=\frac12+(K*\mu)(\tau_n)+o(1).                 \tag{3}
$$
Each such sequence can be realized separately by each of the following fixed probability laws satisfying (2):

* a strictly positive $C^\infty$ density on $(0,\infty)$, extending continuously by zero at zero if $d>1$;
* a purely atomic law;
* an atomless singular law giving positive probability to every open subinterval of $(0,\infty)$.

For the fractional offline optimum, omit $1/2$ in (3). The statement is about expected values, not random equality of packed counts.

**Normalization and uniqueness.** The constant measure $\gamma\,dx$ gives $C_d=1/2+c\gamma/2=1/2+1/[2(d+2)]$. More generally,
$$
 \left|\int_u^v\left(\frac12+(K*\mu)(r)-C_d\right)dr\right|
                      \le\frac c2 D_\mu \qquad (u<v).                  \tag{4}
$$
Two admissible measures give the same sequence modulo $o(1)$ if and only if their difference translated to a moving origin tends vaguely to zero at $+\infty$: for every continuous compactly supported $f$,
$$
              \int f(x-r)\,d(\mu_1-\mu_2)(x)\longrightarrow0
                                  \qquad(r\to+\infty).                \tag{5}
$$
In particular changing a bounded-discrepancy extension on a fixed left half-line does not change (3).

## 2. The asymptotic operator on a bounded primitive

We use [Theorem A, formulas (3) and (6)](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/theorem.md). Set
$$
 m(t)=\mathbb E[W1_{\{W\le t\}}],\quad y(v)=\inf\{t:m(t)\ge v\},
 \quad g(v)=1/y(v),\qquad Q(v)=\int_0^v y(w)\,dw.
$$
From (2), by integrating the CDF,
$$
 m(t)=a_0 t^{d+1}(1+O(\sqrt t)),\qquad
 g(v)=(a_0/v)^\gamma(1+O(v^a)).
$$
The first estimate also holds at $t-$, so inversion by squeezing gives the second even at atoms. Make the change of variable
$$
        r=r(v)=\frac{(a_0/v)^a}{a},\qquad
        g(v)=G(r)=(ar)^2+ar\,B(r).                                    \tag{6}
$$
Thus $B$ is bounded for large $r$. The function $G$ is nondecreasing and right continuous there by the generalized inverse convention. Extend $B$ boundedly to the left, for example constantly.

For any bounded measurable $B$ define, with $\bar\Phi$ the standard normal upper tail,
$$
   (TB)(r)=\int_0^\infty\bar\Phi(x/\sqrt c)
                        [B(r+x)-B(r-x)]\,dx .                         \tag{7}
$$
We claim
$$
                         \Delta_n=C_d+(TB)(\tau_n)+o(1).              \tag{8}
$$
Write $A=\sqrt{n Q(1/n)-1/n}$, $\tau=\tau_n$, $q=(a\tau)^2=(a_0 n)^\gamma$. Theorem A and (6) above give $A\sqrt q\to\sqrt c$ and
$$
 \Delta_n=\frac12+A\int_0^{1/(2A)}\bar\Phi(w)
    [g((1-Aw)/n)-g((1+Aw)/n)]\,dw+o(1).
$$
The quadratic part of $G$ contributes
$$
 A q \int_0^{1/(2A)}\bar\Phi(w)
                 [2\gamma Aw+O(A^2 w^2)]\,dw
             \longrightarrow \frac{c\gamma}{2}
$$
since $\int_0^\infty w\bar\Phi(w)\,dw=1/4$ and $A^3q\to0$.

For the two remaining terms use $r_\pm=\tau(1\pm Aw)^{-a}$ and substitute $x=|r_\pm-\tau|$ separately. Exactly,
$$
        \frac{dx}{dw}=A\sqrt q(1\pm Aw)^{-a-1},\qquad
                   A a r_\pm\,dw=(1\pm Aw)\,dx .                       \tag{9}
$$
In the new coordinate the two functions of $B$ are precisely $B(\tau+x)$ for the minus sign and $B(\tau-x)$ for the plus sign. In each case the weight $(1\pm Aw)\bar\Phi(w)$, extended by zero beyond its range, converges in $L^1(0,\infty)$ to $\bar\Phi(x/\sqrt c)$. Indeed $dx/dw$ is bounded above and below by positive constants, tends to $\sqrt c$ locally uniformly, and the range expands to the whole half-line. Thus $w\to x/\sqrt c$ for fixed $x$, with a common Gaussian majorant. This proves (8) using only boundedness of $B$, **without** an unjustified shift across its possible jumps.

Two useful consequences of (7) are as follows. First, if bounded $B_1,B_2$ satisfy
$$
     \int_{r-1}^{r+1}|B_1(t)-B_2(t)|\,dt\to0\qquad(r\to\infty),         \tag{10}
$$
then $T(B_1-B_2)(r)\to0$ by truncation and finite covering. Second, if $B$ is right continuous and locally of bounded variation with uniformly bounded variation on unit intervals, then
$$
                           TB=K*dB ,                                   \tag{11}
$$
where $dB((u,v])=B(v)-B(u)$ is its signed derivative measure. Indeed integrate by parts; $K'(x)=-\operatorname{sgn}(x)\bar\Phi(|x|/\sqrt c)$ off zero, $K$ is continuous, and the boundary terms vanish. An additive constant in $B$ has no effect.

## 3. Necessity: obtaining a positive measure

By monotonicity in (6), as measures for large $r$,
$$
             0\le dG=ar\left[dB+\left(\gamma+\frac{B(r)}r\right)dr\right].
                                                                         \tag{12}
$$
Thus $B$ is locally of bounded variation with uniformly bounded variation on unit intervals: its downward variation there is bounded by (12), and its net change is bounded. The measure $\gamma\,dr+dB$ may initially have a small negative part. To remove it take $M>0$ with $M\gamma\ge\sup|B|$ and replace $B$ by $B_*=(1-M/r)B$ for sufficiently large $r>2M$. Then
$$
 dB_*+\gamma\,dr\ \ge\
 \left(\frac{M\gamma-B(r)}r+\frac{2M B(r)}{r^2}\right)dr\ \ge\ 0 .
$$
Extend $B_*$ constantly to the left, matching the value at the joining point. Since $B_*-B=o(1)$ at $+\infty$, this does not change (8) beyond $o(1)$. Now $\mu=\gamma\,dr+dB_*$ is positive and satisfies (1) with $D_\mu\le2\|B_*\|_\infty$. Apply (11) and the mass of $K$ to obtain (3). It is $\mu$ that is positive, not necessarily the fluctuation $dB_*$.

## 4. Sufficiency: from a measure to a smooth law

Given an admissible $\mu$, take the right-continuous primitive $B$ of $\mu-\gamma\,dr$ with $B(0)=0$. Thus for $u<v$,
$$
               B(v)-B(u)=\mu((u,v])-\gamma(v-u).
$$
It has $\|B\|_\infty\le D_\mu$, uniformly bounded variation on unit intervals, and $B(r)+\gamma r$ is nondecreasing. We will use (6) in reverse. In order to get a smooth strictly increasing $G$ while retaining the possibly atomic target in (3), two modifications are needed.

**Smoothing.** For $r>2$, take
$$
              B_0(r)=\int_{-1}^1 \rho(u) B(r+u/r)\,du ,
$$
where $\rho$ is a nonnegative even smooth probability density supported inside $(-1,1)$. This is smooth by the kernel form $\int B(t)\,r\rho(r(t-r))\,dt$. Also $B_0'(r)\ge-\gamma$: the function $r+u/r$ increases in $r$ for each such $u$, and averaging $B(r+u/r)+\gamma(r+u/r)$ gives $B_0(r)+\gamma r$. Condition (10) holds between $B_0$ and $B$ after bounded left extension. In detail, for $|t-r|\le1$ the shift is at most $\delta=1/(r-1)$, so the difference is bounded by $|dB|([t-\delta,t+\delta])$. Integrating over that window costs at most $2\delta |dB|([r-2,r+2])=O(1/r)$. Thus even around persistent jumps the operator error tends to zero.

**Ensuring strict increase.** Put $B_s(r)=(1-1/\log r)B_0(r)$ for sufficiently large $r$, and $G_s(r)=(ar)^2+ar B_s(r)$. Then $B_s-B_0=o(1)$ and
$$
 \frac{G_s'(r)}{ar}=\gamma+B_s'(r)+B_s(r)/r
              \ge\frac{\gamma}{\log r}-O(1/r)
              \ge\frac{\gamma}{2\log r}.
$$
In particular $G_s$ is smooth and strictly increasing on a tail.

**Inverting.** The following construction works for any positive, nondecreasing, right-continuous $G(r)=(ar)^2+O(r)$ on a sufficiently late tail $r\ge r_0$. Put $v_0=a_0(ar_0)^{-1/a}$ and
$$
              y(v)=1/G(r(v)), \qquad 0<v\le v_0 .
$$
Use as a partial size distribution the pushforward under $y$ of $dv/y(v)$ on $(0,v_0]$. Its mass is finite and smaller than one if $r_0$ is large, since $1/y(v)\sim(a_0/v)^\gamma$ and $\gamma<1$. The size-weighted distribution is the pushforward of $dv$, so $m(t)=\operatorname{Leb}\{v\in(0,v_0]: y(v)\le t\}$. The function $y$ is nondecreasing and left continuous, hence it is exactly the generalized inverse: $m(y(v))\ge v$ whereas $m(t)<v$ for $t<y(v)$ by left continuity. Moreover
$$
 y(v)=(v/a_0)^\gamma(1+O(v^a)),\qquad
 m(t)=a_0 t^{d+1}(1+O(\sqrt t)).
$$
For the second estimate compare $y$ at $v=a_0 t^{d+1}(1\pm L\sqrt t)$ for sufficiently large fixed $L$. Integration by parts then gives
$$
        F(t)=\frac{m(t)}t+\int_0^t\frac{m(w)}{w^2}\,dw
             =t^d(1+O(\sqrt t)) ,
$$
since $a_0(1+1/d)=1$. Adding mass away from zero leaves all these tail conclusions unchanged.

For $G=G_s$ the partial size density, with $t=1/G_s(r)$, is smooth and strictly positive:
$$
             f(t)=\frac{m'(t)}t=\frac{m(t)}{a r\,t^3G_s'(r)}
                          \lesssim t^{d-1}\log(1/t).
$$
Here $m(t)=a_0(ar)^{-1/a}$ and $r^2\asymp1/t$. This proves the stated continuous extension for $d>1$. Keep the density unchanged near zero, cut it off smoothly before the endpoint of its definition, and add the missing mass with a smooth integrable tail positive from a point inside the cutoff region onward and zero below that point. For instance a shifted, normalized multiple of $e^{-u-1/u}$ on $u>0$ works. The resulting probability density is strictly positive everywhere on the open half-line. It has the desired asymptotic formula by (8), (10), (11) and $dB=\mu-\gamma\,dr$.

## 5. Purely atomic and singular continuous realizations

Start from the same $G_s$. On a mesh $r_i=\sqrt i$ for all sufficiently large integers $i$, put $g_i=G_s(r_i)$.

* **Purely atomic.** Take $G_*(r)=g_i$ for $r_i\le r<r_{i+1}$. The pushforward in §4 is purely atomic, and one further atom above the tail completes the probability law.
* **Singular continuous.** Fix a continuous strictly increasing singular CDF $J$ on $[0,1]$ with endpoints $0,1$. For example, mix atomless Cantor probabilities with positive summable weights totaling one on all closed nondegenerate rational subintervals of $(0,1)$, using affine copies. This gives positive mass to every open interval and lives on a countable union of null sets. On the same mesh take
  $$
   G_*(r)=g_i+(g_{i+1}-g_i)
                  J\left(\frac{r-r_i}{r_{i+1}-r_i}\right).
  $$
  Now $G_*$ is continuous and strictly increasing. Consequently $y$ is a homeomorphism of each compact rank cell onto its corresponding size cell. Its Stieltjes measure $dy$ is singular on each cell: the change from $v$ to $r$ is bi-Lipschitz there, and the reciprocal on the image of $G_*$ is Lipschitz there. More explicitly, the image under $J$ of a Borel set of full Lebesgue measure carrying zero $dJ$ mass has zero Lebesgue measure, since $\operatorname{Leb}(J(E))=dJ(E)$ for this homeomorphism, first on intervals and then on Borel sets. Transporting that set by the two coordinate changes shows that $y$ maps a full-measure subset of every rank cell to a null set. The pushforward of $dv/y(v)$ is therefore singular. It is atomless and charges every open interval in the tail by strict increase and continuity. Complete the remaining mass above it by a mixture of the same Cantor type on all rational subintervals of the remaining open half-line. This gives full support and no atoms.

For either choice $G_*$, write $B_*(r)=(G_*(r)-(ar)^2)/(ar)$. The mesh has size $O(1/r)$ near $r$. Since $g_i\le G_*(t),G_s(t)\le g_{i+1}$ on a cell and $G_s(t)=(at)^2+O(t)$, also $G_*(t)=(at)^2+O(t)$. Thus §4 applies. Over the cells meeting $[r-1,r+1]$, the sum of $g_{i+1}-g_i$ is at most $G_s(r+2)-G_s(r-2)=O(r)$. Therefore
$$
 \int_{r-1}^{r+1}|B_*(t)-B_s(t)|\,dt
      \le \frac{\max_i(r_{i+1}-r_i)}{a(r-1)}
                     \sum_i(g_{i+1}-g_i)=O(1/r)
$$
with both indices restricted to these cells. Formula (10) now shows that the same profile is realized. This proves both remaining sufficiency assertions.

## 6. Interval means and the precise equivalence of representations

Equation (4) follows by integrating the convolution against $dr$ on $(u,v]$, writing the result as $\int K(t)\mu((u-t,v-t])\,dt$ by Tonelli, and using (1).

Set $\sigma=\mu_1-\mu_2$, a signed measure with uniformly bounded total variation on unit intervals. Its convolution $K*\sigma$ is bounded and uniformly Lipschitz: use the integrable Gaussian bounds for $K$ and for the magnitude of its one-sided derivatives, summing suprema over unit intervals. Since $\tau_n\to\infty$ with $\tau_{n+1}-\tau_n\to0$, equality in (3) modulo $o(1)$ means $(K*\sigma)(r)\to0$ along all real $r\to+\infty$. Condition (5) suffices by truncating the Gaussian tails.

Conversely, take a vague subsequential limit $\lambda$ of the translates $\sigma(r+\cdot)$ as $r\to+\infty$. Every sequence has such a further subsequence: extract for the two positive translates separately by uniform bounds on compact sets and a diagonal argument on continuous compactly supported tests. The limit has uniformly bounded variation on unit intervals. Truncating Gaussian tails gives $K*\lambda=0$ at every real argument. But in distributions $K''=\phi_{\sqrt c}-\delta_0$, where $\phi_{\sqrt c}$ is the centered normal density of variance $c$, by the derivative jump $-1$ at zero. Hence $\lambda=\phi_{\sqrt c}*\lambda$; absolute convergence against compact smooth tests follows from the Gaussian decay. Thus $\lambda$ has a bounded continuous density $p$ and $p=\phi_{\sqrt{jc}}*p$ for each positive integer $j$ by iteration. Its derivative is bounded by $\|p\|_\infty\|\phi_{\sqrt{jc}}'\|_1=O(j^{-1/2})$. It follows that $p$ is constant, then zero since $K*\lambda=0$ and $\int K=c/2>0$. All vague limits vanish, proving (5).

## 7. Scope and checks

This is an exact range statement up to additive $o(1)$ at the critical relative CDF remainder in (2). It does not identify a law from a deficit sequence. It uses the pinned Gaussian formula but not the separate convergence criterion, the horizon average or a sampling theorem. The harmonic argument in §6 is classical in character; see [Deny on convolution equations](https://www.numdam.org/item/SBCD_1959-1960__4__A5_0/). For earlier smallest-fit studies see [Boshuizen–Kertz](https://doi.org/10.1239/aap/1029954272); for the offline benchmark see [Arlotto–Xie, §9 following (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21). This is not an online regret result. Searches through 2026-12-13 included smallest-fit asymptotics, order-statistic sums, distributional equivalence and regular variation, with some older sources only partially accessible. No claim of priority.

The accompanying Python replay checks finite algebra, price conventions and interpolation tests, not the asymptotic or singular-measure arguments.
