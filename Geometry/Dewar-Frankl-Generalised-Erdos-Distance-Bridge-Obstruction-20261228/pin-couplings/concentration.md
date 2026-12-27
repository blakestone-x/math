# Concentration at one depth and an aggregate order bound

**27 December 2026 · Proposed inverse theorem for independent review.** This strengthens [overlap §5](overlap.md). The input is the rational singleton case of that argument and its local arithmetic dependencies. There is no predictor assumption and no use here of the global distance claims of Price or Zou.

## 1. Orders on a sparse rectangle

Keep the rectangle, the $n$ points $P$ in its $N$ sites, $T=\log(N/n)$, $L=\log(2n)$ and $\mathcal D=\sum_xD_x(P)$ as in [sparse pins](../pin-fibers/sparse-pins.md) (SP). Fix $A\ge1$. For sufficiently small $\kappa,c>0$ depending on $A$, take $n,T$ sufficiently large with $T\le c\sqrt{\log N}$. Assume
$$
                       \mathcal D\le n^2 T^{1/2-6\kappa}/\sqrt L .            \tag{1}
$$
This is above the proposed sharp pinned scale by a growing factor. SP §1 reduces us to two sides longer than $N^{1/3}$ and an imaginary quadratic field. Use $\mathfrak a=\mathcal O+\mathcal O z$ in the normalized coordinates of SP. On either side $\mathfrak p$ of a split $p$, let $j_{\mathfrak p}(x,y)$ denote the order of $(y-x)\mathfrak a^{-1}$. Use a uniform ordered pair conditioned on **distinctness** for probabilities and expectations below, unless otherwise specified. The mass of a residue class is its fraction of $P$.

There exists a set $E$ of split primes at most $T^A$ with
$$
                   \sum_{p\in E}\log p\ll T^{1-\kappa}                         \tag{2}
$$
such that at every other split $p\le T^A$, on **each** side, there is a depth $d_{\mathfrak p}\ge0$ with the following properties. Put $\xi=2T^{-\kappa}$.

* One residue class through depth $d_{\mathfrak p}$ has mass greater than $1-\xi$. At the very next depth **every** class has mass below $\xi$.
* The order equals $d_{\mathfrak p}$ with probability at least $1-O(\xi)$. Moreover we have the aggregate estimate
$$
 \sum_{\substack{p\le T^A,\ p\ {\rm split}\\p\notin E}}\;\sum_{\mathfrak p\mid p}
       (\log p)\,\mathbb E |j_{\mathfrak p}(x,y)-d_{\mathfrak p}|
               \ll_A T^{1-\kappa}.                                           \tag{3}
$$
The absolute values here include the sizes of order jumps. If one counts only whether the orders differ, (2) allows inclusion of $E$ with arbitrary assigned depths, at the same cost. We do not assert (3) with full jumps on $E$.

## 2. A single class gives a prediction

Include $p<\sqrt T$ in $E$ and use the overlap parameters with $\epsilon=1/8$, decreasing $\kappa$ as needed. Consider primes in $[\sqrt T,T^A]$ at which **any one** residue class $C$ at any depth on either side has mass $r\in[\xi,1-\xi]$. Choose such a side and class separately for each prime.

If $x\notin C$ and $y\in C$, the leading digit of $y-x$ on that side is already determined by $x$. Indeed, fixing one representative $y_0\in C$, the order of $y_0-x$ is strictly below the defining depth, while $y-y_0$ vanishes through that depth. Take the rational list $\{1\}$ with multiplier this digit, defining it arbitrarily for $x\in C$. The success mass in the normalization of overlap (including diagonal in the denominator) is at least
$$
                            r(1-r)\ge T^{-\kappa}.
$$
If these primes had total log weight at least $T^{1-\kappa}$, overlap (2) with $\eta=T^{-\kappa}$, $Z=T^{1-\kappa}$ would give $\mathcal D\gg n^2 T^{1/2-5\kappa}/\sqrt L$, contradicting (1). Include them in $E$. This proves (2).

At every remaining side the last level with a class of mass $>1-\xi$ exists. The root qualifies, and sufficiently deep classes contain at most one point. At the next level the absence of intermediate masses gives the first assertion. Two independent points leave their common large class with probability at most $2\xi$, and agree through the next level with probability at most $\xi$ by summing squares. Conditioning on distinctness changes these error bounds by a factor $n/(n-1)$. This proves the individual order claim. Summing that claim directly could cost $T^{A-\kappa}$ in (3), even before handling jump sizes.

## 3. A budget for the mass of populous classes

Take **one** side per prime and put
$$
 b=1-1/(2A),\qquad \lambda=(1-b)/2,\qquad H_p=\lceil100T/\log p\rceil .
$$
At level $i=1,\ldots,H_p$ call a class populous if its mass is at least $p^{-bi}$, and let $m_{p,i}$ be the **total** mass of these classes. In fact for any list of split primes in $[\sqrt T,T^A]$ we have
$$
                         \sum_{p,i} (\log p)m_{p,i}\ll_A T.                    \tag{4}
$$
This lemma needs no pin hypothesis. We give a moment proof because the product of all the moduli can exceed the sides of the rectangle.

For a point $x$ let $I_{p,i}$ indicate membership in a populous class. Under independent uniform coefficient residues at each prime the probability is at most $p^{-(1-b)i}m_{p,i}$, since each class has uniform density $p^{-i}$ by SP §1. Write $Z_p=(\log p)\sum_i I_{p,i}$. Pointwise,
$$
         \exp(\lambda Z_p)\le 1+\sum_{i=1}^{H_p}p^{\lambda i} I_{p,i}
