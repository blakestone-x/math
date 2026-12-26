# Independent audit of last-car inference with measurement error

**26 December 2026.** These are proposed probabilistic proofs, including several consequences of the limiting experiment. They use the exact-layout parking results of the companion paper and its independent critical-law audit. They have no claim of formal verification or a separate priority search.

The main risk is that a photograph can disclose more than a list of local measurements. Convergence of the distribution of that list alone would leave a gap in a Bayes upper bound. Section 2 proves the needed conditional approximation even after granting extra information about the rest of the street. Sections 5 to 7 give further consequences. In particular, a fixed priority list of rounded local patterns can fail, and the best choice of rounding phase can change the power of the success probability as the scaled bin size grows.

## 1. Model and experiment

Use continuum parking of unit rods in $[0,L]$, with intensity $dx\,ds$ of proposed starts and times. Set $c=e^{-2\gamma}$, $M=cL$. Write $X_i$ for the true starts in order and $T_i$ for the arrival times divided by $M$. The goal is to identify the index of the largest time. Measurement is applied **after** parking. Throughout, the errors are independent of parking, the observer knows the channel, and the car order is retained. For vanishing bounded position errors, order is automatically unambiguous for large $L$.

At an interior center write the two incident free gaps as $x,y$ and use

$$
 \alpha=Mx,\quad\beta=My,\quad r=\alpha+\beta.
$$

The limiting latent points form a Poisson process of intensity

$$
 d\mu=\frac{d\alpha\,d\beta}{\alpha+\beta},
 \qquad \alpha,\beta>0,
$$

with independent scaled times $\operatorname{Exp}(r)$ conditional on the points. In particular the $r$ intensity is $dr$. The two observation channels below generate marks $Y$ independently at these points.

**Bins.** Observe $B_i=\lfloor (X_i-o_L)/d_L\rfloor$ for a common known origin $o_L$. Put $\lambda_L=Md_L$, $k_L=\lfloor1/d_L\rfloor$, $\theta_L=1/d_L-k_L$. Assume $\lambda_L\to\lambda\in(0,\infty)$ and $\theta_L\to\theta\in[0,1]$. The mark is

$$
 (m,n)=(B_i-B_{i-1}-k_L,\ B_{i+1}-B_i-k_L).
$$

In the limiting experiment draw $Z$ uniform on $[0,1)$, independently for each point, and use

$$
 m=\lfloor Z+\theta+\alpha/\lambda\rfloor,\qquad
 m+n=\lfloor Z+2\theta+r/\lambda\rfloor . \tag{1}
$$

At $\theta=1$ subtracting one from each coordinate gives the channel at zero. A single grid offset for the whole street causes no averaging over $\theta$.

**Additive errors.** Observe $X_i+d_LE_i$, with i.i.d. bounded $E_i$ of known law $\nu$. Allow $\lambda_L\to\lambda\in[0,\infty)$. The measured free lengths times $M$ give

$$
 Y=(a,b)=(\alpha,\beta)+\lambda D,\quad
 D=(E_0-E_-,E_+-E_0). \tag{2}
$$

The three errors here are independent draws from $\nu$. Their two differences are generally dependent. No smoothness is assumed at finite $\lambda$.

Push $\mu$ through the channel, retaining the time mark. The conditional time law given $Y$ in this intensity measure is denoted $K_Y$. Explicitly, for bins use the measure $d\alpha\,d\beta\,dZ/r$ on the part satisfying (1) and normalize. For additive errors, use $\nu^3$ reweighted by

$$
 \frac{\mathbf 1_{\{a-\lambda D_1>0,\ b-\lambda D_2>0\}}}
 {a+b-\lambda(D_1+D_2)} ,
$$

with the quotient set to zero outside the strict inequalities. Normalize in each case and mix $\operatorname{Exp}(r)$ using this distribution. The normalizer is finite and positive almost everywhere for the observed intensity. For (2) this follows by Fubini and local integrability of $1/(\alpha+\beta)$ in the positive quadrant, even if the noise is singular.

**Claim.** The optimal full-photograph success converges to the Bayes success in this marked Poisson experiment. Given the observed points, the clocks have independent laws $K_{Y_i}$. Write $F_Y$ for their distribution functions. The limiting probability of success is

