# Reading proper time from a network with bounded mean degree

**Candidate result.** A vanishing fraction of the possible channels can suffice. Retain each allowed directed link between independently sampled events with probability $p_n$, independently of every other link. Even at $p_n=1/n$ one can recover all the relative time separations of a flat Lorentz interval almost surely from longest-path counts. An explicit correction is essential in this regime. Raw path lengths asymptotically assign the same duration to every fixed nonempty subinterval. The proof gives a crossover law, an extremal property of Lorentz cones among all proper cones, and a separate result on the ability to transmit from one specified endpoint to another.

This construction does not require every cover to transmit. It assumes stochastic channel access on **all** strict pairs, a different physical premise. With bounded mean degree, the clock is a statistic of many short disconnected paths. Treating it as the travel time of a message between two prescribed sites would be incorrect.

## 1. A correction with no wiring probability as an input

Let $K$ be a closed, pointed convex cone of full dimension $d\ge2$. Use Lebesgue measure in any fixed linear coordinates. Write $a<b$ for $b-a\in\operatorname{int}K$ and $I(a,b)=\{z:a<z<b\}$. Let $W=I(o,e)$ with $o<e$. Draw a sequence of independent uniform sites in $W$ and independent uniform $[0,1]$ marks on their unordered pairs. On the first $n$ sites a comparable pair gets its forward edge when its mark is at most $p$. Write $H_{n,p}(a,b)$ for the largest number of vertices on a directed path inside the interval, zero for no sites. Only actual edges may join consecutive vertices. The maximum can always be found by the recursion one plus the maximum height at an incoming neighbor, with zero for the empty maximum.

Use a dual covector $l$ strictly positive on $K\setminus\{0\}$ and define
$$
 C(l)=\int_K e^{-l(z)}\,dz,\qquad
 U_K(x)=\frac{\mathrm e}{d}\min_{l(x)=1} C(l)^{1/d}\quad (x\in\operatorname{int}K).
$$
The minimum ranges over those positive covectors. Set $U_K$ to zero elsewhere. Here $\mathrm e$ in the coefficient is Euler's number. For $h>0$ define
$$
 D_n(h)=h\exp\!\left(-\frac{\log n}{d h}\right),\qquad D_n(0)=0 .
$$

**Theorem 1.** For every $p_n\to0$ with $n p_n$ bounded below by a positive constant, almost surely
$$
 \sup_{a,b\in\overline W}
 \left|
 \frac{D_n(H_{n,p_n}(a,b))}{(np_n/|W|)^{1/d}}
 -U_K(b-a)
 \right|\longrightarrow0.                                      \tag{1}
$$
The event can be chosen simultaneously for all such probability sequences in the specified coupling. In particular the ratio of corrected heights to the corrected height of the whole window needs only $n$, $d$ and the path counts. One must be able to select the sites in each queried interval. Reconstruction of the unobserved comparability relation from a sparse graph alone is not assumed possible.

On the Lorentz cone $L_d=\{(t,z):t\ge\|z\|\}$ let $\tau(t,z)=\sqrt{t^2-\|z\|^2}$ for future timelike displacements and zero otherwise. With $v_{d-1}$ the volume of the unit Euclidean ball,
$$
 U_{L_d}(x)=\frac{\mathrm e}{d}\big(\Gamma(d)v_{d-1}\big)^{1/d}\tau(x).   \tag{2}
$$
Indeed the axial minimizing covector at $(1,0)$ is the time coordinate by rotational invariance and uniqueness, and volume-preserving boosts and scaling give the general identity. Hence the inferred ratio is the Minkowski proper-time ratio. For $d=4$ the prefactor in unit affine intensity is $\mathrm e(8\pi)^{1/4}/4$. For the entire four-dimensional window, the corrected height divided by $(np_n)^{1/4}$ converges to $\mathrm e(3/4)^{1/4}$.

**Three regimes.** Write $t=(np_n/|W|)^{1/d}$, $L=\log(1/p_n)$ and $U=U_K(b-a)$ for a fixed strict interval. With $H=H_{n,p_n}(a,b)$, the more precise content is
$$
               d H\log(H/(Ut))=L+o(H).                         \tag{3}
$$
In the dense end of the sparse regime $t\gg\log n$, this means $H/t\to U$. When $t/\log n\to c\in(0,\infty)$, $H/\log n$ tends to the unique $h>cU$ solving $dh\log(h/(cU))=1$. At bounded $np_n$ bounded away from zero,
$$
 H\sim\frac{\log n}{d\log\log n}.
$$
Then $d$ itself can be estimated by rounding $\log n/(H\log H)$, eventually exactly. None of the three regimes needs the value of $p_n$ for normalized reconstruction. Section 6 also proves an exact condition for calibration when even the mean degree tends to zero. Identity (3) is stronger than a leading-order estimate of $H$ in the last regime. For two strict intervals of unequal $U$ at bounded $np_n$, the difference of heights divided by $\log n/(d(\log\log n)^2)$ tends to the log ratio of their $U$ values. This follows by applying the mean-value theorem to $\log D_n(h)$ between the two heights.

