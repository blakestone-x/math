# A spectral formula for selection speed without tail regularity

## Statement

Each parent is replaced by an independent copy of a point process of children at relative positions $X_i$. Use the same law at every generation. Keep the $N$ rightmost children in the whole population, starting with $N$ particles at zero. Ties can be broken in any order using the history through that generation. Assume at least one child almost surely, at least two with positive probability, and $\mathbb E(\max_i X_i)^-<\infty$. Countably many children are allowed.

Suppose $\theta>0$ and $v\in\mathbb R$ give the following boundary normalization. Write
$$
 Y_i=\theta(v-X_i),\quad W=\sum_i e^{-Y_i},\qquad
 \mathbb E W=1,\quad \mathbb E\sum_i Y_i e^{-Y_i}=0,\quad
 0<\sigma^2=\mathbb E\sum_i Y_i^2 e^{-Y_i}<\infty .
$$
In particular $0<W<\infty$ almost surely and there are only finitely many children above each fixed level. Define the probability measure $Q$ on a family and a distinguished child by
$Q(g)=\mathbb E\sum_i e^{-Y_i}g(\text{family},i)$.
Let $Y$ denote its distinguished $Y_i$. Set
$$
 F(x)=Q(\log W>x)=\mathbb E[W\mathbf1_{\{W>e^x\}}],\qquad
 D=\sigma^2/2,\qquad L=\log N .
$$

