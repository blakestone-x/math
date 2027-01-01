# Reentrant bipartite extremality for triangle-free quantum transport graphons at all sufficiently large scaled times

## Abstract

Xingkun Song's sharp spectral Mantel theorem determines the optimal triangle-free graphon for the dense quantum transport functional through a critical time and on an interval immediately afterwards. His Problem 9.1 asks how long the subsequent fractional bipartite optimum persists. We prove a different and exact global conclusion at the other end of the time range: for every scaled time $\tau\ge 10^{18}$, the unique optimal triangle-free graphon is again Song's balanced fractional bipartite graphon $B_{q_\tau}$, up to weak isomorphism. This late phase is separated from the known early bipartite phase by a genuinely nonbipartite regime: a rational Taylor certificate at $\tau=5$ gives a pentagon blow-up with strictly higher transport than every bipartite graphon. Thus the global bipartite optimum is reentrant, and the first transition away from it occurs before or at $5$. The proof proceeds by identifying every large-time cut limit as $B_{1/2}$, then turning qualitative spectral localization into exact optimality by an inequality specific to triangle-free kernels: the gap between the leading positive and negative eigenvalues is bounded by an arbitrarily small multiple of the Perron edge-density deficit plus a fixed multiple of the residual fourth spectral moment. The large-time spectral penalty dominates the latter strictly. In particular the maximum is exactly a one-variable expression for all sufficiently large times and has bounded oscillatory correction to $\tau^2/8$. We do not determine the exact first transition time or all intermediate maximizers.

## 1. Functional and statement

We use the graphon setting of [1, §1.2, Eq. (3)]. A graphon is a symmetric measurable $W:[0,1]^2\to[0,1]$, with kernel operator $T_W$ on $L^2[0,1]$ and edge density $e(W)=\int W$. Write $\mathcal T$ for those with triangle density $t(K_3,W)=0$. For $\tau>0$, the dense quantum transport functional is
$$
\Phi_\tau(W)=\tau^2 e(W)+
2\sum_{k=2}^\infty\frac{(-1)^{k+1}\tau^{2k}}{(2k)!}t(C_{2k},W),
\qquad M_\triangle(\tau)=\max_{W\in\mathcal T}\Phi_\tau(W).
\tag{1}
$$
Song [1, Theorems 1.2, 1.3, 6.3] determines the maximum through the critical $\tau_c\approx3.79099$, proves a nonempty interval just after that critical point in which the global maximizer is fractional balanced bipartite, and determines the bipartite optimum at every time. In his notation $B_q$, for $0\le q\le1$, is the graphon with two parts of measure $1/2$, cross value $q$, and zero within its parts. For $\tau>\tau_c$, there is a unique $q_\tau\in(0,1)$ solving
$$
\frac{\tau^2}{2}(1-2q_\tau)+2\tau\sin(\tau q_\tau/2)=0.
\tag{2}
$$
The exact bipartite maximum is
$$
M_{\rm bip}(\tau)=\Phi_\tau(B_{q_\tau})
=\frac{\tau^2}{2}q_\tau(1-q_\tau)+4(1-\cos(\tau q_\tau/2)).
\tag{3}
$$
For earlier positive times take $q_\tau=1$. Equality in the bipartite bound is unique up to weak isomorphism [1, Theorem 6.3].

The question in [1, Problem 9.1] is the supremum $\tau_b$ of times through which the just-after-critical structure remains continuously globally optimal. The finite simple-graph critical question (Problem 9.2) was subsequently answered by He [2]. The work here addresses the large-time global maximizers of the graphon problem and the existence of a nonbipartite intervening phase.

**Theorem 1 (exact late phase).** For every real $\tau\ge10^{18}$,
$$
M_\triangle(\tau)=M_{\rm bip}(\tau)
=\frac{\tau^2}{2}q_\tau(1-q_\tau)+4(1-\cos(\tau q_\tau/2)),
\tag{4}
$$
and every maximizing triangle-free graphon is weakly isomorphic to $B_{q_\tau}$.