**Operational reading.** Give each lab one bit, the parity of the bits returned by its actual incoming neighbors. The least parallel batch count with worst-case error strictly below one half equals $H$ on every finite graph. Layering by path height achieves it. On every shorter adaptive classical schedule, at the first receiver called without a required return, an independent fair bit is still unknown when the input is committed. Have all labs store their input and fresh return. A joint verifier catches a wrong parity with probability at least one half. This argument allows arbitrary private memories and final joint verification. Alternatively the balanced splitter construction in the preceding mixer paper works on this very graph. It uses a binned budget reading with precision depending on $n$. The single-bit parity version has fixed readout size. Missing covers invalidate equality to the original order height, which is why a new limit is needed.

## 2. The shape in the formula

The slice of the closed dual by $l(x)=1$ is compact for $x$ interior. As $l$ approaches its boundary, $C(l)$ diverges. At a boundary covector there is a nonzero $z\in K$ with $l(z)=0$. Infinitely many disjoint equally spaced translates by multiples of $z$ of a small ball in the interior remain inside the cone and have the same positive integral. Apply Fatou's lemma. Inside the dual, exponential decay permits differentiation of all orders. Strict convexity gives a unique minimum. At that minimum the tilted density $e^{-l(y)}/C(l)$ on $K$ has mean $dx$ (the dimension $d$ times the vector $x$), since constrained differentiation makes the mean parallel to $x$ and scaling $C(sl)=s^{-d}C(l)$ gives expected $l$-value $d$.

Equivalently $U_K$ is the infimum of $(\mathrm e/d)l(x)C(l)^{1/d}$ over the open dual. It is positive, one-homogeneous and concave inside. It extends continuously by zero at boundary points $x_0$. To see this, use $d$ independent nonnegative covectors as rows of an invertible matrix $A$, with the first row supporting $K$ at $x_0$. Then $AK$ lies in the orthant, and choosing $l(y)=\sum_i(Ay)_i/(Ax)_i$ for $x$ interior gives
$$
 U_K(x)\le\mathrm e\bigg(\frac{\prod_i(Ax)_i}{|\det A|}\bigg)^{1/d}.
$$

## 3. Paths in an expanding interval

Use a Poisson process of intensity $1/p$ on $I(0,t x)$ and independent probability-$p$ edges. This equals the affine rescaling by $t$ of intensity $t^d/p$ on $I(0,x)$. Fix strict $x$ and write $l$ for the minimizing covector, $U=U_K(x)$. For a path with $k$ vertices let $z_i$ be successive increments starting at zero. No edge from zero is required. Put
$$
 J_k(t)=\int_{K^k}{\bf1}\{\textstyle\sum_i z_i<t x\}\prod_i dz_i,
 \qquad g(k)=dk\log(k/(Ut)).
$$
The expected number of $k$-paths is $p^{-1}J_k(t)$ since $k$ point factors and $k-1$ edge factors occur. This counting formula and its overlap version below follow by conditioning on the Poisson count and using its factorial moments. Integration with the weight $e^{-\theta l}$ at $\theta=dk/t$ gives
$$
 J_k(t)\le e^{\theta t} C(\theta l)^k=e^{-g(k)}.              \tag{4}
$$

We need a matching exponential lower estimate for paths that stay near their expected progress. For each fixed $\eta>0$ restrict to
$$
 \max_{1\le i\le k}\left|l(z_1+\cdots+z_i)/t-i/k\right|\le\eta.
$$
Denote the resulting integral by $J_k^*(t)$. Uniformly over all $t>0$,
$$
             \log J_k^*(t)=-g(k)+o(k)\qquad(k\to\infty).      \tag{5}
$$
Indeed, use independent increments with tilt $\theta'=dk/((1-\rho)t)$ for fixed $0<\rho<\min(\eta/3,1/4)$. The rescaled increments $\theta' z_i$ have a fixed law of mean $dx$. The law of large numbers, also uniformly over prefix sums divided by $k$, gives the tube restriction and the endpoint inequality with probability tending to one. The endpoint has $l$-value at least $(1-2\rho)t$ there except on an event of vanishing probability. Undoing the tilt gives the lower bound
$$
 (1-o(1))C(\theta'l)^k e^{\theta'(1-2\rho)t}.
$$
Take logarithms, divide the difference from (4) by $k$, and send $\rho$ down to zero. The estimates are uniform by scaling.

## 4. The crossover and the bounded-degree regime

Write $L=\log(1/p)$. Fix $c,B>0$ and consider $c\le t\le B L$ as $p\downarrow0$. We show for every fixed $\epsilon>0$ that, except with probability $O(\exp(-c_1 L/\log L))$,
$$
   U e^{-\epsilon/d}\le (H/t)e^{-L/(dH)}\le U e^{\epsilon/d},       \tag{6}