$$
 S=\mathbb E\max_i \int_0^\infty
 \prod_{j\ne i} F_{Y_j}(s)\,K_{Y_i}(ds). \tag{3}
$$

The maximum time is positive, finite and unique almost surely, since the mean number above $s$ is $1/s$ and times have continuous laws. Consequently the conditional winning probabilities sum to one and their maximum is attained. Points with the same mark are separate choices. The maximizing selector restricted to a finite window uses the actual channel parameters at $L$.

## 2. Why the rest of the photograph does not improve the limit

Define the observed scaled sum $v$ to be $\lambda_L(m+n-2\theta_L)$ for bins and $a+b$ for additive errors. There is a uniform finite bound $C$ on $|v-r|$ in these regimes. Select interior labels with $v\le H$ for a fixed cutoff $H$. End labels can be ignored by the wall bounds of the exact-layout proof. All selected labels have $r\le H+C$. They are tight in number, are far from both ends with high probability, and with high probability have pairwise spatial separations greater than ten. These assertions follow from the bounded-width Poisson limit with normalized position and its diffuse spatial intensity. Equivalently one can use the anchor pair bound of the companion paper.

For completeness consider a run of five successive rods at indices $-2,-1,0,1,2$ with free gaps $p,x,y,q$ and central width $w=x+y$. The run formula of the critical-law audit gives, in the bulk, the following space intensity bound after integration in the five times, with $B(u)=1+|\log u|$,

$$
 C_1\left[
 \frac{B(p)B(q)}{x+y}
 +\left(\frac1{p+x}+B(p)\right)
  \left(\frac1{q+y}+B(q)\right)\right]. \tag{4}
$$

For a center later than both neighbors, each neighbor has total rate at least one, the center costs $1/(x+y)$, and each endpoint costs at most a logarithm. For other centers the second term is the nonpeak estimate. On $x+y\le(H+C)/M$ the integrated second term over the street is $O_H(L\log^2 M/M^2)$. The first term on the event that $p$ or $q$ is outside $[2\varepsilon,1-2\varepsilon]$ is $O_H(\varepsilon(1+|\log\varepsilon|))$. Thus we may discard such layouts with probability tending to zero in successive limits. The same estimates handle a fixed true-width cutoff instead of $v$.

Reveal, in addition to the photograph, the exact positions and unscaled times outside all selected **triples** $(-1,0,1)$. In this calculation use the joint density in positions and times given by the Poisson void formula, before normalizing by a layout-dependent factor. At each triple let $A_-,A_+$ denote the exterior times at $-2,2$. When $p,q\ge2\varepsilon$ these are at most $\sqrt M$ except on an event of probability $o(1)$ by stochastic domination by exponentials of rates at least $2\varepsilon$ and a union bound over all labels. The same bounds with $p,q\in[\varepsilon,1-\varepsilon]$ can be required for **every** completion compatible with the measurements. Indeed each position can vary by only $O(1/M)$. Using measured exterior gap estimates with a margin, these restrictions, a fixed upper bound on the number selected, and disjointness of triples and incident edges are conditions on the revealed information alone. Their failure probability is arbitrarily small after choosing the count bound and $\varepsilon$.

For these revealed data the admissible regions factor over the selected triples. Each of the two internal gaps only requires $x,y>0$ because their upper bounds are automatic. The exterior jam inequalities are automatic by the margins. Selection used only the photograph. For the time calculation put $s=MT_0$ and integrate out the times of the two anchors. Up to factors independent of the entire triple, the density in its three positions and $s$ is

$$
 e^{-pA_- - qA_+} e^{-ws}
 I(p,x,A_-,s) I(q,y,A_+,s),
$$

where

$$
 I(p,x,A,s)=\int_0^\infty
 e^{-(p+x)u-(1-p)\min(A,u)-(1-x)\min(s,u)}\,du .
$$

The factors involving $pA_-$ and $qA_+$ are necessary since the bare widths of the outside rods vary with the two anchor positions. Uniformly on the admissible region,

$$
 I_\infty(p,A)=\int_0^\infty e^{-(1+p)u-(1-p)\min(A,u)}du\in[1/2,1],
 \qquad
 0\le I-I_\infty\le \frac{e^{-(1+p)s}}{p+x}.
$$

