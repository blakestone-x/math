# How many calibration samples reveal a rare thermal excursion?

A variance bound and a short run of small displacements can give very different impressions of switch quality. We derive a sharp sample requirement for one explicit test specification. A calibration screen should pass every bounded displacement law in a reference class with certainty. It should pass a law with a prescribed excess entropy penalty with probability at most $\alpha$. The sample cost scales as $\delta^{-2}$, with a constant that can be unexpectedly large. At one illustrative operating point the requirement exceeds **412 million independent samples** for a 0.001 relative Carnot deficit and a 5% probability of missing the specified defect.

The result assumes direct, exact, independent observations of the displacement, a fixed law during the test and a known RMS upper bound. It is a statement about screening the leading entropy penalty in the [common-shift model](resolution.md). It does not certify a finite-deficit efficiency from a finite sample.

## 1. The observable that matters to the engine

At fixed bias $v>0$ use the notation of the calibration theorem. In particular $\lambda=T_Hv\delta/(1-\delta)$, $\mathbb E Z=0$, $\mathbb E Z^2\le s^2$ with $s>0$. Write
$$
 r(Y)=k_v(Y)/k_v(0),\qquad H_\lambda=\mathbb E[Z^2r(\lambda Z)].
$$
For the exact nearby probe equilibria of a fixed scaled nominal profile with finite second moment, Section 3 of that theorem gives the stronger equality
$$
 \frac{D}{2k\lambda^3 A}=(m+b)^2+\sigma^2+H_\lambda+o(1)
$$
uniformly over the allowed laws. Indeed, in its last $Z^2$ term replace $k_v(\lambda(y+b+Z))$ by $k_v(\lambda Z)$. The integrated error is bounded by a constant times $\lambda s^2\int |y+b|W(y)dy$. Thus $H_\lambda$ is the relevant contribution of noise to leading entropy, even when the standardized law changes with deficit.

## 2. A sharp test with no false alarms on the reference class

Fix a number $B\ge s$ independent of $\lambda$. A screen observing $N$ independent copies of $Z$ must pass with probability one for every admissible law supported in $[-B,B]$. For every admissible law with
$$
 H_\lambda\ge s^2(1+d),\qquad 0<d<\Lambda(v)-1 ,
$$
it must pass with probability at most $\alpha\in(0,1)$. The reference and defect classes are disjoint for small $\lambda$.

Here $d$ measures an excess in the entropy penalty. The pole count does not enter this screening problem. Let $a(t)=r(-t)-1$ for $t>0$. It increases to $a_*=\Lambda(v)-1$ at $t_*$ and then decreases, crossing zero once. Let $t_B$ maximize $t^2 a(t)$ on $t>0$. This maximizer is unique and independent of the reference cutoff $B$. Define $B_*=t_B^2a(t_B)$, $d_B=a(t_B)$. For $d_B<d<a_*$ let $t_d\in(t_*,t_B)$ solve $a(t_d)=d$. Put
$$
 C(d)=\begin{cases}
 d/B_* & 0\le d\le d_B,\\
 1/t_d^2 & d_B<d<a_* .
 \end{cases}
$$

**Proposed screening theorem.** The minimum sample count satisfies
$$
 \boxed{\displaystyle
 N_{\min}\sim\frac{\log(1/\alpha)}{\lambda^2s^2 C(d)} .}
 \tag{1}
$$
The optimal test is simply to pass if every observation lies in $[-B,B]$. The hard cases need only one exceptional negative displacement and a core of at most two points. For smaller excesses the hardest thermal shift $-t_B$ is farther from the crossing than the shift $-t_*$ that maximizes loss per unit variance. It maximizes the excess loss **per outlier**.

Here the requirement of certain passage for the whole bounded class matters. For each vector of observations in $[-B,B]^N$ some centered reference law gives that vector strictly positive probability. For example place a sufficiently small positive weight at every observed point and its negative, then put the rest at zero. Thus even a randomized test must pass every such vector with certainty. Rejecting all remaining vectors minimizes the miss probability simultaneously at every alternative. Denoting the infimum of the outlier probability $\Pr(|Z|>B)$ over the defect class by $p_\lambda$, the worst probability of passing is $(1-p_\lambda)^N$. It suffices to show $p_\lambda\sim\lambda^2s^2 C(d)$.

