# An exact pulse counter and the cost of its reading

A local rule can turn the outcomes of repeated quantum tests into an integer number of ticks. It need not know a coordinate system, the success probability or any future part of the route. The cost of the readout depends critically on what the instrument can ask. This supplement proves an optimum for a restricted interface that returns a single classical yes or no per trial.

## 1. What the device receives

For each step of a prescribed route, suppose the device can repeat a two-outcome measurement with the same unknown effect $0\le E\le I$ on a complex two-level system. Effects here are positive Hermitian matrices. If successive records are $A\le B$, a possible choice is $E=B-A$. Repeating the difference measurement is an extra operational assumption. Independent black boxes for $A$ and $B$ do not automatically supply such a device. A joint measurement whose disjoint outcomes have effects $A,B-A,I-B$ does supply it.

Prepare a fresh antisymmetric pair $|\psi^-\rangle=(|01\rangle-|10\rangle)/\sqrt2$ and test each half with the same effect. Report one bit indicating success on both halves. The joint outcome has probability

$$
p=\langle\psi^-|E\otimes E|\psi^-\rangle
=E_{00}E_{11}-E_{01}E_{10}=\det E.
$$

The two halves are correlated. Independence applies across fresh pairs. For a complex $r$-level system the normalized totally antisymmetric state on $r$ copies gives $p=\det E$ in the same way. In the eigenbasis of $E$ every term of the antisymmetric vector acquires the product of the eigenvalues. A change of basis preserves the one-dimensional antisymmetric subspace.

The classical pulse counter below only gets this last bit. It targets a count $M$ of law $\mathrm{Poisson}(\lambda p^{1/r})$ with fixed gain $\lambda>0$. The determinant root is selected by the requirement that straight subdivision multiply the mean linearly. Indeed if the mean is a function $g(p)$ and is additive along rays with independent increments, then $h(t)=g(t^r)$ obeys $h(s+t)=h(s)+h(t)$ on $[0,1]$ for $s+t\le1$. Nonnegativity gives monotonicity. Rational approximation gives $h(t)=th(1)$. This argument fixes the mean within the stated interface. It does not choose $r$ or require Poisson statistics.

## 2. A simple implementation

For $0<\alpha\le1$, draw an independent Poisson number of requests of mean $\lambda$. For each request, make fresh $p$-trials until success, emitting one pulse on success. After the $n$th failure abandon this request with probability $\alpha/n$ and emit nothing. No later decision changes a completed request.

The probability of reaching trial $n+1$ is $(1-p)^n\prod_{i=1}^n(1-\alpha/i)$. The sum over $n\ge0$ is the binomial series $p^{\alpha-1}$ for $p>0$. This is the expected number of trials. Multiplication by $p$ gives pulse probability $p^\alpha$. The product without the $(1-p)^n$ factor goes to zero, giving almost sure termination also at zero. Independent thinning of the Poisson request count gives the required law. The mean total number of trials is $\lambda p^{\alpha-1}$.