$$
where $c_1>0$ can depend on the fixed parameters. For either sign let $k_\pm$ be the largest real solution of $g(k)=L\pm(\epsilon/2)k$. Both roots tend to infinity uniformly, lie between constants times $L/\log L$ and $L$, and correspond to the unique positive solution for $k e^{-L/(dk)}=Ut e^{\pm\epsilon/(2d)}$. The bounds follow by testing these two orders of magnitude in the latter equation. Equation (4) with $k=\lceil k_+\rceil$ gives the upper tail. For the lower tail take $k=\lfloor k_-\rfloor$, so $g(k)\le L-(\epsilon/2)k$.

Count restricted paths by $Z$, using the tube of (5) with $\eta$ to be fixed. The no-shared-vertex term in $\mathbb E Z^2$ equals $(\mathbb E Z)^2$. Two paths sharing $m\ge1$ vertices must meet them in the same order. Group these meetings into $r$ maximal consecutive runs in both paths, a singleton counting as a run. Exactly $m-r$ links are shared. For fixed $r$ the number of ways of specifying positions is at most $k^{3r}$ by giving the two start indices and the length of each run.

Fix the first path. Integrating over the other $k-m$ vertices costs the point and link factor $p^{-(k-m)}p^{k-1-(m-r)}=p^{r-1}$. In the second path, tilt only increments ending at new vertices. Each string of new vertices is integrated from its preceding known point, or from zero. Dropping endpoint restrictions **after** inserting the exponential bound gives a volume at most
$$
 C(\theta l)^{k-m}e^{\theta(t-S)},\qquad \theta=dk/t,
$$
where $S$ is the sum of $l$-lengths of the shared links. Those links telescope on each common run, so by the first path's tube
$$
                   S/t\ge (m-r)/k-2r\eta .
$$
The estimate remains valid when no new vertex occurs. Dividing the contribution by $(\mathbb E Z)^2$, including the first path integral, now gives the following bound for each pattern:
$$
 \frac{p^r C(\theta l)^{k-m} e^{\theta(t-S)}}{J_k^*(t)}
 \le \exp\left(-rL+\frac mk g(k)+dr+2dr\eta k+o(k)\right).       \tag{7}
$$
The $o(k)$ is independent of the pattern. Since $L\ge c_2 k$ with fixed $c_2>0$, we have $(m/k)g(k)\le L-\min(c_2,\epsilon/2)k$ even if $g(k)<0$. Choose $\eta$ sufficiently small depending on $c_2,\epsilon,d$. Then (7) times $k^{3r}$ is bounded by $e^{-c_3rk}$ for all large $k$ with a fixed $c_3>0$. Summing over $r$ gives $\operatorname{Var} Z/(\mathbb E Z)^2=O(e^{-c_3 k})$. This proves existence with the claimed error bound. Rounding the roots changes $\log(k e^{-L/(dk)})$ by $O(1/k+L/k^2)=o(1)$, proving (6).

## 5. The regime above the crossover

For every $\epsilon>0$ there exist $B,p_0>0$ and positive constants $c_4,C_4$ such that, for $p<p_0$ and $t\ge B\log(1/p)$, the path count obeys (6) with failure probability at most $C_4 e^{-c_4 t}$. By (4), the probability of a path with $k\ge (U+\delta)t$ vertices is exponentially small in $t$ for fixed $\delta>0$ and sufficiently large $B$. We give the lower bound even for paths required to start from a specified vertex at zero, counting only their Poisson vertices.

**Local branching experiment.** Consider one fixed block $I(0,T x)$ and an earlier root allowed to send to every site in the block. The limit as $p\downarrow0$ of exploration from this root is a tree. Each parent independently generates a Poisson process of unit intensity inside the part of the block strictly above it. The first generation uses the entire block.

Here are details establishing this limit. Reveal parents in breadth-first order, first stopping after a fixed $M$ explored or discovered vertices. Among the unseen sites the remaining Poisson intensity at $z$ is $p^{-1}(1-p)^{j(z)}$ where $j(z)\le M$ counts examined eligible parents. This follows inductively by independent Poisson splitting into successes and failures for each parent. The new children therefore have intensity $(1-p)^{j(z)}$ on the eligible region. They may be coupled to unit intensity there with mismatch probability at most $Mp|I(0,Tx)|$. Extra edges to already discovered vertices have total probability at most $M^2p$ up to the stopping rule. The expected number of reachable vertices in either model is bounded by $\sum_{k\ge1}J_k(T)<\infty$, by counting rooted paths. Truncation errors therefore tend to zero as $M\to\infty$ after $p\downarrow0$.

For any $v<U$, a sufficiently large but fixed block has a path from its root of at least $vT$ vertices with probability arbitrarily close to one in the tree. To see this choose $v<w<U$. By (5) choose an integer $b$ so that $J_b(b/w)>1$. In each successive block of width $b/w$ along $x$, retain all $b$th generation descendants of every retained parent, using only new vertices in that block. This is a Galton–Watson process with independent offspring of mean $J_b(b/w)>1$ since the parents lie earlier than the entire new block. Its survival probability is positive, as the generating function has slope greater than one at one and a fixed point below one. In an initial block of large fixed width take all direct children of the root. Their number is Poisson with mean the block volume, and independent surviving families amplify the probability to any desired level. Take sufficiently many subsequent blocks to absorb the initial cost. The local convergence just proved transfers this high success probability to all sufficiently small $p$.