**Theorem 2 (intermediate failure and asymptotic correction).** At $\tau=5$,
$$
M_\triangle(5)>7.75>7.722>M_{\rm bip}(5).
\tag{5}
$$
In particular the first transition $\tau_b$ of [1, Problem 9.1] is finite and satisfies $\tau_c<\tau_b\le5$. The nonbipartite obstruction in (5) cannot persist forever, by Theorem 1. Moreover, for all sufficiently large $\tau$, the maximum admits the exact representation
$$
M_\triangle(\tau)=\frac{\tau^2}{8}+\mathcal F(\tau/4),\qquad
\mathcal F(x)=\max_{u\in\mathbb R}\{4(1-\cos(x+u))-2u^2\}.
\tag{6}
$$
Here $\mathcal F$ is continuous and $2\pi$-periodic, $0\le\mathcal F\le8$, and its maximizing $u$ is unique. In particular $\lim_{\tau\to\infty}M_\triangle(\tau)/\tau^2=1/8$. In the cut topology, every sequence of maximizing graphons tends, up to relabeling, to $B_{1/2}$, not merely along an optimizing subsequence. The same cut limit follows for graphons attaining the leading asymptotic value $1/8$ even if they are not exact maximizers.

The proof first establishes (4) qualitatively; §7 supplies the conservative explicit sufficient threshold $10^{18}$. No exact first transition $\tau_b$ or classification of the entire intermediate time range is claimed.

## 2. Spectral expression and the compactness argument

For $x\in\mathbb R$ set
$$
h(x)=x^2-2(1-\cos x)=x^2-4\sin^2(x/2).
\tag{7}
$$
It is nonnegative, even, and strictly positive away from zero. Let $\lambda_i(W)$ denote the nonzero eigenvalues of the compact self-adjoint Hilbert–Schmidt operator $T_W$, with multiplicities. The cycle trace identity for $2k\ge4$ gives
$$
\Phi_\tau(W)=\tau^2 e(W)-\sum_i h(\tau\lambda_i(W)).
\tag{8}
$$
The series in (8) converges absolutely: $0\le h(x)\le x^2$, so the sum is bounded by $\tau^2\|W\|_2^2$. Equivalence to (1) follows by the cosine power series and absolute summability of the resulting double series, since the eigenvalues are bounded and square-summable. We use $\|W\|_2$ for the square-integrable kernel norm, equal to the Hilbert–Schmidt norm of $T_W$.

For fixed $\tau$, graphon compactness in cut distance [3] and continuity of the homomorphism densities in (1) imply existence of the maximum. In detail the triangle density constraint is closed, and the series converges uniformly over all graphons at fixed $\tau$, since each density is at most one. We need also spectral continuity under cut convergence. For bounded symmetric kernels $U,W$ with values in $[0,1]$ on the same probability space, put $\delta=\|U-W\|_\square$. The definition of cut norm by measurable rectangles implies a bound $4M^2\delta$ for pairing $U-W$ against two real functions bounded in absolute value by $M$ (use their positive and negative layer-cake representations). If $f,g$ are real $L^2$ unit vectors, truncating their values at $M$ changes the pairing by at most $2/M$: their $L^1$ norms are at most one and the two truncated tails have $L^1$ norms at most $1/M$. Thus
$$
\|T_U-T_W\|_{2\to2}\le 4M^2\delta+2/M
\tag{9}
$$
for any $M\ge1$, and cut convergence after relabeling implies operator-norm convergence. The same norm is obtained on the complexification because the real self-adjoint operators are real. The min-max principle then gives convergence separately of the ordered positive eigenvalues and the ordered absolute negative eigenvalues, each list padded with zeros on the infinite-dimensional space. This justifies spectral localization from graphon cut convergence without assuming Hilbert–Schmidt convergence.

We now prove the large-time cut limit. Let $\tau_j\to\infty$ and let $W_j\in\mathcal T$ be any graphons with
$$
\liminf_j \frac{\Phi_{\tau_j}(W_j)}{\tau_j^2}\ge \frac18.
\tag{10}
$$
Such graphons include all exact maximizers: by (3) or direct substitution,
$$
\Phi_\tau(B_{1/2})=\frac{\tau^2}{8}+4(1-\cos(\tau/4))\ge\frac{\tau^2}{8}.
\tag{11}
$$
From any subsequence of $W_j$ take a cut-convergent further subsequence (relabeling the kernels on the common probability space), with triangle-free limit $W$. For each fixed eigenvalue index, (9) gives eigenvalue convergence, and
$$
\frac{h(\tau_j\lambda_i(W_j))}{\tau_j^2}
=\lambda_i(W_j)^2-\frac{2(1-\cos(\tau_j\lambda_i(W_j)))}{\tau_j^2}
\longrightarrow \lambda_i(W)^2 .
$$
Apply this first to any finite collection of the positive and negative eigenvalues, then to the whole sum by nonnegativity. Together with edge-density convergence and (8), it gives
$$
\limsup_j \frac{\Phi_{\tau_j}(W_j)}{\tau_j^2}
\le e(W)-\|W\|_2^2=\int W(1-W).
\tag{12}
$$