$$
by taking the largest contributing index. For any sublist with $W=\sum_{p,i}(\log p)m_{p,i}$ and $Z=\sum_p Z_p$ this gives
$$
               \mathbb E_{\rm ind}\exp(\lambda Z)
                  \le \exp\Big(\sum_{p,i}p^{-\lambda i}m_{p,i}\Big)
                  \le \exp(o_A(1) W).
$$
If (4) fails with a large fixed constant $K_A$, choose a sublist with $K_A T\le W\le (K_A+101)T$, since each prime has total weight at most $101T$. Set $h=\lfloor\lambda W/4\rfloor$. Expand $Z^h$ into nonnegative terms. The common modulus of a monomial is at most $\exp(101Th)\le N^{1/10}$ by reducing $c$ in the range of $T$. Thus on the full rectangle its mean is at most twice the independent mean. Restricting to $P$ costs $e^T$. Since $W=\mathbb E_P Z$,
$$
                 W^h\le2e^{T+o_A(W)}h!\lambda^{-h}.
$$
This contradicts $h!\le h^h$ for sufficiently large fixed $K_A$, proving (4).

## 4. Summing the jumps

For $p\notin E$, the last large class on a chosen side is at depth $d=d_{\mathfrak p}<H_p$. Indeed on the full rectangle a fixed class at depth $H_p$ has fraction at most $2p^{-H_p}$ by the side lengths. The loss $e^T$ does not compensate for this. Its ancestors through depths $1,\ldots,d$ are populous. By (4),
$$
                        \sum_{p\notin E} d\log p\ll_A T                       \tag{5}
$$
where primes in such sums run only over the indicated split range. Since a shortfall requires one endpoint outside the last large class, the weighted expected sum of $(d-j_{\mathfrak p})_+$ is $O_A(\xi T)$.

For the excess, at each $d<i\le H_p$ sum the squared class masses. Every class has mass below $\xi$. The populous ones contribute at most $\xi m_{p,i}$, the others at most $p^{-bi}$. Thus the weighted expected sum of excesses through the caps is at most
$$
       \frac n{n-1}\sum_{p\notin E} (\log p)
             \sum_{d<i\le H_p}(\xi m_{p,i}+p^{-bi})
          \ll_A \xi T+\sqrt T\log T .
$$
For the second term use the geometric series and sum over integers up to $T^A$.

For $H_p<i\le i_0=\lfloor(\log N)/(5\log p)\rfloor$, conditioning on one endpoint gives probability $O(e^T p^{-i})$ for agreement, by comparison with the full rectangle. The resulting geometric tails cost $o(1)$ in total. Beyond $i_0$ use the bound at $i_0$, at most $O(e^T p N^{-1/5})$, and $j_{\mathfrak p}\log p\ll\log N$ on distinct pairs from SP §1. This also costs $o(1)$ over all the primes. Repeating on the opposite sides proves (3).

## 5. An ideal for almost all points

Throughout this section the products run over split primes $p\le T^A$ outside $E$. Form the integral ideal
$$
          \mathfrak d=\prod_{p\notin E}\prod_{\mathfrak p\mid p}
                                  \mathfrak p^{d_{\mathfrak p}} .
$$
Its log norm is $O_A(T)$ by (5). For a distinct pair $(x,y)$ put
$$
      q(x,y)=\prod_{p\notin E} p^{\max_{\mathfrak p\mid p}
                              (d_{\mathfrak p}-j_{\mathfrak p}(x,y))_+}.
$$
This is a positive integer and $q(x,y)(y-x)\in\mathfrak a\mathfrak d$. By (3) the mean of $\log q$ is $O_A(T^{1-\kappa})$. Some anchor $o\in P$ attains at most this average, so outside $O_A(T^{-\kappa/2})n$ points there are integers
$$
         1\le q_y\le\exp(T^{1-\kappa/2}),\qquad
                       q_y(y-o)\in\mathfrak a\mathfrak d .                  \tag{6}
$$
Take $q_o=1$. At each prime the union bound on two sides costs no independence assumption. In a Gaussian square with original lattice $\mathbb Z[i]$ this improves the log area relative to lattice covolume by $\log\mathrm N\mathfrak d$, at the price of the pointwise denominators in (6).

In particular, for a Gaussian square, writing $D=\mathrm N\mathfrak d$ and $V=T^{1-\kappa/2}$, the retained points have a Gaussian box with parameter at most
$$
                       \max(V,T-\log D+O(1))
$$
for the volume and denominator conventions of [CL §3](../hinge-transfer/star/cluster-lemma.md) before anchoring. Indeed a disk of radius $2\sqrt N$ suffices and the retained count is $(1-o(1))n$. Also $\log D\le T+3V+O(1)$. For each integer $q\le e^V$, a translate of $q^{-1}\mathfrak d$ in this disk contains $O(1+q^2N/D)$ points by the square lattice spacing. Sum over $q$ and use $e^V=o(n)$.

Entry into a small-parameter iteration would require a further bound. There is no lower bound on $\log D$ in this argument. In particular the common depths can all vanish. The exceptional primes and the information left in the diffuse digits are also uncontrolled by (6). The pinned conjecture remains open in this work.

[Finite diagnostics](check_concentration.py) · [Results](concentration-results.txt)
