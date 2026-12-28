# A dyadic sampler for eightfold difference sets

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Sampling walk](sampling-walk.md) · [Dilate height](dilate-height.md) · [Consecutive heights](consecutive-heights.md) · [Checks](check_dyadic_sampler.py) · [Output](dyadic-sampler-results.txt)

## 1. Claims and motivation

Let $B$ be a nonempty set of density $\alpha$ in a finite abelian group $G$. Put $\tau=\log(2/\alpha)$. For a list of at most $d$ characters, the Bohr set of width $\eta$ consists of the $t\in G$ where **all** listed characters have phases in $[-\eta,\eta]$ modulo one. We call the list size its rank and use $\chi(t)=\exp(2\pi i\theta_\chi(t))$.

**Finite-group claim.** There is a Bohr set contained in $4B-4B$ with rank $O(\tau^2)$ and width $\gg 1/\tau^2$.

**Total variation.** More generally, for $0<\varepsilon\le1/4$ there is a Bohr set of rank $O(\tau^2/\varepsilon)$ and width $\gg\varepsilon^2/\tau^2$ whose translations change the law of a sum of four independent uniform samples from $B$ by at most $\varepsilon$ in total variation. This includes the finite-group claim by taking fixed $\varepsilon$, since the two supports must intersect.

**Progression claim.** For a nonempty finite set $A$ in a torsion-free abelian group with $|A+A|\le K|A|$, put $k=\log(2K)$. There is a proper symmetric progression
$$
       P\subseteq 4A-4A,\qquad
       \operatorname{rank}P\ll k^2,\qquad
       |P|\ge |A|\exp(-O(k^2\log(2+k))).                                  \tag{1}
$$
In particular the box $P'$ obtained by retaining just axes of length at least $\exp(C k)$ for any fixed $C>0$ satisfies
$$
                          |P'|\ge |A|\exp(-O_C(k^3)).                      \tag{2}
$$
This applies to every such $A\subset\mathbb C$, without a height or dimension restriction. As in [Sampling walk §1](sampling-walk.md) (SW), the application to [Dilate height](dilate-height.md) uses an axis of $P'$ as a digit set. One now gets
$$
          |A+\lambda A|\le K|A|,\quad \lambda\ne0,\quad
          \log |A|\ge C_0 k^3
             \quad\Longrightarrow\quad
          M(\lambda)\le C_1 K^{C_1},                                      \tag{3}
$$
where transcendental $\lambda$ have infinite Mahler measure. See §5 for the exact inputs and for using several axes simultaneously.

### Background and the issue with translating a cubic term

