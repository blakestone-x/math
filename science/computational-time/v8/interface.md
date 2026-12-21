# Two fluctuation thresholds for sparse ordered graphs

Consider the ordered graph on $n$ vertices with independent forward edges of probability $p$. Length counts edges. Let $H_n$ be the free maximum and $R_n$ the maximum from vertex one, on the same graph. Put $L=\log(1/p)$, $W=L+3\log L$, $T=np$ and let $C(p)$ be the [fixed-probability speed](https://arxiv.org/pdf/1610.04043#page=2).

**Candidate theorem.** For small $p$ and $T\ge L^2$,
$$
 \|H_n-R_n-L\|_2+
 |\mathbb E H_n-nC(p)-L+3\log L|+
 |\mathbb E R_n-nC(p)+3\log L|\le C.                              \tag{1}
$$
For either $Y_n=H_n$ or $R_n$ we propose
$$
 c\lfloor T/(C_1 L^3)\rfloor
         \le\operatorname{Var}Y_n\le C(1+T/L^3).                   \tag{2}
$$
In particular the variance per vertex at arbitrarily large horizons has order $p/L^3$, even if described by upper and lower limits. These are uniform bounds, without a limiting multiplier. All constants below are absolute unless a fixed parameter dependence is specified.

**Two distinct scales.** Sections 9 and 10 give the proposed Gaussian limit whenever $np/L^3\to\infty$. On each fixed macroscopic interval away from zero, convergence of interpolated centered height paths to Brownian motion requires and is implied by $np/[L^3(\log L)^2]\to\infty$, within the diverging-variance regime. Occasional rapid advances can invalidate a path limit even when every finite collection of readings has the Brownian limit.

The idea is to weight endpoint counts by their distance to **both** walls of a strip. A buffer of order $L^2/p$ vertices then transmits arbitrary exterior data with bounded root mean square error. To obtain the lower variance bound we use blocks of order $L^3/p$ vertices. Even conditional on the entire past, there is a positive chance of a lead large enough to force a change in the conditional expectation at the final horizon.

This argument replaces the logarithmic losses in the [earlier comparison](../v7/buffer.md). For clarity we use the candidate upper and lower [free-height estimates](../v7/graph.md) only at durations of order at most $L^3$ in the variance upper bound and the candidate speed expansion there in the lower bound. The proof of (1) uses neither. Other inputs are identified separately below.

## 1. A score and the comparison to be proved

A left exterior graph provides a list $a$ of best path lengths ending at its sites, omitting unreachable sites. A right exterior provides the analogous list $b$ of lengths starting at its sites. For a free side add $K=\lfloor 1/p\rfloor$ zeros, even when empty. A rooted left list is nonempty and has no padding. On each side retain the largest $K$ entries or all if fewer. Define
$$
 D_w(x)=1+\min(x,(w-x)_+)\quad(x\ge0),\qquad
 \sum_i e^{-x_i}D_L(x_i)=1,\qquad x_i=A-a_i\ge0.                  \tag{3}
$$
This defines $A=V(a)$ uniquely since each summand decreases strictly as its argument increases, and the sum at $A=\max a_i$ is at least one. Write $B=V(b)$. Always $0\le A-\max a_i\le L$. If an actual entry was discarded then its value is at most $A-\log K$. On a free side $A\ge\log K$. The empty free score $E$ satisfies $\log K\le E\le L$.

Condition on the exterior graphs, leaving all remaining edges independent. Insert a buffer of $m$ vertices with $t=mp\in[L^2/10,L^2]$. Let $Y$ be the total optimum, with the corresponding choice of start. We prove
$$
     \|Y-(\mathrm e t+A+B-W)\|_{2\mid a,b}\le C.                  \tag{4}
$$
The conditioning here can include the full exterior graphs. The same bound holds when a compulsory start is the sole left vertex. We work first with Poisson vertices of rate $1/p$ on a time interval of length $t$, exposing just the graph inside each half and its edges to the corresponding exterior. Reverse order and edge directions on the right. Neither exploration uses edges between halves.

## 2. Upper estimate by meeting in the middle

On the left let $q=t/2$. Give a path entering from a retained actual vertex credit $a_i$ and count each subsequent edge. Paths starting inside the half or entering from discarded vertices are covered, when allowed, by permitting a start at every internal vertex with credit $A-\log K+1$. On a rooted left side only allow these extra internal starts if actual entries were discarded. Indeed the latter credit covers the discarded edge and the prior path. At an internal site of time $r$ and accumulated credit $h$ put $y=A+\mathrm e r-h$. The coordinate at the half deadline, including waiting, is $u=A+\mathrm e q-h$.

We claim that outside an event of probability $Ce^{-s}$, $s\ge1$, every such path has $u\ge-s$, and the expected number of possible distinct last vertices with a path having $u$ in $[j,j+1)$, restricted to this good event, is at most
$$
                         C(1+s)e^j/L^2                            \tag{5}
$$
for every integer $j$. Here we can count multiple witnesses for one vertex. A retained exterior vertex has starting coordinate $x_i$ at time zero. Along each path segment, the expected count with successive specified coordinate restrictions is obtained from a centered exponential-minus-one walk by weighting its terminal displacement $S_d$ by $e^{S_d}$ at length $d$. Indeed the Poisson intensity cancels each edge probability, giving the one-step identity in [the forest argument](../v7/forest.md) with slope $\mathrm e$ and no discount.

For a first crossing below $-s$, sum over possible lengths. Under the walk those first crossings are disjoint, and the weight from coordinate $x$ is at most $e^{-s-x}$. Summing over retained entries costs at most $e^{-s}$ by (3). For the extra free starts the initial coordinate is $\log K-1+\mathrm e r$, so integration against $e^L\,dr$ costs $Ce^{-s}$. Exclude any such crossing.

For a terminal witness set the upper boundary $g(r)=L+2\log(1+r)$. If any internal vertex is above it, forget everything through the last such vertex except its time $r$ and credit. For a nonterminal such vertex its coordinate must lie in $(g(r),g(r)+1]$, since the next coordinate is $y+\mathrm e\Delta r-1$ and $g'\le2<\mathrm e$. Include all possible credits, lying on at most two translates of the integers, one from ordinary paths and one from extra starts. Thus this class adds at most a constant number of possible starting labels per Poisson point. Their intensity weighted by $e^{-y}$ is at most $C(1+r)^{-2}dr$. If the last vertex itself is high then $u>g(q)$, and the expected number of all vertices $q e^L$ suffices for (5). For a retained exterior start with no high internal point, $x_i>L+1$ is impossible by the same one-step argument. Extra starts with no high point have $\log K-1+\mathrm e r\le g(r)$, hence $r$ bounded. Include the case of no further step from such a start.

For any of these starting labels $(r,x)$, the length $d$ of the remaining segment is fixed up to a bounded number of choices by $u=x+\mathrm e(q-r)-d\in[j,j+1)$. If $r>q/2$, use the weight $e^{j+1-x}$ and integrate the last-high intensity just obtained, costing $Ce^j/q$. If $j\ge L+2\log(1+q)-1$, the trivial vertex count suffices. Otherwise, for $r\le q/2$, we have $d\ge cL^2$. Over the initial third of the segment the centered walk stays above $-s-x$ and below
$$
       2(g(r)-x)_++C+4\log(1+i)
$$
at step $i$. In fact a positive walk displacement $S_i$ is at most $(g(r)-x)_++2\log(1+(i+S_i)/\mathrm e)$, which implies this bound. The two one-sided survival inequalities give cost at most
$$
 C[1+\min(s+x,(g(r)-x)_+)]/L .
$$
For the logarithmic upper bound use [the stopped-mean argument](../v7/terminal-upper.md), Section 2, with initial allowance $h\ge0$. The stopped mean identity adds $h$ to the numerator, and freezing the barrier through step $i$ gives $C(1+h+\log(i+1))/\sqrt i$ in the summable series there. Thus the cost is linear in $1+h$.

The remaining independent steps give density at most $C/L$ by the gamma density bound. Integration up to the deadline with weight $e^{S_d}$ therefore costs the preceding survival factor times $Ce^{j+1-x}/L$. For retained starts the numerator in square brackets is at most $(1+s)D_L(x)$. For last-high labels or extra starts below the boundary it is bounded by a constant. The corresponding weighted sums and integrals prove (5).

For paths visiting both halves join two last vertices by one edge. If the total exceeds $\mathrm e t+A+B-W+z$ then $u+u'<W+1-z$. Given both explorations, the crossing edges are fresh. For $s=1+z$ and $z\ge0$ the two good events and counts in (5) are independent across halves. Summing their product times $p$ over $j,j'\ge-s-1$, $j+j'<W+1-z$, gives at most
$$
       C(1+s)^2 (L+s) p e^{W-z}/L^4\le C(1+z)^3 e^{-z}.
$$
Paths missing a half have length at most $A+B+2$ plus its opposite half's free height, or just $A+B+1$ if both are missed. For $r$ internal sites the expected number of free chains in one half is $p^{-1}q^r/r!\le e^{L+\mathrm e q-r}$. Summation gives a negligible bound $Ce^{-c L^2-z}$ for exceeding the same threshold. These upper tails transfer to fixed count since a Poisson variable of mean $m$ is at least $m$ with probability bounded below, and appending vertices can only increase the optimum.

## 3. Preparing a family of seeds

Fix a sufficiently large number $d$ and write $w_0=L-d$, $M=e^{d/2}$. For (4) we allow $d$ up to $D_0\log L$ for any fixed $D_0$. The constants in our bounds are uniform throughout this range for sufficiently small $p$. Prepare seeds with credits measured from
$$
                          A'=A-d-3
$$
so their new starting coordinates $x$ lie in $[0,w_0]$ and
$$
                        M\le\sum e^{-x}D_{w_0}(x)\le 2M.          \tag{6}
$$
This costs an initial interval $H=C_2 d$ and fails with probability at most $Ce^{-cd}$. For free padded entries use distinct fictitious vertices with independent edges, subsequently removing a fictitious initial edge at a cost of at most one. At the end of the preparation period ignore all earlier birth times and measure future elapsed time from this common reference.

To verify the claim, discard entries with original coordinate $x_i>L+3$. Their weight in (3) is at most $e^{-3}$. If the remaining entries all have $x_i\ge d+3$, use $x=x_i-d-3$. Then $D_{w_0}(x)\ge D_L(x_i)/(d+4)$ and the total new weight exceeds $M$. Take entries until crossing $M$, each costing at most one. If some $x_i<d+3$, that one site already has credit above $A'$. Grow at least $\lceil M\rceil$ descendants or retained ancestors of this credit, assigning each the reduced credit $A'$ and $x=0$. Indeed in successive fresh periods of duration 32, a set of $r\le\lceil M\rceil$ sites gets a Poisson number of directly connected new vertices of mean $32(1-(1-p)^r)/p\ge16r$ for sufficiently small $p$. The chance of doubling exceeds $3/4$ at each attempt. A binomial lower tail gives the asserted preparation time and failure bound. For all seeds, future incident edges are fresh.

## 4. Two uses of the same forest

Here are the two estimates we need, conditional on any prepared seeds satisfying (6).

**Short duration.** Take elapsed time $Q=q-H$ after preparation and any integer $u$ in $[0.35 L,0.65 L]$. Except with probability $Ce^{-cd}$ there are at least $cM e^u/L^2$ distinct vertices by $Q$ with credit at least
$$
                         A'+\mathrm e Q-u-1 .                     \tag{7}
$$
In the construction below the assigned credits are also at most $A'+\mathrm e Q-u$. Thus different integer $u$ give disjoint sets, using the half-open rounding intervals. We will not require simultaneous success in all bins.

**Long duration.** Take $w=W-d$, $v_w=\mathrm e\exp[-\pi^2/(2w^2)]$. With probability at least $1-Ce^{-cd}$ some vertex at elapsed time $X\le 2L^3$ has credit at least
$$
                          A'+v_w X-1.                             \tag{8}
$$
This assertion will only be used with $d$ large and fixed.

To prove both, grow independent rate-one birth trees as in [the ranked forest construction](../v7/forest.md), Section 1. A seed at $x$ has descendants of generation $i$ at position $y=x+vX-i$, credit $A'-x+i$. In the short case use $v=\mathrm e$, $w=w_0$ and keep only paths in $[0,w_0]$. In the long case use $v=v_w$ and require $[0,w_0]$ for the first $m_*=\lfloor L^2\rfloor$ generations from each seed and $[0,w]$ thereafter. Call this the full forest. Mark it as in the cited construction, ranking eligible parents by decreasing assigned credit and thinning a birth of rank $r$ with retention probability $(1-p)^{r-1}$. The construction applies without common seed credit because eligibility and rank are known from past marked paths and current time. In particular marked individuals are distinct actual graph sites after preparation. Ineligible parents produce no marked birth at that instant.

Use the killed exponential walk kernel $K$ multiplied per step by $\mathrm e/v$, with the appropriate strip at each step. Mean measures from $x$ to $y$ equal $e^{y-x}$ times this kernel. In the short case count as a target from seed $x$ generation
$$
                 i_x=\lfloor x+\mathrm e Q-u\rfloor,\qquad y\in[u-1,u].
$$
This ensures arrival by $Q$ and credit in $(A'+\mathrm e Q-u-1,A'+\mathrm e Q-u]$. In the long case count generations in $[2L^3,3L^3]$ with $y\in[0,1]$, which give (8). Write $F=e^u/L^2$ in the short case and $F=1$ in the long case.

**Kernel estimates.** We use [the strip bounds](../v7/kernel.md) through $5L^3$ steps. A kernel from a seed of coordinate $x$ to $y$ after $i\ge1$ generations has density at most
$$
 C D_{w_0}(x) D_w(y) (1+\min(i,L^2))^{-3/2}.                       \tag{9}
$$
For $i\le m_*$ use the narrower strip in the long case, whose own compensating factor is larger. For $i>m_*$ reserve a fixed fraction of $L^2$ initial steps in the cap, a terminal reserve in the larger strip and a density reserve as in Section 1 of the strip bounds, dropping the cap wherever convenient after the first reserve. The remaining middle kernel has bounded mass with the discount. For suffix kernels starting at $y$ one may drop the cap and use $D_w(y)$ as initial factor throughout. All these estimates sum over positive durations at cost bounded by a constant times the two distance factors. At duration zero add the point mass separately.

At the specified targets (9) has a matching lower bound up to a constant. In the short case the duration is comparable to $L^2$, the terminal point central and the needed density is at least $c D_{w_0}(x)/L^2$. In the long case the needed density is $cD_{w_0}(x)/L^3$ on $[1/2,1]$. Here are details. From any $x$ the weighted mass in a fixed central subinterval after a fixed positive multiple of $L^2$ steps in the initial strip is at least $cD_{w_0}(x)/L$. For distances at least one use the sine subsolution (5) and survival estimate (6) of the strip bounds, excluding narrow boundary regions whose contribution to the sine integral is arbitrarily small relative to the initial sine. For smaller distances force one step a fixed distance inward before applying that argument. The long-case discount over the initial $m_*$ steps differs from that of the narrower strip by a bounded factor since $w-w_0=3\log L$. From the terminal point in reverse, the same argument gives central mass bounded below by a constant for short targets and by $c/L$ for long targets, even over the remaining order $L^3$ steps by the discounted sine comparison. Connect by a bridge of length $\lfloor\tau L^2\rfloor$ for small fixed $\tau$, centered on the cap switch in the long case and on the midpoint in the short case. Section 2 of the strip bounds gives density at least $c/L$ inside the common strip between these central regions, since $w-w_0=o(L)$. This proves the lower bounds.

Consequently the mean full target count $Z$ is between $cMF$ and $CMF$. Let $B_i(y)$ denote the expected completions of a prefix from its assigned seed, potentially counting the prefix itself. The following bounds are uniform in the seed and the generation:
$$
 B_i(y)\le C F e^{-y}D_w(y)
 \begin{cases}
 1,&y\le w/5\text{ or }y\ge4w/5,\\
 L^2,&\text{otherwise}.
 \end{cases}                                                     \tag{10}
$$
For long targets summing the kernel bounds suffices without the $L^2$ factor. For a short target use the separated-point density estimates in Sections 3 and 5 of the strip bounds when the initial point is near a wall. The increasing estimate there extends to any fixed positive fractional separation by using the two trisection levels. The terminal distance factor is $O(L)$. In the middle use the unrestricted bound one on the walk probability. Immediate completions obey the same estimates.

The sum over all ancestor generations of their mean measures, including seeds, is bounded by
$$
        \mu(dy)=\sum_{\rm seeds}\delta_x(dy)+C M e^yD_w(y)\,dy .  \tag{11}
$$
The Poisson factorial moment at the split of two targets bounds the within-tree second moments by integrating $B_i(y)^2$ against ancestor means, including identical and nested targets as in Section 2 of the forest construction. Equations (6), (10) and (11) show that their sum is $O(MF^2)$. Indeed the extra polynomial in the middle is absorbed by $e^{-y}$, and for seed atoms $D_w(x)\le1+x$. Independence of full trees therefore gives $\operatorname{Var} Z\le CMF^2$.

## 5. Competition with unequal initial credits

We bound expected full targets lost to thinning by
$$
                C F M^2 p\left(e^{w_0}+ e^w/L^3\right).          \tag{12}
$$
As in [the forest loss calculation](../v7/forest.md), charge the first lost birth on each path to the number of full competitors times $p$. For a candidate child at $y$ and competitor at $z$, the competitor was born earlier and has credit at least the candidate's minus one. Thus $z\le y+1$. In the same tree neither an ancestor nor a descendant can count, since the parent itself is excluded. In different trees with initial positions $x_1,x_2$ and candidate and competitor generations $i,r$ the complete restriction is
$$
            x_2-x_1-1\le r-i\le x_2-x_1+y-z.                      \tag{13}
$$
For a shared ancestor, replace $i,r$ by the two positive lengths from that ancestor and set $x_1=x_2$. Reserve the candidate's subsequent descendants to count its completions. Dropping other restrictions only increases the expectation.

First consider every short-case candidate, and long-case candidates with $i\le m_*/2$. All relevant competitors use the initial strip, by (13) since $|r-i|\le 2w+1$. Write $b=w_0$. Use $D_b$ throughout this early estimate. For long-case candidates here the completion bound (10) holds with $D_b$ and no polynomial loss. Indeed at least $m_*/2$ initial steps remain in the cap, and the two end reserves give $C D_b(y)L^{-3}$ per terminal kernel before weighting, with order $L^3$ choices.

In different trees sum the candidate densities in all positive generations and over starts, obtaining $CM e^y D_b(y)$. The competitors similarly cost $CM e^zD_b(z)$ plus the seed atoms. In one tree, at split position $x$ the two branch densities summed separately cost at most
$$
                  C e^{y+z-2x} D_b(x)^2D_b(y)D_b(z)
$$
by the Poisson factorial moment. Integrate this against the early ancestor measure as in (11) with $D_b$ in place of $D_w$. Its integral against $e^{-2x}D_b(x)^2$ is at most $CM$. Thus after the completion bound and apart from $CFM^2p$ the needed integral for positive lengths is bounded by
$$
 \int_0^b\int_0^{\min(y+1,b)}
   e^z D_b(y)^2D_b(z) P(y)\,dz\,dy\le C e^b,                     \tag{14}
$$
where $P(y)=1+L^2\mathbf1_{\{y<4b/5\}}$. Indeed on $y\ge4b/5$ put $a=b-z$ and use $b-y\le a+1$, leaving a polynomial against $e^{-a}$. Else the exponential saves a fixed fraction of $b$. For seed competitors sum the integral over $y\ge z-1$ directly at each atom. The resulting factor $\int_{\max(0,z-1)}^b D_b(y)^2P(y)\,dy$ is at most $C e^b e^{-z}D_b(z)$ by the same split. Sum over seeds by (6).

For long-case candidates with $i>m_*/2$ the competitor has positive generation by (13). Now put $b=w$ and take $P=1$ in (14). The same integration applies, except that we need a gain $L^{-3}$. In different trees fix the two seeds and $r$. Equation (13) permits at most $2+y-z$ values of $i$, each with kernel bounded by $C D_{w_0}(x_1)D_w(y)L^{-3}$ by (9). Sum the competitor kernel as before using its initial factor $D_{w_0}(x_2)$. The two seed sums give $M^2$ up to constants. The extra $2+y-z$ is absorbed in the polynomial in (14).

In one tree fix the shared ancestor's generation and position $x$, and the competitor's length from it. If $x\le w/4$ and $y\ge w/2$, every allowed candidate length from that ancestor has kernel at most $C D_w(x)D_w(y)L^{-3}$ by the separated crossing estimate in the full strip. Use the same count of possible lengths. Otherwise use the earlier unrestricted sums. For $x>w/4$ the factor $e^{-2x}$ against (11) saves an exponential in $w$ even at seed atoms by (6). For $y<w/2$ the factor $e^z$ in (14) is at most $e^{w/2+1}$. These savings supply the required power in the exceptional regions. This proves (12).

Since $p e^{w_0}=e^{-d}$ and $pe^w/L^3\le e^{-d}$, Chebyshev for the full count and Markov for losses give at least $c M F$ marked targets except with probability $C(M^{-1}+Me^{-d})$. These are distinct in a common marked forest. This proves (7) and (8).

## 6. Joining and integrating the lower tail

Apply (7) on both sides, preparing each family once. For each integer $u$ in $[0.42L,0.58L]$ use the complementary right bin $u'=\lfloor W\rfloor-u$. For sufficiently large $L$ all these bins are central as required. The expected fraction of pairs for which one of the counts fails is $O(e^{-cd})$, including preparation failure. By Markov's inequality at least half the pairs succeed except with probability $Ce^{-cd}$. No independence between bin tests is used. When this occurs, the disjoint endpoint sets provide at least
$$
                   c L M^2 e^W/L^4\ge c' M^2/p
$$
distinct potential crossing edges. Their marks are still independent, so no crossing has probability at most $e^{-c'M^2}$. Each crossing yields a path with at least $\mathrm e t+A+B-W-C_3d$ edges after allowing for the two preparation periods, reductions of credit and removal of at most two fictitious endpoints. For each $d$ the deficit tail transfers to fixed count using the probability bounded below of a Poisson count at most $m$.

Integrate this tail up through $d=D_0\log L$ with $D_0$ sufficiently large for failure probability $O(L^{-16})$. On this last exceptional event the deficit is at most $CL^2$ if a route through the buffer joins fixed actual maximizing exterior sites, or if a side is empty. The probability of no such route when both sides are nonempty is at most $Ce^{-cL^2}$ by the doubling and saturation fallback in [the earlier buffer proof](../v7/buffer.md), Section 1. The event of no route through the buffer uses no direct edges between the exteriors. On that event try those direct edges from the left maximizer to successive vertices along a longest right path. The additional loss is bounded by the number of failures before a geometric success of probability $p$, extending the trials artificially and ending on the left if the right path is exhausted. The extra squared cost is $O(p^{-2}e^{-cL^2})$. This proves (4).

## 7. Uniform centering and the upper variance

Let $m_0=\lfloor L^2/(5p)\rfloor$, $J=2E-W=L-3\log L+O(p)$. Apply (4) to the final $m_0$ sites of a left block of size $u\ge m_0$, to the initial $m_0$ of a right block of size $v\ge m_0$, and to their union as a buffer in the whole graph. The exterior scores cancel, leaving
$$
          \|H_{u+v}-H_u-H'_v+J\|_2\le C,                         \tag{15}
$$
with independent heights on the two blocks. Likewise for $n\ge m_0+1$ use a buffer immediately after vertex one. The left score changes from $E$ to zero when the first vertex is compulsory. Thus $\|H_n-R_n-E\|_2\le C$. Iterate (15) in expectation at fixed block length $n$, divide by the number of blocks and use bounded convergence in the fixed-$p$ speed law. This gives (1), including the two centering terms even at long horizons.

The lower proof of (4) and its upper tail already give bounded centered second moments on intervals of order $L^2$. To obtain the better variance scale use [the finite free-height estimates](../v7/buffer.md), Section 4, for $L^2\le T\le 3L^3$. They give a bounded standard deviation in that range, using the exponential stage failures in [the free lower argument](../v7/free-lower.md) and the [free upper tail](../v7/free-upper.md). By (15) the free standard deviation obeys
$$
             \sigma(u+v)\le \sqrt{\sigma(u)^2+\sigma(v)^2}+C.
$$
Halve into nearly equal blocks through depth $\lfloor\log_2(T/L^3)\rfloor$ when $T>3L^3$. At the leaves the clock lengths lie between $L^3-p$ and $2L^3+p$. Summing the geometric recursion gives the upper bound in (2). The rooted bound follows by (1).

## 8. Why the variance cannot be smaller

Let $\mathcal F_i$ expose the graph through vertex $i$, and put $Z_i=\mathbb E[Y_n\mid\mathcal F_i]$ for either start rule. For $i\ge1$ let $A_i$ be the score (3) of that exposed prefix with the chosen start rule. Whenever $n-i\ge m_0$ we have, uniformly over all exposed prefixes,
$$
         |Z_i-A_i-(n-i)C(p)+3\log L|\le C_4.                       \tag{16}
$$
Indeed apply (4) with a buffer of $m_0$ immediately following $i$ and average over the remaining independent right exterior. Compare to the free height on the last $n-i$ vertices using the same buffer, whose left score is $E$. Their conditional means differ by $A_i-E+O(1)$. Section 7 gives the claim since its free mean estimate holds already at $m_0$.

Fix $b_*=\lceil 3L^3/p\rceil$. We claim that for any given constant $K_*>0$, conditional on any exposed prefix, there is probability at least $\eta(K_*)>0$, uniformly for small $p$, that some $1\le j\le b_*$ has
$$
                    A_{i+j}\ge A_i+jC(p)+K_* .                    \tag{17}
$$
First apply the preparation and long-duration estimate (8) to a Poissonized fresh future with a fixed sufficiently large $d$. With probability at least $3/4$ a path to a new site at time $X+H\le 2L^3+H$ has credit at least $A_i+v_w X-d-5$, after removing a possible fictitious endpoint. By [the proposed speed expansion](../v7/graph.md),
$$
              |v_w-C(p)/p|\le C_d/L^3 .
$$
The Poisson counting process $N(r)$ satisfies
$$
 \Pr\!\left(\sup_{r\le 3L^3}|pN(r)-r|>1\right)\le 12pL^3
$$
by the martingale maximal inequality. Consequently with probability at least $1/2$ some suffix vertex of index $j\le\lfloor 2.5 L^3/p\rfloor$ has an actual path with credit at least $A_i+jC(p)-C_5$, for an absolute $C_5$. This last event depends only on the ordered graph. Its probability transfers directly since the independent edge array has the same law with and without the Poisson times.

Stop at the first such vertex in the ordered graph. A short run of rapid advances now suffices. Fix $\delta>0$ small enough that $\lceil\delta/p\rceil C(p)\le 1/2$ for small $p$. In each of $k$ consecutive groups of $\lceil\delta/p\rceil$ fresh vertices, seek one direct child of the current tip. Each step has conditional success probability at least $1-e^{-\delta}$, by fresh incoming edges. Choose fixed $k$ with $k/2\ge C_5+K_*$. For small $p$ the groups fit in the block. On success in all groups, the final prefix has a vertex whose credit proves (17), since the score dominates every actual credit. This proves the claim with $\eta(K_*)=\tfrac12(1-e^{-\delta})^k$.

Take $K_*=2C_4+1$ and deterministic blocks of size $b_*$ starting after vertex one, leaving at least $m_0$ vertices at the end. On each block from $i$ to $i+b_*$, stop at the first occurrence of (17) or at its end. On success the stopped martingale exceeds $Z_i$ by at least one by (16). Conditional Jensen at this bounded stopping time therefore gives
$$
        \mathbb E[(Z_{i+b_*}-Z_i)^2\mid\mathcal F_i]\ge\eta(K_*).
$$
The deterministic block increments are orthogonal. There are at least $\lfloor T/(5L^3)\rfloor$ usable blocks for small $p$ whenever this floor is positive. Summing proves the proposed lower bound in (2).

The use of a random intermediate endpoint is important. Requiring the single leading path to beat its uncorrected speed at a specified final instant would lose the terminal logarithm. Here it only has to do so at one observable instant. The graph beyond that instant is still fresh, and the conditional value at the final horizon already accounts for the terminal loss.

## 9. The sparse central limit theorem

For context see [Foss and Konstantopoulos (2003)](https://www.math-mprf.org/journal/articles/id979/) for a fixed-law functional central limit theorem in the infinite-bin model. The issue here is uniformity as $p$ decreases. Write
$$
     \lambda=p/L^3,\qquad N=n\lambda,\qquad
     J_H=L-3\log L,\quad J_R=-3\log L .
$$
The proposed conclusions are
$$
 \begin{aligned}
  D(p)&=\lim_{m\to\infty}m^{-1}\operatorname{Var}(H_m)
       =\lim_{m\to\infty}m^{-1}\operatorname{Var}(R_m)
       \asymp\lambda,\\
  \left|\sqrt{\operatorname{Var}Y_n}-\sqrt{nD(p)}\right|&\le C,\\
  \sup_x\left|\Pr\!\left\{\frac{Y_n-nC(p)-J_Y}{\sqrt{nD(p)}}\le x\right\}
                   -\Phi(x)\right|&\le C N^{-2/9}
             \qquad (N\ge 1).
 \end{aligned}                                                    \tag{18}
$$
Here $\Phi$ is the standard normal distribution function. In particular the scalar Gaussian limit holds along **every** sequence $p\to0$, $N\to\infty$. The variance comparison in the second line applies for $np\ge L^2$.

**Fourth moments.** Equation (4) holds in fourth mean too. The integrated tails are exponential up to a constant times $D_0\log L$, then the $O(L^2)$ fallback has fourth power $O(L^8)$ against failure $O(L^{-16})$, and the geometric fourth moment is $O(p^{-4})$ against $O(e^{-cL^2})$. Both (15) and the rooted comparison therefore hold in fourth mean. For $L^2\le np\le3L^3$ use the same fixed-time estimates as Section 7. On final failure in [the free lower argument](../v7/free-lower.md), the fourth power is $O(L^{12})$ against failure $O(L^{-24})$. The earlier stage errors have exponential tails. This gives a bounded fourth centered moment at those sizes.

Use a balanced binary partition into $k$ adjacent independent blocks of lengths at least $m_0$, splitting the number of blocks as equally as possible at each step. The centered free height differs from the sum of the centered block heights by at most $C\sqrt k$ in fourth mean. Indeed each internal node contributes a centered error of bounded fourth moment by (15), and within any one level the errors are independent since they use disjoint graphs. The fourth moment of a sum of $r$ independent centered variables of bounded fourth moment is $O(r^2)$ by expansion. Sum the fourth norms over levels, using at most $2^j$ nodes on level $j$, for the claimed bound. Taking the leaves as nearly equal intervals as in Section 7 gives
$$
              \|Y_n-\mathbb E Y_n\|_4\le C\sqrt{1+N}
                         \quad (np\ge L^2),                       \tag{19}
$$
including the rooted case by the comparison. The same estimate holds for $m_0\le n\le L^2/p$ by (4) with empty exterior in the free case or a single initial root and $n-1$ buffer sites in the rooted case.

**Variance density.** With $k$ blocks of common length $m\ge m_0$, the preceding comparison gives
$$
                |\sigma(km)-\sqrt k\,\sigma(m)|\le C\sqrt k .
$$
For $m,l\ge m_0$ use their product as a common multiple. It follows that $\sigma(m)/\sqrt m$ and $\sigma(l)/\sqrt l$ differ by at most $C/\sqrt m+C/\sqrt l$. At fixed $p$ this gives existence of a limit and the claimed bounded standard-deviation error by sending $l$ to infinity. Use (2) and the rooted comparison for the rest of the first two lines of (18).

**Distributional estimate.** Take $k=\lfloor N^{4/9}\rfloor$ blocks of nearly equal lengths, for large $N$. Let $S$ be the sum of their centered free heights. The distance in fourth mean between $S$ and $Y_n-nC(p)-J_Y$ is at most $C\sqrt k$, by balanced splitting and (1). Thus $\sqrt{\operatorname{Var}S}=\sqrt{nD(p)}+O(\sqrt k)$, comparable to $\sqrt N$. The Berry–Esseen inequality for independent summands and (19) bound the Kolmogorov distance of the variance-normalized sum from the standard normal by $C k (N/k)^{3/2}/N^{3/2}=C k^{-1/2}$. Replacing its normalizing denominator by $\sqrt{nD(p)}$ costs $O(\sqrt{k/N})$ by the boundedness of $x\Phi'(x)$. Moving from this sum to the desired height costs at most $C\epsilon+C(k/N)^2\epsilon^{-4}$ in the resulting bound, by shifting the threshold by $\epsilon$, bounding normal interval mass and applying Markov to the fourth power of the error. Take $\epsilon=N^{-2/9}$. This proves (18).

## 10. A different threshold for convergence of whole paths

Take any fixed $0<\alpha<1$, and consider linear interpolation between graph indices divided by $n$ on $[\alpha,1]$. Assume $p\to0$, $N=np/L^3\to\infty$. Write $A_i$ for the score of the prefix through vertex $i$ with the selected start rule. The proposed score and height processes at grid times $i/n$ are
$$
        U_n(i/n)=\frac{A_i-iC(p)-J_Y-3\log L}{\sqrt{nD(p)}},
 \qquad V_n(i/n)=\frac{Y_i-iC(p)-J_Y}{\sqrt{nD(p)}} .
$$
We claim the following in the uniform topology.

- $U_n$ converges to standard Brownian motion restricted to $[\alpha,1]$.
- The finite-dimensional distributions of $V_n$ have that same limit. The full interpolated $V_n$ converges to it **if and only if**
$$
                      \frac{np}{L^3(\log L)^2}\to\infty.           \tag{20}
$$
On every subsequence with $N/(\log L)^2$ bounded the interpolated heights fail tightness. The second threshold reflects rapid excursions of the observed height relative to its typical gap from the score.

**Comparison at fixed indices.** For every $i\ge m_0+1$,
$$
               A_i-Y_i=3\log L+O_{L^4}(1).                       \tag{21}
$$
More precisely for each fixed $b>0$ there is $C_b$ such that the absolute error exceeds $C_b\log L$ with probability at most $C_b L^{-b}$, uniformly in $i$. To see this first use (4) on a buffer of $m_0$ sites after the prefix, with empty right exterior. It gives $Y_{i+m_0}=\mathrm e m_0p+A_i+E-W+O_{L^4}(1)$. On the same graph (15) gives $H_{i+m_0}=H_i+H'_{m_0}-J+O_{L^4}(1)$, and (4) gives $H'_{m_0}=\mathrm e m_0p+J+O_{L^4}(1)$. The rooted heights differ from the respective free ones by $-E+O_{L^4}(1)$ at both indices. Subtraction proves (21) in either case. All the comparisons just used involve a bounded number of applications of (4), whose tails at $C_b\log L$ have the stated bound by choosing $D_0$ sufficiently large in Sections 3 and 6.

For fixed macroscopic times split the graph into the consecutive intervals they determine from zero, rounding down indices. By (15), (1) and (21) the corresponding normalized partial sums of independent centered free block heights approximate both processes to $o(1)$ in probability at those grid times. Indeed each intervening junction costs $J$ to bounded error and each free-block mean contributes $J_H$ on top of the speed term. Each block obeys (18) and the variance ratios tend to the interval lengths. This proves the finite-dimensional convergence at rounded times. For heights, interpolation changes values by $o(1)$ since adding one vertex increases either height by at most one. For scores this follows from the tightness argument next.

**Score tightness.** For $i\ge m_0+1$, $j-i\ge m_0$, use (21), the rooted comparison and (15) at the split $i,j-i$. Equations (19) and (1), or the same mean bounds from Section 7 for blocks as short as $m_0$, give
$$
      \|A_j-A_i-(j-i)C(p)\|_4\le C\sqrt{1+(j-i)\lambda}.           \tag{22}
$$
On the macroscopic interval start at $\lfloor\alpha n\rfloor$ and split the remaining indices into $\lfloor(1-\alpha)N\rfloor$ nearly equal intervals of length comparable to $1/\lambda$. For the interpolation of $U_n$ on this coarser mesh, (22) yields fourth moments of differences bounded by $C|t-s|^2$ at mesh times. The same inequality holds on a single mesh interval by linearity, and in general by separating the two end pieces and the middle. Thus the coarse interpolations are tight by the Kolmogorov criterion and the initial marginal bound.

For the intervening indices extend the graph through $n+m_0$ and use the martingale of Section 8 for that horizon. By (16), $A_i-iC(p)$ differs from this martingale by an index-independent constant and a bounded error. On each coarse interval the martingale increment has bounded fourth norm by (22). Doob's fourth-moment inequality now bounds the fourth moment of the maximum centered score increment over that interval by a constant. A union bound over $O(N)$ intervals shows that the largest such difference divided by $\sqrt{nD(p)}$ tends to zero in probability. Hence the fine interpolation has the same limit.

**Sufficiency in (20).** If $N>L^4$, the deterministic bounds $0\le A_i-Y_i\le L$ suffice to transfer the limit. For $N\le L^4$ sample indices from $\lfloor\alpha n\rfloor$ at spacing $\lceil1/p\rceil$, including $n$. There are $O(L^7)$ samples. By (21) with $b=10$, with probability tending to one the normalized score and height differ at all samples by at most $C\log L/\sqrt N$, tending to zero by (20). The heights are nondecreasing before centering, and the deterministic centering changes by at most a constant before normalization on each sample interval since $C(p)=O(p)$. The normalized score has vanishing modulus on these intervals by tightness. Squeezing between adjacent samples gives the same uniform comparison for the full interpolation.

**Necessity.** Fix an interior macroscopic time and let $i$ be its corresponding integer index. By the proof of (17), with conditional probability at least $1/2$ some $j\le b_*$ has an actual path of length at least $A_i+jC(p)-C_5$. Equation (21) implies $A_i-Y_i\ge 3\log L-O(1)$ with probability at least $3/4$, choosing the constant large. Thus with probability at least $1/4$ there is a centered height increase of at least $3\log L-O(1)$ over a macroscopic interval of length at most $b_*/n=O(1/N)$. When $N/(\log L)^2$ is bounded, this increase divided by $\sqrt{nD(p)}$ is bounded away from zero. This contradicts tightness for continuous interpolations. Failure of (20) always supplies such a subsequence.

The restriction away from time zero avoids a separate starting transient. No claim about the limiting value of $D(p)/\lambda$ is required in this argument.