**Concatenation.** Prearrange successive disjoint translated blocks of width $T$. Start each from the endpoint of the last successful segment, keeping that endpoint unchanged on failure. Probe only edges into and within the new block. Conditional on the past the success probability is the same as before, since every possible current root precedes the entire block. Ordinary binomial concentration gives $H\ge(U-\delta)t$ except with probability exponentially small in $t$, after choosing $v$ sufficiently close to $U$ and the failure tolerance sufficiently small. This lower bound holds for all sufficiently large $t$ and sufficiently small $p$ without any relation between them. Choosing $B$ large handles $L/(dH)$ in (6).

**A specified last vertex.** One can additionally require a path from zero to the predetermined terminal vertex $t x$ with independent probability-$p$ links incident to both ends. For any $\delta>0$, taking $B$ sufficiently large, a path with at least $(U-\delta)t$ internal vertices exists with failure probability $O(e^{-c_5t})$ for $t\ge B L$. Reserve a small fixed fraction of the width for the terminal connection, using the preceding construction in the rest with smaller tolerance. Within the reserve use successive fixed width blocks of volume $V$. Given $m$ reached vertices of the last selected block, the number reached in the next by one more edge is Poisson of mean
$$
         (V/p)(1-(1-p)^m)\ge (1-e^{-1})V\min(m,1/p).
$$
Start with $m=1$ at the endpoint of the existing path. Keep at most $M=\lceil1/p\rceil$ selected vertices. For $V$ sufficiently large the conditional probability of reaching at least $\min(2m,M)$ new vertices exceeds $3/4$ uniformly by a Poisson tail bound. On a failed block keep the old frontier. In the first half of the reserve, at least $\lceil\log_2 M\rceil$ successes occur with exponentially high probability for $B$ large enough. In each remaining block, use the same frontier of size $M$ to find $M$ new candidates. On success their independent trials to the fixed terminal succeed with probability at least $1-e^{-1}$. The remaining failure probability is exponentially small. This separate claim uses the reserve. At $np_n=O(1)$ the expected number of paths linking two specified endpoints is at most $p_n(1+\sum_{k\ge1}J_k(t))=O(p_n)$.

## 6. Almost sure convergence and uniformity

Take a Poisson process in space with independent arrival times, so at parameter $s$ its intensity is $s$. Give each pair its independent uniform mark once. For fixed strict endpoints with displacement $x$, take $t=(sp)^{1/d}$. Fix $q>1$ and consider $s=q^i$, $p=q^{-j}$, $j$ a positive integer. Require $sp\ge c^d$ for a fixed $c>0$. For each fixed accuracy, Sections 4 and 5 cover all sufficiently large $j$ with at most $O(i)$ choices in row $i$. In Section 4, $t\le B L$ implies $L\ge(\log s)/2$ for all sufficiently large $i$ since $\log s=L+d\log t$. In Section 5, $t\ge B L$ implies $t$ is at least a positive constant times $\log s$ by the same identity. The per-row union bounds are therefore summable. The first Borel–Cantelli lemma and a countable sequence of accuracies prove (6) with error tending to zero along **all** grid sequences with $j\to\infty$, $i\to\infty$ and $sp\ge c^d$.

On this event $H\to\infty$ and $H\ge c_6 t$ for $c_6>0$ along any such sequence, using (6). Consequently $|\log(sp)|/H\to0$, whether $t$ stays bounded or tends to infinity. In (6) we can replace $L$ by $\log s$ without changing the limit. For arbitrary $s,p$ bracket by neighboring grid values in both coordinates. The height is nondecreasing under either increase. The correcting function $D_s(h)$ increases in $h$ for $s\ge1$. Replacing $s$ inside $D_s$ by either neighboring scale costs a factor between $q^{-1/d}$ and $q^{1/d}$ for $h\ge1$, and the external scale $t$ changes by at most a factor $q^{2/d}$. Lower grid neighbors may use $c/q^{2/d}$ in place of $c$. Take countably many $q\downarrow1$ and $c\downarrow0$. This proves the assertion at fixed endpoints simultaneously for all the specified sequences.

Couple the process in a larger bounded region containing all intervals under consideration, first taking an intersection over rational endpoint pairs. For each small $\eta>0$, every endpoint $a$ in a given compact set is bracketed by $a^-<a<a^+$ from a finite rational set, at distance at most $\eta$. This follows by moving slightly along an interior direction in each sign, approximating rationally and using compactness. Hence the height for $I(a,b)$ is bracketed between those for $I(a^+,b^-)$ and $I(a^-,b^+)$. These inclusions preserve every existing edge. Continuity of $U_K$ including its zero extension gives uniform convergence in absolute error. For endpoints in $\overline W$ the original intervals are contained in $W$, so the larger process can now be restricted to $W$. Stopping at its $n$th arrival there gives the independent uniform prefix, with $s_n\sim n/|W|$ almost surely. For $H\to\infty$ the difference between $\log n$ and $\log s_n$ is immaterial. Uniformly one can also split off bounded heights, whose corrected values tend to zero since $t$ is bounded below. This proves (1), and reverting from $\log n$ to $L$ at any fixed strict interval gives (3).