**Proposed theorem.** All ranks have a common speed $v_N$ for each fixed $N$. As $N\to\infty$,
$$
 \boxed{\displaystyle \theta(v-v_N)\ \sim\ E_L
   :=\inf_{\substack{f\in H_0^1(0,L)\\\int f^2=1}}
                \int_0^L \big[D|f'(x)|^2+F(x)|f(x)|^2\big]\,dx .}       \tag{1}
$$
The expression on the right is the lowest Dirichlet eigenvalue of $-D\,d^2/dx^2+F$. No regular variation, logarithmic moment of $W$ under $Q$, bounded jumps, independence of siblings or density of displacements is imposed. The normalization is the assumption on the first moment, with no need for a neighborhood of finite exponential moments. The assertion is a relative asymptotic. It alone cannot give a third-order correction when the second term dominates.

One can think of the interval as the available range of log population sizes. Large families contribute to the mean number of descendants but may fail to contribute proportionally to the probability of a successful lineage. The upper proof makes this distinction by testing the probability of at least one success. The lower proof removes such families before counting successful lineages. A central issue is the length over which the favorable part of this interval extends. This length can be much smaller than $L$. We restart from a suitably chosen rank rather than paying to grow a large population from the leader at every restart.

### Fixed-capacity facts

Use independent offspring arrays indexed by generation and parent rank. The ordered update is coordinatewise monotone and commutes with translation. Over integer time intervals, the maximum from an all-zero start is subadditive by concatenation. Its upper increment is bounded by the largest displacement from the $N$ lists, whose positive part has an exponential tail by the mean of $W$. A lower bound on every rank increment is the smallest of the $N$ individual parents' best displacements, using one child per parent. Its negative part is integrable for fixed $N$. Kingman's theorem gives the deterministic speed of the maximum, almost surely and in mean.

For fixed $N\ge2$, in a block of $\lceil\log_2N\rceil$ steps there is positive probability that every list has at least two children above a fixed negative displacement and its best child below a fixed positive displacement. Choose the bounds sufficiently wide. Descendants in the ordered comparison then double until all $N$ ranks are within a fixed distance of the initial leader, allowing for motion in the block. These events are independent between disjoint blocks. The spread since the last such event is bounded by that constant plus a sum of integrable independent per-generation upper and lower increment bounds. The age of the last event divided by time tends to zero almost surely by geometric tails. The strong law for the increments' bounds gives sublinear spread almost surely, and uniform integrability of their averages gives the same in mean. This also justifies using an $N$-dependent fixed rank at the end of the proof.

## 1. The correct spatial scale

Write $b=E_L^{-1/2}$. Then $b\to\infty$ since testing on $(L/2,L)$ gives $E_L\le4D\pi^2/L^2+F(L/2)$. Also $L/b\ge\pi\sqrt D$ by Poincaré. Use the reflected and rescaled variable $y=(L-x)/b$ and write
$$
 V_L(y)=
 \begin{cases}
 b^2 F(L-by),&0\le y<L/b,\\
 +\infty,&y\ge L/b.
 \end{cases}                                                        \tag{2}
$$
Regard the infinite potential as a Dirichlet wall. The ground energy on the positive half-line with potential $V_L$ is exactly 1. Along any sequence extract a subsequence with $L/b\to R\le\infty$ and $V_L$ converging at continuity points to an extended nondecreasing $V$, by applying monotone compactness to $V_L/(1+V_L)$. Put $r=\sup\{y>0:V(y)<\infty\}$, at most $R$.

We need two consequences of this compactness argument.

**First**, $r>0$ and the infimum of the energy for $V$ on smooth compactly supported unit test functions in $(0,r)$ is exactly 1. Each test gives a limit at least 1 by bounded convergence on compact subintervals. In particular for any $\eta>0$, $V(y)\ge1-\eta$ for all sufficiently large $y$, since otherwise monotonicity and a long sine test would contradict that lower bound. This last conclusion also holds for a finite wall or an empty domain.

Here are details ruling out loss of energy at infinity. Choose smooth functions $\chi_T,\xi_T$ with $\chi_T^2+\xi_T^2=1$, $\chi_T=1$ before $T$ and zero after $2T$, and derivatives bounded by $C/T$ (take the cosine and sine of a smooth angle). The sum of the two localized energies is the original energy plus $\int D(\chi_T'^2+\xi_T'^2)f^2$. For fixed large $T$ starting at a continuity point with $V(T)>1-\eta$, the outer energy is at least $(1-2\eta)\|\xi_T f\|_2^2$ for all large indices. The inner part of any sequence of bounded-energy normalized functions has a subsequential strong $L^2$ limit on $[0,2T]$, zero at 0 and vanishing beyond any finite wall, by the derivative bound, extension by zero and Fatou's lemma. Its limiting lower energy is at least the limiting form infimum times its squared norm. For this claim the limiting function can be approximated in form norm by compactly supported smooth functions. Cut off the ends first, using the zero trace estimate $|f(x)|^2\le x\int_0^x|f'|^2$ and its reflected version, then smooth in the interior where $V$ is locally bounded. Infinite walls require zero trace by continuity. If the domain is empty the inner limit is zero.

If the form infimum were strictly above 1, then $V$ would eventually exceed $1+\eta$ for some $\eta>0$, again by a long sine test. Both localized lower bounds for ground states would then exceed 1 by a fixed margin per unit mass. Taking $T$ large contradicts the $O(T^{-2})$ localization cost. This includes an empty domain.

**Second**, for any fixed $0<\epsilon<1/4$ there exist $\delta>0$, $T>0$ and a smooth bounded nonnegative nondecreasing function $U$, constant from $T$ onwards, with
$$
 \begin{gathered}
 U(y)\le V_L(y-\delta)\quad (y\ge\delta),\qquad U(y)=0\quad(y\le\delta),\\
 U(T)\ge1-\epsilon,\qquad
 E_{\rm DN}(-\delta,T;U)\ge1-\epsilon .                              \tag{3}
 \end{gathered}
$$
Here DN denotes Dirichlet at the left end and Neumann at the right. The inequality with $V_L$ holds eventually along the chosen subsequence, uniformly in $y$.

For a construction take $\delta=1/k$, $T=k$. Choose a finite partition between $\delta$ and $k-3\delta$ with mesh at most $2\delta$, using interior sample points $z$ of continuity of the extended limit, dense to within $2\delta$ everywhere in this interval. For each such $z$ use the level $(\min(k,V(z))-1/k)_+$. Build $U$ as an increasing staircase, raising it smoothly from the preceding level to this level between $z+\delta$ and $z+2\delta$ (use smaller disjoint transition intervals beginning at $z+\delta$ if needed). For fixed $k$, convergence at finitely many samples and monotonicity ensure the inequality. These staircases converge at positive continuity points to $V$ as $k\to\infty$. Their right levels eventually exceed $1-\epsilon$. The same localization argument on the expanding intervals $(-1/k,k)$ gives $\liminf E_{\rm DN}\ge1$. There is no extension across the Neumann end in the inner part. Only the potential is used in the outer part. This proves (3).

## 2. Upper speed by a nonlinear probability test

Choose $U,\delta,T$ from (3). Normalize the positive ground state $h$ of the mixed problem by its maximum and continue it as a constant after $T$. Its derivative is continuous there, and
$$
 Dh''\le (U-1+\epsilon)h
$$
almost everywhere to the right of $-\delta$. On $[-\delta/2,\infty)$ it has bounded second derivative on each piece, with a strictly positive lower bound on $h$. Extend further to the left to a nonnegative bounded function with Lipschitz derivative, agreeing from $-\delta/2$ onwards. All constants in this step may depend on $\epsilon$ and the subsequence limit.

Let $a=(1-3\epsilon)/b^2$, $w=L+4\log b$. The coordinate increment for a child in the frame moving at $v-a/\theta$ is $Z_i=Y_i-a$. For $0\le x\le w$, $y=(L-x)/b$, define
$$
 f(x)=e^{-x} h(y)/h(L/b).
$$
Set $f=1$ below zero and $f=0$ above $w$. The raw formula is decreasing in $x$ for $x\le w$ since $|h'/h|/b<1$ there. Thus clipping only decreases the nonnegative raw formula everywhere.

Let $\mathcal T f(x)=\mathbb E[1-\prod_i(1-f(x+Z_i))]$. The countable product is a decreasing limit. In units of $e^{-x}/h(L/b)$ the expected raw linear sum is
$$
 e^a Q[h(y-(Y-a)/b)]
 \ \le\ h(y)+b^{-2}(U(y)-2\epsilon)h(y)+o(b^{-2})                 \tag{4}
$$
uniformly over the specified strip. Indeed the first-order term from the mean displacement is $O(a/b)$. For $|Y-a|\le \eta b$ with fixed small $\eta$, the integral Taylor remainder uses the upper bound for $Dh''$ at $y$ plus $O(\eta)$ by the Lipschitz continuity of $(U-1+\epsilon)h$. This handles even the join at $T$. On the complement the absolute remainder is at most $C(Y-a)^2/b^2$. Use the finite second moment and then send $\eta$ down to zero.

The nonlinear expression is at most the raw sum and also at most one. On families with $\log W>x+\delta b$, the expected raw linear contribution in the same units is at least
$$
    (h(y)-C\eta)\,F(x+\delta b)-o(b^{-2})
$$
by ignoring $|Y-a|>\eta b$, whose $Q$-probability is $o(b^{-2})$. The contribution capped at one is at most $C e^{-\delta b}F(x+\delta b)$ in those units by the definition of $F$. By (3), $b^2F(x+\delta b)\ge U(y)$, including where $U$ vanishes. Since $h$ is bounded below and $U$ bounded above, choose $\eta$ small enough that the saving covers the $U$ term in (4) up to $\epsilon h(y)/b^2$. We have proved $\mathcal T f\le f$ on the strip. It holds trivially below zero. For $x>w$ one has $\mathcal T f(x)\le C e^{-x}$ by the raw linear sum, even for arbitrarily large jumps.

For scaled positions $z_i=\theta P_i$ define
$$
 A(z)=\int_{\mathbb R}\left[1-\prod_{i=1}^N (1-f(t-z_i))
                               -\mathbf1_{\{t<0\}}\right]dt .
$$
It lies between $\max z_i$ and $\max z_i+w$ and translates by the same amount as the positions. On the next update subtract $\theta v-a$ from every scaled position. Dropping selection increases the first term of the integrand. Conditional independence across parents replaces each factor by $1-\mathcal T f(t-z_i)$. The positive error in the product relative to the original population integrates to at most $CN e^{-w}$ by telescoping. One may first integrate on bounded intervals. The positive tail is integrable by the displayed upper bound and the negative part for the selected system is bounded in integral by the negative part of its maximum. The unselected maximum is identical. Therefore
$$
        \theta v_N\le\theta v-a+CN e^{-w}
               =\theta v-(1-3\epsilon)/b^2+O(b^{-4})                 \tag{5}
$$
by iteration and the speed law. The argument does not require a uniform bound on the number of siblings.

## 3. A return strip for the lower speed

Select a closed interval $[s,t]\subset(0,r)$ on which the Dirichlet ground energy of $V$ is below $1+\epsilon$. This is possible by the compact test definition. On a slightly larger compact interval $V$ is bounded and monotone. There exists a bounded smooth function $U_1$ on $[s,t]$ majorizing $V_L$ there for all large indices, with ground energy below $1+2\epsilon$. To see this, average $V$ with a smooth kernel sampling a short interval strictly to the right, then add a small positive constant. This converges almost everywhere to $V$ as the shift decreases, and the same compact test bounds the energy. For each fixed shift use finitely many continuity points to the right of each mesh cell but before the shifted sampling interval. Convergence at these points and monotonicity give the uniform majorization.

Put $a=(1+3\epsilon)/b^2$ and use the strip
$$
             L-tb\le x\le L-sb,\qquad y=(L-x)/b.
$$
The left end tends to infinity since $t<r\le R$. Erase all children of a parent at $x$ if $\log W>x$. Also discard children outside the strip. Before spatial killing, the mean step kernel weighted by $e^{-(x'-x)}$ has mass $e^a(1-F(x))$ by the mark definition. Independently thin whole remaining families further to give this weighted kernel pre-killing mass exactly
$$
                            e^a(1-U_1(y)/b^2).                      \tag{6}
$$
The conditional probability kernel after normalizing this mass uses the $Q$ law of $Y$ conditioned on $\log W\le x$.

For some fixed $\tau>0$, $m=\lfloor\tau b^2\rfloor$ and a fixed closed interval $I$ of positive length strictly inside $(s,t)$, the expected sum of weights $e^{-(x_m-x_0)}$ returning to $y_m\in I$ in $m$ steps is at least one uniformly over $y_0\in I$. Here spatial killing is imposed throughout.

To verify this, temporarily extend the probability kernels outside the strip by clamping their conditioning thresholds to the strip endpoints. Sample an independent $Q$ mark at each step, resampling from the conditional law only when rejected. The number of changed steps is tight over $m$ trials since each rejection probability is $O(b^{-2})$. The largest absolute increment among the original and replacement draws is $o_{\Pr}(b)$ by the second moment and a union bound, since the conditioning probabilities tend uniformly to one. Thus the cumulative change divided by $b$ vanishes in probability. The deterministic drift over these steps divided by $b$ also vanishes. Donsker's theorem yields Brownian motion $B$ of variance rate $2D$ in the $y$ variable. The product of masses in (6) is bounded for fixed $\tau$ and converges along convergent scaled paths to the corresponding exponential integral. The event of remaining inside and ending in $I$ has boundary of Brownian probability zero from interior starts. Hence the limiting expected weighted return is
$$
 e^{(1+3\epsilon)\tau}
 \mathbb E_y\left[
 e^{-\int_0^\tau U_1(B_u)du}
 \mathbf1_{\{B_{[0,\tau]}\subset(s,t),\ B_\tau\in I\}}\right].
$$
Convergence is uniform on $I$ by the same argument along every converging sequence of starts. The Dirichlet heat semigroup with potential $U_1$ has strictly positive ground state in the interior and ground energy below $1+2\epsilon$. By Feynman–Kac and the spectral gap the display tends uniformly to infinity there on $I$. The remainder after projecting onto the first eigenfunction is controlled in $L^2$ and one unit of heat evolution maps $L^2$ to bounded functions by Gaussian domination. Fix $\tau$ large enough to obtain the claim.

At the end of every $m$ steps retain only returns to $I$ and thin each returning endpoint independently with probability reciprocal to the expected weighted return from its own block ancestor. This makes the expected weighted mass exactly one over a complete block. Products of these weights telescope. Conditional on any path history to a given parent, the expected future weighted mass over any remaining duration is at most a constant, by allowing two partial blocks at cost at most $e^{2am}$ and using equality on the complete blocks. The comparison uses independent marks for different descendants, even when a terminal thinning probability remembers a common earlier ancestor.

## 4. Returning to the same rank

Take $x_0=L-b y_0$ for some fixed $y_0$ in the interior of $I$. Write $x_{\rm hi}=L-sb$. Let
$$
       M=\lceil\exp(x_0+\rho b)\rceil,\qquad
       0<\rho<s,\qquad n=m\lceil b^2\rceil.
$$
Then $e^{\rho b}\le M\le N$ for large $N$. Translate the current position of rank $M$ to zero. Each of the $M$ top ranks dominates a seed at zero, for which $x_j=x_0+\theta((v-a/\theta)j-P_j)$ along a path. First grow $M$ independent copies of the pruned tree of Section 3 through time $n$ without population selection. At any finite generation the number of children in the strip from each parent is finite even for a countably infinite raw family.

Define the weight at coordinate $x$ as $e^{x_0-x}$. From one seed the final total weight has mean one. Its second moment is at most
$$
                       C(1+n)e^{x_0}.                              \tag{7}
$$
Indeed the diagonal contribution is at most $e^{x_0}$ since $x\ge0$. For each time of splitting of two different paths at a parent at $x$, condition on the full family. The expected combined weight of continuations of a pair of distinct children is at most $C e^{2(x_0-x)}e^{-Z_i-Z_j}$ by Section 3 and subtree independence. All surviving pairs satisfy
$$
 \mathbb E\left[\mathbf1_{\{W\le e^x\}}\sum_{i\ne j} e^{-Z_i-Z_j}\right]
        \le e^{2a}\mathbb E[W^2\mathbf1_{\{W\le e^x\}}]
        \le e^{2a+x}.
$$
Multiplying leaves at most $C e^{x_0}$ times the parent's weight. Its expected sum over parents is bounded. This proves (7). Hence by independence and Chebyshev, the total final mass exceeds $M/2$ except with probability $C(1+n)e^{-\rho b}$.

Now retain at most $N$ children in each generation, giving priority to smaller coordinates. Write $S_j$ for the total weight at generation $j$ before imposing any capacity. Since each member weighs at least $e^{x_0-x_{\rm hi}}$,
$$
 \Pr(\text{any overflow})\le\sum_{j=1}^n
        \frac{e^{x_{\rm hi}-x_0}}{N}\,\mathbb E S_j
  \le Cn\frac{M e^{x_{\rm hi}-x_0}}{N}
  \le C'n e^{-(s-\rho)b}.                                         \tag{8}
$$
Only the first moment is needed here. Rank matching at each step couples the actually selected process above the pruned one. Use the same family for matched parents and fresh families for all unmatched ranks. Erasures reduce the ordered positions and selection preserves the order.

On the two good events there are at least $M e^{L-tb-x_0}/2$ final particles at or above $(v-a/\theta)n-(t-s)b/\theta$, by the maximum possible weight. This number is at least $e^{\rho b}/2$ since $L-tb>0$ eventually. Recover $M$ useful particles in $H=\lceil C_2 b\rceil$ more steps. Choose $u_0$ with
$$
 C_u=\min(2,\#\{i:X_i\ge-u\}),\qquad \mathbb E C_{u_0}>1 .
$$
This follows by increasing $u_0$ and using the assumptions on family size. At any count $k$ of useful particles, the sum of $k$ independent copies of $C_{u_0}$ exceeds $(1+c)k$ except with probability $Ce^{-c'k}$ for some positive $c,c'$. Follow only these children, capping at $M$ and lowering the required position by $u_0$ per step. Even when at $M$, maintain the count by the same bound. A sufficiently large $C_2$ reaches $M$ from the stated number on success at each step, since the log of the ratio is $O(b)$. Thus a trial of $n+H$ steps restores rank $M$ with displacement at least $(v-a/\theta)(n+H)-C_3 b$ except with probability $Ce^{-c_4 b}$.

### Cost of failed trials

With unbounded negative steps, a small probability by itself does not control a failed trial's expected loss. At each step, conditional on the past, if rank $M$ drops by more than $u\ge u_0$, the sum of $M$ independent copies of $C_u$ from the top $M$ parents is below $M$. At least one summand must be zero, and the remaining $M-1$ must still total less than $M$. Independence and bounded-variable concentration give
$$
 \Pr(\text{one-step drop}>u\mid\text{past})
       \le C M e^{-cM}\Pr(\max_i X_i<-u).
$$
The expected excess drop over $u_0$ is therefore $O(Me^{-cM})$, uniformly in the past. On failure use a constant times $n+H$ plus the sum of these excesses to bound lost displacement. After division by $n+H$ this costs $o(b^{-2})$. On success the cost per step is $O(b^{-3})$. Repeat trials from the same rank in the updated cloud and use the fixed-rank speed law to obtain
$$
            \theta(v-v_N)\le(1+3\epsilon)/b^2+o(b^{-2}).              \tag{9}
$$
Together (5) and (9), for every small fixed $\epsilon$, prove (1) along the extracted subsequence. Every original sequence permits this extraction, proving the full assertion.

The restart from $M$ is crucial when $b$ is very small compared with $L$. A proof using $O(L)$ preparation from one leader and a polynomial trial in $b$ would fail to cover some tails. Likewise an error term polynomial in $L$ in (8) could swamp the exponential in $b$. All time factors there are polynomial in $b$.

## 5. Reading the formula

For bounded displacements, $|\log W-\log J|$ is bounded for family size $J$. The same equivalent in (1) can use $Q(\log J>x)$ in place of $F(x)$. More generally, write $F_\star(x)=Q(\log W+Y>x)$. Both choices have the same leading spectral energy as $F$ in their respective settings. To verify this, repeat the compactness argument with the same $b$ and with the new tail. At any continuity point $0<y<R$, sandwich its rescaled value by $V_L(y-\eta)$ and $V_L(y+\eta)$ up to $b^2 Q(|Y|>\eta b)=o(1)$ for $F_\star$, or use the fixed bound for $\log J$. Send $\eta$ to zero. The lower localization argument gives limiting energy at least one, and the same compact tests as before give the reverse inequality. The wall at $L/b$ stays the same.

The spectral result concerns only the leading deficit. For orientation, the flat case $F=0$ at large positive arguments yields $E_L\sim D\pi^2/L^2$ by testing beyond the support of $F$. In the Gaussian-spine setting, sufficiency of the vanishing quadratic marked tail for this leading behavior is already in [Mallein's Theorem 1.1](https://www.math.univ-toulouse.fr/~bmallein/publications/brwalphaspine.pdf#page=2) under his hypotheses. See [the literature note](literature.md). The question pursued here is the relative equivalent even when no normalized tail limit exists. A [second derivation](alternative.md) uses comparison on finite intervals directly. Both proofs share the return and selection ideas. They do not constitute external validation.

### Stability under a change of capacity

Two consequences hold even with unbounded jumps. First the standard coefficient $D\pi^2$ in $L^2\theta(v-v_N)$ occurs precisely when $x^2F(x)\to0$. Indeed $E_L\ge D\pi^2/L^2+F(L)$ and one can round $e^x$ down and use monotonicity for necessity. For sufficiency test on $(\delta L,L)$, then send $\delta$ down to zero. The [inverse analysis](inverse.md) addresses every finite coefficient.

Second, the function $b(L)=E_L^{-1/2}$ satisfies the sharp bound
$$
     0\le b'(L)\le\frac{(1-F(L)/E_L)^{3/2}}{\pi\sqrt D}
                      \le\frac1{\pi\sqrt D}.
$$
Let $u$ denote the positive normalized Dirichlet ground state. The moving endpoint derivative is $E_L'=-D u'(L)^2$. To see this integrate the Wronskian with the normalized ground state on $(0,L+h)$ over the common interval and divide by $h$. The normalized functions and their derivatives converge locally through the moving endpoint by shooting with initial derivative one, continuity in the spectral parameter and simplicity of the first zero. The left derivative follows the same way. The potential is held fixed under the change of endpoint.

Put $k^2=(E_L-F(L))/D$, so $\pi/k\le L$. On $0\le s\le\pi/k$ the function $g(s)=u(L-s)$ satisfies $g''+k^2g\ge0$ almost everywhere. Duhamel's formula with the nonnegative sine kernel gives $g(s)\ge |u'(L)|\sin(ks)/k$. Integrating the squares gives $|u'(L)|^2\le2k^3/\pi$, proving the bound. The zero potential realizes equality. Thus any change in log capacity by $o(b(L))$ leaves the leading speed deficit asymptotically unchanged, even across jumps in the marked tail.
