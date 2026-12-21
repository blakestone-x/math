# Fluctuations on the cubic logarithmic scale

**Proposed theorem for independent review.** Take the bounded-family, bounded-displacement branching walk of [the speed proof](../v7/binary-upper.md), starting from $N$ copies of zero and retaining the $N$ rightmost at every generation. Families of different parents and generations are independent. Siblings may be dependent. Every parent has at least one child, with positive probability of more, and the positive critical tilt $\theta$ is finite with $\sigma^2=\theta^2\psi''(\theta)>0$. Write $X_{n,k}$ for the position of rank $k$, in decreasing order, and
$$
 L=\log N,\qquad W=L+3\log L,\qquad
 K=\pi^2\sigma^2/2,\qquad V=\theta\psi'(\theta)-K/W^2.
$$
We propose, for every rank, large $N$ and integers $n\ge L^3$,
$$
 c(1+n/L^3)\ \le\ \operatorname{Var}(X_{n,k})\
                      \le C(1+n/L^3).                               \tag{1}
$$
The constants depend only on the family law. There is also a simultaneous shape estimate below. These statements would give a scale for the variance, leaving open its precise coefficient and the limiting process. See the [Brunet–Derrida–Mueller–Munier predictions](https://arxiv.org/abs/cond-mat/0512021) and [Mallein's discussion](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=104). Related results for branching Brownian motion use different dynamics. Our argument uses discrete generations throughout.

Work in coordinates multiplied by $\theta$. Define
$$
 D_b(x)=1+\min(x,(b-x)_+)\quad(x\ge0),\qquad
 e^{r_k}D_L(r_k)=k,\qquad 0\le r_k\le L.
$$
The last function of $r_k$ is strictly increasing. For any initial list $P_1\ge\cdots\ge P_N$ of scaled positions define $H$ by
$$
 x_i=H-P_i\ge0,\qquad \sum_i e^{-x_i}D_L(x_i)=1 .
$$
Existence and uniqueness follow by monotonicity on $H\ge P_1$. Also $P_1\le H\le P_1+L$. For a flat start at zero, $H=L$. Write $a=3\log L$.

The key one-block assertion for every fixed $0<c_0<C_0$ and $c_0L^3\le T\le C_0L^3$ is
$$
 \Pr\left\{\max_{k\le N}
 \left|\theta X_{T,k}-H-VT+a+r_k\right|>C(1+s)\right\}
                      \le C e^{-cs}.                               \tag{2}
$$
Here $\theta X_{0,k}=P_k$, and $1\le s\le A\log L$ for any fixed $A$, for large enough $L$ depending on $A$. The constants $c,C$ can be chosen independently of $A$. The finite range avoids any dependence on the diameter of the starting cloud. We also show, for every fixed $R>0$, a uniform positive probability that **all** ranks exceed their displayed centerings by $R$ at the same time. This strict displacement matters for the lower variance bound.

## 1. Walk tools

With width $w=W+O(\log L)$ choose the tilted slope $V_w$ as in [Section 1 of the lower speed proof](../v7/binary-lower.md), now multiplied by $\theta$. For a scaled position $P$ at time $i$ use lag $y=h+V_w i-P$, with offset $h$ specified below. Then
$$
   V_w=\theta\psi'(\theta)-K/w^2+O(w^{-4}).
$$
Unselected path means from lag $x$ to lag $y$ are the probabilities of a centered bounded-step walk, multiplied by
$e^{\lambda(y-x)}e^{\gamma t}$ over $t$ generations, with $\lambda=1+O(w^{-2})$ and $\gamma=K/w^2$. Throughout the strips below we can replace the first exponential by $e^{y-x}$ up to constant factors. All constants are uniform for the tilts used here.

Throughout, $m=\lfloor L^2\rfloor$, $f_t=(1+\min(t,m))^{-3/2}$. Consider a time-dependent strip $[g_i,u_i]\subset[0,w]$ and put $d_i(x)=1+\min(x-g_i,u_i-x)$ inside it. When binning lags in intervals of bounded length use any representative inside the strip. Distance factors change by at most a bounded factor.

The upper construction uses nondecreasing walls with increments over any $t$ steps bounded by $C\log(1+t)$. For an interval of bounded length at $y$ the discounted walk kernel over $t$ steps, killed on leaving the strip at any intermediate or final time, is at most
$$
                  C d_i(x)d_{i+t}(y) f_t .                         \tag{3}
$$
The same estimate holds for a first lower exit in a bounded neighborhood of the wall using final factor one. A starting point just above the upper wall within bounded distance uses initial factor one. The lower construction has constant walls except for one upward jump of the upper wall near the start and one upward jump of the lower wall near the end. In that case (3) holds using the distance factors for any walls valid on the respective initial and final reserves used below. In particular one may always use $D_w$ at both ends.

For either sign of the walk, survival below $z+C\log(1+j)$ to time $l$ costs at most $C'(1+z)/\sqrt{1+l}$, $z\ge0$. Stop at the first crossing and freeze the boundary on the second half as in [the logarithmic barrier estimate](../v7/terminal-upper.md). The initial distance contributes $z$, the overshoot is bounded and the boundary increments cost at most $C\sum_{j\ge1}(1+z+\log(1+j))j^{-3/2}$ by flat survival. Apply this estimate on first and reversed last reserves of length $\lfloor\min(t,m)/5\rfloor$ using the respective nearer walls. A third reserve gives interval concentration by Berry–Esseen. The remaining steps use full-strip survival from [the bounded kernel proof](../v7/branch-kernel.md), which pays the discount except for a bounded factor. This proves (3), enlarging constants at small times.

For $1\le t\le m$ one can include the factor
$$
                            C e^{-c(y-x)^2/t}                      \tag{4}
$$
in (3). Split into four comparable pieces. One must have absolute displacement at least $(|y-x|-C)/4$. On a middle piece use Hoeffding and leave the other middle piece free. On either end piece the survival cost and Gaussian tail multiply up to constants. Indeed, for survival to $l$ and displacement of magnitude $u\ge\sqrt l$, divide at $\lfloor l/2^j\rfloor$ as in [the free-start estimate](../v7/free-upper.md). On one piece the displacement must exceed $c u 2^{-j/4}$. Use survival up to its start and Hoeffding on that piece. The series $\sum_{j\ge0}2^{j/2}\exp(-c2^{j/2}u^2/l)$ gives the claimed factor. This works also in reverse and with initial allowance $z$. For shorter displacements increase the constant.

## 2. Controlling every terminal bin at once

During the final $\lfloor m/2\rfloor$ steps the upper wall is $w$ and the lower wall is either $a$ or
$$
                    g_{T-h}=(a-b\log(1+h))_+,\qquad b=5/4 .
$$
For an endpoint interval of fixed bounded length starting at $a+j$ inside the strip, $j\ge0$, put $D_j'=1+\min(j,w-a-j)$ and $B_j=e^jD_j'$. We may truncate at the upper wall. We use a grid of $j$ with at most a constant number of points per unit interval.

Suppose the expected population in each unit bin at $x$ during this final portion is bounded by
$$
                 C\mu\,e^x d_i(x)/L^3.                             \tag{5}
$$
Let $\phi_i(x)$ be the expected terminal interval count from one parent at $x$ if subsequent descendants are killed only at the walls. For a current in-strip parent, the sum of $\phi_{i+1}$ over its in-strip children, minus $\phi_i(x)$, is centered conditionally on the past. Sum these differences over all current in-strip parents and all these times, writing $Z_j$ for the result. The current populations are adapted and may themselves be obtained by further selection. Child lists are fresh. The differences are orthogonal over times and parents. By bounded jumps, bounded family size, (3) and (4), the contribution of one parent to the conditional variance, divided by $B_j^2$, is at most
$$
 C e^{2a-2x}d_i(x)^2(1+h)^{-3}
                  \exp[-c(a+j-x)^2/h],\qquad h=T-i\ge1 .
$$
For $h=1$ use bounded jumps directly. For $h>1$, moving each endpoint by bounded distance has been absorbed in the constants.

Multiply by (5), write $x=g_i+u$ and sum in unit bins. Since $e^{2a-g_i}/L^3\le(1+h)^b$, $d_i(x)\le1+u$, and $a+j-x\ge j-u$, we obtain
$$
 \frac{\mathbb E Z_j^2}{B_j^2}
 \le C\mu\sum_{h\ge1}(1+h)^{b-3}
           \left(e^{-cj}+e^{-cj^2/h}\right)
 \le C'\mu(1+j)^{2b-4}.                                          \tag{6}
$$
Split at $u=j/2$ for the first inequality, then split $h$ at $j^2$ and use dyadic intervals below it. The last exponent is $-3/2$, summable over the entire grid. This is why we choose $1<b<3/2$. The lower requirement $b>1$ makes first crossings summable.

## 3. The upper profile

Choose $h=H+s$ as offset, $w=W+s$, and
$$
    u_i=L+s+\tfrac32\log(1+\min(i,m)),\quad
    g_i=(a-b\log(1+T-i))_+ .
$$
Take $u_i=w$ for $i\ge m$, a bounded adjustment. Put $\mu=(1+s)e^{-s}$. The initial in-strip mass $\sum e^{-x}d_0(x)$ is at most $\mu$ by the definition of $H$. Track actual particles whose ancestry has never gone below $g_i$. A trajectory in the strip or making a first lower exit either stayed below $u_i$ throughout, or has a last earlier ancestor above $u_i$. Forget its route to this ancestor. At time $i$ there are at most $N$ candidates. Each candidate capable of entering on the next step lies within bounded distance of the upper wall. The resulting weight is
$$
                   N e^{-u_i}\le C e^{-s} f_i .
$$
Thus by (3), at time $t\ge1$ the expected count in any bin at $x$ in the strip is at most
$$
             C\mu e^x d_t(x) f_t .                                 \tag{7}
$$
Indeed $\sum_{i<t} f_i f_{t-i}\le C f_t$ since $\sum_{i\le T} f_i\le C$ and at least one index is at least $t/2$. First lower exits satisfy the same bound with $x=g_t$ and distance factor one. The probability of any such exit is at most $C\mu$ since $\sum_{t\le T}e^{g_t} f_t\le C$. For $g_t>0$, $T-t\le L^{3/b}=o(T)$ and $e^{g_t}=L^3/(1+T-t)^b$.

Take $i_0=T-\lfloor m/2\rfloor$. The predicted terminal count from parents then inside the strip, divided by $B_j$, is bounded simultaneously for all bins by
$$
                     C\sum_x e^{-x}d_{i_0}(x) ,
$$
where the sum runs over those particles. This follows by (3). Its expectation is $O(\mu)$ by (7) and $\sum_{\rm bins}d_{i_0}^2=O(L^3)$. For the later evolution, selection can only subtract predicted counts. Entry of children from high parents adds predicted counts, bounded deterministically after division by $B_j$ by
$$
      C N e^{a-w}\sum_{h=1}^{\lfloor m/2\rfloor} f_{h-1}
                  \le C e^{-s}.
$$
Use (3) from each entering child, which is within bounded distance of $w$. The remaining changes telescope to $Z_j$ of Section 2. By Markov's inequality for the initial prediction and (6) for the changes, except on a set of probability $O(\mu)$, every terminal bin count is at most $C B_j$ and no lower exit has occurred.

Use unit bins starting at $a+j$ for integer $j$. Counts up to $a+j$ are at most $C e^j D_j'$ by geometric summation, also for real $j\in[0,w-a]$. For $j\le L$ we have $D_j'\le(1+s)D_L(j)$. Since
$$
   \frac{e^{r}D_L(r)}{e^{r-u}D_L(r-u)}\ge \frac{e^u}{1+u}
                         \quad(0\le u\le r\le L),
$$
the lag of rank $k$ is at least $a+r_k-C(1+s)$, including ranks past the upper wall. As $|V_w-V|T\le C(1+s)$, this proves the upper half of (2).

## 4. Lower corridors and the price of selection

Start from arbitrary seeds at lags $x\in[0,l]$ with total mass $\mu=\sum_{\rm seeds} e^{-x}D_l(x)$. Here $l=L+O(\log L)$ and $w=W+O(\log L)$ with $l\le w$. Keep the upper wall $l$ through time $m$, then $w$. Keep the lower wall zero up to time $T-m$, then $a$ for the last $m$ steps. The full forest consists of independent family trees killed only at these walls. For a second application below omit the final raising.

Define $d_t^*(x)$ as $D_l(x)$ for $t\le m/2$, $D_w(x)$ thereafter, replaced by $1+\min(x-a,w-x)$ during the last $\lfloor m/2\rfloor$ steps if the final wall rises. By (3) the mean count in a unit bin at $x$ at time $t\ge1$ is at most
$$
                        C\mu e^x d_t^*(x) f_t .                     \tag{8}
$$
The initial reserve is inside the initial cap, and the final reserve can use the walls specified in $d_t^*$. In particular (5) holds when the final wall rises. At time zero use the trivial bound $\mu e^x$ up to a constant.

Now additionally retain only the best $N$ children at each step. When a candidate at lag $y$ is discarded by selection there are at least $N$ other full particles in its generation with lag $z\le y$. Any nonnegative deletion charge can be bounded in expectation by counting ordered distinct pairs in the full forest with $z\le y$, multiplying by the charge and dividing by $N$. This counts ties harmlessly. For charges $e^{-y}d_t^*(y)$ let the expected sum at time $t$ be $Q_t$. We claim
$$
 Q_t\le C\left(\mu^2\frac{e^{b_t}}N f_t^2+
                 \mu\frac{e^w}{NL^6}\right),\qquad
 b_t=\begin{cases}l&t\le m/2,\\w&t>m/2.\end{cases}                \tag{9}
$$
The first term may be omitted for a single seed.

For different seed trees use (8) twice by independence and overcount by the product of total means. Summing over bins with $z\le y$ costs at most a constant times $e^{b_t}$ since all three distance factors are at most $C(1+b_t-z)$ and there are $O(1+b_t-z)$ possible $y$ bins. For particles from one seed, split at the most recent common ancestor at lag $x$ and time $i<t$. When $x\le w/4$ and $z\ge w/2$, both descendant kernels cost $C D_w(x)D_w(y)L^{-3}$ and $C D_w(x)D_w(z)L^{-3}$ respectively, before exponential path weights. Use the separated-bin estimate in [the kernel proof](../v7/branch-kernel.md) after conditioning on the two first child displacements. Both displacements and number of ordered choices are bounded. At one remaining step the separated event is impossible. Drop narrower walls. After (8) for the ancestor and the charge, summation over $i,x$ costs a constant times $\mu$ since $\sum_i f_i\le C$ and $\sum_x e^{-x}(1+x)^3\le C$ on unit bins. The terminal sum costs $C e^w$ as before. Outside this separated case the combined exponential factor apart from $1/N$ is $e^{z-x}\le C e^{3w/4}$, absorbing all polynomial losses. This proves (9).

For terminal intervals as in Section 2, the expected future count from a candidate at time $t$ divided by $B_j$ is at most $C e^{-y}d_t^*(y)L^3 f_{T-t}$ by (3), with the final wall raised and the first reserve in the initial cap if $t\le m/2$. Consequently the sum of the charges for all deletions in these units, taking the supremum over $j$ **before** summing, has expectation at most
$$
 C\left(\mu^2 e^l/N+(\mu+\mu^2)e^w/(NL^3)\right).                  \tag{10}
$$
Indeed for $t\le m/2$ the extra factor $L^3 f_{T-t}$ is bounded and $\sum_t f_t^2=O(1)$. For $t>m/2$ use $f_t\le C L^{-3}$ and $\sum_t f_{T-t}\le C$. For one seed omit both $\mu^2$ terms. This bounds predicted losses at removal, requiring no simultaneous control of random descendants of deleted particles.

We need a second form with no final raising. Count hits of $[0,A_0]$ for sufficiently large fixed $A_0$ at times in $[T/4,T/2]$. The expected future number of hits from any deleted particle, including a possible immediate hit, is at most $C e^{-y}d_t^*(y)$ by (3) and summability of $f$. Thus (10) also bounds the expected number of full hits lost by selection, exposing the first deletion on each hit's ancestry and using independence of the future.

## 5. Production of many endpoint ranks

A walk starting anywhere in $[0,l]$ gives discounted mass at least $cD_l(x)/L$ in a broad central interval after $m$ steps confined to $[0,l]$. Indeed use the sine subsolution of [the bounded kernel proof](../v7/branch-kernel.md) and (4) there, subtracting the contribution of two sufficiently narrow boundary regions. For starts less than a fixed small distance from a wall first require one step a fixed positive distance into the strip, of uniformly positive probability by centeredness, bounded steps and nondegeneracy. The rate difference due to $l-w=O(\log L)$ over $m$ steps is $O(\log L/L)$. From this central interval the same sine argument preserves positive discounted central mass throughout any length comparable to $L^3$ in the full strip. Similarly for the full or raised strip over any length comparable to $m$. Central regions can be adjusted at each transition by taking the discarded boundary fraction sufficiently small.

For a terminal interval $[a+j,a+j+A_0]$ with $0\le j\le w-a-A_0$, the discounted probability from a central point at $i_0=T-\lfloor m/2\rfloor$ is at least $cD_j'/L^2$. Take $A_0>2A'+4$ where $A'$ is the fixed tolerance of Section 3 in [the kernel proof](../v7/branch-kernel.md). Start an independent reversed walk at $a+j+A_0/2$ in $[a+A',w-A']$. With a fixed small multiple of $L^2$ steps left for a bridge, its discounted central mass is at least $cD_j'/L$ by the same argument. Connect the forward point to the reversed central point plus $[0,A']$ by that section's bridge estimate, at probability cost at least $c/L$. Translating the remaining reversed piece by the achieved offset gives the desired terminal interval. The same proof works for $[0,A_0]$ in the unraised strip. All central regions and bridge lengths can be chosen with fixed positive margins before $L$ tends to infinity.

At $i_0$ put $F=\sum_{\text{central particles}} L e^{-x}$. For the full forest $\mathbb E F\ge c\mu$ by the forward estimates, first using the initial cap, then the full strip and finally the raised strip. The middle central region lies strictly inside the raised strip when the wall moves. Also $\operatorname{Var} F\le C\mu$. Indeed the expected continuation of this score from any lag $x$ is at most $C e^{-x}D_w(x)$ by the full-strip positive sine supersolution, comparable to $D_w/L$ and bounded below on the central interval. For two marks from the same seed sum over the split ancestor, using bounded first displacements and the product of continuation bounds in the two independent subtrees. By (8) the sum is bounded by
$$
              C\mu\sum_{i=0}^{i_0} f_i
                    \sum_{x\ {\rm bins}} e^{-x}(1+x)^3\le C'\mu .
$$
Include the diagonal at $i_0$ by the same bound. Different seeds are independent. For the selected forest the expected score removed up to $i_0$ is bounded by (10), since the continuation bound improves to $C e^{-x}D_l(x)$ for times $t\le m/2$ by applying (3) to the remaining central target and summing its bins. Indeed the remaining horizon is comparable to $L^3$, each of $O(L)$ central bins has walk bound $C D_l(x)L/L^3$, and the score contributes $L$ after cancellation of exponentials.

Each retained central particle at $i_0$ contributes at least $c L e^{-x}$ to every terminal prediction divided by $B_j$, by the reversed estimate. In the selected process these predictions telescope to actual counts by adding the centered changes $Z_j$ and subtracting the predicted counts of deleted children. Using Chebyshev for $F$ and (6), Markov for (10) and the score losses, we obtain simultaneously at all integer $0\le j\le w-a-A_0$ at least $c\mu B_j$ particles in the indicated interval, except with probability at most
$$
             C\left(\mu^{-1}+\mu e^l/N+(1+\mu)e^w/(NL^3)\right).    \tag{11}
$$
Only the lower bound on the cumulative count up to $a+j+A_0$ is transferred to the actual process. The rank coupling of [the selection proof](../v7/binary-lower.md) guarantees this transfer from any forest seeds matched below distinct actual positions.

## 6. Uniformity over starting states

Let the probability of a family having at least two children be $\rho>0$. From any $k$ marked particles above a threshold one can grow to $\min(N,\lceil e^{2s} k\rceil)$ above the threshold minus $C(1+s)$ in $\lceil C_1(1+s)\rceil$ steps except with probability $C e^{-c(1+s)}$. Indeed, in each step the marked count $r$ below saturation grows by at least a binomial $(r,\rho)$ up to saturation, with the threshold reduced by the maximum absolute scaled displacement. If some of those children are discarded there must already be $N$ particles above the reduced threshold. A multiplicative gain at least $1+\rho/2$ before capping has conditional probability bounded below uniformly, by the second moment inequality. Compare the successes to an independent binomial variable and take $C_1$ large. This also gives an error $Ce^{-ct}$ for achieving $N$ in $t\ge C_2 L$ steps starting from a single leader.

For the lower side of (2) take $s$ above a sufficiently large constant, $w=W-s$, $l=L-s+C_3$, with $C_3$ fixed and $e^{-C_3}<1/4$. We arrange seeds with
$$
                        e^{s/2}\le\mu\le e^{s/2}+2 .
$$
If $x_1\ge s$ take offset $H-s$ and keep only seeds with original $x_i\le L+C_3$. The discarded mass in the original normalization is at most $e^{-C_3}$. The new factor $D_l(x_i-s)$ is at least $D_L(x_i)/(1+s)$ since the left distance drops by $s$ and the right distance increases wherever it was positive. The available mass exceeds $e^{s/2}$ and each summand is at most one, so greedily select enough. If $x_1<s$, start instead from the leader. Use the preceding growth bound to obtain $\lceil e^{s/2}\rceil$ particles above $H-C_4(1+s)$ in $O(1+s)$ steps except with probability $Ce^{-cs}$. Place that many seeds at this common position, using offset equal to the common position so each lag is zero. This latter construction also works starting from just one specified particle at position $P$, replacing $H$ by $P$. In all cases reserve another $\lceil C_1(1+s)\rceil$ final steps for growth. The reduced corridor duration still lies between fixed positive multiples of $L^3$.

By (11) the forest succeeds except with probability $Ce^{-cs}$. Put $j_*=\lfloor L-s-A_0\rfloor$. For ranks with $\lceil r_k\rceil\le j_*$, the terminal test at $j=\lceil r_k\rceil$ supplies at least $k$ particles with lag at most $a+j+A_0$. Indeed $D_j'\ge D_L(r_k)/(2+s)$ and $c e^{s/2}/(2+s)\ge1$ for sufficiently large $s$. For the remaining ranks the last interval at $j_*$ supplies at least $c N e^{-s/2}$ particles at lag at most $a+L-s$. The final growth bound from these particles supplies all $N$, losing $O(1+s)$ in position. Earlier rank guarantees persist within the same loss since every family has a child. The offset changes, loss of corridor time and slope change together cost $O(1+s)$, giving the lower half of (2). Smaller $s$ are covered by increasing constants.

## 7. A common displacement of all ranks

We prove that for each fixed $R>0$ there is $p_R>0$ independent of the initial configuration and sufficiently large $N$ such that
$$
       \Pr\{\theta X_{T,k}\ge H+VT-a-r_k+R
                           \ \text{for all }k\}\ge p_R .            \tag{12}
$$
Use the unraised corridor, now with offset $H+U$ for a large fixed $U$, $l=L+U+C_3$ and $w=W-D$ for a fixed $D>0$. The initial lags are $x_i+U$. As above truncate at original $x_i\le L+C_3$. The available mass is at least $3 e^{-U}/4$ and at most $(1+U+C_3)e^{-U}$ since the left distance increases by $U$ and the right distance by at most $C_3$. Choose a small fixed $\varepsilon>0$. If one seed has mass at least $\varepsilon e^{-U}$ use it alone. Otherwise collect mass in $[\varepsilon e^{-U},2\varepsilon e^{-U}]$.

Let $J$ count full hits of $[0,A_0]$ over $[T/4,T/2]$. The central mass and reversed bridge estimates of Section 5 with no final raising give $\mathbb E J\ge c\mu$ because each of order $L^3$ times contributes at least $c\mu/L^3$. This follows by splitting each time at $\lfloor m/2\rfloor$ steps before its end as in that section. Also $\mathbb E J^2\le C(\mu+\mu^2)$. Indeed expected continuation at lag $x$ is at most $C e^{-x}D_w(x)$ by (3) and summability. The same split calculation as for $F$ applies to two hits, including one hit ancestral to a second since in that case $x\le A_0$ and continuation is bounded. Different seeds contribute at most the square of the total mean, bounded by (8). Thus $\Pr(J\ge1)\ge c'\mu$ for $\mu\le1$.

By (10), the probability of losing any hits is at most
$$
 C\mu\left(2\varepsilon e^{C_3}+2 e^{-D}\right),
$$
using the single-seed refinement in that case. The kernel constants here are independent of fixed $U,D$ for sufficiently large $L$. Indeed the middle discount is matched to the width $w$, and the cap with the differing rate lasts only $m$ steps. Choose $\varepsilon$ sufficiently small, then $D$ sufficiently large. The probability of a retained hit is at least $c'\mu/2$. By domination the actual leader reaches $H+U+V_w t-A_0$ or better somewhere in this window with at least that probability.

Stop at the first such actual time. With conditional probability at least $1/2$ the remaining time gives the simultaneous lower estimate of Section 6 from this one leader with a fixed constant loss, by choosing $s$ a sufficiently large fixed number. The total loss from the slope change satisfies $|V_w-V|T\le C(1+D)$ independently of $U$. Now take $U$ large enough to absorb all losses and leave $R$. This proves (12) with a potentially very small positive probability. The upper center in (2) and this lower event are considered on separate realizations. No claim of statistical independence of successive breakout events is required.

## 8. Variance from block reveals

Take $J=\lfloor n/L^3\rfloor$ consecutive blocks of lengths differing by at most one. All have lengths between $L^3/2$ and $3L^3$. Use independent family lists indexed by generation and decreasing parent rank, as in the speed argument. For any fixed realization of the future arrays the terminal positions are monotone in the ordered positions now and commute with a common translation. They are consequently 1-Lipschitz in the maximum coordinate difference. The same properties hold after averaging the future arrays.

Under a flat initial condition the cloud diameter has fourth moment $O(L^4)$ uniformly at all times. For $t\ge C_2 L$ steps before the observation use the final assertion of the growth estimate of Section 6 from the leader there. With failure at most $Ce^{-ct}$ the diameter is at most twice the scaled jump bound times $t$. For $t$ exceeding the age of the population this diameter bound holds deterministically by flat initialization. Integration gives the claim.

For a block started at such a random cloud, let $E$ denote the maximum absolute error in (2). Its second moment is bounded uniformly. Integrate the tail in (2) up to $A\log L$ in $s$. On the remaining event, $E$ is at most the initial diameter plus $C L^3$ by bounded jumps, nonextinction, $P_1\le H\le P_1+L$ and the block length. Cauchy–Schwarz bounds the omitted contribution by $C L^6 e^{-cA\log L/2}$, bounded for sufficiently large fixed $A$.

Fix a terminal rank and reveal the blocks successively. For each block, conditional on its starting cloud, the Doob martingale increment has variance equal to the conditional variance of the future-averaged terminal position evaluated on that block's resulting cloud. Compare this value to the same function at the deterministic ordered vector $(H+VT-a-r_k)_{1\le k\le N}$ for that block length $T$. By the Lipschitz property the expected conditional variance is at most $\mathbb E E^2\le C$.

For a lower bound, the upper half of (2) gives probability at least $1/2$ that all positions are at most that vector plus some constant $C_5$. Independently resample the block with the same starting cloud. By (12) there is probability at least $p_{C_5+1}$ that all new positions exceed the vector by $C_5+1$. The future-averaged terminal rank then differs by at least one by translation and monotonicity. Half the mean squared difference of two independent copies is the variance, so the conditional variance is at least $p_{C_5+1}/4$ uniformly. Sum over the orthogonal increments and undo the factor $\theta$ to obtain (1).

By (2) on the last block, the spread in scaled positions is $L+O_{L^2}(1)$, where the error has bounded root mean square, and the same error bound holds for the maximum discrepancy in relative rank spacings against $r_k$. The proof does not identify a limiting distribution for these errors. Its most sensitive steps are the conditional centering before selection in (6), the initial cap in (9), the supremum over terminal bins in (10), and uniformity in $U$ in (12).