The stated exponentially small bounds for prescribed endpoints above the crossover also apply directly to fixed sample sizes. Sandwich the binomial sample between two Poisson processes of intensities $(1\pm\eta)n/|W|$ with their common sequence of independent uniform sites, for small fixed $\eta>0$. The bracketing failure probability is exponentially small in $n$. The resulting change in $t$ is a fixed factor arbitrarily close to one. For endpoints among the sample itself condition on the two positions and use $n-2$ independent remaining sites. In the Lorentz case the error bounds for displacements ranging over a compact subset of the timelike interior are uniform by boosts and scaling. In particular when $t/\log n\to\infty$ a union bound over all $n^2$ sample endpoint choices there still succeeds with probability tending to one.

### How few channels are enough?

**Sharp extension.** Let $p_n>0$ tend to zero. For reconstruction by an interval-independent scalar function of each interval's path height, an exact condition for consistency over all fixed subintervals is
$$
            w_n=\max(0,\log(1/(np_n)))=o(\sqrt{\log n}).          \tag{7a}
$$
Under (7a), both (1) and (3) remain true with the same formula $D_n$. If (7a) fails, no sequence of scalar calibrations can consistently recover all ratios even in probability. A calibration may depend on the entire observed experiment, $n$ and $p_n$, provided it uses the same map from integer height to a number for every interval. The impossibility statement concerns information retained by height. A richer statistic such as the full graph inside each interval can contain more information.

**Proof of sufficiency.** Only $sp<1$ needs another estimate in the Poisson grid proof. Put $w=\log(1/(sp))=-d\log t$ and restrict the extra grid band to $0<w\le 2\sqrt{\log s}$. Its size is $O(\sqrt i)$ per row, and $L=\log s+w\sim\log s$. The root equations in Section 4 now read
$$
       k_\pm\left(w+d\log(k_\pm/U)\mp\epsilon/2\right)=L.
$$
The roots lie between a fixed positive multiple of $\sqrt L$ and a fixed multiple of $L$, by substitution. If $w=o(\sqrt L)$ then $k_\pm/\sqrt L\to\infty$, by testing any fixed multiple of $\sqrt L$. The bounds (4) and (7) still apply to $\lceil k_+\rceil$ and $\lfloor k_-\rfloor$, since (5) was uniform in $t$ and the proof before rounding required only $k\to\infty$ and $L\ge c_2 k$. The integer bounds on $H$ therefore fail with probability at most $O(\exp(-c_7\sqrt L))$ across this band at each grid point. This is summable after the grid union bound. On sequences satisfying (7a), rounding costs $O(1/k+L/k^2)=o(1)$ and $w/H\to0$. Consequently the grid conclusion with $D_s$ follows there. Neighboring grid choices change $w$ by $O(1)$ and retain these properties. The same interpolation, uniform endpoint bracketing and Poisson stopping apply because $\log s_n-\log n=O(1)$ almost surely. Bounded heights have $D_n(H)/t\to0$ even here, by the exponential in $D_n$ and $1/t=\exp(o(\sqrt{\log n}))$.

**Proof of necessity.** Pass to a subsequence on which $w_n\ge a\sqrt{\log n}$ for some $a>0$. Write $w=w_n$ and $L=\log n+w$. Compare the full window and the nested half window with the same lower endpoint and half the displacement. Use a Poisson intensity $2n/|W|$ for an upper bound on the former and $n/(2|W|)$ for a lower bound on the latter, with the fixed sample sandwiched as above. In both cases $Ut=A e^{-w/d}$ with two different positive constants $A$ independent of $n$. For the upper and lower estimates respectively take the positive roots
$$
        k\big(w+d\log k+b\big)=L,
$$
where $b=-d\log A-1$ for the upper and $b=-d\log A+1$ for the lower. Both roots are $O(1+\log n/w)=O(\sqrt{\log n})$ since the bracket is at least $w/2$ for $k\ge1$ eventually. They differ by $O(1)$ because implicit differentiation gives $|dk/db|=k^2/(L+dk)$, bounded uniformly for $b$ between these two constants.

After passing to a further subsequence both roots are bounded or both diverge. If bounded, choose an integer larger than the upper root by at least one, uniformly over the subsequence. The first moment upper bound (4) gives probability tending to zero of exceeding it since the exponent decreases by at least $w/2$ in that extra step above one. If diverging, use (4) at the rounded-up upper root and (7) at the rounded-down lower root as before, obtaining both bounds with probability tending to one. In either case the full and half heights differ by at most a fixed integer $M$ with probability tending to one. All intermediate nested windows have heights between these two by inclusion. Choose $M+2$ fixed nested windows on this segment with distinct target ratios in $[1/2,1]$. With high probability at least two of them must receive the same reading. Convergence in probability at all these finitely many windows is impossible. This proves necessity.

## 7. A sharp selection principle and the dilute version of minimum waiting

