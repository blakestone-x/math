# When each pixel hides many last openings

**28 December 2026.** Proposed probability proofs for review. This note studies the Poisson experiment with rounding after independent Cantor displacements. The last part treats an additional transition at exponentially large pixel widths. Street claims require a separate approximation. Throughout, $K$ is a positive integer and may grow.

## 1. The model in pixel units

Use scaled rates $r$ of Poisson intensity $dr$, with independent clocks of rate $r$. A late opening splits uniformly, so $r(V,1-V)$ is its pair of true scaled gaps. The observation is the two consecutive integer differences of bin indices after subtracting the integer part of the car length in pixels. Write $\eta$ for a pixel width in scaled gap units and $\theta$ for the fractional part of the car length in pixels. This note assumes $\eta\ge1$. Write $\lambda/\eta=a B^n$ for the displacement scale in pixels. Here $B>3$ stays in a compact subinterval of $(3,\infty)$, $a$ is bounded above and away from zero, and $n\to\infty$.

With the two-coordinate error digits $Z_j$ from the previous [fractal sensor paper](../Renyi-Parking-Fractal-Sensors-Entropy-Threshold-and-Critical-Law-20261226/paper.pdf), put
$$
 D^0=\sum_{j\ge1}B^{-j}Z'_j,\qquad
 T_b=\theta(1,1)+a\sum_{j=1}^n B^{j-1}Z_j,\qquad
 b=(Z_1,\ldots,Z_n),\qquad P_b=\prod p_{Z_j}.
$$
The primed digits are independent of the finite word. Its digits are ordered from fine to coarse. Their masses are $P=1-3q$ at zero, and $q(1-p),qp$ at three other symbols each, with $q=p(1-p)$ for bit probability $p\in(0,1)$. Write $H,\sigma^2$ for mean and variance of the information $-\log p_{Z_1}$, $B_*=\exp H$ and $\delta=\log B-H$. Use
$$
 W(v)=(1-\max(|v_1|,|v_2|,|v_1+v_2|))_+ .
$$
This is the probability of a specified pair of bin differences as a function of its residual, since the shared uniform starting phase must belong to the intersection of three intervals of length one. In particular $\sum_{i\in\mathbb Z^2}W(i-v)=1$ and $\int W=1$.

For rate $r=\eta s$ the likelihood of mark $i\in\mathbb Z^2$ is
$$
 u(v,s)=\mathbb E W(v-aD^0-s(V,1-V)),\qquad
 p_i(s)=\sum_b P_b\,u(i-T_b,s).
$$
Put $m_i=\int_0^\infty p_i(s)\,ds$. The counts of labels with each mark are independent Poisson of means $\eta m_i$. Given all marks, the rates are independent and a type $i$ rate has posterior $\pi_i(dr)=p_i(r/\eta)\,dr/(\eta m_i)$. Zero masses are omitted. The two quantities at issue are $S_K$, the greatest chance of including the last clock's label in a list of $K$ names, and $G$, the excess log of optimum mean Hellinger affinity over reporting empty at every site, with censoring at fixed positive $\tau$ in scaled time.

We use two regimes from Lemma 4 of the previous paper (the uniform first-passage estimates). Both suppose $B_*>3$.

* In the critical window $\delta\sqrt n/\sigma\to\kappa\in\mathbb R$, put $N=\sqrt n$ and $d_*=2[\phi(\kappa)+\kappa\Phi(\kappa)]/\sigma$.
* On approach from above $\delta\downarrow0$, $\delta\sqrt n\to\infty$, put $N=1/\delta$ and $d_*=2/\sigma^2$.

Here $\phi,\Phi$ are the standard normal density and CDF. The reversed walk and maximum are $S_j^{\rm walk}=-\log(P_{b_{1:j}}B^j)$ and $M_n=\max_{0\le j\le n}S_j^{\rm walk}$. Below we abbreviate the walk by $S_j$ when there is no confusion with the list score. We use the survival bound $\Pr(M_n\le u)\le C(1+u)/N$ for $u\ge0$, the equivalent $d_* u/N$ for $u\to\infty$, $u=o(N)$, the conditioned convergence
$$
 N\Pr(M_n\le u)\to d_* h(u),\qquad
 \mathcal L(b\mid M_n\le u)\longrightarrow\mathbb P^u
$$
on fixed prefixes for any positive regular $u$, and the exponential occupation estimate
$$
 \mathbb E\left[\mathbf1_{M_n\le u}\sum_{j=0}^n e^{S_j-u}\right]
       \le C(1+u)/N,\qquad u=o(N).
$$
At fixed positive regular $u$, restricting this sum to $j>m$ and multiplying by $N$ gives a limsup tending to zero with $m$. Here regular excludes the countable centered walk heights, $h(u)$ is the expected centered position on first strictly crossing $u$, and $\mathbb P^u$ uses the usual multiplier $\mathbf1_{M_j^0\le u}h(u-S_j^0)/h(u)$ on centered prefixes. We have $u<h(u)\le u+C$.

## 2. Main conclusions

1. Suppose $U=\log(KN/\eta)\to+\infty$ with $U=o(N)$. Then
   $$
   S_K\sim d_*\,U/N .
   $$
   This includes arbitrarily slow divergence of $U$. In the order-one profiles of the previous paper replace $\log K$ by $\log(K/\eta)$. Thus the critical window uses $x=\lim \log(K/\eta)/(\sigma\sqrt n)$ and success $\Phi(x+\kappa)-e^{-2\kappa x}\Phi(\kappa-x)$ for $x\ge0$, with value zero for $x<0$. On approach from above use $x=\lim 2\delta\log(K/\eta)/\sigma^2$ and success $(1-e^{-x})_+$.

2. When $\eta\to\infty$ define weights and a measure on $(0,\infty)$ by
   $$
   z_i=\frac{p_i(0)}{m_i},\qquad \nu_n=N\sum_i m_i\,\delta_{z_i}.
   $$
   Zero weights are ignored. Along any subsequence with $a\to a_0>0$ and a limiting joint law of the fixed digit prefixes and $T_b\bmod1$ under each of a countable unbounded sequence of regular fixed ceilings, $\nu_n$ converges vaguely to a nonzero measure $\nu$ of bounded upper support, with convergent finite positive second moment. Such subsequences always exist. In particular for fair bits the whole sequence works if $a$ has a limit, and the answer is independent of the bin phase $\theta$. The whole sequence also works for the resonant integer setup in Section 9.

3. Suppose $K N/\eta$ is bounded. Let $C_i$ be independent Poisson variables of means $\eta m_i$ and $q_i^\eta=\eta\pi_i(w)$ for the winning rate density
   $$
   w(r)=\int_0^\infty r e^{-rt-1/t}\,dt .
   $$
   Sort the $C_i$ copies of the numbers $q_i^\eta$, writing $\operatorname{Top}_K$ for the sum of the largest $K$. We have the uniform estimate
   $$
   \left|S_K-\eta^{-1}\mathbb E\operatorname{Top}_K\right|
       \le C\sqrt K/(\eta N).
   $$
   If $\eta/(KN)\to c\in(0,\infty)$ and $K$ is fixed, then
   $$
   \frac{\eta S_K}{K}\longrightarrow
     \int_0^\infty \frac1K\mathbb E\min\{K,\operatorname{Pois}(cK\nu((t,\infty)))\}\,dt .
   $$
   If $K\to\infty$, the integrand becomes $\min\{1,c\nu((t,\infty))\}$. These give a new crossover at pixel width of order $KN$. For a single label at criticality this means a pixel of order $\sqrt n$ in scaled units.

