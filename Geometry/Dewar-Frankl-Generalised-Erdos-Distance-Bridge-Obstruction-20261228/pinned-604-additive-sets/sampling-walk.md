# A reversible sampling walk for long progressions in fourfold difference sets

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Dilate height](dilate-height.md) · [Consecutive heights](consecutive-heights.md) · [Dyadic sampler](dyadic-sampler.md) · [Checks](check_sampling_walk.py) · [Output](sampling-walk-results.txt)

## 1. The progression estimate

Let $A$ be a nonempty finite subset of a torsion-free abelian group with $|A+A|\le K|A|$, and put $k=\log(2K)$ with natural logarithms. We propose that $2A-2A$ contains a proper symmetric progression
$$
        P=\left\{\sum_{i=1}^d n_i v_i:\ |n_i|\le L_i,\ n_i\in\mathbb Z\right\},
        \qquad d\ll k^3,\qquad |P|\ge |A|\exp(-O(k^3\log(2+k))).          \tag{1}
$$
Here proper means the displayed sums are all distinct, and rank zero is allowed. In particular, for any fixed $C>0$, **retaining only the axes of length at least $\exp(Ck)$** gives a box $P'$ with
$$
                       |P'|\ge |A|\exp(-O_C(k^4)).                         \tag{2}
$$
Indeed each removed axis costs at most $Ck$ in log size. At $\log |A|\ge C' k^4$ for sufficiently large $C'$ depending on $C$, this guarantees at least one such axis.

The motivation is [Dilate height](dilate-height.md). If $A\subset\mathbb C$, $\lambda\ne0$, and $|A+\lambda A|\le K|A|$, then $|A+A|\le K^4|A|$ as explained there. Apply (2) with a sufficiently large fixed $C$. Together with the polynomial-fiber estimate and entropy chain of that note, this gives
$$
      \log |A|\ge C_0\log^4(2K)
       \quad\Longrightarrow\quad
      \lambda\text{ algebraic},\qquad M(\lambda)\le C_1 K^{C_1},           \tag{3}
$$
where $M$ is Mahler measure and $C_0,C_1$ are absolute. Indeed an axis of length $N$ gives $\min(N,M(\lambda))\le12K^{O(1)}$ by Dilate height (2). For the simultaneous version we keep the entire box $P'$. In particular its rational span $W$ satisfies $\log|A\bmod W|=O_C(k^4)$, by adding representatives of the occupied cosets to $P'$ to get disjoint translates inside $3A-2A$, and using Plünnecke–Ruzsa. The input used here from Dilate height ends at the proof of its equation (2), before any progression existence result.

A further argument in [Dyadic sampler](dyadic-sampler.md) uses $4A-4A$ instead, lowering the rank to $O(k^2)$ and the exponent in the threshold in (3) to three.

### Context