The last estimate integrates only $u>s$. Replacing the product by its terminal values incurs relative integrated absolute error $O_\varepsilon(w)$ against $e^{-ws}ds$. The terminal factors are independent of $x,y$ and uniformly Lipschitz in $p,q$, by differentiating under the integral with derivative bounded in absolute value by $ue^{-u}$. Changing $p,q$ across admissible completions changes the outside exponential by a multiplicative $1+O(M^{-1/2})$. Therefore, after removing a constant depending only on the exterior and the measurements, the joint measure is approximated by $e^{-ws}ds$ times position measure with relative integrated absolute error $o(1)$, uniformly per triple. This remains true upon normalization even when the admissible region is very small.

For bins, position measure on the three specified bins is proportional to Lebesgue measure on their phases $Z_-,Z_0,Z_+\in[0,1)$. Then

$$
 \alpha=\lambda_L(m-\theta_L+Z_0-Z_-),\quad
 \beta=\lambda_L(n-\theta_L+Z_+-Z_0).
$$

The change to $Z_-,\alpha,\beta$ has constant Jacobian and yields (1) with current parameters. For additive errors, changing from exact positions and independent errors to observations and errors is a translation in the position variables. Its reference measure at a fixed observation is $\nu^3$, including discrete or singular laws. Finally $\int e^{-ws}ds=M/r$ and the scaled conditional time has rate $r$. Thus both disintegrations give exactly the asserted kernels up to vanishing TV error. Exceptional observations with infinite normalizer have probability zero by the same integration argument as above.

For boundedly many selected triples the sum of these errors vanishes. The approximate kernel depends only on the observed marks, so forgetting the revealed information preserves the expected TV bound by convexity. Sending the count cutoff to infinity and $\varepsilon$ to zero proves the claim of asymptotic conditional independence for the chosen window under the **full photograph**. This argument also explains why simply conditioning on the exact locations of the two neighboring cars would generally give too much information.

## 3. Transferring the Bayes problem

Here it is convenient to use total variation on point patterns of marks in a bounded window, omitting the macroscopic position. This avoids any continuity assumption on a posterior function. Work at time $R=(3/2)\log L$. With probability tending to one, the exact small-width centers in this window are precisely the fills of the corresponding active one-car gaps at $R$, by the early-center exclusion in the companion paper. In the stationary line, per unit of left-anchor location the active width $w$ has intensity $B_0(R)e^{-Rw}dw$, where $B_0(R)\to c$. A uniform split of the gap then gives, after integrating over the street,

$$
 \frac{LB_0(R)}M e^{-Rr/M}\frac{d\alpha\,d\beta}{r}.
$$

On bounded $r$ windows this converges in total variation to $d\mu$. For bins the left-anchor phase integrated over an interval is uniform except for at most two partial bins, with TV error $O(d_L/\text{interval length})$. This calculation uses only first moments. Independence of marks at different points follows from the rare-block argument. For additive errors the three errors for one such split have their original i.i.d. laws.

In more detail, use square-root blocks, logarithmic buffers and independent stationary copies as in the proof of the width limit. Locate each point at its left anchor. Assign noise to the rods independently, for instance as independent marks on accepted proposals. The probability of any discrepancy in the retained interiors tends to zero by the separating tiles and the early-center exclusion. Expected lost stationary counts in the buffers vanish, and the wall terms vanish by the same anchor bounds. On a bounded width window the sum of the block second factorial moments tends to zero and so does the sum of squared block means. A block process of mean $b$ can be compared in TV to a Poisson process of the same intensity measure at cost at most $C(b^2+\mathbb E N(N-1))$, with $N$ its count. To see this compare masses of zero points, singleton measures and the remaining masses. This gives a TV Poisson approximation with the integrated intensity above for **any** retained measurement marks. Shared-anchor noise between different gaps only affects the discarded multiple-point terms.

