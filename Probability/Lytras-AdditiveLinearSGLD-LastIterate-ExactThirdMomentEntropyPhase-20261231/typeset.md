# A sharp third-moment phase transition for last-iterate entropy in additive linear SGLD

## Abstract

The single-step entropy of a Gaussian smoothed by a centered perturbation has a fourth-moment threshold, with exact logarithmic minimax laws below it. For a last iterate formed by accumulating many small **independent** perturbations and then Gaussian smoothing, there is a different sharp threshold: the third moment. We prove exact minimax forward and reverse relative entropy laws for triangular arrays of independent centered small increments at fixed total macroscopic horizon. For $2<p<3$, the rare-event laws with explicit logarithmic constants survive, but their moment budget is the **sum** of the individual $p$th moments, of order $\lambda^{p-1}$. At $p\ge3$, including equality, the exact leading term in each direction is one quarter of the square of the total normalized variance budget, of order $\lambda^2$. The logarithmic gain at $p=3$ is decisive for the Gaussian phase. We apply this to the actual final marginal of additive independent-noise scalar-drift linear SGLD, compared with the corresponding full-gradient Euler chain. The oracle may be time-inhomogeneous; for flat drift the result holds even with iid oracles. We make no analogous claim for general state-dependent SGLD or diffusion discretization.

## 1. Model and precise minimax theorem

Let $d\ge1$ be fixed. Take a small parameter $\lambda\downarrow0$, and independent random vectors $X_1,\ldots,X_n$ in $\mathbb R^d$, independently of $G\sim N(0,I_d)$. Each $X_j$ is centered with $\mathbb E|X_j|^p\le m_j$ for fixed $p\ge2$. The deterministic nonnegative budgets $m_j=m_j(\lambda)$ obey
$$
n=O(\lambda^{-1}),\quad \max_j m_j=O(\lambda^p),\quad
A:=\sum_j m_j\asymp\lambda^{p-1},\quad
V:=\sum_j m_j^{2/p}\asymp\lambda.
\tag{1}
$$
Constants in these conditions do not depend on $\lambda$. Put $S=\sum_j X_j$ and $L=\log(1/A)$. Define the forward and reverse suprema over independent centered increments respecting the given budgets:
$$
\mathcal F=\sup D(G+S\|G),\qquad \mathcal R=\sup D(G\|G+S).
$$
Here and below a random vector inside $D$ denotes its law.

**Theorem 1.** Under (1), for $2<p<3$,
$$
\mathcal F\sim C_p A L^{1-p/2},\qquad
\mathcal R\sim 2^{-p/2}A L^{-p/2},\qquad
C_p=2^{-p/2}\frac{2}{p-2}\left(\frac{p-2}{p}\right)^{p/2}.
\tag{2}
$$
For $p=2$ the forward supremum is exactly $A/2$ for every fixed finite array, and the reverse equivalent in (2) holds. For all $p\ge3$,
$$
\mathcal F\sim\mathcal R\sim V^2/4. \tag{3}
$$
The inputs realizing the lower bounds lie along a common fixed line. The optimizing arrays can depend on the budgets and on $\lambda$. The asymptotic statements are uniform over input laws for each deterministic sequence satisfying (1), with dimension fixed.

