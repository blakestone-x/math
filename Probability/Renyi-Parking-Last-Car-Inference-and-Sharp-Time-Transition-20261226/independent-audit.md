# Independent proof audit of the critical conditional law

**26 December 2026.** This is a mathematical argument in the continuum model. It is independent of the simulations, and has no claim to formal verification or a separate priority determination. The delicate point is that a bound by the expected number of misidentified cars gives the right scale but loses part of the constant. The argument below treats the two sides of that loss separately.

## Statement and conventions

Unit rods park in $[0,L]$ at candidate left endpoints from a Poisson process of intensity $dx\,ds$ on $[0,L-1]\times[0,\infty)$. Earlier accepted rods exclude endpoints at distance less than one. Write $X$ for the ordered jammed positions, $g_i$ for the free lengths between successive rods (including end gaps $g_0,g_n$), and $w_i=g_{i-1}+g_i$. All these gaps lie in $(0,1)$ almost surely for large $L$. There are at most $L$ rods. Waiting for the first point in each positive-measure feasible set gives the jam after finitely many acceptances, and exact ties and exact fits have probability zero.

Condition on $X$. Retain an arrival time if it exceeds $t$, otherwise write $\partial$, retaining its coordinate. Denote the conditional joint law by $P$, and perform the same censoring on independent exponentials of rates $w_i$ to obtain $Q$. Set $D_L(t)=\|P-Q\|_{\rm TV}$, with total variation in $[0,1]$. Let $c=e^{-2\gamma}$ and suppose $t\to\infty$ with

$$
L(\log t)^2/t^2\longrightarrow \rho\in(0,\infty).
$$

Then, for a Poisson process $\Pi$ on $(0,\infty)$ of intensity $(c\rho/4)z\,dz$,

$$
D_L(t)\ \xrightarrow{d}\ 1-\prod_{z\in\Pi}(1-e^{-z}),
\qquad
\mathbb E D_L(t)\longrightarrow 1-e^{-c\rho/4}.
$$

The product is well defined since the sum of the $e^{-z}$ has finite expectation. If $t=A\sqrt L\log L$, then $\rho=1/(4A^2)$. Further censoring contracts TV for every fixed layout. Taking $A\to\infty$ and $A\downarrow0$ in these comparisons gives convergence in probability to zero above this scale and to one below, including bounded smaller cutoffs. This also yields necessity of the respective scale conditions by subsequences.

## 1. The path densities

Given all final positions, the uncensored times $s_i$ have density proportional to

$$
\exp\left(-\sum_i w_i s_i-\sum_{i=1}^{n-1}(1-g_i)\min(s_i,s_{i+1})\right). \tag{1}
$$

Indeed, insert the prescribed attempts by the Poisson factorial moment formula. Every other candidate location is blocked by one or two adjacent prescribed rods. The single-blocker length is $w_i$, including wall truncations, and the shared length is $1-g_i$. No attempt may precede the first prescribed blocker there. This void condition suffices too, by chronological induction up to the last prescribed time. Ordering the rods in space counts the layout once.

A related density concerns a prescribed **run** of adjacent rods, leaving all outside positions free. Let $\Psi(d,s)$ be the probability of no accepted rod in the first unit of an endpoint domain of length $d$ up to $s$, shortened to the whole domain for $d<1$. Allow $d=\infty$ and write $\Phi(s)=\Psi(\infty,s)$. For a run of at least two with all internal gaps below one, use only its internal edges in (1), giving the endpoint rods only their single incident gap as width. Multiply by $\Psi(d_-,s_- )\Psi(d_+,s_+)$, where $d_-,d_+$ are the remaining lengths of endpoint domain to either side, and $s_-,s_+$ are the two endpoint times. This is the exact joint intensity in ordered positions and times. All interior competitors are impossible as successes if the prescribed rods succeed. Before the left endpoint arrives, the left exterior must have no accepted blocker of that endpoint. The right event is independent. Exterior successes satisfying these conditions cannot block interior attempts, since they are at least one unit outside the prescribed run. Conversely the two exterior conditions and the interior void condition suffice by the same induction. The formula permits arbitrarily many rejected attempts.

The infinite process and restrictions to large windows can be coupled using disjoint tiles of length four in the endpoint domain. With probability $1/4$ the first point of a tile lies in its central unit. This point is certainly accepted. No earlier attempt is within one of it, and after it arrives all attempts within one are excluded. Before its arrival there were no attempts in this entire separating interval. Thus the evolution between two such rods agrees for any extensions of the window. The absence of any separating tile in a strip of length $B$ has probability at most $C e^{-c_1B}$ for some $c_1>0$.