Attach fresh independent clocks from the finite-parameter kernels of Section 1 to the observed marks. By contraction of TV, the resulting pattern may now be compared with the marked Poisson experiment at the finite parameters. On each bounded window the corresponding joint intensities of marks and clocks converge in TV. For bins this follows from (1) by dominated convergence on the latent finite measure, since floor discontinuities have zero phase measure. Take $H$ off the limiting observed-sum atoms. For additive errors, the latent density in $\alpha,\beta,s$ after attaching a scaled clock is $e^{-rs}$ on the positive quadrant with $s>0$. Truncate to $r\le H+C+1$ and extend by zero. It is integrable, and translation of its first two coordinates by $\lambda_L D$ converges in $L^1$ to translation by $\lambda D$ for each bounded $D$. Average over $D$, then restrict the measured sum. This works for arbitrary bounded error laws.

The Bayes success for a finite set of candidates, scored as zero if empty, changes by at most the joint TV error because it is a supremum of expected rewards in $[0,1]$. One may order points by their observed marks with independent random tie labels. The limiting product rule is symmetric in equal marks, and after the conditional approximation no other labels or features can improve this reward. Replacing the true winner by the winner among the candidates costs at most the probability that the true winner lies outside. First require a time above some $m>0$ in scaled units. The limiting mean number of such points with $r>H-C$ is $e^{-m(H-C)}/m$, and the limiting probability that all times are at most $m$ is $e^{-1/m}$. The companion paper gives the finite-street upper bounds in these limits. Sending $H$ to infinity and then $m$ to zero proves (3), with the same reasoning for the limiting experiment.

## 4. Strict loss at finite resolution

In the exact experiment the smallest $r$ uniquely maximizes conditional winning probability almost surely. Swapping the times of any two distinct rates gives a strict density inequality on the ordered region. The infinitely many remaining competitors have positive probability of all falling below any fixed positive time, almost surely in their rates, by summability of the exponential tails. Thus any observation leaving the index of the minimum ambiguous with positive probability gives strict loss by conditioning. An optimal observed selector exists by (3). The observed success is positive since the conditional winning probabilities sum to one.

For bins, take two points of any fixed positive-mass class and exclude all other points with observed sums below a sufficiently high fixed cutoff. This event has positive probability, and the two rates have the same nondegenerate continuous posterior and must include the minimum. For nonconstant bounded additive errors and $\lambda>0$, take two marks in a small common rectangle with both coordinates larger than the entire error range in (2). All error values are then admissible, and $E_+-E_-$ has two separated positive-mass ranges. Choose the rectangle small enough to allow either ordering of the two rates, and again exclude all competing marks up to a sufficiently high cutoff. Consequently either channel at positive finite scale, except constant additive noise, gives strictly less than the exact success $S_0=0.5552284587\ldots$.

At $Md_L\to0$ the observed order of the two smallest widths is correct with high probability, by the diffuse exact-width limit and the uniform perturbation bound. More precisely the smallest-width label is unchanged if the first two rates are separated by more than twice the uniform perturbation size. Data processing and the exact-layout rule give convergence to $S_0$.

## 5. When two equal rounded spans exchange priority

At aligned phase $\theta=0$ there is a simple priority rule. Prefer smaller $m+n$. At the same sum prefer both increments positive to one zero increment. Break all remaining ties arbitrarily. To verify this set $z=r/\lambda$, $j=m+n$ and $b=z-j$. Integrating phases shows the posterior density of $z$ is proportional to $W(z)/z$, where

$$
\begin{array}{c|c}
 (m,n) & W(z)\\\hline
 (0,0)&z(1-z)\mathbf1_{0<z<1}\\
 (0,j),(j,0),\ j\ge1 &(1-|b|)_+(1+b)/2\\
 m,n\ge1 &(1-|b|)_+
\end{array}
$$

Indeed at fixed endpoint phases with difference $b$, the middle phase is unrestricted for two positive increments. With a single zero its available length averages to $(1+b)/2$, and for two zeros it has length $z$. At fixed positive sum the ratio of the edge density to the interior density increases with $z$. On the overlap of an edge class of sum $j\ge1$ and an interior class of sum $j+1$, the ratio of the latter to the former is proportional to $2b/(1-b^2)$ for $0<b<1$. The corresponding ratio between $(0,1)$ and $(0,0)$ is proportional to $z/[2(1-z)]$. The supports move to the right. This proves the stated order by monotone likelihood ratios and hence stochastic order. A stochastically larger clock has at least as high a chance to win as the smaller one against independent opponents. One can replace the larger one by an independent copy of the smaller, making their winning probabilities equal and only decreasing the difference.