4. For $\eta\to\infty$ the history gain satisfies
   $$
   \eta N G\ \longrightarrow\ \frac{\pi}{2\tau^2}\int z^2\,\nu(dz).
   $$
   Thus the whole-history gain uses the second moment of the very same weights whose order statistics control the list.

5. If $\eta/(KN)\to\infty$ with $\log(\eta/K)=o(n)$, and the limiting phase conditional on any prefix and regular ceiling is independent uniform on the two-torus, then $\eta S_K/K\to Q_*=\sup\operatorname{supp}\nu$. The same holds with fixed $a,\theta,B=B_*$ all satisfying $a,B$ integral. In that case much larger pixels can trigger a **second transition**, now at $\eta/K\asymp q^{-n}/n$, as shown in Section 9. The logarithmic order alone misses the factor $n$.

## 3. The normalized likelihood bounds

View the rate variable in pixels. Put $v=i-T_b$ and
$$
 L_b(v)=m_i/P_b.
$$
By first discrepancy from the coarse end,
$$
 L_b(v)=\int_0^\infty u(v,s)\,ds+\sum_{j=1}^n Q_j(v).
$$
Here $Q_j$ includes alternatives matching all digits above $j$ and differing at $j$, divided by $P_b$. Similarly
$$
 A_b(v,s)=p_i(s)/P_b
$$
has its matching part and the corresponding unintegrated discrepancies. For fixed $v$, these decompositions depend on $b_{1:j}$ through layer $j$ and have no other dependence on the coarse suffix. They are defined by the same formulas at any real $v$.

For an insertion of pixel rate $s$, only $O((1+s)^2)$ marks per word, or words per mark, have $u(v,s)>0$. This follows from bounded tails and separation of the finite heads by a positive constant. All such $v$ have norm at most $C(1+s)$. For $j>m_s=O(1+\log(1+s))$, with the threshold chosen sufficiently large, uniformly in these marks,
$$
 c e^{S_j}\mathbf1_{\{Z_j\ {\rm favorable}\}}\le Q_j(v)\le C e^{S_j}.
 \tag{1}
$$
Every compatible correction in the layer has pixel rate between $cB^j$ and $CB^j$. Indeed some coordinate of the error pair differs by at least $a(1-2/(B-1))B^{j-1}$. On the positive quadrant the signal density is $1/(x_1+x_2)$ under $ds\,dV$. Integrating the translated tent and dividing by the prefix mass gives the upper estimate. If $Z_j$ is $(1,0)$ or $(0,1)$, a strictly lower alternative in both coordinates is available at that digit. Its translated tent lies inside the positive quadrant for every continuation, yielding the lower bound. The same lower bound up to a constant holds whenever $Z_j=0$ and $j>m_s+1$, by the length-two witness starting with zero from the previous paper. The lower bound there may equivalently be written $c e^{S_{j-2}}$.

Two facts will be useful repeatedly. First, $u(v,s)$ is 1-Lipschitz in $s$ since $W$ is a tent in the norm $\max(|x|,|y|,|x+y|)$. Hence
$$
 L_b(v)\ge u(v,s)^2/2.
 \tag{2}
$$
Second, **every nonzero digit has positive walk increment** in both regimes, uniformly for large $n$. Indeed $B_*\le 2^{11/4}<27/4$ and each nonzero digit has mass at most $4/27$. For the entropy bound, $P\ge1/4$ and for a given zero mass the remaining entropy is maximized by six equal weights. Thus for fixed $R$ and $|v|\le C(1+R)$, the first zero after $m_R+1$, if one exists, gives
$$
 L_b(v)\ge c_R>0 .
 \tag{3}
$$
No previous step after $m_R+1$ could decrease the walk. The missing-zero exception has exponentially small probability.

A collision bound follows for $J_n(s)=\sum_i p_i(s)^2/m_i$. By Cauchy on compatible words,
$$
 J_n(s)\le C(1+s)^2\sum_b P_b
        \sum_{i:u(i-T_b,s)>0}\frac{u(i-T_b,s)^2}{L_b(i-T_b)}.
 \tag{4}
$$
Conditional on the digit probability rows, every upward step is independently favorable with probability $1/3$. The missed-height estimate (13 in the previous paper) and (1),(2) bound the conditional expectation of each ratio uniformly over the indicated marks by $C(1+s)^C e^{-cM_n}$. To see this, if $M_n>2 D m_s+4$ with $D$ a step bound, except with probability $C e^{-c M_n}$ a favorable step after $m_s$ ends above $M_n/4$. Otherwise use (2), absorbing $e^{c(2D m_s+4)}$ into the polynomial. The bound holds simultaneously over all $v$ in the indicated set, including phases determined by the words. Summing over marks and unit bands of $M_n$ yields
$$
 J_n(s)\le C(1+s)^C/N.
 \tag{5}
$$
In (4) terms with $M_n>u$ alone contribute at most $C(1+s)^C(1+u)e^{-cu}/N$ for $u\ge0$. The same argument covers squared likelihoods in which the sum defining $p_i(s)$ has been restricted to such words.

## 4. Lists before the new crossover

We detail the slowly diverging case since a direct polylogarithmic rate cutoff can fail when $U$ is extremely small. For each integer $j\ge0$, put $b_{ij}=\pi_i([j,j+1))$. With a winner inserted at true rate $r\in[j,j+1)$, only $|v|\le C(j+2)$ occurs. In that set,
$$
 \eta b_{ij}\le \frac{C(1+j)^C}{L_b(v)}
