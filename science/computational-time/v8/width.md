# When the third-order speed prediction fails

## The proposed classification

In a discrete branching random walk, every individual has a finite family of $J\ge1$ children with displacements $X_1,\ldots,X_J$. Families are independent copies across parents and generations. The $N$ rightmost children survive globally at each generation. Start with $N$ particles at zero. Ties use only the revealed history. In this paper assume
$$
  |X_i|\le B_0,\quad 1<\mathbb E J<\infty,\qquad
  \psi(t)=\log\mathbb E\sum_i e^{t X_i},\quad
  \psi(\theta)=\theta\psi'(\theta)
$$
for some $\theta>0$, with $v=\psi'(\theta)$ and $\sigma^2=\theta^2\psi''(\theta)>0$. We allow arbitrary dependence within each family.

The probability law $Q$ of a marked family and one distinguished child is defined by
$$
 Q(h)=\mathbb E\sum_i e^{\theta X_i-\psi(\theta)}h(\text{family},i).
$$
Write $F(t)=Q(\log J>t)$. Our standing condition is $\mathbb E[J(\log J)^2]<\infty$, equivalently $\int_0^\infty t F(t)\,dt<\infty$. Let $v_N$ be the limiting speed. Existence and equality across ranks follow from the subadditive and doubling argument of [the bounded-jump proof](../v7/binary-upper.md), which needs only bounded displacements, no extinction and a positive chance of two or more children.

Put
$$
 L=\log N,\quad W=L+3\log L,\quad K=\pi^2\sigma^2/2,\quad
 S(w)=\int_0^w F(x)\left(\frac{w}{\pi}\sin\frac{\pi x}{w}\right)^2dx .
$$
Our candidate theorem is the following dichotomy for the effective width $U_N=\sqrt{K/(\theta(v-v_N))}$.

1. If $\mathbb E[J(\log J)^3]<\infty$, then $U_N=W+O(1)$.
2. If $\mathbb E[J(\log J)^3]=\infty$, then
$$
                  W-U_N\sim \frac{2}{\sigma^2} S(W).                \tag{1}
$$