For phases sufficiently close to one from below, **no fixed priority order of local marks** works even in the limiting experiment. Here is a proof of a reversal with only three distinct types. Fix $\lambda>0$, put $\theta=1-\epsilon$, and compare $A=(1,1)$ and $B=(0,2)$. Both have the same rounded span. Use clock units $\lambda T$ so that the conditional rate is $z=r/\lambda$.

For $A$, as $\epsilon\downarrow0$ the posterior rate converges to the density $2(1-z)$ on $(0,1)$. In the three bin phases $l,m',h'$ at left, middle and right, one has $z=2\epsilon+h'-l$ and $l-\epsilon<m'<h'+\epsilon$. The available middle length is at most $z$ on the allowed region, so division by $z$ is harmless and dominated convergence gives this limit. For every fixed small $\epsilon>0$ its density is bounded below by a positive constant near zero. For example take $l\in[1/3,2/3]$ and $h'=l-2\epsilon+z$, which gives a middle interval of length $z$ for sufficiently small $z$.

For $B$ the range is $0<l<\epsilon$, $1-\epsilon+l<m'<1$, $0<h'<1$, and $z=2\epsilon+h'-l\ge\epsilon$. Its unnormalized mass is

$$
 \int_0^\epsilon(\epsilon-l)\log\frac{1+2\epsilon-l}{2\epsilon-l}\,dl
 \asymp \epsilon^2\log(1/\epsilon).
$$

The part with $z$ bounded away from zero costs $O(\epsilon^2)$. Thus its rate tends to zero in probability. In a race containing just $A,B$, the probability that $B$ wins tends to one. Fix a sufficiently small positive $\epsilon$ so that $B$ strictly wins this comparison.

Now add $N$ copies of $C=(2,2)$. Their rates lie in $[1,4]$ for small $\epsilon$. At time $(\log N)/8$ the probability all $C$ clocks have ended is at most $e^{-\sqrt N}$. Hence the winning probability of $B$ is at most $N^{-\epsilon/8}+e^{-\sqrt N}$. Each $C$ wins with probability at most $1/N$. At time $2\log N$ the chance that all $C$ and $B$ clocks have ended tends to one, and $A$ survives with probability at least a constant times $1/\log N$. For large finite $N$ the unique best choice is therefore $A$.

Both comparisons persist with positive probability in the full process. Specify exactly the stated counts of these marks and zero other marks up to a sufficiently high observed-sum cutoff. These are positive-probability events by the Poisson law. The conditional probability given all marks that any remaining point beats the finite list can be made smaller than the strict comparison margins on a positive-probability set. Indeed its expectation given just the counts below the cutoff is bounded by the probability the finite list ends below time $m$ plus the expected number of omitted clocks above $m$. Choose $m$ small, then the cutoff large, and use Markov's inequality. This establishes the reversal even with one copy each of $A$ and $B$ in both cases. It rules out fixed local priorities with context-independent tie breaking.

### A rational three-candidate witness

At $\theta=961/1000$ the reversal already occurs between the lists $A,B$ and $A,A,B$. The independent certificate [reversal.py](checks/reversal.py) uses exact rational arithmetic and gives

$$
 0.5019312\le \Pr(B\text{ beats } A)\le0.5019313,\qquad
 0.3313553\le \Pr(B\text{ beats both } A)\le0.3313584.
$$

The second probability is strictly below $1/3$. Each copy of $A$ therefore outscores $B$ in the larger list. The same cutoff argument as above embeds these comparisons in the full Poisson process. The posterior laws also depend on the two individual increments, so reporting only their sum loses information. For instance in a two-point window with these two equal spans the ordered marks $A,B$ and $B,A$ both have positive conditional probability and the optimal choices are strict and different. With the high cutoff one can condition also on the same remaining observed marks, since the omitted-tail bound can hold for both choices at once. Even granting the full marks outside that window cannot remove the local loss. This proves strict loss for the additional coarsening to sums **in the limiting experiment**.

Here is the mathematical basis for the certificate. Set $e=39/1000$, $R=1+2e$, $z=r/\lambda$ and $L(z)=1-|z-2e|$ on $0<z<R$. Integration of the three phases gives the unnormalized densities $W_A(z)/z,W_B(z)/z$ with

