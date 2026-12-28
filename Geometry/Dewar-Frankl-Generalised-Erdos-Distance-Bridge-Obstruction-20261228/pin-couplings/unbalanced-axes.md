# Moving split lines without a first-digit hypothesis

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Moving axes](moving-axes.md) · [Exact checks](check_unbalanced_axes.py) · [Output](unbalanced-axes-results.txt)

## 1. Result and strategy

Take the Gaussian square $[0,m)^2$, modulus $1\le Q\le m^{1-\epsilon}$, nonempty set $S$ of Gaussian residues modulo $Q$, and a subset $P$ of size $n\ge2$ and relative density at least $\delta$ among sites reducing into $S$. Fix $0<\epsilon<1$, $0<\delta\le1$ and $C\ge1$. Reveal a uniform label of $S$ by giving its nonsplit residue jointly, including 2, then its split prime powers in **any one fixed order**.

At each $p^k\Vert Q$ with $p\equiv1\bmod4$ choose a subset $J\subseteq\{1,2\}$ of active split coordinates on every feasible history. Assume only the following.

* Each inactive coordinate is fixed by the history, with arbitrary value modulo $p^k$.
* Each active coordinate has maximum conditional atom at most $C p^{\gamma-k}$, with $\gamma=1/100$.
* Two point symbols at this prime, meaning symbols on histories with $J=\varnothing$, either coincide or differ modulo $p$ in both coordinates.

Then we propose, for $D_x(P)$ the positive distance count at $x$,
$$
                  \sum_{x\in P}D_x(P)\gg_{\epsilon,\delta,C}
                                 n^2/\sqrt{\log(2n)} .                     \tag{1}
$$
This removes the average first-digit hypothesis of [Moving axes](moving-axes.md) (MA), including for arbitrary couplings when both coordinates are active. For instance every direction and translation can depend on earlier symbols while the active first digits have support on only about $p^{0.99}$ values. Point separation remains.

We use [Adaptive axes](adaptive-axes.md) (AA), MA, [One-sided chains §4](../pin-depth/one-sided-chain.md) (OS), the [one-band sieve](../pinned-604-additive-sets/sieve.md) and the two-rotation deletion of [Congruence restrictions §6](../pin-scales/crt-pins.md). The exceptional interval and witness arguments are related to [Support](support.md). These are the inputs to the proposed proof.

The tests in MA can lose too much mass on biased first digits. We leave some tests out and allow changes of order even with identical designations on the three paths. At these additional changes we obtain the inverse denominator factor in **three** estimates, fixing the pin and each endpoint in turn. A large such prime is visible as a deviation on at least one path. This permits a sum over rotations combining a divisor estimate and spacing on the circle.

Two ingredients provide room in that sum. We can omit a fraction of the comparisons in each group, since the weighted contribution of primes with a point at the pin and opposite line directions at the endpoints satisfies a half bound. Also if the rotation is close to one at a prime where both endpoints lack active coordinates of the pin, at least one of the three paths knows to look for that congruence by comparison to a fixed reference path.

## 2. First digits and a reference path

Put $M=\lceil m/Q\rceil$, $X=M^\theta$ with $\theta>0$ sufficiently small and fixed, and let $H$ be sufficiently large, fixed and dyadic. Work for large $m$. Use $\mu$ uniform on $S$, $T_0$ the labels carrying at least $\delta M^2/4$ points of $P$ and $\nu$ uniform on $T_0$. As in AA, $\mu(T_0)\ge\delta/2$ and $n\asymp_\delta |S|M^2$. Use $x,y,z$ both for sites and for their labels. Write $J_x$ for the active set on the history of $x$ at the prime under discussion.

Take
$$
              a=0.11,\qquad b=0.095,\qquad b'=0.09 .
$$
Call a history far at a split divisor $p$ if some active coordinate's conditional law modulo $p$ has counting $\ell^1$ distance greater than $p^{-a}$ from uniform. Otherwise it is near. Mark a label at this prime if the history is far or if any active first digit actually taken has conditional probability greater than $2/p$. At a near history the probability of the latter event is $O(p^{-a})$ by summing the excess over uniform. At primes outside the split divisors use no marks.

Declare a split divisor exceptional if its far histories have $\nu$-probability at least $p^{-b}$. Take $R\ge H$ the largest dyadic scale with at least $R^{0.90}$ exceptional primes in $[R,2R)$, if any. In this case put
$$
       Y=\exp(R^{0.41}),\qquad Z=2R,\qquad
       \eta=(2R)^{-b},\qquad L=R^{0.10},\qquad F=R^{0.55}.
$$
Then $Z<Y<X$ for large $H$ and $Y=M^{o(1)}$ since $\log m\gg R^{0.90}\log R$. If there is no such interval use $Y=Z=H$, $\eta=L=1$. In statements involving $1+\log R$ in this latter case use 1 instead.