For any triangle-free graphon $W$, let $H={\bf1}_{\{W>0\}}$ be its support graphon. It is triangle-free: the nonnegative product defining the triangle density of $W$ vanishes almost everywhere, which means the triangle support product for $H$ does too. We have $\int W(1-W)\le\int H/4$. The graphon Mantel estimate is $\int H\le1/2$, with equality only for $B_1$ up to isomorphism. To recall the elementary proof for indicator kernels, write $d_H(x)=\int H(x,y)\,dy$. Triangle-freeness gives $d_H(x)+d_H(y)\le1$ for almost every pair with $H(x,y)=1$, since their neighborhoods are disjoint modulo null sets. Integrating gives $2\int d_H^2\le e(H)$, hence $2e(H)^2\le e(H)$ and $e(H)\le1/2$. At equality $d_H=1/2$ almost everywhere. Choose a point $x_0$ with neighborhood $Y$ of exactly measure $1/2$, such that $H$ has no edges within $Y$ modulo null sets (this holds for almost every $x_0$ by the vanishing triangle integral). Then almost every $y\in Y$ has its entire degree $1/2$ in the complement $X$, so $H=1$ almost everywhere across $X,Y$, and the degree equality excludes edges within $X$ too. Thus $H=B_1$.

Consequently
$$
\int W(1-W)\le\frac18,
\qquad
\int W(1-W)=\frac18
\ \Longrightarrow\ W=B_{1/2}\text{ up to weak isomorphism}.
\tag{13}
$$
For the equality implication we used also that pointwise $w(1-w)\le1/4$ with unique equality at $w=1/2$ on $\{w>0\}$.

Combining (10), (12) and (13) proves that every cut-convergent subsequence has limit $B_{1/2}$. By compactness, the full sequence converges to this graphon in cut distance. It also follows that $\Phi_{\tau_j}(W_j)/\tau_j^2\to1/8$. This argument establishes the claimed cut limit even for near-maximizers at the leading scale. However, it does not yet prove exact bipartiteness of individual optimizing kernels. The next steps use a stronger local comparison.

## 3. Leading-eigenvalue defect from the fourth residual moment

We develop the key inequality for an arbitrary triangle-free graphon $W$ sufficiently close in cut distance to $B_{1/2}$. Let $T=T_W$, $e=e(W)$, and let $r$ be its largest eigenvalue, $-n$ its smallest eigenvalue. By (9) and the spectrum $\{1/4,-1/4,0,\ldots\}$ of $T_{B_{1/2}}$, in a fixed sufficiently small cut neighborhood these eigenvalues are positive and negative respectively, simple, and satisfy
$$
1/8\le r,n\le3/8,\qquad
\max_{\lambda_i\notin\{r,-n\}}|\lambda_i|\le1/16 .
\tag{14}
$$
We count multiplicities, omitting the one leading eigenvalue of each sign. The nonnegative graphon kernel implies $\|T\|_{\rm op}=r$: for any real $f$, $|\langle f,Tf\rangle|\le\langle |f|,T|f|\rangle$, which is at most $r\|f\|_2^2$. Also a unit Perron eigenfunction $u\ge0$ exists, since an eigenfunction at $r$ can be replaced by its absolute value without decreasing its Rayleigh quotient. Use real normalized eigenfunctions $u,v$ for $r,-n$ respectively. Then $r\ge n$ and $r\ge e=\langle1,T1\rangle$.

Define
$$
d=r-e,\qquad E_4=\sum_{\lambda_i\notin\{r,-n\}}\lambda_i^4.
\tag{15}
$$
The positive spectral gap from (14) gives a simple control of the Perron eigenfunction by $d$. Write $a=\langle1,u\rangle\ge0$ and $1=a u+z$, $z\perp u$. Then $\|z\|_2^2=1-a^2$, and
$$
d=r(1-a^2)-\langle z,Tz\rangle
\ge\frac1{16}(1-a^2).
$$
Therefore
$$
\|u-1\|_2^2=2(1-a)\le2(1-a^2)\le32d.
\tag{16}
$$
The constant $1/16$ in the gap estimate is valid because the second largest positive eigenvalue is at most $1/16$, while $r\ge1/8$.