In particular the bounded-remainder prediction holds **if and only if** the third logarithmic moment under the marked law is finite within this class. The prediction appears in [Mallein's equation (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103). The second-logarithm condition is the bounded-displacement form of [Mallein (2017), equation (1.3)](https://arxiv.org/pdf/1502.07390#page=1). This classification concerns extensions to variable family sizes. It gives no counterexample to a conjecture restricted to binary branching.

**A borderline law.** If $F(t)=c\,t^{-3}+O(t^{-3-\eta})$ with $c>0$ and $\eta>0$, the argument gives
$$
           U_N=L+\left(3-\frac{2c}{\sigma^2}\right)\log L+O(1).      \tag{2}
$$
Thus one can erase or reverse the logarithmic correction while keeping the full mean measure of offspring fixed.

## 1. Proof strategy

At distance $x$ behind the front, a family much larger than $e^x$ cannot provide a proportional gain in the probability of at least one success. We integrate these probabilities over translated thresholds. For a lower bound prune large families at the parent's position before applying selection. The cutoffs differ by a logarithmic shift in $x$.

Put $Y=\theta(v-X_i)$ under $Q$, $\chi(s)=\log Q(e^{sY})$. Then $Q(Y)=0$ and $Q(Y^2)=\sigma^2$. For $a=O(w^{-2})$ choose $\chi'(s)=a$ and define
$$
 Z=Y-a,\quad dQ_a=e^{sY-\chi(s)}dQ,\quad
 \lambda=1-s,\quad \gamma=a+\chi(s)-sa .
$$
Thus $Z$ is centered under $Q_a$, $s=O(w^{-2})$, $\gamma=a+O(w^{-4})$ and $dQ_a/dQ=1+O(w^{-2})$ uniformly. Fix $B\ge1$ bounding $|Z|$. In the coordinate $x=\theta((v-a/\theta)i-P)$ at position $P$ in generation $i$, the marked family mean step measure is $e^{\lambda Z+\gamma}dQ_a$.

For large fixed $A$ set
$$
       b_1(x)=A+x,\qquad b_2(x)=A+x-12\log(1+x/24).
$$
Both have slope between $1/2$ and 1. Put $V_i(x)=F(b_i(x))$ for $x\ge0$ and extend by the value at zero to negative $x$. Both are nonincreasing. Increasing $A$ makes $\int_0^\infty (1+x)V_i(x)\,dx$ arbitrarily small.

## 2. Comparison functions with a moving zero

Here $V$ is either $V_i$. Fix $d>10(B+1)$, then a sufficiently large $C_0$ depending on the law, $B$ and $d$, then $A$ large enough. Write $H_r(z)=\sin(rz)/r$. For $r$ in $[0.9\pi/w,1.1\pi/w]$ define
$$
 \begin{aligned}
 u_\pm(x)&=H_r(x\pm d)+\int_{-2B}^x H_r(x-t)q_\pm(t)\,dt,\\
 q_+(t)&=(2/\sigma^2)V(t+B)(u_+(t)-C_0)_+,\\
 q_-(t)&=(2/\sigma^2)V(t-B)((u_-(t))_++C_0).
 \end{aligned}                                                     \tag{3}
$$
Use $x\ge-2B$. The integral equations have unique continuously differentiable solutions, continuous in $r$, by successive approximation on bounded intervals with a Lipschitz right side. Almost everywhere $u''+r^2u=q$. We omit the sign in estimates that apply to both.

For any prescribed small $\delta>0$, take $A$ sufficiently large. Uniformly up to $w+2d$,
$$
 \int_{-2B}^{w+2d} q\le\delta,\quad
 |u'(x)-\cos(r(x\pm d))|\le\delta,\quad
 |u(x)-H_r(x\pm d)|\le\delta(x+2B).
$$
Indeed $|u(t)|\le C_d(1+t_+)(1+\int_{-2B}^t q)$, and the bound follows by integrating (3) and absorbing a small multiple of $\int q$. In particular $|u'|\le2$. At the two ends of the allowed frequency range the signs of $u(w\pm d)$ are opposite. Choose a root $r_\pm$ with $u_\pm(w\pm d)=0$. The slope is bounded above by a negative constant near that zero and bounded below by a positive constant near the left wall, for instance on the outer fifths of the interval. Between these regions the sine is bounded below by a positive multiple of $w$. Hence with $D(x)=1+\min(x,w-x)$,
$$
 u_+(x)\asymp D(x),\qquad 0\le(u_-(x))_+\le C D(x)
                     \qquad (0\le x\le w).                       \tag{4}
$$
The upper solution is positive on $[-B,w+B]$. The lower solution is nonpositive on $[-B,0]$ and $[w,w+B]$, and bounded below by a positive constant on $[2d,3d+B]$. The notation $u_+$ denotes the upper solution, while $(u)_+$ denotes positive part.

### The discrete comparison

For either frequency choose $\zeta=O(w^{-2})$ with $Q_a(e^{\zeta Z}\sin(rZ))=0$. Centering gives an error $O(r^3)$ at zero and derivative $r\sigma^2+O(r^3)$ nearby. Write
$$
  \ell=Q_a(e^{\zeta Z}\cos(rZ))=1-\sigma^2r^2/2+O(w^{-4}).
$$
There is a nonnegative integrable kernel $k$ supported in $[-B,B]$ such that for $0\le x\le w$,
$$
 Q_a(e^{\zeta Z}u(x+Z))-\ell u(x)
                  =\int_{-B}^B k(t)q(x+t)\,dt,\qquad
 \int k=\sigma^2/2+O(w^{-2}).                                      \tag{5}
$$
Indeed the initial-value formula at $x$ has integral remainder $\int_0^Z H_r(Z-t)q(x+t)\,dt$. For negative $Z$ both the orientation and the sine change sign. Averaging proves positivity. Testing the constant forcing 1 gives the mass $Q_a[e^{\zeta Z}(1-\cos(rZ))]/r^2$. This identity avoids differentiating a tail with atoms.

Define $P_V$ to take a centered $Q_a$ step killed if it leaves $[0,w]$ or if $\log J>b_i(x)$, for $V=V_i$. Then
$$
 P_V(e^{\zeta_+ x}u_+)\le\ell_+ e^{\zeta_+ x}u_+,\qquad
 P_V(e^{\zeta_- x}(u_-)_+)\ge\ell_- e^{\zeta_- x}(u_-)_+.             \tag{6}
$$
To verify the upper inequality, (5) costs at most
$V(x)(1+O(w^{-2}))(u_+(x)+2B-C_0)_+$.
Discarding the marked families in the unrestricted step removes at least
$V(x)(1-O(w^{-2}))(u_+(x)-2B)_+$,
using positivity over all possible landings. Killing outside can only help. For the lower inequality test at $u_-(x)>0$. The gain in (5) is at least
$V(x)(1-O(w^{-2}))(u_-(x)-2B+C_0)$.
Deleting the marked families costs at most
$V(x)(1+O(w^{-2}))(u_-(x)+2B)$.
Discarding negative values and outside landings only increases the signed mean. At other starts the lower inequality is automatic. Since $|u|\le Cw$, the fixed slack suffices.

### Matching frequencies

For the same $V$, the squared frequencies in (6) differ by $O(w^{-3})$. More generally for widths $w,w'$ with $|w-w'|\le C\log w$ the difference is $O((1+|w-w'|)/w^3)$ for either choice of signs. Multiply the equations $u_i''+r_i^2u_i=q_i$ crosswise, subtract and integrate on $[0,\min(w,w')]$. The integral of $u_1u_2$ is at least $cw^3$ by the middle of the strip, since the possible negative portions have bounded length and bounded product. The endpoint Wronskians are $O(1+|w-w'|)$ by the endpoint values and slope bounds. Finally
$$
 \int |q_1u_2-q_2u_1|
 \le C\int_0^\infty [(1+x)V(x-B)
          +(1+x)^2(V(x-B)-V(x+B))]\,dx <\infty .
$$
Indeed the leading products cancel apart from the indicated bounded shifts. Negative values on the interval of integration are bounded uniformly. The last integral is finite by a change of variable and $\int(1+x)V(x)\,dx<\infty$. This proves the comparison without assuming uniqueness of the shooting frequency.

## 3. An integrated upper bound

Take $w=W$, $V=V_1$ and $r=r_+$. Choose $a=\sigma^2r^2/2-C_1 w^{-4}$ so $e^\gamma\ell\le1$, using a sufficiently large fixed $C_1$ and uniformity above. Define
$$
 f(x)=e^{-(\lambda-\zeta)x}u_+(x)/u_+(0)\quad (0\le x\le w),
 \quad f(x)=1\ (x<0),\quad f(x)=0\ (x>w).
$$
This takes values in $[0,1]$. Indeed $u_+(0)>d/2$ and $|u_+'|\le2$, so $1+2x/u_+(0)\le e^{(\lambda-\zeta)x}$ for $x\ge0$. On $[-B,0]$ the expression before clipping is at least one since the logarithmic derivative there is at most $2/(d/2-2B)-(\lambda-\zeta)<0$.

Put $\mathcal T f(x)=\mathbb E[1-\prod_j(1-f(x+Z_j))]$, where all children of the actual family are used. For $0\le x\le w$ we claim $\mathcal T f(x)\le f(x)$. The unrestricted linear sum of the unclipped expressions, in units of $e^{\gamma-(\lambda-\zeta)x}/u_+(0)$, is the left side of (5) before subtracting $\ell u_+(x)$. On the event $\log J>b_1(x)$ this linear sum contributes at least
$$
       V_1(x)(1-O(w^{-2}))(u_+(x)-2B)_+
$$
in those units. The nonlinear expression on that event contributes at most its probability divided by the same unit, which is at most $C_d e^{-A}V_1(x)$ since $\Pr(\log J>A+x)\le e^{-A-x}\mathbb E[J\,\mathbf1_{\{\log J>A+x\}}]$ and the jumps are bounded. On every family the nonlinear expression is bounded by the unrestricted linear sum. If $u_+(x)+2B\le C_0$ the correction in (5) vanishes. Otherwise the saving just shown covers (5) by the slack in Section 2. This proves the claim. For $x<0$ it is automatic. For $x>w$ the only possible contribution is on $(w,w+B]$ and is at most $Ce^{-w}$ by bounded jumps and finite mean size.

For scaled positions $z_i=\theta P_i$ introduce
$$
 \mathcal A(z)=\int_\mathbb R
 \left[1-\prod_i(1-f(t-z_i))-\mathbf1_{\{t<0\}}\right]dt.
$$
This lies between $\max_i z_i$ and $\max_i z_i+w$, and translating all $z_i$ by $h$ adds $h$. At the next generation subtract $\theta v-a$ from each scaled position. Dropping selection only increases the integrand. Independence across families replaces the factors by $1-\mathcal T f(t-z_i)$ in conditional expectation. Telescoping the product and integrating the positive errors costs at most $CNe^{-w}$ per step, since each error is confined to an interval of length $B$. All integrands after centering have bounded support for fixed initial positions and bounded steps. Iterating, dividing by the number of steps and passing to the limit gives
$$
                   \theta(v-v_N)\ge \sigma^2 r_+^2/2-O(W^{-3}) .     \tag{7}
$$
Here $Ne^{-W}=L^{-3}$. This argument does not invoke the record decomposition.

## 4. A forest with a family cutoff

Use $V=V_2$ and $a_w=\sigma^2r_+^2/2$ for this potential. Within $[0,w]$ erase all children of any parent at $x$ with $\log J>b_2(x)$, and any child landing outside the strip. The mean measure through $h$ steps in this pruned tree is $e^{\lambda(y-x)} K_h(x,dy)$ where $K_h=e^{\gamma h}P_V^h$. We establish the three estimates used in [the forest proof, equation (3)](../v7/binary-lower.md) uniformly through $5w^3$ steps. The kernel estimates (8)–(9) have constants independent of sufficiently large $A$. Fix $A$ after (9). The subsequent pair estimates can depend on it.

For the upper estimates, (6) gives $K_h D(x)\le C D(x)$ since $\gamma+\log\ell_+=O(w^{-4})$. Here $K_h D$ denotes application to the function $D$. Up to $w^2$ steps use the free centered walk killed at the walls, dropping family restrictions. By [the bounded strip estimates](../v7/branch-kernel.md), the mass of the unit bin at $y$ is at most $C D(x)D(y)(1+h)^{-3/2}$ and at most $C D(x)D(y)w^{-3}$ when $|x-y|\ge c w$. On this short horizon $e^{\gamma h}$ is bounded. For longer durations reserve $\lfloor w^2\rfloor$ final steps, using the bound at this length and the preceding estimate on $K_h D$. This gives
$$
 K_h(x,[y-1,y+1])\le CD(x)D(y)f_h,\qquad
 f_h=(1+\min(h,w^2))^{-3/2},                                      \tag{8}
$$
and the separated-bin estimate at all lengths.

For the lower estimate we need
$$
         K_h(0,[0,A_*])\ge c w^{-3},\qquad w^3/2\le h\le4w^3.       \tag{9}
$$
The lower inequality of (6) and the frequency comparison give $\gamma+\log\ell_-=O(w^{-3})$. Require a fixed number of initial steps in a fixed positive interval of positive probability, bringing the walk to distance at least $2d$ and at most a fixed constant from zero. This can be done with uniformly positive probability after pruning, by choosing $A$ sufficiently large. For any such bounded starting interval the lower solution stays bounded below by a positive constant there for large $w$. After the remaining steps except the last $\lfloor w^2\rfloor$, the discounted integral of $e^{\zeta_-x}(u_-(x))_+$ is thus bounded below. The two boundary regions of width $\varepsilon w$ contribute at most $C(\varepsilon+1/w)^3$ by (4) and (8). Consequently a central interval $[\varepsilon w,(1-\varepsilon)w]$ carries mass at least $c/w$ for a fixed $\varepsilon>0$. All bounds here are uniform for sufficiently large $A$ by the integral estimate in the frequency comparison.

From a central start the final $m=\lfloor w^2\rfloor$ steps without family pruning have probability at least $c/w^2$ of staying in the strip and ending in $[0,A_*]$. This is the central connection and reversed final piece of [the bounded strip proof, Sections 3–4](../v7/branch-kernel.md). Explicitly, take a reversed walk started at a fixed distance from the left end of a strip narrowed by the connection tolerance. For the $m$ steps minus the length reserved for connection it ends centrally with probability at least $c/w$ by the sine subsolution there. The connection from the prescribed central start to its endpoint plus the fixed tolerance costs a further factor $c/w$. Choose the central interval first, and the connection length smaller than $m/2$ afterwards.

For the ordinary walk killed only below zero the expected number of visits to a fixed bounded interval through any horizon is uniformly bounded over starts. At a visit there is probability bounded away from zero of exiting below zero within a fixed number $k$ of steps, by taking consecutive uniformly negative steps. Count visits separated by at least $k$ steps and multiply the geometric bound by $k$. Hence for starts in $[j-B,j+1+B]\cap[0,w]$ the terminal probabilities at length $l$ have a common envelope summable in $l$ uniformly in $j$. Simply translate the walk upwards to start at $j+1+B$, ignore its upper wall and enlarge the target to $[0,A_*+1+2B]$.

From a central initial point, at any step before $m$ the ordinary probability of being in bin $j<\varepsilon w/2$ is at most $C(1+j)/w^2$ by the separated-bin bound. Conditional on the parent, the discarded mark has probability at most $C V_2(j)$. Sum over the time of deletion, using the common envelope for the remaining steps, even though a deletion and its step may be dependent. This costs at most
$Cw^{-2}\sum_{j\ge0}(1+j)V_2(j)$.
For the other bins the chance of deletion in a step is at most $C V_2(\varepsilon w/2)$, and reaching the terminal interval from the next point in any remaining length costs at most $C/w^2$ by separation. Thus the total additional loss there is bounded by $C V_2(\varepsilon w/2)=o(w^{-2})$ since $V_2$ is decreasing with finite first weighted integral. Increasing $A$ makes the first loss smaller than half the original lower bound. This proves (9).

### Controlling pairs and selection

We detail the changes from [Sections 2–4 of the bounded-family proof](../v7/binary-lower.md). For a set of test times $\mathcal J\subset[w^3/2,4w^3]$, count hits of $[0,A_*]$. The mean from zero is between $c|\mathcal J|/w^3$ and $C$ by (8)–(9). From $x$ all expected completions cost at most $Ce^{-\lambda x}D(x)$ by summing $f_h$. At a split parent at $x$, the mean number of ordered distinct child pairs is at most
$$
                \mathbb E[J^2\mathbf1_{\{\log J\le b_2(x)\}}]
                  \le C e^x(1+x)^{-12}.
$$
Condition on the whole family. Displacements in the tilted coordinate are bounded by $B$ and subtrees after that step are independent. Multiplying the two completion bounds with the ancestor mass summed over times gives total second moment at most
$C+C\sum_{i=0}^{\lfloor w\rfloor}e^{(1-\lambda)i}(1+i)^{3-12}\le C'$,
including hits ancestral to other hits by the bounded completion estimate near zero. One tree succeeds with probability at least $c(|\mathcal J|/w^3)^2$.

Grow $M$ such trees, then additionally retain only the best $N$ children each generation. At the first selection deletion along a hit path the discarded child at $y$ has at least $N$ competitors at $z\le y$. Charge the expected future hits from this child to all ordered pairs divided by $N$. Summing over split ancestor bin $i$, candidate bin $j$, competitor bin $l$ and time $h$ since the split, the charge per seed pair is at most
$$
 \frac{C}{N}
 \sum_i(1+i)^{-9}
 \sum_{l\le j}e^{\lambda l} D(j)^2D(l)
 \sum_{h=1}^{\lfloor 5w^3\rfloor} f_{h-1}^2 .                      \tag{10}
$$
Here indices are nonnegative integers at most $w$. The ancestor measure gives $e^{\lambda i}D(i)$ after summing over split generations, the two child kernels give $e^{\lambda(j+l-2i)}D(i)^2D(j)D(l) f_{h-1}^2$ up to constants per pair, and the candidate continuation gives $e^{-\lambda j}D(j)$. The family-pair factor above absorbs $e^{-\lambda i}$ up to the summable weight displayed. Separate seeds correspond to $i=0$ with $f_h$ in place of $f_{h-1}$.

For $i\le w/4$ and $j\ge w/2$, replace one $f_{h-1}$ by $w^{-3}$ by separation, including the impossible one-step case. For $i>w/4$ the sum of its weights is $O(w^{-8})$. For $j<w/2$ the exponential has a surplus factor $O(e^{-w/2})$. The two inner bin sums without a restriction total at most $Ce^w$ by summing first over $j\ge l$ and using $D(j)\le1+w-l$. Thus the total per pair is at most $Ce^w/(Nw^3)$.

The true selected system dominates the pruned forest in ordered positions by matching equal ranks to identical fresh family lists, since pruning only removes children. From $M$ seeds at or above zero its probability of failing to reach $(v-a_w/\theta)t-A_*/\theta$ at any test time is at most
$$
             \exp[-cM(|\mathcal J|/w^3)^2]+CM^2e^w/(Nw^3).
$$
Apply the stopping rule of [the bounded lower argument, Section 4](../v7/binary-lower.md). In window $r=1,\ldots,\lceil D_1\log L\rceil$ use $w=W-r$, $M=r^6$ and $O(r^6)$ seed steps. The windows run from $(2-1/r)L^3$ to $(2-1/(r+1))L^3$ with integer rounding. Seed failure is at most $Ce^{-cM}$ since each designated lineage can add a child with fixed positive probability and none dies in the actual system. The displayed estimate gives $Ce^{-cr}$ total failure for window $r$ from block start. The frequency comparison gives $|a_w-a_W|\le C(1+r)/L^3$. Loss at first success relative to the $W$ slope is therefore $O(1+r^6)$. Reaching that window requires the preceding window to have failed, with no need for conditional independence. Total failure costs $O(L^3)$, harmless for $D_1$ large. Bounded expected loss per block of at least $L^3$ steps and the fixed-$N$ limit give
$$
               \theta(v-v_N)\le \sigma^2 r_+(V_2,W)^2/2+O(W^{-3}).    \tag{11}
$$

## 5. Evaluating the phase

Write $r=r_+(V_i,w)$ and $H(x)=H_{\pi/w}(x)$. Set $M(w)=1+\int_0^w x^2 F(x)\,dx$. We have $M(w)=o(w)$ by dominated convergence after division by $w$. Also $M(w)\asymp 1+S(w)$ by $H(x)\asymp x$ on $[0,w/2]$ and monotonicity of $F$ on the other half. In the estimates below either shifted tail $V_i(x+B)$ can replace $F(x)$ in an upper bound by $CM(w)$, since its argument is at least $x/2$.

Multiply $u''+r^2u=q$ by $H$ and integrate on $[0,w]$. The endpoint values of $u$ are bounded, so
$$
 (r^2-\pi^2/w^2)\int_0^w uH
        =\int_0^w qH+O(1),\qquad
 |r-\pi/w|\le C M(w)/w^2.                                          \tag{12}
$$
The last assertion follows from (3), (4), $\int uH\asymp w^3$ and $H(x)\le x$. Define $b=\cos(rd)+\int_{-2B}^w\cos(rt)q(t)\,dt$, bounded above and away from zero. The addition formula in (3) gives, for $1\le x\le w$,
$$
 |u(x)-bH(x)|
 \le C\left[1+M(x)+x\int_x^\infty(1+t)V_i(t+B)\,dt+
                               x^2 M(w)/w^2\right].                \tag{13}
$$
Indeed the coefficient of $\cos(rx)$ is bounded by $C+\int_{-2B}^x |t|q(t)\,dt$, extending the coefficient of $H_r(x)$ costs the tail integral times $x$, and $|\partial_r H_r(x)|\le Cx^2$. The right side is $o(x)$ uniformly as $w\ge x\to\infty$. In the borderline case (2) it is $O(\log(2+x))$.

We record the effect of the shifted tail precisely:
$$
 \int_0^w H(x)^2 |V_i(x+B)-F(x)|\,dx
 \le C+C\int_1^{2w} (1+t)\log(2+t)F(t)\,dt .                       \tag{14}
$$
To see this, sandwich the argument of $F$ between $x\pm C\log(2+x)$ for sufficiently large $x$. Integrate the difference against $x^2$, interchanging the integral with the law of $\log J$ under $Q$. For each marked value $t$ the affected $x$ lie within $C'\log(2+t)$ of $t$ and $t\le2w$ apart from bounded initial terms. The resulting truncated moment is bounded by the right side via integration of the derivative of $(1+t)^2\log(2+t)$. This is $o(M(w))$ when $M(w)$ diverges, by splitting at a large fixed threshold and $M(2w)\le8 M(w)$. It is bounded in case (2).

In the divergent case (12)–(14) give
$$
 \int uH=b\,w^3/(2\pi^2)+o(w^3),\qquad
 \int qH=(2b/\sigma^2)S(w)+o(M(w)).
$$
The fixed subtraction $C_0$ in (3) costs only $O(\int xV_i(x+B)\,dx)$. The error from (13) in the second integral is $o(M(w))$ by splitting at a fixed large $x$. In case (2) the respective errors improve to $O(w^2\log w)$ and $O(1)$, since $\int x\log(2+x)V_i(x+B)\,dx<\infty$. Finally
$$
 w-\pi/r=\frac{w^3}{2\pi^2}(r^2-\pi^2/w^2)+O(M(w)^2/w).
$$
Equations (7) and (11) put $U_N$ between the two values $\pi/r$ up to additive constants at $w=W$. This proves (1), and (12) alone gives the bounded case. For (2), $S(w)=c\log w+O(1)$ by $H(x)^2=x^2+O(x^4/w^2)$ on $[0,w]$. The stated borderline precision follows.

## 6. Populations with the same mean measure

Use displacements zero or one with success probability $1/4$, independent of $J$ and of one another. Keep $\mathbb E J=2$. Then $\psi(t)=\log((3+e^t)/2)$ for every model below. The critical equation has a unique positive solution since $t\psi'(t)-\psi(t)$ increases from $-\log2$ to $\log2$. The marked size distribution is the size-biased one, $Q(J=j)=j\Pr(J=j)/2$.

Given $c>0$ and $\alpha>2$, choose a large integer $m$. For integers $k\ge m$ put $j_k=\lceil e^k\rceil$ and
$$
   \Pr(J=j_k)=\frac{2c}{j_k}\left(k^{-\alpha}-(k+1)^{-\alpha}\right).
$$
Complete the law on $1,2$ by putting mass $\sum_{k\ge m}(j_k-2)\Pr(J=j_k)$ at 1 and the remaining mass at 2. For large $m$ both are nonnegative and the mean is exactly 2. Telescoping gives $F(t)=ct^{-\alpha}+O(t^{-\alpha-1})$ for large $t$. For $\alpha=3$ every moment $\mathbb E[J(\log J)^p]$ for $0\le p<3$ is finite. Taking $c=3\sigma^2/2$ cancels the $\log L$ width term and $c=3\sigma^2$ reverses its sign. The binary comparison has coefficient $+3$.

For $2<\alpha<3$, dominated convergence after $x=wu$ gives
$$
 v-v_N=\frac{K}{\theta L^2}
       +\frac{2c}{\theta L^\alpha}\int_0^1 u^{-\alpha}\sin^2(\pi u)\,du
       +o(L^{-\alpha}).
$$
In particular the relative correction can have any exponent strictly between zero and one. A continuous bounded displacement law with a finite positive critical parameter can be used in the same construction, since the tilted size distribution is unchanged.

The equivalent (1) does not address $\mathbb E[J(\log J)^2]=\infty$, unbounded jumps, or the convergence of a bounded width remainder. It only concerns the long-time speed with the capacity fixed first. The upper and lower cutoffs are mathematical proof devices. No finite-size convergence rate for these examples is claimed.

## 7. Removing the second moment from the equivalence

In fact the **if and only if** assertion about the bounded remainder holds with just $1<\mathbb E J<\infty$ and the stated bounded displacements and critical tilt. A related equivalence identifies precisely when the coefficient 3 survives with a weaker error. With $T_3(t)=\int_0^t x^2F(x)\,dx$,
$$
 \begin{aligned}
 U_N=L+3\log L+O(1)&\quad\Longleftrightarrow\quad T_3(\infty)<\infty,\\
 U_N=L+3\log L+o(\log L)&\quad\Longleftrightarrow\quad T_3(t)=o(\log t).
 \end{aligned}
$$
When the second logarithmic moment is finite, both conclusions follow from (1) and $1+S(w)\asymp1+T_3(w)$. The function $T_3$ is nondecreasing and the successive $W$ have vanishing spacing, so testing on $W$ suffices.

Suppose instead $\int_0^\infty x F(x)\,dx=\infty$. Then $t^3F(t)/\log t$ is unbounded at arbitrarily large $t$, since otherwise the integral would converge. Choose $t_j\uparrow\infty$ so that
$$
       t_j^3 F(t_j)\ge j\log t_j,\qquad
       j\log t_j/t_j\le 2^{-j}.
$$
The nonincreasing minorant $G(x)=\sup_j (j\log t_j/t_j^3)\mathbf1_{\{0\le x<t_j\}}$ satisfies $0\le G\le F$ and $\int xG<\infty$. Its truncated third moment at $t_j$ is at least $(j/3)\log t_j$.

Run only the upper speed proof with $V_1(x)=G(A+x)$. In Section 3 the nonlinear saving still uses the **actual** tail $F(A+x)$, at least the chosen minorant, wherever positive saving is needed. All other upper estimates and phase calculations now involve $G$ alone. Thus $W-U_N\ge (2/\sigma^2+o(1)) S_G(W)-O(1)$, where $S_G$ uses $G$ instead of $F$. Along capacities with $W$ just above $t_j$ this implies $\limsup(W-U_N)/\log L=\infty$. This rules out both remainders without requiring a lower speed bound in this case. The precise equivalent (1) still uses the standing moment condition.