For the half-line, the probability of no success in the first $1+x$ units by $s$ is $e^{-xs}\Phi(s)$ for $x\ge0$. Indeed there can be no attempt in the first $x$, and the shifted half-line must have no success in its first unit. Integrating the hazard of a first success in the first unit gives

$$
\Phi'(s)=-\Phi(s)\int_0^1 e^{-xs}\,dx,
\qquad
\Phi(s)=\exp\left(-\int_0^s(1-e^{-u})\frac{du}{u}\right).
$$

Consequently $(s\Phi(s))'=e^{-s}\Phi(s)$ and $\int_0^\infty e^{-s}\Phi(s)\,ds=e^{-\gamma}$ by the classical exponential integral identity $\int_0^s(1-e^{-u})du/u=\log s+\gamma+\int_s^\infty e^{-u}du/u$.

Uniformly for $d\ge1$, $\Psi(d,s)\le C/(1+s)$. Either the first unit has had no attempts, or a successful blocker at $1+b$ for $0\le b\le1$ precedes the first such attempt. If that blocker arrives at $r$, the first unit has had no attempts before $r$ and the interval of length $b$ adjoining the origin has none by $s$. Hence an upper bound is

$$
e^{-s}+\int_0^s e^{-r}\int_0^1e^{-b(s-r)}\,db\,dr\le C/(1+s)
$$

by splitting the integral at $s/2$. For $d<1$ the exact value is $e^{-ds}$.

## 2. Comparing the censored laws

Call a time a peak if it exceeds both adjacent times, using zero for a missing neighbor. Given all other times, its density relative to a rate-$w_i$ exponential is decreasing by (1), so its tail is at most $q_i=e^{-tw_i}$. Conditional on being a peak its time is the maximum adjacent time plus a fresh rate-$w_i$ exponential. For coordinate $i$, conditional on all other actual times, the common mass of the two censored laws is therefore at least

$$
1-q_i + q_i\Pr(i\text{ is a peak}\mid X, s_{-i})
$$

when all neighbors are at most $t$. Indeed the conditional tail density is proportional to the surrogate tail density beyond $t$, and a peak then survives the cutoff with probability at least $q_i$. Here $s_{-i}$ denotes the times except at $i$. If a neighbor exceeds $t$, the cemetery mass alone still contributes $1-q_i$ and a peak at $i$ would give two adjacent late rods. Thus on any set $B$ of indices chosen by layout, the expected cost in TV of replacing those coordinates independently by their surrogate laws is bounded by

$$
\mathbb E\sum_{i\in B}q_i\mathbf 1_{\{i\text{ not a peak}\}}+
2\mathbb E\#\{\text{adjacent pairs both late}\}. \tag{2}
$$

To justify addition of the costs, replace one coordinate at a time, leaving the marginal on the remaining unreplaced coordinates unchanged. Conditional laws given less information are mixtures, and TV is convex. If two adjacent rods are both late, at time $t$ their positions are feasible and in the same free interval, so every position between them was feasible throughout $[0,t]$. In particular some full half-unit grid cell had no attempt. A union bound and the capacity bound give $O(L^2 e^{-t/2})=o(1)$ for the pair term.

Boundary centers within $B_0=C_0\log L$ of either end cost $o(1)$ even without the nonpeak restriction. Near the left end there is always a right neighbor for large $L$. Use the two-rod run density at positions $x,x+1+g$ weighted by $e^{-tg}$. The earlier time integrates with rate one. The later gives at most $C(1+|\log g|)$ by the bound on $\Psi$, except when the later rod is the left one and $x<1$. That contribution is bounded by $1/(x+g)$, whose integral over $0<x<1$ is $O(1+|\log g|)$. The resulting cost is $O((1+B_0)\log(t)/t)$, also at the right end by reflection.

## 3. The critical configurations

For an interior center, label the five consecutive rods $-2,-1,0,1,2$. Write their four gaps as $p,x,y,q$, and use

$$
w=x+y,\quad u=p+x,\quad v=q+y,\quad
\alpha=tx,\quad\beta=ty,\quad
a=-\log u/\log t,\quad b=-\log v/\log t .
$$

Cut to $\varepsilon\le\alpha+\beta\le K$ and $\eta\le a,b\le1-\eta$ for fixed $0<\varepsilon<K$, $0<\eta<1/4$. Separate a class $H$ with $a+b>1+\eta$ and a class $J$ with $a+b<1-\eta$. Put all remaining indices in $B$, including boundaries.

Here are details controlling discarded centers. Split the five-rod time integral by the orientations of the four time comparisons. Any rod earlier than some neighbor in the run gains that edge penalty in (1), giving a total rate at least one. A later-than-neighbors rod in an interior slot costs at most its reciprocal width. An endpoint later than its one neighbor costs at most $C(1+|\log p|)$ on the left, or the analogous expression on the right, by $\Psi$. It cannot occur at the same time as a peak at the adjoining slot. For a nonpeak center the space density after integrating all times is therefore bounded by