Take the measurable partition given by the sign of $v$: assign zero values to the plus side, and put $\sigma(x)=1$ there and $-1$ on the negative side. The test function $\sigma u$ has norm one, so
$$
-n\le\langle \sigma u,T(\sigma u)\rangle
=-r+2 I,\quad
I=\int_{\{\sigma(x)=\sigma(y)\}} W(x,y)u(x)u(y)\,dx\,dy.
$$
It follows that $0\le r-n\le2I$.

The triangle-free constraint $t(K_3,W)=0$ gives, for almost every $(x,y)$ on the support of $W$,
$$
(T^2)(x,y)=\int W(x,z)W(z,y)\,dz=0.
\tag{17}
$$
This is because $t(K_3,W)=\int W(x,y)(T^2)(x,y)\,dx\,dy$ and its integrand is nonnegative. The residual self-adjoint Hilbert–Schmidt operator
$$
\mathcal R=T^2-r^2u\otimes u-n^2v\otimes v
$$
has kernel Hilbert–Schmidt norm squared equal to $E_4$, by the spectral theorem. Here $u\otimes u$ denotes the rank-one real kernel $u(x)u(y)$. On the same-sign support of $W$, (17) implies
$$
|\mathcal R(x,y)|=
r^2u(x)u(y)+n^2 v(x)v(y)\ge r^2u(x)u(y).
\tag{18}
$$
The equality holds almost everywhere there because the right-hand sum is nonnegative on same-sign pairs, including zeros. Thus for any $\delta\in(0,1/2]$, on the subset where $u(x),u(y)\ge\delta$,
$$
I_{\rm good}
\le \delta^{-2}\int_{\{\sigma(x)=\sigma(y),\,W(x,y)>0\}}u(x)^2u(y)^2\,dx\,dy
\le \delta^{-2}r^{-4}E_4.
\tag{19}
$$
The first inequality uses $0\le W\le1$ and $u(x)u(y)\ge\delta^2$ on the good subset, and the second uses (18).

On the bad set where at least one endpoint has $u<\delta$, use positivity and the Perron equation $Tu=ru$:
$$
I_{\rm bad}
\le 2\int_{\{u<\delta\}}u(x)(Tu)(x)\,dx
=2r\int_{\{u<\delta\}}u^2
\le 2r\delta^2|\{u<\delta\}|.
\tag{20}
$$
By (16), $|\{u<\delta\}|\le32d/(1-\delta)^2$. In particular this treatment of bad vertices does not require any uniform lower bound on graphon degrees or Perron eigenfunction values.

Combining $r-n\le2I$, (19), and (20) proves the following local quantitative inequality:
$$
0\le r-n\le \frac{128r\delta^2}{(1-\delta)^2}\,d
+2\delta^{-2}r^{-4}E_4.
\tag{21}
$$
For any desired fixed $\eta>0$, by choosing $\delta>0$ sufficiently small we can make the first coefficient at most $\eta$, uniformly in the cut neighborhood (14). Since $r\ge1/8$, the second coefficient is bounded by a constant depending only on this choice. Thus we have proved
$$
r-n\le \eta (r-e)+C_\eta\sum_{\lambda_i\notin\{r,-n\}}\lambda_i^4
\tag{22}
$$
for every $\eta>0$, with a fixed finite $C_\eta$ independent of $W$ in the neighborhood.

The arbitrarily small coefficient of $r-e$ is important. A cruder estimate replacing the weighted integral in (20) by just the measure of bad vertices would not allow the subsequent strict comparison.

## 4. Turning the spectral gap inequality into exact extremality

Every sequence of large-time exact maximizers converges in cut distance to $B_{1/2}$ by §2. Hence the following facts hold uniformly over all such maximizers as $\tau\to\infty$: the neighborhood conditions (14) eventually hold, and
$$
\varepsilon_\tau:=\sup\left\{\,|\lambda_i(W)|:
W\in\mathcal T,\ \Phi_\tau(W)=M_\triangle(\tau),\
\lambda_i(W)\notin\{r(W),-n(W)\}\,\right\}\longrightarrow0.
\tag{23}
$$
If there are no residual eigenvalues the corresponding supremum is zero. The uniform claims follow by contradiction and selecting a sequence of violating optimizers, using cut compactness and (9).