The single-perturbation forward fourth-moment bound is Lytras, [arXiv:2612.48437v1](https://arxiv.org/abs/2612.48437v1), Lemma 5.1, Eq. (3), derived in §8 by I-MMSE. The companion manuscript *Sharp logarithmic Gaussian smoothing entropy under fractional moment constraints* proves the exact single-perturbation forward and reverse laws and the two-direction central/tail comparison used below. The present result is a distinct accumulation theorem for the actual sum marginal. It is not the source's general discontinuous state-dependent last-iterate result. Classical Gaussian covariance inflation for linear SGLD and Gaussian maximum-entropy inequalities are antecedents; the new result is the sharp fractional-moment minimax transition and exact constants under independent additive noise.

## 2. Rare-tail moment lemma for independent arrays

For $2\le p\le4$, assume (1). Let $R=R(\lambda)>0$ satisfy that $R$ and $1/R$ are both at most powers of $L$. We show
$$
\mathbb E\big[|S|^p\mathbf1_{\{|S|>R\}}\big]\le (1+o(1))A,\tag{4}
$$
uniformly over all admissible input laws. The estimate is an upper bound even if all input laws vanish.

Choose a sufficiently large fixed $K$ and truncate each increment at
$$b=R/(KL),\quad
B_j=X_j\mathbf1_{\{|X_j|>b\}},\quad C_j=X_j\mathbf1_{\{|X_j|\le b\}},\quad
B=\sum B_j,\ C=\sum C_j.$$
Let $E$ denote the event that some increment is large, and $N_B$ their count. Set $\delta=\sum_j\mathbb P(|X_j|>b)\le A b^{-p}$, which tends to zero. The count inequality $(\sum a_j)^p\le N_B^{p-1}\sum a_j^p$ for nonnegative terms supported on the $N_B$ large increments gives
$$
\mathbb E|B|^p\le \sum_j\mathbb E|B_j|^p\,\mathbb E(1+N_{B,-j})^{p-1}\le (1+O_p(\delta))A.
$$
Here $N_{B,-j}$ counts the other increments and is independent of $B_j$. The last bound is uniform: the product Bernoulli moment generating function gives $\mathbb E e^{N_{B,-j}}\le e^{(e-1)\delta}$, and on nonnegative integers $(1+k)^{p-1}-1\le C_p(e^k-1)$.

We also need the moment of the small sum on the event $E$. The centered truncated increments have total second moment at most $V$, total $p$th moment at most $2^pA$, and the (possibly nonzero) uncentered total mean has norm at most $A b^{1-p}$ by centering of each $X_j$. For any omission of one index, the same bounds hold. The standard independent-sum moment bound for $2\le p\le4$ therefore gives
$$
\sup_j\mathbb E\left|\sum_{i\ne j}C_i\right|^p
\le C_{p,d}\big[V^{p/2}+A+(Ab^{1-p})^p\big].\tag{5}
$$
For clarity this moment bound can be established directly, without assuming more moments. For centered independent scalars $Y_i$, symmetrize using independent copies and Jensen, and insert independent Rademacher signs for the symmetric variables $Y_i-Y_i'$. Their conditional Rademacher fourth moment is at most $3(\sum_i|Y_i-Y_i'|^2)^2$, so their conditional $p$th moment is at most $3^{p/4}(\sum_i|Y_i-Y_i'|^2)^{p/2}$. For independent nonnegative $Z_i$ and $1\le q=p/2\le2$, symmetrizing $\sum_i(Z_i-\mathbb EZ_i)$ and using the conditional Rademacher second moment gives $\mathbb E|\sum_i(Z_i-\mathbb EZ_i)|^q\le\sum_i\mathbb E|Z_i-Z_i'|^q\le2^q\sum_i\mathbb E Z_i^q$. Combining with the mean term yields $\mathbb E(\sum_i Z_i)^q\le C_q[(\sum_i\mathbb E Z_i)^q+\sum_i\mathbb E Z_i^q]$. Apply this to $Z_i=|Y_i-Y_i'|^2$ and use the elementary moment bounds on differences. For fixed vector dimension, apply the scalar conclusion to each coordinate using $|x|^p\le d^{p/2-1}\sum_{\ell=1}^d|x_\ell|^p$. Centering the truncated variables and adding their total mean proves (5).

On the event that increment $j$ is large, $C_j=0$ and the remaining small sum is independent of that event. A union bound weighted by its moment gives
$$
\mathbb E[|C|^p\mathbf1_E]\le\delta\, C_{p,d}\big[V^{p/2}+A+(Ab^{1-p})^p\big]=o(A),\tag{6}
$$
because $b$ and $b^{-1}$ have at most powers of $L$ whereas $A,V$ tend to zero polynomially in $\lambda$. By Minkowski on $E$,
$$
\mathbb E[|S|^p\mathbf1_E]\le(\|B\|_p+\|C\mathbf1_E\|_p)^p\le(1+o(1))A. \tag{7}
$$

On $E^c$, $S=C$. The centered small increments are bounded by $2b$, have total coordinate variance at most $V$, and total mean norm $o(R)$. The classical scalar Bernstein bound applied to each coordinate gives for $u\ge R$ (reducing a constant to allow for the mean)
$$
\mathbb P(|C|>u)\le2d\exp[-c_d\min(u^2/V,u/b)]\le2d\exp(-c_d u/b)
$$
for all small $\lambda$, since $V/b=o(R)$. The Bernstein inequality used here follows, for example, by expanding the centered exponential moment of a bounded scalar, bounding the terms of order at least two by the variance times a geometric series, and applying exponential Markov; no assumption on tails of the original increments is needed. Integrate this tail bound:
$$
\mathbb E[|C|^p\mathbf1_{\{|C|>R\}}]
=R^p\mathbb P(|C|>R)+\int_R^\infty p u^{p-1}\mathbb P(|C|>u)\,du=o(A).
$$
Indeed $R/b=KL$ and choosing the fixed $K$ large enough makes the exponential factor dominate $e^{-L}=A$ with any fixed power margin. Combining with (7) proves (4).

## 3. Fractional phase $2\le p<3$: exact forward and reverse upper bounds

The centered total sum has $\mathbb E|S|^2\le V$ by independence. Choose $R=\sqrt{cL}$ with fixed $0<c<2/(p-1)-1$. By (4),
$$
q=\mathbb P(|S|>R)\le(1+o(1))A R^{-p},
\quad |m|=|\mathbb E[S\mid |S|\le R]|\le(1+o(1))A R^{1-p}/(1-q),
$$
and the conditional central second moment is at most $V/(1-q)$. As in the companion Gaussian-mixture argument, write the density ratio of $G+S$ relative to the standard Gaussian $\phi$ as $f=(1-q)f_0+q f_1$, where $f_0,f_1$ are the central/tail shift mixtures. Replace it by $g=1-q+qf_1$. The central $\chi^2$ bound is
$$
\Delta=\mathbb E_\phi(f_0-1)^2\le |m|^2+\tfrac12 e^{R^2}\big[V/(1-q)\big]^2=O(A^{1+\eta})
$$
for some $\eta>0$: $V=O(\lambda)$ and $A\asymp\lambda^{p-1}$ imply $V^2 A^{-c}=O(A^{2/(p-1)-c})$. The dimension-free Gaussian-mixture comparison from the companion gives, in both relative entropy directions, a replacement error $O(\Delta+\sqrt{\Delta q})$ plus an exponentially small term in the reverse case. For completeness, the forward identity is $D(f\phi\|\phi)=D(g\phi\|\phi)+\mathbb E_\phi[(f-g)\log g]+D(f\phi\|g\phi)$; use $\mathbb E_\phi\log^2g\le Cq$ and $g\ge1-q$. For reverse, use $h=(f-g)/g$ and $\mathbb E_\phi h=\mathbb E_\phi[(f-g)(1/g-1)]$, with $\mathbb E_\phi(1/g-1)^2\le Cq$. On $f_0\ge1/2$, $-\log(1+h)+h\le2h^2$; on $f_0<1/2$ it is bounded by $-m\cdot G+v/2$ with $v=\mathbb E(|S|^2\mid|S|\le R)$, and that event implies $m\cdot G<-c_0$ by the Jensen lower bound $f_0(G)\ge e^{m\cdot G-v/2}$. The Gaussian expectation is negligible (or the event is empty if $m=0$). All replacement errors are $o(A L^{-p/2})$.

By convexity, the proxy divergences are bounded above by averaging divergences of the rare single-shift mixture $(1-q)G+qN(ae,I_d)$ over the conditional tail lengths $a=|S|$. In the forward direction its divergence is at most
$$q\big[(a^2/2-\log(1/q))_++a\,\mathbb E|Z|+\log 2\big],\qquad Z\sim N(0,1),$$
by Jensen on the base Gaussian component and $\log(1+e^w)\le w_++\log2$ on the shifted component. Since $\log(1/q)\ge L$ for all small $\lambda$ and $R\to\infty$, the error terms integrated over the tail are $o(A L^{1-p/2})$ by (4). The main term is at most
$$
(1+o(1))A\sup_a (a^2/2-L)_+/a^p
=(1+o(1))C_p A L^{1-p/2},
$$
where the elementary maximum is at $a^2=2pL/(p-2)$ for $p>2$.

In the reverse direction the single-shift divergence is
$$-\log(1-q)-\mathbb E\log(1+x),\qquad x=\frac{q}{1-q}e^{aZ-a^2/2}.$$
For any fixed $0<\gamma<2$, if $a^2\le(2-\gamma)L$ then $\mathbb E\log(1+x)\ge q(1-O(e^{-c_\gamma L}))/(1-q)$: change measure in the bound $\log(1+x)\ge x/(1+x)$, noting that under the shifted Gaussian the log of $x$ has mean at most $-\gamma L/2+O(1)$ and variance at most $2L$. Hence this reverse divergence is $O(q e^{-c_\gamma L})$ there. For $a^2>(2-\gamma)L$ use $-\log(1-q)=q(1+O(q))$; by (4) the total large-shift mass is at most $(1+o(1))A[(2-\gamma)L]^{-p/2}$. Letting $\gamma\downarrow0$ gives the upper reverse constant $2^{-p/2}$. The case $q=0$ has zero proxy divergence, so all upper bounds remain valid. For $p=2$ the forward bound is simply $D(G+S\|G)\le\mathbb E|S|^2/2\le A/2$ from Gaussian convexity.

## 4. Fractional phase lower bounds

Fix a unit vector $e$. Choose independently $X_j=\pm a e$ with probabilities $q_j/2$ each, and $X_j=0$ otherwise, where $q_j=m_j/a^p$. These are valid for small $\lambda$ and satisfy the budgets exactly, including zero budgets. Write $Q=\sum q_j=A/a^p$. The number $N$ of nonzero increments has mean $Q$ and probability of at least two at most $Q^2/2$ by independence. Moreover $\mathbb E|S|^2=Q a^2$ and $S$ lies in the lattice $ae\mathbb Z$.

For the forward lower bound with $p>2$, take $a=\sqrt{2pL/(p-2)}$. Since $S$ conditional on $N$ takes at most $2N+1$ values,
$$
H(S)\le H(N)+\mathbb E\log(2N+1)
\le (1+Q)\log(1+Q)-Q\log Q+2Q.
$$
The middle entropy bound is the elementary maximum entropy of a nonnegative integer with fixed mean $Q$: compare with the geometric law of that mean by nonnegativity of relative entropy. Its cross entropy is the displayed expression; finiteness follows immediately from the finite mean (here $N$ is also bounded). Thus the Gaussian-channel identity yields
$$
D(G+S\|G)\ge Qa^2/2-H(S)
\ge Q[a^2/2-L-O(\log L)]=(C_p-o(1))A L^{1-p/2}.
$$
For $p=2$ take $a\to\infty$ for the fixed array. Then $Q=A/a^2$, the same entropy upper bound tends to zero, and the variance stays $A$, showing the exact forward supremum $A/2$.

For the reverse lower bound take $a=\sqrt{(2+\gamma)L}$ with fixed $\gamma>0$. Let $p_0=\mathbb P(N=0)=1-Q+O(Q^2)$, $p_1=\mathbb P(N=1)=Q+O(Q^2)$. Conditional on $N=1$ the shift is $\pm ae$ with equal probability, while the remaining joint mass is $O(Q^2)$. Relative to $\phi$, the full mixture density has ratio $p_0[1+x_++x_-+r(G)]$, where
$$x_\pm=\frac{p_1}{2p_0}e^{\pm aZ-a^2/2},\qquad r\ge0,\quad \mathbb E_\phi r=O(Q^2).$$
Using $\log(1+x_++x_-+r)\le\log(1+x_+)+\log(1+x_-)+r$, it suffices to show the first two expectations are $o(Q)$. Changing measure to the respective shifted Gaussian yields an expectation of $\log(1+x_\pm)/x_\pm$ multiplied by $p_1/(2p_0)$. Under that shifted Gaussian $\log x_\pm=\gamma L/2-O(\log L)+aZ$ tends to $+\infty$ in probability. The bounded ratio $\log(1+x)/x\in[0,1]$ tends to zero, so the expectation tends to zero. Therefore the reverse divergence is at least $-\log p_0-o(Q)=Q(1-o(1))$, giving the constant $(2+\gamma)^{-p/2}$. Let $\gamma\downarrow0$ to recover (2).

## 5. Gaussian phase $3\le p\le4$: central entropy expansion

Set $R=1/L$, which tends to zero, and apply the rare-tail lemma (4). Then
$$q=O(A L^p),\quad |m|\le (1+o(1))A L^{p-1}/(1-q)=o(V),\quad
v=\mathbb E[|S|^2\mid |S|\le R]\le V/(1-q).$$
Use the same density ratio decomposition as above.

Let $U$ be the central conditional shift, and $M_2=\mathbb E UU^\top$, with $\operatorname{Tr}M_2=v$. For deterministic $u$ of norm at most $R\le1$, expand $\exp(tu\cdot G-t^2|u|^2/2)$ at $t=0$ through order two. Its first and second derivatives there are $u\cdot G$ and $(u\cdot G)^2-|u|^2$. Its third derivative at general $t\in[0,1]$ is the exponential times
$$ (u\cdot G-t|u|^2)^3-3|u|^2(u\cdot G-t|u|^2).$$
As $u\cdot G/|u|$ is a standard scalar Gaussian, the $L^2(\phi)$ and $L^3(\phi)$ norms of this derivative are at most $C|u|^3$ for $|u|\le1$, with absolute $C$. The integral Taylor remainder and Minkowski yield
$$
f_0-1=m\cdot G+\frac12(G^\top M_2G-\operatorname{Tr}M_2)+\xi,\qquad
\|\xi\|_2+\|\xi\|_3\le C\mathbb E|U|^3\le C Rv=o(V). \tag{8}
$$
The centered quadratic Gaussian term has $L^3$ norm at most a constant times $\operatorname{Tr}M_2$ by diagonalizing the positive matrix and using Minkowski over standard Gaussian coordinate squares. Its variance is $2\operatorname{Tr}M_2^2$, and it is orthogonal in $L^2$ to the linear term. Therefore
$$
\|f_0-1\|_3=O(V),\qquad
\Delta=\mathbb E_\phi(f_0-1)^2
=\tfrac12\operatorname{Tr}M_2^2+o(V^2)\le V^2/2+o(V^2). \tag{9}
$$

The proxy $g=1-q+q f_1$ has both forward and reverse entropy $o(V^2)$. To see this, first handle single-tail shifts of squared length $a^2\le c L$ for fixed $0<c<1$. The single-shift ratio is $g_a=1-q+q e^{aZ-a^2/2}$, so
$$
D(g_a\phi\|\phi)\le \mathbb E_\phi(g_a-1)^2=q^2(e^{a^2}-1),\quad
D(\phi\|g_a\phi)\le(1-q)^{-1}q^2(e^{a^2}-1).
$$
Their bound $O(A^{2-c}L^{2p})$ is $o(A)$, uniformly. For larger shifts integrate the forward bound (8) from the companion (the bound displayed in Section 3 of this manuscript), now using $\log(1/q)\ge L-O(\log L)$; the main term is $O(A L^{1-p/2})$ by the same elementary maximum, and the linear and constant terms over $a>\sqrt{cL}$ are $O(A L^{(1-p)/2})$ and $O(A L^{-p/2})$. These are $o(A)$. The reverse upper bound is $(1+o(1))q$ per conditional tail draw, with total such large-shift mass $O(A L^{-p/2})=o(A)$. Convexity in the relevant density proves both proxy entropies are $o(A)$, hence $o(V^2)$ since $A=O(\lambda^{p-1})=O(V^2)$ in this phase. This is the log gain at $p=3$.

We must transfer the exact **quadratic coefficient**, rather than the cruder chi-square upper bound, from the central component. Let $h=(f-g)/g$ as before. For the forward cross term, Hölder's inequality and $\mathbb E_\phi|\log g|^{3/2}\le Cq$ give
$$|\mathbb E_\phi[(f-g)\log g]|\le C V q^{2/3}=o(V^2),$$
because $q=O(\lambda^{p-1}L^p)$ with $p\ge3$. The Gaussian expectation bound follows from $(\log(1+t))^{3/2}\le C t$ and $g\ge1-q$. Since $\mathbb E_\phi g h=0$ and the elementary Taylor bound
$$
|(1+h)\log(1+h)-h-h^2/2|\le C|h|^3,\quad h>-1,
$$
holds (uniform by continuity at $-1$, Taylor near zero, and polynomial domination at infinity), we have
$$
D(f\phi\|g\phi)\le \tfrac12\mathbb E_\phi[g h^2]+C\mathbb E_\phi[g|h|^3]
\le \tfrac12\Delta+C\|f_0-1\|_3^3.
$$
Together with (9), the entropy identity and the proxy estimate, this proves $D(G+S\|G)\le V^2/4+o(V^2)$.

For reverse entropy, the linear term is bounded by
$$|\mathbb E_\phi h|\le \|f_0-1\|_3\,\|g^{-1}-1\|_{3/2}\le C V q^{2/3}=o(V^2),$$
using $\mathbb E_\phi(f_0-1)=0$ and $\mathbb E_\phi|g^{-1}-1|^{3/2}\le Cq$ (the same elementary bounds as in Section 2 of the companion). On $f_0\ge1/2$, $1+h\ge1/2$ and $-\log(1+h)+h=h^2/2+O(|h|^3)$. On $f_0<1/2$, use the earlier Jensen lower bound and the exponentially small event $m\cdot G<-c_0$; its total positive remainder is $o(V^2)$, including the bounded terms $h,h^2$ since $h\in(-1,0)$ there. Also $\mathbb E_\phi h^2\le\Delta$ and $\mathbb E_\phi |h|^3\le\|f_0-1\|_3^3=O(V^3)$. Thus the reverse difference from the proxy is at most $\Delta/2+o(V^2)$, proving the matching upper bound.

For $p>4$, use the fourth-moment budgets $\widetilde m_j=m_j^{4/p}$ instead. They satisfy (1) with exponent four: their sum is $\Theta(\lambda^3)$ because $\sum m_j^{4/p}=\sum(m_j^{2/p})^2$ is bounded below by $V^2/n$, and above by $V\max m_j^{2/p}$. Their variance budget remains exactly $V$. The $p=4$ upper bounds therefore apply to all $p>4$.

## 6. Gaussian-phase matching lower bounds

Choose independent Rademacher signs and $X_j=\pm m_j^{1/p} e$ on a common line. Their moment budgets are attained, and the total variance along $e$ is exactly $V$. They satisfy $|S|\le\sum_j m_j^{1/p}=O(1)$ by (1). The exact independent-sign fourth moment is at most $3V^2$, so $\mathbb E|S|^3\le(3V^2)^{3/4}=O(V^{3/2})$. Applying the Taylor argument (8) directly to the full mixture, with a uniform fixed bound on $|S|$ instead of the shrinking cutoff, gives $f-1=\tfrac12 V[(e\cdot G)^2-1]+o(V)$ in $L^2$ and $L^3$, $\mathbb E_\phi(f-1)^2\sim V^2/2$, and $\|f-1\|_3=O(V)$. This uses exactly the same third derivative bound, with a constant depending on the fixed bound on $|S|$. Centering gives the uniform lower density bound $f\ge e^{-V/2}\ge1/2$ for small $\lambda$. Taylor expansion in both entropies is therefore legitimate with integrated cubic error $O(V^3)$, and the linear term integrates to zero. Each divergence is asymptotic to $\tfrac12(V^2/2)=V^2/4$. For forward entropy one may equivalently use the Gaussian variance lower bound $\tfrac12[V-\log(1+V)]$. This proves (3).

## 7. Application to the last iterate of linear additive SGLD

Let $h(x)=\theta x$ for fixed $\theta\ge0$, $\beta>0$, fixed deterministic initial state, and $n\lambda\to T>0$. Consider the full-gradient Euler chain
$$Y_{k+1}=(1-\theta\lambda)Y_k+\sqrt{2\lambda/\beta}\,G_{k+1}$$
and the SGLD chain with the same update plus a centered independent additive error $-\lambda Z_{k+1}$ at each step. Each $Z_j$ is independent of the other errors and all Gaussian variables, with $\mathbb E|Z_j|^p\le M$ for fixed $M>0$. The distributions may differ by step. These are independent additive oracles, not state-dependent ones. Set
$$
w_j=(1-\theta\lambda)^{n-j},\quad s_\lambda=\frac{2\lambda}{\beta}\sum_j w_j^2,\quad
m_j=M(\lambda w_j/\sqrt{s_\lambda})^p.
$$
For small enough $\lambda$ all weights are positive. Subtract the common deterministic Euler mean and divide by $\sqrt{s_\lambda}$; the Euler final marginal becomes exactly $G\sim N(0,I_d)$ and the SGLD final marginal becomes $G+\sum_j X_j$ with $X_j=-\lambda w_j Z_j/\sqrt{s_\lambda}$. Conversely each admissible independent array in Theorem 1 corresponds to admissible oracle laws by these inverses. Hence the suprema in Theorem 1 are precisely the last-iterate minimax divergences for this linear model.

Write $I_r=\int_0^T e^{-r\theta t}dt$ (equal to $T$ for $\theta=0$) and $s_0=2I_2/\beta>0$. The budgets satisfy (1), and
$$
A\sim M s_0^{-p/2}I_p\,\lambda^{p-1},\qquad
V=M^{2/p}\lambda^2 s_\lambda^{-1}\sum_jw_j^2=\frac{\beta M^{2/p}}2\lambda.
$$
The last equality is exact. In the Gaussian phase $p\ge3$, the exact leading last-iterate minimax divergence in either direction is thus
$$\frac{\beta^2 M^{4/p}}{16}\lambda^2(1+o(1)),$$
independent of $\theta$ and $T$. In the fractional phase $2<p<3$, insert the above $A,L$ into (2), giving the sharper $\lambda^{p-1}$ power with exact logarithmic factors in the two directions. At $p=2$ the forward supremum is exactly $A/2$, and the reverse law remains (2). For flat drift all weights equal one, the attaining constructions in Sections 4 and 6 use the same oracle law at every step, so all equivalents remain valid when restricting to iid additive oracles in that case. For nonzero $\theta$, the upper bound applies to iid as well, but our exact lower constants may use step-dependent laws; no exact iid fractional-phase constant is asserted there.

This compares with the corresponding full-gradient Euler marginal, not with the continuous Langevin law or the target Gibbs law. The path-space phase transition in the companion manuscript is at $p=4$; the new final-marginal transition at $p=3$ quantifies the improvement from summing independent small noise before imposing the Gaussian smoothing. For nonlinear drift or state-dependent oracle noise, sums of independent shifts need not represent the last iterate and this theorem does not extend automatically.

## 8. Related work and limitation

Lytras (2026), [arXiv:2612.48437v1](https://arxiv.org/abs/2612.48437v1), gives a fourth-moment convolution inequality and refined last-iterate KL bounds using shifted composition for state-dependent errors. Paulin--Whalley (2026), [arXiv:2604.24632v3](https://arxiv.org/abs/2604.24632v3), Theorem G.3, gives Gaussian convolution Wasserstein bounds and stochastic-gradient sampling guarantees. Das--Nagaraj--Raj, *Utilising the CLT Structure in Stochastic Gradient based Sampling: Improved Analysis and Faster Algorithms*, COLT 2023, [PMLR195](https://proceedings.mlr.press/v195/das23b.html), use Gaussian approximations of gradient errors and obtain last-iterate guarantees under stronger assumptions. Classical linear SGLD covariance inflation in Gaussian examples is also discussed in Nemeth--Fearnhead, *Stochastic Gradient Markov Chain Monte Carlo*, JASA 116 (2021), DOI [10.1080/01621459.2020.1847120](https://doi.org/10.1080/01621459.2020.1847120). Neither covariance inflation itself nor Gaussian variance relative entropy is claimed new. The new scope is the independent triangular-array sharp minimax entropy law, fractional logarithmic constants, and the exact third-moment boundary for the actual additive linear final marginal.