$$
C\left(1/u+1+|\log p|\right)
 \left(1/v+1+|\log q|\right). \tag{3}
$$

This estimate applies away from walls since jammed spacings are below two. Multiply by $e^{-tw}$ and integrate in the four gaps and the center position. The $1/u$ term integrates in $p$ to $\log(1+t/\alpha)$ and the corresponding $1/v$ term gives $\log(1+t/\beta)$. Terms using either endpoint logarithm are $O(L\log(t)/t^2)=o(1)$. For the double reciprocal use $dp/u$ and $dq/v$, giving $(\log t)^2 da\,db$ after reversing limits. Their scaled ranges approach the unit square for each fixed positive $\alpha,\beta$. Their lengths are bounded by $C(1+|\log\alpha|)$ and $C(1+|\log\beta|)$ respectively, integrable against $e^{-\alpha-\beta} d\alpha\,d\beta$. Consequently (2) for $B$ has limsup tending to zero as $\varepsilon,\eta\downarrow0$ and $K\uparrow\infty$. In particular the full expectation of the weighted nonpeak count stays bounded. A union bound using (3) throughout the unit square would still charge class $J$ at order one.

## 4. Why class J costs vanishing TV

Apply the relative entropy chain rule to the marginal $P_J$ against the product $Q_J$. Each term is bounded by the expected single-coordinate relative entropy given the censored neighbors and the actual times outside the central triple, since this information contains all previous censored coordinates other than the center. This is convexity of relative entropy in its first argument. All estimates here are conditional on the layout before averaging.

The event that either neighbor exceeds $t$ has probability at most $2e^{-t^\eta}$ by stochastic domination, since $u,v\ge t^{-1+\eta}$. Even given every other actual time the central density ratio is at most $2/w$. Indeed its unnormalized multiplier is at most one and the total bare exponential rate plus the two possible edge penalties is two, giving a normalizing expectation at least $w/2$. This bound is preserved by mixing and censoring. The contribution to the entropy sum on these events is at most $2L e^{-t^\eta}\log(2t/\varepsilon)=o(1)$.

If neither neighbor is late, integrate their times in $[0,t]$. The unnormalized central density at $s$ is $e^{-ws}A_-(s)A_+(s)$, with

$$
 A_-(s)=\int_0^t
 e^{-u r-(1-x)\min(r,s)-(1-p)\min(r,s_{-2})}\,dr,
$$

and the reflected expression for $A_+$. For $s\ge t$ these factors take their terminal values. Since $A_-(\infty)\ge\int_0^1 e^{-2r}dr$ and $x\le K/t$,

$$
1\le A_-(s)/A_-(\infty)\le 1+C e^{-s/2}/u,
$$

using the part $r>s$ for the difference. The right side is analogous with $v$. Averaging the product of ratios against a rate-$w$ exponential gives a normalizing factor $1+E$ with $0\le E\le Cw/(uv)$, since $u,v\le1$ here. The actual conditional late probability is $q_i(1-\theta)$, where $\theta=E/(1+E)\le CKt^{-\eta}$ in $J$, and conditional on lateness the two time laws coincide.

The Bernoulli relative entropy against the surrogate is at most its chi-square divergence $q_i\theta^2/(1-q_i)$. This is $O_{\varepsilon,K}(t^{-\eta})$ times the tail deficit $q_i\theta$. On averaging, the deficit on the no-late-neighbor event is bounded by the weighted nonpeak probability in (2), by the same peak calculation. The total expected relative entropy therefore vanishes by (3). Pinsker's inequality and Jensen's inequality give $\mathbb E\|P_J-Q_J\|_{\rm TV}\to0$. Integrating out the censored neighbors is essential for this estimate.

## 5. The Poisson class H

Work on the infinite line in the bulk, with errors negligible by the separating tiles and a sufficiently large $C_0$. One pair of successful separating tiles in boundary strips, at least eight units away from the bulk, identifies the entire bulk and its two neighbors on either side. Failure can be made $O(L^{-4})$, and the number of centers is $O(L)$.

In $H$ the leading orientation of the five-rod integral has peaks at both $-1$ and $1$. Its rate at each outside endpoint is exactly one, and the center rate is exactly two. Integrating the two peaks from the larger adjacent time to infinity gives, for exterior times $r,z$ and center time $s$, the density in the four gaps and center position

$$
\frac1{uv}\int_{(0,\infty)^3}
 \Phi(r)\Phi(z)e^{-r-z-2s}
 e^{-u\max(r,s)-v\max(z,s)}\,dr\,dz\,ds
 =\frac{c/2+o(1)}{uv}