For a strict $x$ let $V_K(x)=|I(0,x)|$. Use an interval of its own as the sampling window. The limiting corrected schedule height divided by $(np)^{1/d}$ is
$$
                   A_K(x)=U_K(x)/V_K(x)^{1/d}.
$$

**Theorem 2.** Among all proper cones in dimension $d$, every single interval satisfies
$$
 A_K(x)\ge a_d=\frac{\mathrm e}{d}\big(2^{d-1}d!\big)^{1/d}.      \tag{8}
$$
Equality holds exactly when the minimizing section $K\cap\{l=1\}$ is centrally symmetric about $x$. Equality for every interval holds exactly for linear images of the Lorentz cone. Consequently among homogeneous cones, every non-Lorentz cone has a strictly larger limiting coefficient. This is an asymptotic sparse version of the proposed Stone comparison. The full graph case at $p=1$ and the general finite-sample stochastic inequality are different questions.

**Proof.** For any admissible $l(x)=1$, put $B=K\cap\{l=1\}-x$ with its transverse Lebesgue measure chosen so that integration uses $dl$ times this measure. The section of the interval at level $s\in(0,1)$ is the intersection of $sB$ and $-(1-s)B$ up to translation and null boundaries. Thus
$$
 V_K(x)\le |B|\int_0^1\min(s,1-s)^{d-1}ds
       =2^{1-d}|B|/d=2^{1-d}C(l)/d!.
$$
Equality requires $B=-B$ by continuity at $s=1/2$ and the fact that a convex body is determined by its interior. Conversely this symmetry gives equality at every $s$ since $0\in B$. Minimize over $l$ to get (8).

If equality holds for every interval then every transverse section is centrally symmetric about its centroid. Indeed, given $l$, choose $x$ to be that centroid. Under the normalized exponential tilt a random point $Y$ has the representation $Y=RZ$ where $R$ is gamma with shape $d$ and rate one, and $Z$ is independent uniform on the section. Hence the constrained derivative of $C$ vanishes at $l$ and this $l$ is minimizing for that $x$.

To see why these symmetries suffice, set $Q(l)=C(l)^{-2/d}$ on the open dual. For every covector $u$ with $u(x)=0$, the variable $u(Y)$ is symmetric about zero. Thus the first and third directional derivatives of $C$ vanish there, and so does the third directional derivative of $Q$. By polarization the third differential vanishes on triples tangent to that hyperplane. By two-homogeneity of $Q$ it also vanishes whenever one argument is $l$. These spaces span the dual, so the entire third differential is zero everywhere. Hence $Q$ is a single quadratic form. Its Hessian is strictly negative on $u(x)=0$ by strict positivity of the second directional derivative of $C$, and positive in the radial direction. The open dual is therefore a component of $Q>0$, since it has zero boundary values by divergence of $C$. It is linearly a Lorentz cone, and dualizing gives the claimed result. Conversely the Lorentz cone has equality for axial endpoints by symmetry and for all endpoints by homogeneity. For any homogeneous cone $A_K(x)$ is constant because an automorphism of determinant modulus $D$ multiplies $C$ under the dual change of variables and $V_K$ by the same factor $D$. This completes the proof.

**A strict comparison of uncorrected schedules.** Compare any fixed non-Lorentz homogeneous cone with the Lorentz cone at the same $d,n,p_n$, each sampled in one full interval. Under any coupling of the two random schedules the probability that the Lorentz schedule uses strictly fewer rounds tends to one. Indeed the corrected heights have distinct ordered limits after division by $(np_n)^{1/d}$ and $D_n$ is increasing. In particular the supremum over all integer deadlines of the positive part of the Lorentz tail minus the competing tail tends to zero. At $p_n=1/n$, the raw gap $H_K-H_L$ divided by $\log n/(d(\log\log n)^2)$ converges in probability to $\log(A_K/a_d)>0$. This follows from the same mean-value estimate as in Section 1, now applied after the respective full-window normalizations. For a coordinatewise order $A_K=\mathrm e$, by minimizing $C(l)=\prod_i l_i^{-1}$ with $\sum_i l_i x_i=1$.

The equality distinction matters. A cone over a square has a centrally symmetric section and attains the minimum for that one centered window. It fails for some other windows. Taking the worst window therefore removes this ambiguity without a homogeneity assumption.

## 8. Fixed edge probabilities

For completeness the proper-time law also holds at each fixed $0<p\le1$ on Lorentz cones, with a generally different speed. At vanishing $p$ the leading coefficient in (2) becomes explicit.

Use unit Poisson intensity in $I(0,T x)$ for fixed strict $x$. Let $G(T)$ be the expected maximum path length in vertices, and $G_0(T)$ the expected number of internal vertices when also requiring a link from an added initial root. Successive disjoint intervals concatenate for rooted paths by keeping the first endpoint as the second root, as in Section 5. Thus $G_0$ is superadditive. Also $0\le G(T)-G_0(T)\le1/p$, by exposing the root's independent links to a chosen longest path until the first hit. The path count bound (4), now with $t=p^{1/d}T$, gives linear growth at infinity, and $G_0(T)$ is positive for $T>0$. Dividing into equal blocks and using monotonicity gives
$$
             c_p(x)=\lim_{T\to\infty}G(T)/T
                   =\sup_{T>0}G_0(T)/T>0 .