$$
 2W_B(z)=
 \begin{cases}
 0&0<z<e,\\
 (z-e)^2&e\le z<2e,\\
 e^2&2e\le z<1+e,\\
 e^2-(z-1-e)^2&1+e\le z<R,
 \end{cases}
 \qquad W_A(z)=zL(z)-2W_B(z).
$$

Indeed at fixed $z$ the left phase $l$ ranges over $[0,1]\cap[2e-z,1+2e-z]$. The length of the middle-phase interval for $B$ is $(e-l)_+$. For $A$ it is $z$ with losses at the two boundaries, each having the same integrated size as the $B$ term by reflection. For independent posterior rates $b$ of type $B$ and $a_i$ of type $A$ write $U_j=\mathbb E[b/(b+\sum_{i=1}^j a_i)]$. The required probabilities are $1-U_1$ and $1-2U_1+U_2$ by expanding the product of the competing clock distribution functions.

The code expands the reciprocal with ratio $1-(b+\sum a_i)/((j+1)R)$, keeping 1050 terms. After multiplication by the numerator the omitted amount is at most $(1-e/((j+1)R))^{1050}$. The moments of this nonnegative ratio are binomial convolutions of single-rate moments, with the $b/R$ weight included. To integrate $W_B/z$ use its mass and subtract the geometric telescoping sum for $1-(1-z/R)^k$. Only the original mass requires logarithms, enclosed by the positive inverse hyperbolic tangent series with a geometric tail bound. The remaining polynomial integrations are rational. Convolutions round their interval endpoints outwards on a grid of step $10^{-28}$. Run `python3 checks/reversal.py` with assertions enabled.

## 6. Phase tuning changes the coarse-bin exponent

This section concerns the limiting function $S(\lambda,\theta)$ in (3) for bins, taking $\lambda\to\infty$ **after** the parking limit. Put

$$
 j=\lfloor2\theta\rfloor,\qquad
 \delta=1-\{2\theta\},\qquad
 H(x)=\frac{1-e^{-x}}{x},\quad H(0)=1 .
$$

Uniformly in phase,

$$
 S(\lambda,\theta)=\delta H(\lambda\delta^2/2)+O(1/\lambda).
 \tag{5}
$$

In particular every fixed phase has success of order $1/\lambda$, whereas optimizing the phase gives

$$
 \sup_\theta S(\lambda,\theta)
 =\frac{2(1-e^{-a_*^2/2})}{a_*\sqrt\lambda}+O(1/\lambda),
 \quad e^{a_*^2/2}=1+a_*^2,\quad a_*>0 .
$$

The positive root is approximately $1.58520$ and the leading coefficient approximately $0.90251$. This follows by differentiating the leading term at $a=\sqrt\lambda\,\delta$. One optimal leading choice is $\theta=(1-a_*/\sqrt\lambda)/2$. The phase in this statement is the fractional number of bin widths in a car length. Translating the whole grid has no such effect.

**Proof.** The lowest possible sum $m+n=j$ has probability

$$
 p(r)=(\delta-r/\lambda)_+
$$

given the true rate $r$, directly from the endpoint formula in (1). It is a single mark if $j=0$, and for $j=1$ the two reflected marks have equal conditional laws by exchanging left and right and reflecting phases. For $\theta=1$ first recode to zero. Thus the class has mean count $A=\lambda\delta^2/2$ and all members are equivalent for winning. A rule choosing one at random when present, and scoring zero otherwise, has success

$$
 B=\int_0^\infty\!\int_0^\infty
 r e^{-rs-1/s} p(r) H\left(A-\int_0^\infty p(v)e^{-vs}\,dv\right)\,dr\,ds . \tag{6}
$$

Indeed insert the winner at rate $r$ and time $s$, require no later point, then average the reciprocal of one plus the remaining number of class members. The latter number is Poisson with the indicated mean. The unweighted density $re^{-rs-1/s}$ is a probability density, with $\mathbb E r=2$ and $1/s$ a unit exponential, by direct integration.