Restrict $T_0$ to labels satisfying
$$
                  \sum_{p>Z,\ p\ {\rm marked}}p^{-1+b'}\le L .             \tag{2}
$$
When $R$ exists also require far histories at a fraction at least $\eta/2$ of the exceptional primes in its interval. The resulting set $T$ has $\tau=\mu(T)\gg_\delta\eta$. Indeed the latter requirement alone has $\nu$-probability at least $\eta/2$ by averaging. Above $Z$ the exceptional list contributes $O(Z^{-0.01})$ deterministically by dyadic summation. Elsewhere the mark probability under $\nu$ is $O_\delta(p^{-b})$, using the $\mu$ estimate for near omissions. The expected regular contribution is $O_\delta(Z^{-0.005})$, so (2) fails with probability $o(\eta)$ for large $R$, or arbitrarily small probability with $H$ large in the fixed case.

### Tests

For split primes $Y<p\le X$ let $k=v_p(Q)$, possibly zero. Use the two tests of MA §2 with just one change. Test 1 requires **both** histories near, as well as the previous conditions.

1. For $k>0$ and two near histories, use test 1 when both have two active coordinates or when they have the same line direction with different fixed coordinates. Require different first digits of the first active coordinate. For conditional digit laws $f,g$ and digits $s,t$ use weight $c_g(s)c_f(t)$ on passing, with $c_g(s)=\min(1,(1-1/p)/(1-g(s)))$ and value one for $g(s)=1$.
2. At each prime outside test 1, if either order of $y-x$ is at least $k$, require exactly $k$ on that side, choosing side one if both qualify. If neither qualifies give constant weight $1-1/p$.

Failed requirements cost zero and passed requirements in test 2 have weight one. Let $W(x,y)$ be the product. Use the label kernel $K=\prod K_p$, with $K_p$ the weight divided by $1-1/p$ at test 1 and one otherwise, and
$$
                 \Omega=\prod_{Y<p\le X,\ p\ {\rm split}}(1-1/p)
                       \asymp \sqrt{\log Y/\log(2n)}.
$$
The arm upper and dense-class lower estimates of MA §2 are respectively $O(\Omega M^4 K(x,y))$ and $\gg_\delta\Omega M^4 K(x,y)$ per pair of labels.

Every local conditional row and column mean of $K_p$ is at most one. As an operator with measure $\mu$,
$$
              \|K-1\|_{2\to2}\ll_C Y^{-0.10},\qquad
                             \sup_x\|K^2(x,\cdot)\|_2\ll_C1 .             \tag{3}
$$
Here 1 denotes averaging and powers are kernel compositions. Indeed on a tested pair each first-digit atom is $\le C p^{-1+\gamma}$. The quantity $p^{-1}\|f-U_p\|_1+\|f-U_p\|_2^2$ in AA §2 is $O_C(p^{-1-a+\gamma})$ by nearness, with $U_p$ uniform. Thus the mean given both pasts differs from one by that amount. Dividing by each conditional mean, AA §2 gives operator error $O_C(Y^{-1/2+\gamma})$ by telescoping martingale differences. Undoing the normalization costs $O_C(Y^{-a+\gamma})$ in relative pointwise error and hence also in operator norm by positivity. The second bound is the coincidence estimate of MA §2. When both tests against an intermediate label occur they use the same active side.

### Choosing the reference on a small set

Use probability measure $\mu_T=\mu|_T/\tau$ temporarily and let $A$ be the kernel $K$ with this measure. By (3),
$$
       \|A-1\|_{2\to2}\ll_C \xi,\qquad \xi=Y^{-0.10}/\tau,\qquad
       \operatorname{tr}(A^4)\ll_C\tau^{-4}.
$$
The trace estimate follows by dropping the four restrictions to $T$ in the nonnegative cycle integral. In particular $A^3,A^4$ differ from averaging by arbitrarily little in Hilbert–Schmidt norm for large $H$. For $A^3$ write $A^3-1=A^2(A-1)+(A^2-1)1$ using operator products. The first term costs $O_C(\tau^{-2}\xi)$ and the second $O_C(\xi)$ by rank one. The fourth power follows likewise.

Let $\mathcal P$ consist of the split divisors of $Q$ in $(H,X]$, including the untested ones there. For $p\in\mathcal P$ use $d_p=k\log p$. Define
$$
 \begin{aligned}
        R_*(x,y)&=\sum_{p\in\mathcal P:J_x\ne J_y}d_p,\\
        L_*(x)&=\sum_{p\in\mathcal P}d_p
                   (1_{J_x\ne\varnothing}+0.001\,1_{J_x=\{1,2\}}),\\
        \mathcal D_y&=\{p\in\mathcal P:J_x\setminus J_y\ne\varnothing\},
                    \qquad D_y=\sum_{p\in\mathcal D_y}d_p .
 \end{aligned}
$$
Choose a fixed label $w\in T$ so that pairs in $T$ with
$$
         R_*(x,w),R_*(y,w)\le4R_*(x,y),\qquad L_*(x)\ge L_*(y)             \tag{4}
$$
have $K\,d\mu^2$ mass $\gg\tau^2$. Indeed integrate an eight-cycle of $A$ on $T$. Its mass is at least $(\int A\,d\mu_T^2)^8$ by the spectral theorem, bounded below by a positive constant. As in AA §2 take a longest edge $x,y$ for $R_*$, with $w$ at distances three and four on the complementary path. The distance conditions hold by the triangle inequality. By symmetry one fixed edge is longest on at least one eighth of the mass, allowing ties. Removing all other conditions and integrating leaves
$$
                          A(x,y) A^3(x,w) A^4(w,y).
$$
Replacing the last two factors by one costs arbitrarily little even with the distance indicators present. Indeed expand the difference, take absolute values and use the bounded operator norm of $A$ in $x,y$ followed by Cauchy–Schwarz in $w$, with the two Hilbert–Schmidt errors. Average in $w$, then orient by $L_*$ by symmetry. On this orientation
$$
    \sum_{p\in\mathcal P:J_x=\varnothing,\ J_y\ne\varnothing}d_p
                     \le 1.001D_y,\qquad R_*(x,y)\le1002D_y .              \tag{5}
$$
This follows by comparing increases and decreases in the score, since a strict increase costs at least $0.001d_p$.

## 3. Retaining the arms

At mismatches in $\mathcal P$ let $e_p$ be the maximum order of $y-x$ on $J_x\cup J_y$, truncated at $k$, as in MA. At untested split primes $H<p\le Y$ let $g_p$ be the larger of the two excesses of order above $k$, taking positive parts and using $k=0$ outside $Q$. Use zero for each quantity outside its specified range. Require (4) and
$$
 \begin{aligned}
      E_y&=\sum_{p\in\mathcal P:J_x\ne J_y}(e_p+g_p)\log p
                       \le 0.0002D_y+B,\\
      &\sum_{H<p\le Y,\ p\ {\rm split}}g_p\log p\le C_2\log Y,            \tag{6}
 \end{aligned}
$$
with $B=C_3(1+\log R)$ and sufficiently large constants. The retained arm weight on distinct sites is $\gg\tau^2\Omega n^2$.

For details, on mismatches the conditional tail of $e_p$ at $1\le j\le k$ is $\le 2C p^{\gamma-j}$ and $K_p=1$. As in AA (5) the conditional exponential moment of $e_p\log p/2$ is at most $p^{10^{-7}k/2}$ for large $H$. Thus the loss from requiring $\sum e_p\log p\le10^{-7}R_*(x,y)+B/2$ is $O(e^{-B/4})$ in kernel mass. For the free excesses work per label pair. For $p^j\le M^{\lambda_0}$ with small fixed $\lambda_0>0$, the auxiliary sieve gives upper bound $O(p^{-j}\Omega M^4 K(x,y))$ for $g_p\ge j$ by the two possible free congruences. Discarding excesses reaching $\lfloor\lambda_0\log M/\log p\rfloor$ costs $O(Y^2 M^{-\lambda_0})$ relative to this class scale. The remaining first moments, in the same units, are $O(\log Y)$ in total by $\sum_{p\le Y}\log p/(p-1)\ll\log Y$ and $O(R_*(x,y)/(H-1))$ on mismatches. Thus we can require also $\sum_{\rm mismatches}g_p\log p\le 5\cdot10^{-8}R_*(x,y)+B/2$ and the second line of (6) at arbitrarily small cost relative to the dense-class lower bound. This proves (6) by (5).

At split primes $p\le H$ record orders as in MA §2. If either input has an active coordinate, record the first such side and its order below $J_0$. On two point steps the orders are both zero or both at least $k$, and in the latter case record the first order below $k+J_0$. Use the same free rule at $k=0$. With $J_0$ a large constant times $1+\log R$ the excluded arms cost arbitrarily little of the reserve by the active atom and auxiliary sieve estimates there, since $p^{J_0}=M^{o(1)}$ and $\tau\gg_\delta\eta$. Group by pin, length, these records and both orders above $X$. The squared length determines the sum of the two orders at each prime. The number of groups per pin and length is $O_H((1+\log R)^{O_H(1)})$, bounded in the fixed case, since the sum of orders above $X$ is $O_{\epsilon,\theta}(1)$.

Write $z=x+u(y-x)$ for a comparison, with $u=\alpha/\beta$ a reduced Gaussian rotation and $q=N\beta\le2m^2$. A split $p^r\Vert q$ changes the orders by $r$ in opposite directions. By the grouping all changes are in $(H,X]$ and only divisors of $Q$ can change above $Y$. Outside $Q$ the part of $q$ has logarithm $O(\log Y)$ by (6). Thus there are $m^{o(1)}$ candidate rotations as in [Marginals §3](marginals.md). Apply the two-rotation deletion of AA §4 to groups of size at least four at cost $o(\tau^2\Omega n^2)$, retaining there only comparisons with $q\le M^{1/2}$. Leave smaller groups alone.

## 4. Types of change and a half bound

Write $D_z,E_z$ as in (5)–(6) for the second arm, and $D=\max(D_y,D_z)$. At each changed prime use these rules, symmetric in the two endpoints.

* For $x$ a point and $y,z$ lines of opposite directions place $p^{\min(r,k)}$ in $q_0$ and any excess power in $q_1$.
* Place $p^r$ in $q_2$ outside $Q$, and also when $J_x=J_y=J_z$. Use $q_2$ in one more case. The pin is on a line, one endpoint has that same designation and the other is a point, and the arm to the matching line has the **higher** order on the pin's active side.
* Place every remaining power in $q_1$.

Put $h=\log q_0$, $\lambda=\log q_2$. Then
$$
             q=q_0q_1q_2,\qquad h\le1.001\min(D_y,D_z),\qquad
               \log q_1\le E_y+E_z\le0.001D+2B .                         \tag{7}
$$
The bound on $h$ follows from (5). We justify the middle factor estimate. At tested primes both first orders are at most $k$ by MA §3, so $r\le k$. At untested primes a high order on a mismatch side active on at least one input can be paid for through $k$ by $e_p$ and above $k$ by $g_p$.

* At a two-active pin with some mismatch the mismatched arm has an order at least $r$ on an active side.
* At a line pin, if the higher order on its active side is on a mismatch, use that arm. Otherwise the other arm has the higher order on the pin's inactive side. If it is a mismatch and that side is active on the endpoint, use this arm. The remaining cases were placed in $q_2$.
* At a point pin with two line or plane endpoints that share an active side, its higher order suffices. For opposite lines only an excess $r-k>0$ could need payment and either arm's $g_p$ suffices. If just one endpoint is a point, its displacement has both orders zero or both at least $k$ by separation. A change is impossible in the first case, and impossible at a tested prime in the second since both arms use test 2 and the common sum is at least $2k$. Otherwise the nonpoint arm has some order at least $k+r$, paid for by $g_p$.

Every prime of $q_2$ above $Y$ requires at least one far history. Indeed with all three near we have the original rules of MA. Three equal designations cannot change under those rules. In the extra case of $q_2$ the matching arm has positive active order, so test 1 was impossible and its inactive order is at least $k$. The other arm has strictly higher inactive order, impossible for two passed test 2 arms as in MA §3.

### Only some comparisons need to be estimated

In each remaining group give the arms their weights normalized to a probability distribution. Draw $y,z$ independently from this distribution. We may count only pairs satisfying
$$
                           h\le 0.52\sqrt{D_yD_z}.                         \tag{8}
$$
Indeed if a deficit is zero then $h=0$. For positive deficits majorize $h$ by the sum of $d_p$ over all point-pin primes where $y,z$ are opposite lines. Use $f_y=1/\sqrt{D_y}$ for $D_y>0$ and zero otherwise. At each such prime let $a_1,a_2$ be the expectations of $f_y$ on the two line events, with indicators included. The expectation of $f_y f_z$ times the opposite-line indicator is
$$
                 2a_1a_2\le (a_1+a_2)^2/2
                       \le \mathbb E[f_y^2\,1_{y\ {\rm line}}]/2 .
$$
Summing with weights $d_p$ and using (5) gives $\mathbb E[h f_y f_z]\le1.001/2$. Thus a fixed positive fraction of the product weight satisfies (8), including the diagonal. This argument applies after all deletions.

## 5. Three estimates for a fixed rotation

Use distinct comparisons in originally large groups satisfying (8). As in MA §4 work in units of $\Omega n^2$, with weight $W(x,y)W(x,z)$. For fixed $u\ne1$ use the comparison integral on two independent labels $x,y$ and their uniform lifts modulo $Qq$, with the output $z$ integral and in the mask. At unchanged primes keep just the first arm test. The free congruences give their sieve factors and we retain $K_p$ where applicable. At changes discard tests at cost $(1-1/p)^{-1}$ per tested prime, retaining necessary restrictions on labels. These bounds use one full-box upper sieve as the remaining free side is $\gg M^{1/2}$. We can equally well start with $x,z$ and $u^{-1}$.

Put $t_p=\min(k,v_p(1-u))\log p$ at unchanged primes of $\mathcal P$ and zero at changes. Both split valuations are the same since the multipliers are reciprocal units. Put
$$
 \begin{aligned}
       T_j&=\sum_{p\in\mathcal D_j}t_p\quad(j=y,z),\\
       c&=\sum_{p\in\mathcal D_y\cap\mathcal D_z}d_p,\qquad
       I=\sum_{p\in\mathcal D_y\cap\mathcal D_z}t_p,\qquad
       T_*=\sum_{p\in\mathcal P} t_p .
 \end{aligned}
$$
In particular
$$
       T_*\le (h+\lambda+0.001D)/2+B+\log 2,\quad
       T_y+T_z\le \min(T_*+I,D_y+D_z-2c+2I)                               \tag{9}
$$
by $N(\beta-\alpha)\le4q$ and (7).

For $j=x,y,z$ put
$$
    g_j^*=\sum_{\substack{p^r\Vert q_2:\\
            p\le Z\ \text{or}\ r\ge2\ \text{or label } j\ \text{marked}}}
                      \log p .
$$
A power enters this sum only once. Write
$$
             d_x^*=D-c,\qquad d_y^*=D_z-T_z,\qquad d_z^*=D_y-T_y .
$$
For each of the three choices of fixed input $j$, including its lift, the bound after integrating the other input is
$$
     \ll
      \exp\big(-d_j^*+0.012D+O(B)+\gamma(g_x^*+g_y^*+g_z^*)\big)
                      C_4^{\omega(q_2)}q_2^{-1},                           \tag{10}
$$
where $\omega$ counts distinct primes. This bound is for a specified $q_2$ and the indicated quantities in unit intervals, with rounding absorbed into constants. Use the orientation of the comparison specified below, including reversal of the rotation when needed.

### Local verification

First consider primes outside $q_2$. With $y$ fixed, integrate $x$ and require on $\mathcal D_z$ that a chosen coordinate active at $x$ take the prescribed inactive output value at $z$, as in MA (9). This saves $d_p-t_p$ in the logarithm before the active atom loss. With $z$ fixed reverse the comparison. With $x$ fixed, for $D_z\ge D_y$ integrate $y$ and require the same constraint on $\mathcal D_z\setminus\mathcal D_y$. The chosen coordinate must be active at $y$. This gives $k$ prescribed digits at unchanged primes and at least $(k-r)_+$ at changes, since the multiplier of $y$ is $u$. This loss totals at most $\log q_1$ because $x$ is active there. Interchange $y,z$ when $D_y>D_z$. These constraints account for the corresponding parts of $d_j^*$.

At a change $p^r\Vert q_2$, on the expanding side of $u$ the inputs must agree through $r$ digits. On three identical designations, if this side is active the varying input pays at most $C p^{\gamma-r}$ including the extra uniform lift digits when $r>k$. For $r=1$ and an unmarked varying input, the mass on that one digit is at most $2/p$ after imposing the unmarked restriction. If the side is inactive on all three, the output prescription through $k$ digits forces $r$ additional digits of the varying input beyond $k$, at cost $p^{-r}$. This follows by multiplying the congruence by the reciprocal expanding multiplier. The same holds with endpoints reversed. Outside $Q$ integrality costs $p^{-r}$ directly.

In the extra case of $q_2$, suppose $y$ is the matching line and $z$ the point. On the pin's active side $u$ expands by $p^r$. With inputs $x,y$, the point output prescribes the varying active coordinate through $k+r$ digits, whether $x$ or $y$ is fixed. Thus the cost is at most $C p^{\gamma-k-r}$, accounting also for $d_p$ at this prime of $\mathcal D_z\setminus\mathcal D_y$. With inputs $x,z$ the inverse rotation expands on the side inactive on all three, giving $p^{-r}$ as above. This orientation requires no deficit saving here.

To obtain (10) insert the factors $\exp(-\gamma\sum_j g_j^*)$ before bounding the kernels. At each prime of $q_2$ the part with any of the three flags now absorbs $p^\gamma$, and the unflagged part is at exponent one with all three symbols unmarked. The extra case can always use the atom loss on its deficit prime when that saving is required. Thus each prime of $q_2$ costs $O_C(p^{-r})$ before any deficit saving with its atom loss. At constrained primes take $H$ large enough that $Cp^\gamma/(1-1/p)\le p^{0.0105}$. For dropping changed tests outside $q_2$ use $(1-1/p)^{-1}\le p^{0.0001}$, paying at most $0.0001(h+\log q_1)$ in the logarithm. Together with (7) these losses fit $0.012D+O(B)$. Remaining levels cost at most one by conditional row or column means.

As in MA §4 the estimates apply on restricted paths. All three designations are known from the three pasts, since earlier lifted input symbols determine the past output. The extra case of $q_2$ uses only the sign of the change besides the designations. Normalize each conditional mass in the varying input to a probability kernel, using arbitrary continuation at zero mass. Keep the removed masses in the resulting expectation, restricting to the desired intervals at the end. This proves (10). At the fixed label the lift digits can be averaged separately for each rotation since the estimates and lists below are uniform in them.

## 6. Counting rotations from each fixed label

For $j=x,y,z$ let $B_j$ be the part of $h$ supported on $J_j\ne J_w$. Define $F_x,F_y,F_z$ to be the sums of $t_p$ on the following lists, respectively, with the additional condition $J_j\ne J_w$ on each list for its own $j$.
$$
          \mathcal D_y\cap\mathcal D_z,\qquad
          \mathcal D_z,\qquad \mathcal D_y .
$$
Then
$$
                   B_x+B_y+B_z\ge2h,\qquad F_x+F_y+F_z\ge I.              \tag{11}
$$
Indeed on $q_0$ there are three distinct designations. At a prime common to the two deficits, the pin differs from both endpoints, so at least one of the three designations differs from the reference.

Use unit intervals for $D,D_y,D_z,c,h,\lambda,I,T_y,T_z$, all $B_j,F_j,g_j^*$ and the two possible orderings of $D_y,D_z$. For fixed intervals of $D,\lambda$ there are $(1+D+\lambda+B)^{O(1)}$ possibilities. We keep the same letters for interval values since rounding costs $O(1)$ in logarithms. For now fix either of the following ranges.

* All primes of $q_2$ are $\le Y$, including $q_2=1$. Set $U=Y$.
* The largest prime of $q_2$ exceeds $Y$ and lies in a dyadic interval $[U,2U)$. By §4 at least one of the three labels is marked at that prime. Specify one such label, allowing three choices. Call it the witness.

For a fixed label $j$ in $T$, sum over distinct pairs $(u,q_2)$ feasible in the intervals and range. It suffices to use any necessary constraints below. Write $G_j=g_j^*$ computed on this label and $q_2$. We bound
$$
   S_j=\sum_{(u,q_2)} q_2^{-1} C_4^{\omega(q_2)}\exp(3\gamma G_j).
$$
By Hölder with proportions $0.64$ and $0.36$, this is bounded by
$$
       \left(\sum q_2^{-1}2^{-\omega(q_2)}\right)^{0.64}
       \left(\sum q_2^{-1}C_5^{\omega(q_2)}\exp(G_j/12)\right)^{0.36},     \tag{12}
$$
for a sufficiently large fixed $C_5$, because $3\gamma/0.36=1/12$.

### Common list

The primes where the fixed label differs from $w$ in designation form a known list, of weight at most $4008D$ by (4)–(5). Specify the signed powers in $B_j$ and the congruence powers in $F_j$ on that list. This costs
$$
          \prod_{\rm list}(1+3k)
             \le\exp(4008(\log4)D/\log H)
             \le\exp(0.001D)
$$
for sufficiently large $H$. The signed powers are only those in $q_0$ even when additional powers go in $q_1$.

### First sum in (12)

For one specification peel off the common signed denominator factors from the rotations as in MA §4. Their remaining denominator norms are at most
$$
                    \exp(h-B_j+\lambda+0.001D+O(B)).
$$
The rotations are one on both sides of a modulus of size $\exp(F_j)$. In the quotient of two candidates the common factors cancel and the congruences persist. Thus their spacing on the unit circle is at least $\exp(F_j-h+B_j-\lambda-0.001D-O(B))$ by the norm of the difference numerator. There are at most
$$
                    O(1+\exp(h-B_j+\lambda-F_j+0.001D+O(B)))
$$
distinct rotations. A rotation may have several splittings into $q_2$ and its complement. The weight $2^{-\omega(q_2)}$ makes their total cost at most $\exp(0.001D+O(B))$, since $q_2$ is a product of full prime powers of $q$ and $\omega(q_0q_1)\le (h+0.001D+2B)/\log H$. Indeed if $w=\omega(q)$ and at most $K$ factors are outside $q_2$, the weighted number of choices is at most $2^{K-w}\sum_{j\le K}\binom wj\le 2^K$. Multiplying by $e^{-\lambda}$ and including the list cost gives an upper bound on the first sum of
$$
          \ll\exp\big(h-B_j-\min(F_j,\lambda)+0.003D+O(B)\big).           \tag{13}
$$

### Second sum in (12)

For each $q_2$ specify also its signed powers in at most $2^{\omega(q_2)}$ ways and peel them off along with the known powers in $B_j$. Ignoring congruences, the remaining rotations number $O(\exp(h-B_j+0.001D+O(B)))$ by the elementary count at bounded denominator norm. Thus the second sum is at most
$$
 \ll\exp\big(h-B_j+0.002D+O(B)-\lambda/\log(2U)\big)
        \sum_{q_2} C_6^{\omega(q_2)} q_2^{-1+1/\log(2U)}\exp(G_j/12),       \tag{14}
$$
using only primes up to $2U$ in the last sum and keeping the witness requirement if $j$ is the witness.

Without a witness requirement this Euler sum is at most
$$
                 \exp\big(O(1+Z^{1/12}+L+\log\log(3U))\big) .             \tag{15}
$$
In fact at exponent one the excess costs $O(1/p)$ unless $p\le Z$ or this path is marked, in which case it costs $O(p^{-1+1/12})$. Use (2) for marks above $Z$. The excess for all exponents at least two is $O(p^{-2+1/12})$ by the geometric series, since $p^{1/\log(2U)}\le e$ and $H$ is large. These estimates are uniform in the fixed path. For the witness the required marked prime in $[U,2U)$ above $Y$ gains the extra factor
$$
                         O(L U^{-1/150})                                 \tag{16}
$$
in (15), by extracting one such Euler excess using (2) and $b'-1/12=1/150$.

### Combining the three counts

For a fixed $j$, the corresponding comparison integral from (10), summed first in the rotations and then averaged in that label, is bounded by the uniform bound on $S_j$ times
$$
       O(1)\exp\left(-d_j^*+0.012D+O(B)
                       +\gamma\sum_i g_i^*-3\gamma g_j^*\right).
$$
This follows since the three $g_i^*$ are in specified intervals and $G_j$ uses the true fixed path. The three bounds concern the same comparisons. Take their geometric mean. The terms in $g_i^*$ cancel, leaving the following exponent for the dependence on the profile quantities, by (12)–(14):
$$
     \frac13\sum_{j=x,y,z}
       \left(-d_j^*+h-B_j-0.64\min(F_j,\lambda)+0.02D\right).             \tag{17}
$$
We have rounded the positive errors upwards. The remaining factors will be restored below.

We claim (17) is at most $-0.015D+O(B)$. By (11), three times (17) is at most
$$
           -D_y-D_z+T_y+T_z-(D-c)+h
                        -0.64\min(I,\lambda)+0.06D .
$$
If $\lambda\ge I$, use $T_y+T_z\le D_y+D_z-2c+2I$ and $I\le c$. This gives at most $-0.64D+h+0.06D\le-0.06D$ by (8). If $\lambda<I$, then $\lambda<T_*$, so $\lambda\le h+0.001D+O(B)$ by (9). Also $T_y+T_z\le 2T_*$. Hence the last display is at most
$$
                -D_y-D_z+2.36h+0.062D+O(B).
$$
Use $h\le0.26(D_y+D_z)$ by (8) to prove the claim.

Restoring the other factors in (12)–(16), the bound per set of intervals in units of $\Omega n^2$ is
$$
   \exp\left(-0.015D-\frac{0.36\lambda}{\log(2U)}
              +O(B+Z^{1/12}+L+\log\log(3U))\right)                       \tag{18}
$$
with an additional $U^{-0.0008}$ when a witness was required, since $0.36/(3\cdot150)=0.0008$. The power of $L$ in (16) is absorbed. The constants in the exponential can be taken independent of $H$ once sufficiently large, with fixed sieve parameters.

## 7. Summation and small rotations

Summing the polynomial number of intervals and then the two exponential tails in (18) costs only powers of $1+B+\log(2U)$ and leaves half the decay available. In the fixed case $Y=H$ this gives a bounded total by summing dyadically when a witness is required.

When $R$ exists and tends to infinity, $B+Z^{1/12}+L=O(R^{0.10})=o(\log Y)$. All intervals with a witness therefore cost $o(\tau^2)$ together. With $U=Y$ and $\log q\ge F$, we have $1.002D+\lambda+2B\ge F$ by (7). The remaining exponential decay saves $\exp(-c_0 F/\log(2Y))$, enough for total $o(\tau^2)$ since $0.55-0.41>0.10$.

For $R$ present and $\log q<F$ return to the original integral. Every pin path of $T$ has at least $\eta R^{0.90}/2$ far levels in $[R,2R)$. A far history there has conditional law at counting $\ell^1$ distance at least $p^{-a}$ from every uniform additive coset law for large $R$. Indeed the chosen active first digit on which it fails nearness projects a uniform coset either to uniform or to a point, and the active atom bound precludes proximity to a point.

Use the stability and determinant argument of [OS §4](../pin-depth/one-sided-chain.md) on the comparison, keeping only the first arm test. Replace the two input densities on each level by the product of all three densities to the power $2/3$, including the joint level. This preserves the product on complete feasible triples since each label is uniform, with the same Haar lift factors. On an unchanged nonsingular level, where $u$ and $1-u$ are units on both sides, the untested mass is at most one. At an untested far pin level the stability estimate improves it to $\exp(-c_1p^{-2a})$. Changes and singularities together, including any test normalization there and the joint determinant cost, cost $O(q^4)$ and involve $O(1+\log q)$ split primes, using $N(\beta-\alpha)\le4q$.

For clarity, at a tested nonsingular prime test 2 leaves the bound one after the free sieve or the constant weight. For test 1 the bound is $1+O(p^{-1-1/8})$ after normalization. Indeed if the untested deficit is at least $1/p$ this holds immediately. Otherwise OS §4 gives matching uniform cosets approximating all three laws in $\ell^1$ to $O(p^{-1/2})$. The selected first digit projects the two input cosets uniformly by the active atom bound. The output coset also projects uniformly, since the input cosets map to it under unit multipliers. As in OS, under the matched uniform laws agreement of the two input digits has probability $1/p$ even with any one symbol fixed. With output fixed use $y-x=u^{-1}(z-x)$. Restricting to symbols within relative probability error $p^{-1/8}$ of their coset masses costs $O(p^{-3/8})$ of each uniform coset, hence at most that fraction of the forbidden pairs up to constants. On the remainder the tilted product is at least $(1-p^{-1/8})^2$ times the uniform pair weight. Removing these pairs suffices, since the clipping factors are at most one.

The far levels used for the saving are untested and predictable from the pasts, so the compensated kernel argument of OS §4 gives a total per rotation of
$$
                 O(q^4)\exp(-c_2 R^{0.90-b-2a}) .
$$
Indeed the omitted singular and changed primes are negligible in the far count. Since $0.90-b-2a=0.585>0.55$, the sum over $\log q<F$ is $o(\tau^2)$. If $R$ stays bounded all conclusions needed here hold with bounded constants by (18) alone. Thus the off-diagonal comparison weight subject to (8) in originally large groups is always $O(\tau^2\Omega n^2)$.

The total arm weight is $O(\tau^2\Omega n^2)$ by the class-pair upper bound and (3) restricted to $T$. Hence the diagonal and originally small groups have the same bound up to constants. By §4 this controls the full squared group weight. The reserve in §3 and Cauchy–Schwarz give $\gg\tau^2\Omega n^2$ occupied groups. For growing $R$ the factor above the target scale before dividing by the group multiplicity is at least a constant times
$$
                  R^{0.41/2-2b}=R^{0.015},
$$
which dominates the fixed power of $1+\log R$. This proves (1) in both cases.

## 8. Separation and remaining issues

At every split prime $p$ through a growing bound use $k=1$ and a product of two sets of size $\lceil p^{0.99}\rceil$, with no other restrictions. Take $m=Q^2$. Both active marginal bounds hold with $C=1$. The first-digit cost of MA on either side is at least $1/\lceil p^{0.99}\rceil-1/p$ from the squared norm alone, so its sum diverges. No bounded collection of comparable MA masks at the same modulus can capture a positive fraction. Suppose the intersection with one competing mask occupies fixed positive fractions of both masks. For each large split $p\mid Q$, under our product law each coordinate is independent of the preceding history even in the competing order. On the intersection, an inactive coordinate in the competing mask therefore costs at most $1/\lceil p^{0.99}\rceil$ in our probability, by conditioning on the preceding symbols. Thus the intersection with both coordinates active at $p$ still has mass bounded below under the competing law, uniformly for all large $p$. Its chosen active first digit must land in a set of size $\lceil p^{0.99}\rceil$. Under the competing law this gives
$$
       \mathbb E\left[1_{J=\{1,2\}}\sum_s f(s)^2\right]
                      \gg 1/\lceil p^{0.99}\rceil
$$
by Cauchy–Schwarz, with $f$ the chosen conditional first-digit law. Subtracting $1/p$ still contradicts the bounded sum in MA as the product grows. This is a separation from the first-digit criterion, and the product example itself also has fixed widths.

The [two-label proof](free-points.md) allows bounded, unseparated point sets by using a different summation. Here the point-separation assumption is used for the case of one point endpoint at a point pin in (7), and in grouping small primes. Without it, changes joining a point and a line can avoid both charges as shown in MA §7. The estimate persists for every positive fraction with adjusted density constant, yielding the usual almost-all-pins and tree consequences of [Graph assembly](../pin-scales/graphs.md). General correlated masks and unrestricted [Erdős 604](https://www.erdosproblems.com/604) remain open here.

Run [the finite checks](check_unbalanced_axes.py) with Python 3.10 or later and compare with the [saved output](unbalanced-axes-results.txt). They do not verify the asymptotic argument.