$$
On the Lorentz cone $c_p(x)=c_p(1,0)\tau(x)$ by invariance. Also $c_p(x)/p^{1/d}\to U_K(x)$ as $p\downarrow0$, by (4) and the rooted block lower bound in Section 5, first sending $T$ to infinity for a fixed sufficiently small $p$.

**Concentration.** A deletion might destroy a path instead of merely shortening it by one vertex. The following bypass estimate controls this difficulty. For any finite realization with $m$ sites let $H_{-i}$ be the height after removing site $i$ and its incident edges. Conditional on the positions, except with probability $O_p((m+2)^{-5})$, every pair with at least $k=\lceil C_p\log(m+2)\rceil$ intermediate sites has at least two intermediate sites supporting two-edge routes. For each fixed pair the first $k$ candidates succeed independently with probability $p^2$, so a binomial bound and a union bound suffice for large $C_p$. On this event each deletion loses at most $k+2$ vertices from a chosen longest path. Within $k+1$ positions of an end one can discard that end. Otherwise take vertices $k+1$ positions apart spanning the deleted vertex and use a surviving bypass between them. Deleting a vertex outside that path loses nothing. On the exceptional event use the trivial bound $m$.

For a Poisson count of mean $\mu$ this gives
$$
 \operatorname{Var}H\le\mathbb E\sum_i(H-H_{-i})^2
       =O_p\big(1+\log^2(\mu+2)\,\mathbb E H\big).
$$
For the first inequality approximate by $N$ independent slots, each occupied with probability $\mu/N$ and carrying a uniform position and independent marks for potential edges to earlier slots. The height after deleting a slot does not use that slot's data. Tensorization of variance by independent slots gives the displayed bound, counting an empty deletion as zero. Pass to the Poisson limit by conditioning on the count and using bounded fourth moments. For the second inequality split at $m=2\mu+2$, using the Poisson tail on larger values and the conditional exceptional probability above.

After rescaling, the variance estimate gives summable relative deviation probabilities along each geometric progression of intensities for a fixed interval. Chebyshev's inequality, monotonicity and countably many progressions with ratios tending to one give almost sure convergence. On a Lorentz cone the bracketing and stopping argument of Section 6 applies unchanged using continuity of $c_p(x)$. Thus even at fixed $p$ all height ratios converge uniformly in absolute error to the ordinary proper-time ratios.

**Bounds.** For each $p$, $p^{1/d} c_1(x)\le c_p(x)<p^{1/d}U_K(x)$. For the lower bound scan sites in a topological order. A site is marked good if it receives a direct edge from a selected highest predecessor in the path-height recursion among all comparable earlier sites, or by a fresh probability-$p$ coin when none exists. Conditional on the previous scan, the probability is exactly $p$ since incoming edges at this site have not yet been examined. Thus good sites form a Poisson thinning. At a good site the path height in the original random graph is at least the full-order height on good sites by induction.

For the strict upper bound any globally longest path has no two-edge insertion between successive vertices. For a path counted by the Poisson factorial moment formula, the remaining process is still a unit Poisson process, as follows also by conditioning on the total number and summing over unused sites. The successive gaps are disjoint. The probability of no insertion conditional on the path is therefore
$$
           \prod_{i=2}^k\exp(-p^2 V_K(z_i)).
$$
Tilt with $\theta=\mathrm e(p C(l))^{1/d}$, so $p C(\theta l)=\exp(-d)$. Put $s_p=\mathbb E\exp(-p^2V_K(Y))<1$ for $Y$ drawn from the normalized tilt at $\theta l$. At unit intensity the expected number of insertion-free $k$-paths is at most $p^{-1}\exp(\theta T-dk)s_p^{k-1}$. The same bound applies to the tail of the height, since a prefix of a longest path is also insertion-free. Summing the resulting geometric tail gives $c_p(x)\le\theta/(d-\log s_p)<p^{1/d}U_K(x)$. In particular for sufficiently small fixed $p$, $c_p(x)<c_1(x)$. Strict monotonicity for every pair of positive probabilities is not asserted.

## 9. Scope and sources

**A finite-size warning.** In the supplied seeded check with $d=4$, $p=1/n$ and $n=100{,}000$, 24 samples gave mean full height 3.08 and mean half height 2.00. The mean raw ratio was 0.653 and the corrected one 0.399, against an asymptotic target of 0.5. This substantial finite bias illustrates the slow approach. The script also verifies eight exact first and second path-moment calculations on tiny two- and three-dimensional product orders by exhaustive enumeration. It does not validate the asymptotic proof.

The one-dimensional ordered random graph is the Barak–Erdős model. The sparse crossover and branching random walk strategy have important one-dimensional antecedents. The proposed extension here concerns continuous cone orders, the correction by depth, the uniform limit and the geometric selection argument. An independent priority check and proof review remain appropriate. This argument does not cover independent thinning of only the Hasse diagram. It requires independent stochastic opportunities on noncover pairs as well.