The starting points are [Croot–Sisask](https://arxiv.org/abs/1003.2978), [Sanders](https://arxiv.org/abs/1011.0107), and two recent preprints.

* [Yumou Fei, *Improved Almost-Periodicity Bounds and the Bogolyubov–Ruzsa Lemma*](https://arxiv.org/abs/2611.38354) gives the distribution and martingale argument for almost periods used in SW. Corollary 1.9 there gives rank $O(\tau^3)$ in $2B-2B$ in finite abelian groups.
* [Hosseini, Kelley and Lovett, *Improvements and barriers on the Bogolyubov–Ruzsa theorem*](https://arxiv.org/abs/2612.03344) (HKL), Theorem 3, give codimension $O(\tau^2)$ in $8B$ in characteristic two, with a total variation estimate of codimension $O(\tau^2/\varepsilon^2)$. Their §4 cancels the terms linear in empirical errors. Their estimator uses a simultaneous translation acting on the three-sample term by $3t=t$. The remark and footnote for prime characteristic give a bound depending on the prime.

We use their cancellation idea with a family of shifts $2^i t$ and $(1-2^{i+1})t$. Every term moves by exactly $t$, and the linear errors telescope to one exponentially small remainder. Geometrically decreasing batch sizes keep the total sampling cost linear in $\tau$. This works with arbitrary group exponent and gives the sumset conclusion here. We use Fei's method to convert a scalar moment estimate into that conclusion. We make no priority claim.

## 2. Quadratic errors

Use probability **masses** for the sampling measures. For such a measure $U$ and a function $F$ let $U*F(x)=\sum_y U(y)F(x-y)$, extended linearly to signed measures. The measure $\nu$ is uniform on $B$. An empirical measure $U$ of size $r$ means the average of $r$ point masses at independent samples of $\nu$, allowing repetitions.

We record the moment estimate of HKL Lemma 10 with possibly unequal sample sizes. Suppose $U,V$ are independent empirical measures of sizes $r,s$ respectively and $0\le F\le1$. For fixed $x$,
$$
  \mathbb E\exp\big(\theta[(U-\nu)*(V-\nu)*F]\!(x)\big)
              \le\exp(3\theta^2/(rs)),\qquad |\theta|\le\min(r,s)/2.       \tag{4}
$$
Indeed put $D(y)=[(U-\nu)*F]\!(y)$. Conditional on $U$, the tested quantity is an average of $s$ centered copies of $D(x-b)$ for $b$ uniform on $B$. The centered copies have modulus at most two. Apply $e^u\le1+u+u^2$ on $|u|\le1$ to get a conditional bound
$$
           \exp\left((\theta^2/s)\mathbb E_b D(x-b)^2\right)
                  \le\mathbb E_b\exp\left((\theta^2/s) D(x-b)^2\right).
$$
For fixed $y$, the centered empirical mean $D(y)$ has tails at most $2\exp(-2rt^2)$ at absolute level $t$ by the exponential estimate in SW §2. Hence $\mathbb E_U\exp(rD(y)^2)\le 1+2\int_0^\infty e^{-v}\,dv=3$. Use concavity of the power $\theta^2/(rs)\le1$ to obtain (4). The bound also applies when $F$ is independently randomized, by conditioning.

## 3. Canceling the linear terms across scales

Fix a real parameter $R\ge2$. Use
$$
     J=\lceil\log_2 R\rceil,\qquad
     a_i=2^i,\qquad r_i=\lceil R\,2^{-i/2}\rceil
                    \quad(0\le i\le J).
$$
At level $i$ take two independent empirical measures $U_i,V_i$ of size $r_i$ and set $D_i=(U_i+V_i)/2$. At each $i<J$ also take an empirical measure $C_i$ of size $r_i$. All batches are mutually independent. Their total sample count $r$ is $O(R)$. Denote the full tuple of samples by $Z$. For fixed $0\le F\le1$ put
$$
 \begin{aligned}
       f &=\nu*\nu*\nu*F,\\
       f_Z &=D_0*\nu*\nu*F\\
           &\quad-\sum_{i=0}^{J-1}2^{-i-1}
            \left(U_i*V_i*C_i-D_{i+1}*C_i*\nu\right)*F.                    \tag{5}
 \end{aligned}
$$
The expectation is $f$. Individual values of $f_Z$ need not be probabilities.

For $t\in G$, translate the samples in $U_i,V_i$ by $a_i t$, and those in $C_i$ by $(1-2a_i)t$. Write $Z[t]$ for the translated tuple, using the same formula (5) on tuples in $G^r$ with $\nu$ held fixed. Since $a_0=1$ and
$$
                 a_i+a_i+(1-2a_i)=a_{i+1}+(1-2a_i)=1,
$$
we have
$$
                          f_{Z[t]}(x+t)=f_Z(x).                            \tag{6}
$$
The action is free because the samples in $U_0$ translate by $t$.

For each fixed $x$ we claim, with absolute $c,C>0$,
$$
        \mathbb E\exp\big(\theta(f_Z(x)-f(x))\big)
            \le\exp(C\theta^2/R^2) \qquad (|\theta|\le cR).               \tag{7}
$$
Write $\widetilde U_i=U_i-\nu$ and similarly for the other batches and averages. In the parentheses in (5), the linear terms give
$(2\widetilde D_i-\widetilde D_{i+1})*\nu*\nu$. The remaining terms are exactly
$$
  H_i=\widetilde U_i*\widetilde V_i*C_i
      +2\widetilde D_i*\widetilde C_i*\nu
      -\widetilde D_{i+1}*\widetilde C_i*\nu .
$$
Thus
$$
        f_Z-f=2^{-J}\widetilde D_J*\nu*\nu*F
                         -\sum_{i<J} 2^{-i-1} H_i*F .                    \tag{8}
$$
The first term is centered and bounded in absolute value by $2^{-J}\le1/R$, giving a moment bound $\exp(O(\theta^2/R^2))$ by the bounded-range estimate in SW §2. Each of the three terms of $H_i*F$, omitting coefficients and signs, has a moment bound $\exp(3\theta^2/(R^2 2^{-i}))$ for $|\theta|\le R2^{-i/2}/2$ by (4). For the first term condition on $C_i$ and absorb it into $F$. For the last use $2r_{i+1}\ge R2^{-i/2}$ since $D_{i+1}$ itself averages $2r_{i+1}$ independent samples.

To combine these bounds in (8) use convexity of the exponential. Give the first term weight $1/2$ and each of the three terms at level $i$ weight $2^{-i/2}/(6\sum_{\ell<J}2^{-\ell/2})$. Apply the individual bounds with each term divided by its weight. At level $i$ the resulting argument of the moment bound has absolute value at most $C'|\theta|2^{-i/2}$. Hence for $|\theta|\le cR$ with sufficiently small absolute $c$ every bound applies and is at most $\exp(C\theta^2/R^2)$. This proves (7), including dependencies between the levels.

## 4. From the sampler to a Bohr set

Use $F=1_{B-3B}$, so $0\le f\le1$ and $f=1$ on $B$. Write $q=|G|$. Repeat SW §2 using the free action $Z\mapsto Z[t]$ in place of ordinary translation of tuples. More precisely choose $Z$ uniform in $B^r$ and resample independently and uniformly in the intersection of its orbit with $B^r$ to get $Z'=Z[s]$. Both marginals are uniform on $B^r$, and the symmetric law $\mu$ of the increment $s$ satisfies
$$
                        q\max_s\mu(s)\le\alpha^{-r}
$$
by the same count of $q^{r-1}$ orbits.

Take $m=\lceil C_2\tau\rceil$ independent pairs and $X_0$ uniform on $G$ independent of them, $X_i=X_{i-1}+s_i$. Write $g(x)=\mathbb E f(x+\sum_i s_i)$. By (6) and the two exposures of SW §2,
$$
      f(X_0)-f(X_m)=U-V,
$$
where $U$ is the sum of $f(X_{i-1})-f_{Z_i}(X_{i-1})$ in forward order and $V$ is the sum of $f(X_i)-f_{Z'_i}(X_i)$ in reverse order. The terminal state $X_m$ is uniform even conditional on all the sample pairs. Consequently (7) applies at each step in the respective orders and, for $|\theta|\le cR$,
$$
          \max\{\mathbb E e^{\theta U},\mathbb E e^{\theta V}\}
                                  \le\exp(C m\theta^2/R^2).
$$
By conditional Jensen given $X_0$ and Cauchy–Schwarz, for $|\theta|\le cR/2$ this gives
$$
       \mathbb E_{x\in G}\exp(\theta(f(x)-g(x)))
                                \le\exp(4C m\theta^2/R^2).                \tag{9}
$$
For any translate $B+t$ and $0<\theta\le cR/2$ we deduce
$$
           \mathbb E_{b\in B}|f(b+t)-g(b+t)|
                    \le\frac{\log(2/\alpha)}{\theta}
                            +\frac{4C m\theta}{R^2}.
$$
Indeed bound the moment of the absolute value by the sum of the two signed moments, restrict to the translate, and apply Jensen. First fix $C_2$ large enough that $2^{-m}\alpha^{-1/2}\le1/100$, then set $\theta=100\tau$ and $R=C_3\tau$ with a sufficiently large absolute $C_3$. The displayed mean is at most $1/20$.

Use the Fourier argument in SW §3. We still have $\sum_\chi|\widehat f(\chi)|\le\alpha^{-1/2}$, by convolving $1_B/\alpha$ with the bounded function $\nu*\nu*F$ using normalized convolution. Thus $g$ is within $1/100$ in sup norm of its truncation to the characters with $|\widehat\mu(\chi)|\ge1/2$. These characters lie in the signed span of $O(r\tau)=O(\tau^2)$ characters. As in SW §3, for sufficiently small absolute $c_4$ and $t$ where these spanning characters all have phase distance at most $c_4/\tau^2$ from zero, the truncation changes by at most $1/10$ under translation by $t$. For a general finite abelian group the cyclic kernel proof there simply takes the order of $t$ as the period of $j\mapsto h(x+jt)$, with $h$ the truncation. For order one the difference is zero.

It follows by the translate mean estimates at zero and $t$ that $\mathbb E_{b\in B} f(b+t)>0$. Hence some $b+t-b_1-b_2-b_3$ belongs to $B-3B$, with all four sites in $B$. This proves $t\in4B-4B$ and the finite-group claim.

### A common set for all tests

For the total variation assertion first suppose $\varepsilon\ge\alpha$. Run this argument with **arbitrary** $F:G\to[0,1]$. Put
$$
      m=\lceil C_5\tau\rceil,\qquad
      \theta=100\tau/\varepsilon,\qquad
      R=C_6\tau/\varepsilon .
$$
First take $C_5$ large enough that $2^{-m}\alpha^{-1/2}\le\varepsilon/100$. Then take $C_6$ large enough for $\theta\le cR/2$ and
$$
             \tau/\theta+4Cm\theta/R^2\le\varepsilon/20 .
$$
The estimate after (9) uses only density and so applies to translates of **$-B$** with this right side. The truncation has sup norm at most two by the same Fourier argument. Its spectrum is contained in the signed span of a list of size $O(r\tau)=O(\tau^2/\varepsilon)$. In the kernel proof in SW §3 take the allowed phase distance on the large spectrum to be a sufficiently small absolute constant times $\varepsilon$. Then the truncation changes by at most $\varepsilon/10$ for shifts with phase distance at most $c_7\varepsilon^2/\tau^2$ on that list, for sufficiently small absolute $c_7$. The increment distribution $\mu$ and the list depend on $B$ and the sampling parameters only. They are independent of $F$.

Hence every such $t$ and every such $F$ satisfy
$$
             \left|\mathbb E_{b\in B}
                            ( f(-b+t)-f(-b))\right|\le\varepsilon .
$$
Indeed the two mean errors cost at most $\varepsilon/10$ together, the two truncation errors at most $\varepsilon/50$, and the change in the truncation at most $\varepsilon/10$. With $S$ the sum of four independent uniform samples from $B$, the displayed left side equals $|\mathbb E[F(t-S)-F(-S)]|$. Taking the supremum over $F$ gives precisely the total variation distance between the laws of $S+t$ and $S$, by reflection and translation invariance.

### Very small errors

For $\varepsilon<\alpha$ there is a direct argument. Use normalized densities, so $p=q\,\nu^{*4}$ has Fourier coefficients $\widehat\nu(\chi)^4$. Retain frequencies with $|\widehat\nu(\chi)|\ge\rho$, where $\rho=(\varepsilon\sqrt\alpha/10)^{1/3}$. The resulting polynomial $h$ satisfies
$$
  \|p-h\|_1\le\|p-h\|_2\le
      \left(\rho^6\sum_\chi|\widehat\nu(\chi)|^2\right)^{1/2}
           =\rho^3/\sqrt\alpha=\varepsilon/10 .
$$
By the product argument in SW §3 these frequencies are in the signed span of $O(\tau/\rho^2)$ characters. Indeed use factors $1+(\rho/2)\operatorname{Re}(c_\chi\chi)$ on a maximal dissociated subset with phases aligned to give $\mathbb E_\nu\operatorname{Re}(c_\chi\chi)\ge\rho$. Each contributes at least $\rho^2/4$ to the mean log by $\log(1+u)\ge u-u^2$ for $|u|\le1/2$, and the total is at most $\log(1/\alpha)$. Since $\varepsilon<\alpha$, the list size is $O(\tau/\varepsilon)$.

Require phase distance $\le c_8\varepsilon^2/\tau$ on the list. The retained frequencies then have phase distance at most $C c_8\varepsilon$. Apply the same cyclic kernel as in SW §3 along $j\mapsto x+jt$. The kernel difference has normalized $L^1$ norm at most $20\pi C c_8\varepsilon$, giving
$$
            \|h(\cdot+t)-h\|_1
                   \le 20\pi C c_8\varepsilon\|h\|_1 .
$$
Indeed integrate the absolute convolution bound also over uniform $x$, using translation invariance for each kernel argument. If the cyclic frequency cutoff rounds to zero then the difference already vanishes. We have $\|h\|_1\le1+\varepsilon/10$, so taking $c_8$ sufficiently small and restoring the omitted frequencies gives the total variation assertion. This even uses rank $O(\tau/\varepsilon)$ in this range.

## 5. Progressions and dilates

Use the modeling step of SW §4 with **sixteen** in place of eight. In detail, choose a prime $q$ between $8|16A-16A|$ and $16|16A-16A|$, which is $O(K^{32}|A|)$ by Plünnecke–Ruzsa. Separate nonzero elements of $16A-16A$ by the random multiplier argument there, and restrict to one of **thirty-two** equal intervals. Thus some $A_0\subseteq A$ of size at least $|A|/32$ maps bijectively to $B\subseteq\mathbb Z/q\mathbb Z$ preserving all equalities of two sixteen-term sums in both directions. Now $\tau\ll k$. The Bohr set obtained in §4 has $O(k^2)$ characters and width $\gg k^{-2}$. The lattice argument in SW §4 gives a proper symmetric progression within it of rank $O(k^2)$ and size at least $q\exp(-O(k^2\log(2+k)))$. In that argument one may decrease the width to be at most $1/4$, and add one nontrivial frequency if necessary. The inverse extends to $4B-4B$, preserving all two-term sum equalities there by the sixteen-term property. This pulls the progression back to $4A-4A$ and proves (1). Removing short axes costs at most $Ck$ per axis in log size, proving (2).

Under the hypotheses of (3), $|A+A|\le K^4 |A|$ by [Dilate height §3](dilate-height.md). Apply (2) with doubling bound $K^4$ in place of $K$, so $\log(2K^4)\le4k$. By Dilate height (2) with $r=4$, any axis of length $N$ gives $\min(N,M(\lambda))\le12 K^{O(1)}$. Choose the fixed cutoff constant $C$ to exceed this bound in the sense that $\exp(Ck)>12K^{O(1)}$ for that absolute exponent. Then choose $C_0$ in (3) sufficiently large to guarantee $|P'|>1$. This proves (3). Moreover, adding one representative for each occupied coset of the rational span $W$ of the retained axes to $P'$ gives disjoint translates inside $5A-4A$. Thus $\log|A\bmod W|\ll_C k^3$, as used for the simultaneous directions in Dilate height. There is no circular dependence here. Only its entropy and packing argument through equation (2) is used to infer (3).

### Verification and limitations

[The diagnostic](check_dyadic_sampler.py) and [recorded output](dyadic-sampler-results.txt) test the cancellation, the signed translations including those of the last batch, the conditional resampling, and the total variation identity by enumeration of all event tests. They do not establish the asymptotic bounds. This application uses the entire eightfold difference set. It does not give the same rank for $2B-2B$, or prove that a small list of rotations occurs for every putative counterexample to [Erdős 604](https://www.erdosproblems.com/604).