Replacing $p(r)$ outside $H$ by $\delta$ costs at most $2/\lambda$. The correction inside $H$ is at most $\delta/s$. If $A\le1$, the derivative bound $|H'|\le1/2$ gives error at most $\delta^2/2\le1/\lambda$ after multiplication by the outside $\delta$. If $A>1$ and $\delta/s\le A/2$, use $|H'|\le4/A^2$ on the relevant interval, giving at most $4\delta^2/A^2=O(1/\lambda)$. On the exceptional event pay at most $\delta e^{-A/(2\delta)}=O(1/\lambda)$. This proves the approximation for $B$.

For the upper bound, the conditional success of the best rule is at most the per-member score of the lowest class, interpreted as zero when absent, plus the largest score outside. A winning point with either increment at least two has probability $O(1/\lambda)$ uniformly. For a split $\alpha,\beta$ the first increment is at least two with probability at most $\alpha/\lambda$ over the uniform phase. The middle phase is uniform too, giving a further bound $\beta/\lambda$. Average over the winning rate. Of the remaining possible classes, $(1,1)$ has mean count at least a fixed positive multiple of $\lambda$ uniformly in $0\le\theta<1$. Restrict the three phases to small intervals around $0.1,0.5,0.9$. Both scaled gaps divided by $\lambda$ are positive there, and the phase measure has weight $\lambda/z$ with bounded $z=r/\lambda$. Marks $(0,1),(1,0)$ outside the lowest class occur only for $\theta<1/2$ and have the same lower bound by using phases near $0.05,0.75,0.9$ and reflection. Each member of a mark with count $n>0$ scores at most $1/n$, giving $O(1/\lambda)$ in expectation by Poisson concentration. These cases exhaust all other choices and prove (5).

For fixed $\delta>0$ the lower bound of order $1/\lambda$ also follows from (6) on a fixed compact region in $r,s$, using $H(A-\cdots)\ge H(A)$. The $O(1/\lambda)$ remainder in (5) by itself would not prove this lower bound. At alignment, Section 5 shows that the lowest class is always optimal if present, so $S-B\le e^{-\lambda/2}$. In (6) restrict first to $1/s\le\lambda/4$, where $\lambda H$ is bounded by four and tends to two pointwise for $\delta=1$. The omitted contribution after multiplication by $\lambda$ is at most $\lambda e^{-\lambda/4}$. Hence $S(\lambda,0)\sim2/\lambda$.

**Arbitrary coarse sequences.** If $Md_L\to\infty$, the success tends to zero without any phase condition or second-limit interpretation. Refine every bin into $n_L$ equal bins with the same origin, choosing integers $n_L\sim Md_L/B$ for a fixed $B>0$. The original labels are deterministic functions of these refined labels. Along any sequence, extract a convergent refined phase subsequence. By the finite-scale theorem the limsup is at most $\sup_\theta S(B,\theta)$. Send $B$ to infinity using (5). This argument establishes convergence to zero without claiming the uniform finite-street rate in (5).

## 7. Additive noise can give a different coarse limit

Here $d_L\to0$ and $\lambda_L=Md_L\to\infty$. The following effects concern the actual finite streets. The decoder knows the error law and amplitude.

### An absolutely continuous law gives zero

Fix $H$. Give an oracle the task of predicting the winner among all centers with true $r\le H$, scoring zero if this set is empty. Returning to the original task costs at most the probability of missing the winner. Reveal the set of labels, all exact exterior data as in Section 2, and additionally the exact **left** anchor position in each selected triple. The restriction now is on true widths. On the separated and margin events of Section 2 it imposes exactly $\alpha,\beta>0$, $\alpha+\beta\le H$ per triple. To justify this assertion, vary the two remaining positions in each triple over this entire triangle. Both move by $O_H(1/M)$ at most. The exterior gaps stay away from zero and one, so the adjacent centers and the next exterior centers all have widths above the cutoff throughout. Other widths are unchanged. The left anchor and the revealed exterior suffice to check these margins.

Before using the noisy measurements, the same density integration then gives independent triples in expected TV error $o(1)$ with law proportional to $d\alpha\,d\beta/r$ on the triangle and clock $\operatorname{Exp}(r)$. This time the position measure of the two remaining starts is exactly $M^{-2}d\alpha\,d\beta$. In particular all selected times are exchangeable under this approximation. For a fixed count bound, replace the two noisy measurements per triple by measurements with the same noise but taken at offsets $1,2$ from the known anchor. The error in TV vanishes by translation continuity of an $L^1$ error density, since the required translations in noise units have size at most $H/\lambda_L$. Other measurements are conditionally independent of the hidden triple data given the oracle. The count is tight for fixed $H$. The optimal success with this extra information is at most $\mathbb E[\mathbf 1_{N>0}/N]+o(1)$ for $N\sim\operatorname{Poisson}(H)$, taking the ratio as zero at $N=0$. Let $H\to\infty$ and use the winner tail bound. This proves the assertion for every bounded absolutely continuous noise law, without a smoothness requirement.