$$
because only discrepancies through $m_{j+1}$ can contribute to these rates, giving a polynomial bound on the divided numerator. Under the row conditioning, (1) and the missed-height estimate give
$$
 \Pr\{\eta b_{ij}\ge e^{-x}/(1+j)^2\mid {\rm rows},r\}
 \le \min\{1,C e^{-c(M_n-x-C'\log(j+2))}\},\qquad x\ge0.
 \tag{6}
$$
Indeed the largest favorable height after $m_{j+1}$ can fall short of $M_n$ by $D m_{j+1}$ plus a variable with uniform exponential tail. Thus the probability in (6), averaged over rows, is at most $C(1+x+\log(j+2))/N$. At fixed $j$ and $x\to\infty$, $x=o(N)$ the limsup divided by $x/N$ is at most $d_*$ by cutting at $x+\sqrt x+C'\log(j+2)$ and summing the excess bands. These bounds also hold for the cumulative mass up to any fixed $R$ with constants depending on $R$.

Set $x=(1+\epsilon)U$ in the last display and use a separate threshold in each band. Conditional on all marks, the probability of selecting any label of true rate in band $j$ below its threshold is at most $K e^{-x}/[\eta(1+j)^2]$. Summing costs $O(e^{-\epsilon U}/N)$. Otherwise the winning mark satisfies the corresponding threshold. The winning density $w$ has exponentially decaying tails in $\sqrt r$ by $rt/2+1/t\ge\sqrt{2r}$, so dominated convergence in $j$ proves the upper bound with factor $1+\epsilon$.

For the reverse inequality choose a fixed $R>1$ and use marks with $\pi_i((0,R])\ge e^{-x}/\eta$ where $x=(1-\epsilon)U$. By disintegration and (6), their expected count divided by $K$ is at most
$$
 C_R\,\eta e^x (1+x)/(KN)=o(1).
$$
Conditional on a winning insertion, competitors form a thinned Poisson process, so the overflow probability given such an insertion is $o(1)$ uniformly. For the insertion at any $r\le R$, the mark has $u(v,r/\eta)\ge b_0$ with probability at least $1-C_R b_0$, conditionally on its whole finite word, by counting the possible marks. Then the divided posterior numerator for $(0,R]$ is at least $c_{R,b_0}/\eta$ by Lipschitz continuity. The divided denominator is at most $C_R(1+\sum e^{S_j})$ by (1). On $M_n\le x-\sqrt x$ it is $o(e^x)$ in probability by the occupation estimate. This yields the lower bound after taking $b_0\downarrow0$, $R\to\infty$ and $\epsilon\downarrow0$.

For the larger profiles, on a fixed bounded inserted rate interval the same estimates show $-\log(\eta\pi_i((0,R]))=M_n+o_{\Pr}(N)$. In the onset regime one replaces the trivial $\log n$ cost of the exponential sum by the split at $\lceil\delta^{-2}(1+|\log\delta|)^2\rceil$ from Section 5.3 of the previous paper. Apply the upper and lower thresholds $\exp(-\log(K/\eta)\mp\epsilon N)/\eta$ and the previous Brownian or exponential maximum limit. This proves the first assertion. At a fixed $B<B_*$ the analogous normal profile with argument $(\log(K/\eta)+n\delta)/(\sigma\sqrt n)$ follows by replacing the missed-height bound by tightness of the gap from the last favorable step, as in the previous paper.


## 5. The limiting weights

In this and the following sections assume $\eta\to\infty$ and, by subselection, $a\to a_0>0$. Fix a sequence of unbounded increasing regular ceilings and take joint limiting laws of finite prefixes and the two-torus variable $T_b\bmod1$ under $M_n\le u$ for each such ceiling. The product of the infinite symbolic sequence space with the torus is compact. The marginal prefix limit is $\mathbb P^u$. Denote the full limit, which can depend on $u$, by $\mathbb E^{u,T}$ in integrals.

Under such a limit evaluate the formulas for $u(v,s)$, $L_b(v)$ and $A_b(v,0)$ at $B_*,a_0$, using all infinitely many reversed digits. Write $L_\infty,A_\infty$ for the results. On bounded $v$, only finitely many discrepancies enter $A_\infty$. The denominator $L_\infty$ is finite by (1) and $\sum e^{S_j^0}<\infty$ under $\mathbb P^u$. It is positive whenever $u(v,0)>0$. For a representative $T$ of its class, put $v=i-T$, $z_\infty(v)=A_\infty(v,0)/L_\infty(v)$ on that event. Then for continuous $F$ compactly supported in $(0,\infty)$,
$$
 \nu(F)=\lim_{u\to\infty} d_* h(u)
 \mathbb E^{u,T}\left[\sum_{i:u(i-T,0)>0}
     u(i-T,0)\,\frac{F(z_\infty(i-T))}{z_\infty(i-T)}\right].
 \tag{7}
$$
Integer translations merely reindex the sum. This expression is the vague limit of $\nu_n(F)$. Here and below one can let $u$ increase along the chosen sequence.

To prove (7), the same insertion formula with $N\mathbb E$ instead of $d_*h(u)\mathbb E^{u,T}$ holds at finite $n$ by $m_i z_i=p_i(0)$. Restrict first to $M_n\le u$. The sum with finitely many denominator layers is continuous in the parameters and the torus variable after reindexing. Indeed $u(v,0)$ multiplying the bounded continuous function $F(z)/z$ removes terms at zero likelihood, and each fixed denominator layer is a finite integral of a continuous tent over bounded pixel rates. On terms with $u(v,0)\ge\epsilon$ the division is stable by (2). The others contribute $O_F(\epsilon)$ inside the expectation. The conditional tail of the denominator is negligible by the occupation estimate and (1), so the truncated formula converges. On $M_n>u$, the finite numerator $A_b(v,0)$ is bounded, hence $z_i$ bounded away from zero requires $L_b(v)\le C_F$. The lower part of (1) and the missed-height bound give a contribution $O_F((1+u)e^{-cu})$ after multiplication by $N$. This proves convergence and (7). The truncated measures are increasing because their prelimit versions are.

The second moments also converge. For $z_i\le\epsilon$, inside the ceiling the divided test $z_i^2/z_i$ costs at most $\epsilon$, and off the ceiling the squared-likelihood bound (4) applies to the restricted sum. More explicitly, in the insertion formula with $F(z)=z^2$, split $p_i(0)=p_i^\mathrm{in}+p_i^\mathrm{out}$ by the ceiling. Then
$$
 N\sum_i p_i^\mathrm{out}z_i
 \le \left(N\sum_i(p_i^\mathrm{out})^2/m_i\right)^{1/2}
      \left(NJ_n(0)\right)^{1/2}
 \le C(1+u)^{1/2}e^{-cu}.
$$
For the large tail, (3) and boundedness of $A_b(v,0)$ give $z_i\le C$ whenever some generating word has a zero after a fixed initial stretch. The others contribute $O(N e^{-cn})$ in total second moment by (4),(2). Thus $\nu$ is supported in $(0,C]$, and $N J_n(0)\to\int z^2\nu(dz)$. The latter is positive because on every regular fixed ceiling the sum of the $u(v,0)$ is one and their associated limiting weights are positive.

**A useful phase criterion.** For fair bits and any $a\to a_0>0$, even with varying $\theta$ and base in the critical or onset regime, the limiting phase in (7) is independent uniform on the two-torus. Conditional on the entire row sequence of the digits, $M_n\le u$ is fixed, and on each nonzero step one has a uniform choice of six possible symbols. At a fixed nonzero Fourier index $k$ choose two of the six with difference having nonzero integer dot product $c$ with $k$. Whenever $\|ca B^{j-1}\|_{\mathbb R/\mathbb Z}\ge\epsilon$ at a nonzero step, the Fourier modulus contracts by a factor at most $1-c_\epsilon<1$. At $B_*=2^{11/4}$ and $a_0$ there are infinitely many such indices $j$ for some $\epsilon>0$. Otherwise both $ca_0 2^{11m}$ and $ca_0 B_*2^{11m}$ would approach integers in distance. A real number whose iterates under multiplication by $2^{11}$ approach integers must be rational with denominator dividing a power of $2^{11}$, since eventually its signed errors multiply exactly by $2^{11}$ and stay small. Irrationality of $B_*$ gives the contradiction.

Use any finite subset of these contracting indices beyond a test prefix. The contractions persist with $\epsilon/2$ at all sufficiently large $n$. In the conditioned limit $\mathbb P^u$ infinitely many of the candidate indices are nonzero almost surely. Indeed the centered walk tends to $-\infty$ by exponential summability and at any sufficiently negative position the conditional chance of a nonzero next step is bounded below by a constant via the ratios of $h$. One may apply the conditional Borel–Cantelli lemma at the prescribed deterministic times, or iterate the bound while the position stays sufficiently negative. Hence the expected product of contraction factors goes to zero by taking increasingly many indices. All nontrivial Fourier coefficients against fixed prefix tests therefore vanish, as claimed. In the integer setup with $a,B$ integral and $\theta$ fixed the phase is simply $\theta(1,1)$.

## 6. A deterministic approximation to the random ranking

Let $\varphi_i(t)=\pi_i(e^{-rt})$, $\psi_i(t)=\pi_i(r e^{-rt})$. Under insertion of a label with mark $i$ into the observed process, its conditional probability of winning is
$$
 U_i=\int_0^\infty \psi_i(t)\prod_{j\ {\rm other\ labels}} (1-\varphi_j(t))\,dt .
$$
In this display $j$ denotes a label and $\varphi_j$ uses its mark. The expectation of the product is $e^{-1/t}$, so $\mathbb E U_i=\pi_i(w)=q_i^\eta/\eta$. The product variance is
$$
 e^{-2/t}\big(\exp V(t)-1\big)\le e^{-1/t}V(t),\qquad
 V(t)=\sum_i \eta m_i \varphi_i(t)^2\le 1/t .
$$
Use (5) and Minkowski in the mark coordinate to get
$$
 V(t)^{1/2}\le\eta^{-1/2}\int_0^\infty e^{-tr}J_n(r/\eta)^{1/2}dr
 \le \frac{C(1+1/t)^C}{t\sqrt{\eta N}} .
$$
As $\psi_i(t)\le C t^{-1}\varphi_i(t/2)$, Campbell's formula followed by Minkowski gives
$$
 \begin{aligned}
 \left(\mathbb E\sum_{\rm labels}|U_i-\pi_i(w)|^2\right)^{1/2}
 &\le\int_0^\infty e^{-1/(2t)} V(t)^{1/2}
       \left(\sum_i\eta m_i\psi_i(t)^2\right)^{1/2}dt\\
 &\le C/(\eta N).
 \end{aligned}
$$
Here on the left each site's score uses the actual observed process without that site as its competitors. No independence between the different site scores is asserted. The functional summing the largest $K$ entries is $\sqrt K$-Lipschitz for the Euclidean norm by Cauchy–Schwarz. The scores and their approximations have finite expected sum one. This proves the deterministic ranking estimate and also shows that the rank-by-$q_i^\eta$ rule itself has regret at most twice this bound.

For the crossover we can replace $q_i^\eta$ by $z_i$. Use the weighted norm $\|g\|_n^2=N\sum_i m_i |g_i|^2$. For each fixed $r$,
$$
 \left\|\left(\frac{p_i(r/\eta)-p_i(0)}{m_i}\right)_i\right\|_n\ \longrightarrow 0 .
 \tag{8}
$$
To prove this, apply Cauchy on the bounded number of words per mark in the union of the two supports, as in (4). The part above any fixed ceiling is small by (5) with its tail estimate, separately for each likelihood. For words with no zero after a sufficiently large fixed initial stretch the crude bound (2) costs $O(N e^{-cn})$. On the remaining part inside the ceiling, (3) supplies a fixed denominator bound and Lipschitz continuity gives a squared difference at most $(r/\eta)^2$. The ceiling probability is $O_u(1/N)$, proving (8). The norm in (8) is bounded by $C(1+r)^C$ for all $\eta\ge1$ by (5).

Integrating (8) against $w(r)$ yields $\|q^\eta-z\|_n=o(1)$ since $\int w=1$. The expected error in the sum of top weights, divided by $K$, is then $o(\sqrt{\eta/(KN)})$ by Cauchy and Campbell. For $\eta/(KN)\to c\in(0,\infty)$ this is negligible. Finally
$$
 \frac1K \mathbb E\operatorname{Top}_K(z)
  =\int_0^\infty\frac1K\mathbb E\min\{K,\operatorname{Pois}((\eta/N)\nu_n((t,\infty)))\}\,dt .
 \tag{9}
$$
This identity counts the retained weights above each level. The integrand is bounded by $\min(1,C/t^2)$ since the second moments are bounded. For almost every $t>0$ the tail masses converge by vague convergence and the second-moment bound. Continuity for a fixed $K$ and the Poisson law of large numbers for $K\to\infty$ prove the asserted formulas.

## 7. The second moment governs the entire history

Put $c_i=\pi_i(\sqrt{1-e^{-\tau r}})$, $f_i(t)=\pi_i(\sqrt r e^{-rt/2})$ and $H_i=(c_i^2+\int_\tau^\infty f_i(t)^2dt)^{1/2}$. As in the previous paper, the optimum log-affinity gain is
$$
 G=\eta\sum_i m_i(H_i-c_i).
$$
The score is optimized over all joint actions, by the normalized square of the conditional mean square root density. From (8), Minkowski and dominated convergence,
$$
 \int_\tau^\infty
 \big\|\eta f(t)-z\sqrt{2\pi}\,t^{-3/2}\big\|_n^2\,dt\to0.
 \tag{10}
$$
Indeed the scalar factor is $\int_0^\infty\sqrt r e^{-rt/2}dr$ and the corresponding bound from the polynomial in (8) is $C_\tau t^{-3/2}$. Likewise, if $b_i=\pi_i(e^{-\tau r/2})$, then $\|\eta b-(2/\tau) z\|_n\to0$. Hence $\eta b$ has negligible weighted second moment above thresholds diverging to infinity, by the high-tail control for $z$.

Now $c_i\ge1-b_i$, $\int f_i^2\le b_i^2$ and $0\le H_i-c_i\le2 b_i^2$. If $b_i\le\epsilon<1/2$, rationalization gives
$$
 H_i-c_i=(1/2+O(\epsilon))\int_\tau^\infty f_i(t)^2\,dt .
$$
The complementary sites cost $o(1)$ in $\eta N G$ by the preceding uniform integrability, since $\eta\epsilon\to\infty$. Integrating (10), using $\int_\tau^\infty 2\pi t^{-3}dt=\pi/\tau^2$ and sending $\epsilon$ to zero proves the claimed gain. In particular the dependence on the cutoff separates completely from the phase dependence in this coarse-pixel regime.


## 8. The ordinary upper endpoint for still coarser pixels

Here assume that the limiting phase law in (7) is independently uniform at every fixed regular ceiling and prefix, or that $a$ and $B=B_*$ are fixed integers and $\theta$ is fixed. Write $Q_*=\sup\operatorname{supp}\nu$, strictly between zero and infinity. Suppose
$$
 \eta/(KN)\to\infty,\qquad \log(\eta/K)=o(n).
$$
In this range $\eta S_K/K\to Q_*$.

For the lower bound, any neighborhood immediately below and including $Q_*$ has positive $\nu$ mass. Choose a continuous nonnegative function at most one supported above $Q_*-\epsilon$ and having positive integral. By vague convergence and the weighted norm error after (8), $N\sum m_i\mathbf1_{\{q_i^\eta>Q_*-2\epsilon\}}$ is bounded below away from zero. Counts above that threshold are therefore Poisson with mean much greater than $K$. The top-$K$ mean of $q_i^\eta$ is at least $Q_*-2\epsilon$ in the liminf. The deterministic ranking error after scaling by $\eta/K$ is $O(1/(N\sqrt K))$.

For an upper bound we need to control even weights at untypically rare marks. Call a mark regular for this argument if it is produced at some $s\le1$ by a head with a zero after $\lfloor n/2\rfloor$. The total contribution of irregular marks to the deterministic score, before scaling by $\eta/K$, is bounded by
$$
 \sum_{\rm irregular} m_i q_i^\eta
 \le (1-P)^{n-\lfloor n/2\rfloor}+\int_{\eta}^\infty w(r)\,dr .
$$
This follows by inserting a winning rate. After scaling this is negligible under the stated assumptions.

For a regular mark, choose a generating word with such a late zero. Its relative coordinate $v=i-T_b$ is bounded, its denominator $L_b(v)$ is bounded below by (3), and $A_b(v,s)$ for $0\le s\le1$ is uniformly bounded and Lipschitz. Hence $q_i^\eta=z_i+o(1)$ uniformly on these marks. Indeed the error through $r\le\eta$ is bounded by $C\int rw(r)dr/\eta$, and for $r>\eta$ use $\eta\sup_{r>\eta} w(r)$ for the posterior tail plus the negligible mass of $w$. Suppose a sequence of regular marks gives $z_i\ge Q_*+\epsilon$. Their denominators are bounded above by the bounded numerators. Pass to a subsequence with $v$ convergent and every fixed digit prefix eventually constant. For any fixed $j$ beyond the local threshold, the first zero after $j$ adds at least $c e^{S_j}$ to the denominator by (1) and the two-digit witness, up to the constant for one bounded step. Such a zero exists eventually. Thus the limiting centered walk is bounded above at every index, so has infinitely many zeros because all nonzero increments are uniformly positive. At every zero beyond the local threshold its contribution bounds a constant times $e^{S_j}$. Finite sums of layers converge and the total limiting denominator is bounded by the liminf of the finite ones. Summing the positive-step stretches backwards from each zero by a geometric series now gives $\sum_{j\ge0}e^{S_j}<\infty$. At the limiting $v$ the numerator is continuous because it is local. Its value is positive by (3) and the lower bound on $z_i$. Consequently $A_\infty(v,0)/L_\infty(v)\ge Q_*+\epsilon$.

We justify why such a limiting weight must belong to the closure of the support in (7). The chosen generating head need not itself produce $v$ at zero rate. Since $A_\infty(v,0)>0$, one contributing head differing in finitely many fine digits does. Use that head instead. This shifts $v$ by its head difference, rescales both $A$ and $L$ by the same prefix-mass ratio and changes only a finite prefix plus a fixed translation of the walk. The weight is unchanged, by the finite relabeling identity followed by summation. This operation preserves admissible phase in the integer case and is harmless in the uniform case.

For a path with finite exponential sum and bounded maximum, choose a regular ceiling $u$ strictly above its maximum. Prescribe a long prefix ending at depth $m$ with $S_m$ very negative. Under $\mathbb P^u$ this prefix has positive probability. Given the prefix, the future is the centered walk conditioned at ceiling $u-S_m$. It has positive probability of an exponential sum in its own units bounded by a constant independent of $m$. To see this, fix a smaller regular ceiling $b>0$ and a sum bound with positive probability under $\mathbb P^b$. For $u-S_m>b+D$ the density comparison on every finite prefix surviving below $b$ is at least $h(b)/h(u-S_m)$, by $x<h(x)\le x+D$. Apply this to bounded partial-sum events and then take the decreasing limit. In full units the additional denominator is at most $C e^{S_m}$ times this bounded sum. By continuity of the finitely many earlier layers the resulting weight is arbitrarily close to the proposed one, using a small open phase neighborhood in the uniform case. The generating likelihood remains strictly positive. Taking $u$ in the defining ceiling sequence of (7) shows every such neighborhood has positive limiting weight measure. This contradicts $Q_*$. The argument also proves the following deterministic fact for the integer setting:

> For every $\epsilon>0$, any high zero-signal weight $z_i\ge Q_*+\epsilon$ can have a generating word with a zero only at indices bounded by a constant depending on $\epsilon$ and the fixed parameters. Indeed the compactness proof needed a last zero tending to infinity, with no specific lower bound on its location.

This last observation is the starting point for a rarer transition.

## 9. An explicit model with another transition at exponential width

Here is one setting where the preceding endpoint formula stops working. Keep $B=B_*=6$, $a=4$, $\theta=0$. Choose $p\in(1/4,1/3)$ with $e^H=6$, which exists by the strict comparisons in the previous paper and continuity. Then $N=\sqrt n$, $q=p(1-p)$ and $B\min(p,1-p)>1$. This section concerns the Poisson model only. The asymptotics can also be embedded in slow-growth street comparisons if the whole experiment is approximated to error $o(K/\eta)$.

Let $\mathcal D=\{(x,y)\in\mathbb Z^2:\max(|x|,|y|,|x+y|)\le1\}$ be the seven digits and set
$$
 u_i=u(i,0),\qquad L_i^0=\int_0^\infty u(i,s)\,ds,\qquad
 Q_{\rm bare}=\max_{i\in\mathcal D}\frac{u_i}{L_i^0}.
$$
All $u_i$ are positive, by using tail points near $i/B$ in the support. Because the digital heads are integral, their tail has norm at most $4/5$ and the tent has radius one, the zero-rate marks are exactly $T_b+i$ with $i\in\mathcal D$. Each has a unique head by separation, since
$$
 a(1-2/(B-1))=12/5>2.
$$
All other marks require pixel rate $s\ge1/5$. For a word $b$ and $i\in\mathcal D$ write
$$
 L_i(b)=m_{T_b+i}/P_b=L_i^0+\sum_{j=1}^n Q_j(i),\qquad
 Z_i(b)=u_i/L_i(b).
$$
These weights are nonincreasing under appending coarser digits. Each $L_i(b)$ has the common positive lower bound $\min_i L_i^0$. On these marks $q^\eta_{T_b+i}=Z_i(b)+o(1)$ uniformly by the same Lipschitz and tail argument as in Section 8, using $s\le1/10$. For all other marks a uniform upper bound is $\eta\sup_{r\ge\eta/5}w(r)=o(1)$. Thus the deterministic ranking theorem applies with the $Z_i(b)$ and no restriction on the speed of $\eta\to\infty$.

### 9.1 Statement

In this setting $0<Q_*<Q_{\rm bare}$. There exists a locally finite measure $\mathcal R$ on $(Q_*,Q_{\rm bare}]$ that assigns positive mass to every left neighborhood of $Q_{\rm bare}$ and zero mass to its endpoint. Suppose $\eta/(K\sqrt n)\to\infty$ and put
$$
 \beta_n=\eta n q^n/K .
$$
Then
$$
 \frac{\eta S_K}K\ \longrightarrow\
 \begin{cases}
 Q_*,&\beta_n\to0,\\[2pt]
 Q_*+\displaystyle\int_{Q_*}^{Q_{\rm bare}}
    f_K(\beta\,\mathcal R((t,Q_{\rm bare}]))\,dt,
              &\beta_n\to\beta\in(0,\infty),\\[3pt]
 Q_{\rm bare},&\beta_n\to\infty.
 \end{cases}
 \tag{11}
$$
In the middle case take either a fixed $K$, using $f_K(x)=\mathbb E\min\{K,\operatorname{Pois}(Kx)\}/K$, or $K\to\infty$, using $f_\infty(x)=\min(1,x)$. The middle value lies strictly between the two endpoints. Thus, beyond the ordinary crossover near $K\sqrt n$, there is a second, distinct crossover near $K q^{-n}/n$. The factor $n$ arises from the location of a final constrained run of symbols.

### 9.2 Which words can produce such a large weight?

Write
$$
 A=(-1,0),\quad A'=(0,-1),\quad C=(-1,1),\quad C'=(1,-1).
$$
The minimal alphabet $\{A,A'\}$ has mass $q$. The two row alphabets $R=\{A,C\}$ and $R'=\{A',C'\}$ also have mass $q$. At a minimal digit the discrepancy contribution is identically zero. A first change in a minimal digit must increase one coordinate by at least $12/5$, even including all finer terms. Against a tent of width two this is impossible at any nonnegative candidate rate. Thus any all-minimal word has exactly the bare weight.

If a zero occurs at $j\ge2$, a two-digit strictly lower witness exists, with the lower bound on both displacement differences at least $12/5$. The entire translated tent lies in the positive quadrant. The denominator receives at least $c e^{S_{j-2}}$. At the first zero after index one, this is at least a uniform positive constant. Every conditioned walk in (7) has infinitely many zeros by exponential summability. It follows that $Q_*\le\max_i u_i/(L_i^0+c)<Q_{\rm bare}$.

Fix $i$ and $t>Q_*$. Call a word high when $Z_i(b)\ge t$. Every initial segment in the fine-to-coarse order is high as well. By Section 8 all zeros in high words lie at bounded indices, say at most $J$. Consequently $S_j\ge c_1 j-C_t$ for all prefixes of high words. Every favorable digit contributes at least $c e^{S_j}$ as in (1), so enlarging $J$ bounds the indices of such digits too. Thus every digit beyond $J$ is minimal or is $C$ or $C'$.

Suppose $Z_k=C$ and let $j<k$ be the last preceding digit outside $R$, or zero if there is none. Any compatible correction first differing at $k$ uses $A$ instead, reducing the second coordinate. Its first coordinate must agree throughout positions $j+1,\ldots,k-1$, since the actual first coordinate there is already $-1$. This constrains each alternative digit in that range to lie in $R$. By integrating the tent at rates comparable to $B^{k-1}$ we obtain
$$
 Q_k(i)\le C_2 e^{S_k}q^{k-j-1}.
 \tag{12}
$$
For $j\ge1$ a reverse bound with another positive constant holds. Indeed impose the same constraints and use an alternative from $R$ at $j$ to lower the first coordinate strictly. Both coordinate reductions exceed two even after arbitrary finer continuations, giving the lower bound. For $j=0$ the term is strictly positive. Tie the first coordinate word to the end by using digits from $R$. The remaining tail has positive probability of a first coordinate giving $|i_1-aD_1^0|<1$ since $u_i>0$, and the correction in the second coordinate leaves a strictly positive open region for integrating the tent. These arguments apply after reflection to $C',R'$.

By the lower bound and $S_k\ge c_1 k-C_t$, for $j\ge1$ a high word requires
$$
 k-j-1\ \ge c_3 k-C_t'
 \tag{13}
$$
at every occurrence of $C$, with an analogous bound for $C'$. In particular if such a row run starts just after index $j$ and contains a $C$, the part of that run before its first $C$ must be pure $A$ of length at least $c_3 j-C_t'$. This stronger deduction uses (13) at the **first** $C$ in that run. Conditional on the row alphabet, it costs at most $C_t e^{-c_4 j}$ since the row probability of $A$ is strictly below one.

### 9.3 Counting and taking a limit

Let $H_n=q^{-n}\Pr(Z_i(b)\ge t)$. Words with all symbols past $J$ minimal contribute at most $q^{-J}$. Otherwise take the last nonminimal symbol $C$ or $C'$ at $k>J$. If it is $C$, the last preceding index outside $R$ is $j$ as above. The prefix of length $j$ must be high, the following $k-j-1$ digits must lie in $R$, and after $k$ all digits are minimal. The exponential penalty just obtained applies inside the row portion, uniformly including $j=0$ by increasing the constant. Thus
$$
 H_n\le C_t+\sum_{k=1}^n\sum_{j<k} C_t e^{-c_4 j} H_j .
$$
Dividing by $n+1$ and applying the elementary discrete Gronwall inequality to the summable factors $C_t(j+1)e^{-c_4j}$ gives $H_n\le C_t'(n+1)$. For example the successive majorant is a constant times $\prod_{j<n}(1+C_t(j+1)e^{-c_4 j})$.

We now give a computable formula for the limiting rare measure. For each orientation $(C,R)$ or $(C',R')$, take a finite prefix $b$ of length $j$ ending outside its row alphabet (or the empty prefix at $j=0$). Append an infinite iid row sequence with probabilities normalized by $q$. Define $L_i^\infty$ along that sequence by summing all its discrepancy terms. This is finite for every such extension because all new contributions come from the nonminimal row digit, and (12) bounds a term at $k>j$ by
$$
 C_b\left(\frac{1}{B\min(p,1-p)}\right)^{k-j}.
$$
The ratio is strictly less than one. For a continuous test $F$ supported on a compact subset of $(Q_*,Q_{\rm bare}]$ we have
$$
 \begin{aligned}
 \mathcal R(F)
 &=\sum_{i\in\mathcal D}\sum_{(C,R)\ {\rm orientations}}
   \frac{p_C}{q}\sum_{j=0}^\infty
      \sum_{\substack{b:\ |b|=j\\ j=0\ {\rm or}\ b_j\notin R}}
      \frac{P_b}{q^j}\,
       \mathbb E_R\left[L_i^\infty F\left(u_i/L_i^\infty\right)\right],
 \\[3pt]
 \frac{1}{n q^n}\sum_i m_i F(z_i)&\ \longrightarrow\ \mathcal R(F).
 \end{aligned}
 \tag{14}
$$
The second sum is over all measured marks, unlike the first finite sum over local offsets. To verify (14), use the decomposition by the last nonminimal symbol at $k>J$ and the last preceding index outside its row. The probability factor after dividing by $q^n$ is exactly $p_C P_b/q^{j+1}$, with intervening digits sampled iid within the row. At fixed $j,b$, the forced last digit at $k$ has vanishing effect as $k\to\infty$ by the preceding geometric bound. All later minimal digits have no effect. Cesàro averaging over $k\le n$ therefore gives the stated summand. On the support of $F$, $L_i\le u_i/t$ for some $t>Q_*$. The cost of index $j$ is bounded after this averaging by $C_F e^{-c_4 j}H_j$, summable by the Gronwall bound. The omitted words past which everything is minimal after $J$ cost $O_F(1/n)$. This proves the formula and local finiteness.

For an offset maximizing $u_i/L_i^0$, already the empty-prefix term in (14) gives positive mass arbitrarily near $Q_{\rm bare}$. Force any prescribed long initial string of $A$ in the row. Its terms vanish, and all future terms are bounded by the tail of the geometric estimate with $j=0$. On the other hand every row extension has a $C$ eventually almost surely, and its discrepancy term is strictly positive. Hence there is no atom at $Q_{\rm bare}$.

### 9.4 Optimality

Apply (9) to the zero-rate weights. Below $Q_*$ the integrand tends to one because a typical weight neighborhood above the test level has positive limiting mass on the ordinary $1/N$ scale, and $\eta/(KN)\to\infty$. Above $Q_*$ and below $Q_{\rm bare}$, (14) gives convergence at every continuity point of the tail in that open interval. The Poisson mean divided by $K$ tends to $\beta\mathcal R((t,Q_{\rm bare}])$, interpreted with the appropriate endpoint limits. The weights are bounded by $Q_{\rm bare}$ and the integrand by one. Dominated convergence proves (11). For finite positive $\beta$, strict inequality above the lower endpoint follows from the positive mass arbitrarily near the upper endpoint. The absence of an atom there and local finiteness give a left interval of strictly subunit integrands, proving strict inequality below the upper endpoint.

The ordinary crossover at $\eta\asymp K\sqrt n$ and the rarer crossover at $\eta\asymp K q^{-n}/n$ arise from different portions of the same mark law. The history coefficient uses the finite second moment of the first limit. The second transition, visible to a very selective list, is invisible in that coefficient.


## 10. The rare transition has its own nonconstant logarithmic oscillation

There is more structure at the top of the rare limit (14). In the fixed example of Section 9 put
$$
 r=1-p,\qquad D=Br,\qquad \alpha=\frac{-\log r}{\log D}.
$$
Here $r$ denotes a row probability, no longer a clock rate. Then there exists a **positive, continuous, nonconstant, one-periodic** function $\Gamma$ with
$$
 \mathcal R((Q_{\rm bare}-x,Q_{\rm bare}])
     =x^\alpha\big(\Gamma(\log_D(1/x))+o(1)\big),\qquad x\downarrow0.
 \tag{15}
$$
For orientation, $p\simeq0.33233637$, $D\simeq4.00598181$, $\alpha\simeq0.29108954$. This is a law of the limiting rare measure. The new multiplicative scale is $B(1-p)$, even though the original base is $B$.

### 10.1 Reduction to the first nonminimal letter of the last row

In a summand of (14) use the row $R$ with symbols $A,C$, probabilities $r,1-r$ conditionally within the row. For the reflected row initially allow $r$ to denote $p$ instead. The first nonminimal digit of the appended row, almost surely finite, comes after $m$ copies of its minimal letter. Its position is $k=j+m+1$. By (12) and its lower counterpart, for the true prefix $b$ of length $j$ the denominator increment there is bounded below by
$$
 c\,e^{S_j}(Br)^{-m}.
 \tag{16}
$$
At $j=0$ the lower bound holds uniformly too. To see this, use a competitor $A$ instead of $C$ and tie the first coordinate throughout the finer digits. This imposes probability $p_A q^{k-1}$ on the alternative head. The first residual lies inside the positive half-line with probability bounded away from zero under the translated tent and tail, since $u_i>0$. The second residual is positive for every such continuation by the digit separation. The sum is at most a constant times $B^{k-1}$, which proves (16). Reflection interchanges coordinates.

For a fixed $t\in(Q_*,Q_{\rm bare})$, when $x$ is small any summand contributing to (15) must have a high prefix at level $t$, so $S_j\ge c_1j-C_t$. Its offset must maximize $u_i/L_i^0$ since there are only seven offsets. Its total denominator excess is then $O(x)$ by exact division. Consequently (16) forces the conditional probability of a contributing extension to be at most
$$
 C\,x^{\alpha_r} e^{-c_1\alpha_r j},\qquad
 \alpha_r=\frac{-\log r}{\log(Br)}.
 \tag{17}
$$
The other factors at depth $j$ in (14), including $L_i^\infty$ on this event, cost at most $C_t(j+1)$ after summing over high prefixes. The reflected orientation has strictly larger exponent, so contributes $o(x^\alpha)$. For the dominant orientation $r=1-p$ the normalized series is uniformly summable. Each fixed nonminimal prefix contributes zero for sufficiently small $x$. Indeed every nonminimal symbol has positive discrepancy mass, by (12) and its proof, by the strict witness for a favorable digit or a zero at depth at least two, and by a tied coordinate as just used for a zero at depth one. Thus only all-minimal prefixes need be retained in the leading term.

### 10.2 Limit after a long initial string in the row

Fix a maximizing offset $i$ and an all-minimal prefix $b$ of length $j$, empty or ending outside $R$. Use letters $X_0=1$, $X_1,X_2,\ldots$ iid Bernoulli$(1-r)$ from index one on, and $X_l=0$ at negative indices. Letter one means $C$, zero means $A$. This describes the appended row after the initial $m$ minimal letters, starting at its first $C$. Set $r_0=r,\ r_1=1-r$. Let $X'_h$ be independent Bernoulli$(1-r)$ variables for $h\ge1$ and define
$$
 D_l=1+\sum_{h\ge1} B^{-h}(X_{l-h}-X'_h),\qquad
 W_*=\sum_{l\ge0}
   \frac{\mathbf1_{\{X_l=1\}}\,\mathbb E[(D_l)^{-1}\mid X]}
        {B^l\prod_{v=0}^l r_{X_v}}.
 \tag{18}
$$
We have $4/5\le D_l\le6/5$ and $B\min(r,1-r)>1$. Thus $W_*$ takes values in a compact interval bounded away from zero.

Let $F=(F_1,F_2)$ have density given by the tent $W$, independently of an alternative error word $\widehat b$ of length $j$ and fine tail $\widehat D^0$ with their ordinary laws. Set
$$
 h_{b,i}=\Pr\left(i_1+a\sum_{v=1}^j B^{v-1}(Z_{v,1}-\widehat Z_{v,1})
                  -a\widehat D^0_1-F_1>0\right)>0 .
$$
Positivity follows already from matching the first $j$ digits and the positive likelihood at $i$. For the infinite extension just described one has
$$
 D^m\left(Q_{\rm bare}-\frac{u_i}{L_i^\infty}\right)
 \longrightarrow c_{b,i} W_*,\qquad
 c_{b,i}=\frac{u_i}{(L_i^0)^2}\,
              \frac{r h_{b,i}}{a P_b B^j}.
 \tag{19}
$$

Here are details. At layer $k=j+m+1+l$ with $X_l=1$, the alternative must use $A$ and match the first-coordinate row for all $m+l$ immediately preceding digits. This costs $p_A q^{m+l}$. A first disagreement there changing the first coordinate would increase it too much. Earlier digits have the ordinary law. The first corrected gap is exactly the random variable in the definition of $h_{b,i}$. The second gap divided by $aB^{k-1}$ is
$$
 1+\sum_{h=1}^{m+l} B^{-h}(X_{l-h}-X'_h)+O_b(B^{-m-l}).
$$
The same formula holds for the normalized sum of gaps since the first gap is bounded at fixed $b$. The tent variable realizes the integration against $1/(x_1+x_2)$ on the positive quadrant. The normalized sum tends uniformly to $D_l$ and the long row of alternate digits is independent of the variables defining the first gap. Dividing by the actual word probability $P_b(qr)^m q^{l+1}\prod_{v=0}^l r_{X_v}$ and multiplying by $D^m$ gives the corresponding term of (18) times $r h_{b,i}/(a P_b B^j)$. At $X_l=0$ the term is zero. The terms are uniformly summable by (12). The earlier prefix and the $m$ initial minimal letters contribute no discrepancies. Linearizing the reciprocal around $L_i^0>0$ gives (19).

### 10.3 Why the coefficient must oscillate

A direct separation argument gives both nonatomicity and the dimension of the support. In (18) fix two bit strings first differing at $v\ge1$ and divide the series from that index by $B^{-v}/\prod_{h=0}^{v-1}r_{X_h}$. The terms before it agree. For bit one the normalized sum is at least $5/(6p)$. For bit zero the entire normalized sum is at most $5/[4r(6p-1)]$ by the geometric series bound. There is a strict gap, since $2r(6p-1)-3p=(4p-1)(2-3p)>0$. Thus the coding is strictly increasing in lexicographic order. In particular every level set has probability zero.

The image of a depth-$k$ cylinder has diameter comparable to $l_k=\prod_{h=1}^k (6r_{X_h})^{-1}$ uniformly, by the gap and the geometric upper bound. These cylinders cover the support and their total length is $O((6pr)^{-k})\to0$. In fact the Hausdorff dimension of the support is the unique $s\in(0,1)$ solving
$$
 (6p)^{-s}+(6r)^{-s}=1.
$$
The same covers give the upper bound. Put probability $l_k^s$ on each cylinder. At scale $\rho<1$ stop each branch when $l_k\le\rho$ for the first time. The resulting sets are pairwise separated by at least a constant times $\rho$, by the gap at the first differing digit and the scale of the common prefix. An interval of length $\rho$ meets a bounded number, so its measure is $O(\rho^s)$. The mass distribution bound gives the reverse inequality. In particular the original series has a continuous singular distribution.

Write $x=D^{-(M+\xi)}$, $M$ an integer and $0\le\xi<1$. For each fixed contributing prefix and offset in the dominant orientation, average (19) over $m=M+l$, whose conditional probability is $(1-r)r^{M+l}$. Since $x^\alpha=r^{M+\xi}$, the contribution to $\Gamma(\xi)$ is
$$
 \frac{p_C}{q}\frac{P_b}{q^j} L_i^0(1-r)
   \sum_{l\in\mathbb Z} r^{l-\xi}
          \Pr\{c_{b,i}W_*<D^{l-\xi}\}.
 \tag{20}
$$
The sum runs over the maximizing offsets and the all-minimal prefixes specified above. For each fixed $b,i$ the negative tail is eventually zero by (16), and the positive tail is summable. Nonatomicity and (19) allow passage to the limit even along $\xi$ converging to an arbitrary phase. Estimate (17) gives the required domination in the prefix index. The result is continuous, positive and periodic by shifting $l$. This also justifies the $o(1)$ along the full continuum of $x\downarrow0$.

Finally $r^\xi\Gamma(\xi)$ on $[0,1]$ is a convergent sum of positive multiples of continuous nonincreasing singular functions. Indeed every distribution function in (20) is singular as a function of $\xi$ by the smooth logarithmic change of variables on compact intervals away from zero. The total variations sum to a finite number by positivity and the finite endpoint values. Thus the distributional derivative of $r^\xi\Gamma(\xi)$ is a singular measure. If $\Gamma$ were a positive constant, the same derivative would be a nonzero absolutely continuous measure. This proves nonconstancy in (15).

As a consequence, the gap between $Q_{\rm bare}$ and the middle expression in (11) is of order $\beta^{-1/\alpha}$ as $\beta\to\infty$ for each fixed $K$ and for the $K\to\infty$ profile. This follows by integrating the deficit $1-f_K$ using two-sided constant multiples of $x^\alpha$ in (15), and bounding the remaining part away from the endpoint by Poisson lower tails. The proof concerns the iterated limiting profile. It does not justify taking $\beta_n\to\infty$ at arbitrary speed in this finer estimate.


### 10.4 The optimal list profile also oscillates

In fact let $C_K(\beta)$ denote the middle expression in (11), allowing $K=\infty$ for its growing-list version. Then
$$
 Q_{\rm bare}-C_K(\beta)
   =\beta^{-1/\alpha}
       \left[\Psi_K\big(\log_{D^\alpha}\beta\big)+o(1)\right],
 \qquad \beta\to\infty,
 \tag{21}
$$
with $\Psi_K$ positive, continuous, one-periodic and **nonconstant**. This statement concerns the limiting profile from (11).

Put $H_0(x)=x^\alpha\Gamma(\log_D(1/x))$ for all $x>0$. It is continuous, positive, nondecreasing and satisfies $H_0(Dx)=D^\alpha H_0(x)$. Monotonicity follows by multiplying the monotone tails at $D^{-j}x$ by $D^{\alpha j}$ and taking $j\to\infty$ using (15). In the deficit integral from (11), substitute $x=Q_{\rm bare}-t=\beta^{-1/\alpha}v$. By (15), dominated convergence along each phase subsequence gives
$$
 \Psi_K(s)=\int_0^\infty
      \left[1-f_K\left(v^\alpha\Gamma(s-\log_D v)\right)\right]\,dv .
$$
For domination, the tail in (15) is bounded below by $c x^\alpha$ throughout $0<x<Q_{\rm bare}-Q_*$ by monotonicity away from zero. The Poisson deficit decreases exponentially at infinity for finite $K$ and vanishes past one for $K=\infty$. This also proves continuity, positivity and periodicity.

To see that the optimization cannot eliminate the oscillation, use the generalized inverse $J(y)=|\{x>0:H_0(x)\le y\}|$, where the bars denote Lebesgue length. Put $b=D^\alpha$. Then
$$
 J(y)=y^{1/\alpha}P_0(\log_b y)
$$
for a bounded measurable one-periodic $P_0$ which is not almost everywhere constant. Indeed otherwise monotonicity of $J$ would make it an exact power everywhere, forcing $H_0$ to be an exact power by continuity and monotonicity and contradicting (15). Layer integration of $1-f_K$ gives
$$
 \Psi_K(s)=\int_0^\infty f'_K(u)\,u^{1/\alpha}P_0(\log_b u-s)\,du .
$$
Possible flat levels of $H_0$ affect only a set of $u$ of Lebesgue measure zero. Every Fourier frequency of this periodic convolution has a nonzero multiplier. In fact, for $\Re z=1/\alpha$,
$$
 \int_0^\infty f'_K(u)\,u^z\,du
  =\begin{cases}
    K^{-z-1}\dfrac{\Gamma_{\rm Euler}(z+K+1)}{(z+1)(K-1)!},
         &K<\infty,\\[4pt]
    1/(z+1),&K=\infty .
   \end{cases}
$$
For finite $K$ differentiate the finite Poisson deficit to get $f'_K(u)=e^{-Ku}\sum_{j=0}^{K-1}(Ku)^j/j!$ and telescope the Gamma integrals. Neither multiplier has a zero on this line. Taking $z=1/\alpha+2\pi i l/\log b$ proves nonconstancy by Fourier uniqueness, since $P_0$ has a nonzero Fourier coefficient at some $l\ne0$.

This new multiplicative period in the list budget parameter is $D^\alpha=1/(1-p)$. The proof supplies a period, without ruling out a smaller fundamental period. In particular the nonconstant effect survives the Poisson random counts of competing labels.

## 11. Small numerical checks

The accompanying Python script `checks/coarse-check.py` uses only the standard library. It checks the event in (12) on explicit words by enumerating alternative suffixes, then exhausts four-letter words through length ten to test the exact mass $(n-m)q^n r^m(1-r)$ of one constrained family with $m=3$ prescribed initial $A$ letters. The free location of the final $C$ is responsible for $n-m$. Finally it enumerates prefixes of the series in (18) and the independent copy in $D_l$ to depth 15 and 6 respectively, including geometric bounds on the omitted positive terms. It samples the factor
$$
 (1-r)\sum_{l\in\mathbb Z} r^{l-\xi}\Pr\{W_*<D^{l-\xi}\}.
$$
This is the unshifted contribution before the prefix-dependent rescaling and summation in (20). The saved `checks/coarse-check.txt` is numerical evidence, with no outward rounding or exact arithmetic for the bias. It does not measure the amplitude of the final optimal oscillation and is not used to prove it.