- C. M. Newman, *Chain lengths in certain random directed graphs*, Random Structures and Algorithms 3 (1992), 243–253. See the account of its sparse results in [Last passage percolation and limit theorems in Barak–Erdős graphs](https://www.normalesup.org/~ramassamy/publications/last_passage_percolation.pdf), Sections 5.4 and 5.6.
- B. Mallein and S. Ramassamy, [Barak–Erdős graphs and the infinite-bin model](https://arxiv.org/abs/1610.04043).
- B. Bollobás and G. Brightwell, [Box-spaces and random partial orders](https://doi.org/10.1090/S0002-9947-1991-0986685-9), for the earlier longest-chain setting. The Laplace integral of a cone is the classical characteristic function of the cone in dual variables. All identities needed here have been derived above.

## 10. A different transition for actual communication

The raw longest path anywhere in a region, and the longest path linking two designated sites, behave differently. Work in the rescaled experiment of Section 3 and include specified endpoints $0,t x$ with their own independent edge marks. Let $H^{\rm link}$ count internal vertices of the longest path between them and assign zero when no connection exists. Write $t/L\to c\in(0,\infty)$ with $L=\log(1/p)\to\infty$.

**Theorem 3.** The connection probability tends to zero for $c<C(l)^{-1/d}$ and to one for $c>C(l)^{-1/d}$. Above the transition,
$$
 \frac{H^{\rm link}}{t}\longrightarrow v_+\quad\text{in probability},
 \qquad d v_+\log(U/v_+)=1/c,\quad U/\mathrm e<v_+<U.          \tag{9}
$$
The equality case at the transition is not addressed. For a full four-dimensional Lorentz window of $n$ uniform internal sites with $np_n/(\log n)^4\to a\in(0,\infty)$, this puts the transition at $a=1/192$. In fact $L\sim\log n$ and $C(l)/V_{L_4}(x)=192$. The constant refers to these particular endpoints, independent opportunities for every strict pair and the stated normalization.

**Proof.** The expected count of linking paths with $k$ internal vertices is $p J_k(t)$, including $J_0=1$. By (4) its logarithm is bounded by $-L+t f(k/t)$, with $f(v)=dv\log(U/v)$ and $f(0)=0$. The maximum of $f$ is $dU/\mathrm e=C(l)^{1/d}$, attained at $U/\mathrm e$. For $k\ge 2Ut$ use $f(k/t)t\le-dk\log 2$ to bound the infinite tail. Summation proves the subcritical statement and the upper bound in (9).

For the lower bound take any $v\in(U/\mathrm e,v_+)$, so $f(v)>1/c$. Reserve a small fixed fraction $\rho$ of the width near each endpoint, leaving a central block of width $T=(1-2\rho)t$. With $k=\lfloor vt\rfloor$ write $g_T(k)=dk\log(k/(UT))$. Choose $\rho$ small enough that
$$
                        -g_T(k)>L+c_8 t
$$
for a fixed $c_8>0$ and all large $t$. In the initial reserve grow a frontier of $M=\lceil\exp(\gamma t)\rceil$ reachable sites using the successive doubling construction of Section 5, stopping at $M$. Choose $\gamma>0$ so small that $M<1/p$ eventually and $\lceil\log_2 M\rceil$ is less than half the number of available fixed-width blocks. The construction succeeds except with probability exponentially small in $t$. Grow the same size frontier backwards from the terminal in the other reserve. Reveal no bonds from either frontier into the central experiment. By interval placement, every point of the first frontier precedes all central points, which precede the second frontier.

Conditional on the frontiers, count paths with one vertex in each frontier and $k$ central vertices satisfying the tube constraint of (5) in the central interval. Their expected number is $M^2 p J_k^*(T)$. For the second moment use the same overlap parameters $m,r$ for the two lists of internal vertices. Let $b\in\{0,1,2\}$ be the number of shared links incident to a frontier. Sharing such a link requires the same endpoint label, reducing the proportion of choices by at least a factor $M^{-b}$ relative to unrestricted endpoints. For no shared internal vertices the normalized contribution is one. For shared internal vertices the weight ratio from the Poisson factors and shared links is $p^{r-b}$, since the number of shared edges is $m-r+b$. The analogue of (7) therefore bounds the normalized contribution of each such pattern and frontier-link specification by
$$
 \exp\left(-(r-b)L-b\log M+\frac{m}{k}g_T(k)+dr+2dr\eta k+o(k)\right).
$$
For $r\ge b$ and $r\ge1$, the first two negative terms together are at most $-r\min(L,\log M)$, and $g_T(k)<0$. Choose $\eta>0$ small enough. Summing the at most $4k^{3r}$ patterns per $r$ gives exponentially small contribution since $k,L,\log M$ have order $t$. If $r<b$ the paths share both frontier links and their single common run must span the entire central path. They are identical and contribute the reciprocal of the mean, again exponentially small by (5). Thus a linking path exists with high probability. Sending $v$ up to $v_+$ proves the result. Poisson bracketing by $1\pm\eta$ intensity factors and then sending $\eta$ down to zero gives the same limits at a fixed sample size away from the transition.