Let $W$ now be a large-time maximizing graphon. For $0\le x\le r\le3/8$ and $\tau\ge1$, we have
$$
0\le\frac{d}{dx}h(\tau x)
=2\tau^2 x-2\tau\sin(\tau x)\le3\tau^2.
\tag{24}
$$
The lower bound uses $\sin y\le y$ for $y\ge0$, and the upper bound uses $|\sin y|\le1$ and the stated bound on $r$. Since $n\le r$, (22) and (24) yield, selecting for example $\eta=1/6$,
$$
h(\tau r)-h(\tau n)
\le3\tau^2(r-n)
\le\tfrac12\tau^2 d+3C_{1/6}\tau^2 E_4.
\tag{25}
$$

The residual spectral penalty dominates $E_4$ increasingly strongly on the optimizing family. There exists an absolute $c>0$ such that
$$
h(x)\ge c\min(x^4,x^2)\qquad(x\in\mathbb R).
\tag{26}
$$
Indeed $h(x)/x^4\to1/12$ at zero by Taylor expansion, $h(x)/x^2\to1$ at infinity, and strict positivity and continuity on the intervening compact interval give a positive minimum. For a nonzero residual eigenvalue $\lambda$, (26) gives
$$
\frac{h(\tau\lambda)}{\tau^2\lambda^4}
\ge c\min(\tau^2,|\lambda|^{-2})
\ge c\min(\tau^2,\varepsilon_\tau^{-2}).
\tag{27}
$$
The right-hand side diverges, uniformly by (23). If the residual spectrum is empty all the corresponding sums below are zero. Choose $T$ large enough so that the coefficient in (27) is strictly greater than $3C_{1/6}$ for every $\tau\ge T$, and all the preceding neighborhood estimates apply for every maximizer at those times.

Using (8) and writing $d=r-e$, we have the exact decomposition
$$
\begin{aligned}
\Phi_\tau(W)
&=\tau^2r-2h(\tau r)-\tau^2d
+[h(\tau r)-h(\tau n)]
-\sum_{\lambda_i\notin\{r,-n\}}h(\tau\lambda_i)\\
&\le\tau^2r-2h(\tau r)-\tfrac12\tau^2d\\
&\hspace{15mm}
-\sum_{\lambda_i\notin\{r,-n\}}
\bigl(h(\tau\lambda_i)-3C_{1/6}\tau^2\lambda_i^4\bigr).
\end{aligned}
\tag{28}
$$
Each nonzero term in the last sum is strictly positive. This is the necessary strict large-time improvement, not just a comparison to leading scale.

Since $2r\in[0,1]$ by (14), the graphon $B_{2r}$ is an admissible bipartite graphon, with edge density $r$ and two nonzero eigenvalues $r,-r$. Its exact value is precisely
$$
\Phi_\tau(B_{2r})=\tau^2r-2h(\tau r).
\tag{29}
$$
By maximality of $W$, its value cannot be smaller than (29). Inequality (28) therefore forces $d=0$ and $E_4=0$, and by (22) also $r=n$. The residual operator is zero. In fact (16) forces $u=1$ almost everywhere, and (18) then implies that the same-sign support of $W$ is null. Thus $W$ is bipartite. (Equivalently, the two rank-one blocks with opposite eigenvalues give a bipartite rank-two kernel here.) Song's exact bipartite theorem [1, Theorem 6.3] now forces $W$ to be weakly isomorphic to $B_{q_\tau}$. This holds for every large-time maximizer, not merely for a selected extremizing family. Theorem 1 is proved.

Observe the logical roles of the steps: compactness alone cannot exclude thin nonbipartite structures of vanishing measure; the strict last sum in (28) excludes precisely such residual spectral perturbations.

## 5. Exact nonbipartite intermediate regime

At $\tau=5$ the bipartite maximum is the maximum over $q\in[0,1]$ of
$$
b(q)=\tfrac{25}{2}q(1-q)+4(1-\cos(5q/2)).
\tag{30}
$$
This is the exact bipartite theorem of [1]; its concavity is also immediate because $b''(q)=25(\cos(5q/2)-1)\le0$. Take $q_0=21/25$, so $5q_0/2=21/10$. The elementary rational bounds
$$
b(q_0)<\frac{77}{10},\qquad
0<b'(q_0)<\frac{133}{1000}
\tag{31}
$$
give, by the tangent-line upper bound for a differentiable concave function and $q-q_0\le4/25$,
$$
M_{\rm bip}(5)\le b(q_0)+b'(q_0)(1-q_0)
<\frac{77}{10}+\frac{133}{1000}\frac4{25}
=\frac{193032}{25000}<7.722.
\tag{32}
$$
For clarity, the rational sum in (32) equals $7.72128$.