This use of a power factory follows [Mendo, Theorems 1–2 and equation (9)](https://arxiv.org/pdf/1612.08923#page=5). The simple construction needlessly handles each output pulse separately. The following optimum concerns simulation of the entire count.

## 3. Sharp theorem for a classical binary interface

Fix $0<\alpha\le1$ and $\lambda>0$. Consider algorithms using independent Bernoulli trials of the same unknown parameter $p$ and arbitrary independent auxiliary randomness. The stopping and output rules are the same for every $p$. Require almost sure termination and exact output $M\sim\mathrm{Poisson}(\lambda p^\alpha)$ for every $0<p\le1$. Only the number $T$ of Bernoulli queries is charged. For computable implementation one can take positive rational $\lambda,\alpha$. General real constants below can be interpreted as specified transition probabilities with exact auxiliary sampling.

**Theorem.** One algorithm simultaneously attains the minimum for every $p>0$,

$$
\min \mathbb E_p T = \frac{\mathbb E_p\lceil\alpha M\rceil}{p}.
$$

It also works at $p=0$. For $\alpha<1$ every exact algorithm terminating at zero has infinite expected cost there. For $\alpha=1/2$, setting $\mu=\lambda\sqrt p$ gives

$$
\min\mathbb E_p T=\frac{1}{p}\left(\frac{\mu}{2}+\frac{1-e^{-2\mu}}4\right).
$$

Indeed $\lceil M/2\rceil=(M+\mathbf1_{\{M\ \mathrm{odd}\}})/2$ and $\mathbb E(-1)^M=e^{-2\mu}$. The last expression approaches half the simple implementation's cost at high gain for fixed $p$.

### Lower bound

A finite input string with $j$ successes and $f$ failures on which the algorithm stops and returns $m$ has probability $c p^j(1-p)^f$, where $c$ depends on the auxiliary decisions alone. If $c>0$, this term cannot exceed $\Pr_p(M=m)=O(p^{\alpha m})$ as $p\downarrow0$. Therefore $j\ge\lceil\alpha m\rceil$. There are only countably many finite strings and output labels. Almost surely the total successes $J$ satisfy $J\ge\lceil\alpha M\rceil$. The decision to request trial $i$ is independent of its fresh bit. Summing nonnegative expectations gives $\mathbb E J=p\mathbb E T$, even if the expectation is infinite.

At $p=0$ any correct algorithm emits zero almost surely. Couple its auxiliary randomness to a positive-$p$ run. A positive count requires some success before the zero-input run would have stopped. The probability of that is at most $p\mathbb E_0T$. But $1-e^{-\lambda p^\alpha}$ divided by $p$ is unbounded near zero when $\alpha<1$.

### Construction attaining the bound

Set $z=1-p$, let $P_m=e^{-\lambda p^\alpha}(\lambda p^\alpha)^m/m!$ and put $k_j=\lfloor j/\alpha\rfloor+1$ for $j\ge0$. For each $j$ use the following series in $z$ around zero.

$$
S_{j,m}(z)=P_m/p^j\quad(\lceil\alpha m\rceil=j),\qquad
S_j=\sum_{\lceil\alpha m\rceil=j}S_{j,m},\qquad
G_j(z)=\frac{\Pr_p(M\ge k_j)}{p^{j+1}} .
$$

Every coefficient is nonnegative. For the stop series this follows from $\alpha m-j\le0$ and

$$
e^{-u(1-z)^\alpha}=e^{-u}\exp\{u[1-(1-z)^\alpha]\}\qquad(u\ge0).
$$

The bracket has nonnegative coefficients by the binomial series. For the query series, differentiating the Poisson upper tail with respect to its mean and integrating from zero gives

$$
G_j(z)=\frac{\lambda^{k_j}}{(k_j-1)!}
(1-z)^{\alpha k_j-j-1}
\int_0^1 t^{k_j-1}\exp[-\lambda t(1-z)^\alpha]\,dt .
$$

Here $-1<\alpha k_j-j-1\le0$. Both factors have nonnegative coefficients. These expansions converge for $|z|<1$. Splitting the upper tails into the next output group and its remainder gives

$$
1+zG_0=S_0+G_0,\qquad G_{j-1}+zG_j=S_j+G_j\quad(j\ge1).
$$

At a state with $j$ successes and $f$ failures assign the following relative weights.

* Stop with output $m$ using weight $[z^f]S_{j,m}$, for each $m$ in group $j$.
* Request a fresh trial using weight $[z^f]G_j$. On success increase $j$ by one, otherwise increase $f$ by one.

Normalize by the sum. States of zero total weight are unreachable. These weights do not depend on $p$. For rational inputs they can be computed to arbitrarily high precision from the series for $S_{j,m}$ and the recursions above. Comparing an auxiliary uniform number against successively refined cumulative probabilities terminates almost surely. Numerical cancellation can require high precision. Charge no auxiliary computation to the stated query bound.

Start at $(0,0)$. Induction on $j+f$ gives incoming probability

$$
p^j z^f [z^f](S_j+G_j).
$$

The term from a preceding success uses $G_{j-1}$, the term from a preceding failure uses $zG_j$, and the initial state uses the constant one. The displayed identities are exactly the required recurrence. The mass stopping with output $m$ sums over $f$ to $p^jS_{j,m}(1-p)=P_m$, so termination is almost sure. At $p=0$ only the first row is used. Its stop coefficients sum to $\lim_{z\uparrow1}S_0(z)=1$ by nonnegativity. Every terminal path uses exactly $\lceil\alpha M\rceil$ successes, establishing equality.

## 4. What it reads and what it costs

For qubit increments $E_i$, use $\alpha=1/2$ and write $d_i=\sqrt{\det E_i}$. For a fixed route of finitely many increments with fresh randomness the counts add to a Poisson variable of mean $\lambda L$, where $L=\sum_i d_i$. The reading divided by $\lambda$ has mean $L$ and variance $L/\lambda$. Replacing any $E$ by a sequence $c_i E$ with nonnegative coefficients summing to one preserves the entire count distribution. The same law of total count under independent reruns does not imply identical realized counts. A coupling consistent on any fixed family of straight refinements is obtained by distributing a parent's pulses multinomially among the pieces with probabilities $c_i$.

If future increments are chosen using previous counts, conditioning on the whole selected route can bias the counts. For a bounded number of steps, the accumulated difference between the scaled count and the sum of the predictable $d_i$ is a martingale with mean squared error $\mathbb E L/\lambda$ by orthogonality of successive errors, provided each new measurement uses independent randomness.

Writing $E=t I+\mathbf x\cdot\boldsymbol\sigma$ gives $d=\sqrt{t^2-\|\mathbf x\|^2}$. If the increments come from a continuously differentiable increasing matrix path $A(s)$ with $0\le A(s)\le I$, the sums $L$ converge under vanishing mesh to $\int\sqrt{\det A'(s)}\,ds$. Indeed each interval contributes its parameter width times the determinant root of the interval average derivative. The derivative is uniformly continuous on a compact interval and the determinant root is continuous even on the boundary of the cone. The parameter labels the path and may be reparametrized monotonically.

A resource obstruction accompanies this result. Split a positive definite step $E$ of duration $d$ into $n$ equal parts. The success probability per part is $d^2/n^2$. At fixed gain the optimal expected **stagewise** query cost, if each part must be read by a fresh universal factory with access only to its own bit source, is asymptotic to $\lambda n^2/d$. If the device is told that all parts lie on one ray and can instead query the whole effect, it can generate one total count and distribute its pulses as above. That extra interface evades the stagewise cost. A classical determinant bit also discards information about individual outcomes. This theorem gives no lower bound for coherent access to the original quantum devices or for approximate clocks.

The scheme supplies a readout with local input and no lookahead. It presumes repeatable access, a stable effect, fresh preparations and an independent gain convention. It does not explain how the instrument's own operations are paid for in the same event network, or why the network would produce these increments in nature.

### Even a single final count can require quadratic work

Suppose an algorithm may query the individual unknown determinant coins in any adaptive order, with full access to future sources. It must work on all admissible lists of increments and has no further information about those increments. In particular it must work if any one increment is replaced by zero, still an admissible list for a route with $\sum_i E_i\le I$. It can still ask about all the other increments. There is no coin for a sum of effects.

Suppose only the final output law $\mathrm{Poisson}(\lambda L)$ is required. Fix an index $i$ with $d_i>0$ and couple the algorithm to a run where the $i$th coin always fails. Use the same auxiliary randomness and the same streams for all other coins. The two records coincide until an $i$-success in the original run. With $T_i$ denoting its number of queries to that coin, comparing probabilities of zero final pulses gives

$$
e^{-\lambda L}(e^{\lambda d_i}-1)
\le \Pr(\text{at least one success on source }i)
\le p_i\mathbb E T_i.
$$

Consequently $\sum_i\mathbb E T_i\ge\lambda e^{-\lambda L}\sum_{i:d_i>0}1/d_i$. On $n$ equal pieces of a fixed positive step of duration $d$ this is at least $\lambda e^{-\lambda d} n^2/d$. The simple implementation gives the matching order $\lambda n^2/d$.

In fact even a device promised equally sized increments has a sharp quadratic bound. Its trials all have the same unknown $p=d^2/n^2$ and it must simulate $M\sim\mathrm{Poisson}(n\lambda\sqrt p)$ on $0<p\le1/n^2$. The lower bound above only used $p\downarrow0$, so this restricted range suffices. One optimal factory at gain $n\lambda$ attains the bound. With access to individual trial bits only, the minimum under this promise is exactly

$$
\frac{n^2}{d^2}\left(\frac{\lambda d}{2}+\frac{1-e^{-2\lambda d}}{4}\right).
$$

This is also a lower bound on those same lists for algorithms required to handle arbitrary lists. More generally, shrinking every effect by a common factor $t\downarrow0$ shows that the total number of successes on any terminal transcript must be at least $\lceil M/2\rceil$. Its probability scales as $t^{2j}$ for $j$ successes, whereas the probability of the specified output scales as $t^M$. Thus $\sum_i p_i\mathbb E T_i\ge\mathbb E\lceil M/2\rceil$.

If the correct marginal count $M_i$ is required for each step, the sharper sum of the separate minima is exact, even under arbitrary interleaving. Apply the terminal-string argument to the successes on source $i$ alone, sending $p_i$ to zero with all other parameters fixed by scaling the $i$th effect down. The probability of each relevant finite transcript is a constant times $p_i^{j_i}(1-p_i)^{f_i}$. Thus $j_i\ge\lceil M_i/2\rceil$ almost surely. Sum over all sources and use a separate optimal factory per source for attainability.

## 5. Verification and status

Run this command with Python 3.10 or later and assertions enabled.

    python3 factory_check.py

The script builds decision weights using only $\lambda,\alpha$ with 200-digit arithmetic and propagates probability mass over all states through 22 successes and 190 failures. It tracks probability escaping the rectangle, then compares each computed output probability and expected cost against a separate direct Poisson recurrence. The tested exponents are $1,1/2,1/3,2/3,3/4$, gains $1/2,2$ and input probabilities $1/4,1/2,9/10,1$. The 40 comparisons covered 43,930 decision states across ten tables. Maximum escaping mass was $4.79\times10^{-17}$. The maximum absolute error in a probability was $4.40\times10^{-17}$ or less and the maximum absolute expected-cost error was $4.32\times10^{-18}$ or less. These are numerical checks of finite cases. The proof above covers the infinite decision process.

For background, [Mendo](https://arxiv.org/abs/1612.08923) studies Bernoulli outputs for power functions. [Dughmi et al.](https://www.cs.cornell.edu/~rdk/papers/stoc17-rad.pdf) discuss Bernoulli factories and generating functions. The optimal count construction is derived here without a claim of publication priority.