### A purely atomic law restores the exact success

For a finite list of possible vectors $D'$ of error differences, try correcting every measured pair by $\lambda_L D'$. Keep those corrected pairs inside $[0,H]^2$ and choose the center with smallest corrected sum. Ignore centers within a fixed distance of the walls, which can be determined with a margin from the noisy measurements. This loses no extremal candidate with high probability.

A useful estimate concerns a false correction. The three-rod run density in the bulk, integrated over time, is at most

$$
 C\left((x+y)^{-1}+B(x)B(y)\right).
$$

For a central peak use the first term. For a nonpeak the center costs at most one and each exterior peak costs at most its logarithm. Given a fixed true noise vector $D$ in the intensity integral, a correction by $D'$ landing in $[-1,H+1]^2$ restricts $Mx,My$ to a translated box of bounded size. Its expected count is bounded by

$$
 C_H\left(\frac1{1+\lambda_L\|D-D'\|_\infty}
 +\frac{\log^2 M}{M}\right). \tag{7}
$$

Indeed for a distant displacement that still permits positive gaps at least one scaled gap is large. For bounded displacement the reciprocal sum is locally integrable. The logarithm terms have maximal integrals in boxes adjoining zero. This uses only the one-center noise law, so dependence between overlapping triples is harmless.

For each fixed correction $D'$ the contribution with $D\ne D'$ tends to zero by dominated convergence. For any fixed finite list all its accepted corrections are therefore correct with high probability. When the law is purely atomic choose the list to contain the true difference vector with arbitrarily high probability. This applies to the exact smallest-width center as its index depends only on parking and its three errors are fresh independent draws. With high probability its true scaled width is also below $H$ for large $H$. The decoder then agrees with the exact rule. Data processing gives the matching upper bound $S_0$.

For a nonconstant purely atomic law this gives a strict dip at every finite positive resolution scale and recovery at the two ends. Noise level alone need not order the information in additive measurements.

### An atomless singular law with no universal coarse limit

Let $a_j=2^{-2^j}$ for $j\ge1$ and $E=\sum_{j\ge1}a_j B_j$ with independent fair bits $B_j$. This bounded law is atomless since the sequence is uniquely recoverable, and singular since the total lengths of the $2^n$ prefix intervals tend to zero. Use independent copies at each rod.

Choose $\lambda_n=(a_na_{n+1})^{-1/2}$ and streets growing fast enough that $d_n=\lambda_n/M_n\to0$ and $8^n\log^2 M_n/M_n\to0$. Try the at most $8^n$ distinct difference vectors of three $n$-bit prefixes. Distinct such vectors have separation at least $a_n$, since the coefficients are integral multiples of $a_n$. The true vector is within $O(a_{n+1})$ of its prefix. With tolerance $O(\lambda_n a_{n+1})=o(1)$ in the corrected box, (7) bounds the expected number of wrong-prefix successes by

$$
 O_H\left(\frac{8^n}{\lambda_n a_n}
 +\frac{8^n\log^2 M_n}{M_n}\right)=o(1).
$$

Correct-prefix sums have vanishing error. The exact two smallest widths are separated on this scale in probability by their limiting diffuse law. Thus the best success tends to $S_0$ after the usual width truncation.

In contrast choose $\lambda'_n=1/a_n$, still with $d'_n=\lambda'_n/M'_n\to0$. Reveal all bits of the measurement errors except the $n$th at every rod. Subtracting the known offsets leaves exactly a finite-scale independent fair-bit channel at scaled noise one. The revealed bits are independent of this remaining problem. Section 4 gives a limsup strictly below $S_0$ even for this more informative experiment. Interlacing the two street sequences produces a single bounded atomless law with no common coarse limit. This example also distinguishes singular measurements from both continuous-density and discrete measurements.