Now take the balanced complete blow-up $W_{C_5}$ of the pentagon, with the value one between adjacent pentagon parts of measure $1/5$, and zero otherwise. It is triangle-free and exactly indicator-valued, so from (8)
$$
\Phi_5(W_{C_5})=
2(1-\cos 2)+4\left(1-\cos\frac{\sqrt5-1}{2}\right)
+4\left(1-\cos\frac{\sqrt5+1}{2}\right).
\tag{33}
$$
Indeed its only nonzero eigenvalues are $2/5,(\sqrt5-1)/10$ with multiplicity two, and $-(\sqrt5+1)/10$ with multiplicity two, as recalled by [1, §9, Eq. (75)]. The edge term cancels the full squared-eigenvalue sum for this indicator kernel.

We give exact arithmetic bounds rather than relying on numerical maximization. Set
$$
C_k(x)=\sum_{j=0}^k\frac{(-1)^j x^{2j}}{(2j)!},\qquad
S_k(x)=\sum_{j=0}^k\frac{(-1)^j x^{2j+1}}{(2j+1)!}.
$$
On the rational arguments in question, $C_5\le\cos$, $C_4\ge\cos$, $S_5\le\sin$, and $S_6\ge\sin$ by the alternating Taylor series remainder (the terms from the specified truncation onward decrease in magnitude). In (31) substitute $C_5(21/10)$ for the cosine lower bound, and $S_5(21/10),S_6(21/10)$ for the two sine bounds in
$$
b'(q_0)=\tfrac{25}{2}(1-2q_0)+10\sin(21/10).
$$
The resulting rational inequalities are checked directly by the accompanying fraction-arithmetic diagnostic. In (33), the rational bound $\sqrt5>2236/1000$ follows by squaring, and both resulting angle bounds $309/500,809/500$ are in $[0,\pi]$, where $1-\cos$ increases. Apply the cosine upper bounds $C_4$ at those lower angles and at $2$. The exact rational comparison is
$$
2(1-C_4(2))+4(1-C_4(309/500))+4(1-C_4(809/500))
>\frac{775}{100}=7.75.
\tag{34}
$$
Thus (32) and (34) prove (5) strictly. The rational diagnostic computes (31) and (34) using only integer factorials and fraction arithmetic; no trigonometric floating-point assumption enters these certificates. Song's §9 already suggests comparing the pentagon with the bipartite bound; we use this explicit point only to demonstrate the strict intervening phase, not as the central novelty.

The early global bipartite interval follows from [1, Theorem 1.3]. Equation (5) therefore supplies a finite upper bound on the first departure time in Problem 9.1, and Theorem 1 proves exact reentrance afterwards. The gap at $5$ is strict; continuity also supplies an open interval containing $5$ on which the bipartite maximum is suboptimal, since both fixed graphon values and the bipartite maximum over the compact interval $q\in[0,1]$ vary continuously in $\tau$.

## 6. Exact bounded large-time correction

For sufficiently large $\tau$ (in particular at and after the explicit threshold in §7), assume $\tau\ge8$. Make the substitution
$$
q=\frac12+\frac{2u}{\tau}.
$$
Then the bipartite objective in (3) is
$$
\frac{\tau^2}{8}+4(1-\cos(\tau/4+u))-2u^2,
\quad |u|\le\tau/4.
\tag{35}
$$
The quantity after the constant is at least zero at $u=0$, and is strictly negative for $|u|>2$, since $4(1-\cos)\le8$. Thus restricting to $|u|\le2$ or allowing all $u\in\mathbb R$ gives the same maximum. This interval is contained in the admissible interval in (35) when $\tau\ge8$. The objective is strictly concave in $u$: its second derivative is $4(\cos(x+u)-1)\le0$, with zeros only at isolated points, so its first derivative is strictly decreasing. It tends to minus infinity for $|u|\to\infty$; its unique maximum satisfies
$$
u=\sin(x+u),\qquad x=\tau/4 .
\tag{36}
$$
In fact $|u|\le1$ by this identity, which also yields $q_\tau=1/2+O(1/\tau)$. The maximum as a function of $x$ is continuous (maximize a jointly continuous function over $[-2,2]$) and periodic of period $2\pi$. This proves (6) and the other stated correction properties. The formula does not require a limit of the phase $\tau/4$ modulo $2\pi$.

## 7. An explicit conservative late-time threshold