The argument uses the empirical sampling idea of [Croot and Sisask, *A probabilistic technique for finding almost-periods of convolutions*](https://arxiv.org/abs/1003.2978) and the Bogolyubov–Ruzsa strategy of [Sanders, *On the Bogolyubov–Ruzsa lemma*](https://arxiv.org/abs/1011.0107). For comparison, Theorem 11.3 in that paper gives rank $O(k^4)$ and log size loss $O(k^4\log(2+k))$ in torsion-free groups. The bound we need for $2B-2B$ in a finite abelian group **is already given** by [Yumou Fei, *Improved Almost-Periodicity Bounds and the Bogolyubov–Ruzsa Lemma*, Corollary 1.9](https://arxiv.org/abs/2611.38354). In particular (1) follows from that corollary by §4 below. See also [Hosseini, Kelley and Lovett, *Improvements and barriers on the Bogolyubov–Ruzsa theorem*, Theorem 2 and the ensuing remark](https://arxiv.org/abs/2612.03344).

We give the distribution and martingale argument of Fei here to specify the constants needed qualitatively and to prepare the change of estimator in the follow-up. The two time directions in §2 give error of order $\sqrt{mp/r}$ from $m$ steps with $r$ samples per step in $L^p$. This yields the stated exponent three by taking $m,p$ comparable to $k$. We make no novelty claim for this progression bound or the walk method.

## 2. Coupling two empirical estimates

Let $G$ be a finite abelian group of order $q$, let $B\subseteq G$ have density $\alpha>0$, and let $0\le F\le1$ be any function. Put
$$
     f(x)=\mathbb E_{b\in B}F(x-b),\qquad
     f_z(x)=r^{-1}\sum_{\ell=1}^r F(x-z_\ell),\qquad z\in B^r.
$$
Sample a uniform tuple $Z\in B^r$. Given its orbit under common translation of the $r$ coordinates in $G^r$, draw $Z'$ independently and uniformly in the intersection of that orbit with $B^r$. Equivalently we use a pair conditionally independent given the orbit, with each marginal uniform on $B^r$. Then $Z'=Z+(s,\ldots,s)$ for a unique increment $s\in G$. In particular
$$
                       f_Z(x)=f_{Z'}(x+s) \quad\text{for all }x.           \tag{4}
$$
Write $\mu(s)$ for the probability mass of this increment. It is symmetric. For each orbit and each fixed $s$, at most one choice of $Z'$ per $Z$ works. An orbit with $h>0$ tuples in $B^r$ therefore contributes at most $(h/|B|^r)(1/h)$ to this probability. There are $q^{r-1}$ orbits, giving
$$
                         q\max_s\mu(s)\le \alpha^{-r}.                    \tag{5}
$$

Take independent pairs $(Z_i,Z'_i)$ with corresponding increments $s_i$ for $1\le i\le m$. Starting from $X_0$ uniform on $G$ independent of all pairs, set $X_i=X_{i-1}+s_i$. Write
$$
               g(x)=\mathbb E f(x+s_1+\cdots+s_m).
$$
Use normalized $L^p$ norms on $G$. For each even integer $p\ge2$ we claim
$$
                        \|f-g\|_p\ll\sqrt{mp/r}.                           \tag{6}
$$

By (4),
$$
 \begin{aligned}
      f(X_0)-f(X_m)&=U-V,\\
      U&=\sum_{i=1}^m\big(f(X_{i-1})-f_{Z_i}(X_{i-1})\big),\\
      V&=\sum_{i=1}^m\big(f(X_i)-f_{Z'_i}(X_i)\big).
 \end{aligned}
$$
Reveal $X_0$ and the pairs in increasing order for $U$. Before the $i$th pair, $X_{i-1}$ is known and $Z_i$ consists of $r$ independent uniform samples. For real $\theta$, the conditional expectation of the exponential of $\theta$ times this summand is at most $\exp(\theta^2/(8r))$. Indeed each centered sample has range of length at most one, so its log moment generating function has second derivative at most $1/4$, by the variance bound for the exponentially tilted distribution. Rescale, use independence, and iterate to get $\mathbb E e^{\theta U}\le\exp(m\theta^2/(8r))$.

For $V$, reveal $X_m$ and the pairs in **decreasing** order. Conditional on the entire sequence of pairs, $X_m$ is still uniform since it is a translate of $X_0$. Thus $X_m$ is independent of the pairs jointly. Before revealing pair $i$ in this order we know $X_i$, and $Z'_i$ still has its product uniform law. The same bound follows for $\mathbb E e^{\theta V}$. There is no need for independence between $U$ and $V$ or for product sampling conditional on an increment.

The exponential bounds give tails at most $2\exp(-2rt^2/m)$ for each absolute value at level $t$. Integration gives $p$th moments at most $2(p/2)!(m/(2r))^{p/2}$. Apply the triangle inequality and then conditional Jensen given $X_0$ to get (6).

## 3. A Bohr set in the difference set

Now take $G=\mathbb Z/q\mathbb Z$, with $q$ prime, and set
$$
                 \tau=\log(2/\alpha),\qquad F=1_{B-B}.
$$
Then $f=1$ on $B$. Choose $p$ even with $p\asymp \tau$, $p\ge \max(2,\tau)$, and $m\asymp\tau$ sufficiently large that $2^{-m}\alpha^{-1/2}\le1/100$. Take $r=\lceil Cmp\rceil$ with large absolute $C$. From (6), for every $t\in G$,
$$
      \mathbb E_{b\in B}|f(b+t)-g(b+t)|
             \le\alpha^{-1/p}\|f-g\|_p\le 1/20.                            \tag{7}
$$

Use characters $\chi$ with Fourier coefficients of functions given by normalized averages against $\bar\chi$, and write $\widehat\mu(\chi)=\sum_s\mu(s)\bar\chi(s)$. By Parseval and Cauchy–Schwarz,
$$
                     \sum_\chi|\widehat f(\chi)|\le\alpha^{-1/2},
$$
since $f$ is the normalized convolution of $1_B/\alpha$ with $F$. Keep in $g$ just the characters
$$
               \Gamma=\{\chi:|\widehat\mu(\chi)|\ge1/2\},
$$
calling the resulting polynomial $h$. Since $\widehat g=\widehat f\,\widehat\mu^m$ by symmetry,
$$
                   \|g-h\|_\infty\le1/100,\qquad \|h\|_\infty\le2.        \tag{8}
$$

### A small set of frequencies

A maximal dissociated subset $\Lambda$ of $\Gamma$ has size $O(r\tau)=O(\tau^3)$. Here dissociated means that no nontrivial product of its characters with exponents in $\{-1,0,1\}$ is identically one. Every character in $\Gamma$ is such a product by maximality. To verify the bound, choose complex phases $c_\chi$ so that $\mathbb E_{s\sim\mu}\operatorname{Re}(c_\chi\chi(s))\ge1/2$ on $\Lambda$. Put
$$
               H(s)=\prod_{\chi\in\Lambda}
                    (1+\operatorname{Re}(c_\chi\chi(s))/4).
$$
The uniform mean is one by expansion and dissociation. By $\log(1+u)\ge u-u^2$ for $|u|\le1/4$,
$$
      |\Lambda|/16\le \mathbb E_\mu\log H
          \le\log \mathbb E_\mu H\le\log(q\max_s\mu(s))\le r\tau
$$
using (5). This is the elementary product proof of the large-spectrum estimate.

### Width from a bounded trigonometric polynomial

Write $\|z\|_{\mathbb R/\mathbb Z}$ for distance to the nearest integer and $\chi(t)=\exp(2\pi i\theta_\chi(t))$. For a sufficiently small absolute $c>0$ we have
$$
      \big\{t:\ \|\theta_\chi(t)\|_{\mathbb R/\mathbb Z}
             \le c/(1+|\Lambda|)\ \text{for every }\chi\in\Lambda\big\}
                              \subseteq 2B-2B.                             \tag{9}
$$
Indeed fix such $t$. For $\chi\in\Gamma$ we have $\|\theta_\chi(t)\|_{\mathbb R/\mathbb Z}\le c$. Thus for fixed $x$, the cyclic polynomial $u(j)=h(x+jt)$ has only frequencies of least absolute residue at most $M=\lfloor cq\rfloor$.

If $M=0$ then $u$ is constant. Otherwise for $s=M,2M$ put
$$
     D_s(j)=\sum_{\nu=0}^{s-1}\exp(2\pi i\nu j/q),\qquad
     F_s(j)=|D_s(j)|^2/s.
$$
The Fourier coefficients of $F_s$ are $(1-|\nu|/s)_+$ in least absolute residues, since $2M<q/2$. Hence $u=u*(2F_{2M}-F_M)$ with normalized cyclic convolution. For the first difference $\Delta u(j)=u(j+1)-u(j)$, Parseval gives $\|\Delta D_s\|_2\le(2\pi s/q)\sqrt{s}$. Cauchy–Schwarz gives
$$
             \|\Delta F_s\|_1\le 2\|\Delta D_s\|_2\|D_s\|_2/s
                                    \le 4\pi s/q .
$$
Therefore $\|\Delta u\|_\infty\le20\pi(M/q)\|u\|_\infty$. Choose $c$ small enough that $|h(x+t)-h(x)|\le1/10$ by (8). Applying (8) and (7) at $t$ and zero now gives $\mathbb E_{b\in B} f(b+t)>0$. In particular $b+t-b'\in B-B$ for some $b,b'\in B$, proving (9).

## 4. Obtaining a proper progression

If necessary add one nontrivial character to $\Lambda$ to ensure $d=|\Lambda|\ge1$. Shrink the width accordingly and put $\eta=c/(1+d)$. Let $\mathbf a$ be the vector of integer frequencies representing these characters, so $\theta_{\chi_i}(t)=a_i t/q\bmod 1$. Consider
$$
                       \mathcal L=\mathbb Z^d+(\mathbf a/q)\mathbb Z.
$$
Since $q$ is prime and $\mathbf a$ is nonzero modulo $q$, this lattice has covolume $1/q$ and $\mathcal L/\mathbb Z^d$ is identified with $G$ by $t\mapsto t\mathbf a/q$. For its successive minima $\lambda_1,\ldots,\lambda_d$ in the sup norm, the upper bound in Minkowski's second theorem gives
$$
                      \prod_i\lambda_i\le 1/q
$$
by taking the body $[-1,1]^d$ of volume $2^d$. Choose independent lattice vectors $w_i$ with $\|w_i\|_\infty\le\lambda_i$. Set $L_i=\lfloor\eta/(d\lambda_i)\rfloor$. All sums $\sum n_i w_i$ with $|n_i|\le L_i$ are in $[-\eta,\eta]^d$ and distinct, hence distinct modulo $\mathbb Z^d$ since $2\eta<1$. Under the identification their images form a proper symmetric progression in (9) of size
$$
         \prod_i(2L_i+1)\ge\prod_i\frac{\eta}{d\lambda_i}
                 \ge q(\eta/d)^d\ge q\exp(-O(\tau^3\log(2+\tau))).         \tag{10}
$$
Axes with length one may be omitted.

### Modeling the original set

Here are details of the standard Ruzsa modeling step, cf. [Sanders, Lemma 11.2](https://arxiv.org/pdf/1011.0107#page=23). Use a prime $q$ between $8|8A-8A|$ and $16|8A-8A|$ by Bertrand's postulate. By [Plünnecke–Ruzsa](https://ocw.mit.edu/courses/18-225-graph-theory-and-additive-combinatorics-fall-2023/mit18_225_f23_lec_full.pdf), $|8A-8A|\le K^{16}|A|$. There is an $A_0\subset A$ of size at least $|A|/16$ with a bijection onto $B\subset\mathbb Z/q\mathbb Z$ preserving in both directions all equalities between two eight-term sums, repetitions allowed.

For completeness map the finitely generated torsion-free subgroup generated by $A$ into the integers by a homomorphism nonzero on every nonzero element of $8A-8A$. This is possible by choosing an integer linear functional avoiding finitely many proper hyperplanes on a free abelian basis. Reduce modulo a prime $p$ arbitrarily large, retaining this nonvanishing, and multiply by a uniform nonzero scalar modulo $p$. For each nonzero element in the difference set the resulting image is uniform nonzero. Its probability of being congruent to an integer multiple of $q$ of absolute value less than $p$ is at most $2/q$, by counting the positive and negative nonzero multiples. A union bound gives a multiplier with no such image. Restrict the representatives in $[0,p)$ of the images of $A$ to the most populated of sixteen equal half-open intervals. Differences of two eight-term sums of the retained representatives have absolute value less than $p$. Reducing these representatives modulo $q$ therefore gives precisely the required preservation. In particular the map is injective by padding a one-term equality. This proves the assertion and $\tau=\log(2q/|B|)\ll k$.

The inverse map extends to $2B-2B$ by taking two sums and two differences in $A_0$ with the corresponding signs. More explicitly, send $b_1+b_2-b_3-b_4$ to $a_1+a_2-a_3-a_4$ for the corresponding $a_i$. The extension is well-defined and injective by four-term equalities, sends zero to zero, and preserves all equalities between two sums of two elements of $2B-2B$ by eight-term equalities. It therefore takes the progression in (10) to a proper symmetric progression in $2A-2A$. Indeed add one signed step at a time within the box, using $x+y=z+0$, with negative steps obtained by $y+(-y)=0+0$. Now (10) and the rank bound give (1).

## 5. Scope and checks

The sampling and large-spectrum arguments work in finite abelian groups. We use a prime cyclic model in the passage to the proper progression. This proof does not give (1) for arbitrary groups with torsion. Properness does not assert rational independence of the axes in the original group. Nor does (3) give a small list of relevant rotations for arbitrary planar sites.

[The exact checks](check_sampling_walk.py) and [recorded output](sampling-walk-results.txt) enumerate a small walk, the reverse conditioning and empirical cancellation, and a finite box in a cyclic model. They do not establish the asymptotic estimates. A remaining question is whether the large spectrum of the displacement measure in (5) admits a sharper dimension bound than the one obtained from the largest point mass.