## 3. Why the lower convex envelope needs only one chord

The calibration theorem gives strict increase then strict decrease of $a$ about $t_*$. Put $k=k_v(0)$ and
$$
 f(t)=F(v-\beta_C t)-F(v-\beta_Ht),\qquad
 1+a(t)=f(t)/(kt).
$$
We claim that $L(t)=-t^3a'(t)$ has positive derivative whenever $t>t_*$ and
$$
 e(t)=-\frac{t a'(t)}{1+a(t)}<2.
$$
For $t_*<t\le v/\beta_H$ the interval of logits straddles zero, so $f''<0$. Also $tf'-f<0$. Thus $-kL'=t^2 f''+tf'-f<0$. For $t\ge v/\beta_H$, the function $f$ is log concave in $\log t$. Indeed
$$
 f(t)=\int_{\log(\beta_Ht)}^{\log(\beta_Ct)}
           j(u)du,\qquad j(u)=e^u g(v-e^u).
$$
For $u\ge\log v$ the logarithmic derivative $1+e^u\tanh((v-e^u)/2)$ is decreasing. The derivative of $\log f$ in $\log t$ is the average of this decreasing function with weights $j$ on the moving interval. It decreases as the interval moves right, because lower values of $u$ leave the interval and higher ones enter. Hence $e(t)=1-tf'/f$ is nondecreasing there. The identity $L=t^2(1+a)e$ gives $L'>0$ wherever $0<e<2$. This proves the claim.

The function $t^2a(t)$ increases up to $t_*$ and is eventually negative. At any stationary point with $t>t_*$ and $a>0$, the relation $ta'=-2a$ gives $e=2a/(1+a)<2$. The second derivative of $t^2a$ there is $3ta'+t^2a''=-L'/t<0$. Thus there is exactly one such stationary point $t_B$, the unique global maximum. On $(t_*,t_B]$ we have $e\le2a/(1+a)<2$. Consequently $1/t^2$, viewed as a function of $a$ on this descending branch, is strictly convex. Its derivative is $2/L(t)$, increasing with $a$ since $L'>0$ and $a'<0$. At $t_B$ this derivative equals $1/B_*$. Hence $C$ is continuous, increasing and convex, extending continuously to $C(a_*)=1/t_*^2$.

For every nonzero thermal displacement $Y$,
$$
 C([r(Y)-1]_+)\le Y^{-2}. \tag{2}
$$
For $Y>0$ there is no excess. For $Y<0$ the linear part of the bound follows by the maximum defining $B_*$. On the remaining part $-Y$ is at most the larger of the two solutions of $a(t)=r(Y)-1$, giving (2). Equality occurs at a single adverse temperature-scale shift for each point of the curved branch.

## 4. From the envelope to a probability

Let $\epsilon_\lambda=\max_{|Y|\le\lambda B}|r(Y)-1|=O(\lambda)$. Under an admissible defect law take the subprobability measure on thermal excursions $Y=\lambda Z$ with weights $Z^2/s^2$ restricted to $|Z|>B$. Complete it to a probability by assigning the remaining weight zero excess and zero cost. The mean positive excess $[r(Y)-1]_+$ is at least $d-\epsilon_\lambda$, since the core contributes at most $s^2\epsilon_\lambda$ beyond the ordinary second moment. By (2) and Jensen,
$$
 \frac{\Pr(|Z|>B)}{\lambda^2s^2}
 \ge C([d-\epsilon_\lambda]_+).
$$

Conversely take $d<d'<a_*$. For $d'\le d_B$ use $t=t_B$ and $\eta=d'/d_B$. For $d'>d_B$ use $t=t_{d'}$ and $\eta=1$. If $\eta<1$, put mass $p=\eta\lambda^2s^2/t^2$ at $Z=-t/\lambda$. Use the remaining mass at $\pm s\sqrt{(1-\eta)/(1-p)}$ with weights chosen to center the distribution. This is possible for sufficiently small $\lambda$ since the required conditional mean is $O(\lambda)$, and both core points have absolute value at most $s$. The second moment is exactly $s^2$. For $\eta=1$ take the centered two-point law at $-t/\lambda,s^2\lambda/t$, with outlier probability $\lambda^2s^2/(t^2+\lambda^2s^2)$. Both constructions have
$$
 \Pr(|Z|>B)\sim\lambda^2s^2 C(d'),\qquad
 H_\lambda/s^2\to1+d'.
$$
Letting $d'$ decrease to $d$ proves (1).

## 5. Bounds for a finite experiment

Take $T_H=2$, $T_C=1$, $v=v_*$, $s=0.15$, $B=0.30$, $d=1$ and $\alpha=0.05$. Here $t_*\approx4.15010$ while $t_B\approx5.77576$, $d_B\approx3.92771$ and $B_*\approx131.02595$. The leading count is approximately $414.53/\delta^2$.

At $\delta=0.001$ the [rational check](screen.py) proves
$$
 412\,000\,000<N_{\min}\le415\,000\,000 .
$$
In detail, $|\partial_Y\log k_v(Y)|\le\beta_C$ gives $\epsilon_\lambda\le e^{\lambda B}-1<0.002$ using $e^x\le1/(1-x)$ for $0\le x<1$. Therefore the lower bound on outlier probability uses $d-0.002$. For an upper bound use the construction above with $d'=1.002$. Its outlier weight is exactly $\lambda^2s^2d'/B_*$, and its penalty strictly exceeds the required level because the core can lose less than $0.002s^2$. The rational calculation brackets $t_B$ by the sign of $f+t f'-2kt$, checks centering is possible, and uses $p\le-\log(1-p)\le p/(1-p)$ to bound the count. The sample figure is for these particular reference and defect classes. Calibration that directly constrains the physical support or mechanisms behind the noise can change the inference problem entirely.

### The cost of detecting smaller defects

![](sampling.png)

The plot gives the asymptotic sample count multiplied by $\delta^2$ for this example as the minimum detectable excess $d$ varies. For $d\le d_B$, reducing the required excess makes the hardest outlier proportionally rarer. The sample count therefore grows like $1/d$. For $d>d_B$, the outlier consumes the whole variance budget to leading order. Its displacement moves closer to the crossing as $d$ approaches $a_*$. The plotted leading coefficient uses (1). Only the finite experiment above has the stated exact integer bounds.

## 6. If false alarms are allowed

There is also a direct estimator with a uniform finite-sample bound. Define $R=\max_Y Y^2r(Y)<\infty$ by the exponential Fermi tails. The variables $X=Z^2r(\lambda Z)$ lie in $[0,R/\lambda^2]$ and have variance at most $Rs^2\Lambda(v)/\lambda^2$. For independent samples the empirical mean $\overline X$ obeys the standard Bernstein inequality
$$
 \Pr(|\overline X-H_\lambda|\ge\varepsilon)
 \le2\exp\left(\frac{-N\lambda^2\varepsilon^2}
                       {2R(s^2\Lambda(v)+\varepsilon/3)}\right).
$$
This gives a sample count of order $\lambda^{-2}$ at any fixed accuracy and confidence, without a bound on displacement support or a fourth moment.

The order cannot generally improve for fixed nontrivial confidence. Compare the noiseless law with an alternative placing equal probabilities $p/2$ at $Z=\pm t/\lambda$ and the remaining probability at zero, where $p=\lambda^2s^2/t^2$ and $t>0$ is fixed. Its penalty is $s^2(r(t)+r(-t))/2>0$, independent of $\lambda$. If $N=o(\lambda^{-2})$, the all-zero sample has probability tending to one under both laws. Hence uniform estimation to less than half this separation with failure probability below $1/2$ by a fixed margin is impossible at that smaller order. This last argument concerns estimation on the entire RMS class and does not impose the certain-passage condition of Section 2.

For the [exact sample calculation](screen.txt), run `python3 -B screen.py` with the sibling matched-heat and elliptic folders present, or supply their parent as the first argument. It reuses the rational calibration checks and encloses $\log20=4\log2+\log(5/4)$ with the positive inverse hyperbolic tangent series and a geometric remainder.