The qualitative compactness proof of Theorem 1 above can be kept intact. We now make the eventual threshold entirely effective, using only spectral cubic cancellation and elementary bounds. The constants are intentionally very conservative: **Theorem 1 holds for every $\tau\ge10^{18}$**. This is not an estimate of the first reentry time.

Let $W$ attain at least $\tau^2/8$, which every maximizer does by (11). We derive spectral localization directly. Since $h\ge0$, $e\ge1/8$; triangle-freeness and the support Mantel inequality give $e\le1/2$. Also $\|T\|_{\rm HS}^2=\int W^2\le e$ and $r\ge e$. In particular $r\le1$. Fix $\tau\ge64$ and write $t=\tau^{-1/2}\le1/8$ (this $t$ is an auxiliary spectral cutoff, not the original finite-graph physical time). Call an eigenvalue large when its absolute value is at least $t$, and put $S_2=\sum_{\rm large}\lambda_i^2$. There are at most $e/t^2\le\tau/2$ large eigenvalues, and the leading eigenvalue $r$ is among them. The bound $h(x)\ge x^2-4$ on the large terms in (8) yields
$
S_2\le e-\tfrac18+\frac2\tau\le 2r^2+\frac2\tau.
\tag{37}
$
For the last inequality use $e-2r^2\le e-2e^2\le1/8$.

Triangle-freeness is the exact identity $\operatorname{Tr}T^3=0$. This trace is well-defined because $T$ is Hilbert–Schmidt, and the usual cycle trace identity for three bounded graphon kernels applies. Thus the sum of the absolute cubes of the negative eigenvalues equals the sum of the cubes of the positive eigenvalues, which is at least $r^3$. The negative small eigenvalues have cube sum at most $t\sum\lambda_i^2\le e t$. Consequently, since all eigenvalues have absolute value at most $r$,
$
\sum_{\lambda_i\le-t}|\lambda_i|^3\ge r^3-e t,\qquad
\sum_{\lambda_i\le-t}\lambda_i^2\ge r^2-(e/r)t\ge r^2-t.
\tag{38}
$
Together with the positive leading square $r^2$, (37)–(38) give
$
2(e-\tfrac14)^2+2(r^2-e^2)\le t+2/\tau\le3t .
\tag{39}
$
Here we used $2(e-\tfrac14)^2+2(r^2-e^2)=1/8-e+2r^2$. In particular
$
|e-\tfrac14|\le\sqrt{3t/2},\qquad d=r-e\le6t
\tag{40}
$
because $r+e\ge1/4$.

The large negative eigenvalues have squared sum at most $r^2+2/\tau$ by (37) after subtracting the positive leading square. Let $n$ be the largest absolute negative eigenvalue, which exists for $\tau\ge10^8$: then $r^3-e t>0$ by $r\ge1/8$, $e\le1/2$, $t\le10^{-4}$. Therefore
$
r^3-e t\le n(r^2+2/\tau),\qquad
r-n\le\frac{e t+2r/\tau}{r^2+2/\tau}
\le \frac{(1+2t)t}{r}\le10t.
\tag{41}
$
We used $e\le r$, $r\ge1/8$, $t\le1/8$. For $\tau\ge10^8$, (40)–(41) in particular give
$
1/5\le r\le3/8,\qquad n\ge1/8,\qquad n\ge t.
\tag{42}
$
For example $\sqrt{3t/2}\le\sqrt{0.00015}<0.013$ at these times, so $e>0.237$, $r<0.264$, and $n>0.236$. These rough decimal numbers denote the indicated finite rational comparisons.

Subtracting the two leading contributions, the remaining large positive squares have sum at most $t+2/\tau$ by (37)–(38), and the remaining large negative squares have sum at most $r^2+2/\tau-n^2\le20t+2t^2\le21t$ by (41) and $r\le1$. All remaining small eigenvalues already have absolute value less than $t$. Thus
$
\max_{\lambda_i\notin\{r,-n\}}|\lambda_i|\le 5\tau^{-1/4}.
\tag{43}
$
The right side is at most $1/20<1/16$ at and after $10^8$. In particular the two indicated leading eigenvalues are simple; otherwise the corresponding extra multiplicity would itself be among these remaining eigenvalues, contradicting (42)–(43). This verifies all of (14) and the Perron estimates there with explicit constants.