$$

uniformly in this class. All other orientations together contribute at most

$$
 C\left[ (1/u+1/v)\log t+(1+1/w)\log^2 t\right]=o(1/(uv)).
$$

Indeed $p\ge u/2$ and $q\ge v/2$ for large $t$, and the center cannot peak together with either adjoining peak. Use $uv<t^{-1-\eta}$ and $w\ge\varepsilon/t$. Thus the expected number of other orientations tends to zero. In the leading orientation the contribution from $s>t$ tends to zero by the factor $e^{-2s}$. In particular with high probability no center in $H$ actually arrives late.

Scale the central position by $L$ and use $\alpha,\beta,a,b$ for the four marks. The Jacobian in absolute value for the four gaps is $t^{-2}uv(\log t)^2$. The limiting intensity is

$$
 (c\rho/2)\,d\xi\,d\alpha\,d\beta\,da\,db \tag{4}
$$

on $0<\xi<1$ and the trimmed region $H$.

For independence it is insufficient to know this first moment. First trim to $r,s,z\le R$ and the two peak times above $R$, with $R>1$ fixed. For the displayed leading integral this replaces the lower limits on the two peaks by $R$. The intensity constant $c/2$ becomes

$$
 c_R=\left(\int_0^R \Phi(r)e^{-r}dr\right)^2\int_0^R e^{-2s}ds,
$$

which increases to $c/2$. The expected count lost is arbitrarily small in the iterated limit.

At time $R$ a trimmed center requires three accepted rods, two successive distances $2+u,2+v$ apart, leaving two gaps that can take exactly one more rod each. Given the history, the two future fills are independent uniform choices over start lengths $u$ and $v$. For two distinct trimmed centers, the difference of their indices in the jammed string cannot be one or three, by the early and late requirements. It cannot be two, since then the second center has an incident gap $p$ or $q$ much larger than $K/t$. At separation four only one outside early rod is shared. At all allowed separations the four required fills belong to disjoint gaps.

In a spatial block of length $d\ge1$ the expected ordered pair count is bounded by

$$
 C_{R,K}(1+d)^2(\log t/t)^4 . \tag{5}
$$

Indeed insert the requisite five or six early attempts by the Poisson factorial moment formula after bounding the conditional probabilities of uniform fills. Each width $u$ supplies at most $(K/t)\int_{t^{-1+\eta}}^{t^{-\eta}} du/u$ after integrating its relative position. With disjoint triples there are two free origin coordinates, and with a shared endpoint just one. The change from relative positions to these widths has unit Jacobian. Discarding all other constraints gives (5).

Take blocks of length $\lfloor\sqrt L\rfloor$ and remove strips of width $C_0\log L$ on the two sides of each, discarding also any leftover short block. Lost expected count tends to zero by stationarity and the intensity estimate. Couple the interiors to independent whole-line copies, using the original attempts in each block and fresh independent exteriors. Failure probability tends to zero by the separating tiles. The sum of (5) is $O(L^{-1/2})$ for fixed cuts and $R$. Each block has mean $O(L^{-1/2})$. Hence the product of the independent Laplace functionals tends to the Poisson functional with intensity (4) using $c_R$ in place of $c/2$. Explicitly the error in replacing each factor by one minus the mean integral of $1-e^{-f}$ is bounded by the block's second factorial moment for bounded nonnegative $f$, and the sum of squared first moments vanishes. Removing $R$ gives the asserted Poisson limit.

## 6. Assembling the distance

Replace the discarded coordinates by independent surrogate clocks at cost (2). In the remaining true marginal replace all $H$ coordinates by $\partial$ at cost at most the conditional probability that some such center is late. Its expectation tends to zero. Next replace the $J$ marginal using Section 4. The resulting law differs from $Q$ in TV by exactly

$$
1-\prod_{i\in H}(1-e^{-t w_i}).
$$

By the triangle inequality, the difference between this expression and $D_L(t)$ has vanishing expected absolute value in the successive limits. For fixed cuts the product converges in distribution by the Poisson calculation. On removing the cuts, the area of $\{(a,b)\in(0,1)^2:a+b>1\}$ is $1/2$, and the pushforward of $d\alpha\,d\beta$ under $z=\alpha+\beta$ is $z\,dz$. The omitted expected sum of $e^{-z}$ goes to zero by integrability. This gives the stated distribution, and the Poisson product formula yields the stated expectation.

The two factors of $1/2$ in the exponent have different origins. The center between two later neighbors has integrated weight $\int_0^\infty e^{-2s}ds=1/2$. Only half the square of logarithmic neighboring widths contributes to the total variation loss. The other half survives a first-moment bound and disappears under the conditional entropy estimate.