The lower bound (26) can take $c=1/200$. Indeed for $|x|\le1$,
$
h(x)\ge x^4/12-x^6/360\ge x^4/20
$
by the alternating cosine series. For $1\le |x|\le3$, monotonicity from (24) (with scale one, without the upper estimate) gives $h(x)\ge h(1)\ge1/20\ge x^2/180$. For $|x|\ge3$, $h(x)\ge x^2-4\ge5x^2/9$. This proves the stated $1/200$ bound globally.

Choose $\delta=1/12$ in (21). By (42), its first coefficient is at most $48/121<1/2$, and its second is at most
$
2\cdot12^2\cdot5^4=180000.
$
Thus
$
r-n\le\tfrac12 d+180000 E_4.
\tag{44}
$
Also the upper estimate in (24) improves from $3\tau^2$ to $\tau^2$ for $\tau\ge8$ and $r\le3/8$, since $2r+2/\tau\le1$. For a nonzero residual eigenvalue, our explicit (26) and (43) give
$
\frac{h(\tau\lambda_i)}{\tau^2\lambda_i^4}
\ge \frac1{200}\min(\tau^2,|\lambda_i|^{-2})
\ge \frac{\tau^{1/2}}{5000}\ge200000
\qquad(\tau\ge10^{18}).
\tag{45}
$
The coefficient strictly exceeds the $180000$ in (44). Substituting these explicit estimates into the same decomposition (28) gives
$
\Phi_\tau(W)
\le\Phi_\tau(B_{2r})-\tfrac12\tau^2d-20000\,\tau^2 E_4,
\qquad \tau\ge10^{18}
\tag{46}
$
for any triangle-free $W$ attaining at least $\tau^2/8$, not just exact maximizers. If $W$ is an exact maximizer the two nonnegative defects must vanish. The conclusion is the exact bipartite theorem as before. This proves the effective threshold, with no quantitative graphon compactness, graph removal bound, or numerical optimization required. In addition, (40), (41), (43), and (46) give direct spectral stability estimates for any near-maximizer above the leading-scale baseline. No sharpness of these enormous constants or numerical reentry time is intended.

## 8. Scope and provenance

Our use of graphon compactness, cycle traces, the bipartite maximizer and the early-phase results is classical or directly imported from [1,3]. The new step is the all-large-time exact global comparison (21)–(29), based on the pointwise vanishing of the squared kernel on the triangle-free support and the weighted treatment of low Perron-eigenfunction values. The explicit sufficient late-time threshold $10^{18}$ is very conservative and is not claimed to equal the actual reentry time. The first transition time within $(\tau_c,5]$, potential additional intermediate switches, and the precise maximizing graphons at every intervening time remain unresolved here. In particular, this is not a complete answer giving the exact value of $\tau_b$ in [1, Problem 9.1].

The source's finite unweighted critical question (Problem 9.2) was resolved by He [2] and is not reproved here. The exact actual [2] text identifies Problem 9.1 as outside its result. We work with the graphon objective; no finite-$n$ family is claimed to be exactly bipartite at all sufficiently large *scaled* times, because the finite diagonal corrections and simultaneous scaling require their own analysis. The compactness conclusions also do not assert $L^1$ convergence of fractional weights, only cut convergence where stated.

A direct current-source search under the exact source name, arXiv identifier, large-time triangle-free graphon extremizers and reentrant bipartite phrasing found no prior matching late-time theorem. The raw registry contains He [2], explicitly credited, rather than a late-time result. The broad registry and fresh own-tree checks found no matching late-time theorem. Independent cold proof reviews reconstructed the spectral localization, weighted Perron-defect inequality, exact late-time comparison, explicit sufficient threshold and rational intermediate separation. The already resolved finite critical endpoint, He [2], is explicitly credited.

## References

[1] X. Song, A Sharp Spectral Mantel Theorem for Quantum Transport, [arXiv:2608.27235v2](https://arxiv.org/abs/2608.27235v2), 25 September 2026. Actual Theorems 1.2–1.4, Theorem 6.3, §9 Problems 9.1–9.2 and Eq. (75).

[2] Z. He, The finite critical-time spectral Mantel extremizer for quantum transport, 13 December 2026, [WRS-P008465-v1, actual manuscript](https://worldresearchstate.com/research/papers/WRS-P008465/v/1/paper.pdf). Explicitly answers [1, Problem 9.2], final sentence of proof leaves the separate Problem 9.1 outside the result.

[3] L. Lovász, Large Networks and Graph Limits, American Mathematical Society, 2012, graphon cut-distance compactness and continuity of finite graph homomorphism densities (also credited and used in [1]).
